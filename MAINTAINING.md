# 운영자 가이드: 고치고, 올리고, 되돌리기

배포된 곳은 둘이에요. **① 사이트**(https://molly-maker.vercel.app: 게임, 서비스 페이지, 예시, 설치 스크립트, 키트 압축 파일), **② GitHub 공개 저장소**(플러그인·스킬 설치의 원본).

## 어디가 원본인가요
| 고칠 것 | 원본 파일 | 고친 뒤 꼭 할 것 |
|---|---|---|
| AI 지침(말투, 제품 규칙, 디자인 규칙) | `AGENTS.md` | `bash scripts/sync-skills.sh` (`skills/molly`, 채팅용 `chat/CHAT-PROMPT.md` 자동 생성) |
| 제품 틀(점검, 테마, 배지) | `templates/app.html` | 위와 같음 (`skills/molly/assets`로 복사) |
| 명세 만들기 게임 | `site-src/index.html` | 사이트 배포 |
| 서비스 페이지 | `site-src/service.html` | 사이트 배포 |
| 설치 스크립트 | `site-src/install.sh`, `install.ps1` | 사이트 배포 |
| 예시 제품 6개 | `site-src/examples/*/index.html` | 사이트 배포 |
| 설치 가이드 | `INSTALL.md`, `README.md` | push (사이트 키트에도 들어가므로 배포) |
- `skills/molly/SKILL.md`, `chat/CHAT-PROMPT.md`, `skills/molly/assets/*`는 **직접 고치지 마세요.** 동기화 스크립트가 덮어써요. 어긋났는지는 `bash scripts/sync-skills.sh --check`.
- `site/`는 빌드 결과물이에요(저장소에 안 들어가요).

## 고치는 순서 (매번 같아요)
1. 원본 파일을 고쳐요.
2. `bash scripts/sync-skills.sh`
3. 시험: `bash tests/site-test.sh` → **실패 0**이어야 해요(페이지 자동 점검, 예시 6개 점검, 설치 명령 시험, 개인정보 검사 포함).
4. 지침이나 제품 틀을 바꿨다면 실제 AI로도 확인해요(구독 한도를 써요, 하나씩):
   `tests/e2e.sh claude examples/specs/01-salary-calculator.md` 와 `tests/e2e.sh codex examples/specs/01-salary-calculator.md`
5. **플러그인 사용자에게 보여야 하는 변경**이면 `.claude-plugin/plugin.json`의 `version`을 올려요(예: 0.1.0 → 0.1.1). **꼭 올려야 해요.** 안 올리면 이미 설치한 사람이 "이미 최신"이라는 답만 받고 새 판을 못 받아요(2026-12-02 시험으로 확인). `scripts/deploy-vercel.sh`가 이걸 확인하고, 안 올렸으면 배포를 멈춰요(`scripts/check-plugin-version.sh`).
6. 커밋하고 push: `git add -A && git commit -m "…" && git push origin master`
7. **사이트 배포(공개돼요)**: `scripts/deploy-vercel.sh` → 끝에 `Production URL: https://molly-maker.vercel.app`이 나오면 성공.
8. 확인(캐시 때문에 처음엔 옛 화면이 보일 수 있어요. 주소 뒤에 `?v=아무숫자`를 붙여 보세요):
   - `curl -s -o /dev/null -w '%{http_code}\n' https://molly-maker.vercel.app/` → 200
   - 공개 주소 뒤에 `#test`를 붙여 열기 → 맨 위에 초록색 통과 띠
   - 예시 하나 열어 맨 아래 `built by molly-maker` 배지 확인

## 되돌리기
- **사이트**: `vercel list molly-maker`로 이전 배포 주소를 찾아서 `vercel rollback <그 주소>`.
- **저장소**: `git revert <커밋>` 후 push, 그다음 다시 배포.

## 받은 사람은 어떻게 갱신하나요
**붙여넣기 한 번으로 갱신되는 글**이 [`UPDATE.md`](UPDATE.md)에 있어요(사용자에게 이 글만 보내면 돼요).

| 설치 방식 | 갱신 방법 |
|---|---|
| Claude Code 플러그인 | `/plugin marketplace update molly-maker` → `/plugin update molly-maker@molly-maker` → Claude Code 다시 시작 |
| `npx skills add` (Codex 등) | `npx skills add dongyounn/molly-maker -g -y` 를 다시 실행(최신으로 덮어쓰고 다른 스킬은 그대로예요. `npx skills update`는 이 저장소처럼 GitHub 주소로 설치했을 때만 자동으로 되고, 로컬 경로로 설치하면 못 해요) |
| 폴더 방식(붙여넣기 명령) | 사이트에서 명령을 다시 복사해 실행하면 키트 파일이 새 판으로 덮어써져요. 만든 제품이 있는 `output/`은 그대로 남아요 |
| 채팅 프롬프트 | `chat/CHAT-PROMPT.md`를 새로 복사 |

## 자주 하는 변경
- **문의 채널 넣기**: `site-src/service.html` 아래쪽 `const CONTACT = { label: "", url: "" };`에 문구와 주소(오픈채팅 링크나 `mailto:`)를 넣고 배포해요.
- **가격 바꾸기**: `site-src/service.html`의 가격 표.
- **예시 제품 추가**: 명세서를 `examples/gallery/`에 쓰고 `tests/e2e.sh claude <명세서>`로 만든 뒤 결과를 `site-src/examples/<이름>/index.html`로 복사, `service.html`에 카드 추가.

## 주의
- **배포하면 바로 공개**예요. 개인 정보, 비밀, 개인 폴더 경로가 들어가지 않았는지 `tests/site-test.sh`의 개인정보 검사가 확인하지만, 새 문구를 쓸 때는 직접도 봐 주세요.
- 설치 명령(`curl … | bash`)은 신뢰가 핵심이에요. `install.sh`를 고칠 때는 하는 일을 늘리지 말고, 바꿨다면 사이트의 "이 명령은 무엇을 하나요?" 설명도 같이 고쳐요.
- Claude Code·Codex의 공식 설치 명령과 플러그인·스킬 명령은 바뀔 수 있어요. 한 달에 한 번 `INSTALL.md`의 명령을 새 환경에서 다시 돌려 확인해요.

## 보안 검사 결과(skills.sh) 보기
- `npx skills add`로 설치하면 Gen·Socket·Snyk 보안 평가가 나와요. 자세한 내용: https://skills.sh/dongyounn/molly-maker (스킬별로 `…/molly/security/snyk`).
- **2026-12-02**: Snyk이 `molly`에 E004("프롬프트 주입 의심", 설명상 중간 0.30인데 등급 Critical)를 냈어요. 이유는 **모든 제품 맨 아래에 홍보 링크(배지)가 의무로 들어가고 사용자가 끌 수 없다**는 점이었어요. 그래서 배지를 **기본으로 넣되 사용자에게 알리고, "배지 빼 줘"라고 하면 반드시 빼게** 바꿨어요(`AGENTS.md` 규칙, 점검은 `<html data-mark="off">`면 통과). 새 문구로 다시 검사됐는지는 위 주소에서 분석 시각을 확인하세요. 여전히 Critical이면 다음 선택지가 있어요: ① 스킬 지침에서 배지를 아예 빼고 키트·사이트 예시에만 넣기 ② 배지를 사용자가 켜야 들어가는 옵션(opt-in)으로 바꾸기.
- 스킬 지침을 고칠 때는 "숨은 홍보, 사용자가 끌 수 없는 동작, 외부로 보내는 동작"이 들어가지 않았는지 이 평가로도 확인해요.
