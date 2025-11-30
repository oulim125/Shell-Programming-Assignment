#!/bin/bash
# ex3-9.sh

DB_FILE="DB.txt"
# DB 파일이 없으면 생성
touch $DB_FILE

while true; do
    echo "================================"
    echo "1) 팀원 정보 추가"
    echo "2) 팀원과 한 일 기록"
    echo "3) 팀원 검색"
    echo "4) 수행 내용 검색"
    echo "5) 종료"
    echo "================================"
    read -p "메뉴 선택: " menu

    case $menu in
        1)
            read -p "이름 입력: " name
            read -p "전화번호: " info
            echo "[MEMBER] $name : $info" >> $DB_FILE
            echo ">> 등록되었습니다."
            ;;
        2)
            read -p "날짜: " date
            read -p "내용: " content
            echo "[LOG] $date : $content" >> $DB_FILE
            echo ">> 기록되었습니다."
            ;;
        3)
            read -p "검색할 이름: " key
            echo "--- 검색 결과 ---"
            grep "$key" $DB_FILE
            ;;
        4)
            read -p "검색할 내용: " key
            echo "--- 검색 결과 ---"
            grep "$key" $DB_FILE
            ;;
        5)
            echo "프로그램을 종료합니다."
            break
            ;;
        *)
            echo "잘못된 입력입니다."
            ;;
    esac
done