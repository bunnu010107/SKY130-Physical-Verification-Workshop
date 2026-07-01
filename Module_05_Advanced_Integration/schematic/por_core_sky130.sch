v {xschem version=3.2.1 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 2200 -1140 2200 -1100 {
lab=VGND}
N 2200 -1240 2200 -1200 {
lab=VGND}
N 2200 -1340 2200 -1300 {
lab=#net1}
N 2200 -1440 2200 -1410 {
lab=vpor}
N 2160 -1380 2160 -1180 {
lab=vin}
N 2140 -1300 2160 -1300 {
lab=vin}
N 2200 -1300 2260 -1300 {
lab=VGND}
N 2200 -1200 2220 -1200 {
lab=VGND}
N 2220 -1200 2220 -1140 {
lab=VGND}
N 2200 -1140 2220 -1140 {
lab=VGND}
N 2140 -1400 2160 -1400 {
lab=vpor}
N 2160 -1400 2160 -1380 {
lab=vpor}
N 2200 -1410 2260 -1410 {
lab=vpor}
N 2260 -1410 2260 -1400 {
lab=vpor}
C {sky130_fd_pr/nfet_01v8.sym} 2180 -1200 0 0 {name=Mn_rst
L=0.15
W=6.0
nf=2 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {devices/ipin.sym} 2140 -1300 0 0 {name=p1 lab=vin}
C {devices/iopin.sym} 2200 -1100 0 0 {name=p1 lab=VGND}
C {devices/opin.sym} 2260 -1400 0 0 {name=p1 lab=vpor}
C {sky130_fd_pr/nfet_01v8.sym} 2180 -1300 0 0 {name=Mn_driver
L=0.15
W=6.0
nf=2 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet3_01v8.sym} 2180 -1410 0 0 {name=Mp_pullup
L=0.15
W=4.0
body=VPWR
nf=2
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet3_01v8.sym} 2180 -1510 0 0 {name=Mp_weak
L=0.15
W=0.5
body=VPWR
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {devices/iopin.sym} 2200 -1640 0 0 {name=p1 lab=VPWR}
C {devices/ipin.sym} 2140 -1400 0 0 {name=p2 lab=vpor}
N 2200 -1540 2200 -1510 {
lab=VPWR}
N 2200 -1640 2200 -1540 {
lab=VPWR}
N 2200 -1100 2260 -1100 {
lab=VGND}
N 2260 -1100 2260 -1410 {
lab=vpor}
C {sky130_fd_pr/res_xhigh_po_0p69.sym} 2260 -1250 0 0 {name=Rcap
L=20
W=0.69
model=res_xhigh_po_0p69
spiceprefix=X
}
C {devices/ipin.sym} 2260 -1220 0 0 {name=p3 lab=rc_node}
