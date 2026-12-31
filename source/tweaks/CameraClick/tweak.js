// CameraClick - one, two and three clicks of Camera Control.
// The hook sits on the action of the button's own gesture recognizer, so a click is seen on the Lock Screen and with
// the display off too. iOS handles every press first; an open camera app keeps its button.
const app = cls("UIApplication").sharedApplication();
const SLOTS = ["one", "two", "three"];
let clicks = 0, turn = 0, held = false, waiting = null, shown = 0;
const ivar = (obj, key) => obj.call("valueForKey:", key);
const last = () => pref("three") !== "Nothing" ? 3 : pref("two") !== "Nothing" ? 2 : 1;     // the longest click that means something

// iPhone Duo: iOS marks a previewed action as "prominent", and that pill is too narrow for the camera of the closed
// phone and beside it. Without the mark iOS draws it around the camera, as for everything else.
if (device.duo) always("SBSystemActionPreviewAssertion", "isProminent", 0);

// iOS shows the action, in the Dynamic Island or as a banner, from Down to Up: hold the button for a second. On iPhone
// Duo the picture stays for two seconds by itself.
function actionButton() {
  const b = app.call("actionHardwareButton");
  if (!b) return log("SpringBoard has no Action Button");
  const mine = ++shown;
  if (ivar(b, "buttonActiveAssertion")) b.call("performActionsForButtonUp:", null);
  b.call("performActionsForButtonDown:", null);
  try { b.call("performActionsForButtonLongPress:", null); }
  finally {
    if (device.duo) b.call("performActionsForButtonUp:", null);
    else after(1, () => { if (mine === shown) b.call("performActionsForButtonUp:", null); });
  }
}
function flashlight() {
  ivar(app.call("appIntentsCoordinator"), "flashlightActivityManager").call("flashlightActivityElementRequestsTogglingFlashlight:", null);
}
function silentMode() {
  const ringer = ivar(app.call("appIntentsCoordinator"), "ringerControl");
  const muted = !Number(ivar(ringer, "ringerMuted"));
  // iOS's own picture in the Dynamic Island. The ringer control takes it back; while one is there it is only updated.
  const Picture = cls("SBRingerAlertElement");
  try {
    if (Picture && !ivar(ringer, "ringerAlertElement")) {
      const p = Picture.call("alloc").call("initWithSource:ringerSilent:forPreviewing:", 0, muted, false);
      p.call("setDelegate:", ringer);
      ringer.call("setValue:forKey:", p, "ringerAlertElement");
      p.call("presentForMuteChange:", true);
    }
  } catch (e) { log("no picture for Silent Mode: " + e); }
  ringer.call("setRingerMuted:withFeedback:reason:clientType:", muted, true, "CameraClick", 1);
}
// Goes the way of a real click, so also on the Lock Screen. Two rules of iOS: the button must be released, and with the
// display off one click only turns the display on - then a second one opens the camera.
function camera(button) {
  const open = () => button.call("simulateClickActivationLaunchForBundleIdentifier:completion:", "com.apple.camera", null);
  const scene = button.call("_captureButtonWindowScene"), light = scene && scene.call("backlightController");
  const dark = light && !Number(light.call("screenIsOn"));
  open();
  if (dark) after(0.5, open);
}
function perform(count, button) {
  const what = pref(SLOTS[count - 1]);
  if (what === "Action Button") actionButton();
  else if (what === "Flashlight") flashlight();
  else if (what === "Silent Mode") silentMode();
  else if (what === "Camera") { if (held) waiting = () => camera(button); else camera(button); }
}
function clicked(button) {
  const mine = ++turn, count = ++clicks;
  const act = () => { if (mine !== turn) return; clicks = 0; perform(count, button); };
  if (count >= last()) act(); else after(Number(pref("wait")) / 1000, act);
}

const ok = hook("SBCaptureHardwareButton", "_captureButtonGestureRecognizerAction:", (self, orig, recognizer) => {
  const state = Number(recognizer.call("state"));       // 1 pressed, 3 released, 4 cancelled
  orig();
  if (state === 1) {
    held = true;
    // iOS counts a press down, except when an open camera app takes it
    if (Number(ivar(self, "remainingClicksDownToActivateApp")) !== Number(ivar(self, "clickCountToActivateApp"))) clicked(self);
  } else if (state === 3 || state === 4) {
    held = false;
    const go = waiting; waiting = null;
    if (go) after(0.05, go);
  }
});
if (!ok) log("no Camera Control on this iPhone");
