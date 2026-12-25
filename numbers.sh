#!/usr/bin/env bash
#
# Делит числа от 1 до N пополам:
#   mult — произведение первой половины (1..N/2),
#   sum  — сумма второй половины (N/2+1..N).
# Для нечётного N число в середине не учитывается.
# Usage: numbers.sh 8
#
set -euo pipefail

if [[ $# -ne 1 || ! "$1" =~ ^[1-9][0-9]*$ ]]; then
    echo "Usage: $(basename "$0") <целое положительное число>"
    exit 1
fi

n="$1"
mid=$((n / 2))

mult=1
for ((i = 1; i <= mid; i++)); do
    mult=$((mult * i))
done

sum=0
# Для нечётного N середина (mid+1) игнорируется
start=$((mid + 1 + n % 2))
for ((i = start; i <= n; i++)); do
    sum=$((sum + i))
done

echo "mult: $mult"
echo "sum: $sum"
