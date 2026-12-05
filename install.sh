#!/bin/sh
set -eu

source_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
codex_root=${CODEX_HOME:-"$HOME/.codex"}
pets_dir="$codex_root/pets"
target="$pets_dir/gpt-chan"

for file in pet.json spritesheet.webp; do
    if [ ! -s "$source_dir/$file" ]; then
        printf 'Missing package file: %s\n' "$source_dir/$file" >&2
        exit 1
    fi
done

mkdir -p "$pets_dir"
stage=$(mktemp -d "$pets_dir/.gpt-chan-install.XXXXXXXX")
backup=
trap 'if [ -n "$backup" ] && [ ! -e "$target" ] && [ ! -L "$target" ]; then mv "$backup/gpt-chan" "$target"; fi
      rm -f "$stage/pet.json" "$stage/spritesheet.webp"
      rmdir "$stage" 2>/dev/null || :' EXIT
trap 'exit 1' HUP INT TERM

cp "$source_dir/pet.json" "$source_dir/spritesheet.webp" "$stage/"
if [ -e "$target" ] || [ -L "$target" ]; then
    backup_dir="$codex_root/pet-backups"
    mkdir -p "$backup_dir"
    backup_path=$(mktemp -d "$backup_dir/gpt-chan-$(date -u +%Y%m%dT%H%M%SZ).XXXXXXXX")
    mv "$target" "$backup_path/gpt-chan"
    backup=$backup_path
    printf 'Backup: %s\n' "$backup/gpt-chan"
fi
mv "$stage" "$target"
printf 'Installed GPT-chan at %s\n' "$target"
