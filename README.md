# Boolean Algebra and Karnaugh Map Simplification Using Verilog HDL

This repository implements the 20 exercises shown in the assignment image:
10 Boolean-algebra expressions and 10 two-/three-variable Karnaugh-map
problems. It includes synthesizable combinational RTL, an exhaustive testbench,
truth tables, K-map cell layouts, simplification notes, and waveform output.

## Repository structure

```text
boolean-algebra-kmap-verilog/
├── rtl/
│   ├── part_a_boolean_algebra.v
│   └── part_b_kmap_designs.v
├── tb/
│   └── tb_all_designs.v
├── docs/
│   ├── part_a_simplification.md
│   ├── part_b_kmap_solutions.md
│   └── kmap_layouts.md
└── README.md
```

## Tools

- Icarus Verilog (`iverilog`) to compile
- `vvp` to run the simulation
- GTKWave (optional) to inspect the VCD waveform

## Run the complete verification

From the repository root:

```bash
iverilog -g2012 -o verify.out rtl/part_a_boolean_algebra.v rtl/part_b_kmap_designs.v tb/tb_all_designs.v
vvp verify.out
```

The testbench checks all 20 outputs for all eight ABC combinations and creates
`all_designs_waveform.vcd`.

Open the waveform:

```bash
gtkwave all_designs_waveform.vcd
```

## Boolean notation

- `A'` means NOT A.
- `AB` means A AND B.
- `A + B` means A OR B.
- `Σm(...)` lists minterms where F=1.
- `ΠM(...)` lists maxterms where F=0.
- `d(...)` lists don't-care input combinations.

Minterm indexing for three variables uses `ABC` as a binary number, with A as
the most significant bit. Two-variable indexing uses `AB`.
