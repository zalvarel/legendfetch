<p align="center">
  <img src="share/legendfetch.png" alt="legendfetch logo" width="140">
</p>

<h1 align="center">legendfetch</h1>

<p align="center">
  A random Legendary or Mega Pokémon, in pixel art, next to your system info every time you open a terminal.
</p>

<p align="center"><a href="README.id.md">Bahasa Indonesia</a></p>

![legendfetch demo](docs/demo.webp)

## Features

- 170 sprites: 71 Legendary, 97 Mega and 2 Primal
- Sharp pixel art through sixel, with a transparent background
- Falls back to half blocks (`▀▄`) in terminals that are not `foot`, and to plain `fastfetch` when the window is too small
- Never shows the same Pokémon twice in a row
- Fast: sprites are converted once, so a new terminal needs no internet and no Python
- Leaves your own `fastfetch` config alone

## Requirements

- `fastfetch`, `python`, `python-pillow`
- `fish`, for the automatic greeting
- `foot`, for the full pixel art

On Arch Linux:

```sh
sudo pacman -S --needed fastfetch python python-pillow fish foot
```

## Install

Run this inside `foot`, so the sprites match your font size:

```sh
git clone https://github.com/zalvarel/legendfetch.git
cd legendfetch
./legendfetch-build --mode all
./install.sh
```

`legendfetch-build` downloads the sprites and converts them. You only need it once. If you already have a `fish_greeting`, the installer shows where it is and does not change it.

Open a new terminal and a legend appears.

## Usage

| Command | What it does |
|---|---|
| `legendfetch` | Random Pokémon |
| `legendfetch mewtwo` | A Pokémon by name |
| `legendfetch --legendary` | Legendary only |
| `legendfetch --mega` | Mega and Primal only |
| `legendfetch --sprite` | Force pixel art |
| `legendfetch --block` | Force half blocks |
| `legendfetch --list` | List the names |
| `legendfetch --help` | Show all options |

## Changed your font?

Sprites are made for one character size. After changing the font or its size, build them again inside `foot`:

```sh
legendfetch-build --mode all --force
```

## Files

| Path | Contents |
|---|---|
| `~/.local/bin/` | `legendfetch`, `legendfetch-build` |
| `~/.config/legendfetch/config.jsonc` | Layout and colors |
| `~/.config/fish/conf.d/legendfetch.fish` | The greeting |
| `~/.local/share/legendfetch/` | Converted sprites |

## Uninstall

```sh
./uninstall.sh
```

## Credits

- Sprites and data: [PokeAPI](https://github.com/PokeAPI)
- System info: [fastfetch](https://github.com/fastfetch-cli/fastfetch)

legendfetch is an unofficial fan project. Pokémon and its characters belong to Nintendo, Creatures and GAME FREAK. This repository does not ship the sprite files; they are downloaded to your computer when you build.

## License

The code is under the [MIT License](LICENSE). It does not cover Pokémon sprites, names or characters.
