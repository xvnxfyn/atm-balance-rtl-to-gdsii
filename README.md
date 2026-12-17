# Register saldo ATM digital

Kevin Maulana Sofyan · 101032400170 · Kelompok J  
Aplikasi Sistem Digital, Telkom University

[Laporan lengkap (PDF)](Laporan_ATM_Kevin.pdf)

Modul Verilog-2001 menyimpan saldo 8 bit. Reset sinkron aktif tinggi mengisi saldo 100. Aktifkan commit selama satu siklus per transaksi. deposit bernilai 1 untuk setor dan 0 untuk tarik. Nominal nol, penarikan melebihi saldo, dan setoran yang melampaui 255 ditolak.

## Simulasi Icarus Verilog

```sh
iverilog -g2001 -s tb_atm_balance -o sim.vvp atm_balance.v tb_atm_balance.v
vvp sim.vvp
```

Hasil uji modul mencakup 12 langkah terarah dan 131.072 kombinasi dalam 393.228 siklus. Waveform disimpan sebagai balance.vcd.

## FPGA

Buka Kevin_Maulana_Sofyan.qpf di Quartus Prime Lite 25.1 dan jalankan Start Compilation. Target Cyclone IV E EP4CE22F17C6 pada periode 20 ns menggunakan 38 LE dan 8 register. Fmax terendah 74,93 MHz. Tetapkan pin dan standar I/O sebelum memprogram board.

## ASIC

Pada lingkungan LibreLane 3.0.17 lengkap dengan PDK sky130A, jalankan perintah berikut dari root repositori.

```sh
librelane --pdk sky130A config.json
```

Run referensi memakai sky130_fd_sc_hd dan PDK 8afc8346a57fe1ab7934ba5a6056ea8b43078e71. GDS berada dalam direktori final/gds di bawah run. Periksa final/metrics.json dan laporan STA pascarouting. Run referensi lulus DRC dan LVS dengan slack setup +6,0087 ns dan hold +0,1083 ns.
