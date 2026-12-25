#!/usr/bin/env bash
#
# Считает количество вхождений строки в файл.
# Usage: search_in_file.sh --file /path/to/file --search "строка"
#
set -euo pipefail

usage() {
    echo "Usage: $(basename "$0") --file <path> --search <string>"
    exit 1
}

file=""
search=""

while [[ $# -gt 0 ]]; do
    case "$1" in
        --file)
            [[ $# -lt 2 ]] && usage
            file="$2"
            shift 2
            ;;
        --search)
            [[ $# -lt 2 ]] && usage
            search="$2"
            shift 2
            ;;
        *)
            echo "Ошибка: неизвестный параметр '$1'"
            usage
            ;;
    esac
done

[[ -z "$file" ]] && usage
[[ -z "$search" ]] && usage

if [[ ! -f "$file" ]]; then
    echo "Ошибка: файл не найден: $file"
    exit 1
fi

absolute_path=$(realpath -- "$file")
# grep возвращает 1, если совпадений нет — это штатная ситуация, а не ошибка
count=$(grep -o -- "$search" "$file" | wc -l || true)

if [[ "$count" -eq 0 ]]; then
    echo "Не найдено ни одного совпадения в файле $absolute_path"
else
    echo "Найдено совпадений: $count"
fi
