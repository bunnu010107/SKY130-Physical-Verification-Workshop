# SKY130 Verification Workshop

This repository documents a hands-on exploration of physical verification methodologies using the open-source SkyWater 130nm Process Design Kit (PDK). The work presented here demonstrates industry-standard verification flows required prior to silicon fabrication, encompassing schematic capture, layout design, Design Rule Checking (DRC), Layout Versus Schematic (LVS) verification, parasitic extraction, and full-chip integration sign-off.

The modules progress from foundational transistor-level design through complex hierarchical verification, using Magic VLSI, Xschem, Netgen, Ngspice, and OpenLane. Each module includes original design files, verification scripts, and annotated screenshots illustrating the complete workflow from concept to tapeout readiness.

---

## Toolchain Overview

| Category | Tool | Role |
|----------|------|------|
| PDK | SKY130A | 130nm open-source process characterization |
| Schematic | Xschem | Circuit capture and SPICE netlist generation |
| Layout | Magic VLSI | Custom layout, DRC, and extraction |
| Verification | Netgen | Netlist comparison and LVS |
| Simulation | Ngspice | Transient and DC circuit analysis |
| Automation | OpenLane | RTL-to-GDSII digital implementation |

---

## Module Index

### Module 01 — CMOS Inverter Design & Verification
*Custom inverter schematic, symbol generation, testbench simulation, and layout extraction with LVS sign-off.*

**Key Deliverables:**
- `schematic/inv_sky130.sch` — Transistor-level schematic with custom W/L sizing
- `schematic/inv_sky130.sym` — Hierarchical symbol for top-level integration
- `schematic/tb_inv_sky130.sch` — Transient testbench with PWL stimulus
- `layout/inv_sky130.mag` — Magic layout with extracted parasitics
- `simulation/tb_inv_sky130.spice` — Ngspice-compatible netlist
- `netgen/comp.out` — LVS comparison report

**Parameter Notes:**
- PMOS width: 4.0 µm (2 fingers)  
- NMOS width: 6.0 µm (2 fingers)  
- Channel length: 0.15 µm  
- Supply: 1.8 V (typical corner)  

**Simulation Setup:**
```spice
.lib /usr/local/share/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.control
save all
tran 500p 1u
plot v(vin) v(vout)
.endc
```

![Xschem Tool Setup](Resources/Module_01/tool_xschem.png)
![Magic Layout Tool](Resources/Module_01/tool_magic.png)
![Netgen LVS Verification](Resources/Module_01/tool_netgen.png)

---

### Module 02 — 2-Input NAND Gate Design
*Combinational logic gate design using stacked NMOS and parallel PMOS topologies, with dual-input transient characterization.*

**Key Deliverables:**
- `schematic/nand2_sky130.sch` — Pull-up/pull-down network schematic
- `schematic/nand2_sky130.sym` — Gate-level symbol
- `schematic/tb_nand2_sky130.sch` — Dual-input sweep testbench
- `layout/nand2_sky130.mag` — Custom layout with stacked devices
- `netgen/comp.out` — LVS verification report

**Topology:**
- Series NMOS pull-down (A → B → VGND)  
- Parallel PMOS pull-up (A/B → VPWR)  
- Shared output node: VY  

**Input Stimuli:**
```spice
VA: PWL(0 0 50n 0.0 400n 1.8 800n 1.8 1200n 0.0)
VB: PWL(0 0 200n 0.0 600n 1.8 1000n 1.8 1400n 0.0)
```

![DRC Check Example](Resources/Module_02/drc_check.png)
![LVS Flow Overview](Resources/Module_02/lvs_flow.png)

---

### Module 03 — Design Rule Verification Suite
*Systematic investigation of SkyWater 130nm manufacturing constraints, including width, spacing, via, density, antenna, and latch-up rules.*

**Exercise Layouts:**
| File | Rule Category | Violation Type |
|------|---------------|----------------|
| `width_check.mag` | Minimum width | Metal1 trace too narrow |
| `spacing_check.mag` | Minimum spacing | Adjacent metal1 features |
| `min_area.mag` | Minimum area | Local interconnect island |
| `via_overlap.mag` | Enclosure | Via1 landing pad overlap |
| `density_check.mag` | Density | Metal2 fill distribution |
| `well_rule.mag` | Well | N-well spacing and enclosure |

**Verification Scripts:**
```bash
# Automated DRC runner
bash scripts/run_drc.sh
```

**Key Screenshots:**

![Width Rule Violation](Resources/Module_03/width_rule.png)
![Spacing Rule Violation](Resources/Module_03/spacing_rule.png)
![Via Size Check](Resources/Module_03/via_size.png)
![Derived Layers](Resources/Module_03/derived_layers.png)
![Parameterized Devices](Resources/Module_03/param_devices.png)
![Latch-up Rules](Resources/Module_03/latchup_rules.png)
![Antenna Check](Resources/Module_03/antenna_check.png)
![Density Check](Resources/Module_03/density_check.png)
![Layer Stack Reference](Resources/Module_03/layer_stack.jpg)

---

### Module 04 — LVS Debugging & Netlist Analysis
*Structured approach to identifying and resolving common LVS mismatches, including blackbox cells, property errors, pin permutations, and hierarchy flattening.*

**Exercises:**
| Exercise | Focus | Files |
|----------|-------|-------|
| 1 | Basic match | `circuit_A.spice`, `circuit_B.spice` |
| 2 | Pin mismatch | `lvs_mismatch.out` |
| 3 | Property errors | `lvs_match.out` |

**Verification Scripts:**
```bash
# Run all LVS comparisons
bash scripts/run_lvs.sh
```

**Key Concepts:**
- **Blackbox handling:** Empty subckts treated as abstract interfaces  
- **Permutation:** Resistor/diode pin swapping for equivalence  
- **Proxy pins:** Automatically inserted for missing ports  
- **Fill cells:** Excluded via `MAGIC_EXT_USE_GDS=1`  

![Netgen GUI](Resources/Module_04/netgen_gui.png)
![Blackbox Comparison](Resources/Module_04/blackbox_comp.png)
![Standard Cell Missing](Resources/Module_04/stdcell_missing.png)
![Resistor Property Fix](Resources/Module_04/resistor_fix.png)
![Property Mismatch](Resources/Module_04/prop_mismatch.png)
![Property Fixed](Resources/Module_04/prop_fixed.png)
![Subcircuit Match](Resources/Module_04/subckt_match.png)
![Pin Permutation](Resources/Module_04/permute_pins.png)
![Fillcell Ignore](Resources/Module_04/fillcell_ignore.png)
![Verilog Blackbox](Resources/Module_04/verilog_blackbox.png)

---

### Module 05 — Advanced Integration & Tapeout Sign-off
*Analog Power-On-Reset (POR) core integration, full-chip wrapper design, and OpenLane RTL-to-GDSII automation.*

**Key Deliverables:**
- `schematic/por_core_sky130.sch` — RC-delay POR schematic with high-value resistor
- `layout/por_core_sky130.mag` — Analog layout with parasitic extraction
- `verilog/por_circuit.v` — Structural Verilog for digital synthesis
- `verilog/user_project_wrapper.v` — Top-level chip integration module
- `netgen/por_comp.out` — Hierarchical LVS report
- `scripts/run_full_lvs.sh` — Complete verification automation

**POR Specifications:**
- Weak pull-up: 0.5 µm / 0.15 µm PMOS  
- Strong reset NMOS: 6.0 µm / 0.15 µm  
- RC delay element: 20 µm × 0.69 µm high-poly resistor  
- Threshold: ~1.2 V with ~10 µs delay  

**OpenLane Flow:**
![OpenLane RTL-to-GDSII](Resources/Module_05/openlane_flow.png)

**Extraction Screenshots:**
![Xschem Extraction](Resources/Module_05/xschem_extract.png)
![Magic Extraction](Resources/Module_05/magic_extract.png)
![Diode Mismatch](Resources/Module_05/diode_mismatch.png)
![Via3 Fix](Resources/Module_05/via3_fix.png)

**Tapeout Files:**
- `seal_ring.mag` — Foundry seal ring template  
- `gds_example.gds` — Final GDSII output sample  

---

## Quick Start

```bash
# Clone repository
git clone <your-repo-url>
cd SKY130_Verification_Workshop

# Module 01 — Inverter simulation
cd Module_01_Cmos_Inverter/schematic
xschem -s tb_inv_sky130.sch
ngspice ../simulation/tb_inv_sky130.spice

# Module 03 — Run DRC suite
cd ../Module_03_Drc_Verification
bash scripts/run_drc.sh

# Module 04 — Run LVS suite
cd ../Module_04_Lvs_Debugging
bash scripts/run_lvs.sh

# Module 05 — Full-chip verification
cd ../Module_05_Advanced_Integration
bash scripts/run_full_lvs.sh
```

---

## Acknowledgments

This work builds upon the open-source SkyWater PDK and the broader open-source EDA community. The SKY130 PDK is provided by Google and SkyWater Technology. Tools used include Magic VLSI by Tim Edwards, Xschem by Stefan Schippers, Netgen by Tim Edwards, and Ngspice by the SPICE Group. The OpenLane flow is maintained by the Efabless team.

## License

This repository is licensed under the Apache License 2.0. See `LICENSE` for details.
