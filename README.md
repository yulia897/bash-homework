# bash-homework

Домашнее задание «Написание bash скриптов». Все скрипты написаны под `bash` (проверены в Git Bash / Linux), используют строгий режим `set -euo pipefail`.

## 1. ext_replacement.sh — замена расширения файлов

Меняет расширение у переданных файлов и выводит их новые абсолютные пути.

```bash
./ext_replacement.sh --file test.txt --file test2.sh --extension txt --replacement sh
# /home/user/test.sh
# /home/user/test2.sh
```

## 2. numbers.sh — произведение и сумма половин чисел

Для числа N: `mult` — произведение чисел 1..N/2, `sum` — сумма чисел N/2+1..N. Для нечётного N середина не учитывается.

```bash
./numbers.sh 8
# mult: 24
# sum: 26

./numbers.sh 9
# mult: 24
# sum: 30
```

## 3. run_grid.sh — запуск теста на Selenium Grid (Selenoid)

Запускает тест из `grid-tests` (Maven + JUnit 5 + Selenium RemoteWebDriver) на Grid по адресу `http://localhost:4444/wd/hub` и выводит результаты выполнения тестов Maven-сборщиком.

```bash
./run_grid.sh https://the-internet.herokuapp.com chrome 128.0
# ...
# [INFO] Tests run: 1, Failures: 0, Errors: 0, Skipped: 0
# [INFO] BUILD SUCCESS
```

Параметры: url стенда, имя браузера (chrome/firefox), версия браузера (передаётся в Grid как `browserVersion`).

## 4. search_in_file.sh — поиск строки в файле

Считает количество вхождений строки в файл. Если совпадений нет, выводит сообщение с абсолютным путём к файлу.

```bash
./search_in_file.sh --file /home/user/data.log --search ERROR
# Найдено совпадений: 3

./search_in_file.sh --file /home/user/data.log --search NOT_EXISTING
# Не найдено ни одного совпадения в файле /home/user/data.log
```
