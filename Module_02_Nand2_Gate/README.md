# Module 02 — 2-Input NAND Gate Design

This module demonstrates a custom 2-input NAND gate using stacked NMOS and parallel PMOS transistors.

## Files
- `schematic/nand2_sky130.sch` — NAND gate schematic
- `schematic/nand2_sky130.sym` — Gate symbol
- `schematic/tb_nand2_sky130.sch` — Dual-input testbench
- `layout/nand2_sky130.mag` — Custom layout
- `simulation/tb_nand2_sky130.spice` — SPICE netlist
- `netgen/comp.out` — LVS verification report

## Topology
- Pull-up: Parallel PMOS (A, B → VPWR)
- Pull-down: Series NMOS (A → B → VGND)
- Output: VY
