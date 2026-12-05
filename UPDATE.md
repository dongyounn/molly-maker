# 갱신하기

## 0.7.0 업데이트 안내 (2026-12-05)
**뭐가 달라졌나요?**
- 이제 만들어지는 화면은 **항상** "AI가 만든 티"를 뺀 모습으로 나와요. 따로 부탁하지 않아도 돼요.
- 만들기 전에 "누구를 위한 어떤 느낌의 화면인지" 한 줄을 정하고, 이모지 장식·느낌표 남발·번쩍이는 그림자·보라 그라데이션이 있으면 자동 점검이 실패해서 AI가 다시 고쳐요.
- 예시 6개도 새 기준으로 바꿨어요.

**어떻게 업데이트하나요?** 기존 방법 그대로예요(아래 업데이트 문구를 대화창에 붙여 넣으면 돼요).
**쓰는 법은요?** 달라진 건 없어요. 명세서를 붙여 넣으면 돼요.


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
