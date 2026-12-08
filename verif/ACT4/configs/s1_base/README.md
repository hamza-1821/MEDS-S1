# `s1_base` ACT4 configuration

This is the neutral, PR-facing configuration name. The current instruction
target is RV64I; no internal stage label appears in the configuration name.

## Files

- `test_config.yaml`: ACT4 framework entry point.
- `s1_base.yaml`: UDB architecture configuration.
- `link.ld`: links the ELF into DRAM at `0x80000000` (1 GiB).
- `rvmodel_macros.h`: ACT-specific result reporting through `tohost`.
- `rvtest_config.h` and `rvtest_config.svh`: ACT support headers.
- `sail.json`: create from the installed Sail 0.16 binary and then maintain
  manually; see `../../ACT4_ENVIRONMENT.md`.

## Scope cautions

The UDB uses `Sm` to provide `MXLEN` under the ACT/UDB convention for a simple
machine-mode target. It does not claim standard machine CSR support. Therefore
`Zicsr` is not declared, `STANDARD_SM_SUPPORTED` remains undefined,
`include_priv_tests` is false, and no PMP entries are claimed. Do not add
extensions merely because they appear in a broader SoC profile or specification
roadmap; reflect the currently implemented core.

The Sail configuration must be consistent with this UDB file and linker map.
Do not copy the CVW Sail configuration wholesale.
