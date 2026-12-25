#!/usr/bin/env bash
#
# Запускает автотест на Selenium Grid (Selenoid) и выводит
# результаты выполнения тестов через Maven.
# Usage: run_grid.sh <url стенда> <имя браузера> <версия браузера>
# Пример: run_grid.sh https://the-internet.herokuapp.com chrome 128.0
#
set -euo pipefail

if [[ $# -ne 3 ]]; then
    echo "Usage: $(basename "$0") <url стенда> <имя браузера> <версия браузера>"
    echo "Пример: $(basename "$0") https://the-internet.herokuapp.com chrome 128.0"
    exit 1
fi

stand_url="$1"
browser="$2"
browser_version="$3"

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Стенд:           $stand_url"
echo "Браузер:         $browser"
echo "Версия браузера: $browser_version"
echo "Grid:            http://localhost:4444/wd/hub"
echo

mvn -f "$script_dir/grid-tests/pom.xml" test \
    -Dstand.url="$stand_url" \
    -Dbrowser="$browser" \
    -Dbrowser.version="$browser_version"
