#!/bin/bash
# ex3-6.sh

# hello.py 파일이 있는지 확인
if [ ! -f "hello.py" ]; then
    echo "오류: hello.py 파일이 없습니다."
    exit 1
fi

echo "셸 스크립트에서 Python 실행 시작"

# 파이썬 스크립트 실행 (입력받은 인자 $@를 그대로 전달)
# 윈도우 Git Bash에서는 python 명령어를 사용합니다.
python hello.py "$@"