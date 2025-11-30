#!/bin/bash
# ex3-7.sh

echo "----------------------------------------"
echo "1) 사용자 정보"
echo "2) CPU 사용률 (top)"
echo "3) 메모리 사용량 (free)"
echo "4) 디스크 사용량 (df)"
echo "----------------------------------------"
read -p "확인할 정보 선택(1~4): " sel

case $sel in
    1)
        echo "--- 사용자 정보 ---"
        whoami
        ;;
    2)
        echo "--- CPU 사용률 (상위 5개) ---"
        # 윈도우 Git Bash에서는 top 옵션이 제한적일 수 있음
        top -n 1 | head -n 5
        ;;
    3)
        echo "--- 메모리 사용량 ---"
        # free 명령어가 없으면 메시지 출력
        if command -v free &> /dev/null; then
            free -h
        else
            echo "현재 환경(Windows Git Bash)에서는 free 명령어를 지원하지 않습니다."
        fi
        ;;
    4)
        echo "--- 디스크 사용량 ---"
        df -h
        ;;
    *)
        echo "잘못된 선택입니다."
        ;;
esac