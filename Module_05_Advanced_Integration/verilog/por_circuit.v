module por_circuit (
    input wire vdd_core,
    input wire vdd_io,
    input wire vss,
    output wire por_n,
    output wire por
);

    // Power-On-Reset circuit logic
    // Resistor-capacitor delay network
    wire rc_node;
    
    // High voltage inverter chain
    sky130_fd_sc_hd__inv_1 u_inv1 (.A(rc_node), .Y(por_n), .VPWR(vdd_core), .VGND(vss));
    sky130_fd_sc_hd__inv_1 u_inv2 (.A(por_n), .Y(por), .VPWR(vdd_core), .VGND(vss));
    
endmodule
