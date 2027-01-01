// One-byte-per-fixup sysctl fixture for the kernel-layout resolver. The
// synthetic kernelcache has a real Mach-O fixup command, a ttl/ip/inet/net
// tree and an hlim/ip6/inet6/net tree sharing the net node. No device or
// firmware is needed to exercise the name, chained-pointer, type, initial
// value, parent-chain and ambiguity checks.

#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "kernel_layout.c"

#define BUFFER_SIZE 0x10000u
#define SEGMENT_FILEOFF 0x1000u
#define SEGMENT_VA 0x100000u
#define SEGMENT_SIZE 0x8000u
#define PAGE_SIZE 0x100u
#define FIXUP_DATA 0x9000u
#define STARTS_OFFSET 0x200u
#define SEGMENT_RECORD 0x0040u
#define PAGE_COUNT (SEGMENT_SIZE / PAGE_SIZE)

#define STRINGS_VA (SEGMENT_VA + 0x2000u)
#define STRINGS_SIZE 0x80u
#define TTL_GLOBAL (SEGMENT_VA + 0x2100u)
#define HLIM_GLOBAL (SEGMENT_VA + 0x2104u)
#define TTL_GLOBAL_2 (SEGMENT_VA + 0x2108u)
#define LIST_A (SEGMENT_VA + 0x2200u)
#define LIST_B (SEGMENT_VA + 0x2210u)
#define LIST_C (SEGMENT_VA + 0x2220u)
#define LIST_D (SEGMENT_VA + 0x2230u)
#define LIST_E (SEGMENT_VA + 0x2240u)

#define STR_TTL (STRINGS_VA + 0x00u)
#define STR_IP (STRINGS_VA + 0x10u)
#define STR_INET (STRINGS_VA + 0x20u)
#define STR_NET (STRINGS_VA + 0x30u)
#define STR_HLIM (STRINGS_VA + 0x40u)
#define STR_IP6 (STRINGS_VA + 0x50u)
#define STR_INET6 (STRINGS_VA + 0x60u)

static uint8_t buffer[BUFFER_SIZE];

struct fixupsCommand {
    uint32_t cmd;
    uint32_t cmdsize;
    uint32_t dataoff;
    uint32_t datasize;
};

static void write16(uint8_t *where, uint16_t value) {
    memcpy(where, &value, sizeof(value));
}

static void write32(uint8_t *where, uint32_t value) {
    memcpy(where, &value, sizeof(value));
}

static void write64(uint8_t *where, uint64_t value) {
    memcpy(where, &value, sizeof(value));
}

static uint8_t *fileOffsetFor(uint64_t address) {
    return buffer + SEGMENT_FILEOFF + (size_t)(address - SEGMENT_VA);
}

static uint64_t fixup(uint64_t target, unsigned next) {
    return ((uint64_t)next << 51) |
        ((target - SEGMENT_VA) & 0x3fffffffu);
}

static void writeNode(unsigned page,
                      uint64_t parentList,
                      uint64_t argument,
                      uint64_t name,
                      uint32_t kind) {
    uint8_t *node = fileOffsetFor(SEGMENT_VA + page * PAGE_SIZE);
    memset(node, 0, PAGE_SIZE);
    write32(node + 0x14, kind);
    write32(node + 0x48, 1u);
    write64(node + 0x00, fixup(parentList, 6)); // +0x18
    write64(node + 0x18, fixup(argument, 4));   // +0x28
    write64(node + 0x28, fixup(name, 0));
}

static void writeString(uint64_t address, const char *string) {
    strcpy((char *)fileOffsetFor(address), string);
}

static void buildFixture(void) {
    memset(buffer, 0, sizeof(buffer));
    struct mach_header_64 *header = (struct mach_header_64 *)buffer;
    header->magic = MH_MAGIC_64;
    header->ncmds = 1;
    header->sizeofcmds = sizeof(struct fixupsCommand);
    struct fixupsCommand *command =
        (struct fixupsCommand *)(buffer + sizeof(*header));
    command->cmd = KRW_LC_DYLD_CHAINED_FIXUPS;
    command->cmdsize = sizeof(*command);
    command->dataoff = FIXUP_DATA;
    command->datasize = 0x800u;

    write32(buffer + FIXUP_DATA + 0, 0u);
    write32(buffer + FIXUP_DATA + 4, STARTS_OFFSET);
    write32(buffer + FIXUP_DATA + STARTS_OFFSET, 1u);
    write32(buffer + FIXUP_DATA + STARTS_OFFSET + 4, SEGMENT_RECORD);

    uint8_t *record =
        buffer + FIXUP_DATA + STARTS_OFFSET + SEGMENT_RECORD;
    write32(record + 0, 22u + (uint32_t)PAGE_COUNT * 2u);
    write16(record + 4, PAGE_SIZE);
    write16(record + 6, KRW_CHAINED_PTR_64_KERNEL_CACHE);
    write64(record + 8, 0u);
    write32(record + 16, 0u);
    write16(record + 20, PAGE_COUNT);
    for (unsigned page = 0; page < PAGE_COUNT; ++page) {
        write16(record + 22 + page * 2, page < 7 ? 0u : 0xffffu);
    }

    writeString(STR_TTL, "ttl");
    writeString(STR_IP, "ip");
    writeString(STR_INET, "inet");
    writeString(STR_NET, "net");
    writeString(STR_HLIM, "hlim");
    writeString(STR_IP6, "ip6");
    writeString(STR_INET6, "inet6");
    write32(fileOffsetFor(TTL_GLOBAL), 64u);
    write32(fileOffsetFor(HLIM_GLOBAL), 64u);
    write32(fileOffsetFor(TTL_GLOBAL_2), 64u);

    writeNode(0, LIST_A, TTL_GLOBAL, STR_TTL, 0xc0e00002u);
    writeNode(1, LIST_B, LIST_A, STR_IP, 0xc0e00001u);
    writeNode(2, LIST_C, LIST_B, STR_INET, 0xc0e00001u);
    writeNode(3, LIST_D, LIST_C, STR_NET, 0xc0e00001u);
    writeNode(4, LIST_E, HLIM_GLOBAL, STR_HLIM, 0xc0e00002u);
    writeNode(5, LIST_D, LIST_E, STR_IP6, 0xc0e00001u);
    writeNode(6, LIST_C, LIST_D, STR_INET6, 0xc0e00001u);
}

static int find(const char *name,
                const char *const *parents,
                size_t parentCount,
                uint64_t *result) {
    static const KRWSection strings = { STRINGS_VA, STRINGS_SIZE };
    KRWReader reader = { buffer, sizeof(buffer) };
    KRWImage root = {0};
    root.segmentCount = 1;
    strcpy(root.segments[0].name, "__DATA");
    root.segments[0].vmaddr = SEGMENT_VA;
    root.segments[0].vmsize = SEGMENT_SIZE;
    root.segments[0].fileoff = SEGMENT_FILEOFF;
    root.segments[0].filesize = SEGMENT_SIZE;
    root.segments[0].initprot = VM_PROT_READ | VM_PROT_WRITE;
    KRWImage kernel = root;
    strcpy(kernel.segments[0].name, "__TEXT");
    KRWCollection collection = {0};
    collection.root = root;
    collection.kernel = kernel;
    char reason[160] = {0};
    return KRWFindSysctlGlobal(&reader, &collection, &strings, name,
                               parents, parentCount, result,
                               reason, sizeof(reason));
}

int main(void) {
    static const char *const ttlParents[] = { "ip", "inet", "net" };
    static const char *const hlimParents[] = { "ip6", "inet6", "net" };
    uint64_t ttl = 0;
    uint64_t hlim = 0;
    buildFixture();
    if (find("ttl", ttlParents, 3, &ttl) != 0 || ttl != TTL_GLOBAL) {
        fprintf(stderr, "ttl lookup failed: %#llx\n",
                (unsigned long long)ttl);
        return 1;
    }
    if (find("hlim", hlimParents, 3, &hlim) != 0 || hlim != HLIM_GLOBAL) {
        fprintf(stderr, "hlim lookup failed: %#llx\n",
                (unsigned long long)hlim);
        return 1;
    }

    // A second valid ttl node makes the name ambiguous and must fail closed.
    uint8_t *record =
        buffer + FIXUP_DATA + STARTS_OFFSET + SEGMENT_RECORD;
    writeNode(7, LIST_A, TTL_GLOBAL_2, STR_TTL, 0xc0e00002u);
    write16(record + 22 + 7 * 2, 0u);
    if (find("ttl", ttlParents, 3, &ttl) == 0) {
        fprintf(stderr, "duplicate ttl node was accepted\n");
        return 1;
    }
    write16(record + 22 + 7 * 2, 0xffffu);

    // A node whose static value is not the XNU default is not trusted.
    write32(fileOffsetFor(TTL_GLOBAL), 63u);
    if (find("ttl", ttlParents, 3, &ttl) == 0) {
        fprintf(stderr, "ttl node with value 63 was accepted\n");
        return 1;
    }
    write32(fileOffsetFor(TTL_GLOBAL), 64u);

    puts("sysctl lookup ok");
    return 0;
}
