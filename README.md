# obsidian-config

> **Batteries-included Obsidian vault template** — 5 domain, 13 plugin inti, template siap pakai, dan AI-agent ready. Clone → jalankan `install.sh` → vault siap.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Obsidian](https://img.shields.io/badge/Obsidian-%3E%3D1.5-7C3AED)](https://obsidian.md)

## 🎯 Apa ini?

Starter vault Obsidian yang sudah dikonfigurasi untuk:

- **Personal knowledge management** lintas 5 domain: Keuangan, Dev, Komunitas, Cyber Security, AI.
- **Dataview + Tasks** untuk dashboard otomatis (progres projek, cashflow, tugas jatuh tempo).
- **AI-agent ready** — `AGENTS.md` mendefinisikan aturan YAML & folder untuk agent seperti `gh0st-Pi`, Claude, atau GPT.
- **Obsidian Git** untuk auto-commit ke GitHub private kamu sendiri.

Cocok buat yang males setup dari nol tapi pengen workflow yang terstruktur.

## ✨ Fitur

- 🗂️ **Struktur folder 5 domain** dengan MOC + master dashboard
- 📝 **6 template** siap isi (Daily, Keuangan, Dev, Komunitas, CyberSec, AI)
- 📊 **Dataview queries** (progres projek, cashflow, tugas)
- ✅ **Tasks** lintas folder
- 🤖 **AGENTS.md** — aturan standar untuk AI agent
- 🔁 **Obsidian Git** — auto-commit & auto-pull
- 🎨 **Excalidraw** untuk diagram arsitektur / attack vector
- 💻 **Execute Code** untuk Python / Bash / C / Go di blok kode

## 🎨 T4n OS Visual Theme

Repo ini sudah dilengkapi dengan **Custom CSS Snippet** (`t4n-neon`) untuk gaya visual *Cyberpunk/Terminal*:
- 🟢 **Neon Green Border** di sekeliling window Obsidian.
- 🟣 **Magenta/Pink Accent** untuk tombol, link, dan node Graph View.
- ⚫ **Ribbon disembunyikan** (clean UI) + Graph View warna neon.

Semua settingan ini otomatis aktif saat pertama kali vault dibuka (bisa dimatikan via **Settings → Appearance → CSS Snippets**).

## 🚀 Quick Start

### Cara 1 — Installer (recommended)

```bash
curl -fsSL https://raw.githubusercontent.com/gh0st4n/obsidian-config/main/install.sh | bash
# atau dengan path kustom:
curl -fsSL https://raw.githubusercontent.com/gh0st4n/obsidian-config/main/install.sh | bash -s -- ~/Vaults/Obsidian
```

### Cara 2 — Manual

```bash
git clone https://github.com/gh0st4n/obsidian-config.git
cp -a obsidian-config/Obsidian/. ~/Obsidian/
```

Lalu buka Obsidian → **Open folder as vault** → pilih `~/Obsidian`.

### Setelah vault terpasang

1. **Settings → Community plugins → Turn on community plugins**
2. Install 13 plugin dari daftar di [`docs/PLUGINS.md`](docs/PLUGINS.md) (plugin list sudah pre-fill di `community-plugins.json`, tapi binary-nya tetap perlu diunduh lewat GUI).
3. **Settings → Templater** → Template folder: `99-System/Templates`
4. **Settings → Periodic Notes** → sesuaikan path template
5. **Settings → Obsidian Git** → hubungkan ke repo private kamu sendiri

Detail lengkap: [`docs/SETUP.md`](docs/SETUP.md).

## 📁 Struktur Vault

```text
Obsidian/
├── 00-Dashboard/          # MOC + Daily Notes + Weekly/Monthly Reviews
├── 01-Keuangan/           # Cashflow, Bisnis, Investasi
├── 02-Dev-Personal/       # Belajar/Riset, Projek, Kontribusi
├── 03-Komunitas-T4nLabs/  # Roadmap, Event/Materi, Kolaborasi
├── 04-Cyber-Security/     # RE/VR, Web Hacking, Writeups
├── 05-AI/                 # Concepts, Projects/Agents, Prompt Library
└── 99-System/
    ├── Attachments/       # default attachment folder
    └── Templates/         # 6 template inti
```

## 🔌 13 Plugin Inti

| Plugin | Fungsi |
|---|---|
| **Dataview** | Query database otomatis (tabel, kalkulasi) |
| **Templater** | Template engine + tanggal otomatis |
| **QuickAdd** | Hotkey untuk catatan kilat |
| **Tasks** | Checklist lintas folder |
| **Calendar** | Widget kalender |
| **Periodic Notes** | Daily/weekly/monthly notes |
| **ICS** | Sinkron Google Calendar (.ics) |
| **Execute Code** | Run Python/Bash/C/Go langsung |
| **Excalidraw** | Diagram & attack vector |
| **Pi IDE** | Integrasi terminal agent |
| **Copilot** | Panel chat AI lokal (llama.cpp) |
| **Smart Connections** | Semantic search 100% offline |
| **Obsidian Git** | Auto-commit/push ke GitHub |

Detail & link: [`docs/PLUGINS.md`](docs/PLUGINS.md).

> NOTE : PI Agents gw menggunakan konfigurasi [gh0st-Pi](https://github.com/gh0st4n/gh0st-Pi)

## 🤖 AI-Agent Ready (`AGENTS.md`)

Vault menyertakan `AGENTS.md` di root yang mendefinisikan:

- Struktur folder & penempatan file per domain
- **YAML frontmatter wajib** (tanggal, domain, status)
- Aturan khusus Cyber Security: **Target Info → Recon → Vulnerability → Exploitation → Remediation**
- Konvensi penamaan: kebab-case, tanpa spasi / `&` / kurung

File ini kompatibel dengan agent yang membaca konteks vault (gh0st-Pi, Claude Code, Cursor, dll).

## 📖 Panduan Penggunaan

Baru pertama kali pakai Markdown atau Obsidian? Baca **[`docs/GUIDE.md`](docs/GUIDE.md)** untuk belajar cara membuat catatan, menggunakan template, dan menulis query Dataview.

## 🛠️ Kustomisasi

Ganti "T4nLabs" dengan nama komunitas/organisasi kamu:

```bash
bash scripts/rename-org.sh "MyOrg"
```

Script akan otomatis mengganti teks di semua file + rename folder `03-Komunitas-T4nLabs` → `03-Komunitas-MyOrg`.

Detail: [`docs/CUSTOMIZE.md`](docs/CUSTOMIZE.md).

## 🔄 Sync ke Repo Private Kamu

Setelah vault terpasang, jadikan repo sendiri supaya data pribadimu tidak tercampur dengan template publik:

```bash
cd ~/Obsidian
git init
git remote add origin git@github.com:<username>/<repo-private>.git
git add . && git commit -m "init vault"
git push -u origin main
```

Aktifkan **Obsidian Git** → Vault backup interval: `10`, Auto pull on startup: `ON`.

## 🤝 Contributing

Pull request & issue welcome. Baca [`CONTRIBUTING.md`](CONTRIBUTING.md).

## 📜 License

MIT — lihat [`LICENSE`](LICENSE).

## ⚠️ Disclaimer

Template ini **tidak** menyertakan binary plugin (hanya konfigurasi). Plugin pihak ketiga diunduh lewat Community Plugins Obsidian. Cek reputasi plugin sebelum install.