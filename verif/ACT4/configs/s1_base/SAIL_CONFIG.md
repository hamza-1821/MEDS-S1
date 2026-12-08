# Creating and maintaining `sail.json`

Generate the full default config once using the project's installed Sail 0.16
binary (run from the MEDS-S1 repository root):

```bash
SAIL="$HOME/.local/opt/sail-riscv-0.16/bin/sail_riscv_sim"
"$SAIL" --print-default-config > verif/ACT4/configs/s1_base/sail.json
```

Then edit `sail.json` manually, preserving Sail's field names and structure.
The following values must match the current MEDS-S1 ACT target:

| Sail setting | Value |
|---|---:|
| `base.xlen` | `64` |
| `memory.physaddr_bits` | `40` |
| `memory.pmp.count` | `0` |
| `memory.pmp.usable_count` | `0` |
| DRAM region base | `0x80000000` |
| DRAM region size | `0x40000000` |

Disable optional ISA extensions not declared in `s1_base.yaml`, using the exact
switches in the generated Sail 0.16 file. Do not create keys that are absent
from the schema. Preserve other defaults unless they conflict with the MEDS-S1
execution environment.

Validate after editing:

```bash
python3 -m json.tool verif/ACT4/configs/s1_base/sail.json >/dev/null
"$SAIL" --validate-config \
  --config verif/ACT4/configs/s1_base/sail.json
```

Schema validation checks the JSON structure and permitted values. It does not
prove that the configuration matches the RTL or the UDB description; that is a
separate consistency review.
