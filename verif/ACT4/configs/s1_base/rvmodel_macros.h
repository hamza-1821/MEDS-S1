#ifndef MEDS_S1_RVMODEL_MACROS_H
#define MEDS_S1_RVMODEL_MACROS_H

/*
  ACT's tohost convention is observed by the simulation harness.
  Keep this section even if the processor does not implement HTIF.
 */
#define RVMODEL_DATA_SECTION \
  .pushsection .tohost,"aw",@progbits; \
  .balign 8; .global tohost; tohost: .dword 0; \
  .balign 8; .global fromhost; fromhost: .dword 0; \
  .popsection;

/*
  Deliberately do not define STANDARD_SM_SUPPORTED.
  This target has no standard machine-CSR support yet.
  Also leave RVMODEL_BOOT and RVMODEL_BOOT_TO_MMODE undefined.
*/

#define RVMODEL_HALT_PASS \
  li x1, 1;              \
  la t0, tohost;          \
  sw x1, 0(t0);            \
  sw x0, 4(t0);            \
1: j 1b;

#define RVMODEL_HALT_FAIL \
  li x1, 3;              \
  la t0, tohost;          \
  sw x1, 0(t0);            \
  sw x0, 4(t0);            \
2: j 2b;


//  Console output is not implemented in the current simulation environment.
//  ACT test pass/fail is reported through the tohost mechanism. Build fails without this macro for RV64I

#define RVMODEL_IO_WRITE_STR(_R1, _R2, _R3, _STR_PTR)

#endif /* MEDS_S1_RVMODEL_MACROS_H */
