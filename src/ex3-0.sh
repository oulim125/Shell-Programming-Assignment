#!/bin/bash
# ex3-0.sh

if ! grep -q "export MYENV=" ~/.bashrc; then
    echo 'export MYENV="Hello Shell"' >> ~/.bashrc
    echo "환경변수 등록 완료. 적용을 위해 'source ~/.bashrc'를 실행하세요."
else
    echo "이미 환경변수가 등록되어 있습니다."
fi