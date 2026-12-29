<p align="center">
  <img src="share/legendfetch.png" alt="Logo legendfetch" width="140">
</p>

<h1 align="center">legendfetch</h1>

<p align="center">
  Pokémon Legendary atau Mega acak dalam pixel art, muncul di samping info sistem setiap kali kamu membuka terminal.
</p>

<p align="center"><a href="README.md">English</a></p>

![Demo legendfetch](docs/demo.webp)

## Fitur

- 170 sprite: 71 Legendary, 97 Mega, dan 2 Primal
- Pixel art tajam lewat sixel, dengan latar transparan
- Otomatis pindah ke half block (`▀▄`) di terminal selain `foot`, dan ke `fastfetch` biasa kalau jendelanya terlalu kecil
- Pokémon yang sama tidak muncul dua kali berturut-turut
- Cepat: sprite cukup dikonversi sekali, jadi membuka terminal tidak butuh internet maupun Python
- Config `fastfetch` milikmu tidak diubah

## Kebutuhan

- `fastfetch`, `python`, `python-pillow`
- `fish`, untuk sapaan otomatis
- `foot`, untuk pixel art penuh

Di Arch Linux:

```sh
sudo pacman -S --needed fastfetch python python-pillow fish foot
```

## Pasang

Jalankan di dalam `foot`, supaya ukuran sprite pas dengan font kamu:

```sh
git clone https://github.com/zalvarel/legendfetch.git
cd legendfetch
./legendfetch-build --mode all
./install.sh
```

`legendfetch-build` mengunduh dan mengonversi sprite, cukup sekali. Kalau kamu sudah punya `fish_greeting`, installer menunjukkan lokasinya dan tidak mengubahnya.

Buka terminal baru, dan legendanya muncul.

## Pemakaian

| Perintah | Fungsi |
|---|---|
| `legendfetch` | Pokémon acak |
| `legendfetch mewtwo` | Pokémon sesuai nama |
| `legendfetch --legendary` | Legendary saja |
| `legendfetch --mega` | Mega dan Primal saja |
| `legendfetch --sprite` | Paksa pixel art |
| `legendfetch --block` | Paksa half block |
| `legendfetch --list` | Daftar nama |
| `legendfetch --help` | Semua opsi |

## Ganti font?

Sprite dibuat untuk satu ukuran karakter. Setelah mengganti font atau ukurannya, buat ulang di dalam `foot`:

```sh
legendfetch-build --mode all --force
```

## Lokasi file

| Lokasi | Isi |
|---|---|
| `~/.local/bin/` | `legendfetch`, `legendfetch-build` |
| `~/.config/legendfetch/config.jsonc` | Tata letak dan warna |
| `~/.config/fish/conf.d/legendfetch.fish` | Sapaan otomatis |
| `~/.local/share/legendfetch/` | Sprite hasil konversi |

## Hapus

```sh
./uninstall.sh
```

## Kredit

- Sprite dan data: [PokeAPI](https://github.com/PokeAPI)
- Info sistem: [fastfetch](https://github.com/fastfetch-cli/fastfetch)

legendfetch adalah proyek penggemar tidak resmi. Pokémon dan karakternya milik Nintendo, Creatures, dan GAME FREAK. Repo ini tidak menyertakan file sprite; file tersebut diunduh ke komputermu saat proses build.

## Lisensi

Kodenya memakai [Lisensi MIT](LICENSE). Lisensi ini tidak mencakup sprite, nama, dan karakter Pokémon.
