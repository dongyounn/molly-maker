#!/usr/bin/env bash
# 사이트를 Vercel 운영(production)에 올린다. 사용: scripts/deploy-vercel.sh   (vercel CLI 로그인 필요, 공개 배포라 사용자 승인 뒤에만)
set -euo pipefail
cd "$(dirname "$0")/.."
bash scripts/check-plugin-version.sh || { echo "배포를 멈췄어요: 버전을 올린 뒤 커밋하고 다시 실행해 주세요."; exit 1; }
bash scripts/build-site.sh >/dev/null
T="$(mktemp -d)/molly-maker"; mkdir -p "$T"; cp -R site/. "$T"
cd "$T"
vercel link --yes --project molly-maker >/dev/null 2>&1 || vercel link --yes --project molly-maker
vercel deploy --prod --yes 2>&1 | tee "$T/../deploy.log" | tail -15
