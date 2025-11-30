#!/bin/bash
if [ $# -ne 2 ]; then
    echo "사용법: $0 숫자1 숫자2"
    exit 1
fi
num1=$1
num2=$2
echo "더하기: $(($num1 + $num2))"
echo "빼기: $(($num1 - $num2))"
echo "곱하기: $(($num1 * $num2))"
if [ $num2 -ne 0 ]; then
    echo "나누기(몫): $(($num1 / $num2))"
else
    echo "나누기: 0으로 나눌 수 없음"
fi