#!/bin/bash
# ex3-4.sh

scores=()

while true; do
    echo "1) 성적추가 2) 전체보기 3) 평균점수 4) GPA변환 5) 종료"
    read -p "메뉴 선택: " choice

    case $choice in
        1)
            read -p "성적 입력: " s
            scores+=($s)
            ;;
        2)
            echo "입력된 점수: ${scores[@]}"
            ;;
        3)
            sum=0
            cnt=${#scores[@]}
            if [ $cnt -eq 0 ]; then echo "데이터 없음"; continue; fi
            for i in "${scores[@]}"; do sum=$(($sum + $i)); done
            echo "평균 점수: $(($sum / $cnt))"
            ;;
        4)
            sum=0
            cnt=${#scores[@]}
            if [ $cnt -eq 0 ]; then echo "데이터 없음"; continue; fi
            for i in "${scores[@]}"; do sum=$(($sum + $i)); done
            avg=$(($sum / $cnt))
            if [ $avg -ge 90 ]; then echo "GPA: 4.0 (A)"; else echo "GPA: 3.0 (B)"; fi
            ;;
        5)
            echo "종료합니다."
            break
            ;;
        *)
            echo "잘못된 입력"
            ;;
    esac
done