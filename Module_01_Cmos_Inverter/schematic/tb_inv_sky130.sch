v {xschem version=3.2.1 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 1840 -1300 2240 -1300 {
lab=GND}
N 1840 -1360 1930 -1360 {
lab=vin}
N 2230 -1360 2350 -1360 {
lab=#net1}
N 2230 -1320 2240 -1320 {
lab=GND}
N 2240 -1320 2240 -1300 {
lab=GND}
N 2240 -1300 2350 -1300 {
lab=GND}
N 2230 -1340 2280 -1340 {
lab=vout}
N 2280 -1340 2280 -1330 {
lab=vout}
N 1890 -1390 1890 -1360 {
lab=vin}
C {devices/vsource.sym} 1840 -1330 0 0 {name=Vsrc value="PWL(0 0 25n 0.0 850n 1.8)"}
C {devices/vsource.sym} 2350 -1330 0 0 {name=Vpwr value=1.8}
C {devices/gnd.sym} 2120 -1300 0 0 {name=l1 lab=GND}
C {devices/code_shown.sym} 2000 -1520 0 0 {name=s1 only_toplevel=false value=".lib /usr/local/share/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt"}
C {devices/code_shown.sym} 2100 -1220 0 0 {name=s2 only_toplevel=false value=".control\nsave all\ntran 500p 1u\nplot v(vin) v(vout)\n.endc"}
C {inv_sky130.sym} 2080 -1340 0 0 {name=x1}
C {devices/opin.sym} 1890 -1390 0 0 {name=p1 lab=vin}
C {devices/opin.sym} 2280 -1330 0 0 {name=p1 lab=vout}
