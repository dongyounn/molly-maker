#!/usr/bin/env bash
# 플러그인 사용자에게 가는 파일(skills, AGENTS.md, templates, chat)을 고친 뒤 plugin.json 의 version 을 올렸는지 확인한다.
# 버전을 안 올리면 이미 설치한 사람은 새 판을 못 받는다(2026-12-02 시험으로 확인). 사용: scripts/check-plugin-version.sh (실패하면 종료 코드 1)
set -u
cd "$(dirname "$0")/.."
if ! git diff --quiet HEAD -- skills AGENTS.md templates chat .claude-plugin 2>/dev/null; then echo "경고: 커밋하지 않은 변경이 있어요. 커밋한 뒤 다시 확인해 주세요."; fi
S="$(git log -1 --format=%H -- skills AGENTS.md templates chat)"; P="$(git log -1 --format=%H -- .claude-plugin/plugin.json)"
if [ -z "$S" ] || [ -z "$P" ]; then echo "확인할 기록이 없어요"; exit 0; fi
if git merge-base --is-ancestor "$S" "$P"; then echo "OK: 플러그인 버전($(python3 -c "import json;print(json.load(open('.claude-plugin/plugin.json'))['version'])"))이 마지막 스킬 변경 뒤에 올랐어요"; exit 0; fi
echo "FAIL: 스킬·지침·틀을 고친 뒤 .claude-plugin/plugin.json 의 version 을 올리지 않았어요. 올리지 않으면 이미 설치한 사람이 새 판을 못 받아요."; exit 1
