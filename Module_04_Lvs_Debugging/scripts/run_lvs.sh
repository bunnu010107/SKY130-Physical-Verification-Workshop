#!/bin/bash
# LVS Verification Script for Module 04
# Automated netlist comparison using netgen

echo "=== SKY130 LVS Debugging Suite ==="

NETGEN_CMD="netgen -batch lvs"
SETUP="/usr/local/share/pdk/sky130A/libs.tech/netgen/sky130A_setup.tcl"

echo "Running Exercise 1: Basic LVS Match"
$NETGEN_CMD "netlists/circuit_A.spice top" "netlists/circuit_B.spice top" $SETUP netlists/lvs_match.out | tee netlists/lvs_match.log

echo "Running Exercise 2: Pin Mismatch Analysis"
$NETGEN_CMD "netlists/circuit_A.spice top" "netlists/circuit_B.spice top" $SETUP netlists/lvs_mismatch.out -json | tee netlists/lvs_mismatch.log

echo "LVS debugging exercises complete."
