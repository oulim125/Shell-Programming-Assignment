#!/bin/bash
# ex3-3.sh

if [ $# -lt 2 ]; then
    echo "점수를 2개 이상 입력하세요."
    exit 1
fi

sum=0
count=0

# 각 점수별 등급 출력
for score in "$@"
do
    if [ "$score" -ge 90 ]; then
        echo "점수: $score -> 등급: A"
    else
        echo "점수: $score -> 등급: B"
    fi
    sum=$(($sum + $score))
    count=$(($count + 1))
done

# 평균 계산 및 출력
avg=$(($sum / $count))

if [ "$avg" -ge 90 ]; then
    echo "평균 점수: $avg -> 평균 등급: A"
else
    echo "평균 점수: $avg -> 평균 등급: B"
fi