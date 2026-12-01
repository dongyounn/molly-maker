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
cp templates/app.html skills/molly/assets/app.html; cp scripts/verify.sh scripts/verify.ps1 skills/molly/assets/
echo "동기화했어요: skills/molly (AGENTS.md → SKILL.md, assets 3개)"
