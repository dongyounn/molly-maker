#!/usr/bin/env bash
# 배포할 사이트 폴더(site/)를 만든다: 명세 만들기 페이지, 설치 스크립트 2개, 키트 압축 파일.
# 사용: scripts/build-site.sh   → site/ (이 폴더를 그대로 정적 호스팅에 올리면 된다)
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf site; mkdir -p site
cp site-src/index.html site-src/service.html site-src/install.sh site-src/install.ps1 site/
cp -R site-src/examples site/examples
zip -qr site/kit.zip AGENTS.md CLAUDE.md README.md NOTICE.md .claude .agents INSTALL.md UPDATE.md CHANGELOG.md LICENSE chat docs scripts templates examples -x '*.DS_Store'
cat > site/_headers <<'H'
/*
  Cache-Control: no-cache
/install.sh
  Content-Type: text/plain; charset=utf-8
/install.ps1
  Content-Type: text/plain; charset=utf-8
H
cat > site/vercel.json <<'V'
{
  "cleanUrls": false,
  "headers": [
    { "source": "/(.*)", "headers": [ { "key": "Cache-Control", "value": "no-cache" }, { "key": "X-Content-Type-Options", "value": "nosniff" } ] },
    { "source": "/install.sh", "headers": [ { "key": "Content-Type", "value": "text/plain; charset=utf-8" } ] },
    { "source": "/install.ps1", "headers": [ { "key": "Content-Type", "value": "text/plain; charset=utf-8" } ] },
    { "source": "/kit.zip", "headers": [ { "key": "Content-Type", "value": "application/zip" } ] }
  ]
}
V
echo "만들었어요: site/ ($(ls site | tr '\n' ' '), kit.zip $(wc -c < site/kit.zip | tr -d ' ') 바이트)"
