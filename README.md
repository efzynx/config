# config

Repositori konfigurasi Linux pribadi milik Ahmad Fauzan Adiman (efzynx).

Repo ini hanya tempat menyimpan pengaturan Linux pribadi: konfigurasi shell, terminal, desktop, dan server yang dipakai sendiri. Isinya bukan proyek perangkat lunak, bukan template untuk umum, dan tidak dijamin cocok untuk mesin orang lain. Jangan menyalin isinya mentah-mentah tanpa membaca dan menyesuaikannya.

## Struktur

Setiap lingkungan punya folder sendiri supaya konfigurasi antar mesin tidak tercampur:

- `server/ubuntu-aws/` — pengaturan server Ubuntu di AWS: zsh, Starship, zoxide, tmux, Neovim, Git, dan ncdu.
- Folder lain akan ditambahkan sesuai kebutuhan, misalnya konfigurasi zsh komputer lokal dan sistem operasi lain.

## Catatan keamanan

Tidak ada kredensial, kunci privat, token, atau password yang disimpan di repo ini. File seperti `.pem` dan secret lain tetap berada di luar Git.
