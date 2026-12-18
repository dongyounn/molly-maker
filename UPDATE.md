# 갱신하기

## 업데이트 안내 (2026-12-10 기준)
**뭐가 달라졌나요?**
- 만들어지는 화면이 항상 "AI가 만든 티"를 뺀 모습으로 나와요(디자인 방향 한 줄 필수, 이모지 장식·번쩍이는 그림자 등은 자동 점검에서 실패).
- 맨 아래에 곰돌이 로고의 `built by molly-maker` 표시가 들어가요. 링크는 없고, "배지 빼 줘"라고 직접 말하기 전에는 항상 들어가요.
- 예시 6개도 새 모습으로 바뀌었어요.

**쓰는 법은요?** 달라진 건 없어요. 명세서를 붙여 넣으면 돼요. 아래에서 **쓰는 도구에 맞는 문구 하나만** 복사해 붙여 넣으세요.

### Claude Code 전용
```
몰리 메이커를 최신 버전으로 갱신해 줘. 나는 코딩을 몰라서 알아서 해 줘.

1. 터미널에서 `claude plugin marketplace update molly-maker` 를 실행하고, 이어서 `claude plugin update molly-maker@molly-maker` 를 실행해.
2. 내 컴퓨터에 ~/molly-work/molly-maker 폴더가 있다면 https://molly-maker.vercel.app/kit.zip 을 받아 그 폴더에 풀어서 덮어써. 그 안의 output 폴더(내가 만든 제품)와 specs 폴더는 절대 지우거나 건드리지 마.

(윈도우에서 PowerShell이 `claude`나 `npx` 실행을 막으면 `cmd /c claude ...`, `cmd /c npx ...`처럼 cmd로 실행해. 폴더 경로는 그 컴퓨터 방식으로 바꿔서 해.)

끝나면 쉬운 말로 알려 줘: 지금 설치된 버전 번호(몇 번인지만 알려 줘), 그리고 내가 Claude Code를 껐다 켜야 하는지. 막히면 https://github.com/dongyounn/molly-maker/blob/master/INSTALL.md 를 읽고 이어서 해 줘.
```

### Codex 전용
```
몰리 메이커를 최신 버전으로 갱신해 줘. 나는 코딩을 몰라서 알아서 해 줘.

1. 터미널에서 `npx skills add dongyounn/molly-maker -g -y --agent codex` 를 실행해(같은 명령이 최신 판으로 덮어써 줘. 내가 설치한 다른 스킬은 건드리지 마).
2. 내 컴퓨터에 ~/molly-work/molly-maker 폴더가 있다면 https://molly-maker.vercel.app/kit.zip 을 받아 그 폴더에 풀어서 덮어써. 그 안의 output 폴더(내가 만든 제품)와 specs 폴더는 절대 지우거나 건드리지 마.

(윈도우에서 PowerShell이 `npx` 실행을 막으면 `cmd /c npx ...`처럼 cmd로 실행해. 폴더 경로는 그 컴퓨터 방식으로 바꿔서 해.)

끝나면 쉬운 말로 알려 줘: 무엇이 갱신됐는지, 그리고 내가 Codex를 껐다 켜야 하는지. 막히면 https://github.com/dongyounn/molly-maker/blob/master/INSTALL.md 를 읽고 이어서 해 줘.
```

- 갱신이 끝나면 AI가 알려 주는 대로 **도구를 껐다 켜세요**(새 스킬은 다시 시작해야 적용돼요).
- AI가 "명령을 실행해도 될까요?"라고 물으면 **허용**해 주세요(설치 파일을 받는 일이에요).
- 이미 최신이면 "이미 최신이에요"라고 알려 줘요.

## (두 도구를 다 쓰거나 잘 모르겠다면) 통합 문구
이미 몰리 메이커를 설치했다면, 아래 **회색 상자 전체를 복사해서 Claude Code나 Codex에 붙여넣기만** 하세요. AI가 쓰는 도구에 맞게 알아서 갱신해 줘요.

```
몰리 메이커를 최신 버전으로 갱신해 줘. 나는 코딩을 몰라서, 내가 쓰는 도구에 맞게 알아서 해 줘.

- Claude Code라면: 터미널에서 `claude plugin marketplace update molly-maker` 를 실행하고, 이어서 `claude plugin update molly-maker@molly-maker` 를 실행해.
- Codex나 다른 도구라면: `npx skills add dongyounn/molly-maker -g -y` 를 다시 실행해(같은 명령이 최신 판으로 덮어써 줘. 내가 만든 다른 스킬은 건드리지 마). Codex만 쓰면 뒤에 `--agent codex` 를 붙여.
- 내 컴퓨터에 ~/molly-work/molly-maker 폴더가 있다면: https://molly-maker.vercel.app/kit.zip 을 받아서 그 폴더에 풀어서 덮어써. 그 안의 output 폴더(내가 만든 제품)와 specs 폴더는 절대 지우거나 건드리지 마.

끝나면 쉬운 말로 알려 줘: 무엇이 갱신됐는지, 새 버전 번호(알 수 있으면), 그리고 내가 도구를 껐다 켜야 하는지. 막히면 https://github.com/dongyounn/molly-maker/blob/master/INSTALL.md 를 읽고 이어서 해 줘.
```

- 갱신이 끝나면 AI가 알려 주는 대로 **도구를 껐다 켜세요**(새 스킬은 다시 시작해야 적용돼요).
- AI가 "명령을 실행해도 될까요?"라고 물으면 **허용**해 주세요(설치 파일을 받는 일이에요).
- 이미 최신이면 "이미 최신이에요"라고 알려 줘요.

## 직접 하고 싶다면
| 설치 방식 | 갱신 명령 |
|---|---|
| Claude Code 플러그인 | `claude plugin marketplace update molly-maker` → `claude plugin update molly-maker@molly-maker` (Claude Code 안에서는 `/plugin marketplace update molly-maker`) |
| Codex 등 (`npx skills add`로 설치) | `npx skills add dongyounn/molly-maker -g -y` 를 다시 실행 |
| 폴더 방식 | 사이트에서 명령을 다시 복사해 실행 |
| 채팅 프롬프트 | `chat/CHAT-PROMPT.md`를 새로 복사 |
