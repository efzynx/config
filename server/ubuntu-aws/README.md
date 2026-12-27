# Server Ubuntu AWS

Pengaturan untuk server Ubuntu 24.04 di AWS yang diakses lewat SSH dengan user `ubuntu`. Tujuannya sesi SSH yang nyaman seperti di komputer lokal: prompt berwarna, lompat folder dengan `z`, menu completion dengan Tab, saran perintah dari riwayat, syntax highlighting saat mengetik, sesi tmux yang tidak mati saat koneksi putus, editor Neovim, dan alat bantu seperti ncdu.

Shell berjalan di server, bukan di terminal lokal. Mengganti terminal lokal (Kitty, Ghostty, Konsole) tidak mengubah shell server, jadi konfigurasi ini harus dipasang di server.

## Isi folder

- `.zshrc` — konfigurasi zsh yang dipakai di server.
- `.tmux.conf` — tmux: sesi tidak mati saat SSH putus, mouse aktif, split pane mengikuti folder saat ini.
- `tmux-cheat-sheet.md` — cheat sheet keybinding tmux: sesi, window, pane, dan copy mode.
- `nvim/init.lua` — Neovim minimal tanpa plugin untuk edit config dan log.
- `.gitconfig` — identitas Git, branch default `main`, pull rebase, alias `st`/`co`/`lg`.
- `starship/starship.toml` — prompt Starship ringkas dengan hostname selalu terlihat supaya tidak salah mesin.
- `ncdu` dipasang lewat apt untuk mencari folder yang menghabiskan disk, tanpa file konfigurasi.
- `install.sh` — skrip pemasangan satu kali.

## Cara pasang

Di sesi SSH server:

```bash
bash install.sh
```

Atau manual:

```bash
sudo apt update && sudo apt install -y zsh zoxide fzf zsh-autosuggestions zsh-syntax-highlighting tmux ncdu neovim kitty-terminfo
mkdir -p ~/.local/bin && curl -sS https://starship.rs/install.sh | sh -s -- -y -b ~/.local/bin
cp .zshrc ~/.zshrc && cp .tmux.conf ~/.tmux.conf && cp .gitconfig ~/.gitconfig
mkdir -p ~/.config/nvim && cp nvim/init.lua ~/.config/nvim/init.lua && cp starship/starship.toml ~/.config/starship.toml
sudo usermod -s /usr/bin/zsh ubuntu
exec zsh
```

## Catatan AWS

- User `ubuntu` di AWS tidak punya password; login hanya dengan key pair. Installer Starship bawaan meminta sudo password saat memasang ke `/usr/local/bin`, jadi Starship dipasang ke `~/.local/bin` tanpa sudo, dan `.zshrc` menambahkan folder itu ke `PATH`.
- Mengganti shell default memakai `sudo usermod -s /usr/bin/zsh ubuntu`, bukan `chsh`, karena `chsh` meminta password user yang tidak ada.
- SSH tidak perlu `sudo` dari komputer lokal. Cukup pastikan izin file key benar: `chmod 600 <key>.pem`.

## Catatan Kitty

- Terminfo: Kitty mengirim `TERM=xterm-kitty` ke server. Ubuntu tidak membawa definisi terminfo Kitty secara bawaan, sehingga perintah seperti `clear` gagal dengan pesan `'xterm-kitty': unknown terminal type`. Perbaikannya dua lapis: paket `kitty-terminfo` dipasang lewat apt, dan `.zshrc` mengecek terminfo saat shell mulai lalu otomatis turun ke `TERM=xterm-256color` kalau definisinya tidak ada. Perbaikan cepat di sesi yang sedang terbuka: `export TERM=xterm-256color && clear`.
- Paste multi-baris: menempel blok perintah multi-baris ke sesi SSH lewat Kitty bisa membuat newline hilang dan perintah menyatu jadi satu baris. Gunakan perintah satu baris yang digabung `&&`, atau untuk menulis file gunakan `printf '%s\n'` dengan tiap baris sebagai argumen terpisah.
