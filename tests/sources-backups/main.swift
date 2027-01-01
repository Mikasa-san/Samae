import Foundation
import Darwin

let fm = FileManager.default
let root = URL(fileURLWithPath: CommandLine.arguments[1], isDirectory: true)
let docs = URL(fileURLWithPath: CommandLine.arguments[2], isDirectory: true)
let support = URL(fileURLWithPath: CommandLine.arguments[3], isDirectory: true)
SamaePersistentBackups.testRootURL = root
SamaePersistentBackups.testDocumentsURL = docs
SamaePersistentBackups.testApplicationSupportURL = support

var failed = 0
func check(_ condition: Bool, _ message: String) {
    print((condition ? "ok   " : "FAIL ") + message)
    if !condition { failed += 1 }
}
func data(_ url: URL) -> Data? { try? Data(contentsOf: url) }
func symlink(_ url: URL) -> Bool { (try? fm.destinationOfSymbolicLink(atPath: url.path)) != nil }

let localStatus = docs.appendingPathComponent("Samae/StatusBarBackup", isDirectory: true)
let localClock = support.appendingPathComponent("SamaeTerminusClockFontOriginals", isDirectory: true)
let localCard = docs.appendingPathComponent("CardFace/Backups/card-1/files", isDirectory: true)
let localCardFiles = localCard.appendingPathComponent("art.png")
let localApplied = docs.appendingPathComponent("CardFace/applied.json")
let localMG = docs.appendingPathComponent("mobilegestalt-backup.plist")
do {
    try fm.createDirectory(at: localStatus, withIntermediateDirectories: true)
    try Data("status-backup".utf8).write(to: localStatus.appendingPathComponent("original.bin"))
    try fm.createDirectory(at: localClock, withIntermediateDirectories: true)
    try Data("clock-backup".utf8).write(to: localClock.appendingPathComponent("ADTNumeric.ttc.bak"))
    try fm.createDirectory(at: localCard, withIntermediateDirectories: true)
    try Data("card-backup".utf8).write(to: localCardFiles)
    try Data("{}".utf8).write(to: localApplied)
} catch {
    fputs("setup failed: \(error)\n", stderr)
    exit(2)
}

check(SamaePersistentBackups.prepare(), "prepare creates the persistent store")
check(symlink(localStatus) && symlink(localClock) && symlink(localApplied),
      "directory and file backup paths become symlinks")
check(symlink(localMG), "an empty file backup path gets a symlink before its first write")
check(data(localStatus.appendingPathComponent("original.bin")) == Data("status-backup".utf8),
      "status backup remains readable through the symlink")
check(data(localClock.appendingPathComponent("ADTNumeric.ttc.bak")) == Data("clock-backup".utf8),
      "clock backup remains readable through the symlink")
check(data(localCardFiles) == Data("card-backup".utf8) && data(localApplied) == Data("{}".utf8),
      "Wallet card backup and applied index survive migration")
check(data(root.appendingPathComponent("Documents/Samae/StatusBarBackup/original.bin"))
      == Data("status-backup".utf8),
      "the persistent Documents target contains the moved backup")
check(data(root.appendingPathComponent("ApplicationSupport/SamaeTerminusClockFontOriginals/ADTNumeric.ttc.bak"))
      == Data("clock-backup".utf8),
      "the persistent Application Support target contains the moved backup")

// A new file in an old local directory is merged rather than discarded.
try fm.removeItem(at: localStatus)
try fm.createDirectory(at: localStatus, withIntermediateDirectories: true)
try Data("recent".utf8).write(to: localStatus.appendingPathComponent("recent.bin"))
check(SamaePersistentBackups.prepare(), "a second prepare merges and relinks")
check(symlink(localStatus), "the merged directory is linked again")
check(data(localStatus.appendingPathComponent("original.bin")) == Data("status-backup".utf8)
      && data(localStatus.appendingPathComponent("recent.bin")) == Data("recent".utf8),
      "both the persistent and newly local backup files survive the merge")

// A conflicting standalone file keeps the persistent copy and saves the local one beside it.
try fm.removeItem(at: localApplied)
try Data("new".utf8).write(to: localApplied)
check(SamaePersistentBackups.prepare(), "a conflicting file is reconciled")
check(symlink(localApplied), "the applied index is linked after the conflict")
check(data(localApplied) == Data("{}".utf8),
      "the persistent applied index remains authoritative")
let conflict = root.appendingPathComponent("Documents/CardFace/applied.local-backup.json")
check(data(conflict) == Data("new".utf8),
      "the conflicting local copy is preserved beside it")

// Simulate deleting Samae: the app container disappears, only the persistent store remains.
try fm.removeItem(at: docs)
try fm.removeItem(at: support)
try fm.createDirectory(at: docs, withIntermediateDirectories: true)
try fm.createDirectory(at: support, withIntermediateDirectories: true)
check(!fm.fileExists(atPath: localStatus.appendingPathComponent("original.bin").path),
      "deleting the container removes the local paths")
check(SamaePersistentBackups.prepare(), "reinstall preparation recreates the links")
check(symlink(localStatus)
      && data(localStatus.appendingPathComponent("original.bin")) == Data("status-backup".utf8),
      "status backup is found again after reinstall")
check(symlink(localApplied) && data(localApplied) == Data("{}".utf8),
      "Wallet index is found again after reinstall")
check(symlink(localMG), "the mobilegestalt link is recreated after reinstall")
try Data("mg".utf8).write(to: localMG)
check(data(root.appendingPathComponent("Documents/mobilegestalt-backup.plist")) == Data("mg".utf8),
      "writing through a recreated file link creates the persistent file")

// Reset Everything removes the persistent tree; prepare recreates only empty links.
SamaePersistentBackups.removePersistentStore()
check(!fm.fileExists(atPath: root.path), "removePersistentStore deletes the persistent root")
check(SamaePersistentBackups.prepare(), "prepare recreates the root after a full reset")
check(symlink(localStatus)
      && !fm.fileExists(atPath: localStatus.appendingPathComponent("original.bin").path),
      "a full reset leaves no old backup data")

exit(failed == 0 ? 0 : 1)
