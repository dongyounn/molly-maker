#!/usr/bin/env bash
# 인수 시험: 명세서를 실제 Claude Code / Codex 에 붙여넣어 제품이 나오고 자동 점검을 통과하는지 본다.
# 사용: tests/e2e.sh <claude|codex> examples/specs/01-....md   (구독 한도를 쓴다. 한 번에 하나씩)
set -u
TOOL="${1:-}"; SPEC="${2:-}"; HERE="$(cd "$(dirname "$0")/.." && pwd)"
[ -f "$SPEC" ] && case "$TOOL" in claude|codex) ;; *) false ;; esac || { echo "사용: tests/e2e.sh <claude|codex> <명세서.md>"; exit 2; }
W="$(mktemp -d)/kit"; mkdir -p "$W"
( cd "$HERE" && tar cf - --exclude=./output --exclude=./tests --exclude=./.git . ) | ( cd "$W" && tar xf - ); mkdir -p "$W/output"
cd "$W"; START=$(date +%s)
PROMPT="$(cat "$HERE/$SPEC" 2>/dev/null || cat "$SPEC")"
case "$TOOL" in
  claude) echo "주의: Claude Code 는 내 컴퓨터의 전역 지침·스킬이 섞입니다. 격리된 결과는 깨끗한 컴퓨터(예: 윈도우 서버)에서 따로 확인하세요."
          claude -p "$PROMPT" --model sonnet --allowedTools "Read,Write,Edit,Bash,Glob,Grep" --output-format text > "$W/agent.log" 2>&1 ;;
  codex)  # 내 개인 스킬·지침이 섞이지 않게 홈 폴더를 비운다(로그인 정보만 임시로 복사했다가 지운다)
          ISO="$(mktemp -d)"; mkdir -p "$ISO/.codex"; cp "$HOME/.codex/auth.json" "$ISO/.codex/auth.json"; chmod 600 "$ISO/.codex/auth.json"
          HOME="$ISO" CODEX_HOME="$ISO/.codex" codex exec --skip-git-repo-check --sandbox workspace-write "$PROMPT" > "$W/agent.log" 2>&1; rm -rf "$ISO" ;;
esac
echo "에이전트 종료 코드 $? , $(( $(date +%s) - START ))초, 작업 폴더 $W"
P="$(ls -d "$W"/output/*/ 2>/dev/null | head -1)"
[ -n "$P" ] && [ -f "${P}index.html" ] || { echo "FAIL: 제품(output/<이름>/index.html)이 만들어지지 않았어요"; tail -15 "$W/agent.log"; exit 1; }
[ -n "${E2E_KEEP:-}" ] && { mkdir -p "$E2E_KEEP" && cp -R "${P%/}/." "$E2E_KEEP/"; }
echo "제품: ${P}index.html ($(wc -c < "${P}index.html") 바이트)"
bash "$W/scripts/verify.sh" "$P"; R=$?
echo "--- 에이전트 보고(앞 30줄) ---"; head -30 "$W/agent.log"
exit $R
