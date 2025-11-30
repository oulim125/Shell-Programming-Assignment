#!/bin/bash
# ex3-5.sh

# 내부 함수 정의
run_cmd() {
    echo "함수 진입: $@"
    # eval을 사용하여 문자열을 명령어로 실행
    eval "$@"
}

echo "프로그램 시작: 함수 호출"
# 스크립트의 인자($@)를 함수로 전달
run_cmd "$@"