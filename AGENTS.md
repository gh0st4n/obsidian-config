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
