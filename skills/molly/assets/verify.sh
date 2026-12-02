#!/usr/bin/env bash
# 만든 제품을 브라우저(화면 없이)로 열어 자동 점검한다. 사용: scripts/verify.sh output/<이름>
# 하는 일: ① 인터넷 호출이 없는지 ② index.html#test 의 자동 점검 결과(TEST PASS) ③ 휴대폰·컴퓨터 폭 캡처 저장
set -u
D="${1:-}"; [ -f "$D/index.html" ] || { echo "FAIL: $D/index.html 이 없어요"; exit 2; }
F="$(cd "$D" && pwd)/index.html"; FAIL=0
# 1 외부 호출 금지
if grep -Eqi '<(script|img|link|iframe|source|video|audio|embed)[^>]*(src|href)="https?://|url\(["'\'']?https?://|fetch\(["'\'']https?://|XMLHttpRequest|@import +url\(https?' "$F"; then echo "FAIL: 인터넷에서 불러오는 코드가 있어요(오프라인으로 열려야 해요)"; FAIL=1; else echo "PASS: 인터넷 호출 없음"; fi
# 2 브라우저 찾기
B=""; for c in "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" "/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge" "/Applications/Chromium.app/Contents/MacOS/Chromium"; do [ -x "$c" ] && B="$c" && break; done
[ -z "$B" ] && for c in google-chrome chromium chromium-browser microsoft-edge; do command -v "$c" >/dev/null 2>&1 && B="$(command -v "$c")" && break; done
if [ -z "$B" ]; then echo "SKIP: Chrome/Edge 를 못 찾아 자동 점검을 못 했어요. 파일을 직접 열어 확인해 주세요."; exit 3; fi
# 3 자동 점검
T="$("$B" --headless=new --disable-gpu --virtual-time-budget=10000 --dump-dom "file://$F#test" 2>/dev/null | grep -o '<title>[^<]*' | head -1 | sed 's/<title>//')"
case "$T" in "TEST PASS"*) echo "PASS: 자동 점검 통과 ($T)" ;; *) echo "FAIL: 자동 점검 결과 → ${T:-제목 없음(자동 점검이 안 들어 있어요)}"; FAIL=1 ;; esac
# 4 캡처
"$B" --headless=new --disable-gpu --hide-scrollbars --window-size=420,860 --screenshot="$(dirname "$F")/screenshot-phone.png" "file://$F" >/dev/null 2>&1 && echo "캡처: $(dirname "$F")/screenshot-phone.png"
"$B" --headless=new --disable-gpu --hide-scrollbars --window-size=1100,800 --screenshot="$(dirname "$F")/screenshot-desktop.png" "file://$F" >/dev/null 2>&1 && echo "캡처: $(dirname "$F")/screenshot-desktop.png"
[ $FAIL = 0 ] && echo "결과: PASS" || echo "결과: FAIL"; exit $FAIL
