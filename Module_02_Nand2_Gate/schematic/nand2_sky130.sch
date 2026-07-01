v {xschem version=3.2.1 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 2100 -1140 2100 -1100 {
lab=VGND}
N 2100 -1240 2100 -1200 {
lab=VGND}
N 2100 -1340 2100 -1300 {
lab=#net1}
N 2100 -1440 2100 -1410 {
lab=VY}
N 2060 -1380 2060 -1180 {
lab=VA}
N 2040 -1300 2060 -1300 {
lab=VA}
N 2100 -1300 2160 -1300 {
lab=VGND}
N 2100 -1200 2120 -1200 {
lab=VGND}
N 2120 -1200 2120 -1140 {
lab=VGND}
N 2100 -1140 2120 -1140 {
lab=VGND}
N 2040 -1400 2060 -1400 {
lab=VB}
N 2060 -1400 2060 -1380 {
lab=VB}
N 2100 -1410 2160 -1410 {
lab=VY}
N 2160 -1410 2160 -1400 {
lab=VY}
C {sky130_fd_pr/nfet_01v8.sym} 2080 -1200 0 0 {name=Mn1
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
C {devices/ipin.sym} 2040 -1300 0 0 {name=p1 lab=VA}
C {devices/iopin.sym} 2100 -1100 0 0 {name=p1 lab=VGND
}
C {devices/opin.sym} 2160 -1400 0 0 {name=p1 lab=VY}
C {sky130_fd_pr/nfet_01v8.sym} 2080 -1300 0 0 {name=Mn2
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
C {sky130_fd_pr/pfet3_01v8.sym} 2080 -1410 0 0 {name=Mp1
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
C {sky130_fd_pr/pfet3_01v8.sym} 2080 -1510 0 0 {name=Mp2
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
C {devices/iopin.sym} 2100 -1640 0 0 {name=p1 lab=VPWR}
C {devices/ipin.sym} 2040 -1400 0 0 {name=p2 lab=VB}
N 2100 -1540 2100 -1510 {
lab=VPWR}
N 2100 -1640 2100 -1540 {
lab=VPWR}
N 2100 -1100 2160 -1100 {
lab=VGND}
N 2160 -1100 2160 -1410 {
lab=VY}
