# 🚀 MASTER COMMAND CENTER

## 📌 Navigasi Domain Utama

- [[Finance-MOC|Finance MOC]]
- [[Dev-AI-MOC|Dev & AI MOC]]
- [[T4nLabs-Hub|T4nLabs Hub]]
- [[CyberSec-MOC|CyberSec MOC]]

---

## 🔥 Projek & Riset Aktif (Semua Domain)

```dataview
TABLE domain AS "Domain", sub_domain AS "Kategori", created AS "Tanggal"
WHERE status = "in-progress"
SORT created DESC
```

---

## 💰 Ringkasan Cashflow Terbaru (`01.1-Cashflow`)

```dataview
TABLE arus_kas AS "Arus", kategori AS "Kategori", nominal AS "Nominal (Rp)", created AS "Tanggal"
FROM "01-Keuangan/01.1-Cashflow"
SORT created DESC
LIMIT 10
```

---

## ⏳ Tugas Mendatang (7 Hari ke Depan)

```tasks
not done
due before in 7 days
sort by due
```
