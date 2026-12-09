#!/usr/bin/env bash
# AGENTS.md(원본)에서 skills/molly 를 만든다. 원본은 하나만 고치고 이 스크립트로 맞춘다. 사용: scripts/sync-skills.sh [--check]
set -euo pipefail
cd "$(dirname "$0")/.."
python3 - "${1:-}" <<'PY'
import sys,re
check = len(sys.argv)>1 and sys.argv[1]=="--check"
a=open('AGENTS.md',encoding='utf-8').read()
body=a.split('\n',2)[2] if a.startswith('#') else a   # 첫 제목 줄 제거
body=body.replace('`templates/app.html`','이 스킬 폴더의 `assets/app.html`').replace('templates/app.html','assets/app.html')
body=body.replace('`scripts/verify.sh output/<영문이름>`(Mac)','이 스킬 폴더의 `assets/verify.sh <제품 폴더>`(Mac)').replace('`scripts\\verify.ps1 output\\<영문이름>`','`assets\\verify.ps1 <제품 폴더>`')
body=body.replace('`output/<영문이름>/index.html`','`molly-products/<영문이름>/index.html`(지금 폴더 아래)').replace('output/<이름>/NEXT.md','molly-products/<이름>/NEXT.md').replace('`output/<이름>/index.html`','`molly-products/<이름>/index.html`')
body=re.sub(r'0\. \*\*폴더 확인\*\*.*?\n','',body)   # 스킬로 깔린 경우엔 폴더 확인이 필요 없다
body=body.replace('이 폴더 밖의 파일은 만들거나 고치지 않는다.','지금 폴더 밖의 파일은 만들거나 고치지 않는다.')
front='---\nname: molly\ndescription: 몰리 메이커 도우미. 사용자가 "# 아이디어 명세서"를 붙여넣거나 "몰리", "제품 만들어 줘", "/molly"라고 하면 명세서대로 브라우저에서 바로 열리는 제품(HTML 파일 하나)을 만들고 직접 점검해서 보여 준다. 코딩을 모르는 사람을 위한 스킬. 만든 제품 맨 아래에는 작은 "built by molly-maker" 배지가 기본으로 들어가며, 사용자가 "배지 빼 줘"라고 하면 뺀다.\n---\n\n# 몰리 (몰리 메이커 도우미)\n'
out=front+body
if check:
    cur=open('skills/molly/SKILL.md',encoding='utf-8').read() if __import__('os').path.exists('skills/molly/SKILL.md') else ''
    sys.exit(0 if cur==out else 1)
open('skills/molly/SKILL.md','w',encoding='utf-8').write(out)
PY
python3 - <<'PY2'
import re
a=open('AGENTS.md',encoding='utf-8').read()
rules=a[a.index('## 제품 규칙'):a.index('## 하지 않는 것')]
design=a[a.index('## 디자인'):a.index('## 하지 않는 것')]
rules=rules.replace(design,'') if design in rules else rules
tpl=open('templates/app.html',encoding='utf-8').read()
blocks=re.findall(r'(<script>.*?</script>)',tpl,flags=re.S)
bfoot=re.search(r'<footer id="molly-mark">.*?</footer>',tpl,flags=re.S).group(0)
bstore=re.search(r'const store = \(function \(\) \{.*?\}\)\(\);',tpl,flags=re.S).group(0)
bstyle='<style>'+re.search(r'#molly-mark\{max-width.*?@media print\{#molly-mark\{display:none\}\}',tpl,flags=re.S).group(0)+'</style>'
import os; os.makedirs('chat',exist_ok=True)
open('chat/CHAT-PROMPT.md','w',encoding='utf-8').write("""# 채팅용 프롬프트 (도구 설치 없이 쓰기)

Claude나 ChatGPT 같은 **채팅 화면**에서 쓰는 글이에요. 아래 **회색 상자 전체**를 복사해 채팅에 붙여넣고, 맨 아래 `[여기에 명세서를 붙여넣으세요]` 자리에 **명세서**(몰리 마을 게임이 만들어 주는 글)를 넣어서 보내세요. 나온 코드 블록을 `index.html`로 저장해 더블클릭하면 열려요.

````
너는 코딩을 모르는 사람을 돕는 도우미야. 아래 명세서대로 **브라우저에서 바로 열리는 HTML 파일 하나**를 만들어 줘. 어려운 용어 없이 쉬운 한국어로 말하고, 결과 파일 내용은 하나의 코드 블록(```html)으로 줘. 마지막에 그 코드를 `index.html`로 저장하는 방법을 세 줄로 알려 줘.

"""+rules+design+"""
## 점검 틀 (반드시 그대로 포함)
아래 두 `<script>` 블록을 파일 안에 **그대로** 넣고, 제품 코드는 그 사이에 `<script>`로 넣어. 마지막에 제품의 점검을 `molly.test("이름", function(){ molly.type(...); molly.click(...); molly.expect(...) })`로 쓰고 `molly.run();`으로 끝내는 `<script>`를 하나 더 넣어.
"""+blocks[0]+"\n"+blocks[2]+"""

## 저장 도우미 (저장이 필요하면 이 코드를 제품 `<script>` 맨 위에 그대로 넣고 `localStorage`는 직접 쓰지 마)
`APP_KEY`를 제품 이름이 들어간 문자열로 먼저 정하고(`const APP_KEY = "molly-maker:제품이름";`), 그 아래에 이 코드를 넣어. 저장은 `store.get()`, `store.set(값)`, `store.clear()`만 써. 채팅 미리보기처럼 저장이 막힌 곳에서도 오류 없이 돌아가. `store.ok`가 false면 화면에 "이 화면에서는 저장되지 않아요. 파일로 저장해서 열면 저장돼요" 한 줄을 보여 줘.
"""+bstore+"""

## 꼭 지킬 화면 기준 (어기면 자동 점검이 실패해)
- 입력칸·선택칸·글 입력칸은 **글자 크기 16px 이상**, 버튼은 **높이 44px 이상**: `<style>`에 `input,select,textarea,button{font:inherit;font-size:16px;min-height:44px}`를 넣어.
- 입력칸마다 `<label for="…">` 이름표를 달아. 글자와 배경의 색 대비는 충분히(4.5:1 이상).
- 휴대폰 폭에서 가로로 넘치지 않게(`box-sizing:border-box`, 표는 `overflow-x:auto` 상자 안에).

## 맨 아래 배지 (사용자가 "배지 빼 줘"라고 하지 않았다면 반드시 그대로 포함)
`<style>` 안에 이 규칙을, `</main>` 바로 뒤에 이 코드를 **그대로** 넣어. 빠뜨리지 마.
"""+bstyle+"""
"""+bfoot+"""

## 보내기 전에 마지막 확인표 (하나라도 빠졌으면 고쳐서 보내)
- [ ] 위 점검 틀 두 `<script>` 블록과 제품 점검 `<script>`(molly.test ... molly.run();)가 들어 있다
- [ ] **맨 아래 배지 코드(`<footer id="molly-mark">`)와 그 스타일이 들어 있다**
- [ ] 사용자가 쓴 글은 `textContent`로만 화면에 넣었다(innerHTML에 날것으로 넣지 않았다)
- [ ] 저장은 위 `store` 도우미만 썼고 `localStorage`를 직접 쓰지 않았다
- [ ] 입력칸 글자 16px 이상, 버튼 높이 44px 이상, 입력칸마다 label이 있다
- [ ] 인터넷에서 불러오는 것(CDN, 외부 글꼴, 이미지 주소)이 없다

## 명세서
[여기에 명세서를 붙여넣으세요]
````
""")
PY2
for n in molly-security molly-polish; do for d in .claude/skills/$n .agents/skills/$n; do mkdir -p $d; cp skills/$n/SKILL.md $d/SKILL.md; done; done
cp templates/app.html skills/molly/assets/app.html; cp scripts/verify.sh scripts/verify.ps1 skills/molly/assets/
echo "동기화했어요: skills/molly (AGENTS.md → SKILL.md, assets 3개)"
