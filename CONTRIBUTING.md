# Contributing

Terima kasih sudah tertarik berkontribusi!

## Cara berkontribusi

1. Fork repo & buat branch: `git checkout -b feat/plugin-baru`
2. Commit perubahan (conventional commits: `feat:`, `fix:`, `docs:`)
3. Push & buka Pull Request

## Aturan

- **Jangan commit binary plugin** (`main.js`, `styles.css`, `manifest.json`) — cukup `data.json`-nya.
- Jangan ubah `.obsidian/workspace*.json` (sudah di-gitignore).
- Ikuti konvensi kebab-case untuk nama file baru.
- Setiap template baru wajib punya YAML frontmatter dengan `domain` & `status`.
- Update `README.md` / `docs/PLUGINS.md` jika menambah plugin.

## Menjalankan lokal

```bash
git clone https://github.com/<user>/obsidian-config.git
cd obsidian-config
bash install.sh ~/Obsidian-test
```