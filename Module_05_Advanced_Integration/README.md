# Module 05 — Advanced Integration & Tapeout Sign-off

This module covers analog POR design, full-chip wrapper integration, and OpenLane automation.

## Files
- `schematic/por_core_sky130.sch` — Power-On-Reset schematic
- `layout/por_core_sky130.mag` — Analog layout
- `verilog/por_circuit.v` — Structural Verilog
- `verilog/user_project_wrapper.v` — Top-level chip wrapper
- `netgen/por_comp.out` — LVS report
- `scripts/run_full_lvs.sh` — Full verification automation

## POR Specifications
- Weak pull-up: 0.5µm PMOS
- RC delay: 20µm × 0.69µm high-poly resistor
- Threshold: ~1.2V with ~10µs delay
