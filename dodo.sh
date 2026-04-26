#!/bin/bash

echo "========================================================"
echo " 리눅스 서버 보안 점검 스크립트 (U-15, U-25) "
echo " 테스트 환경: Ubuntu Desktop 24.04.4 LTS"
echo "========================================================"

echo ""
echo "[*] U-15 항목 점검: 소유자가 존재하지 않는 파일 및 디렉터리"
echo "점검 중입니다. 잠시만 기다려주세요..."

ORPHAN_COUNT=$(find / -nouser -o -nogroup -type f 2>/dev/null | wc -l)

if [ "$ORPHAN_COUNT" -eq 0 ]; then
    echo "  ▶ 결과: [ 양호 ] 소유자나 그룹이 없는 파일이 없습니다."
else
    echo "  ▶ 결과: [ 취약 ] 소유자나 그룹이 없는 파일이 ${ORPHAN_COUNT}개 발견되었습니다."
    echo "  (전체 목록 확인: find / -nouser -o -nogroup -type f 2>/dev/null)"
fi

# --------------------------------------------------------
# 2. U-25: World Writable 파일 점검
# --------------------------------------------------------
echo ""
echo "[*] U-25 항목 점검: World Writable (누구나 쓰기 가능한) 파일"
echo "점검 중입니다. 시스템 크기에 따라 시간이 걸릴 수 있습니다..."

WW_COUNT=$(find / -type f -perm -2 2>/dev/null | wc -l)

if [ "$WW_COUNT" -eq 0 ]; then
    echo "  ▶ 결과: [ 양호 ] 누구나 쓰기 가능한 파일이 없습니다."
else
    echo "  ▶ 결과: [ 취약 ] 누구나 쓰기 가능한 파일이 ${WW_COUNT}개 발견되었습니다."
    echo "  [!] 위험 파일 일부 예시 (최대 5개 출력):"
    find / -type f -perm -2 2>/dev/null | head -n 5 | sed 's/^/      - /'
fi

echo ""
echo "========================================================"
echo " 점검이 완료되었습니다."
echo "========================================================"