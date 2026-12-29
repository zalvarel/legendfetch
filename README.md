# legendfetch

Setiap buka terminal, muncul 1 Pokemon **Legendary** atau **Mega** acak dalam
bentuk pixel art asli, dan di sebelah kanannya spesifikasi laptop dari
[fastfetch](https://github.com/fastfetch-cli/fastfetch).

- **Sprite (utama):** sprite 96×96 asli, diperbesar tepat 4× (tanpa
  penghalusan), lalu ditampilkan dengan sixel. Butuh terminal **foot**.
- **Half block (cadangan):** karakter `▀`/`▄` dengan warna truecolor. Dipakai
  kalau sixel tidak bisa, misalnya di terminal lain, di dalam tmux/screen, atau
  kalau jendela terlalu kecil untuk sprite.
- Kalau keduanya tidak muat, yang tampil fastfetch biasa dengan config-mu sendiri.

Gambar diolah sekali di awal (`legendfetch-build`). Saat terminal dibuka,
`legendfetch` hanya bash dan fastfetch: tanpa internet, tanpa Python, tanpa chafa.

## Kebutuhan

Semua dari repo resmi Arch, bukan AUR:

```sh
sudo pacman -S --needed fastfetch python python-pillow
```

Python dan Pillow hanya dipakai `legendfetch-build`.

## Pasang

```sh
git clone <repo> legendfetch && cd legendfetch
./install.sh
legendfetch-build        # sekali saja, butuh internet, jalankan DARI TERMINAL FOOT
```

`install.sh` tidak memakai sudo. Yang dipasang:

| File | Isi |
|---|---|
| `~/.local/bin/legendfetch` | runtime (bash) |
| `~/.local/bin/legendfetch-build` | pengunduh & pengubah gambar (Python) |
| `~/.config/legendfetch/config.jsonc` | config fastfetch khusus legendfetch |
| `~/.config/fish/conf.d/legendfetch.fish` | `fish_greeting`, hanya untuk shell interaktif |

Config fastfetch milikmu (`~/.config/fastfetch/`) tidak disentuh.

Kalau sudah ada `fish_greeting` lain (di `config.fish`, `conf.d/*.fish`, atau
`functions/`), installer **tidak** memasang greeting dan tidak mengubah file
itu. Installer hanya menunjukkan lokasinya. Setelah itu kamu bisa:

- menambahkan baris `legendfetch` ke greeting-mu sendiri, atau
- menjalankan `./install.sh --greeting` supaya greeting legendfetch tetap
  dipasang di `conf.d`. Ingat, `fish_greeting` di `config.fish` dibaca belakangan,
  jadi yang di sana tetap menang.

Kalau `~/.local/bin` belum ada di PATH: `fish_add_path ~/.local/bin`.

### Hasil build

```
~/.local/share/legendfetch/
├── sprite/cell                                  ukuran sel + balasan terminal untuk \e[16t
├── sprite/{legendary,mega}/{nama}.{kolom}x{baris}.six
└── block/{large,small}/{legendary,mega}/{nama}.txt  (+ index)
~/.cache/legendfetch/                            CSV & PNG mentah (boleh dihapus)
```

Daftar Pokemon diambil dari CSV PokeAPI, tidak di-hardcode:
- Legendary: `is_default=1` dan `is_legendary=1`
- Mega: `is_mega=1`, ditambah Groudon dan Kyogre Primal (masuk folder `mega`)

Opsi `legendfetch-build`:

| Opsi | Arti |
|---|---|
| `--mode sprite\|block\|all` | buat sebagian saja (bawaan `all`) |
| `--force` | buat ulang semuanya |
| `--mythical` | ikut sertakan Mythical (folder `mythical/`) |
| `--only a,b` | proses nama tertentu saja |
| `--offline` | pakai cache saja |
| `--cell 9x20` | paksa ukuran sel (kalau terminal tidak bisa ditanya) |
| `--list` | lihat daftar target |

Build bisa dilanjutkan kalau terputus: yang sudah jadi akan dilewati. File
ditulis secara atomik, jadi tidak akan ada hasil setengah jadi.

> **Ganti font atau ukuran font terminal?** Ukuran sel berubah, dan sprite akan
> terlihat salah ukuran atau tidak muncul lagi. Jalankan ulang dari foot:
> `legendfetch-build --force`

## Pakai

```sh
legendfetch                # acak
legendfetch mewtwo         # Pokemon tertentu
legendfetch "charizard mega x"
legendfetch --legendary    # acak dari Legendary saja
legendfetch --mega         # acak dari Mega/Primal saja
legendfetch --sprite       # paksa sprite
legendfetch --block        # paksa half block
legendfetch --list
legendfetch --help
```

Sprite dipakai kalau semua syarat ini terpenuhi:

- `TERM` diawali `foot`
- tidak berjalan di dalam tmux atau screen
- balasan terminal untuk `\e[16t` sama dengan yang tersimpan di `sprite/cell`
- jendela cukup besar untuk gambar terpilih: kolom ≥ lebar gambar + 52 dan
  baris ≥ tinggi gambar + 4

Kalau gambar yang terpilih tidak muat, legendfetch memilih Pokemon lain yang
muat. Kalau tetap tidak ada, legendfetch pindah ke half block. Pokemon yang
sama tidak akan muncul dua kali berturut-turut.

## Hapus

```sh
./uninstall.sh              # program, config, greeting, data, cache
./uninstall.sh --keep-data  # data gambar disimpan
```

Yang dihapus hanya file buatan legendfetch. File yang bernama sama tetapi
bukan buatan legendfetch akan dilewati.

## Kredit

- Data dan sprite: [PokeAPI](https://pokeapi.co/)
  ([pokeapi](https://github.com/PokeAPI/pokeapi),
  [sprites](https://github.com/PokeAPI/sprites)), diunduh dari
  `raw.githubusercontent.com/PokeAPI`.
- [fastfetch](https://github.com/fastfetch-cli/fastfetch)

## Catatan hak cipta

Pokémon beserta nama dan gambarnya adalah milik Nintendo, Creatures Inc., dan
GAME FREAK Inc. **legendfetch adalah proyek penggemar yang tidak resmi**, tidak
berafiliasi dengan dan tidak didukung oleh pihak-pihak tersebut. Repo ini hanya
berisi kode. Gambar diunduh sendiri oleh pengguna ke komputernya dan tidak
disebarkan ulang.
