# Module 01 — CMOS Inverter Design

This module covers the complete design flow for a custom CMOS inverter in SKY130.

## Files
- `schematic/inv_sky130.sch` — Custom inverter schematic
- `schematic/inv_sky130.sym` — Symbol for hierarchical use
- `schematic/tb_inv_sky130.sch` — Transient testbench
- `layout/inv_sky130.mag` — Magic layout
- `simulation/tb_inv_sky130.spice` — SPICE netlist
- `netgen/comp.out` — LVS report

## Parameters
- PMOS: W=4.0µm, L=0.15µm, nf=2
- NMOS: W=6.0µm, L=0.15µm, nf=2
- Supply: 1.8V
