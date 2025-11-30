#!/bin/bash
# ex3-2.sh

if [ $# -lt 2 ]; then
    echo "인자를 2개 이상 입력하세요."
    exit 1
fi

for x in "$@"
do
    # bc 대신 awk를 사용하여 실수 계산 수행
    y=$(awk "BEGIN {printf \"%.2f\", 0.5 * $x * $x}")
    echo "입력: $x, 결과: $y"
done