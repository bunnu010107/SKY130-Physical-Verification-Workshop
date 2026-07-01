#!/bin/bash
# Advanced Integration Script for Module 05
# Full chip LVS and verification flow

echo "=== SKY130 Advanced Integration Verification ==="

# Step 1: Extract schematic netlist
cd ../schematic
xschem -n -s -x --rcfile xschemrc por_core_sky130.sch

# Step 2: Extract layout netlist
cd ../layout
magic -d XR -noconsole << EOF
    load por_core_sky130
    extract all
    ext2spice lvs
    ext2spice
    quit
EOF

# Step 3: Run LVS comparison
cd ../netgen
netgen -batch lvs "../layout/por_core_sky130.spice por_core_sky130" \
    "../schematic/por_core_sky130.spice por_core_sky130" \
    /usr/local/share/pdk/sky130A/libs.tech/netgen/sky130A_setup.tcl \
    por_comp.out | tee por_lvs.log

echo "Advanced verification complete."
