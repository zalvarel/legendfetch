#!/usr/bin/env bash
# legendfetch - uninstaller. Hanya menghapus file buatan legendfetch.
#
#   ./uninstall.sh              hapus program, config, greeting, dan data/cache
#   ./uninstall.sh --keep-data  hapus program, config, greeting; data gambar disimpan
set -u

BIN=$HOME/.local/bin
CONF=${XDG_CONFIG_HOME:-$HOME/.config}
DATA=${XDG_DATA_HOME:-$HOME/.local/share}
CACHE=${XDG_CACHE_HOME:-$HOME/.cache}
STATE=${XDG_STATE_HOME:-$HOME/.local/state}
GREETING=$CONF/fish/conf.d/legendfetch.fish
MARK="# legendfetch - dibuat oleh install.sh"

keep=""
for a in "$@"; do
    case $a in
        --keep-data) keep=1 ;;
        -h | --help) sed -n '2,6p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
        *) printf 'uninstall.sh: opsi tidak dikenal: %s\n' "$a" >&2; exit 2 ;;
    esac
done

removed() { printf '  dihapus: %s\n' "$1"; }
skipped() { printf '  dilewati: %s (%s)\n' "$1" "$2"; }

echo "Menghapus legendfetch:"

# Program: hanya kalau baris ke-2 berisi penanda legendfetch.
for f in "$BIN/legendfetch" "$BIN/legendfetch-build"; do
    [[ -e $f ]] || continue
    if sed -n 2p "$f" 2>/dev/null | grep -q '^# legendfetch - '; then
        rm -f -- "$f" && removed "$f"
    else
        skipped "$f" "bukan buatan legendfetch"
    fi
done

if [[ -f $GREETING ]]; then
    if head -n1 "$GREETING" | grep -qF "$MARK"; then
        rm -f -- "$GREETING" && removed "$GREETING"
    else
        skipped "$GREETING" "bukan buatan legendfetch"
    fi
fi

f=$CONF/legendfetch/config.jsonc
if [[ -f $f ]] && head -n1 "$f" | grep -q '^// legendfetch'; then
    rm -f -- "$f" && removed "$f"
fi
rmdir -- "$CONF/legendfetch" 2>/dev/null

if [[ -z $keep ]]; then
    for d in "$DATA/legendfetch" "$CACHE/legendfetch" "$STATE/legendfetch"; do
        [[ -d $d ]] || continue
        rm -rf -- "$d" && removed "$d/"
    done
else
    echo "  data disimpan: $DATA/legendfetch/"
fi

echo "Selesai. Config fastfetch milikmu (~/.config/fastfetch) tidak disentuh."
