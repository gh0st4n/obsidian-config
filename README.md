# 📦 Obsidian Vault Config — obsidian-config

<<<<<<< HEAD
## Bagian 1: Struktur Folder Lengkap (`~/Obsidian`)

```text
📦 ~/Obsidian/
├── 📁 .obsidian/
├── 📄 .gitignore
├── 📄 AGENTS.md
=======
Konfigurasi vault Obsidian pribadi untuk 5 domain: Keuangan, Dev Personal, Komunitas T4nLabs, Cyber Security, dan AI. Struktur folder, 6 template, serta dashboard sudah ada di repositori ini. Vault ini dipakai di `~/Obsidian` dengan agent AI **gh0st-Pi** yang mengikuti aturan di [`AGENTS.md`](AGENTS.md).

> **Konvensi penamaan:** semua folder & file memakai kebab-case tanpa spasi, `&`, atau tanda kurung — aman diketik di terminal Linux tanpa tanda kutip.

---

## Cara Pakai

1. Clone repositori ini, lalu buka foldernya sebagai vault di Obsidian:
   ```bash
   git clone <url-repo-ini> obsidian-config
   ```
2. Atau salin isinya ke vault yang sudah ada, tanpa menimpa konfigurasi lokal:
   ```bash
   rsync -av --exclude '.git' --exclude '.obsidian/workspace.json' \
     obsidian-config/ ~/Obsidian/
   ```
3. Pasang plugin komunitas yang dibutuhkan (lihat Bagian 2). Plugin tidak ikut tersimpan di repo.
4. Sesuaikan pengaturan Obsidian (lihat Bagian 2B).

---

## Bagian 1: Struktur Folder

```text
📦 obsidian-config/
├── 📁 .obsidian/                      # Konfigurasi Obsidian (app, appearance, core-plugins, graph, workspace)
├── 📄 .gitignore
├── 📄 AGENTS.md                       # Aturan vault untuk agent AI gh0st-Pi
├── 📄 README.md
>>>>>>> fbdcefb (chore: update)
│
├── 📁 00-Dashboard/
│   ├── 📁 Daily-Notes/
│   ├── 📁 Weekly-Monthly-Reviews/
│   ├── 📄 Master-Dashboard.md         # Satu-satunya MOC yang sudah berisi (Dataview + Tasks)
│   ├── 📄 Finance-MOC.md              # masih kosong
│   ├── 📄 Dev-AI-MOC.md               # masih kosong
│   ├── 📄 T4nLabs-Hub.md              # masih kosong
│   └── 📄 CyberSec-MOC.md             # masih kosong
│
├── 📁 01-Keuangan/
│   ├── 📁 01.1-Cashflow/
│   ├── 📁 01.2-Bisnis/
│   └── 📁 01.3-Investasi/
│
├── 📁 02-Dev-Personal/
│   ├── 📁 02.1-Belajar-Riset/
│   ├── 📁 02.2-Projek-Mandiri/
│   └── 📁 02.3-Kontribusi/
│
├── 📁 03-Komunitas-T4nLabs/
│   ├── 📁 03.1-Roadmap-Manajemen/
│   ├── 📁 03.2-Event-Materi/
│   └── 📁 03.3-Kolaborasi/
│
├── 📁 04-Cyber-Security/
│   ├── 📁 04.1-RE-VR/
│   ├── 📁 04.2-Web-Hacking/
│   └── 📁 04.3-Writeups-Labs/
│
├── 📁 05-AI/
│   ├── 📁 05.1-Concepts-Papers/
│   ├── 📁 05.2-AI-Projects-Agents/
│   └── 📁 05.3-Prompt-Library/
│
└── 📁 99-System/
    ├── 📁 Attachments/
    └── 📁 Templates/
        ├── 📄 Template-Daily.md
        ├── 📄 Template-Keuangan.md
        ├── 📄 Template-Dev.md
        ├── 📄 Template-T4nLabs.md
        ├── 📄 Template-CyberSec.md
        └── 📄 Template-AI.md
```

<<<<<<< HEAD
### Perintah Sekali Jalan untuk Melengkapi Isi `~/Obsidian`

```bash
mkdir -p ~/Obsidian && cd ~/Obsidian && mkdir -p \
  00-Dashboard/Daily-Notes \
  00-Dashboard/Weekly-Monthly-Reviews \
  01-Keuangan/01.1-Cashflow \
  01-Keuangan/01.2-Bisnis \
  01-Keuangan/01.3-Investasi \
  02-Dev-Personal/02.1-Belajar-Riset \
  02-Dev-Personal/02.2-Projek-Mandiri \
  02-Dev-Personal/02.3-Kontribusi \
  03-Komunitas-T4nLabs/03.1-Roadmap-Manajemen \
  03-Komunitas-T4nLabs/03.2-Event-Materi \
  03-Komunitas-T4nLabs/03.3-Kolaborasi \
  04-Cyber-Security/04.1-RE-VR \
  04-Cyber-Security/04.2-Web-Hacking \
  04-Cyber-Security/04.3-Writeups-Labs \
  05-AI/05.1-Concepts-Papers \
  05-AI/05.2-AI-Projects-Agents \
  05-AI/05.3-Prompt-Library \
  99-System/Attachments \
  99-System/Templates

cd ~/Obsidian && touch \
  .gitignore \
  AGENTS.md \
  00-Dashboard/Master-Dashboard.md \
  00-Dashboard/Finance-MOC.md \
  00-Dashboard/Dev-AI-MOC.md \
  00-Dashboard/T4nLabs-Hub.md \
  00-Dashboard/CyberSec-MOC.md \
  99-System/Templates/Template-Daily.md \
  99-System/Templates/Template-Keuangan.md \
  99-System/Templates/Template-Dev.md \
  99-System/Templates/Template-T4nLabs.md \
  99-System/Templates/Template-CyberSec.md \
  99-System/Templates/Template-AI.md
```

## Bagian 2: Daftar Plugin & Konfigurasi Obsidian
=======
Folder isi domain (`01`–`05`) sengaja dibiarkan kosong oleh Git karena hanya wadah catatan. Catatan baru mengikuti aturan penempatan di `AGENTS.md`.

---

## Bagian 2: Plugin Obsidian
>>>>>>> fbdcefb (chore: update)

### A. Plugin Inti yang Sudah Aktif

Sesuai `.obsidian/core-plugins.json`: File Explorer, Search, Quick Switcher, Graph, Backlinks, Canvas, Outgoing Links, Tags, Properties, Page Preview, Daily Notes, Templates, Note Composer, Command Palette, Outlines, Word Count, Bookmarks, File Recovery, Sync, dan Bases.

### B. Rekomendasi 13 Plugin Komunitas

Plugin ini belum terpasang. Pasang lewat *Settings → Community plugins → Browse*.

<<<<<<< HEAD
| No | Plugin | Fungsi |
|---:|---|---|
| 1 | **Dataview** | Query database otomatis: tabel progres dan kalkulasi cash flow. |
| 2 | **Templater** | Mesin pengisi template dan tanggal otomatis. |
| 3 | **QuickAdd** | Pintasan hotkey untuk mencatat transaksi atau ide kilat. |
| 4 | **Tasks** | Pengumpul seluruh checklist (`- [ ]`) lintas folder. |
| 5 | **Calendar** | Widget kalender di sidebar kanan. |
| 6 | **Periodic Notes** | Siklus catatan harian (`YYYY-MM-DD`), mingguan, dan bulanan. |
| 7 | **ICS** | Sinkronisasi satu arah jadwal Google Calendar (`.ics`) ke Daily Note. |
| 8 | **Execute Code** | Menjalankan skrip Python, Bash, C/C++, Go langsung di blok kode. |
| 9 | **Excalidraw** | Diagram arsitektur, alur memori RE, dan attack vector. |
| 10 | **Pi IDE** | Menghubungkan blok teks editor Obsidian ke terminal Pi Agent (`gh0st-Pi`). |
| 11 | **Copilot** | Panel chat AI di sidebar Obsidian; sambungkan ke endpoint lokal `llama.cpp` dari `gh0st-Pi`, misalnya `http://localhost:8080/v1`. |
| 12 | **Smart Connections** | Pencarian keterkaitan semantik antarcatatan 100% offline. |
| 13 | **Obsidian Git** | Auto-commit dan push/pull dari `~/Obsidian` ke repositori GitHub private. |
=======
1. **Dataview** — Query database otomatis (tabel progres & kalkulasi cash flow).
2. **Templater** — Mesin pengisi template & tanggal otomatis.
3. **QuickAdd** — Pintasan hotkey untuk mencatat transaksi atau ide kilat.
4. **Tasks** — Pengumpul seluruh checklist (`- [ ]`) lintas folder.
5. **Calendar** — Widget kalender di sidebar kanan.
6. **Periodic Notes** — Siklus catatan harian (`YYYY-MM-DD`), mingguan, dan bulanan.
7. **ICS** — Sinkronisasi satu arah jadwal Google Calendar (`.ics`) ke Daily Note.
8. **Execute Code** — Menjalankan skrip Python, Bash, C/C++, Go langsung di blok kode.
9. **Excalidraw** — Diagram arsitektur, alur memori RE, dan attack vector.
10. **Pi IDE** — Menghubungkan blok teks editor Obsidian ke terminal Pi Agent (gh0st-Pi).
11. **Copilot** — Panel chat AI di sidebar Obsidian (sambungkan ke endpoint lokal llama.cpp, misal `http://localhost:8080/v1`).
12. **Smart Connections** — Pencarian keterkaitan semantik antarcatatan 100% offline.
13. **Obsidian Git** — Auto-commit dan push/pull vault ke repositori GitHub private.
>>>>>>> fbdcefb (chore: update)

### C. Pengaturan Wajib

- **Files and links** → Default location for new attachments → *In the folder specified below* → `99-System/Attachments`
- **Templater** → Template folder location: `99-System/Templates`
- **Calendar** → Start week on: `Monday`
- **Periodic Notes** → Daily Notes:
  - Format: `YYYY-MM-DD`
  - Template: `99-System/Templates/Template-Daily.md`
  - Folder: `00-Dashboard/Daily-Notes`
- **Obsidian Git**:
  - Vault backup interval: `10` menit
  - Auto pull on startup: `ON`
  - Pull updates on startup: `ON`
- **ICS**: masukkan *Secret address in iCal format* (`.ics`) dari Google Calendar → Settings and sharing → Integrate calendar.

<<<<<<< HEAD
## Bagian 3: Isi File Konfigurasi Sistem (`~/Obsidian`)
=======
---

## Bagian 3: File Konfigurasi
>>>>>>> fbdcefb (chore: update)

### `.gitignore`

```gitignore
.obsidian/workspace.json
.obsidian/workspace-mobile.json
.trash/
.DS_Store
```

<<<<<<< HEAD
### 2. `~/Obsidian/AGENTS.md` — Instruksi Khusus `gh0st-Pi` / Pi Agent

````markdown
# Vault Architecture & Rules for AI Agent (gh0st-Pi)

Anda beroperasi di dalam Vault Obsidian pribadi (`~/Obsidian`) dengan 5 domain utama. Patuhi aturan berikut setiap kali membaca, mencari, atau membuat file baru.

## 1. Struktur Folder & Penempatan

- `00-Dashboard/`: Hanya untuk index/MOC dan `Daily-Notes/` (`YYYY-MM-DD.md`). Jangan buat catatan riset mentah di sini.
- `01-Keuangan/`: `01.1-Cashflow` (transaksi harian), `01.2-Bisnis`, `01.3-Investasi`.
- `02-Dev-Personal/`: `02.1-Belajar-Riset`, `02.2-Projek-Mandiri`, `02.3-Kontribusi`.
- `03-Komunitas-T4nLabs/`: `03.1-Roadmap-Manajemen`, `03.2-Event-Materi`, `03.3-Kolaborasi`.
- `04-Cyber-Security/`: `04.1-RE-VR`, `04.2-Web-Hacking`, `04.3-Writeups-Labs`.
- `05-AI/`: `05.1-Concepts-Papers`, `05.2-AI-Projects-Agents`, `05.3-Prompt-Library`.
- `99-System/`: `Templates/` dan `Attachments/`.

## 2. Standar YAML Frontmatter Wajib

Setiap file Markdown baru yang Anda buat WAJIB memiliki header YAML di baris paling atas sesuai domainnya:

- Format tanggal: `YYYY-MM-DD`
- Nilai `domain`: `finance`, `dev-personal`, `t4nlabs`, `cybersec`, `ai`
- Nilai `status`: `idea`, `in-progress`, `done`, `archived`

## 3. Aturan Khusus Cyber Security & Coding

- Saat menulis laporan Reverse Engineering atau Web Hacking ke `04.3-Writeups-Labs/`, gunakan struktur: **Target Info → Recon → Vulnerability/Analysis → Exploitation → Remediation**.
- Jangan pernah mengubah isi file di dalam `99-System/Templates/` kecuali diminta secara eksplisit.
- Seluruh nama folder dan file baru WAJIB kebab-case tanpa spasi, `&`, atau tanda kurung.
````
=======
### `AGENTS.md`

Aturan lengkap untuk agent AI ada di file itu. Ringkasannya:

- `00-Dashboard/` hanya untuk index/MOC dan `Daily-Notes/` (`YYYY-MM-DD.md`). Jangan simpan riset mentah di sini.
- Setiap catatan baru wajib punya frontmatter YAML: `domain` (`finance`, `dev-personal`, `t4nlabs`, `cybersec`, `ai`), `status` (`idea`, `in-progress`, `done`, `archived`), dan tanggal format `YYYY-MM-DD`.
- Laporan RE/Web Hacking di `04.3-Writeups-Labs/` memakai struktur **Target Info → Recon → Vulnerability/Analysis → Exploitation → Remediation**.
- Jangan ubah isi `99-System/Templates/` kecuali diminta eksplisit.
- Nama folder & file baru wajib kebab-case.

---
>>>>>>> fbdcefb (chore: update)

## Bagian 4: Template

Semua template memakai sintaks Templater (`<% tp.* %>`). Hasil baca template adalah frontmatter `domain` + `status` yang dibutuhkan Dataview di dashboard.

| File | Domain | Field kunci |
| --- | --- | --- |
| `Template-Daily.md` | — (daily log) | `date`, `type`, agenda ICS, timeblocking, quick cashflow, Tasks jatuh tempo |
| `Template-Keuangan.md` | `finance` | `sub_domain`, `arus_kas`, `jenis`, `kategori`, `nominal` |
| `Template-Dev.md` | `dev-personal` | `sub_domain`, `tech_stack`, `repo_url` |
| `Template-T4nLabs.md` | `t4nlabs` | `sub_domain`, `pic`, `deadline` |
| `Template-CyberSec.md` | `cybersec` | `sub_domain`, `target`, `severity` |
| `Template-AI.md` | `ai` | `sub_domain`, `model_used` |

<<<<<<< HEAD
## 🗓️ Agenda Google Calendar Hari Ini

<% tp.plugins.ics.getEvents(tp.date.now("YYYY-MM-DD")) %>

## ⏱️ Fokus & Timeblocking

- **Pagi / Siang (Dev Personal & AI):** 
- **Sore (Cyber Security - RE/VR / Web):** 
- **Malam (Komunitas T4nLabs):** 

## 💰 Quick Cashflow Log

- Catat transaksi kilat atau tautkan catatan di `01.1-Cashflow`.

## ✅ Tugas Jatuh Tempo Hari Ini

```tasks
due on <% tp.date.now("YYYY-MM-DD") %>
not done
```
````

### 2. `Template-Keuangan.md`

````markdown
---
domain: finance
sub_domain: cashflow # opsi: cashflow, bisnis, investasi
arus_kas: cash-out   # opsi: cash-in, cash-out
jenis: operating     # opsi: operating, investing, financing
kategori: pribadi    # opsi: bisnis, investasi, pribadi, t4nlabs
nominal: 0
created: <% tp.date.now("YYYY-MM-DD") %>
status: done
tags: [finance]
---
# Transaksi: <% tp.file.title %>

- **Nominal:** Rp 0
- **Sumber / Tujuan Dana:** 
- **Keterangan:** 
````

### 3. `Template-Dev.md`

````markdown
---
domain: dev-personal
sub_domain: projek   # opsi: riset, projek, kontribusi
tech_stack: []
repo_url: ""
created: <% tp.date.now("YYYY-MM-DD") %>
status: in-progress  # opsi: idea, in-progress, done, archived
tags: [dev]
---
# <% tp.file.title %>

## 🎯 Tujuan & Arsitektur

- 

## 🛠️ To-Do & Fitur

- [ ] Setup environment

## 📝 Log & Catatan Teknis

- 
````

### 4. `Template-T4nLabs.md`

````markdown
---
domain: t4nlabs
sub_domain: roadmap  # opsi: roadmap, event-materi, kolaborasi
pic: ""
deadline: <% tp.date.now("YYYY-MM-DD") %>
created: <% tp.date.now("YYYY-MM-DD") %>
status: in-progress
tags: [t4nlabs]
---
# [T4nLabs] <% tp.file.title %>

## 📌 Ringkasan & Objektif

- 

## 📋 Action Items

- [ ] 

## 🔗 Referensi Materi / Riset Terkait

- 
````

### 5. `Template-CyberSec.md`

````markdown
---
domain: cybersec
sub_domain: web-hacking # opsi: re-vr, web-hacking, writeup
target: ""
severity: medium        # opsi: info, low, medium, high, critical
created: <% tp.date.now("YYYY-MM-DD") %>
status: in-progress
tags: [cybersec]
---
# <% tp.file.title %>

## 🔍 1. Target Info & Recon

- 

## 🧠 2. Vulnerability Analysis / Binary Behavior

- 

## 💥 3. Exploitation / Proof of Concept (PoC)

```bash
# Payload / Command
```

## 🛡️ 4. Remediation & Key Takeaways

- 
````

### 6. `Template-AI.md`

````markdown
---
domain: ai
sub_domain: projects # opsi: concepts, projects, prompt-library
model_used: ""
created: <% tp.date.now("YYYY-MM-DD") %>
status: in-progress
tags: [ai]
---
# <% tp.file.title %>

## 🤖 Konsep / Konfigurasi Model

- 

## 💬 System Prompt / Workflow

```text
Tulis system prompt atau alur agent di sini...
```

## 📊 Hasil Uji & Evaluasi

- 
````

## Bagian 5: Isi `~/Obsidian/00-Dashboard/Master-Dashboard.md`
=======
`Template-CyberSec.md` sudah memakai struktur 4 bagian (Target Info & Recon → Vulnerability Analysis → Exploitation/PoC → Remediation), sejalan dengan `AGENTS.md`.

---

## Bagian 5: Master Dashboard
>>>>>>> fbdcefb (chore: update)

`00-Dashboard/Master-Dashboard.md` berisi navigasi ke 4 MOC dan 3 query:

<<<<<<< HEAD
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
````
=======
- **Dataview** — semua catatan `status: in-progress` dari semua domain.
- **Dataview** — 10 transaksi terbaru dari `01-Keuangan/01.1-Cashflow`.
- **Tasks** — tugas belum selesai yang jatuh tempo dalam 7 hari.

Query ini butuh plugin Dataview dan Tasks. Tanpa plugin tersebut, blok kode tampil sebagai teks biasa.
>>>>>>> fbdcefb (chore: update)
