# 💰 Finance MOC

Pusat navigasi untuk semua hal terkait keuangan, bisnis, dan investasi.

## 📂 Navigasi
- [[01-Keuangan/01.1-Cashflow|01.1 Cashflow]] — Transaksi harian
- [[01-Keuangan/01.2-Bisnis|01.2 Bisnis]] — Pencatatan bisnis
- [[01-Keuangan/01.3-Investasi|01.3 Investasi]] — Portofolio & aset

## 📊 Ringkasan Cashflow Terakhir
```dataview
TABLE arus_kas AS "Arus", kategori AS "Kategori", nominal AS "Nominal (Rp)", created AS "Tanggal"
FROM "01-Keuangan/01.1-Cashflow"
SORT created DESC
LIMIT 5
```