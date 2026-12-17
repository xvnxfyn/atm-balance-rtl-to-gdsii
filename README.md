# Register saldo ATM digital

**Kevin Maulana Sofyan · 101032400170**  
Aplikasi Sistem Digital · Kelompok J · Telkom University

[Laporan tugas individu (PDF)](laporan/Laporan_ATM_Kevin.pdf) · [Layout akhir (GDSII)](asic/atm_balance.gds)

Modul `atm_balance` menangani setoran dan penarikan pada ATM kelompok kami. Saldo disimpan dalam register 8 bit. Jika saldo 255 dan pengguna menyetor 1, bit kesembilan hasil penjumlahan bernilai 1. Modul menolak transaksi itu agar saldo tidak kembali ke nol.

## Cara menguji

Jalankan dari direktori utama dengan Icarus Verilog.

```sh
iverilog -g2001 -s tb_atm_balance -o sim.vvp rtl/atm_balance.v tb/tb_atm_balance.v
vvp sim.vvp
```

[Testbench](tb/tb_atm_balance.v) memeriksa keputusan transaksi sebelum tepi naik dan saldo sesudahnya. Simulasi menghasilkan `balance.vcd`. Pada 90 ns, penarikan 71 ditolak karena saldo 70. Pada 110 ns, penarikan 70 diterima dan saldo menjadi 0.

## Hasil pengujian

| Tahap | Hasil |
| --- | --- |
| [RTL Verilog-2001](rtl/atm_balance.v) dan simulasi | 12 langkah awal dan 131.072 kombinasi lulus dalam 393.228 siklus |
| [Quartus Prime Lite 25.1](fpga/Kevin_Maulana_Sofyan.qpf) | 38 LE, 8 register, Fmax terendah 74,93 MHz |
| [LibreLane 3.0.17](asic/config.json) | Slack setup +6,0087 ns dan hold +0,1083 ns pada periode 20 ns |
| Pemeriksaan layout | DRC Magic dan KLayout 0 pelanggaran. Netgen LVS cocok. |

Buka proyek di folder `fpga` untuk mengulang kompilasi Cyclone IV E EP4CE22F17C6. Lokasi pin belum ditentukan karena pengujian dilakukan melalui simulasi dan analisis timing.

Untuk menghasilkan ulang GDS pada lingkungan LibreLane dengan PDK sky130A, jalankan `librelane --pdk sky130A asic/config.json` dari direktori utama. Run ini menggunakan pustaka `sky130_fd_sc_hd` dan revisi PDK `8afc8346a57fe1ab7934ba5a6056ea8b43078e71`.
