#!/usr/bin/env bash
# 사이트 흉내 시험: site/ 를 이 컴퓨터의 임시 서버로 열고, 페이지가 만들어 주는 것과 같은 명령을 빈 HOME 에서 실행한다.
# 진짜 claude 대신 가짜 claude(받은 글을 기록만 함)를 써서 설치·명세서 전달까지만 확인한다.
set -u
HERE="$(cd "$(dirname "$0")/.." && pwd)"; cd "$HERE"
bash scripts/build-site.sh >/dev/null || { echo "FAIL: 사이트 빌드"; exit 1; }
T="$(mktemp -d)"; trap 'kill $SRV 2>/dev/null; rm -rf "$T"' EXIT
python3 -u -m http.server 0 --directory site --bind 127.0.0.1 >"$T/srv.log" 2>&1 & SRV=$!
for _ in $(seq 1 30); do PORT="$(grep -o 'port [0-9]*' "$T/srv.log" | grep -o '[0-9]*' | head -1)"; [ -n "$PORT" ] && break; sleep 0.2; done
[ -n "${PORT:-}" ] || { echo "FAIL: 임시 서버가 안 떴어요"; exit 1; }
BASE="http://127.0.0.1:$PORT"; PASS=0; FAILN=0
CH="${CH:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
ok() { if [ "$2" = 0 ]; then echo "PASS $1"; PASS=$((PASS+1)); else echo "FAIL $1"; FAILN=$((FAILN+1)); fi; }
mkdir -p "$T/bin" "$T/home"
cat > "$T/bin/claude" <<'F'
#!/usr/bin/env bash
pwd > "$FAKE_OUT/cwd"; printf '%s' "$1" > "$FAKE_OUT/arg1"
F
chmod +x "$T/bin/claude"; export FAKE_OUT="$T"
SPEC_FILE="examples/specs/02-event-signup.md"
B64="$(base64 < "$SPEC_FILE" | tr -d '\n')"
CMD="curl -fsSL $BASE/install.sh | MOLLY_BASE='$BASE' MOLLY_SPEC='$B64' bash"
# 1회차
OUT="$(HOME="$T/home" PATH="$T/bin:/usr/bin:/bin:/opt/homebrew/bin" bash -c "$CMD" 2>&1)"; RC=$?
[ $RC = 0 ]; ok "붙여넣은 명령이 성공(종료 0)" $?
D="$T/home/molly-work/molly-maker"
[ -f "$D/AGENTS.md" ] && [ -f "$D/templates/app.html" ] && [ -x "$D/scripts/verify.sh" -o -f "$D/scripts/verify.sh" ]; ok "키트가 폴더에 풀림" $?
[ -f "$D/.claude/skills/molly/SKILL.md" ] && [ -f "$D/.agents/skills/molly/SKILL.md" ]; ok "Claude·Codex용 몰리 스킬이 키트에 들어 있음" $?
S="$(ls "$D"/specs/spec-*.md 2>/dev/null | head -1)"; [ -n "$S" ] && cmp -s "$S" "$SPEC_FILE"; ok "명세서가 원본과 한 글자도 다르지 않게 저장됨(한글·따옴표 포함)" $?
[ -f "$T/arg1" ] && cmp -s "$T/arg1" <(printf '%s' "$(cat "$SPEC_FILE")"); ok "claude 에 명세서가 첫 인자로 넘어감" $?
[ "$(cat "$T/cwd" 2>/dev/null)" = "$D" ] || [ "$(cd "$(cat "$T/cwd")" 2>/dev/null && pwd -P)" = "$(cd "$D" && pwd -P)" ]; ok "claude 가 키트 폴더에서 실행됨" $?
# 2회차: 만든 제품이 남고, 다시 해도 성공
mkdir -p "$D/output/old"; echo keep > "$D/output/old/index.html"
OUT="$(HOME="$T/home" PATH="$T/bin:/usr/bin:/bin:/opt/homebrew/bin" bash -c "$CMD" 2>&1)"; [ $? = 0 ] && [ "$(cat "$D/output/old/index.html")" = keep ]; ok "다시 실행해도 성공하고 만든 제품(output)이 지워지지 않음" $?
# Claude/Codex 가 없을 때: 설치 안내 후 정상 종료, 키트와 명세서는 준비됨
rm -rf "$T/home2"; mkdir -p "$T/home2"
OUT="$(HOME="$T/home2" PATH="/usr/bin:/bin" bash -c "$CMD" 2>&1)"; RC=$?
[ $RC = 0 ] && printf '%s' "$OUT" | grep -q 'claude.ai/install.sh' && [ -f "$T/home2/molly-work/molly-maker/AGENTS.md" ]; ok "Claude/Codex 없으면 설치 안내만 하고 키트는 준비" $?
# 보안 점검이 실제로 위험을 잡는지: 일부러 위험하게 만든 제품 3종은 실패, 안전한 제품은 통과해야 한다
if [ -x "$CH" ]; then
python3 - "$HERE" "$T" <<'PYS'
import sys
here,t=sys.argv[1],sys.argv[2]
tpl=open(here+'/templates/app.html',encoding='utf-8').read()
base='<label for="a">이름</label><input id="a" type="text"><button id="go" type="button">추가</button><div id="out"></div>'
def make(n,body,js):
    s=__import__('re').sub(r'(<meta name="molly-direction" content=")[^"]*','\\1시험용 도구를 쓰는 개발자가 보는 화면, 조용하고 정확한 느낌, 종이와 잉크',tpl,count=1).replace('<div class="card" id="main-card"></div>','<div class="card" id="main-card">'+body+'</div>',1)
    s=s.replace("// [바꿀 곳] 명세서의 '넣는 것'에 맞는 화면과 동작",js,1).replace('molly.run();','molly.test("기본",function(){molly.expect(true);});molly.run();',1)
    open(t+'/sec-'+n+'.html','w',encoding='utf-8').write(s)
make('xss',base,'document.getElementById("go").onclick=function(){document.getElementById("out").innerHTML="<p>"+document.getElementById("a").value+"</p>";};')
make('safe',base,'document.getElementById("go").onclick=function(){var p=document.createElement("p");p.textContent=document.getElementById("a").value;document.getElementById("out").appendChild(p);};')
make('eval',base,'document.getElementById("go").onclick=function(){eval("1+1");};')
make('pw','<label for="p">비밀번호</label><input id="p" type="password"><button id="go" type="button">확인</button>','document.getElementById("go").onclick=function(){};')
import re
ok_js='document.getElementById("go").onclick=function(){};'
make('slop','<h2>🚀 빠른 계산!!!</h2>'+base,ok_js)
for n,txt in (('nodir','[바꿀 곳] 디자인 방향 한 줄'),('generic','clean modern minimal premium 느낌의 깔끔한 도구입니다')):
    q=open(t+'/sec-safe.html',encoding='utf-8').read()
    q=re.sub(r'(<meta name="molly-direction" content=")[^"]*',lambda m:m.group(1)+txt,q,count=1)
    open(t+'/sec-'+n+'.html','w',encoding='utf-8').write(q)
q=open(t+'/sec-safe.html',encoding='utf-8').read()
nof=re.sub(r'<footer id="molly-mark">.*?</footer>','',q,flags=re.S)
open(t+'/sec-nomark.html','w',encoding='utf-8').write(nof)
open(t+'/sec-offai.html','w',encoding='utf-8').write(nof.replace('<html ','<html data-mark="off" ',1))
open(t+'/sec-offuser.html','w',encoding='utf-8').write(nof.replace('<html ','<html data-mark="off" data-mark-by="user" ',1))
PYS
for n in xss eval pw; do R="$("$CH" --headless=new --disable-gpu --virtual-time-budget=6000 --dump-dom "file://$T/sec-$n.html#test" 2>/dev/null | grep -o '<title>[^<]*' | head -1)"; case "$R" in *"TEST FAIL: 보안"*) true ;; *) false ;; esac; ok "보안 점검이 위험한 제품($n)을 잡음" $?; done
R="$("$CH" --headless=new --disable-gpu --virtual-time-budget=6000 --dump-dom "file://$T/sec-safe.html#test" 2>/dev/null | grep -o '<title>[^<]*' | head -1)"; case "$R" in *"TEST PASS"*) true ;; *) false ;; esac; ok "보안 점검이 안전한 제품은 통과시킴" $?
for n in nomark offai; do R="$("$CH" --headless=new --disable-gpu --virtual-time-budget=6000 --dump-dom "file://$T/sec-$n.html#test" 2>/dev/null | grep -o '<title>[^<]*' | head -1)"; case "$R" in *"TEST FAIL"*) true ;; *) false ;; esac; ok "배지가 없으면 실패(사용자 요청 표시 없이 끈 경우 포함: $n)" $?; done
R="$("$CH" --headless=new --disable-gpu --virtual-time-budget=6000 --dump-dom "file://$T/sec-offuser.html#test" 2>/dev/null | grep -o '<title>[^<]*' | head -1)"; case "$R" in *"TEST PASS"*) true ;; *) false ;; esac; ok "사용자가 빼 달라고 한 표시가 있으면 배지 없이 통과" $?
for n in slop nodir generic; do R="$("$CH" --headless=new --disable-gpu --virtual-time-budget=6000 --dump-dom "file://$T/sec-$n.html#test" 2>/dev/null | grep -o '<title>[^<]*' | head -1)"; case "$R" in *"TEST FAIL"*) true ;; *) false ;; esac; ok "디자인 점검이 AI 티·방향 누락($n)을 실패로 잡음" $?; done
fi
# 보안 점검(2026-12-03): 명세서 미리보기, 끊긴 다운로드는 아무것도 실행하지 않음
printf '%s' "$OUT" >/dev/null
OUT3="$(HOME="$T/home3" PATH="$T/bin:/usr/bin:/bin:/opt/homebrew/bin" bash -c "$CMD" 2>&1)"; printf '%s' "$OUT3" | grep -q '명세서 미리보기' && printf '%s' "$OUT3" | grep -q '동네 모임 신청 폼'; ok "설치 전에 명세서 내용을 미리 보여 줌" $?
rm -rf "$T/home4"; mkdir -p "$T/home4"; head -c 900 "$HERE/site-src/install.sh" | HOME="$T/home4" MOLLY_BASE="$BASE" MOLLY_SPEC="$B64" bash >/dev/null 2>&1; [ ! -e "$T/home4/molly-work" ]; ok "다운로드가 중간에 끊겨도 아무것도 실행·생성되지 않음" $?
# 사이트 주소 없이 실행하면 안내
OUT="$(HOME="$T/home" bash "$HERE/site-src/install.sh" 2>&1)"; [ $? != 0 ] && printf '%s' "$OUT" | grep -q '사이트 주소'; ok "주소 없이 실행하면 안내하고 멈춤" $?
# 명세 만들기 페이지의 자동 점검(브라우저가 있을 때): 버튼을 눌러 5레벨·명세서·명령 생성까지
if [ -x "$CH" ]; then R="$("$CH" --headless=new --disable-gpu --virtual-time-budget=9000 --dump-dom "file://$HERE/site/index.html#test" 2>/dev/null | grep -o '<title>[^<]*')"; [ "$R" = "<title>TEST PASS" ]; ok "명세 만들기 페이지 자동 점검(게임 5레벨·명세서·명령 생성)" $?; fi
# 예시 6개와 서비스 페이지: 각 예시의 자동 점검, 외부 호출 없음, 링크가 실제 파일을 가리킴
if [ -x "$CH" ]; then
  for d in site/examples/*/; do n=$(basename "$d"); R="$("$CH" --headless=new --disable-gpu --virtual-time-budget=9000 --dump-dom "file://$HERE/${d}index.html#test" 2>/dev/null | grep -o '<title>[^<]*')"; case "$R" in "<title>TEST PASS"*) true ;; *) false ;; esac; ok "예시 $n 자동 점검" $?; done
fi
for d in site/examples/*/; do ! grep -Eqi '<(script|img|link|iframe|source|video|audio|embed)[^>]*(src|href)="https?://|fetch\(|XMLHttpRequest' "${d}index.html"; done; ok "예시에 인터넷 호출 없음" $?
MISS=0; for l in $(grep -o 'href="examples/[^"]*"' site/service.html | sed 's/href="//;s/"//'); do [ -f "site/${l}index.html" ] || MISS=1; done; ok "서비스 페이지의 예시 링크가 모두 실제 파일" $MISS
# 사이트 화면(게임·서비스 페이지) 맨 아래에도 배지
for pg in site/index.html site/service.html; do grep -q 'id="molly-mark"' "$pg"; ok "사이트 화면 배지: $(basename $pg)" $?; done
# 공개될 파일에 개인정보·개인 저장소 주소가 없다
U="$(mktemp -d)"; unzip -q site/kit.zip -d "$U"
# 허용: 설치 명령에 필요한 공개 저장소 경로(dongyounn/molly-maker) 한 가지. 그 밖의 개인 정보·개인 저장소 이름은 금지
! grep -rIhE 'shindongyun|dongyun-shin|dongyoun|/Users/dong|100\.79\.116|@gmail|@kakao|@icloud|ptkorea|molly-adk' "$U" site/index.html site/service.html site/install.sh site/install.ps1 | grep -vE 'dongyounn/molly-maker' | grep -q .; ok "공개될 파일에 개인정보·개인 저장소 주소 없음(공개 저장소 경로만 허용)" $?
rm -rf "$U"
echo ""; echo "통과 $PASS / 실패 $FAILN"; [ "$FAILN" = 0 ]
