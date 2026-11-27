#!/usr/bin/env bash
# 몰리 메이커 설치·실행. 사이트에서 복사한 명령이 이 파일을 받아 실행한다.
# 하는 일: ① ~/molly-work/molly-maker 폴더에 키트를 받아 풀기 ② 명세서를 파일로 저장 ③ Claude Code(없으면 Codex)를 그 폴더에서 열고 명세서를 넘기기
# 환경변수: MOLLY_BASE(사이트 주소), MOLLY_SPEC(명세서, base64), MOLLY_TOOL(claude|codex), MOLLY_DIR(설치 폴더), MOLLY_NO_LAUNCH=1(실행은 안 함)
set -u
BASE="${MOLLY_BASE:-}"; SPEC_B64="${MOLLY_SPEC:-}"
[ -n "$BASE" ] || { echo "사이트 주소(MOLLY_BASE)가 없어요. 사이트에서 복사한 명령을 그대로 붙여넣어 주세요."; exit 1; }
ROOT="${MOLLY_DIR:-$HOME/molly-work}"; DEST="$ROOT/molly-maker"
say() { printf '%s\n' "$*"; }
say "몰리 메이커를 준비할게요."
command -v curl >/dev/null 2>&1 || { say "curl 이 없어요. 이 컴퓨터에서는 이 방법을 쓸 수 없어요."; exit 1; }
command -v unzip >/dev/null 2>&1 || { say "unzip 이 없어요. 설치 후 다시 시도해 주세요."; exit 1; }
mkdir -p "$DEST" || { say "폴더를 만들 수 없어요: $DEST"; exit 1; }
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
say "① 키트를 받는 중... ($BASE/kit.zip)"
curl -fsSL "$BASE/kit.zip" -o "$TMP/kit.zip" || { say "키트를 받지 못했어요. 인터넷 연결과 사이트 주소를 확인해 주세요."; exit 1; }
unzip -oq "$TMP/kit.zip" -d "$DEST" || { say "압축을 풀지 못했어요."; exit 1; }
say "   → $DEST (만든 제품은 output 폴더에 남아 있어요)"
mkdir -p "$DEST/specs" "$DEST/output"
if [ -n "$SPEC_B64" ]; then
  F="$DEST/specs/spec-$(date +%Y%m%d-%H%M%S).md"
  { printf '%s' "$SPEC_B64" | base64 -d 2>/dev/null || printf '%s' "$SPEC_B64" | base64 -D; } > "$F" 2>/dev/null
  [ -s "$F" ] || { say "명세서를 읽지 못했어요. 사이트에서 명령을 다시 복사해 주세요."; exit 1; }
  say "② 명세서를 저장했어요: $F"
else
  F=""; say "② 명세서가 없어서 키트만 준비했어요."
fi
TOOL="${MOLLY_TOOL:-}"
if [ -z "$TOOL" ]; then if command -v claude >/dev/null 2>&1; then TOOL=claude; elif command -v codex >/dev/null 2>&1; then TOOL=codex; fi; fi
if [ -z "$TOOL" ]; then
  say ""; say "Claude Code 도 Codex 도 아직 없어요. 먼저 Claude Code 를 설치하고 로그인해 주세요:"
  say "   curl -fsSL https://claude.ai/install.sh | bash"; say "   (설치 후 터미널을 닫고 다시 열어 claude 를 한 번 실행해 로그인)"
  say "그다음 아래 두 줄을 실행하면 이어서 만들어져요:"; say "   cd \"$DEST\""; [ -n "$F" ] && say "   claude \"\$(cat '$F')\""
  exit 0
fi
[ "${MOLLY_NO_LAUNCH:-}" = 1 ] && { say "(실행은 건너뜀: MOLLY_NO_LAUNCH=1)"; exit 0; }
say "③ $TOOL 을 열어요. 폴더를 믿을지 물으면 '예'를 고르세요."
cd "$DEST" || exit 1
if [ -r /dev/tty ]; then { exec </dev/tty; } 2>/dev/null || true; fi
if [ -n "$F" ]; then exec "$TOOL" "$(cat "$F")"; else exec "$TOOL"; fi
