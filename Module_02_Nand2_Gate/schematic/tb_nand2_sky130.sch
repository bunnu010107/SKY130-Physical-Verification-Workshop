v {xschem version=3.2.1 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 1900 -1380 2300 -1380 {
lab=GND}
N 1900 -1440 1990 -1440 {
lab=VA}
N 2290 -1440 2410 -1440 {
lab=#net1}
N 2290 -1400 2300 -1400 {
lab=GND}
N 2300 -1400 2300 -1380 {
lab=GND}
N 2300 -1380 2410 -1380 {
lab=GND}
N 2290 -1420 2340 -1420 {
lab=VY}
N 2340 -1420 2340 -1410 {
lab=VY}
N 1950 -1470 1950 -1440 {
lab=VA}
N 1900 -1410 1990 -1410 {
lab=VB}
N 1950 -1500 1950 -1470 {
lab=VB}
C {devices/vsource.sym} 1900 -1350 0 0 {name=Vsrc_A value="PWL(0 0 50n 0.0 400n 1.8 800n 1.8 1200n 0.0)"}
C {devices/vsource.sym} 1900 -1290 0 0 {name=Vsrc_B value="PWL(0 0 200n 0.0 600n 1.8 1000n 1.8 1400n 0.0)"}
C {devices/vsource.sym} 2410 -1350 0 0 {name=Vpwr value=1.8}
C {devices/gnd.sym} 2180 -1380 0 0 {name=l1 lab=GND}
C {devices/code_shown.sym} 2060 -1600 0 0 {name=s1 only_toplevel=false value=".lib /usr/local/share/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt"}
C {devices/code_shown.sym} 2160 -1300 0 0 {name=s2 only_toplevel=false value=".control\nsave all\ntran 500p 1.5u\nplot v(VA) v(VB) v(VY)\n.endc"}
C {nand2_sky130.sym} 2140 -1420 0 0 {name=x1}
C {devices/opin.sym} 1950 -1470 0 0 {name=p1 lab=VA}
C {devices/opin.sym} 1950 -1500 0 0 {name=p2 lab=VB}
C {devices/opin.sym} 2340 -1410 0 0 {name=p3 lab=VY}
