# Netgen setup for Module 05 Advanced Integration
set setup_file /usr/local/share/pdk/sky130A/libs.tech/netgen/sky130A_setup.tcl
source $setup_file

# Additional permute rules for resistors
permute "-circuit1 res_xhigh_po_0p69" A B
permute "-circuit2 res_xhigh_po_0p69" A B
