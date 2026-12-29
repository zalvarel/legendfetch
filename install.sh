#!/usr/bin/env bash
# legendfetch - installer. Tanpa sudo: semua ke folder home.
#
#   ./install.sh               pasang
#   ./install.sh --greeting    pasang greeting fish walau sudah ada fish_greeting lain
#   ./install.sh --no-greeting pasang tanpa greeting fish
#   ./install.sh --build       sekalian jalankan legendfetch-build (butuh internet)
set -u

SRC=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
BIN=$HOME/.local/bin
CONF=${XDG_CONFIG_HOME:-$HOME/.config}
DATA=${XDG_DATA_HOME:-$HOME/.local/share}
FISH=$CONF/fish
GREETING=$FISH/conf.d/legendfetch.fish
MARK="# legendfetch - dibuat oleh install.sh"

greeting=auto
build=""
for a in "$@"; do
    case $a in
        --greeting) greeting=force ;;
        --no-greeting) greeting=no ;;
        --build) build=1 ;;
        -h | --help) sed -n '2,8p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
        *) printf 'install.sh: opsi tidak dikenal: %s\n' "$a" >&2; exit 2 ;;
    esac
done

if ((EUID == 0)); then
    printf 'install.sh: jangan dijalankan sebagai root/sudo. Jalankan sebagai user biasa.\n' >&2
    exit 1
fi

say() { printf '%s\n' "$*"; }

# ---------------------------------------------------------------- dependensi
missing=()
command -v fastfetch >/dev/null 2>&1 || missing+=(fastfetch)
command -v python3 >/dev/null 2>&1 || missing+=(python)
if command -v python3 >/dev/null 2>&1 && ! python3 -c 'import PIL' >/dev/null 2>&1; then
    missing+=(python-pillow)
fi
if ((${#missing[@]})); then
    say "Dependensi belum terpasang: ${missing[*]}"
    say "Pasang dulu (jalankan sendiri):  sudo pacman -S --needed ${missing[*]}"
    say "(Python dan Pillow hanya dipakai legendfetch-build, bukan saat terminal dibuka.)"
    say ""
fi

# ---------------------------------------------------------------- file
install -Dm755 "$SRC/legendfetch" "$BIN/legendfetch" || exit 1
install -Dm755 "$SRC/legendfetch-build" "$BIN/legendfetch-build" || exit 1
install -Dm644 "$SRC/config/config.jsonc" "$CONF/legendfetch/config.jsonc" || exit 1
say "Terpasang:"
say "  $BIN/legendfetch"
say "  $BIN/legendfetch-build"
say "  $CONF/legendfetch/config.jsonc"

# ---------------------------------------------------------------- greeting fish
find_greetings() {
    # Cetak "file:baris:isi" untuk setiap fish_greeting yang bukan milik legendfetch.
    local f
    local files=("$FISH/config.fish")
    shopt -s nullglob
    files+=("$FISH"/conf.d/*.fish "$FISH"/functions/*.fish)
    shopt -u nullglob
    for f in "${files[@]}"; do
        [[ -f $f && $f != "$GREETING" ]] || continue
        if [[ $f == */functions/fish_greeting.fish ]]; then
            printf '%s:1:(file fungsi fish_greeting)\n' "$f"
            continue
        fi
        grep -Hnw -- 'fish_greeting' "$f" 2>/dev/null
    done
}

if [[ $greeting != no ]]; then
    if [[ -f $GREETING ]] && ! head -n1 "$GREETING" | grep -qF "$MARK"; then
        say ""
        say "PERHATIAN: $GREETING sudah ada dan bukan buatan legendfetch. Tidak diubah."
        greeting=no
    fi
fi

if [[ $greeting != no ]]; then
    others=$(find_greetings)
    if [[ -n $others && $greeting != force ]]; then
        say ""
        say "Sudah ada fish_greeting lain, jadi greeting legendfetch TIDAK dipasang:"
        printf '  %s\n' "${others//$'\n'/$'\n'  }"
        say ""
        say "File di atas tidak diubah. Pilih salah satu:"
        say "  - Panggil legendfetch dari greeting-mu sendiri (tambahkan baris: legendfetch)"
        say "  - Atau jalankan: ./install.sh --greeting"
        say "    (catatan: fish_greeting di config.fish dibaca SETELAH conf.d, jadi tetap menang)"
    else
        mkdir -p "$FISH/conf.d" || exit 1
        tmp=$(mktemp "$FISH/conf.d/.legendfetch.XXXXXX") || exit 1
        cat >"$tmp" <<EOF
$MARK, dihapus oleh uninstall.sh
# Menampilkan legendfetch saat fish interaktif dibuka.
if status is-interactive
    function fish_greeting
        if command -q legendfetch
            legendfetch
        end
    end
end
EOF
        chmod 644 "$tmp" && mv -f "$tmp" "$GREETING" || { rm -f "$tmp"; exit 1; }
        say "  $GREETING"
    fi
fi

if [[ -f $FISH/fish_variables ]] && grep -q '^SETUVAR fish_greeting:' "$FISH/fish_variables"; then
    say ""
    say "Info: ada variabel universal fish_greeting di $FISH/fish_variables."
    say "      Tidak diubah. Fungsi fish_greeting dari legendfetch menggantikan tampilannya."
fi

# ---------------------------------------------------------------- akhir
case ":$PATH:" in
    *":$BIN:"*) ;;
    *) say ""; say "~/.local/bin belum ada di PATH. Di fish jalankan: fish_add_path ~/.local/bin" ;;
esac

if [[ -n $build ]]; then
    say ""
    "$BIN/legendfetch-build" || say "legendfetch-build selesai dengan error (lihat di atas)."
elif [[ ! -d $DATA/legendfetch/sprite && ! -d $DATA/legendfetch/block ]]; then
    say ""
    say "Data gambar belum ada. Jalankan sekali dari terminal foot (butuh internet):"
    say "  legendfetch-build"
fi
say ""
say "Selesai. Buka terminal baru, atau coba: legendfetch"
