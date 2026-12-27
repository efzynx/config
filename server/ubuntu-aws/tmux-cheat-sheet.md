# Cheat sheet tmux

Semua keybinding tmux diawali prefix `Ctrl-b`: tekan `Ctrl-b`, lepas, lalu tekan tombol berikutnya. Contoh `Ctrl-b d` artinya tekan Ctrl+b, lepas, tekan d.

Mouse aktif di config ini, jadi pane bisa diklik untuk pindah, digeser batasnya untuk resize, dan scroll untuk melihat riwayat.

## Sesi

| Perintah / tombol | Fungsi |
| --- | --- |
| `tmux` | Buat sesi baru |
| `tmux new -s nama` | Buat sesi baru bernama |
| `tmux ls` | Daftar sesi |
| `tmux attach` | Masuk lagi ke sesi terakhir |
| `tmux attach -t nama` | Masuk ke sesi tertentu |
| `tmux kill-session -t nama` | Matikan sesi tertentu |
| `Ctrl-b d` | Detach: keluar dari tmux, sesi tetap jalan di server |
| `Ctrl-b s` | Daftar sesi, pilih dengan panah lalu Enter |
| `Ctrl-b $` | Ganti nama sesi |
| `Ctrl-b (` / `Ctrl-b )` | Pindah ke sesi sebelum / sesudah |

Detach adalah inti tmux di server: tutup SSH kapan saja, proses di dalam sesi tetap berjalan, lalu `tmux attach` untuk melanjutkan persis seperti ditinggalkan.

## Window (tab)

| Tombol | Fungsi |
| --- | --- |
| `Ctrl-b c` | Window baru, di folder saat ini (config ini) |
| `Ctrl-b n` / `Ctrl-b p` | Window berikutnya / sebelumnya |
| `Ctrl-b 1` sampai `Ctrl-b 9` | Lompat ke window nomor tertentu |
| `Ctrl-b w` | Daftar window, pilih dengan panah |
| `Ctrl-b ,` | Ganti nama window |
| `Ctrl-b &` | Tutup window (minta konfirmasi) |
| `Ctrl-b l` | Kembali ke window terakhir |

## Pane (split)

| Tombol | Fungsi |
| --- | --- |
| `Ctrl-b \|` | Split vertikal, pane baru di kanan (config ini) |
| `Ctrl-b -` | Split horizontal, pane baru di bawah (config ini) |
| `Ctrl-b %` / `Ctrl-b "` | Split bawaan tmux, vertikal / horizontal |
| `Ctrl-b` lalu panah | Pindah pane sesuai arah |
| `Ctrl-b o` | Pindah ke pane berikutnya |
| `Ctrl-b q` | Tampilkan nomor pane, tekan nomornya untuk lompat |
| `Ctrl-b z` | Zoom pane jadi layar penuh, tekan lagi untuk kembali |
| `Ctrl-b x` | Tutup pane (minta konfirmasi) |
| `Ctrl-b {` / `Ctrl-b }` | Tukar posisi pane |
| `Ctrl-b Space` | Ganti tata letak pane |
| `Ctrl-b !` | Jadikan pane window sendiri |
| `Ctrl-b Ctrl-panah` | Resize pane, tahan Ctrl sambil panah |

## Copy mode (scroll dan salin)

| Tombol | Fungsi |
| --- | --- |
| `Ctrl-b [` | Masuk copy mode, scroll dengan panah atau PageUp/PageDown |
| `q` | Keluar copy mode |
| `/` lalu teks, Enter | Cari teks ke bawah di riwayat |
| `?` lalu teks, Enter | Cari teks ke atas |
| `n` / `N` | Hasil pencarian berikutnya / sebelumnya |
| `Space` lalu gerak, `Enter` | Mulai seleksi, lalu salin |
| `Ctrl-b ]` | Tempel hasil salinan |

Scroll mouse juga masuk copy mode otomatis karena mouse aktif.

## Lain-lain

| Tombol / perintah | Fungsi |
| --- | --- |
| `Ctrl-b r` | Muat ulang `~/.tmux.conf` (config ini) |
| `Ctrl-b ?` | Daftar semua keybinding bawaan tmux |
| `Ctrl-b :` | Prompt perintah tmux |
| `Ctrl-b t` | Jam besar di pane |
| `tmux kill-server` | Matikan semua sesi tmux |
