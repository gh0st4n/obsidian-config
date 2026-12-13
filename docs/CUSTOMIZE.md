# Customization

## Ganti nama komunitas "T4nLabs"

```bash
bash scripts/rename-org.sh "MyOrg"
```

Script akan:
1. `grep -rl "T4nLabs"` di semua file `.md`, lalu `sed -i 's/T4nLabs/MyOrg/g'`
2. Rename folder `03-Komunitas-T4nLabs` → `03-Komunitas-MyOrg`
3. Rename file `T4nLabs-Hub.md` → `MyOrg-Hub.md`, `Template-T4nLabs.md` → `Template-MyOrg.md`
4. Update referensi `[[...]]` wikilink yang menyebut nama lama

## Ubah domain

Edit `AGENTS.md`, lalu sesuaikan folder `0X-...` dan template masing-masing.

## Ubah locale bahasa

Semua template menggunakan bahasa Indonesia. Untuk bahasa Inggris, cukup ubah heading di `99-System/Templates/`.

Butuh bantuan setup awal? Lihat [`SETUP.md`](SETUP.md).