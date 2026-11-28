/* ZV-E10 原厂 WidgetSystem::dispatchMouseRelease / dispatchMousePress Thumb-2 复原跳板 */
.syntax unified
.thumb
.section .text

.balign 4
.global zvp_mtf_orig_release
.hidden zvp_mtf_orig_release
.thumb_func
zvp_mtf_orig_release:
    push.w {r4, r5, r6, r7, r8, sb, sl, lr}
    sub sp, #0x20
    mov.w r8, #0x14
    movs r2, #1
    ldr.w pc, [pc, #0]
.global zvp_mtf_rel_resume_slot
.hidden zvp_mtf_rel_resume_slot
zvp_mtf_rel_resume_slot:
    .word 0

.balign 4
.global zvp_mtf_orig_press
.hidden zvp_mtf_orig_press
.thumb_func
zvp_mtf_orig_press:
    push.w {r4, r5, r6, r7, r8, sb, sl, lr}
    sub sp, #0x20
    mov.w sb, #0x14
    movs r2, #1
    ldr.w pc, [pc, #0]
.global zvp_mtf_prs_resume_slot
.hidden zvp_mtf_prs_resume_slot
zvp_mtf_prs_resume_slot:
    .word 0

/* ZV-E10 libObj.so @ 0x006181C8 dispatchMouseMove 12字节序言跳板:
 *   e92d 47f0 (2D E9 F0 47)  push.w {r4, r5, r6, r7, r8, sb, sl, lr}
 *   b08a      (8A B0)        sub sp, #0x28
 *   f04f 0814 (4F F0 14 08)  mov.w r8, #0x14
 *   af04      (04 AF)        add r7, sp, #0x10
 */
.balign 4
.global zvp_mtf_orig_move
.hidden zvp_mtf_orig_move
.thumb_func
zvp_mtf_orig_move:
    push.w {r4, r5, r6, r7, r8, sb, sl, lr}
    sub sp, #0x28
    mov.w r8, #0x14
    add r7, sp, #0x10
    ldr.w pc, [pc, #0]
.global zvp_mtf_mov_resume_slot
.hidden zvp_mtf_mov_resume_slot
zvp_mtf_mov_resume_slot:
    .word 0

.section .note.GNU-stack,"",%progbits
