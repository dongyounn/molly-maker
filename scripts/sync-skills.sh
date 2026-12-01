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
front='---\nname: molly\ndescription: 몰리 메이커 도우미. 사용자가 "# 아이디어 명세서"를 붙여넣거나 "몰리", "제품 만들어 줘", "/molly"라고 하면 명세서대로 브라우저에서 바로 열리는 제품(HTML 파일 하나)을 만들고 직접 점검해서 보여 준다. 코딩을 모르는 사람을 위한 스킬.\n---\n\n# 몰리 (몰리 메이커 도우미)\n'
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
import os; os.makedirs('chat',exist_ok=True)
open('chat/CHAT-PROMPT.md','w',encoding='utf-8').write("""# 채팅용 프롬프트 (도구 설치 없이 쓰기)

Claude나 ChatGPT 같은 **채팅 화면**에서 쓰는 글이에요. 아래 **회색 상자 전체**를 복사해 채팅에 붙여넣고, 맨 아래 `[여기에 명세서를 붙여넣으세요]` 자리에 **명세서**(몰리 마을 게임이 만들어 주는 글)를 넣어서 보내세요. 나온 코드 블록을 `index.html`로 저장해 더블클릭하면 열려요.

````
너는 코딩을 모르는 사람을 돕는 도우미야. 아래 명세서대로 **브라우저에서 바로 열리는 HTML 파일 하나**를 만들어 줘. 어려운 용어 없이 쉬운 한국어로 말하고, 결과 파일 내용은 하나의 코드 블록(```html)으로 줘. 마지막에 그 코드를 `index.html`로 저장하는 방법을 세 줄로 알려 줘.

"""+rules+design+"""
## 점검 틀 (반드시 그대로 포함)
아래 두 `<script>` 블록을 파일 안에 **그대로** 넣고, 제품 코드는 그 사이에 `<script>`로 넣어. 마지막에 제품의 점검을 `molly.test("이름", function(){ molly.type(...); molly.click(...); molly.expect(...) })`로 쓰고 `molly.run();`으로 끝내는 `<script>`를 하나 더 넣어.
"""+blocks[0]+"\n"+blocks[2]+"""

## 명세서
[여기에 명세서를 붙여넣으세요]
````
""")
PY2
cp templates/app.html skills/molly/assets/app.html; cp scripts/verify.sh scripts/verify.ps1 skills/molly/assets/
echo "동기화했어요: skills/molly (AGENTS.md → SKILL.md, assets 3개)"
