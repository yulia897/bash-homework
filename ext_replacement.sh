#!/usr/bin/env bash
#
# Заменяет расширение у переданных файлов.
# Usage: ext_replacement.sh --file test.txt --file test2.sh --extension txt --replacement sh
#
set -euo pipefail

usage() {
    echo "Usage: $(basename "$0") --file <path> [--file <path> ...] --extension <ext> --replacement <ext>"
    exit 1
}

files=()
extension=""
replacement=""

while [[ $# -gt 0 ]]; do
    case "$1" in
        --file)
            [[ $# -lt 2 ]] && usage
            files+=("$2")
            shift 2
            ;;
        --extension)
            [[ $# -lt 2 ]] && usage
            extension="$2"
            shift 2
            ;;
        --replacement)
            [[ $# -lt 2 ]] && usage
            replacement="$2"
            shift 2
            ;;
        *)
            echo "Ошибка: неизвестный параметр '$1'"
            usage
            ;;
    esac
done

[[ ${#files[@]} -eq 0 ]] && usage
[[ -z "$extension" ]] && usage
[[ -z "$replacement" ]] && usage

for file in "${files[@]}"; do
    if [[ ! -f "$file" ]]; then
        echo "Ошибка: файл не найден: $file"
        exit 1
    fi

    name="${file%.*}"
    current_ext="${file##*.}"

    if [[ "$current_ext" != "$extension" ]]; then
        echo "Ошибка: файл '$file' имеет расширение '$current_ext', ожидалось '$extension'"
        exit 1
    fi

    new_name="${name}.${replacement}"
    mv -- "$file" "$new_name"
    realpath -- "$new_name"
done
