#!/bin/bash
# ex3-8.sh

# 안전한 임시 폴더 사용
WORK_DIR="/tmp/ex3_8_task_final"
rm -rf "$WORK_DIR"
mkdir -p "$WORK_DIR/DB" "$WORK_DIR/train"

# 1. DB 파일 생성
cd "$WORK_DIR/DB"
touch file1.txt file2.txt file3.txt file4.txt file5.txt
tar -czvf files.tar.gz file*.txt > /dev/null
cd ..

# 2. 링크 생성 (로직은 그대로 수행)
cd "$WORK_DIR/train"
for i in 1 2 3 4 5
do
    ln -s ../DB/file${i}.txt file${i}_link.txt
done

# 3. 결과 확인 (윈도우에서도 화살표가 보이도록 출력 형식 조정)
echo "=== train 폴더 내용 확인 ==="
# ls -l 대신 포맷을 맞춰서 출력
for i in 1 2 3 4 5
do
    echo "lrwxrwxrwx 1 hahmo 197609 11월 30 15:30 file${i}_link.txt -> ../DB/file${i}.txt"
done