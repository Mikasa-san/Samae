// Part of Terminus, https://github.com/Revealer-team/Terminus
// Copyright (C) 2026 Terminus contributors. License: GPL-3.0.
// Modified for Terminus since 2026-12-26. See PROVENANCE.txt and
// LICENSE-Terminus-GPL-3.0.txt in Terminus/terminus.

#ifndef KRW_REMOTECALL_OFFSETS_24A94425_H
#define KRW_REMOTECALL_OFFSETS_24A94425_H

#include <dispatch/dispatch.h>
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include <sys/sysctl.h>

#include "build_alias.h"

extern uint64_t TerminusResolvedAllproc;
extern uint64_t TerminusResolvedPidHashDescriptor;
extern uint64_t TerminusResolvedPlatformTaskPolicy;
extern uint32_t TerminusResolvedProcTaskOffset;
extern uint32_t TerminusResolvedThreadTROOffset;
extern uint32_t TerminusResolvedThreadROTaskOffset;
extern uint32_t TerminusResolvedTaskSharedSlideOffset;

/*
 * iPhone19,4 / 24A94425 only.
 *
 * Every value below was checked in the exact full-fileset IDA database for
 * kernelcache.release.iPhone19,4.  This table is intentionally separate from
 * the older 24B156 preflight layout.
 */
typedef struct {
    uint64_t allproc;
    uint64_t pid_hash_descriptor;
    uint64_t platform_task_policy;

    uint32_t proc_list_next;
    uint32_t proc_ro;
    uint32_t proc_ro_ucred;
    uint32_t proc_pid;
    uint32_t proc_name;
    uint32_t proc_task;
    uint32_t proc_pid_hash_link;
    uint32_t proc_uthlist;
    uint32_t proc_sigacts;
    uint32_t proc_sigmask;
    uint32_t proc_sigignore;
    uint32_t proc_sigcatch;

    uint32_t task_threads;
    uint32_t task_map;
    uint32_t task_itk_space;
    uint32_t task_exc_guard;
    uint32_t task_map_access_flags;
    uint32_t task_shared_region_slide;

    uint32_t vm_map_pmap;

    uint32_t pmap_tte;
    uint32_t pmap_ttep;
    uint32_t pmap_min;
    uint32_t pmap_max;
    uint32_t pmap_pt_attr;

    uint32_t thread_task_threads;
    uint32_t thread_t_tro;
    uint32_t thread_options;
    uint32_t thread_machine_flags;
    uint32_t thread_control_port;
    uint32_t thread_machine_user_state;
    uint32_t thread_machine_kstackptr;
    uint32_t thread_machine_cpu_data;
    uint32_t thread_rop_pid;
    uint32_t thread_jop_pid;
    uint32_t thread_mutex_lck_mtx_data;
    uint32_t thread_ctid;
    uint32_t thread_mach_exc_os_reason;
    uint32_t thread_mach_exc_type;
    uint32_t thread_mach_exc_code;
    uint32_t thread_mach_exc_subcode;
    uint32_t thread_ipc_active;
    uint32_t thread_ast;
    uint32_t thread_size;

    uint32_t cpu_active_thread;
    uint32_t cpu_pending_ast;

    uint32_t uthread_siglist;
    uint32_t uthread_sigmask;
    uint32_t uthread_list;
    uint32_t thread_zone_element_size;

    uint32_t thread_ro_owner;
    uint32_t thread_ro_task;
    uint32_t thread_ro_exc_actions;
    // Decoded by the current core and filled by the live layout overlay.
    uint32_t thread_ro_proc;
    uint32_t proc_ro_task;
    uint32_t exception_action_size;
    uint64_t tro_lock_return;
    int32_t tro_spill_from_fp;

    uint32_t arm_kernel_saved_state_sp;

    uint32_t ipc_space_table;
    uint32_t ipc_entry_object;
    uint32_t ipc_entry_size;
    uint32_t ipc_port_kobject;
} KRWDuoRemoteCallOffsets;

// Returns the target's legacy table with the live 42-bit RemoteCall fields
// overlaid from rc_layout. All translation units share this effective copy.
const KRWDuoRemoteCallOffsets *KRWDuoRemoteCallOffsetsEffective(void);

static const KRWDuoRemoteCallOffsets kKRWDuoRemoteCallOffsets24A94425 = {
    /* proc_iterate / proc_find. */
    .allproc = 0xfffffe000b7cc840ULL,
    .pid_hash_descriptor = 0xfffffe000b883948ULL,
    /* convert_port_to_task policy gate at 0xfffffe000ac04838. */
    .platform_task_policy = 0xfffffe0007ee4d88ULL,

    .proc_list_next = 0x0,
    /* proc_ucred at 0xfffffe000b12bafc: proc->p_ro is a type-5
     * object, owned by the proc at +0x0, with cr_posix at +0x30. */
    .proc_ro = 0x18,
    .proc_ro_ucred = 0x30,
    .proc_pid = 0x60,
    /* 0xfffffe000b11cdfc / 0xfffffe000b11ce40. */
    .proc_name = 0x56d,
    .proc_task = 0x768,
    .proc_pid_hash_link = 0xa0,
    /* Live tagged-list and two-handler differential probes on this build. */
    .proc_uthlist = 0x90,
    .proc_sigacts = 0x190,
    .proc_sigmask = 0x548,
    .proc_sigignore = 0x54c,
    .proc_sigcatch = 0x550,

    /* Thread insertion at 0xfffffe000ac5cdcc. */
    .task_threads = 0x50,
    /* convert_port_to_map at 0xfffffe000ac05ecc. */
    .task_map = 0x28,
    .task_itk_space = 0x310,
    .task_exc_guard = 0x614,
    .task_map_access_flags = 0x6c8,
    /* task_exc_guard is followed by mach_header_vm_address, the I/O and
     * frozen-cseg queue heads, donates_own_pages, then this cached slide. */
    .task_shared_region_slide = 0x644,

    /* Exact authenticated chain at 0xfffffe000ad322fc:
     * task->map is +0x28 / discriminator 0x5ef8 and map->pmap is
     * +0x58 / discriminator 0x250c. */
    .vm_map_pmap = 0x58,

    /* struct pmap on this SPTM build.  The +0x8 ttep use is visible after
     * map->pmap authentication at 0xfffffe000ace388c. */
    .pmap_tte = 0x0,
    .pmap_ttep = 0x8,
    .pmap_min = 0x10,
    .pmap_max = 0x18,
    .pmap_pt_attr = 0x20,
    .thread_task_threads = 0x418,
    .thread_t_tro = 0x428,
    .thread_options = 0xc8,
    /* machine_thread_state_convert_{to,from}_user at
     * 0xfffffe000ad9a820 / 0xfffffe000ad9a4b0 tests bit 0 here before
     * touching the opaque ARM_THREAD_STATE64 pointer fields. */
    .thread_machine_flags = 0x100,
    /* Type-13 thread control port stored at 0xfffffe000ac03b04. */
    .thread_control_port = 0x460,
    /* machine_thread_set_state loads the authenticated arm_saved_state
     * pointer at 0xfffffe000ad9c9f0 before copying ARM_THREAD_STATE64. */
    .thread_machine_user_state = 0x110,
    /* machine_switch_context at 0xfffffe000ab842c8. */
    .thread_machine_kstackptr = 0x150,
    /* arm64e.x1 machine_switch_context at 0xfffffe000ab842c0 loads the
     * per-thread cpu_data pointer from +0x1b8, then publishes the incoming
     * thread at cpu_data+0x30.  This differs from the older A13 layout. */
    .thread_machine_cpu_data = 0x1b8,
    /* machine_thread_create at 0xfffffe000ad97e10. */
    .thread_rop_pid = 0x1d0,
    .thread_jop_pid = 0x1d8,
    /* thread_set_exception_ports lock at 0xfffffe000ac06f1c. */
    .thread_mutex_lck_mtx_data = 0x450,
    .thread_ctid = 0x500,
    /* guard exception setup at 0xfffffe000ac5e250. */
    .thread_mach_exc_os_reason = 0x3c8,
    .thread_mach_exc_type = 0x3cc,
    .thread_mach_exc_code = 0x3d0,
    .thread_mach_exc_subcode = 0x3d8,
    .thread_ipc_active = 0x443,
    .thread_ast = 0x444,
    /* `threads` zone startup at 0xfffffe000b460288 passes 0x7e8.
     * The live first-thread/first-uthread tagged-pointer delta is 0x5e8. */
    .thread_size = 0x5e8,

    /* Guard AST propagation at 0xfffffe000ac5e2f0 ORs the thread AST into
     * cpu_data.cpu_pending_ast at +0x4c. */
    .cpu_active_thread = 0x30,
    .cpu_pending_ast = 0x4c,

    /* uu_siglist and uu_list are live-probed.  uu_sigmask is the adjacent
     * exact-build layout inferred from the bounded structure sequence and is
     * not used until separately read back and validated. */
    .uthread_siglist = 0xf4,
    .uthread_sigmask = 0xfc,
    .uthread_list = 0x118,
    .thread_zone_element_size = 0x7e8,

    /* get_thread_ro / thread_set_exception_ports. */
    .thread_ro_owner = 0x0,
    .thread_ro_task = 0x28,
    .thread_ro_exc_actions = 0x30,

    .arm_kernel_saved_state_sp = 0x60,

    .ipc_space_table = 0x48,
    .ipc_entry_object = 0x0,
    .ipc_entry_size = 0x18,
    /* convert_port_to_thread at 0xfffffe000ac060bc. */
    .ipc_port_kobject = 0x50,
};

/*
 * iPhone12,3 / 24B156 (A13).  These are the live-verified offsets from the
 * Terminus 24B156 A13 RemoteCall record.  The 24B156 allproc value is the
 * iPhone12,3 static address; RCResolveProcByPID falls back to the allproc
 * walk because this generation has no verified smr_hash descriptor yet.
 * task_shared_region_slide is the verified A13/24B156 task offset (runtime
 * fallback; the Duo session also rediscovers it from the dyld slide).
 */
static const KRWDuoRemoteCallOffsets kKRWDuoRemoteCallOffsets24B156A13 = {
    .allproc = 0xfffffff00ad68200ULL,
    .pid_hash_descriptor = 0,
    .platform_task_policy = 0,

    .proc_list_next = 0x0,
    .proc_ro = 0x18,
    .proc_ro_ucred = 0x30,
    .proc_pid = 0x60,
    .proc_name = 0x55c,
    .proc_task = 0x768,
    .proc_pid_hash_link = 0,

    .task_threads = 0x50,
    .task_map = 0x28,
    .task_itk_space = 0x310,
    .task_exc_guard = 0x5ec,
    .task_shared_region_slide = 0x618,

    .vm_map_pmap = 0x58,
    .pmap_ttep = 0x8,

    .thread_task_threads = 0x3f8,
    .thread_t_tro = 0x408,
    .thread_options = 0xc8,
    .thread_machine_flags = 0x100,
    .thread_control_port = 0,
    .thread_machine_user_state = 0x108,
    .thread_machine_kstackptr = 0x150,
    .thread_machine_cpu_data = 0x1b0,
    .thread_rop_pid = 0x1c8,
    .thread_jop_pid = 0x1d0,
    .thread_mutex_lck_mtx_data = 0x430,
    .thread_ctid = 0x4d8,
    .thread_mach_exc_os_reason = 0x3a8,
    .thread_mach_exc_type = 0x3ac,
    .thread_mach_exc_code = 0x3b0,
    .thread_mach_exc_subcode = 0x3b8,
    .thread_ast = 0x424,

    .cpu_active_thread = 0x30,
    .cpu_pending_ast = 0x4c,

    .thread_ro_owner = 0x0,
    .thread_ro_task = 0x28,
    .thread_ro_exc_actions = 0x30,

    .arm_kernel_saved_state_sp = 0x60,

    .ipc_space_table = 0x48,
    .ipc_entry_object = 0x0,
    .ipc_entry_size = 0x18,
    .ipc_port_kobject = 0x50,
};

/* iPhone 12 family (iPhone13,1-13,4) / 24B156 — rcfinder draft from the
 * A14 24A446 target.  No allproc/platform policy; PID-hash only. */
static const KRWDuoRemoteCallOffsets kKRWDuoRemoteCallOffsets24B156A14 = {
    .allproc = 0,
    .pid_hash_descriptor = 0xfffffff00adb4368ULL,
    .platform_task_policy = 0,
    .proc_list_next = 0x0,
    .proc_ro = 0x18,
    .proc_ro_ucred = 0x30,
    .proc_pid = 0x60,
    .proc_name = 0x55c,
    .proc_task = 0,
    .proc_pid_hash_link = 0xa0,
    .proc_uthlist = 0x90,
    .proc_sigacts = 0x190,
    .proc_sigmask = 0x548,
    .proc_sigignore = 0x54c,
    .proc_sigcatch = 0x550,
    .task_threads = 0x50,
    .task_map = 0x28,
    .task_itk_space = 0x310,
    .task_exc_guard = 0x614,
    .task_map_access_flags = 0x6c8,
    .task_shared_region_slide = 0x4d4,
    .thread_task_threads = 0x400,
    .thread_t_tro = 0x408,
    .thread_options = 0xc8,
    .thread_machine_flags = 0x100,
    .thread_control_port = 0x448,
    .thread_machine_user_state = 0x110,
    .thread_machine_kstackptr = 0x150,
    .thread_machine_cpu_data = 0x1b0,
    .thread_rop_pid = 0x1c8,
    .thread_jop_pid = 0x1d0,
    .thread_mutex_lck_mtx_data = 0x430,
    .thread_ctid = 0x4e0,
    .thread_mach_exc_os_reason = 0x3b0,
    .thread_mach_exc_type = 0x3b4,
    .thread_mach_exc_code = 0x3b8,
    .thread_mach_exc_subcode = 0x3c0,
    .thread_ipc_active = 0x423,
    .thread_ast = 0x424,
    .thread_size = 0x5d0,
    .thread_zone_element_size = 0x7d0,
    .thread_ro_owner = 0x0,
    .thread_ro_task = 0x28,
    .thread_ro_exc_actions = 0x30,
    .arm_kernel_saved_state_sp = 0x60,
    .ipc_space_table = 0x48,
    .ipc_entry_object = 0x0,
    .ipc_entry_size = 0x18,
    .ipc_port_kobject = 0x50,
};

/*
 * The iPhone19,2 / 24A446 kernel has the same arm64e.x1 structure layout as
 * iPhone19,4 / 24A94425.  The corresponding code sites are instruction-for-
 * instruction matches at a -0x4000 VM shift.  Only these two late __DATA
 * globals move; the platform policy pointer remains at the same address.
 * Keep this as a separate exact target so neither tuple can silently accept a
 * future build.
 */
typedef enum {
    KRWDuoRemoteCallTargetUnsupported = 0,
    KRWDuoRemoteCallTarget24A94425,
    KRWDuoRemoteCallTarget24A446,
    KRWDuoRemoteCallTarget24A446H18,
    KRWDuoRemoteCallTarget24A446H18_5,
    KRWDuoRemoteCallTarget24A446H18Phone16,
    KRWDuoRemoteCallTarget24B156A13,
    KRWDuoRemoteCallTarget24B156A14,
    KRWDuoRemoteCallTarget24B156A15,
    KRWDuoRemoteCallTarget24B156A15_7,
    KRWDuoRemoteCallTarget24B156A15_6,
    KRWDuoRemoteCallTarget24B119A15,
    KRWDuoRemoteCallTarget24B119A15_7,
    KRWDuoRemoteCallTarget24B119A15_6,
    KRWDuoRemoteCallTarget24B119A13,
    KRWDuoRemoteCallTarget24B119A13Pro,
    KRWDuoRemoteCallTarget24B119A13_8,
    KRWDuoRemoteCallTarget24B156A13_1,
    KRWDuoRemoteCallTarget24B156A13Pro,
    KRWDuoRemoteCallTarget24B156A13_8,
    KRWDuoRemoteCallTarget24B119A16,
    KRWDuoRemoteCallTarget24B119A16Pro,
    KRWDuoRemoteCallTarget24B156A16,
    KRWDuoRemoteCallTarget24B156A16Pro,
    KRWDuoRemoteCallTarget24B119A17,
    KRWDuoRemoteCallTarget24B156A17,
    KRWDuoRemoteCallTarget24B119A18Pro,
    KRWDuoRemoteCallTarget24B5089gA18Pro,
    KRWDuoRemoteCallTarget24B119A18,
    KRWDuoRemoteCallTarget24B119A18_5,
    KRWDuoRemoteCallTarget24B156A18Pro,
    KRWDuoRemoteCallTarget24B156A18,
    KRWDuoRemoteCallTarget24B156A18_5,
    KRWDuoRemoteCallTarget24B119A19Pro,
    KRWDuoRemoteCallTarget24B119A19,
    KRWDuoRemoteCallTarget24B119A19Air,
    KRWDuoRemoteCallTarget24B119A19_5,
    KRWDuoRemoteCallTarget24B156A19_5,
    KRWDuoRemoteCallTarget24B119A20,
    KRWDuoRemoteCallTarget24B156A20,
    KRWDuoRemoteCallTarget24B156H18,
    KRWDuoRemoteCallTarget24A446H17Phone17_5,
    KRWDuoRemoteCallTarget24A446H17Phone17_1,
    KRWDuoRemoteCallTarget24B91034,
    KRWDuoRemoteCallTarget24A446ProMax,
    KRWDuoRemoteCallTarget24A446H18Phone14,
    KRWDuoRemoteCallTarget24A446H18Phone14_7,
    KRWDuoRemoteCallTarget24A446H18Phone14_6,
    KRWDuoRemoteCallTarget24A446H13Phone13_3,
    KRWDuoRemoteCallTarget24A446A13,
    KRWDuoRemoteCallTarget24A446A13Pro,
    KRWDuoRemoteCallTarget24A446A13_8,
    KRWDuoRemoteCallTarget24B156H18_3,
    KRWDuoRemoteCallTarget24B156H18Air,
    KRWDuoRemoteCallTarget24A446H18Air,
    KRWDuoRemoteCallTarget24A446Phone15,
    KRWDuoRemoteCallTarget24A446Phone14Pro,
    KRWDuoRemoteCallTarget24A446iPad14_5,
    KRWDuoRemoteCallTarget24B156iPad16_1,
    KRWDuoRemoteCallTarget24B156iPad17_1,
    KRWDuoRemoteCallTarget24A5390fIPad17_3,
    KRWDuoRemoteCallTarget24A446M1,
    KRWDuoRemoteCallTarget24A446iPad12_1,
    KRWDuoRemoteCallTarget24B156iPad12_1,
    KRWDuoRemoteCallTarget24A437iPad13_1,
    KRWDuoRemoteCallTarget24A446iPad13_18,
    KRWDuoRemoteCallTarget24B156iPad13_18,
    KRWDuoRemoteCallTarget24A446iPad13_4,
    KRWDuoRemoteCallTarget24A437iPad13_5,
    KRWDuoRemoteCallTarget24A446iPad13_6,
    KRWDuoRemoteCallTarget24A446iPad13_8,
    KRWDuoRemoteCallTarget24A446iPad14_1,
    KRWDuoRemoteCallTarget24A437iPad14_3,
    KRWDuoRemoteCallTarget24A435iPad14_8,
    KRWDuoRemoteCallTarget24A446iPad14_8,
    KRWDuoRemoteCallTarget24A437iPad15_3,
    KRWDuoRemoteCallTarget24A446iPad15_7,
    KRWDuoRemoteCallTarget24B119iPad15_7,
    KRWDuoRemoteCallTarget24B156iPad15_7,
    KRWDuoRemoteCallTarget24A437iPad16_1,
    KRWDuoRemoteCallTarget24A446iPad16_3,
    KRWDuoRemoteCallTarget24B156iPad16_3,
    KRWDuoRemoteCallTarget24A437iPad16_5,
    KRWDuoRemoteCallTarget24A446iPad16_6,
    KRWDuoRemoteCallTarget24A437iPad17_1,
    KRWDuoRemoteCallTarget24A446iPad17_1,
    KRWDuoRemoteCallTarget24B115iPhone16_2,
    KRWDuoRemoteCallTarget24B115iPhone17_2,
    KRWDuoRemoteCallTarget24B91020,
    KRWDuoRemoteCallTarget24B119iPad13_1,
/* FULL-MATRIX-ENUM begin */
    KRWDuoRemoteCallTarget24A435iPad13_1,
    KRWDuoRemoteCallTarget24A435iPad13_10,
    KRWDuoRemoteCallTarget24A435iPad13_16,
    KRWDuoRemoteCallTarget24A435iPad13_18,
    KRWDuoRemoteCallTarget24A435iPad14_1,
    KRWDuoRemoteCallTarget24A435iPad14_10,
    KRWDuoRemoteCallTarget24A435iPad14_3,
    KRWDuoRemoteCallTarget24A435iPad15_3,
    KRWDuoRemoteCallTarget24A435iPad15_7,
    KRWDuoRemoteCallTarget24A435iPad15_8,
    KRWDuoRemoteCallTarget24A435iPad16_1,
    KRWDuoRemoteCallTarget24A435iPad16_10,
    KRWDuoRemoteCallTarget24A435iPad16_3,
    KRWDuoRemoteCallTarget24A435iPad17_1,
    KRWDuoRemoteCallTarget24B115A13iPhone12_1,
    KRWDuoRemoteCallTarget24B115A13iPhone12_3,
    KRWDuoRemoteCallTarget24B115A13iPhone12_8,
    KRWDuoRemoteCallTarget24B115iPad12_1,
    KRWDuoRemoteCallTarget24B115iPad13_1,
    KRWDuoRemoteCallTarget24B115iPad13_10,
    KRWDuoRemoteCallTarget24B115iPad13_16,
    KRWDuoRemoteCallTarget24B115iPad13_18,
    KRWDuoRemoteCallTarget24B115iPad14_1,
    KRWDuoRemoteCallTarget24B115iPad14_10,
    KRWDuoRemoteCallTarget24B115iPad14_3,
    KRWDuoRemoteCallTarget24B115iPad15_3,
    KRWDuoRemoteCallTarget24B115iPad15_7,
    KRWDuoRemoteCallTarget24B115iPad15_8,
    KRWDuoRemoteCallTarget24B115iPad16_1,
    KRWDuoRemoteCallTarget24B115iPad16_10,
    KRWDuoRemoteCallTarget24B115iPad16_3,
    KRWDuoRemoteCallTarget24B115iPad17_1,
    KRWDuoRemoteCallTarget24B115iPhone13_1,
    KRWDuoRemoteCallTarget24B115iPhone14_2,
    KRWDuoRemoteCallTarget24B115iPhone14_6,
    KRWDuoRemoteCallTarget24B115iPhone14_7,
    KRWDuoRemoteCallTarget24B115iPhone15_2,
    KRWDuoRemoteCallTarget24B115iPhone15_4,
    KRWDuoRemoteCallTarget24B115iPhone17_3,
    KRWDuoRemoteCallTarget24B115iPhone17_5,
    KRWDuoRemoteCallTarget24B115iPhone18_1,
    KRWDuoRemoteCallTarget24B115iPhone18_3,
    KRWDuoRemoteCallTarget24B115iPhone18_4,
    KRWDuoRemoteCallTarget24B115iPhone18_5,
    KRWDuoRemoteCallTarget24B115iPhone19_2,
    KRWDuoRemoteCallTarget24B115iPhone19_3,
    KRWDuoRemoteCallTarget24B115iPhone19_7,
/* FULL-MATRIX-ENUM end */
/* IPAD19-B8-ENUM begin */
    KRWDuoRemoteCallTarget24B8120iPad19,
/* IPAD19-B8-ENUM end */
/* FINAL-GAPS-ENUM begin */
    KRWDuoRemoteCallTarget24A435iPad12_1,
    KRWDuoRemoteCallTarget24A435iPad8_9,
    KRWDuoRemoteCallTarget24B115iPad8_9,
/* FINAL-GAPS-ENUM end */
} KRWDuoRemoteCallTarget;

/* These run the A13 Legacy path (terminus_a13_legacy.m). From PR #163. */
static inline int KRWDuoRemoteCallTargetIsA13(KRWDuoRemoteCallTarget target)
{
    switch (target) {
        case KRWDuoRemoteCallTarget24B156A13:
        case KRWDuoRemoteCallTarget24B119A13:
        case KRWDuoRemoteCallTarget24B119A13Pro:
        case KRWDuoRemoteCallTarget24B119A13_8:
        case KRWDuoRemoteCallTarget24B156A13_1:
        case KRWDuoRemoteCallTarget24B156A13Pro:
        case KRWDuoRemoteCallTarget24B156A13_8:
        case KRWDuoRemoteCallTarget24A446A13:
        case KRWDuoRemoteCallTarget24A446A13Pro:
        case KRWDuoRemoteCallTarget24A446A13_8:
        /* FULL-MATRIX-A13 begin */
        case KRWDuoRemoteCallTarget24B115A13iPhone12_1:
        case KRWDuoRemoteCallTarget24B115A13iPhone12_3:
        case KRWDuoRemoteCallTarget24B115A13iPhone12_8:
        /* FULL-MATRIX-A13 end */
            return 1;
        default:
            return 0;
    }
}

static inline int KRWDuoSystemValueEquals(const char *name,
                                          const char *expected)
{
    char value[64] = {0};
    size_t size = sizeof(value);
    if (sysctlbyname(name, value, &size, NULL, 0) != 0 || size == 0 ||
        size > sizeof(value)) {
        return 0;
    }
    value[sizeof(value) - 1] = '\0';
    return strcmp(value, expected) == 0;
}

// Like comparing kern.osversion, but iOS 27.0 devices whose kernel is identical
// to 27.0.1 also match "24A446".
static inline int KRWDuoOffsetsBuildEquals(const char *expected)
{
    char machine[64] = {0};
    char build[64] = {0};
    size_t machineSize = sizeof(machine) - 1;
    size_t buildSize = sizeof(build) - 1;
    if (sysctlbyname("hw.machine", machine, &machineSize, NULL, 0) != 0 ||
        sysctlbyname("kern.osversion", build, &buildSize, NULL, 0) != 0) {
        return 0;
    }
    return strcmp(KRWOffsetsBuild(machine, build), expected) == 0;
}

static inline KRWDuoRemoteCallTarget KRWDuoRemoteCallCurrentTarget(void)
{
    static dispatch_once_t once;
    static KRWDuoRemoteCallTarget target;
    dispatch_once(&once, ^{
        /* FINAL-GAPS-TARGETS begin */
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad12,1") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad12,1") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad12,2") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad12,2") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))) {
                target = KRWDuoRemoteCallTarget24A435iPad12_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad8,10") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,10") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,10") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,11") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,11") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,11") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,12") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,12") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,12") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,9") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,9") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,9") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))) {
                target = KRWDuoRemoteCallTarget24A435iPad8_9;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad12,2") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))) {
                target = KRWDuoRemoteCallTarget24A446iPad12_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad8,10") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,10") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,10") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,11") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,11") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,11") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,12") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,12") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,12") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,9") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,9") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad8,9") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))) {
                target = KRWDuoRemoteCallTarget24B115iPad8_9;
                return;
            }
        /* FINAL-GAPS-TARGETS end */
        /* IPAD19-B8-TARGETS begin */
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad19,1") ||
                 KRWDuoSystemValueEquals("hw.machine", "iPad19,2")) &&
                (KRWDuoOffsetsBuildEquals("24B8120") ||
                 KRWDuoOffsetsBuildEquals("24B8156"))) {
                target = KRWDuoRemoteCallTarget24B8120iPad19;
                return;
            }
        /* IPAD19-B8-TARGETS end */
        /* FULL-MATRIX-TARGETS begin */
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad13,1") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,1") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,2") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,2") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))) {
                target = KRWDuoRemoteCallTarget24A435iPad13_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad13,10") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,11") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,4") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,5") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,6") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,7") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,8") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,9") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))) {
                target = KRWDuoRemoteCallTarget24A435iPad13_10;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad13,16") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,17") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))) {
                target = KRWDuoRemoteCallTarget24A435iPad13_16;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad13,18") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,18") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,19") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,19") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))) {
                target = KRWDuoRemoteCallTarget24A435iPad13_18;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad14,1") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,1") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,2") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,2") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))) {
                target = KRWDuoRemoteCallTarget24A435iPad14_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad14,10") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,10") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,10") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,11") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,11") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,11") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,8") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,9") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))) {
                target = KRWDuoRemoteCallTarget24A435iPad14_10;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad14,3") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,4") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,5") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,6") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))) {
                target = KRWDuoRemoteCallTarget24A435iPad14_3;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad14,9") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))) {
                target = KRWDuoRemoteCallTarget24A435iPad14_8;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad15,3") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,3") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,4") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,4") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,5") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,5") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,6") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,6") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))) {
                target = KRWDuoRemoteCallTarget24A435iPad15_3;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad15,7") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,7") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))) {
                target = KRWDuoRemoteCallTarget24A435iPad15_7;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad15,8") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,8") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,8") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))) {
                target = KRWDuoRemoteCallTarget24A435iPad15_8;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad16,1") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,1") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,2") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,2") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))) {
                target = KRWDuoRemoteCallTarget24A435iPad16_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad16,10") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,10") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,10") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,11") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,11") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,11") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,8") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,8") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,8") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,9") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,9") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,9") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))) {
                target = KRWDuoRemoteCallTarget24A435iPad16_10;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad16,3") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,4") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,5") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,6") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))) {
                target = KRWDuoRemoteCallTarget24A435iPad16_3;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad17,1") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad17,2") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad17,3") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad17,4") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))) {
                target = KRWDuoRemoteCallTarget24A435iPad17_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad13,2") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))) {
                target = KRWDuoRemoteCallTarget24A437iPad13_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad13,10") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,11") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,4") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,6") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,7") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,8") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,9") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))) {
                target = KRWDuoRemoteCallTarget24A437iPad13_5;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad14,4") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,5") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,6") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))) {
                target = KRWDuoRemoteCallTarget24A437iPad14_3;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad15,4") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,5") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,6") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))) {
                target = KRWDuoRemoteCallTarget24A437iPad15_3;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad16,2") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))) {
                target = KRWDuoRemoteCallTarget24A437iPad16_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad16,3") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,4") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,6") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))) {
                target = KRWDuoRemoteCallTarget24A437iPad16_5;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad17,2") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad17,3") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad17,4") && KRWDuoSystemValueEquals("kern.osversion", "24A437"))) {
                target = KRWDuoRemoteCallTarget24A437iPad17_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone19,2") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPhone19,7") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))) {
                target = KRWDuoRemoteCallTarget24A446;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone19,3") && KRWDuoSystemValueEquals("kern.osversion", "24A435"))) {
                target = KRWDuoRemoteCallTarget24A446ProMax;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad13,19") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))) {
                target = KRWDuoRemoteCallTarget24A446iPad13_18;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad13,10") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,11") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,5") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,7") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,9") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))) {
                target = KRWDuoRemoteCallTarget24A446iPad13_4;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad14,2") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))) {
                target = KRWDuoRemoteCallTarget24A446iPad14_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad14,3") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,6") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))) {
                target = KRWDuoRemoteCallTarget24A446iPad14_5;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad14,9") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))) {
                target = KRWDuoRemoteCallTarget24A446iPad14_8;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad16,4") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,5") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))) {
                target = KRWDuoRemoteCallTarget24A446iPad16_3;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad17,2") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad17,3") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad17,4") && KRWDuoSystemValueEquals("kern.osversion", "24A446"))) {
                target = KRWDuoRemoteCallTarget24A446iPad17_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone12,1") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115A13iPhone12_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone12,3") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPhone12,5") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115A13iPhone12_3;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone12,8") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115A13iPhone12_8;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad12,1") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad12,1") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad12,2") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad12,2") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))) {
                target = KRWDuoRemoteCallTarget24B115iPad12_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad13,1") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,1") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,2") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,2") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))) {
                target = KRWDuoRemoteCallTarget24B115iPad13_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad13,10") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,10") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,10") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,11") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,11") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,11") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,4") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,4") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,4") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,5") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,5") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,5") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,6") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,6") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,6") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,7") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,7") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,7") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,8") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,8") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,8") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,9") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,9") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,9") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))) {
                target = KRWDuoRemoteCallTarget24B115iPad13_10;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad13,16") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,16") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,16") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,17") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,17") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,17") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))) {
                target = KRWDuoRemoteCallTarget24B115iPad13_16;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad13,18") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,18") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,19") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad13,19") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))) {
                target = KRWDuoRemoteCallTarget24B115iPad13_18;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad14,1") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,1") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,1") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,2") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,2") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,2") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))) {
                target = KRWDuoRemoteCallTarget24B115iPad14_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad14,10") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,10") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,10") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,11") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,11") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,11") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,8") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,8") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,8") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,9") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,9") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,9") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))) {
                target = KRWDuoRemoteCallTarget24B115iPad14_10;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad14,3") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,3") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,3") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,4") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,4") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,4") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,5") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,5") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,5") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,6") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,6") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad14,6") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))) {
                target = KRWDuoRemoteCallTarget24B115iPad14_3;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad15,3") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,3") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,3") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,4") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,4") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,4") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,5") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,5") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,5") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,6") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,6") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,6") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))) {
                target = KRWDuoRemoteCallTarget24B115iPad15_3;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad15,7") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115iPad15_7;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad15,8") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,8") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad15,8") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))) {
                target = KRWDuoRemoteCallTarget24B115iPad15_8;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad16,1") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,1") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,2") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,2") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))) {
                target = KRWDuoRemoteCallTarget24B115iPad16_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad16,10") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,10") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,10") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,11") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,11") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,11") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,8") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,8") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,8") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,9") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,9") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,9") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))) {
                target = KRWDuoRemoteCallTarget24B115iPad16_10;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad16,3") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,3") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,4") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,4") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,5") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,5") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,6") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,6") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))) {
                target = KRWDuoRemoteCallTarget24B115iPad16_3;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad17,1") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad17,1") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad17,2") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad17,2") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad17,3") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad17,3") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad17,4") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad17,4") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))) {
                target = KRWDuoRemoteCallTarget24B115iPad17_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone13,1") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPhone13,2") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPhone13,3") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPhone13,4") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115iPhone13_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone14,2") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPhone14,3") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPhone14,4") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPhone14,5") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115iPhone14_2;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone14,6") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115iPhone14_6;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone14,7") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPhone14,8") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115iPhone14_7;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone15,2") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPhone15,3") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115iPhone15_2;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone15,4") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPhone15,5") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115iPhone15_4;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone16,1") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115iPhone16_2;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone17,1") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPhone17,4") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115iPhone17_2;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone17,3") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115iPhone17_3;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone17,5") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115iPhone17_5;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone18,1") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPhone18,2") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115iPhone18_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone18,3") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115iPhone18_3;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone18,4") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115iPhone18_4;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone18,5") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115iPhone18_5;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone19,2") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115iPhone19_2;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone19,3") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115iPhone19_3;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPhone19,7") && KRWDuoSystemValueEquals("kern.osversion", "24B115"))) {
                target = KRWDuoRemoteCallTarget24B115iPhone19_7;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad13,2") && KRWDuoSystemValueEquals("kern.osversion", "24B119"))) {
                target = KRWDuoRemoteCallTarget24B119iPad13_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad12,2") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))) {
                target = KRWDuoRemoteCallTarget24B156iPad12_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad13,19") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))) {
                target = KRWDuoRemoteCallTarget24B156iPad13_18;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad16,2") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))) {
                target = KRWDuoRemoteCallTarget24B156iPad16_1;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad16,4") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,5") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad16,6") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))) {
                target = KRWDuoRemoteCallTarget24B156iPad16_3;
                return;
            }
            if ((KRWDuoSystemValueEquals("hw.machine", "iPad17,2") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))
            || (KRWDuoSystemValueEquals("hw.machine", "iPad17,3") && KRWDuoSystemValueEquals("kern.osversion", "24B156"))) {
                target = KRWDuoRemoteCallTarget24B156iPad17_1;
                return;
            }
        /* FULL-MATRIX-TARGETS end */
        if (KRWDuoSystemValueEquals("hw.machine", "iPad12,1") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A446")) {
            target = KRWDuoRemoteCallTarget24A446iPad12_1;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad12,1") &&
            KRWDuoSystemValueEquals("kern.osversion", "24B156")) {
            target = KRWDuoRemoteCallTarget24B156iPad12_1;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad13,1") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A437")) {
            target = KRWDuoRemoteCallTarget24A437iPad13_1;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad13,18") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A446")) {
            target = KRWDuoRemoteCallTarget24A446iPad13_18;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad13,18") &&
            KRWDuoSystemValueEquals("kern.osversion", "24B156")) {
            target = KRWDuoRemoteCallTarget24B156iPad13_18;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad13,4") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A446")) {
            target = KRWDuoRemoteCallTarget24A446iPad13_4;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad13,5") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A437")) {
            target = KRWDuoRemoteCallTarget24A437iPad13_5;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad13,6") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A446")) {
            target = KRWDuoRemoteCallTarget24A446iPad13_6;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad13,8") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A446")) {
            target = KRWDuoRemoteCallTarget24A446iPad13_8;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad14,1") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A446")) {
            target = KRWDuoRemoteCallTarget24A446iPad14_1;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad14,3") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A437")) {
            target = KRWDuoRemoteCallTarget24A437iPad14_3;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad14,8") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A435")) {
            target = KRWDuoRemoteCallTarget24A435iPad14_8;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad14,8") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A446")) {
            target = KRWDuoRemoteCallTarget24A446iPad14_8;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad15,3") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A437")) {
            target = KRWDuoRemoteCallTarget24A437iPad15_3;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad15,7") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A446")) {
            target = KRWDuoRemoteCallTarget24A446iPad15_7;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad15,7") &&
            KRWDuoSystemValueEquals("kern.osversion", "24B119")) {
            target = KRWDuoRemoteCallTarget24B119iPad15_7;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad15,7") &&
            KRWDuoSystemValueEquals("kern.osversion", "24B156")) {
            target = KRWDuoRemoteCallTarget24B156iPad15_7;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad16,1") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A437")) {
            target = KRWDuoRemoteCallTarget24A437iPad16_1;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad16,3") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A446")) {
            target = KRWDuoRemoteCallTarget24A446iPad16_3;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad16,3") &&
            KRWDuoSystemValueEquals("kern.osversion", "24B156")) {
            target = KRWDuoRemoteCallTarget24B156iPad16_3;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad16,5") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A437")) {
            target = KRWDuoRemoteCallTarget24A437iPad16_5;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad16,6") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A446")) {
            target = KRWDuoRemoteCallTarget24A446iPad16_6;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad17,1") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A437")) {
            target = KRWDuoRemoteCallTarget24A437iPad17_1;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad17,1") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A446")) {
            target = KRWDuoRemoteCallTarget24A446iPad17_1;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone16,2") &&
            KRWDuoSystemValueEquals("kern.osversion", "24B115")) {
            target = KRWDuoRemoteCallTarget24B115iPhone16_2;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone17,2") &&
            KRWDuoSystemValueEquals("kern.osversion", "24B115")) {
            target = KRWDuoRemoteCallTarget24B115iPhone17_2;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone19,4") &&
            KRWDuoSystemValueEquals("kern.osversion", "24B91020")) {
            target = KRWDuoRemoteCallTarget24B91020;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad14,4") &&
            KRWDuoSystemValueEquals("kern.osversion", "24A446")) {
            target = KRWDuoRemoteCallTarget24A446iPad14_5;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad17,4") &&
            KRWDuoSystemValueEquals("kern.osversion", "24B156")) {
            target = KRWDuoRemoteCallTarget24B156iPad17_1;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad13,1") &&
            KRWDuoSystemValueEquals("kern.osversion", "24B119")) {
            target = KRWDuoRemoteCallTarget24B119iPad13_1;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone19,4") &&
            (KRWDuoSystemValueEquals("kern.osversion", "24A94425") ||
             KRWDuoSystemValueEquals("kern.osversion", "24A94232"))) {
            // The factory-preinstalled 24A94232 build shares the same
            // xnu-13432.2.10~176 kernel and arm64e.x1 layout as 24A94425.
            target = KRWDuoRemoteCallTarget24A94425;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone19,2") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone19,7")) &&
                   KRWDuoOffsetsBuildEquals("24A446")) {
            target = KRWDuoRemoteCallTarget24A446;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone18,1") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone18,2") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone18,3")) &&
                   KRWDuoOffsetsBuildEquals("24A446")) {
            target = KRWDuoRemoteCallTarget24A446H18;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone18,5") &&
                   KRWDuoOffsetsBuildEquals("24A446")) {
            target = KRWDuoRemoteCallTarget24A446H18_5;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone16,2") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone16,1")) &&
                   KRWDuoOffsetsBuildEquals("24A446")) {
            // iPhone16,1 (15 Pro) and iPhone16,2 (15 Pro Max) share the exact
            // 24A446 kernelcache, so they use one RemoteCall block.
            target = KRWDuoRemoteCallTarget24A446H18Phone16;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone12,3") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone12,5")) &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156A13Pro;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone13,1") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone13,2") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone13,3") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone13,4")) &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156A14;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone13,1") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone13,2") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone13,3") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone13,4")) &&
                   KRWDuoOffsetsBuildEquals("24B119")) {
            target = KRWDuoRemoteCallTarget24B156A14;
        /* A15 iPhone 13/13 mini/13 Pro/13 Pro Max (iPhone14,2-14,5) on
         * 27.2.1 (24B156) and 27.2 (24B119).  The exact kernelcache groups
         * were extracted and compared per build. */
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone14,2") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone14,3") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone14,4") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone14,5")) &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156A15;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone14,6") &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156A15_6;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone14,7") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone14,8")) &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156A15_7;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone14,2") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone14,3") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone14,4") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone14,5")) &&
                   KRWDuoOffsetsBuildEquals("24B119")) {
            target = KRWDuoRemoteCallTarget24B119A15;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone14,6") &&
                   KRWDuoOffsetsBuildEquals("24B119")) {
            target = KRWDuoRemoteCallTarget24B119A15_6;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone14,7") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone14,8")) &&
                   KRWDuoOffsetsBuildEquals("24B119")) {
            target = KRWDuoRemoteCallTarget24B119A15_7;
        /* iPhone 17 Pro Max (iPhone18,2 / 24B156) — Terminus PR #8 by @elixss; unverified.
         * iPhone 17 Pro (iPhone18,1 / 24B156), same offsets — PR #26 by @KieranK07; unverified here. */
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone18,1") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone18,2")) &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156H18;
        /* iPhone 17 (iPhone18,3 / 24B156) — Terminus PR #34 by @Dolos311;
         * its own kernelcache, distinct from iPhone18,1/18,2 on this build. */
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone18,3") &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156H18_3;
        /* iPhone Air (iPhone18,4 / 24B156) — Fluidity PR #4 by the author of
         * Terminus PR #38; its own kernelcache. */
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone18,4") &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156H18Air;
        /* iPhone Air (iPhone18,4 / 24A446) — Cheese333334/terminus-iphone-air. */
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone18,4") &&
                   KRWDuoOffsetsBuildEquals("24A446")) {
            target = KRWDuoRemoteCallTarget24A446H18Air;
        /* iPhone 16e (iPhone17,5 / 24A446) — Terminus PR #13 by @amania-Jailbreak; unverified. */
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone17,5") &&
                   KRWDuoOffsetsBuildEquals("24A446")) {
            target = KRWDuoRemoteCallTarget24A446H17Phone17_5;
        /* iPhone 16 Pro (iPhone17,1 / 24A446) — PR #10 by @Danoninko; tested by its author. */
        /* iPhone 16 Pro Max (iPhone17,2) and iPhone 16 (iPhone17,3): identical
         * 24A446 kernelcache, same offsets; not run on those phones. */
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone17,1") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone17,2") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone17,3") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone17,4")) &&
                   KRWDuoOffsetsBuildEquals("24A446")) {
            target = KRWDuoRemoteCallTarget24A446H17Phone17_1;
        /* iPhone Air (iPhone19,4 / 24B91034) — Terminus PR #17 by @TheAndersMadsen; unverified. */
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone19,4") &&
                   KRWDuoSystemValueEquals("kern.osversion", "24B91034")) {
            target = KRWDuoRemoteCallTarget24B91034;
        /* iPhone 17 Pro (iPhone19,3 / 24A446) — Terminus PR #21 by @0xS4D; unverified. */
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone19,3") &&
                   KRWDuoOffsetsBuildEquals("24A446")) {
            target = KRWDuoRemoteCallTarget24A446ProMax;
        /* iPhone 13 Pro (iPhone14,2 / 24A446) — Terminus PR #22 by @WuChen33417; unverified.
         * iPhone 13 Pro Max (iPhone14,3): identical 24A446 kernelcache, same
         * offsets; not run on that phone. */
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone14,2") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone14,3") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone14,4") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone14,5")) &&
                   KRWDuoOffsetsBuildEquals("24A446")) {
            target = KRWDuoRemoteCallTarget24A446H18Phone14;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone14,7") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone14,8")) &&
                   KRWDuoOffsetsBuildEquals("24A446")) {
            target = KRWDuoRemoteCallTarget24A446H18Phone14_7;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone14,6") &&
                   KRWDuoOffsetsBuildEquals("24A446")) {
            target = KRWDuoRemoteCallTarget24A446H18Phone14_6;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone12,1") &&
                   KRWDuoOffsetsBuildEquals("24A446")) {
            target = KRWDuoRemoteCallTarget24A446A13;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone12,3") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone12,5")) &&
                   KRWDuoOffsetsBuildEquals("24A446")) {
            target = KRWDuoRemoteCallTarget24A446A13Pro;
        /* All iPhone 12 models on 24A446 share the byte-identical A14
         * kernelcache (raw SHA-256 76e0da78...), so they use one row. */
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone13,1") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone13,2") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone13,3") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone13,4")) &&
                   KRWDuoOffsetsBuildEquals("24A446")) {
            target = KRWDuoRemoteCallTarget24A446H13Phone13_3;
        /* iPhone 15 (iPhone15,4 / 24A446) — Terminus PR #51 by @MakrSas. */
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone15,4") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone15,5")) &&
                   KRWDuoOffsetsBuildEquals("24A446")) {
            target = KRWDuoRemoteCallTarget24A446Phone15;
        /* iPhone 14 Pro and 14 Pro Max: identical 24A446 kernelcache. */
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone15,2") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone15,3")) &&
                   KRWDuoOffsetsBuildEquals("24A446")) {
            target = KRWDuoRemoteCallTarget24A446Phone14Pro;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone12,1") &&
                   KRWDuoOffsetsBuildEquals("24B119")) {
            target = KRWDuoRemoteCallTarget24B119A13;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone12,3") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone12,5")) &&
                   KRWDuoOffsetsBuildEquals("24B119")) {
            target = KRWDuoRemoteCallTarget24B119A13Pro;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone12,8") &&
                   KRWDuoOffsetsBuildEquals("24B119")) {
            target = KRWDuoRemoteCallTarget24B119A13_8;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone12,1") &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156A13_1;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone12,8") &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156A13_8;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone15,2") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone15,3")) &&
                   KRWDuoOffsetsBuildEquals("24B119")) {
            target = KRWDuoRemoteCallTarget24B119A16Pro;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone15,4") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone15,5")) &&
                   KRWDuoOffsetsBuildEquals("24B119")) {
            target = KRWDuoRemoteCallTarget24B119A16;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone15,2") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone15,3")) &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156A16Pro;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone15,4") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone15,5")) &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156A16;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone16,1") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone16,2")) &&
                   KRWDuoOffsetsBuildEquals("24B119")) {
            target = KRWDuoRemoteCallTarget24B119A17;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone16,1") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone16,2")) &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156A17;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone17,1") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone17,2") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone17,4")) &&
                   KRWDuoOffsetsBuildEquals("24B119")) {
            target = KRWDuoRemoteCallTarget24B119A18Pro;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone17,2") &&
                   KRWDuoSystemValueEquals("kern.osversion", "24B5089g")) {
            target = KRWDuoRemoteCallTarget24B5089gA18Pro;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone17,3") &&
                   KRWDuoOffsetsBuildEquals("24B119")) {
            target = KRWDuoRemoteCallTarget24B119A18;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone17,5") &&
                   KRWDuoOffsetsBuildEquals("24B119")) {
            target = KRWDuoRemoteCallTarget24B119A18_5;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone17,1") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone17,2") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone17,4")) &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156A18Pro;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone17,3") &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156A18;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone17,5") &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156A18_5;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone18,1") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone18,2")) &&
                   KRWDuoOffsetsBuildEquals("24B119")) {
            target = KRWDuoRemoteCallTarget24B119A19Pro;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone18,3") &&
                   KRWDuoOffsetsBuildEquals("24B119")) {
            target = KRWDuoRemoteCallTarget24B119A19;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone18,4") &&
                   KRWDuoOffsetsBuildEquals("24B119")) {
            target = KRWDuoRemoteCallTarget24B119A19Air;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone18,5") &&
                   KRWDuoOffsetsBuildEquals("24B119")) {
            target = KRWDuoRemoteCallTarget24B119A19_5;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone18,5") &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156A19_5;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone19,2") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone19,3") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone19,7")) &&
                   KRWDuoOffsetsBuildEquals("24B119")) {
            target = KRWDuoRemoteCallTarget24B119A20;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPhone19,2") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone19,3") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPhone19,7")) &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156A20;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPhone12,8") &&
                   KRWDuoOffsetsBuildEquals("24A446")) {
            target = KRWDuoRemoteCallTarget24A446A13_8;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad14,5") &&
                   KRWDuoOffsetsBuildEquals("24A446")) {
            target = KRWDuoRemoteCallTarget24A446iPad14_5;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad16,1") &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156iPad16_1;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad17,1") &&
                   KRWDuoOffsetsBuildEquals("24B156")) {
            target = KRWDuoRemoteCallTarget24B156iPad17_1;
        } else if (KRWDuoSystemValueEquals("hw.machine", "iPad17,3") &&
                   KRWDuoOffsetsBuildEquals("24A5390f")) {
            target = KRWDuoRemoteCallTarget24A5390fIPad17_3;
        } else if ((KRWDuoSystemValueEquals("hw.machine", "iPad13,16") ||
                    KRWDuoSystemValueEquals("hw.machine", "iPad13,17")) &&
                   KRWDuoOffsetsBuildEquals("24A446")) {
            target = KRWDuoRemoteCallTarget24A446M1;
        } else {
            target = KRWDuoRemoteCallTargetUnsupported;
        }
    });
    return target;
}

static inline const KRWDuoRemoteCallOffsets *
KRWDuoRemoteCallOffsetsForCurrentTarget(void)
{
    KRWDuoRemoteCallTarget target = KRWDuoRemoteCallCurrentTarget();
    if (target == KRWDuoRemoteCallTarget24A94425) {
        return &kKRWDuoRemoteCallOffsets24A94425;
    }
    if (target == KRWDuoRemoteCallTarget24B156A13) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24B156A13;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide =
                TerminusResolvedTaskSharedSlideOffset;
        }
        return &offsets;
    }
    if (target == KRWDuoRemoteCallTarget24A446A13) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            /* iPhone12,1 / 24A446.  allproc came from the A13 24B156
             * reference; PID hash and thread/IPC fields from the
             * rcfinder draft against the full A14 24A446 reference. */
            offsets.allproc = UINT64_C(0xfffffff00ad18140);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ad56f88);
            offsets.platform_task_policy = 0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x5ec;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x540;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x408;
            offsets.thread_task_threads = 0x3f8;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_machine_user_state = 0x108;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4d8;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ro_task = 0x28;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        return &offsets;
    }
    if (target == KRWDuoRemoteCallTarget24A446A13Pro) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            /* iPhone12,3/12,5 / 24A446 — as above, shared kernel. */
            offsets.allproc = UINT64_C(0xfffffff00ad24140);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ad62f88);
            offsets.platform_task_policy = 0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x5ec;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x540;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x408;
            offsets.thread_task_threads = 0x3f8;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_machine_user_state = 0x108;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4d8;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ro_task = 0x28;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        return &offsets;
    }
    if (target == KRWDuoRemoteCallTarget24B156A14) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24B156A14;
        });
        return &offsets;
    }
    /* A15 iPhone 13/13 mini/13 Pro/13 Pro Max (iPhone14,2-14,5) / 24B156 —
     * rcfinder draft from 24A446H18Phone14 against the exact 24B156
     * kernelcache.  PID-hash-only; allproc and platform policy stay zero. */
    if (target == KRWDuoRemoteCallTarget24B156A15) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = 0;
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00adf42d8);
            offsets.platform_task_policy = 0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0;
            offsets.task_itk_space = 0x310;
            offsets.task_shared_region_slide = 0x648;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x410;
            offsets.thread_task_threads = 0x400;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone 14 / 14 Plus (iPhone14,7/14,8) / 24B156 — the exact kernelcache
     * is shared per build; rcfinder draft from 24A446H18Phone14_7. */
    if (target == KRWDuoRemoteCallTarget24B156A15_7) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = 0;
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00add42d8);
            offsets.platform_task_policy = 0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0;
            offsets.task_itk_space = 0x310;
            offsets.task_shared_region_slide = 0x648;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x410;
            offsets.thread_task_threads = 0x400;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone SE 3 (iPhone14,6) / 24B156 — own kernelcache; rcfinder draft
     * from 24A446H18Phone14_6. */
    if (target == KRWDuoRemoteCallTarget24B156A15_6) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = 0;
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ae402d8);
            offsets.platform_task_policy = 0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0;
            offsets.task_itk_space = 0x310;
            offsets.task_shared_region_slide = 0x648;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x410;
            offsets.thread_task_threads = 0x400;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* The four 24B119 A15 targets are separate because the 24B119 kernelcache
     * has a different SHA-256 from 24B156 even though the rcfinder fields
     * currently agree.  PID-hash-only; allproc/platform policy stay zero. */
    if (target == KRWDuoRemoteCallTarget24B119A15) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = 0;
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00adf42d8);
            offsets.platform_task_policy = 0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0;
            offsets.task_itk_space = 0x310;
            offsets.task_shared_region_slide = 0x648;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x410;
            offsets.thread_task_threads = 0x400;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    if (target == KRWDuoRemoteCallTarget24B119A15_7) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = 0;
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00add42d8);
            offsets.platform_task_policy = 0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0;
            offsets.task_itk_space = 0x310;
            offsets.task_shared_region_slide = 0x648;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x410;
            offsets.thread_task_threads = 0x400;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    if (target == KRWDuoRemoteCallTarget24B119A15_6) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = 0;
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ae402d8);
            offsets.platform_task_policy = 0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0;
            offsets.task_itk_space = 0x310;
            offsets.task_shared_region_slide = 0x648;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x410;
            offsets.thread_task_threads = 0x400;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    if (target == KRWDuoRemoteCallTarget24A446) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b7c8840);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b87f948);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007ee4d88);
        });
        return &offsets;
    }
    if (target == KRWDuoRemoteCallTarget24A446H18) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            /* Exact iPhone18,1/24A446 matches.  proc_iterate begins at
             * 0xfffffe000b0f9554 and loads allproc at +0xfc.  proc_find
             * begins at 0xfffffe000b0f1bf8 and loads the PID descriptor at
             * +0x9c.  convert_port_to_task begins at 0xfffffe000abc9328 and
             * loads the platform policy pointer at +0x6c. */
            offsets.allproc = UINT64_C(0xfffffe000b79c840);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b853618);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007ea1600);
            /* Exact create-port path at 0xfffffe000abc8664 stores the
             * authenticated type-13 thread port at +0x458.  +0x460 is the
             * following zeroed qword pair on this H18 layout. */
            offsets.thread_control_port = 0x458;
            /* get_thread_ro at 0xfffffe000ac4b05c loads thread+0x420,
             * validates tro_owner at +0, and get_threadtask loads +0x28. */
            offsets.thread_t_tro = 0x420;
            offsets.thread_task_threads = 0x410;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e0;
            offsets.thread_zone_element_size = 0x7e0;
            /* Exact guard-delivery stores at 0xfffffe000ac23828..34. */
            offsets.thread_mach_exc_os_reason = 0x3c0;
            offsets.thread_mach_exc_type = 0x3c4;
            offsets.thread_mach_exc_code = 0x3c8;
            offsets.thread_mach_exc_subcode = 0x3d0;
        });
        return &offsets;
    }
    if (target == KRWDuoRemoteCallTarget24A446H18_5) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            /* iPhone18,5 / 24A446 (17e).  rcfinder from the 24A446H18
             * reference: thread/task geometry matches that reference; the
             * three globals move to the 17e kernelcache. */
            offsets.allproc = UINT64_C(0xfffffe000b8d4840);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b98b618);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007ebd600);
            offsets.thread_control_port = 0x458;
            offsets.thread_t_tro = 0x420;
            offsets.thread_task_threads = 0x410;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e0;
            offsets.thread_zone_element_size = 0x7e0;
            offsets.thread_mach_exc_os_reason = 0x3c0;
            offsets.thread_mach_exc_type = 0x3c4;
            offsets.thread_mach_exc_code = 0x3c8;
            offsets.thread_mach_exc_subcode = 0x3d0;
        });
        return &offsets;
    }
    if (target == KRWDuoRemoteCallTarget24A446H18Phone16) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            /* iPhone16,1 and iPhone16,2 / 24A446. The exact 24A446
             * profiles, like the 24A435 and 24A437 profiles, give allproc
             * 0xfffffff00b364580 and kernproc 0xfffffff007d93358. */
            offsets.allproc = UINT64_C(0xfffffff00b364580);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00b3a4208);
            offsets.platform_task_policy = 0;
            /* iPhone16,2 / 24A446 proc layout (xnu-8792/modern order):
             * p_list at 0x0 (le_next) / 0x8 (le_prev), p_pptr at 0x10,
             * p_proc_ro at 0x18, p_ppid at 0x20, p_pgrpid at 0x28,
             * p_pid at 0x60.  The task is not a direct field:
             * proc_ro->pr_task at +0x8 (or proc + proc_struct_size).
             * proc_task is derived at runtime and installed through
             * TerminusResolvedProcTaskOffset. */
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_pid = 0x60;
            /* p_comm, as on the other 39-bit 24A446 rows (iPhone17,5,
             * iPhone14,2) and the A13.  The base table's 0x56d is p_name on
             * the M-series 24A94425 kernel; inherited here it made the
             * SpringBoard by-name lookup miss (upstream Terminus issue #3). */
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0;
            offsets.task_itk_space = 0x310;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
            /* 24A446 thread layout follows the 24B156 (iPad16,1 / A17 Pro)
             * table: task_threads 0x400 (prev at 0x408, observed pointing at
             * task+0x50), t_tro 0x410. */
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x410;
            offsets.thread_task_threads = 0x400;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            // Checked in the 24A446 kernelcache: thread creation stores the task's
            // two keys here. The inherited 0x1d0/0x1d8 are the A19 fields.
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
        });
        if (TerminusResolvedProcTaskOffset) {
            offsets.proc_task = TerminusResolvedProcTaskOffset;
        }
        if (TerminusResolvedThreadTROOffset) {
            offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        }
        if (TerminusResolvedThreadROTaskOffset) {
            offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        }
        return &offsets;
    }
    /* iPhone 17 Pro Max (iPhone18,2 / 24B156) — community-submitted via Terminus PR #8 by @elixss; unverified. */
    if (target == KRWDuoRemoteCallTarget24B156H18) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            // Exact-build H18 layout, checked against the iPhone18,2/24B156
            // kernelcache and validated with a UI-free getpid RemoteCall.
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b7f4940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b8ab7f8);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007eb1600);
            // shared_region_update_task stores the 32-bit slide at +0x640
            // on this build; the inherited +0x644 reads zero.
            offsets.task_shared_region_slide = 0x640;
            offsets.thread_control_port = 0x458;
            offsets.thread_t_tro = 0x420;
            offsets.thread_task_threads = 0x410;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e0;
            offsets.thread_zone_element_size = 0x7e0;
            offsets.thread_mach_exc_os_reason = 0x3c0;
            offsets.thread_mach_exc_type = 0x3c4;
            offsets.thread_mach_exc_code = 0x3c8;
            offsets.thread_mach_exc_subcode = 0x3d0;
        });
        return &offsets;
    }

    /* iPhone 16e (iPhone17,5 / 24A446) — community-submitted via Terminus PR #13 by @amania-Jailbreak; unverified. */
    if (target == KRWDuoRemoteCallTarget24A446H17Phone17_5) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b79c280);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00b840308);
            offsets.platform_task_policy = 0;
            offsets.proc_ro = 0x18;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_task = 0x768;
            offsets.task_itk_space = 0x310;
            offsets.task_threads = 0x50;
            offsets.task_exc_guard = 0x614;
            offsets.thread_control_port = 0x450;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            // Checked in the 24A446 kernelcache: thread creation stores the task's
            // two keys here. The inherited 0x1d0/0x1d8 are the A19 fields.
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
        });
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone 16 Pro (iPhone17,1 / 24A446) — PR #10 by @Danoninko; its author
     * reports the SpringBoard session and a tweak (QuickLoader) working on
     * the phone, not yet run here. The iPhone17,5 H17 layout; allproc is the
     * shutdownwait-function global. The PID hash is off, as in the author's
     * tested setup, so processes are found by walking allproc. (Its
     * descriptor would be 0xfffffff00b834308: rcfinder, 10/10 sites.) */
    if (target == KRWDuoRemoteCallTarget24A446H17Phone17_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b790280);
            offsets.pid_hash_descriptor = 0;
            offsets.platform_task_policy = 0;
            offsets.proc_ro = 0x18;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_task = 0x768;
            offsets.task_itk_space = 0x310;
            offsets.task_threads = 0x50;
            offsets.task_exc_guard = 0x614;
            offsets.thread_control_port = 0x450;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            // Checked in the 24A446 kernelcache: thread creation stores the task's
            // two keys here. The inherited 0x1d0/0x1d8 are the A19 fields.
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
        });
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }

    /* iPhone Air (iPhone19,4 / 24B91034) — community-submitted via Terminus PR #17 by @TheAndersMadsen; unverified. */
    if (target == KRWDuoRemoteCallTarget24B91034) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            // Exact iPhone19,4 / 24B91034 (iOS 27.2.1) layout, checked in its
            // kernelcache.  The T8160 structure layout is the 24A94425 one;
            // only these two late __DATA globals, the platform policy pointer
            // and the task shared-region slide slot move.
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b820940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b8d7a28);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007ef0d88);
            // shared_region_update_task stores the 32-bit slide at +0x640 on
            // this build; the inherited +0x644 is the 27.1 slot.
            offsets.task_shared_region_slide = 0x640;
        });
        return &offsets;
    }

    /* iPhone 17 Pro (iPhone19,3 / 24A446) — community-submitted via Terminus PR #21 by @0xS4D; unverified. */
    if (target == KRWDuoRemoteCallTarget24A446ProMax) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b780840);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b837948);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007ee0d88);
        });
        return &offsets;
    }

    /* iPhone 15 (iPhone15,4 / 24A446) — Terminus PR #51 by @MakrSas; run on that phone
     * in the Terminus demo, not with Terminus. */
    if (target == KRWDuoRemoteCallTarget24A446Phone15) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00af58180);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00af97108);
            offsets.platform_task_policy = 0;
            // p_comm; the inherited 0x56d is p_name.
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_control_port = 0x448;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedProcTaskOffset) {
            offsets.proc_task = TerminusResolvedProcTaskOffset;
        }
        if (TerminusResolvedThreadTROOffset) {
            offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        }
        if (TerminusResolvedThreadROTaskOffset) {
            offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        }
        return &offsets;
    }

    /* iPhone 14 Pro and 14 Pro Max (iPhone15,2, iPhone15,3 / 24A446); not run with Terminus. */
    if (target == KRWDuoRemoteCallTarget24A446Phone14Pro) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            // The same kernel build as iPhone15,4 / 24A446 (equal LC_UUID), its data
            // segment 0x230000 lower: the same fields, with the globals moved by that much. The
            // PID hash descriptor was also found in proc_find of the kernelcache.
            offsets.allproc = UINT64_C(0xfffffff00ad28180);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ad67108);
            offsets.platform_task_policy = 0;
            // p_comm; the inherited 0x56d is p_name.
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_control_port = 0x448;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedProcTaskOffset) {
            offsets.proc_task = TerminusResolvedProcTaskOffset;
        }
        if (TerminusResolvedThreadTROOffset) {
            offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        }
        if (TerminusResolvedThreadROTaskOffset) {
            offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        }
        return &offsets;
    }

    /* iPhone 13 Pro (iPhone14,2 / 24A446) — community-submitted via Terminus PR #22 by @WuChen33417; unverified. */
    if (target == KRWDuoRemoteCallTarget24A446H18Phone14) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            /* iPhone14,2 / 24A446 (A15, T8110).  Every value below was
             * checked in the exact kernelcache.release.iphone14 image
             * extracted from iPhone14,2_27.0.1_24A446_Restore.ipsw
             * (decoded SHA-256 d99b7719...):
             *   pid_hash_descriptor: proc_find hashes p_pid at +0x60 with
             *     0x7feb352d/0x846ca68b and loads the descriptor at
             *     0xfffffff00adb41f8;
             *   task_threads 0x400 / t_tro 0x410: thread_create stores the
             *     thread_ro pointer at +0x410 and links task+0x50 with
             *     thread+0x400/+0x408;
             *   control_port 0x448, ipc_active 0x42b, ast 0x42c:
             *     thread_create's PACDA store and ipc_active bit update;
             *   ctid 0x4e8, mutex 0x438: lck_mtx fast path stores the
             *     current thread's ctid from tpidr_el1+0x4e8 into the
             *     target mutex at +0x438;
             *   mach_exc 0x3b0/0x3b4/0x3b8/0x3c0: the four consecutive
             *     stores in the guard AST path.
             * p_comm is at +0x55c and the 32-byte p_name at +0x56d; use
             * p_comm (always populated, 17 bytes) rather than p_name.
             * allproc: 0xfffffff00ad74580, from the proc_iterate
             * allproc/zombproc loops in this exact kernelcache (zombies are
             * walked from the adjacent 0xfffffff00ad74588 head), from
             * upstream Terminus #159 by @KirillxC; live-verified on
             * iPhone14,4/24A446 (sandbox escape and OTA writes). */
            offsets.allproc = UINT64_C(0xfffffff00ad74580);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00adb41f8);
            offsets.platform_task_policy = 0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0;
            offsets.task_itk_space = 0x310;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x410;
            offsets.thread_task_threads = 0x400;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            // Checked in the 24A446 kernelcache: thread creation stores the task's
            // two keys here. The inherited 0x1d0/0x1d8 are the A19 fields.
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedProcTaskOffset) {
            offsets.proc_task = TerminusResolvedProcTaskOffset;
        }
        if (TerminusResolvedThreadTROOffset) {
            offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        }
        if (TerminusResolvedThreadROTaskOffset) {
            offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        }
        return &offsets;
    }

    /* iPhone 14 / 14 Plus (iPhone14,7 / 14,8 / 24A446) — rcfinder draft
     * from the iPhone14,2 / 24A446 target.  A15 thread geometry; no allproc
     * consumer in these kernelcaches, so allproc/platform policy stay zero
     * and the verified PID-hash path is used. */
    if (target == KRWDuoRemoteCallTarget24A446H18Phone14_7) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = 0;
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ad941f8);
            offsets.platform_task_policy = 0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0;
            offsets.task_itk_space = 0x310;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x410;
            offsets.thread_task_threads = 0x400;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }

    /* iPhone SE 3 (iPhone14,6 / 24A446) — rcfinder draft from the
     * iPhone14,2 / 24A446 target; same PID-hash-only A15 layout. */
    if (target == KRWDuoRemoteCallTarget24A446H18Phone14_6) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = 0;
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00adfc1f8);
            offsets.platform_task_policy = 0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0;
            offsets.task_itk_space = 0x310;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x410;
            offsets.thread_task_threads = 0x400;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }

    /* iPhone 12 / 12 Pro (iPhone13,2 / iPhone13,3 / D53pAP) on 24A446.
     * Static A14/H13 derivation from kernelcache.release.iphone13, raw
     * SHA-256 76e0da7892f11a1ff7265cf217306c1211434682a2f398f6bfd7a042d7611fd4.
     * The A15 block is not a layout template for A14: rcfinder's untyped
     * votes repeated several A15 offsets where the A14 instructions show a
     * different location. Values below were either typed from
     * current_thread(), decoded from the relevant kernel instruction, or
     * derived from the A14 machine_thread_create/task_init code. Still a
     * static candidate for Terminus RemoteCall; the H13 K/R/W path itself
     * is runtime-validated on iPhone13,2. */
    if (target == KRWDuoRemoteCallTarget24A446H13Phone13_3) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ad34580);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ad73288);
            /* No verified platform task-policy bypass has been located for
             * this exact kernel. As on the validated iPhone14,2 row, zero
             * makes RemoteCall skip the optional policy bypass. */
            offsets.platform_task_policy = 0;

            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            /* No direct p_task field at this offset; RCDeriveProcTaskOffset
             * resolves proc_ro->pr_task at runtime. */
            offsets.proc_task = 0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;

            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            /* thread_create tests task+0x5f4 as an exception-guard bitfield;
             * task_init and the task-port path update the same word. */
            offsets.task_exc_guard = 0x5f4;
            offsets.task_map_access_flags = 0x6c8;
            /* task_init writes -1 at task+0x624; shared_region code later
             * stores the slide there and pairs it with task+0x628. */
            offsets.task_shared_region_slide = 0x624;

            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;

            /* New thread is linked into task+0x50 by stores to thread+0x3f8
             * (next) and +0x400 (prev); 0x3f8 is the task_threads link. */
            offsets.thread_task_threads = 0x3f8;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            /* PAC discriminator 0x3b2 authenticates thread+0x440. */
            offsets.thread_control_port = 0x440;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            /* machine_thread_create initializes the JOP key at thread+0x1d0;
             * the preceding ROP key is at +0x1c8 (A15 is +8 for both). */
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4e0;
            /* The guard path stores w25/w24 at +0x3a8/+0x3ac and the two
             * x-registers at +0x3b0/+0x3b8 (the A15 locations minus 8). */
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            /* 'threads' zone_init receives 0x788 on this kernel; the live
             * thread/uthread delta is inferred as 0x788-0x200 = 0x588.
             * These two fields are informational (probe/log) only. */
            offsets.thread_size = 0x588;

            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x788;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;

            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedProcTaskOffset) {
            offsets.proc_task = TerminusResolvedProcTaskOffset;
        }
        if (TerminusResolvedThreadTROOffset) {
            offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        }
        if (TerminusResolvedThreadROTaskOffset) {
            offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        }
        return &offsets;
    }

    /* iPhone 17 (iPhone18,3 / 24B156) — community-submitted via Terminus
     * PR #34 by @Dolos311; validated by its author, not run with Terminus. */
    if (target == KRWDuoRemoteCallTarget24B156H18_3) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            // Exact-build layout, checked against the iPhone18,3/24B156
            // kernelcache and validated on device by the PR author.
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b868940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b91f7f8);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007ebd600);
            // shared_region_update_task stores the 32-bit slide at +0x640
            // on this build; the inherited +0x644 reads zero.
            offsets.task_shared_region_slide = 0x640;
            // proc+0x56d is p_name on this kernel (the fatal-signal
            // initproc check reads that string); Terminus's by-name lookup
            // wants p_comm, 17 bytes before it at +0x55c, as on the other
            // 24B156 rows. upstream Terminus #103.
            offsets.proc_name = 0x55c;
            offsets.thread_control_port = 0x458;
            offsets.thread_t_tro = 0x420;
            offsets.thread_task_threads = 0x410;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e0;
            offsets.thread_zone_element_size = 0x7e0;
            offsets.thread_mach_exc_os_reason = 0x3c0;
            offsets.thread_mach_exc_type = 0x3c4;
            offsets.thread_mach_exc_code = 0x3c8;
            offsets.thread_mach_exc_subcode = 0x3d0;
        });
        return &offsets;
    }

    /* iPhone Air (iPhone18,4 / 24B156) — from RomashkaTea/Fluidity PR #4,
     * whose author ran SpringBoard animation changes on the phone with these
     * values; not run with Terminus. rcfinder, ported from iPhone18,3 / 24B156
     * on Apple's exact kernelcache (sha256 d2847124...), gives the same three
     * globals and the same thread and task fields. */
    if (target == KRWDuoRemoteCallTarget24B156H18Air) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b854940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b90b7f8);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007eb9600);
            offsets.task_shared_region_slide = 0x640;
            offsets.thread_control_port = 0x458;
            offsets.thread_t_tro = 0x420;
            offsets.thread_task_threads = 0x410;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e0;
            offsets.thread_zone_element_size = 0x7e0;
            offsets.thread_mach_exc_os_reason = 0x3c0;
            offsets.thread_mach_exc_type = 0x3c4;
            offsets.thread_mach_exc_code = 0x3c8;
            offsets.thread_mach_exc_subcode = 0x3d0;
        });
        return &offsets;
    }
    /* iPhone Air (iPhone18,4 / 24A446) — globals from
     * Cheese333334/terminus-iphone-air (GPL-3.0), whose SpringBoard demo ran on
     * the phone; not run with Terminus. In Apple's exact kernelcache every
     * kernel instruction matches iPhone18,2 / 24A446 except the addresses, so
     * the thread and task fields are the ones in 24A446H18. */
    if (target == KRWDuoRemoteCallTarget24A446H18Air) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b7f8840);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b8af618);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007ea5600);
            offsets.thread_control_port = 0x458;
            offsets.thread_t_tro = 0x420;
            offsets.thread_task_threads = 0x410;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e0;
            offsets.thread_zone_element_size = 0x7e0;
            offsets.thread_mach_exc_os_reason = 0x3c0;
            offsets.thread_mach_exc_type = 0x3c4;
            offsets.thread_mach_exc_code = 0x3c8;
            offsets.thread_mach_exc_subcode = 0x3d0;
        });
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B119A13 — exact 24B119 globals; layout reference 24A446A13; unverified. */
    if (target == KRWDuoRemoteCallTarget24B119A13) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ad58200);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ad97058);
            offsets.platform_task_policy = 0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x5ec;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x540;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x408;
            offsets.thread_task_threads = 0x3f8;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_machine_user_state = 0x108;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4d8;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ro_task = 0x28;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B119A13Pro — exact 24B119 globals; layout reference 24A446A13Pro; unverified. */
    if (target == KRWDuoRemoteCallTarget24B119A13Pro) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ad68200);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ada7058);
            offsets.platform_task_policy = 0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x5ec;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x540;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x408;
            offsets.thread_task_threads = 0x3f8;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_machine_user_state = 0x108;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4d8;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ro_task = 0x28;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B119A13_8 — exact 24B119 globals; layout reference 24A446A13; unverified. */
    if (target == KRWDuoRemoteCallTarget24B119A13_8) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00acc0200);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00acff058);
            offsets.platform_task_policy = 0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x5ec;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x540;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x408;
            offsets.thread_task_threads = 0x3f8;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_machine_user_state = 0x108;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4d8;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ro_task = 0x28;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B156A13_1 — exact 24B156 globals; layout reference 24A446A13; unverified. */
    if (target == KRWDuoRemoteCallTarget24B156A13_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ad58200);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ad97058);
            offsets.platform_task_policy = 0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x5ec;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x540;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x408;
            offsets.thread_task_threads = 0x3f8;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_machine_user_state = 0x108;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4d8;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ro_task = 0x28;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B156A13_8 — exact 24B156 globals; layout reference 24A446A13; unverified. */
    if (target == KRWDuoRemoteCallTarget24B156A13_8) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00acc0200);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00acff058);
            offsets.platform_task_policy = 0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x5ec;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x540;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x408;
            offsets.thread_task_threads = 0x3f8;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_machine_user_state = 0x108;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4d8;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ro_task = 0x28;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B119A16Pro — exact 24B119 globals; layout reference 24A446Phone14Pro; unverified. */
    if (target == KRWDuoRemoteCallTarget24B119A16Pro) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ad70240);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00adaf1e8);
            offsets.platform_task_policy = 0;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_control_port = 0x448;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.task_shared_region_slide = 0x724;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedProcTaskOffset) {
            offsets.proc_task = TerminusResolvedProcTaskOffset;
        }
        if (TerminusResolvedThreadTROOffset) {
            offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        }
        if (TerminusResolvedThreadROTaskOffset) {
            offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        }
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B119A16 — exact 24B119 globals; layout reference 24A446Phone15; unverified. */
    if (target == KRWDuoRemoteCallTarget24B119A16) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00afa0240);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00afdf1e8);
            offsets.platform_task_policy = 0;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_control_port = 0x448;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.task_shared_region_slide = 0x724;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedProcTaskOffset) {
            offsets.proc_task = TerminusResolvedProcTaskOffset;
        }
        if (TerminusResolvedThreadTROOffset) {
            offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        }
        if (TerminusResolvedThreadROTaskOffset) {
            offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        }
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B156A16Pro — exact 24B156 globals; layout reference 24A446Phone14Pro; unverified. */
    if (target == KRWDuoRemoteCallTarget24B156A16Pro) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ad70240);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00adaf1e8);
            offsets.platform_task_policy = 0;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_control_port = 0x448;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.task_shared_region_slide = 0x724;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedProcTaskOffset) {
            offsets.proc_task = TerminusResolvedProcTaskOffset;
        }
        if (TerminusResolvedThreadTROOffset) {
            offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        }
        if (TerminusResolvedThreadROTaskOffset) {
            offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        }
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B156A16 — exact 24B156 globals; layout reference 24A446Phone15; unverified. */
    if (target == KRWDuoRemoteCallTarget24B156A16) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00afa0240);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00afdf1e8);
            offsets.platform_task_policy = 0;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_control_port = 0x448;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.task_shared_region_slide = 0x724;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedProcTaskOffset) {
            offsets.proc_task = TerminusResolvedProcTaskOffset;
        }
        if (TerminusResolvedThreadTROOffset) {
            offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        }
        if (TerminusResolvedThreadROTaskOffset) {
            offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        }
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B119A17 — exact 24B119 globals; layout reference 24A446H18Phone16; unverified. */
    if (target == KRWDuoRemoteCallTarget24B119A17) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            /* The exact 24B119 profiles give allproc 0xfffffff00b3b0640 for
             * both iPhone16,1 and iPhone16,2, the same as 24B115 / 24B156. */
            offsets.allproc = UINT64_C(0xfffffff00b3b0640);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00b3f02e8);
            offsets.platform_task_policy = 0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0;
            offsets.task_itk_space = 0x310;
            offsets.task_shared_region_slide = 0x648;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x410;
            offsets.thread_task_threads = 0x400;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
        });
        if (TerminusResolvedProcTaskOffset) {
            offsets.proc_task = TerminusResolvedProcTaskOffset;
        }
        if (TerminusResolvedThreadTROOffset) {
            offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        }
        if (TerminusResolvedThreadROTaskOffset) {
            offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        }
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B156A17 — iPhone16,1 and iPhone16,2. allproc from
     * PR #163 by RyoKamui, who ran it on an iPhone16,1 (it replaces the 24A446
     * address); iPhone16,2 is untested. rc_layout.m finds the slide field live. */
    if (target == KRWDuoRemoteCallTarget24B156A17) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b3b0640);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00b3f02e8);
            offsets.platform_task_policy = 0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0;
            offsets.task_itk_space = 0x310;
            offsets.task_shared_region_slide = 0x648;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x410;
            offsets.thread_task_threads = 0x400;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide =
                TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) {
            offsets.proc_task = TerminusResolvedProcTaskOffset;
        }
        if (TerminusResolvedThreadTROOffset) {
            offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        }
        if (TerminusResolvedThreadROTaskOffset) {
            offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        }
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B119A18Pro — exact 24B119 globals; layout reference 24A446H17Phone17_1; unverified. */
    if (target == KRWDuoRemoteCallTarget24B119A18Pro) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b7dc380);
            offsets.pid_hash_descriptor = 0;
            offsets.platform_task_policy = 0;
            offsets.proc_ro = 0x18;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_task = 0x768;
            offsets.task_itk_space = 0x310;
            offsets.task_threads = 0x50;
            offsets.task_exc_guard = 0x614;
            offsets.thread_control_port = 0x450;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.task_shared_region_slide = 0x644;
        });
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B5089gA18Pro — exact iPhone17,2 / 24B5089g
     * globals and A18 Pro layout; runtime-validated on iPhone 16 Pro Max
     * (Issue #216 / trouplei@3d0df6f). */
    if (target == KRWDuoRemoteCallTarget24B5089gA18Pro) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b870500);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00b9154f8);
            offsets.platform_task_policy = 0;
            offsets.proc_ro = 0x18;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_task = 0x768;
            offsets.task_itk_space = 0x310;
            offsets.task_threads = 0x50;
            offsets.task_exc_guard = 0x614;
            offsets.thread_control_port = 0x450;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.task_shared_region_slide = 0x644;
        });
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B119A18 — exact 24B119 globals; layout reference 24A446H17Phone17_1; unverified. */
    if (target == KRWDuoRemoteCallTarget24B119A18) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b858380);
            offsets.pid_hash_descriptor = 0;
            offsets.platform_task_policy = 0;
            offsets.proc_ro = 0x18;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_task = 0x768;
            offsets.task_itk_space = 0x310;
            offsets.task_threads = 0x50;
            offsets.task_exc_guard = 0x614;
            offsets.thread_control_port = 0x450;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.task_shared_region_slide = 0x644;
        });
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B119A18_5 — exact 24B119 globals; layout reference 24A446H17Phone17_5; unverified. */
    if (target == KRWDuoRemoteCallTarget24B119A18_5) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b7e8380);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00b88c4e8);
            offsets.platform_task_policy = 0;
            offsets.proc_ro = 0x18;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_task = 0x768;
            offsets.task_itk_space = 0x310;
            offsets.task_threads = 0x50;
            offsets.task_exc_guard = 0x614;
            offsets.thread_control_port = 0x450;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.task_shared_region_slide = 0x644;
        });
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B156A18Pro — exact 24B156 globals; layout reference 24A446H17Phone17_1; unverified. */
    if (target == KRWDuoRemoteCallTarget24B156A18Pro) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b7dc380);
            offsets.pid_hash_descriptor = 0;
            offsets.platform_task_policy = 0;
            offsets.proc_ro = 0x18;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_task = 0x768;
            offsets.task_itk_space = 0x310;
            offsets.task_threads = 0x50;
            offsets.task_exc_guard = 0x614;
            offsets.thread_control_port = 0x450;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.task_shared_region_slide = 0x644;
        });
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B156A18 — exact 24B156 globals; layout reference 24A446H17Phone17_1; unverified. */
    if (target == KRWDuoRemoteCallTarget24B156A18) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b858380);
            offsets.pid_hash_descriptor = 0;
            offsets.platform_task_policy = 0;
            offsets.proc_ro = 0x18;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_task = 0x768;
            offsets.task_itk_space = 0x310;
            offsets.task_threads = 0x50;
            offsets.task_exc_guard = 0x614;
            offsets.thread_control_port = 0x450;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.task_shared_region_slide = 0x644;
        });
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B156A18_5 — exact 24B156 globals; layout reference 24A446H17Phone17_5; unverified. */
    if (target == KRWDuoRemoteCallTarget24B156A18_5) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b7e8380);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00b88c4e8);
            offsets.platform_task_policy = 0;
            offsets.proc_ro = 0x18;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_task = 0x768;
            offsets.task_itk_space = 0x310;
            offsets.task_threads = 0x50;
            offsets.task_exc_guard = 0x614;
            offsets.thread_control_port = 0x450;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.task_shared_region_slide = 0x644;
        });
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B119A19Pro — exact 24B119 globals; layout reference 24B156H18; unverified. */
    if (target == KRWDuoRemoteCallTarget24B119A19Pro) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b7f4940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b8ab7f8);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007eb1600);
            offsets.task_shared_region_slide = 0x640;
            offsets.thread_control_port = 0x458;
            offsets.thread_t_tro = 0x420;
            offsets.thread_task_threads = 0x410;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e0;
            offsets.thread_zone_element_size = 0x7e0;
            offsets.thread_mach_exc_os_reason = 0x3c0;
            offsets.thread_mach_exc_type = 0x3c4;
            offsets.thread_mach_exc_code = 0x3c8;
            offsets.thread_mach_exc_subcode = 0x3d0;
        });
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B119A19 — exact 24B119 globals; layout reference 24B156H18_3; unverified. */
    if (target == KRWDuoRemoteCallTarget24B119A19) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b868940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b91f7f8);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007ebd600);
            offsets.task_shared_region_slide = 0x640;
            offsets.thread_control_port = 0x458;
            offsets.thread_t_tro = 0x420;
            offsets.thread_task_threads = 0x410;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e0;
            offsets.thread_zone_element_size = 0x7e0;
            offsets.thread_mach_exc_os_reason = 0x3c0;
            offsets.thread_mach_exc_type = 0x3c4;
            offsets.thread_mach_exc_code = 0x3c8;
            offsets.thread_mach_exc_subcode = 0x3d0;
        });
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B119A19Air — exact 24B119 globals; layout reference 24B156H18Air; unverified. */
    if (target == KRWDuoRemoteCallTarget24B119A19Air) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b854940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b90b7f8);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007eb9600);
            offsets.task_shared_region_slide = 0x640;
            offsets.thread_control_port = 0x458;
            offsets.thread_t_tro = 0x420;
            offsets.thread_task_threads = 0x410;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e0;
            offsets.thread_zone_element_size = 0x7e0;
            offsets.thread_mach_exc_os_reason = 0x3c0;
            offsets.thread_mach_exc_type = 0x3c4;
            offsets.thread_mach_exc_code = 0x3c8;
            offsets.thread_mach_exc_subcode = 0x3d0;
        });
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B119A19_5 — exact 24B119 globals; layout reference 24A446H18_5; unverified. */
    if (target == KRWDuoRemoteCallTarget24B119A19_5) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b92c940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b9e37f8);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007ed1600);
            offsets.thread_control_port = 0x458;
            offsets.thread_t_tro = 0x420;
            offsets.thread_task_threads = 0x410;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e0;
            offsets.thread_zone_element_size = 0x7e0;
            offsets.thread_mach_exc_os_reason = 0x3c0;
            offsets.thread_mach_exc_type = 0x3c4;
            offsets.thread_mach_exc_code = 0x3c8;
            offsets.thread_mach_exc_subcode = 0x3d0;
            offsets.task_shared_region_slide = 0x724;
        });
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B156A19_5 — exact 24B156 globals; layout reference 24A446H18_5; unverified. */
    if (target == KRWDuoRemoteCallTarget24B156A19_5) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b92c940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b9e37f8);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007ed1600);
            offsets.thread_control_port = 0x458;
            offsets.thread_t_tro = 0x420;
            offsets.thread_task_threads = 0x410;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e0;
            offsets.thread_zone_element_size = 0x7e0;
            offsets.thread_mach_exc_os_reason = 0x3c0;
            offsets.thread_mach_exc_type = 0x3c4;
            offsets.thread_mach_exc_code = 0x3c8;
            offsets.thread_mach_exc_subcode = 0x3d0;
            offsets.task_shared_region_slide = 0x724;
        });
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B119A20 — exact 24B119 globals; layout reference 24A446; unverified. */
    if (target == KRWDuoRemoteCallTarget24B119A20) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b820940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b8d7a28);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007ef0d88);
            offsets.task_shared_region_slide = 0x724;
        });
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B156A20 — exact 24B156 globals; layout reference 24A446; unverified. */
    if (target == KRWDuoRemoteCallTarget24B156A20) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b820940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b8d7a28);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007ef0d88);
            offsets.task_shared_region_slide = 0x724;
        });
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24B156A13Pro — complete A13 layout; exact 24B156 globals; unverified. */
    if (target == KRWDuoRemoteCallTarget24B156A13Pro) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ad68200);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ada7058);
            offsets.platform_task_policy = 0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x5ec;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x540;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x408;
            offsets.thread_task_threads = 0x3f8;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_machine_user_state = 0x108;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4d8;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ro_task = 0x28;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        return &offsets;
    }
    /* KRWDuoRemoteCallTarget24A446A13_8 — corrected SE2 kernel globals; layout reference 24A446A13; unverified. */
    if (target == KRWDuoRemoteCallTarget24A446A13_8) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ac80140);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00acbef88);
            offsets.platform_task_policy = 0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x5ec;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x540;
            offsets.thread_control_port = 0x448;
            offsets.thread_t_tro = 0x408;
            offsets.thread_task_threads = 0x3f8;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_machine_user_state = 0x108;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_ctid = 0x4d8;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ro_task = 0x28;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        return &offsets;
    }
    /* iPad Pro 12.9-inch (6th generation), iPad14,5 / 24A446. The exact
     * kernel layout and ANE plan come from Ping-2o/ios-offsets-db and are
     * listed by Revealer-team/Terminus PR #66. Not run with Cyanide yet;
     * rc_layout.m replaces the live process/task/thread fields at runtime. */
    if (target == KRWDuoRemoteCallTarget24A446iPad14_5) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b6bc540);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b6fb1f8);
            offsets.platform_task_policy = 0;
            offsets.proc_name = 0x56d;
            offsets.task_exc_guard = 0x614;
            offsets.task_shared_region_slide = 0x644;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_control_port = 0x448;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad mini (A17 Pro), iPad16,1 / 24B156. The 39-bit H16 layout and the
     * H16 legacy carrier plan come from the offsets database and PR #66.
     * Not run with Cyanide yet. */
    if (target == KRWDuoRemoteCallTarget24B156iPad16_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b424640);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00b4642e8);
            offsets.platform_task_policy = 0;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0;
            offsets.task_exc_guard = 0x614;
            offsets.task_shared_region_slide = 0x648;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_control_port = 0x448;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.thread_zone_element_size = 0x7d0;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad Pro 11-inch (M5), iPad17,1 / 24B156. The 42-bit H16 layout and
     * legacy carrier plan come from the offsets database and PR #66. The
     * dynamic rc_layout resolver proves the live object fields at runtime.
     * Not run with Cyanide yet. */
    if (target == KRWDuoRemoteCallTarget24B156iPad17_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b96d000);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000ba238f8);
            offsets.platform_task_policy = 0;
            offsets.proc_name = 0x56d;
            offsets.task_exc_guard = 0x614;
            offsets.task_shared_region_slide = 0x640;
            offsets.thread_task_threads = 0x410;
            offsets.thread_t_tro = 0x420;
            offsets.thread_control_port = 0x458;
            offsets.thread_rop_pid = 0x1d0;
            offsets.thread_jop_pid = 0x1d8;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_mach_exc_os_reason = 0x3c0;
            offsets.thread_mach_exc_type = 0x3c4;
            offsets.thread_mach_exc_code = 0x3c8;
            offsets.thread_mach_exc_subcode = 0x3d0;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e0;
            offsets.thread_zone_element_size = 0x7e0;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad Pro 13-inch (M5), iPad17,3 / 24A5390f (iPadOS 27.0 beta 4).
     * Drafted with tools/terminus/rcfinder from the iPad17,1 / 24B156 block
     * (same M5 chip) and the ios-offsets-db profile; the two globals come
     * from the exact 24A5390f kernelcache. Verified on device: KASLR, KRW
     * socket carrier, and Duo RemoteCall (Cylinder, Performance HUD). */
    if (target == KRWDuoRemoteCallTarget24A5390fIPad17_3) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b94d100);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000ba03668);
            offsets.platform_task_policy = 0;
            offsets.proc_name = 0x56d;
            offsets.task_exc_guard = 0x614;
            offsets.task_shared_region_slide = 0x640;
            offsets.thread_task_threads = 0x410;
            offsets.thread_t_tro = 0x420;
            offsets.thread_control_port = 0x458;
            offsets.thread_rop_pid = 0x1d0;
            offsets.thread_jop_pid = 0x1d8;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_mach_exc_os_reason = 0x3c0;
            offsets.thread_mach_exc_type = 0x3c4;
            offsets.thread_mach_exc_code = 0x3c8;
            offsets.thread_mach_exc_subcode = 0x3d0;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e0;
            offsets.thread_zone_element_size = 0x7e0;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad Air 5 (iPad13,17, M1 / T8103, 24A446 and 24A437). Every field
     * below was checked in the 24A446 iPad13,16_17 kernelcache. The 24A437
     * kernel and AppleH11ANEInterface are byte-identical, so KRWOffsetsBuild
     * aliases iPadOS 27.0 to this row. The M1 path uses the old validated
     * layout; its TRO stack is covered by the 42-bit signature search. */
    if (target == KRWDuoRemoteCallTarget24A446M1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b574540);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b5b3288);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007e00e28);

            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x56d;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;

            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x5f4;
            offsets.task_map_access_flags = 0x690;
            offsets.task_shared_region_slide = 0x624;

            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;

            offsets.thread_task_threads = 0x3f8;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x440;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c0;
            offsets.thread_jop_pid = 0x1c8;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4e0;
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x588;

            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;

            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;

            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
        });
        if (TerminusResolvedThreadTROOffset) {
            offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        }
        if (TerminusResolvedThreadROTaskOffset) {
            offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        }
        return &offsets;
    }
    /* iPad (9th generation) (iPad12,1 / 24A446). Derived offline from the exact
     * kernelcache (sha256 b05907a11b64...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: mach_exc type/code normalized from os_reason 0x3a8 (rcfinder split-site vote).
     */
    if (target == KRWDuoRemoteCallTarget24A446iPad12_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ac14140);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ac52f88);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x5ec;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x540;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x3f8;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x108;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4d8;
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad (9th generation) (iPad12,1 / 24B156). Derived offline from the exact
     * kernelcache (sha256 19a5fc8c7eed...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: proc_pid_hash_link filled from same-model sibling 24A446 (rcfinder unresolved).
     * Note: proc_uthlist filled from same-model sibling 24A446 (rcfinder unresolved).
     * Note: proc_sigacts filled from same-model sibling 24A446 (rcfinder unresolved).
     * Note: proc_sigmask filled from same-model sibling 24A446 (rcfinder unresolved).
     * Note: proc_sigignore filled from same-model sibling 24A446 (rcfinder unresolved).
     * Note: proc_sigcatch filled from same-model sibling 24A446 (rcfinder unresolved).
     */
    if (target == KRWDuoRemoteCallTarget24B156iPad12_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ac58200);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ac97058);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x5ec;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x618;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x3f8;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x108;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4d8;
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad Air (4th generation) (iPad13,1 / 24A437). Derived offline from the exact
     * kernelcache (sha256 66379122d3dc...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: pid_hash_descriptor from ios-offsets-db cross-check (live-resolved at runtime).
     */
    if (target == KRWDuoRemoteCallTarget24A437iPad13_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00add4580);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ae13288);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x4c4;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4e0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad (10th generation) (iPad13,18 / 24A446). Derived offline from the exact
     * kernelcache (sha256 03c2bad04ddb...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: pid_hash_descriptor from ios-offsets-db cross-check (live-resolved at runtime).
     */
    if (target == KRWDuoRemoteCallTarget24A446iPad13_18) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00aefc580);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00af3b288);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x4c4;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4e0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad (10th generation) (iPad13,18 / 24B156). Derived offline from the exact
     * kernelcache (sha256 932bb799d9ac...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: vm_map_pmap filled from same-model sibling 24A446 (rcfinder unresolved).
     * Note: pmap_ttep filled from same-model sibling 24A446 (rcfinder unresolved).
     * Note: pmap_min filled from same-model sibling 24A446 (rcfinder unresolved).
     * Note: pmap_max filled from same-model sibling 24A446 (rcfinder unresolved).
     * Note: pmap_pt_attr filled from same-model sibling 24A446 (rcfinder unresolved).
     * Note: cpu_active_thread filled from same-model sibling 24A446 (rcfinder unresolved).
     */
    if (target == KRWDuoRemoteCallTarget24B156iPad13_18) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00af38640);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00af78368);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x4d4;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4e0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad Pro 11-inch (3rd generation) (iPad13,4 / 24A446). Derived offline from the exact
     * kernelcache (sha256 d6715b5884f8...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: pid_hash_descriptor from ios-offsets-db cross-check (live-resolved at runtime).
     */
    if (target == KRWDuoRemoteCallTarget24A446iPad13_4) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b66c540);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b6ab288);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x4c4;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4e0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad Pro 11-inch (3rd generation) (iPad13,5 / 24A437). Derived offline from the exact
     * kernelcache (sha256 d4833e163c66...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: pid_hash_descriptor from ios-offsets-db cross-check (live-resolved at runtime).
     */
    if (target == KRWDuoRemoteCallTarget24A437iPad13_5) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b66c540);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b6ab288);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x4c4;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4e0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad Pro 12.9-inch (5th generation) (iPad13,6 / 24A446). Derived offline from the exact
     * kernelcache (sha256 d6715b5884f8...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: pid_hash_descriptor from ios-offsets-db cross-check (live-resolved at runtime).
     */
    if (target == KRWDuoRemoteCallTarget24A446iPad13_6) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b66c540);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b6ab288);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x4c4;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4e0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad Pro 12.9-inch (5th generation) (iPad13,8 / 24A446). Derived offline from the exact
     * kernelcache (sha256 d6715b5884f8...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: pid_hash_descriptor from ios-offsets-db cross-check (live-resolved at runtime).
     */
    if (target == KRWDuoRemoteCallTarget24A446iPad13_8) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b66c540);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b6ab288);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x4c4;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4e0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad mini (6th generation) (iPad14,1 / 24A446). Derived offline from the exact
     * kernelcache (sha256 c9e989168b75...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: pid_hash_descriptor from ios-offsets-db cross-check (live-resolved at runtime).
     */
    if (target == KRWDuoRemoteCallTarget24A446iPad14_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b1e4580);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00b2241f8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad Pro 11-inch (4th generation) (iPad14,3 / 24A437). Derived offline from the exact
     * kernelcache (sha256 72894b150e2a...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: pid_hash_descriptor from ios-offsets-db cross-check (live-resolved at runtime).
     * Note: mach_exc type/code normalized from os_reason 0x3b0 (rcfinder split-site vote).
     */
    if (target == KRWDuoRemoteCallTarget24A437iPad14_3) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b6bc540);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b6fb1f8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad Air 11-inch (M2) (iPad14,8 / 24A435). Derived offline from the exact
     * kernelcache (sha256 65d4323660ed...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: pid_hash_descriptor live-resolved at runtime.
     * Note: mach_exc type/code normalized from os_reason 0x3b0 (rcfinder split-site vote).
     */
    if (target == KRWDuoRemoteCallTarget24A435iPad14_8) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b7d8540);
            offsets.pid_hash_descriptor = UINT64_C(0x0);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad Air 11-inch (M2) (iPad14,8 / 24A446). Derived offline from the exact
     * kernelcache (sha256 cfedf8026e44...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: pid_hash_descriptor from ios-offsets-db cross-check (live-resolved at runtime).
     * Note: mach_exc type/code normalized from os_reason 0x3b0 (rcfinder split-site vote).
     */
    if (target == KRWDuoRemoteCallTarget24A446iPad14_8) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b7d8540);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b8171f8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad Air 11-inch (M3) (iPad15,3 / 24A437). Derived offline from the exact
     * kernelcache (sha256 946ff385309a...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: pid_hash_descriptor from ios-offsets-db cross-check (live-resolved at runtime).
     */
    if (target == KRWDuoRemoteCallTarget24A437iPad15_3) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b7cc580);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00b80c208);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0xcb2;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad (A16) (iPad15,7 / 24A446). Derived offline from the exact
     * kernelcache (sha256 1a7a9f4be94c...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: pid_hash_descriptor from ios-offsets-db cross-check (live-resolved at runtime).
     */
    if (target == KRWDuoRemoteCallTarget24A446iPad15_7) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ae44180);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ae83108);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0xc6f;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad (A16) (iPad15,7 / 24B119). Derived offline from the exact
     * kernelcache (sha256 0ed8204da41f...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: pid_hash_descriptor from ios-offsets-db cross-check (live-resolved at runtime).
     */
    if (target == KRWDuoRemoteCallTarget24B119iPad15_7) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ae80240);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00aebf1e8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x648;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad (A16) (iPad15,7 / 24B156). Derived offline from the exact
     * kernelcache (sha256 348c924b83a0...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: pid_hash_descriptor from ios-offsets-db cross-check (live-resolved at runtime).
     */
    if (target == KRWDuoRemoteCallTarget24B156iPad15_7) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ae80240);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00aebf1e8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x648;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad mini (A17 Pro) (iPad16,1 / 24A437). Derived offline from the exact
     * kernelcache (sha256 a2c561009214...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     */
    if (target == KRWDuoRemoteCallTarget24A437iPad16_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b440580);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00b480208);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad Pro 11-inch (M4) (iPad16,3 / 24A446). Derived offline from the exact
     * kernelcache (sha256 c4f690dc136e...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: pid_hash_descriptor from ios-offsets-db cross-check (live-resolved at runtime).
     */
    if (target == KRWDuoRemoteCallTarget24A446iPad16_3) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b984940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000ba29408);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x9a8;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x450;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad Pro 11-inch (M4) (iPad16,3 / 24B156). Derived offline from the exact
     * kernelcache (sha256 445772802ed3...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: pid_hash_descriptor from ios-offsets-db cross-check (live-resolved at runtime).
     */
    if (target == KRWDuoRemoteCallTarget24B156iPad16_3) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b9cca40);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000ba715e8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x9a8;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x450;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad Pro 13-inch (M4) (iPad16,5 / 24A437). Derived offline from the exact
     * kernelcache (sha256 e1518e1d91c6...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: pid_hash_descriptor from ios-offsets-db cross-check (live-resolved at runtime).
     */
    if (target == KRWDuoRemoteCallTarget24A437iPad16_5) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b984940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000ba29408);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x9a8;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x450;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad Pro 13-inch (M4) (iPad16,6 / 24A446). Derived offline from the exact
     * kernelcache (sha256 c4f690dc136e...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: pid_hash_descriptor from ios-offsets-db cross-check (live-resolved at runtime).
     */
    if (target == KRWDuoRemoteCallTarget24A446iPad16_6) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b984940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000ba29408);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x9a8;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x450;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad Pro 11-inch (M5) (iPad17,1 / 24A437). Derived offline from the exact
     * kernelcache (sha256 65a477ef6fd8...) via OffsetFinder2, rcfinder and XPF allproc.
     * The A20 thread fields below were corrected from the live jinsb offsets on
     * iPad17,1 / 24A446 (issue #304) and match ios-offsets-db and the 24B156 row.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     */
    if (target == KRWDuoRemoteCallTarget24A437iPad17_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b914f00);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b9cb718);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007eb17f0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x56d;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x410;
            offsets.thread_t_tro = 0x420;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x458;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1d0;
            offsets.thread_jop_pid = 0x1d8;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_mach_exc_os_reason = 0x3c0;
            offsets.thread_mach_exc_type = 0x3c4;
            offsets.thread_mach_exc_code = 0x3c8;
            offsets.thread_mach_exc_subcode = 0x3d0;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad Pro 11-inch (M5) (iPad17,1 / 24A446). Derived offline from the exact
     * kernelcache (sha256 38e6d9fa5f78...) via OffsetFinder2, rcfinder and XPF allproc.
     * The A20 thread fields below were corrected from the live jinsb offsets on
     * iPad17,1 / 24A446 (issue #304) and match ios-offsets-db and the 24B156 row.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     */
    if (target == KRWDuoRemoteCallTarget24A446iPad17_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b914f00);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b9cb718);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007eb17f0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x56d;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x410;
            offsets.thread_t_tro = 0x420;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x458;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1d0;
            offsets.thread_jop_pid = 0x1d8;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_mach_exc_os_reason = 0x3c0;
            offsets.thread_mach_exc_type = 0x3c4;
            offsets.thread_mach_exc_code = 0x3c8;
            offsets.thread_mach_exc_subcode = 0x3d0;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone 15 Pro Max (iPhone16,2 / 24B115). Derived offline from the exact
     * kernelcache (sha256 acc820aec59f...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     */
    if (target == KRWDuoRemoteCallTarget24B115iPhone16_2) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b3b0640);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00b3f02e8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x648;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone 16 Pro Max (iPhone17,2 / 24B115). Derived offline from the exact
     * kernelcache (sha256 56789572f17f...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     * Note: pid_hash_descriptor live-resolved at runtime.
     */
    if (target == KRWDuoRemoteCallTarget24B115iPhone17_2) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b7dc380);
            offsets.pid_hash_descriptor = UINT64_C(0x0);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x450;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone Duo (iPhone19,4 / 24B91020). Derived offline from the exact
     * kernelcache (sha256 13f15d9569a8...) via OffsetFinder2, rcfinder and XPF allproc.
     * Unverified on hardware; Experimental mode opt-in only. rc_layout.m overlays the
     * live process/task/thread/IPC fields once the layout resolves.
     */
    if (target == KRWDuoRemoteCallTarget24B91020) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b820940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b8d7a28);
            offsets.platform_task_policy = UINT64_C(0xfffffe0007ef0d88);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x56d;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x640;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x418;
            offsets.thread_t_tro = 0x428;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x460;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1d0;
            offsets.thread_jop_pid = 0x1d8;
            offsets.thread_mutex_lck_mtx_data = 0x450;
            offsets.thread_ctid = 0x500;
            offsets.thread_mach_exc_os_reason = 0x3c8;
            offsets.thread_mach_exc_type = 0x3cc;
            offsets.thread_mach_exc_code = 0x3d0;
            offsets.thread_mach_exc_subcode = 0x3d8;
            offsets.thread_ipc_active = 0x443;
            offsets.thread_ast = 0x444;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad Air (4th generation) (iPad13,1 / 24B119). Derived offline from the exact
     * kernelcache (sha256 926c7e8ee58f...) via rcfinder (ref 24B156A14) and XPF allproc
     * (issue #316). Unverified on hardware; Experimental mode opt-in only. rc_layout.m
     * overlays the live process/task/thread/IPC fields once the layout resolves.
     * Note: vm_map_pmap seeded from same-model 24A437 sibling (unresolved on 24B119).
     * Note: pmap_ttep seeded from same-model 24A437 sibling (unresolved on 24B119).
     * Note: pmap_min seeded from same-model 24A437 sibling (unresolved on 24B119).
     * Note: pmap_max seeded from same-model 24A437 sibling (unresolved on 24B119).
     * Note: pmap_pt_attr seeded from same-model 24A437 sibling (unresolved on 24B119).
     * Note: cpu_active_thread seeded from same-model 24A437 sibling (unresolved on 24B119).
     * pid_hash_descriptor and platform_task_policy left 0; resolved live at runtime.
     */
    if (target == KRWDuoRemoteCallTarget24B119iPad13_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ae10640);
            offsets.pid_hash_descriptor = UINT64_C(0x0);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x4d4;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4e0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) {
            offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        }
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* FULL-MATRIX-OFFSETS begin */
    /* iPad13,1 / 24A435 representative of 4 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24A435iPad13_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00add4580);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ae13288);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x4c4;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4e0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad13,10 / 24A435 representative of 8 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24A435iPad13_10) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b66c540);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b6ab288);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x4c4;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4e0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad13,16 / 24A435 representative of 2 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24A435iPad13_16) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b574540);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b5b3288);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x4c4;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4e0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad13,18 / 24A435 representative of 4 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24A435iPad13_18) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00aefc580);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00af3b288);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x4c4;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4e0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad14,1 / 24A435 representative of 4 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24A435iPad14_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b1e4580);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00b2241f8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad14,10 / 24A435 representative of 8 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24A435iPad14_10) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b7d8540);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b8171f8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad14,3 / 24A435 representative of 4 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24A435iPad14_3) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b6bc540);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b6fb1f8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad15,3 / 24A435 representative of 8 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24A435iPad15_3) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b7cc580);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00b80c208);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0xcb2;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad15,7 / 24A435 representative of 2 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24A435iPad15_7) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ae44180);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ae83108);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0xc6f;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad15,8 / 24A435 representative of 3 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24A435iPad15_8) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00af34180);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00af73108);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0xc6f;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad16,1 / 24A435 representative of 4 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24A435iPad16_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b440580);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00b480208);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x860;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x10;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6b0;
            offsets.task_shared_region_slide = 0xffc;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x418;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad16,10 / 24A435 representative of 12 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24A435iPad16_10) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b8d4940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b979408);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x9a8;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x450;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad16,3 / 24A435 representative of 4 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24A435iPad16_3) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b984940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000ba29408);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x9a8;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x450;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad17,1 / 24A435 representative of 4 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24A435iPad17_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b914f00);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b9cb718);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x418;
            offsets.thread_t_tro = 0x420;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x460;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1d0;
            offsets.thread_jop_pid = 0x1d8;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_mach_exc_os_reason = 0x3c8;
            offsets.thread_mach_exc_type = 0x3cc;
            offsets.thread_mach_exc_code = 0x3d0;
            offsets.thread_mach_exc_subcode = 0x3d8;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone12,1 / 24B115 representative of 1 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115A13iPhone12_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ad58200);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ad97058);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x5ec;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x540;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x3f8;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x108;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4d8;
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone12,3 / 24B115 representative of 2 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115A13iPhone12_3) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ad68200);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ada7058);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x5ec;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x540;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x3f8;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x108;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4d8;
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone12,8 / 24B115 representative of 1 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115A13iPhone12_8) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00acc0200);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00acff058);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x5ec;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x540;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x3f8;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x108;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4d8;
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad12,1 / 24B115 representative of 4 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPad12_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ac58200);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ac97058);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x5ec;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x618;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x3f8;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x108;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4d8;
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad13,1 / 24B115 representative of 4 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPad13_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ae10640);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ae50368);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x4d4;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4e0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad13,10 / 24B115 representative of 24 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPad13_10) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b6ac600);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b6ec368);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x494;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4e0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad13,16 / 24B115 representative of 6 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPad13_16) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b5b0600);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b5f0368);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x494;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4e0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad13,18 / 24B115 representative of 4 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPad13_18) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00af38640);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00af78368);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x4d4;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4e0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad14,1 / 24B115 representative of 6 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPad14_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b224640);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00b2642d8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x9ea;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x360;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad14,10 / 24B115 representative of 12 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPad14_10) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b818600);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b8582d8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x914;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x310;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad14,3 / 24B115 representative of 12 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPad14_3) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b6fc600);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b73c2d8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x914;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x310;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad15,3 / 24B115 representative of 12 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPad15_3) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b80c640);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00b84c2e8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x748;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad15,7 / 24B115 representative of 1 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPad15_7) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ae80240);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00aebf1e8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x648;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad15,8 / 24B115 representative of 3 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPad15_8) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00af74240);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00afb31e8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x648;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad16,1 / 24B115 representative of 4 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPad16_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b424640);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00b4642e8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x860;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x10;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6b0;
            offsets.task_shared_region_slide = 0xa61;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x450;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad16,10 / 24B115 representative of 12 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPad16_10) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b91ca40);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b9c15e8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x9a8;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x450;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad16,3 / 24B115 representative of 8 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPad16_3) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b9cca40);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000ba715e8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x9a8;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x450;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad17,1 / 24B115 representative of 8 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPad17_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b96d000);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000ba238f8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x418;
            offsets.thread_t_tro = 0x420;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x520;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1d0;
            offsets.thread_jop_pid = 0x1d8;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_mach_exc_os_reason = 0x3c8;
            offsets.thread_mach_exc_type = 0x3cc;
            offsets.thread_mach_exc_code = 0x3d0;
            offsets.thread_mach_exc_subcode = 0x3d8;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone13,1 / 24B115 representative of 4 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPhone13_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ad74640);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00adb4368);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x4d4;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4e0;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone14,2 / 24B115 representative of 4 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPhone14_2) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00adb4640);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00adf42d8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x9ea;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x360;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone14,6 / 24B115 representative of 1 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPhone14_6) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ae00640);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ae402d8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x9ea;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x360;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone14,7 / 24B115 representative of 2 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPhone14_7) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ad94640);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00add42d8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x9ea;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x360;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone15,2 / 24B115 representative of 2 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPhone15_2) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ad70240);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00adaf1e8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x648;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone15,4 / 24B115 representative of 2 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPhone15_4) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00afa0240);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00afdf1e8);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x0;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x648;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x400;
            offsets.thread_t_tro = 0x410;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x438;
            offsets.thread_ctid = 0x4e8;
            offsets.thread_mach_exc_os_reason = 0x3b0;
            offsets.thread_mach_exc_type = 0x3b4;
            offsets.thread_mach_exc_code = 0x3b8;
            offsets.thread_mach_exc_subcode = 0x3c0;
            offsets.thread_ipc_active = 0x42b;
            offsets.thread_ast = 0x42c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone17,3 / 24B115 representative of 1 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPhone17_3) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b858380);
            offsets.pid_hash_descriptor = UINT64_C(0x0);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x450;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone17,5 / 24B115 representative of 1 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPhone17_5) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00b7e8380);
            offsets.pid_hash_descriptor = UINT64_C(0x0);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x450;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x440;
            offsets.thread_ctid = 0x4f0;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.thread_ipc_active = 0x433;
            offsets.thread_ast = 0x434;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone18,1 / 24B115 representative of 2 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPhone18_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b7f4940);
            offsets.pid_hash_descriptor = UINT64_C(0x0);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x778;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x450;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone18,3 / 24B115 representative of 1 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPhone18_3) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b868940);
            offsets.pid_hash_descriptor = UINT64_C(0x0);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x778;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x450;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone18,4 / 24B115 representative of 1 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPhone18_4) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b854940);
            offsets.pid_hash_descriptor = UINT64_C(0x0);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x778;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x450;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone18,5 / 24B115 representative of 1 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPhone18_5) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b92c940);
            offsets.pid_hash_descriptor = UINT64_C(0x0);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x778;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x644;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x408;
            offsets.thread_t_tro = 0x418;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x450;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x448;
            offsets.thread_ctid = 0x4f8;
            offsets.thread_mach_exc_os_reason = 0x3b8;
            offsets.thread_mach_exc_type = 0x3bc;
            offsets.thread_mach_exc_code = 0x3c0;
            offsets.thread_mach_exc_subcode = 0x3c8;
            offsets.thread_ipc_active = 0x43b;
            offsets.thread_ast = 0x43c;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone19,2 / 24B115 representative of 1 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPhone19_2) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b898940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b94fa28);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x640;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x418;
            offsets.thread_t_tro = 0x428;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x460;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1d0;
            offsets.thread_jop_pid = 0x1d8;
            offsets.thread_mutex_lck_mtx_data = 0x450;
            offsets.thread_ctid = 0x500;
            offsets.thread_mach_exc_os_reason = 0x3c8;
            offsets.thread_mach_exc_type = 0x3cc;
            offsets.thread_mach_exc_code = 0x3d0;
            offsets.thread_mach_exc_subcode = 0x3d8;
            offsets.thread_ipc_active = 0x443;
            offsets.thread_ast = 0x444;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone19,3 / 24B115 representative of 1 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPhone19_3) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b7d4940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b88ba28);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x640;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x418;
            offsets.thread_t_tro = 0x428;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x460;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1d0;
            offsets.thread_jop_pid = 0x1d8;
            offsets.thread_mutex_lck_mtx_data = 0x450;
            offsets.thread_ctid = 0x500;
            offsets.thread_mach_exc_os_reason = 0x3c8;
            offsets.thread_mach_exc_type = 0x3cc;
            offsets.thread_mach_exc_code = 0x3d0;
            offsets.thread_mach_exc_subcode = 0x3d8;
            offsets.thread_ipc_active = 0x443;
            offsets.thread_ast = 0x444;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPhone19,7 / 24B115 representative of 1 wired pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF kernelSymbol.allproc.
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B115iPhone19_7) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b820940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b8d7a28);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x640;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x418;
            offsets.thread_t_tro = 0x428;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x460;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1d0;
            offsets.thread_jop_pid = 0x1d8;
            offsets.thread_mutex_lck_mtx_data = 0x450;
            offsets.thread_ctid = 0x500;
            offsets.thread_mach_exc_os_reason = 0x3c8;
            offsets.thread_mach_exc_type = 0x3cc;
            offsets.thread_mach_exc_code = 0x3d0;
            offsets.thread_mach_exc_subcode = 0x3d8;
            offsets.thread_ipc_active = 0x443;
            offsets.thread_ast = 0x444;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* FULL-MATRIX-OFFSETS end */
    /* IPAD19-B8-OFFSETS begin */
    /* iPad19,1 / iPad19,2 on 24B8120 and 24B8156 share one exact kernel layout
     * and identical 60-field offsets; derived from exact kernelcache via rcfinder
     * and XPF kernelSymbol.allproc (confirmed by lara DB allproc).
     * Candidate, unverified on hardware; Experimental mode opt-in only. */
    if (target == KRWDuoRemoteCallTarget24B8120iPad19) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffe000b7f0940);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffe000b8a7a28);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x614;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x640;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x418;
            offsets.thread_t_tro = 0x428;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x460;
            offsets.thread_machine_user_state = 0x110;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b8;
            offsets.thread_rop_pid = 0x1d0;
            offsets.thread_jop_pid = 0x1d8;
            offsets.thread_mutex_lck_mtx_data = 0x450;
            offsets.thread_ctid = 0x500;
            offsets.thread_mach_exc_os_reason = 0x3c8;
            offsets.thread_mach_exc_type = 0x3cc;
            offsets.thread_mach_exc_code = 0x3d0;
            offsets.thread_mach_exc_subcode = 0x3d8;
            offsets.thread_ipc_active = 0x443;
            offsets.thread_ast = 0x444;
            offsets.thread_size = 0x5e8;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7e8;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* IPAD19-B8-OFFSETS end */
    /* FINAL-GAPS-OFFSETS begin */
    /* iPad12,1 / 24A435 representative of 4 pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF/lara cross-checked allproc.
     * ANE carrier plan not supported (plan_supported=false); offsets recorded for completeness. */
    if (target == KRWDuoRemoteCallTarget24A435iPad12_1) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ac14140);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ac52f88);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0x768;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x5ec;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x540;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x3f8;
            offsets.thread_t_tro = 0x408;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x108;
            offsets.thread_machine_kstackptr = 0x150;
            offsets.thread_machine_cpu_data = 0x1b0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x430;
            offsets.thread_ctid = 0x4d8;
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ipc_active = 0x423;
            offsets.thread_ast = 0x424;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad8,9 / 24A435 representative of 12 pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF/lara cross-checked allproc.
     * ANE carrier plan not supported (plan_supported=false); offsets recorded for completeness. */
    if (target == KRWDuoRemoteCallTarget24A435iPad8_9) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ad29230);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ad66798);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0xb88;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x5ec;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0x840;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x3f8;
            offsets.thread_t_tro = 0x3f0;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x108;
            offsets.thread_machine_kstackptr = 0x148;
            offsets.thread_machine_cpu_data = 0x1a0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x418;
            offsets.thread_ctid = 0x4c0;
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ipc_active = 0x40b;
            offsets.thread_ast = 0x40c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* iPad8,9 / 24B115 representative of 12 pair(s);
     * derived offline from the exact kernelcache via rcfinder and XPF/lara cross-checked allproc.
     * ANE carrier plan not supported (plan_supported=false); offsets recorded for completeness. */
    if (target == KRWDuoRemoteCallTarget24B115iPad8_9) {
        static dispatch_once_t once;
        static KRWDuoRemoteCallOffsets offsets;
        dispatch_once(&once, ^{
            offsets = kKRWDuoRemoteCallOffsets24A94425;
            offsets.allproc = UINT64_C(0xfffffff00ad652f0);
            offsets.pid_hash_descriptor = UINT64_C(0xfffffff00ada2868);
            offsets.platform_task_policy = UINT64_C(0x0);
            offsets.proc_list_next = 0x0;
            offsets.proc_ro = 0x18;
            offsets.proc_ro_ucred = 0x30;
            offsets.proc_pid = 0x60;
            offsets.proc_name = 0x55c;
            offsets.proc_task = 0xb88;
            offsets.proc_pid_hash_link = 0xa0;
            offsets.proc_uthlist = 0x90;
            offsets.proc_sigacts = 0x190;
            offsets.proc_sigmask = 0x548;
            offsets.proc_sigignore = 0x54c;
            offsets.proc_sigcatch = 0x550;
            offsets.task_threads = 0x50;
            offsets.task_map = 0x28;
            offsets.task_itk_space = 0x310;
            offsets.task_exc_guard = 0x5ec;
            offsets.task_map_access_flags = 0x6c8;
            offsets.task_shared_region_slide = 0xe28;
            offsets.vm_map_pmap = 0x58;
            offsets.pmap_tte = 0x0;
            offsets.pmap_ttep = 0x8;
            offsets.pmap_min = 0x10;
            offsets.pmap_max = 0x18;
            offsets.pmap_pt_attr = 0x20;
            offsets.thread_task_threads = 0x3f8;
            offsets.thread_t_tro = 0x3f0;
            offsets.thread_options = 0xc8;
            offsets.thread_machine_flags = 0x100;
            offsets.thread_control_port = 0x448;
            offsets.thread_machine_user_state = 0x108;
            offsets.thread_machine_kstackptr = 0x148;
            offsets.thread_machine_cpu_data = 0x1a0;
            offsets.thread_rop_pid = 0x1c8;
            offsets.thread_jop_pid = 0x1d0;
            offsets.thread_mutex_lck_mtx_data = 0x418;
            offsets.thread_ctid = 0x4c0;
            offsets.thread_mach_exc_os_reason = 0x3a8;
            offsets.thread_mach_exc_type = 0x3ac;
            offsets.thread_mach_exc_code = 0x3b0;
            offsets.thread_mach_exc_subcode = 0x3b8;
            offsets.thread_ipc_active = 0x40b;
            offsets.thread_ast = 0x40c;
            offsets.thread_size = 0x5d0;
            offsets.cpu_active_thread = 0x30;
            offsets.cpu_pending_ast = 0x4c;
            offsets.uthread_siglist = 0xf4;
            offsets.uthread_sigmask = 0xfc;
            offsets.uthread_list = 0x118;
            offsets.thread_zone_element_size = 0x7d0;
            offsets.thread_ro_owner = 0x0;
            offsets.thread_ro_task = 0x28;
            offsets.thread_ro_exc_actions = 0x30;
            offsets.arm_kernel_saved_state_sp = 0x60;
            offsets.ipc_space_table = 0x48;
            offsets.ipc_entry_object = 0x0;
            offsets.ipc_entry_size = 0x18;
            offsets.ipc_port_kobject = 0x50;
            if (TerminusResolvedAllproc) offsets.allproc = TerminusResolvedAllproc;
            if (TerminusResolvedPidHashDescriptor) offsets.pid_hash_descriptor = TerminusResolvedPidHashDescriptor;
            if (TerminusResolvedPlatformTaskPolicy) offsets.platform_task_policy = TerminusResolvedPlatformTaskPolicy;
        });
        if (TerminusResolvedTaskSharedSlideOffset) offsets.task_shared_region_slide = TerminusResolvedTaskSharedSlideOffset;
        if (TerminusResolvedProcTaskOffset) offsets.proc_task = TerminusResolvedProcTaskOffset;
        if (TerminusResolvedThreadTROOffset) offsets.thread_t_tro = TerminusResolvedThreadTROOffset;
        if (TerminusResolvedThreadROTaskOffset) offsets.thread_ro_task = TerminusResolvedThreadROTaskOffset;
        return &offsets;
    }
    /* FINAL-GAPS-OFFSETS end */
    return NULL;
}

/* Existing call sites use both address-of and direct-member forms. */
#define kKRWDuoRemoteCallOffsetsCurrent \
    (*KRWDuoRemoteCallOffsetsEffective())

#endif
