v {xschem version=3.4.4 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 430 160 430 210 {
lab=Vout}
N 430 100 490 100 {
lab=Vdd}
N 490 100 490 130 {
lab=Vdd}
N 430 130 490 130 {
lab=Vdd}
N 430 240 490 240 {
lab=GND}
N 490 240 490 270 {
lab=GND}
N 430 270 490 270 {
lab=GND}
N 430 270 430 320 {
lab=GND}
N 430 320 520 320 {
lab=GND}
N 390 130 390 240 {
lab=Vin}
N 200 180 320 180 {
lab=Vin}
N 320 130 320 180 {
lab=Vin}
N 320 130 390 130 {
lab=Vin}
N 320 180 320 240 {
lab=Vin}
N 320 240 390 240 {
lab=Vin}
N 200 320 430 320 {
lab=GND}
N 200 240 200 320 {
lab=GND}
N 370 10 430 10 {
lab=Vdd}
N 370 10 370 100 {
lab=Vdd}
N 370 100 430 100 {
lab=Vdd}
N 430 70 530 70 {
lab=GND}
N 530 70 530 320 {
lab=GND}
N 520 320 530 320 {
lab=GND}
C {nmos4.sym} 410 240 0 0 {name=M1 model=nmos w=5u l=0.18u del=0 m=1}
C {pmos4.sym} 410 130 0 0 {name=M2 model=pmos w=5u l=0.18u del=0 m=1}
C {code_shown.sym} 960 180 0 0 {name=s1 only_toplevel=false value=".model nmos NMOS (LEVEL=1 VTO=0.7 KP=120u LAMBDA=0.02)"}
C {code_shown.sym} 960 280 0 0 {name=s2 only_toplevel=false value=".model pmos PMOS (LEVEL=1 VTO=-0.7 KP=50u LAMBDA=0.02)"}
C {vsource.sym} 430 40 0 0 {name=V1 value=1.8 savecurrent=false}
C {gnd.sym} 430 320 0 0 {name=l1 lab=GND}
C {vsource.sym} 200 210 0 1 {name=V2 value="PULSE(0 1.8 0 1n 1n 5u 10u)" savecurrent=false}
C {opin.sym} 430 180 0 0 {name=p1 lab=Vout}
C {lab_pin.sym} 200 180 0 0 {name=p2 sig_type=std_logic lab=Vin}
C {lab_pin.sym} 430 10 1 0 {name=p3 sig_type=std_logic lab=Vdd}
C {code_shown.sym} 960 370 0 0 {name=s3 only_toplevel=false value="
.tran 10n 30u
.save all
"}
