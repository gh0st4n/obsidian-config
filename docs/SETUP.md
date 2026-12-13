# Setup Guide

Panduan lengkap dari nol sampai vault siap pakai. Estimasi waktu: **~15 menit** (termasuk unduh plugin).

- [1. Prasyarat](#1-prasyarat)
- [2. Instalasi Vault](#2-instalasi-vault)
- [3. Buka di Obsidian](#3-buka-di-obsidian)
- [4. Aktifkan Community Plugins](#4-aktifkan-community-plugins)
- [5. Konfigurasi per Plugin](#5-konfigurasi-per-plugin)
- [6. Google Calendar via ICS](#6-google-calendar-via-ics)
- [7. Sync ke Repo Private Kamu](#7-sync-ke-repo-private-kamu)
- [8. Verifikasi](#8-verifikasi)
- [9. Troubleshooting](#9-troubleshooting)
- [10. Uninstall](#10-uninstall)

---

## 1. Prasyarat

| Kebutuhan | Versi | Cek |
|---|---|---|
| **Obsidian** | ≥ 1.5 | `obsidian --version` atau via GUI → Settings → About |
| **Git** | ≥ 2.20 | `git --version` |
| **OS** | Linux / macOS / Windows (WSL direkomendasikan) | — |
| **RAM** | ≥ 4 GB (8 GB kalau pakai Copilot lokal `llama.cpp`) | — |

> **Windows native:** script `install.sh` butuh bash. Pakai **WSL2**, Git Bash, atau jalankan manual (§2 Cara 2).

---

## 2. Instalasi Vault

### Cara 1 — Installer (recommended)

```bash
# default → ~/Obsidian
curl -fsSL https://raw.githubusercontent.com/gh0st4n/obsidian-config/main/install.sh | bash

# path kustom
curl -fsSL https://raw.githubusercontent.com/gh0st4n/obsidian-config/main/install.sh | bash -s -- ~/Vaults/Obsidian
```

Installer akan:
1. Clone repo ke temp dir
2. Copy isi `Obsidian/` ke path tujuan
3. Hapus file `.gitkeep` (penanda folder kosong)
4. `git init` lokal (opsional, kalau `git` tersedia)

### Cara 2 — Manual

```bash
git clone https://github.com/gh0st4n/obsidian-config.git
cp -a obsidian-config/Obsidian/. ~/Obsidian/
find ~/Obsidian -name '.gitkeep' -delete
```

> ⚠️ Pastikan path tujuan **belum ada**. Kalau `~/Obsidian` sudah berisi vault lama, pindahkan dulu.

---

## 3. Buka di Obsidian

1. Jalankan Obsidian
2. Klik **Open folder as vault**
3. Pilih `~/Obsidian` (atau path kustom kamu)
4. Kalau muncul prompt "Trust author and enable plugins?" → **Trust** (folder dari sumber yang kamu kenal)

Setelah terbuka, file explorer harus menampilkan 6 folder domain + `99-System/`. Kalau folder kosong hilang, cek §9.

---

## 4. Aktifkan Community Plugins

Konfigurasi plugin sudah pre-fill di `Obsidian/.obsidian/community-plugins.json`, tapi **binary plugin tetap harus diunduh via GUI** (repo tidak commit `main.js`).

### 4a. Enable mode community plugins

**Settings → Community plugins → Turn on community plugins**

### 4b. Install 13 plugin

**Settings → Community plugins → Browse** → cari & install satu per satu:

| # | Cari di Browse | Wajib? |
|---|---|---|
| 1 | **Dataview** | ✅ |
| 2 | **Templater** | ✅ |
| 3 | **QuickAdd** | ✅ |
| 4 | **Tasks** | ✅ |
| 5 | **Calendar** | ⬜ |
| 6 | **Periodic Notes** | ✅ |
| 7 | **ICS** | ⬜ |
| 8 | **Execute Code** | ⬜ |
| 9 | **Excalidraw** | ⬜ |
| 10 | **Pi IDE** | ⬜ |
| 11 | **Copilot** | ⬜ |
| 12 | **Smart Connections** | ⬜ |
| 13 | **Obsidian Git** | ✅ |

Daftar lengkap + plugin ID di [`PLUGINS.md`](PLUGINS.md).

### 4c. Aktifkan plugin yang sudah terpasang

**Settings → Community plugins → Installed plugins** → toggle ON semua yang kamu install.

> Kalau Obsidian menampilkan warning "plugin ID tidak ditemukan" saat pertama buka, itu normal — artinya plugin belum diunduh. Lanjutkan install via Browse, warning hilang otomatis.

---

## 5. Konfigurasi per Plugin

Buka **Settings** (Ctrl/Cmd + `,`) dan set sesuai tabel di bawah. Beberapa sudah pre-fill, tapi **verifikasi sekali** untuk memastikan.

### 5a. Files and links

**Settings → Files and links**

| Setting | Nilai |
|---|---|
| Default location for new attachments | **In the folder specified below** |
| Attachment folder path | `99-System/Attachments` |
| New link format | **Shortest path when possible** |
| Automatically update internal links | **ON** |

### 5b. Templater (wajib)

**Settings → Templater**

| Setting | Nilai |
|---|---|
| Template folder location | `99-System/Templates` |
| Trigger Templater on new file creation | **ON** |
| Enable system commands | **ON** (dibutuhkan `Execute Code`) |
| Syntax highlighting | **ON** |

### 5c. Periodic Notes (wajib)

**Settings → Periodic Notes → Daily Notes**

| Setting | Nilai |
|---|---|
| Enabled | **ON** |
| Format | `YYYY-MM-DD` |
| Folder | `00-Dashboard/Daily-Notes` |
| Template | `99-System/Templates/Template-Daily.md` |

**Weekly Notes** (opsional):

| Setting | Nilai |
|---|---|
| Format | `gggg-[W]ww` |
| Folder | `00-Dashboard/Weekly-Monthly-Reviews` |

**Monthly Notes** (opsional):

| Setting | Nilai |
|---|---|
| Format | `YYYY-MM` |
| Folder | `00-Dashboard/Weekly-Monthly-Reviews` |

> Matikan **core Daily Notes** plugin kalau aktif (Settings → Core plugins → Daily notes → OFF) — kalau dua-duanya ON, akan konflik format file.

### 5d. Calendar

**Settings → Calendar**

| Setting | Nilai |
|---|---|
| Start week on | **Monday** |

### 5e. Tasks

**Settings → Tasks**

| Setting | Nilai |
|---|---|
| Set done date on every completed task | **ON** |
| Set cancelled date on every cancelled task | **ON** |
| Global filter | *(kosong)* |
| Global query | *(kosong)* |

### 5f. Dataview

**Settings → Dataview**

| Setting | Nilai |
|---|---|
| Enable JavaScript Queries | **OFF** (kecuali kamu paham risikonya) |
| Enable Inline Queries | **ON** |
| Date format | `yyyy-MM-dd` |
| Default date locale | `id` (Indonesia) atau `en` |

### 5g. Execute Code

**Settings → Execute Code**

| Setting | Nilai |
|---|---|
| Python path | `python3` (atau path interpreter virtual env kamu) |
| Bash path | `/bin/bash` |
| Note template | *(kosong)* |

> Hanya perlu dikonfigurasi kalau kamu mau menjalankan kode di blok ` ```python ` / ` ```bash ` di dalam note. `Template-Daily.md` tidak memakai fitur ini.

### 5h. Copilot (opsional, untuk chat AI lokal)

**Settings → Copilot → Model**

| Setting | Nilai |
|---|---|
| Provider | **Custom / OpenAI-compatible** |
| Base URL | `http://localhost:8080/v1` (endpoint `llama.cpp` dari [gh0st-Pi](https://github.com/gh0st4n/gh0st-Pi)) |
| API Key | `sk-no-key` (dummy, `llama.cpp` tidak butuh auth) |
| Model name | `qwen2.5-coder` / `llama3.1` / model apa pun yang kamu serve |

> Kalau tidak pakai `llama.cpp` lokal, bisa arahkan ke OpenAI / Anthropic / Groq dengan API key masing-masing.

### 5i. Smart Connections

**Settings → Smart Connections**

| Setting | Nilai |
|---|---|
| Embedding model | **bge-micro-v2** (offline, ringan, default) |
| Re-index otomatis | **ON** |

Pertama buka, plugin akan unduh model (~30 MB). Semua proses **offline**, tidak ada data keluar.

### 5j. Excalidraw

Tidak perlu konfigurasi awal. Default sudah cukup — file `.excalidraw` akan otomatis dibuat di folder note yang sama.

### 5k. Obsidian Git (wajib untuk sync)

Lihat §7.

---

## 6. Google Calendar via ICS

Plugin **ICS** menarik event dari Google Calendar (read-only) ke Daily Note.

### 6a. Ambil URL ICS

1. Buka [Google Calendar](https://calendar.google.com)
2. Klik ⚙️ → **Settings and sharing** pada kalender yang mau di-sync
3. Scroll ke **Integrate calendar** → copy **Secret address in iCal format**
   - Format: `https://calendar.google.com/calendar/ical/<id>/private-<key>/basic.ics`
4. Jangan bagikan URL ini — siapa pun yang punya bisa baca kalender kamu

### 6b. Konfigurasi di Obsidian

**Settings → ICS**

| Setting | Nilai |
|---|---|
| Calendar URL | *(paste URL dari §6a)* |
| Calendar name | `Google Calendar` (atau apa pun) |
| Format | **List** (default) |

### 6c. Verifikasi

Buka Daily Note hari ini (`00-Dashboard/Daily-Notes/YYYY-MM-DD.md`) — blok `## 🗓️ Agenda Google Calendar Hari Ini` harus menampilkan event hari ini dalam ≤ 60 detik.

> Kalau Daily Note belum ada, trigger dulu: **Command Palette** (`Ctrl/Cmd + P`) → **Periodic Notes: Open today's daily note**.

---

## 7. Sync ke Repo Private Kamu

Template ini **read-only** — data pribadimu jangan di-commit ke repo publik. Alurnya: clone template → buat repo private → push dari sana.

### 7a. Buat repo private di GitHub

1. [github.com/new](https://github.com/new) → nama: `obsidian-vault` (atau apa pun)
2. **Private** ✅
3. **Jangan** centang "Add README / .gitignore / license" — biar kosong
4. Copy SSH URL: `git@github.com:<username>/obsidian-vault.git`

### 7b. Inisialisasi Git di vault

```bash
cd ~/Obsidian
git init
git add .
git commit -m "init vault from obsidian-config"
git branch -M main
git remote add origin git@github.com:<username>/obsidian-vault.git
git push -u origin main
```

### 7c. Konfigurasi Obsidian Git

**Settings → Obsidian Git**

| Setting | Nilai |
|---|---|
| Vault backup interval (minutes) | `10` |
| Auto pull interval (minutes) | `10` |
| Auto pull on startup | **ON** |
| Pull updates on startup | **ON** |
| Commit message on auto backup | `vault backup: {{date}}` |
| Disable push | **OFF** |

### 7d. Verifikasi

- Edit sembarang note → tunggu ≤ 10 menit → `git log` di `~/Obsidian` harus punya commit baru
- Buka GitHub repo private → file baru harus muncul

### 7e. Kalau mau sync di multiple device

Di device kedua:
```bash
git clone git@github.com:<username>/obsidian-vault.git ~/Obsidian
```
Buka di Obsidian → plugin config ikut karena `.obsidian/` di-commit (kecuali `workspace*.json`).

---

## 8. Verifikasi

Checklist setelah setup selesai:

- [ ] **Vault terbuka** — 6 folder domain + `99-System/` muncul di file explorer
- [ ] **Plugin aktif** — Settings → Community plugins → 13 plugin terpasang & toggle ON
- [ ] **Templater** — `Ctrl/Cmd + P` → "Templater: Insert template" → pilih `Template-Daily` → muncul YAML + heading
- [ ] **Periodic Notes** — `Ctrl/Cmd + P` → "Daily notes: Open today's daily note" → file dibuat di `00-Dashboard/Daily-Notes/YYYY-MM-DD.md`
- [ ] **Dataview** — buka `00-Dashboard/Master-Dashboard.md` → bagian "Projek & Riset Aktif" menampilkan tabel (kosong = OK, bukan error)
- [ ] **Tasks** — buat satu task `- [ ] test` di mana saja → muncul di Daily Note bagian "Tugas Jatuh Tempo" (kalau due date = hari ini)
- [ ] **ICS** — blok agenda di Daily Note menampilkan event (kalau ada)
- [ ] **Obsidian Git** — `git status` di `~/Obsidian` → commit muncul tiap 10 menit
- [ ] **Smart Connections** — klik ikon Smart Connections di sidebar kiri → panel muncul tanpa error

Kalau semua ✅ — vault siap produksi.

---

## 9. Troubleshooting

### Folder kosong hilang setelah clone

Git tidak menyimpan folder kosong. Repo ini pakai `.gitkeep`. Kalau masih hilang:

```bash
cd ~/Obsidian
git ls-tree -r HEAD --name-only | grep gitkeep
```

Kalau kosong, kemungkinan `.gitignore` root mengecualikan folder tersebut. Cek:

```bash
git check-ignore -v 00-Dashboard/Daily-Notes/.gitkeep
```

### Dataview error "No results" atau tabel kosong

Penyebab umum:
- Dataview belum aktif → Settings → Community plugins → Dataview → toggle ON
- Frontmatter YAML di file **tidak valid** (indentasi salah, `:` hilang) → cek dengan `Ctrl/Cmd + P` → "Dataview: Force refresh"
- Query ada typo — cek `Master-Dashboard.md` bagian query

### Templater tidak mengisi tanggal

- Template folder belum di-set → Settings → Templater → `99-System/Templates`
- "Trigger on new file creation" OFF → aktifkan
- File baru dibuat **sebelum** Templater aktif → buka ulang file, atau `Ctrl/Cmd + P` → "Templater: Replace templates in the active file"

### "Plugin ID `pi-ide` tidak ditemukan"

Plugin Pi IDE bisa berubah ID atau tidak tersedia di Community Plugins publik. Solusi:
1. Cari "Pi IDE" di Browse → install versi resmi
2. Kalau tidak ada, install manual: unduh dari repo GitHub Pi IDE → taruh di `.obsidian/plugins/pi-ide/` → enable via Settings
3. Atau hapus entry `pi-ide` dari `.obsidian/community-plugins.json` kalau tidak dipakai

### ICS tidak menarik event

- URL ICS salah → copy ulang dari Google Calendar §6a
- Event bukan di kalender yang di-share → pastikan kamu copy URL dari kalender yang benar (bukan "Holidays" atau "Birthdays" yang read-only default)
- Format tanggal daily note bukan `YYYY-MM-DD` → cek §5c

### Obsidian Git error "merge conflict" atau "not a git repository"

```bash
cd ~/Obsidian
git status                    # cek branch & conflict
git log --oneline -5          # cek commit terakhir
```

Kalau conflict:
```bash
git stash                     # simpan perubahan lokal
git pull --rebase origin main
git stash pop                 # kalau ada conflict → resolve manual
```

Kalau bukan git repo:
```bash
cd ~/Obsidian && git init && git add . && git commit -m "reinit"
```

### `install.sh` error "Path sudah ada"

Installer tidak menimpa vault yang ada. Solusi:
- Pakai path lain: `bash install.sh ~/Obsidian-new`
- Atau backup dulu: `mv ~/Obsidian ~/Obsidian.bak && bash install.sh`

### Windows: `install.sh: command not found`

Pakai **WSL2**:
```bash
wsl --install                  # sekali saja
wsl
cd /mnt/c/Users/<user>/        # path Windows
curl -fsSL https://raw.githubusercontent.com/gh0st4n/obsidian-config/main/install.sh | bash
```

Atau **Git Bash** (datang bersama Git for Windows).

---

## 10. Uninstall

### Hapus vault saja (git history tetap)

```bash
rm -rf ~/Obsidian
```

### Hapus vault + reset config Obsidian

```bash
rm -rf ~/Obsidian
rm -rf ~/.config/obsidian      # Linux
rm -rf ~/Library/Application\ Support/obsidian   # macOS
rm -rf ~/AppData/Roaming/obsidian                # Windows
```

> ⚠️ Hati-hati: perintah di atas menghapus **semua vault** di Obsidian, bukan cuma yang ini.

### Hapus plugin yang sudah diunduh

```bash
rm -rf ~/Obsidian/.obsidian/plugins/*
```

Buka ulang Obsidian → install ulang yang dibutuhkan.