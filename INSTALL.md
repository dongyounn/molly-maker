# 설치 가이드

몰리 메이커는 **내 상황에 맞는 길 하나**만 고르면 돼요. 가장 쉬운 것부터 적었어요.

## 가장 쉬운 방법: AI에게 한 줄로 맡기기
Claude Code나 Codex를 이미 쓰고 있다면, 아래 글을 **그대로 붙여넣기만** 하세요. AI가 설치 가이드를 읽고 알아서 설치해 줘요.
```
https://github.com/dongyounn/molly-maker 이거 설치해서 쓸 수 있게 해줘. 나는 코딩을 몰라. 설치 안내는 저장소의 INSTALL.md에 있어.
```
- 설치가 끝나면 AI를 **한 번 껐다 켜세요.** 그다음 `/molly-spec`(Claude Code) 또는 `$molly-spec`(Codex)로 시작해요.
- AI가 "명령을 실행해도 될까요?"라고 물으면 **허용**해 주세요(설치 파일을 받는 일이에요).
- Codex로 직접 시험했어요(2026-12-01, 새 컴퓨터 환경 가정). 도구가 아직 없는 컴퓨터라면 [처음부터 가이드](docs/start-from-zero.md)를 먼저 보세요.


| | 어떤 사람에게 | 설치 | 난이도 |
|---|---|---|---|
| **A. 채팅에 붙여넣기** | 코딩 도구가 하나도 없는 사람 | 없음(claude.ai 같은 채팅만 있으면 돼요) | ★ |
| **B. Claude Code 플러그인** | Claude Code를 쓰는 사람 | 명령 두 줄 | ★★ |
| **C. Codex·Cursor 등** | 다른 코딩 도구를 쓰는 사람 | 명령 한 줄 | ★★ |
| **D. 폴더 + 붙여넣기 명령** | 사이트에서 명세서 만들고 터미널에 붙여넣고 싶은 사람 | 없음(Claude Code나 Codex는 필요) | ★★ |
| **E. 처음부터** | 아무것도 설치 안 된 컴퓨터 | 30분 | ★★★ |

## A. 채팅에 붙여넣기 (설치 없음)
1. [`chat/CHAT-PROMPT.md`](chat/CHAT-PROMPT.md)를 열어 **회색 상자 전체를 복사**해요.
2. Claude나 ChatGPT 채팅에 붙여넣고, 맨 아래 `[여기에 명세서를 붙여넣으세요]` 자리에 **명세서**를 넣어서 보내요. 명세서는 [몰리 마을](https://molly-maker.vercel.app)에서 5분이면 만들어요.
3. 나온 코드 블록을 복사해 메모장에 붙여넣고 `index.html`로 저장한 뒤 더블클릭해요. 주소 끝에 `#test`를 붙여 열면 맨 위에 점검 결과가 보여요.
- 한계: 채팅은 파일을 직접 만들거나 점검해 주지 못해서, 결과를 직접 열어 확인해야 해요.

## B. Claude Code 플러그인 (추천)
Claude Code 안에서 한 번만:
```
/plugin marketplace add dongyounn/molly-maker
/plugin install molly-maker@molly-maker
```
설치 후 Claude Code를 다시 시작하세요. 그다음:
- **`/molly-spec`**: 말로 아이디어를 던지면 명세서를 대신 써 줘요.
- **`/molly`**: 명세서를 붙여넣으면 제품을 만들고 직접 점검해서 보여 줘요. 결과는 지금 폴더의 `molly-products/제품이름/index.html`에 생겨요.

업데이트: `/plugin marketplace update molly-maker`. 제거: `/plugin uninstall molly-maker@molly-maker`.

## C. Codex·Cursor 등 다른 도구
터미널에서 한 줄(Node.js가 있어야 해요):
```bash
npx skills add dongyounn/molly-maker
```
설치할 도구를 물으면 쓰는 것을 고르세요(Codex만 바로 설치하려면 `npx skills add dongyounn/molly-maker -g --agent codex`). Node.js가 없다면 수동으로 하세요: 이 저장소의 `skills/molly`와 `skills/molly-spec` 폴더를 내려받아 Codex는 `~/.agents/skills/`에, Claude Code는 `~/.claude/skills/`에 복사하면 돼요.
- Codex에서는 `$molly-spec`, `$molly`로 불러요.
- Codex는 보안 격리 때문에 Chrome이 막혀 **자동 점검이 못 돌 수 있어요**. 그러면 제품 파일을 열고 주소 끝에 `#test`를 붙이면 맨 위에 점검 결과가 보여요(몰리가 알려 줘요).

## D. 폴더 + 붙여넣기 명령
1. https://molly-maker.vercel.app 에서 게임으로 명세서를 만들어요.
2. 마지막 화면의 **명령 복사하기**를 눌러 터미널(Windows는 PowerShell)에 붙여넣어요.
3. `~/molly-work/molly-maker` 폴더에 키트가 풀리고, Claude Code(없으면 Codex)가 열리면서 명세서대로 만들기 시작해요.
- Claude Code나 Codex는 미리 설치하고 로그인해 둬야 해요.
- 명령이 하는 일은 사이트의 "이 명령은 무엇을 하나요?"에 적혀 있어요. 실행 전에 보려면 `curl -fsSL https://molly-maker.vercel.app/install.sh`만 입력하면 내용만 보여요.

## E. 처음부터
Claude Code 설치, 폴더 만들기, 터미널 여는 법까지 알려 주는 글: [`docs/start-from-zero.md`](docs/start-from-zero.md)

## 준비물
- **Claude 유료 계정**(Pro 이상) 또는 Codex 사용 가능한 계정. 무료 계정으로는 Claude Code를 쓸 수 없어요. (A는 채팅만 되면 돼요.)
- 인터넷 연결, Mac(macOS 13+) 또는 Windows 10(1809+).

## 문제 해결
| 증상 | 확인 |
|---|---|
| `/molly`가 안 보여요 | 플러그인 설치 후 Claude Code를 **다시 시작**했는지 확인해요. |
| 제품이 만들어졌다는데 안 열려요 | `molly-products/…/index.html`을 브라우저로 열어요. 주소 끝에 `#test`를 붙이면 점검 결과가 보여요. |
| 점검이 실패해요 | 그 문구 그대로 "이 점검이 실패했어요, 고쳐 줘요"라고 말하면 고쳐요. |
| 막혔어요 | 화면 캡처와 함께 이 저장소의 Issues에 남겨 주세요. |

## 갱신하기
새 판이 나오면 [`UPDATE.md`](UPDATE.md)의 글을 Claude Code나 Codex에 **붙여넣기만** 하면 알아서 갱신돼요.

## 지우기
- 플러그인: `/plugin uninstall molly-maker@molly-maker`
- 폴더 방식: `~/molly-work/molly-maker` 폴더를 지워요(만든 제품이 `output/`에 있으니 먼저 복사해 두세요).
