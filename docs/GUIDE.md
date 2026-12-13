# Panduan Membuat Catatan (Markdown Guide)

Vault ini menggunakan standar **Markdown** dengan beberapa aturan khusus agar fitur otomatis (Dataview, Tasks, Smart Connections) berjalan maksimal. Panduan ini akan membantu kamu membuat catatan dari nol sampai menggunakan query otomatis.

- [1. Aturan Wajib (YAML Frontmatter)](#1-aturan-wajib-yaml-frontmatter)
- [2. Cara Cepat Membuat Catatan (Templater)](#2-cara-cepat-membuat-catatan-templater)
- [3. Cheatsheet Markdown Dasar](#3-cheatsheet-markdown-dasar)
- [4. Fitur Spesial Obsidian](#4-fitur-spesial-obsidian)
- [5. Query Otomatis (Dataview & Tasks)](#5-query-otomatis-dataview--tasks)
- [6. Konvensi Penamaan File](#6-konvensi-penamaan-file)

## 1. Aturan Wajib (YAML Frontmatter)

Sesuai dengan aturan di [`AGENTS.md`](../Obsidian/AGENTS.md), **setiap catatan baru wajib memiliki YAML Frontmatter** di baris paling atas (di antara `---`). Ini adalah "otak" yang memungkinkan Dataview mengelompokkan catatanmu.

Format dasarnya:
```yaml
---
domain: finance           # pilihan: finance, dev-personal, t4nlabs, cybersec, ai
status: in-progress       # pilihan: idea, in-progress, done, archived
created: 2026-12-13       # format YYYY-MM-DD
tags: [catatan]
---
```

> 💡 **Tip:** Kalau kamu lupa menaruh YAML, catatanmu tidak akan muncul di *Dashboard* atau query Dataview.

## 2. Cara Cepat Membuat Catatan (Templater)

Jangan buat catatan kosong manual! Vault ini sudah menyiapkan 6 template khusus. 

**Cara Pakai:**
1. Buat file baru (`Ctrl/Cmd + N`). Beri nama file (contoh: `Beli Kopi`).
2. Buka Command Palette (`Ctrl/Cmd + P`).
3. Ketik **"Templater: Insert template"** → Pilih salah satu:
   - `Template-Keuangan` (untuk catat transaksi)
   - `Template-Dev` (untuk projek coding)
   - `Template-CyberSec` (untuk writeup CTF/RE)
   - `Template-AI` (untuk prompt/agent)
   - `Template-T4nLabs` (untuk event komunitas)
   - `Template-Daily` (untuk agenda harian)
4. Isi bagian yang kosong.

Templater akan otomatis mengisi tanggal, YAML Frontmatter, dan struktur heading yang sesuai.

## 3. Cheatsheet Markdown Dasar

| Format | Ketik Ini | Hasil |
|---|---|---|
| **Heading 1** | `# Judul` | Teks paling besar |
| **Heading 2** | `## Sub Judul` | Teks sedang |
| **Bold** | `**teks tebal**` | **teks tebal** |
| *Italic* | `*teks miring*` | *teks miring* |
| Coret | `~~teks coret~~` | ~~teks coret~~ |
| Highlight | `==teks stabilo==` | ==teks stabilo== |
| List | `- Item 1` <br> `- Item 2` | List bulat |
| Numbering | `1. Pertama` <br> `2. Kedua` | List angka |
| Checklist | `- [ ] Belum` <br> `- [x] Selesai` | Kotak centang (Tasks) |
| Kode Inline | `` `kode` `` | `kode` |
| Blok Kode | ` ```python ` <br> `print("hi")` <br> ` ``` ` | Kotak kode |
| Garis Pemisah | `---` | Garis horizontal |

## 4. Fitur Spesial Obsidian

### A. Wikilinks (Menghubungkan Catatan)
Gunakan kurung siku ganda untuk menghubungkan catatan.
- `[[Nama Catatan]]` → Link ke catatan lain.
- `[[Nama Catatan|Teks Tampilan]]` → Link dengan nama alias.
- `[[Nama Catatan#Heading]]` → Link langsung ke bagian heading tertentu.

### B. Embed Catatan / Gambar
Tambahkan `!` di depan link untuk menampilkan isi catatan/gambar secara langsung.
- `![[Gambar.png]]` → Menampilkan gambar.
- `![[Catatan Lain]]` → Menampilkan seluruh isi catatan lain.

### C. Callouts (Kotak Pesan)
Gunakan `> [!tipe]` untuk membuat kotak notifikasi.
```markdown
> [!info] Info Penting
> Ini adalah catatan informasi.

> [!warning] Peringatan
> Hati-hati dengan perintah ini.

> [!example] Contoh
> Ini adalah contoh.
```

### D. Tags
Gunakan `#` diikuti teks tanpa spasi.
- `#projek/aktif` (nested tag)
- `#urgent`

## 5. Query Otomatis (Dataview & Tasks)

Vault ini dilengkapi Dataview. Kamu bisa membuat tabel otomatis dari data YAML di seluruh vault.

### Contoh Query Dataview (Tabel)
Letakkan di dalam blok kode ` ```dataview `:
```dataview
TABLE status, created
FROM "02-Dev-Personal"
WHERE status = "in-progress"
SORT created DESC
```

### Contoh Query Tasks (To-Do List)
Letakkan di dalam blok kode ` ```tasks `:
```tasks
not done
due before tomorrow
sort by priority
```

## 6. Konvensi Penamaan File

Agar file mudah dicari dan tidak menyebabkan error:
1. **Selalu gunakan kebab-case** (huruf kecil, pisahkan dengan strip).
   - ✅ `catatan-rapat-t4nlabs.md`
   - ❌ `Catatan Rapat T4nLabs.md`
2. **Tanpa spasi, `&`, atau tanda kurung**.
3. **Simpan di folder yang sesuai** (lihat `AGENTS.md`).
   - Transaksi → `01-Keuangan/01.1-Cashflow`
   - Writeup → `04-Cyber-Security/04.3-Writeups-Labs`

---
*Panduan ini bisa kamu ubah sesuai kebutuhan. Selamat mencatat!*