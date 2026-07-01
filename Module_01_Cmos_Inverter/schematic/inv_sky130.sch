v {xschem version=3.2.1 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 1950 -1180 1950 -1140 {
lab=VGND}
N 1950 -1280 1950 -1240 {
lab=vout}
N 1950 -1370 1950 -1340 {
lab=VPWR}
N 1910 -1310 1910 -1210 {
lab=vin}
N 1890 -1260 1910 -1260 {
lab=vin}
N 1950 -1260 2010 -1260 {
lab=vout}
N 1950 -1210 1970 -1210 {
lab=VGND}
N 1970 -1210 1970 -1160 {
lab=VGND}
N 1950 -1160 1970 -1160 {
lab=VGND}
C {sky130_fd_pr/nfet_01v8.sym} 1930 -1210 0 0 {name=Mn1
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
C {devices/ipin.sym} 1890 -1260 0 0 {name=p1 lab=vin}
C {devices/iopin.sym} 1950 -1140 0 0 {name=p1 lab=VGND
}
C {devices/iopin.sym} 1950 -1370 0 0 {name=p1 lab=VPWR}
C {devices/opin.sym} 2010 -1260 0 0 {name=p1 lab=vout}
C {sky130_fd_pr/pfet3_01v8.sym} 1930 -1310 0 0 {name=Mp1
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
