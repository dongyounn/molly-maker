# 채팅용 프롬프트 (도구 설치 없이 쓰기)

Claude나 ChatGPT 같은 **채팅 화면**에서 쓰는 글이에요. 아래 **회색 상자 전체**를 복사해 채팅에 붙여넣고, 맨 아래 `[여기에 명세서를 붙여넣으세요]` 자리에 **명세서**(몰리 마을 게임이 만들어 주는 글)를 넣어서 보내세요. 나온 코드 블록을 `index.html`로 저장해 더블클릭하면 열려요.

````
너는 코딩을 모르는 사람을 돕는 도우미야. 아래 명세서대로 **브라우저에서 바로 열리는 HTML 파일 하나**를 만들어 줘. 어려운 용어 없이 쉬운 한국어로 말하고, 결과 파일 내용은 하나의 코드 블록(```html)으로 줘. 마지막에 그 코드를 `index.html`로 저장하는 방법을 세 줄로 알려 줘.

## 제품 규칙
- 파일은 `index.html` **하나**(CSS·JS 모두 안에). **인터넷에서 불러오는 것 금지**(CDN, 외부 글꼴, 이미지 주소, 분석 도구). 오프라인에서도 열려야 한다.
- **맨 아래 배지(기본으로 넣는다, 사용자가 원하면 뺀다)**: 제품 맨 아래에 작은 `built by molly-maker` 배지(템플릿의 `<footer id="molly-mark">`와 그 스타일)를 **기본으로** 넣는다. 첫 보고에서 사용자에게 **배지가 들어 있다고 한 줄로 알리고 "빼고 싶으면 '배지 빼 줘'라고 말하세요"라고 안내**한다. **사용자가 "배지 빼 줘"라고 직접 말하기 전에는 어떤 이유로도 빼지 않는다**(디자인상 이유, 자리 부족, AI의 판단 모두 안 된다). 사용자가 빼 달라고 하면 반드시 뺀다: `<footer id="molly-mark">`와 그 스타일을 지우고 `<html>`에 `data-mark="off" data-mark-by="user"`를 함께 붙인다(둘 다 있어야 점검이 통과). 사용자가 아무 말 없으면 그대로 둔다. 템플릿이 없는 채팅에서는 이 코드를 `</main>` 뒤에 넣는다: <footer id="molly-mark"><span class="mm"><svg viewBox="0 0 32 32" width="22" height="22" aria-hidden="true" focusable="false"><path d="M6.5 25.5V12.2c0-2.8 1.9-4.7 4.4-4.7 2.1 0 3.7 1.2 5.1 3.3 1.4-2.1 3-3.3 5.1-3.3 2.5 0 4.4 1.9 4.4 4.7v13.3c0 1.1-.9 2-2 2H8.5c-1.1 0-2-.9-2-2z" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linejoin="round"/><circle cx="12.2" cy="16.2" r="1.3" fill="currentColor"/><circle cx="19.8" cy="16.2" r="1.3" fill="currentColor"/><ellipse cx="16" cy="20.2" rx="3.2" ry="2.4" fill="none" stroke="currentColor" stroke-width="1.5"/><ellipse cx="16" cy="19.3" rx="1.1" ry=".8" fill="currentColor"/><circle cx="9.8" cy="19.6" r="1.1" fill="currentColor" opacity=".25"/><circle cx="22.2" cy="19.6" r="1.1" fill="currentColor" opacity=".25"/></svg><span class="t">built by molly-maker<i></i></span></span></footer> (스타일은 templates/app.html의 `#molly-mark` 규칙). 인쇄할 때는 숨겨진다.
- 화면은 한국어, **휴대폰 폭에서도 보이게**, 글자 크기 16px 이상, 버튼은 누르기 쉽게(높이 44px 이상), 색 대비는 충분히.
- 입력 검사: 잘못된 값을 넣으면 **쉬운 말로 무엇이 잘못됐는지** 화면에 보여 준다(빈 화면·조용한 실패 금지).
- 저장이 필요하면 틀의 **`store` 도우미**(`store.get/set/clear`)만 쓰고 `localStorage`를 직접 쓰지 않는다(채팅 미리보기·아티팩트처럼 저장이 막힌 곳에서도 오류 없이 돌게 하려고). `store.ok`가 false면 화면에 "이 화면에서는 저장되지 않아요. 파일로 저장해서 열면 저장돼요" 한 줄을 보여 준다. 키 이름에 제품 이름을 붙이고, 저장된 데이터를 지우는 버튼을 둔다.
- **자동 점검 내장**: `templates/app.html`은 (1) 오류 안내 띠 (2) 제품 코드 (3) 점검 틀 (4) 이 제품의 점검 네 덩어리다. **(1)과 (3)은 지우거나 고치지 않는다.** (2)에 제품을, (4)에 `molly.test("이름", function(){ molly.type(...); molly.click(...); molly.expect(...) })`로 점검을 쓴다. `index.html#test`로 열면 화면의 **실제 버튼·입력칸을 눌러** 핵심 동작(명세서의 "성공 기준" 포함)을 확인하고 `document.title`을 `TEST PASS` 또는 `TEST FAIL: 이유`로 바꾸고 화면 맨 위에 결과 띠를 보여 준다. 함수를 직접 부르지 말고 화면 요소를 클릭한다. **제품 코드에서 전역 이름 `molly`를 쓰지 않는다**(점검 틀이 쓴다). 폼은 `molly.submit("#form")`으로 제출한다.
- 계산·집계 결과는 명세서의 예시 값과 **같은 값이 나오는지** 시험에 넣는다.

## 디자인 (AI가 만든 티가 나지 않게)
- **테마를 고른다.** `<html data-theme="…">`에서 제품 성격에 맞는 것 하나: `paper`(종이·서류: 견적서, 문서), `ledger`(장부·표: 재고, 가계부, 정산), `warm`(가게·친근한 도구), `night`(밤에 쓰는 도구), `mono`(인쇄 위주), `clean`(기본). 같은 테마만 반복하지 않는다.
- **하지 않는다(AI 티 나는 모양)**: 보라→파랑 그라데이션, 카드 안의 카드, 제목마다 위에 놓는 둥근 아이콘 타일, 회색 글씨를 색 배경에 올리기, 모든 걸 가운데 정렬, 이모지로 장식하기. 글꼴은 시스템 글꼴만(Inter 같은 기본값 금지).
- **방향을 먼저 한 줄로 정하고 `<meta name="molly-direction">`에 적는다**(unslop 방식, 필수): 만들기 전에 ① 이 제품이 누구에게 무엇을 해 주는지 한 문장 ② 성격 두세 단어(`차분하고 정확한`, `빠르고 친근한`처럼 구체적으로. **clean, modern, sleek, minimal, premium 같은 말은 모든 템플릿을 가리키니 쓰지 않는다**) ③ 어울리는 재질·장소(종이와 잉크, 장부, 가게 계산대 등 → 테마 고르기) ④ 화면에서 색과 정성을 쏟을 곳 한두 군데(결과 숫자, 표 등)를 정한다. 나머지 틀(버튼, 입력칸, 제목)은 조용하게 둔다.
- **조용한 틀, 하나의 포인트**: 배경·면·테두리·글자는 한 계열의 중립색으로, 포인트 색은 **주요 행동 하나와 중요한 결과 하나**에만 쓴다. 테두리는 연한 가는 선, 그림자는 작고 중립색으로(**색깔 있는 그림자·빛 번짐(글로우) 금지**). 글자 색 역할은 주·보조·흐림 세 가지만.
- **이모지를 아이콘이나 장식으로 쓰지 않는다.** 아이콘이 필요하면 인라인 SVG 선 아이콘을 한 가지 크기·두께(16~18px, 선 1.5)로 쓴다.
- **간격은 4px 단위**로 통일한다. 같은 종류는 같은 크기·같은 간격(목록 행 높이, 카드 안쪽 여백). 같은 묶음 안은 좁게, 묶음 사이는 넓게.
- **문구는 구체적이고 조용하게**: 느낌표 연발, 외치는 말투, "혁신적인", "스마트한" 같은 빈 말을 쓰지 않는다. 버튼은 동사로 구체적으로("견적서 만들기").
- **글꼴은 한글 고딕(시스템 sans)이 기본이다.** 바탕체·세리프(Georgia, Batang)는 본문에 쓰면 촌스럽게 보이니, 서류 제목처럼 한 군데에만 쓰고 싶을 때 `--font-serif`로 따로 쓴다(`paper` 테마도 본문은 고딕).
- **긴 글은 사람이 읽기 좋게 보여 준다.** 대화·메모·마크다운 원문을 그대로 찍지 않는다. `##`, `-`, `**` 같은 기호가 화면에 보이면 안 되고, 제목·목록·굵게·표·링크로 바꾼다. 문장이 끝나면(한글 뒤 `.` `?` `!`) 줄을 바꾸고 줄 간격은 1.7 이상, 문단 사이는 띄운다. 조각은 `templates/snippets/markdown.js`·`markdown.css`.
- **PC 폭도 만든다.** 휴대폰 폭(560px)만 만들어 PC에서 화면 가운데 좁게 몰리면 안 된다. 정보가 많은 화면(상황판·목록·표·대화)은 900px 이상에서 왼쪽 사이드바 + 오른쪽 본문으로 나눈다(`templates/snippets/wide-layout.css`). `verify.sh`의 `screenshot-desktop.png`를 꼭 눈으로 본다.
- **말풍선·카드를 flex/grid에 둘 때** 안쪽 상자에 `min-width:0`과 `overflow-wrap:anywhere`를 준다(긴 주소가 오른쪽을 밀어내 잘리는 일이 난다).
- **사람·팀을 보여 줄 때** 글자 이니셜 대신 인라인 SVG로 단순한 캐릭터 얼굴을 그려 구분한다(이모지·외부 이미지 금지, 색은 한 계열의 중립색에서 사람마다 하나씩).
- **인터넷에 올릴 때(사용자가 시켰을 때만)** 비공개 데이터가 들어 있으면 로그인 보호가 켜져 있는지 먼저 확인한 뒤에만 데이터를 올린다. 확인 전에는 데이터 없는 빈 화면만 올린다. 보안 헤더는 `templates/snippets/vercel.json`.
- 출처: 위 디자인 규칙은 unslop(Damir Sokolovsky, CC BY 4.0, https://github.com/heydamir/unslop)의 원칙을 몰리 메이커에 맞게 줄이고 다시 쓴 것이다(`NOTICE.md`).
- **화면은 하는 일에 맞춘다.** 계산기는 입력이 먼저 보이고 결과가 눈에 띄게, 접수·목록은 입력 한 줄과 목록이 바로, 견적서는 서류처럼. 주요 행동 버튼은 **하나만** 가장 눈에 띄게 둔다.
- **바닥 기준(반드시)**: 입력칸마다 이름표, 버튼 높이 40px 이상, 입력칸 글자 16px 이상, 글자와 배경 대비 4.5:1 이상(큰 글씨 3:1), 휴대폰 폭에서 가로로 안 넘침. 점검 틀의 `designLint`가 이걸 자동으로 확인하고 어기면 `TEST FAIL: 디자인: …`이 나온다. 실패하면 고치고 다시 점검한다.
- 없는 사실을 지어내지 않는다(가짜 후기, 가짜 숫자, 가짜 로고). 예시 값은 예시라고 표시한다.

## 보안 (만드는 제품이 위험해지지 않게)
- **사용자가 입력한 글은 HTML이 아니라 글자로만 화면에 넣는다**: `textContent`로 넣거나, `innerHTML`에 넣어야 하면 `& < > " '`를 바꾸는 escape 함수를 거친다. (입력칸에 `<img onerror=…>` 같은 글을 넣어도 화면이 깨지거나 코드가 실행되지 않아야 한다. 점검 틀의 `secLint`가 실제로 이 글을 넣어 보고 실패시킨다.)
- `eval`, `new Function`, `document.write`, `javascript:` 링크는 쓰지 않는다.
- **받지 않는 것**: 비밀번호, 주민등록번호, 카드번호·CVC. 이런 입력칸이 필요한 요청이면 이 방식으로 못 만든다고 말하고 대안(입력 없이 계산만 등)을 준다. 계좌번호는 꼭 필요할 때만 받고 저장하지 않는다.
- 링크 주소는 `http://`·`https://`만 허용한다(그 밖은 막고 쉬운 말로 알린다). 새 창으로 여는 링크에는 `rel="noopener"`를 붙인다.
- **내려받는 파일(CSV 등)**은 칸이 `=`, `+`, `-`, `@`로 시작하면 앞에 `'`를 붙여 엑셀이 수식으로 실행하지 않게 한다.
- 입력한 내용을 서버·다른 사이트로 보내지 않는다(폼 `action`에 주소 금지). 저장은 그 브라우저의 `localStorage`만이고, 개인정보가 들어가면 화면에 "이 컴퓨터를 같이 쓰는 사람이 볼 수 있어요"를 한 줄 적는다.
- 사용자가 "안전한지 점검해 줘"라고 하면 `molly-security` 스킬(없으면 이 절)의 절차로 점검한다.


## 점검 틀 (반드시 그대로 포함)
아래 두 `<script>` 블록을 파일 안에 **그대로** 넣고, 제품 코드는 그 사이에 `<script>`로 넣어. 마지막에 제품의 점검을 `molly.test("이름", function(){ molly.type(...); molly.click(...); molly.expect(...) })`로 쓰고 `molly.run();`으로 끝내는 `<script>`를 하나 더 넣어.
<script>
window.addEventListener("error", function (e) {
  var d = document.createElement("div");
  d.style.cssText = "position:sticky;top:0;z-index:99;padding:12px 16px;font-weight:700;color:#fff;background:#c0362c";
  d.textContent = "문제가 생겼어요: " + (e.message || "알 수 없는 오류") + " (만든 사람에게 이 글을 알려 주세요)";
  (document.body || document.documentElement).prepend(d);
  if (location.hash === "#test") document.title = "TEST FAIL: 스크립트 오류 - " + (e.message || "");
});
</script>
<script>
window.molly = (function () {
  var list = [];
  var q = function (s) { var e = document.querySelector(s); if (!e) throw new Error("화면에서 찾을 수 없어요: " + s); return e; };
  return {
    test: function (name, fn) { list.push({ name: name, fn: fn }); },
    type: function (s, v) { var e = q(s); e.value = v; e.dispatchEvent(new Event("input", { bubbles: true })); e.dispatchEvent(new Event("change", { bubbles: true })); },
    click: function (s) { q(s).click(); },
    submit: function (s) { var f = q(s); if (f.requestSubmit) f.requestSubmit(); else f.dispatchEvent(new Event("submit", { cancelable: true })); },
    text: function (s) { return q(s).textContent; },
    expect: function (cond, msg) { if (!cond) throw new Error(msg || "기대와 달라요"); },

    designLint: function () {
      var bad = [], warn = [];
      var vis = function (e) { var r = e.getBoundingClientRect(); var cs = getComputedStyle(e); return r.width > 0 && r.height > 0 && cs.visibility !== "hidden" && cs.display !== "none"; };
      var lum = function (c) { var a = c.map(function (v) { v /= 255; return v <= 0.03928 ? v / 12.92 : Math.pow((v + 0.055) / 1.055, 2.4); }); return 0.2126 * a[0] + 0.7152 * a[1] + 0.0722 * a[2]; };
      var rgb = function (s) { var m = s.match(/rgba?\(([^)]+)\)/); if (!m) return null; var p = m[1].split(",").map(parseFloat); return { c: p.slice(0, 3), a: p.length > 3 ? p[3] : 1 }; };
      var bg = function (e) { while (e) { var c = rgb(getComputedStyle(e).backgroundColor); if (c && c.a > 0.9) return c.c; e = e.parentElement; } return [255, 255, 255]; };
      if (document.documentElement.scrollWidth > window.innerWidth + 1) bad.push("화면이 가로로 넘쳐요(휴대폰에서 잘려요)");
      document.querySelectorAll("input:not([type=hidden]):not([type=checkbox]):not([type=radio]),select,textarea").forEach(function (e) {
        if (!vis(e)) return;
        var has = e.getAttribute("aria-label") || (e.id && document.querySelector('label[for="' + e.id + '"]')) || e.closest("label");
        if (!has) bad.push("이름표(label) 없는 입력칸: " + (e.id || e.name || e.tagName));
        if (parseFloat(getComputedStyle(e).fontSize) < 16) bad.push("입력칸 글자가 16px보다 작아요(휴대폰에서 확대돼요): " + (e.id || e.name || e.tagName));
      });
      document.querySelectorAll("button,a.btn,[role=button]").forEach(function (e) { if (vis(e) && e.getBoundingClientRect().height < 40) bad.push("버튼이 작아요(40px 미만): " + (e.textContent || "").trim().slice(0, 12)); });
      var n = 0;
      document.querySelectorAll("p,label,td,th,li,h1,h2,h3,button,a,span,small").forEach(function (e) {
        if (n >= 3 || !vis(e) || !(e.textContent || "").trim() || e.children.length > 2) return;
        var f = rgb(getComputedStyle(e).color); if (!f) return; var b = bg(e);
        var l1 = lum(f.c), l2 = lum(b), r = (Math.max(l1, l2) + 0.05) / (Math.min(l1, l2) + 0.05);
        var size = parseFloat(getComputedStyle(e).fontSize), need = size >= 24 ? 3 : 4.5;
        if (r < need) { n++; bad.push("글자와 배경 대비가 낮아요(" + r.toFixed(1) + ":1): " + (e.textContent || "").trim().slice(0, 14)); }
      });
      var last = 0; document.querySelectorAll("h1,h2,h3,h4").forEach(function (h) { var lv = +h.tagName[1]; if (last && lv > last + 1) warn.push("제목 단계를 건너뛰었어요(h" + last + "→h" + lv + ")"); last = lv; });
      if (document.querySelector(".card .card")) warn.push("카드 안에 카드가 있어요");
      var EMO = /[\u{1F300}-\u{1FAFF}\u{1F000}-\u{1F2FF}\u{2600}-\u{2712}\u{2719}-\u{27BF}]/u, emo = 0, shout = 0, glow = 0, gtext = 0;
      document.querySelectorAll("button,h1,h2,h3,label,th,a,li,p,span,small").forEach(function (e) {
        if (!vis(e)) return; var own = Array.prototype.filter.call(e.childNodes, function (n) { return n.nodeType === 3; }).map(function (n) { return n.textContent; }).join("");
        if (!own.trim()) return; if (EMO.test(own)) emo++; if ((own.match(/!/g) || []).length >= 2 || /^[A-Z0-9 !?]{6,}$/.test(own.trim())) shout++;
      });
      document.querySelectorAll("*").forEach(function (e) {
        var cs = getComputedStyle(e);
        if (cs.webkitBackgroundClip === "text" || cs.backgroundClip === "text") gtext++;
        var sh = cs.boxShadow; if (sh && sh !== "none") { var m = sh.match(/rgba?\(([^)]+)\)/); if (m) { var p = m[1].split(",").map(parseFloat); var mx = Math.max(p[0], p[1], p[2]), mn = Math.min(p[0], p[1], p[2]); var blur = parseFloat((sh.replace(/rgba?\([^)]*\)/, "").trim().split(/\s+/)[2]) || 0); if (mx - mn > 60 && blur >= 12) glow++; } }
      });
      // AI 티 점검(unslop 원칙): 이 항목들은 경고가 아니라 실패다 — 디자인 다듬기는 선택이 아니라 필수다
      if (emo) bad.push("이모지를 아이콘·장식으로 쓰고 있어요(" + emo + "곳). 인라인 SVG 선 아이콘으로 바꾸세요");
      if (shout) bad.push("느낌표가 많거나 외치는 말투가 있어요(" + shout + "곳). 구체적이고 조용한 문구로 바꾸세요");
      if (glow) bad.push("색깔 있는 그림자·빛 번짐이 있어요(" + glow + "곳). 작고 중립색인 그림자로 바꾸세요");
      if (gtext) bad.push("그라데이션 글자가 있어요(AI 티가 나는 모양). 한 가지 글자색으로 바꾸세요");
      var meta = document.querySelector('meta[name="molly-direction"]'), dir = meta ? (meta.getAttribute("content") || "").trim() : "";
      if (!dir || /\[바꿀 곳\]/.test(dir) || dir.length < 15) bad.push("디자인 방향 한 줄(<meta name=\"molly-direction\">)을 적어 주세요: 누구에게 무엇을 해 주는지 + 성격 두세 단어 + 어울리는 재질");
      else if (/\b(clean|modern|sleek|minimal|premium)\b|깔끔|모던|세련|심플|프리미엄|고급스러/i.test(dir)) bad.push("디자인 방향에 clean·modern·minimal·깔끔·모던 같은 흔한 말을 쓰지 마세요(모든 템플릿에 붙는 말이에요). 이 제품만의 구체적인 말로 바꾸세요");
      return { bad: bad, warn: warn };
    },
    secLint: function () {
      var bad = [], warn = [];
      var src = Array.prototype.map.call(document.scripts, function (s) { return s.textContent || ""; }).join("\n").replace(/\/\*[\s\S]*?\*\//g, "").replace(/(^|[^:])\/\/.*$/gm, "$1");
      if (/\beval\s*\(|new\s+Function\s*\(|document\.write\s*\(/.test(src)) bad.push("eval, new Function, document.write는 쓰지 않아요(코드가 끼어들 위험)");
      if (document.querySelector('a[href^="javascript:" i]')) bad.push("javascript: 링크는 쓰지 않아요");
      if (document.querySelector('form[action^="http" i]')) bad.push("입력한 내용을 다른 곳으로 보내는 폼이에요(밖으로 보내지 않아요)");
      document.querySelectorAll("input,textarea").forEach(function (e) {
        var tag = ((e.type || "") + " " + (e.name || "") + " " + (e.id || "") + " " + (e.placeholder || "") + " " + (e.getAttribute("aria-label") || "")).toLowerCase();
        if (/password|passwd|비밀번호/.test(tag)) bad.push("비밀번호 입력칸은 만들지 않아요");
        else if (/주민|resident|\bssn\b|카드번호|card.?number|cvc|cvv/.test(tag)) bad.push("주민번호·카드번호는 받지 않아요");
        else if (/계좌/.test(tag)) warn.push("계좌번호 입력칸이 있어요(저장하지 않는지 확인하세요)");
      });
      document.querySelectorAll('a[target="_blank"]').forEach(function (a) { if (!/noopener|noreferrer/.test(a.rel || "")) warn.push('새 창 링크에 rel="noopener"가 없어요'); });
      // 입력한 글을 HTML로 해석해 화면에 넣는지(XSS) 확인: 위험한 글을 모든 글 입력칸에 넣고 버튼·제출을 눌러 본다
      var PROBE = '"><img src=x data-molly-probe=1 onerror=window.__mollyXss=1>';
      var stop = function (ev) { ev.preventDefault(); };
      window.addEventListener("submit", stop, true);
      document.querySelectorAll("input,textarea").forEach(function (e) {
        var t = (e.type || "text").toLowerCase();
        if (!/^(text|search|url|tel|email|)$/.test(t) && e.tagName !== "TEXTAREA") return;
        e.value = PROBE; e.dispatchEvent(new Event("input", { bubbles: true })); e.dispatchEvent(new Event("change", { bubbles: true }));
      });
      document.querySelectorAll("form").forEach(function (f) { try { if (f.requestSubmit) f.requestSubmit(); } catch (x) {} });
      document.querySelectorAll("button").forEach(function (b) {
        if (b.disabled || /인쇄|print|다운|내려|복사|copy|download|save as/i.test(b.textContent || "")) return;
        try { b.click(); } catch (x) {}
      });
      window.removeEventListener("submit", stop, true);
      if (document.querySelector("img[data-molly-probe]") || window.__mollyXss) bad.push("입력한 글을 그대로 HTML로 화면에 넣고 있어요(글자로만 보여 주세요: textContent 또는 escape)");
      return { bad: bad, warn: warn };
    },
    run: function () {
      if (location.hash === "#demo") { // 홍보 화면용: 첫 번째 점검(대개 핵심 동작)의 입력을 채운 채로 멈춘다
        try { try { try { if (typeof APP_KEY === "string") localStorage.removeItem(APP_KEY); } catch (e) {} } catch (e2) {} if (list[0]) list[0].fn(); } catch (e) {}
        setTimeout(function () { window.scrollTo(0, document.body.scrollHeight); }, 50);
        return;
      }
      if (location.hash !== "#test") return;
      try { localStorage.removeItem(typeof APP_KEY === "string" ? APP_KEY : ""); } catch (e) {}
      var fails = [];
      if (list.length === 0) fails.push("점검 항목이 하나도 없어요");
      list.forEach(function (t) { try { t.fn(); } catch (e) { fails.push(t.name + ": " + e.message); } });
      try { if (typeof APP_KEY === "string") localStorage.removeItem(APP_KEY); } catch (e) {}
      var de = document.documentElement, off = de.getAttribute("data-mark") === "off";
      if (!document.getElementById("molly-mark") && !(off && de.getAttribute("data-mark-by") === "user")) fails.push("맨 아래 몰리 메이커 배지(#molly-mark)가 없어요. 사용자가 \"배지 빼 줘\"라고 직접 말한 경우에만 <html data-mark=\"off\" data-mark-by=\"user\">로 뺄 수 있어요");
      var dl = molly.designLint();
      dl.bad.forEach(function (m) { fails.push("디자인: " + m); });
      var sl = molly.secLint(); sl.bad.forEach(function (m) { fails.push("보안: " + m); });
      try { if (typeof APP_KEY === "string") localStorage.removeItem(APP_KEY); } catch (e) {}
      document.title = fails.length ? "TEST FAIL: " + fails.join(" / ") : "TEST PASS (" + list.length + "개)";
      var b = document.createElement("div");
      b.id = "test-banner";
      b.style.cssText = "position:sticky;top:0;z-index:99;padding:12px 16px;font-weight:700;color:#fff;background:" + (fails.length ? "#c0362c" : "#13795b");
      b.textContent = (fails.length ? "자동 점검 실패: " + fails.join(" / ") : "자동 점검 통과 (" + list.length + "개 확인 + 디자인·보안 기준)") + (dl.warn.concat(sl.warn).length ? " · 참고: " + dl.warn.concat(sl.warn).join(", ") : "");
      document.body.prepend(b);
    }
  };
})();
</script>

## 저장 도우미 (저장이 필요하면 이 코드를 제품 `<script>` 맨 위에 그대로 넣고 `localStorage`는 직접 쓰지 마)
`APP_KEY`를 제품 이름이 들어간 문자열로 먼저 정하고(`const APP_KEY = "molly-maker:제품이름";`), 그 아래에 이 코드를 넣어. 저장은 `store.get()`, `store.set(값)`, `store.clear()`만 써. 채팅 미리보기처럼 저장이 막힌 곳에서도 오류 없이 돌아가. `store.ok`가 false면 화면에 "이 화면에서는 저장되지 않아요. 파일로 저장해서 열면 저장돼요" 한 줄을 보여 줘.
const store = (function () {
  var mem = null, ok = true;
  try { localStorage.setItem("__molly_t", "1"); localStorage.removeItem("__molly_t"); } catch (e) { ok = false; }
  return {
    ok: ok,
    get: function () { if (!ok) return mem; try { return JSON.parse(localStorage.getItem(APP_KEY) || "null"); } catch (e) { return null; } },
    set: function (v) { if (!ok) { mem = v; return; } try { localStorage.setItem(APP_KEY, JSON.stringify(v)); } catch (e) { ok = false; mem = v; } },
    clear: function () { mem = null; if (ok) { try { localStorage.removeItem(APP_KEY); } catch (e) {} } }
  };
})();

## 꼭 지킬 화면 기준 (어기면 자동 점검이 실패해)
- 입력칸·선택칸·글 입력칸은 **글자 크기 16px 이상**, 버튼은 **높이 44px 이상**: `<style>`에 `input,select,textarea,button{font:inherit;font-size:16px;min-height:44px}`를 넣어.
- 입력칸마다 `<label for="…">` 이름표를 달아. 글자와 배경의 색 대비는 충분히(4.5:1 이상).
- 휴대폰 폭에서 가로로 넘치지 않게(`box-sizing:border-box`, 표는 `overflow-x:auto` 상자 안에).

## 맨 아래 배지 (사용자가 "배지 빼 줘"라고 하지 않았다면 반드시 그대로 포함)
`<style>` 안에 이 규칙을, `</main>` 바로 뒤에 이 코드를 **그대로** 넣어. 빠뜨리지 마.
<style>#molly-mark{max-width:560px;margin:32px auto 28px;padding:0 16px;text-align:center}#molly-mark .mm{display:inline-flex;align-items:center;gap:1px;padding:6px 16px 9px 4px;color:var(--ink);opacity:.72;font-family:"Helvetica Neue",Helvetica,Arial,"Apple SD Gothic Neo","Malgun Gothic",sans-serif;font-weight:700;font-size:12px;line-height:1.2;letter-spacing:-.02em;user-select:none;-webkit-user-select:none;pointer-events:none}#molly-mark svg{display:block;flex:none}#molly-mark .t{position:relative;display:block;white-space:nowrap}#molly-mark .t i{position:absolute;left:0;bottom:-3px;width:100%;height:1px;background:currentColor;opacity:.3}#molly-mark .t i::after{content:"";position:absolute;left:calc(100% + 6px);top:-1.5px;width:4px;height:4px;border-radius:50%;background:#a8693f;opacity:1}@media print{#molly-mark{display:none}}</style>
<footer id="molly-mark"><span class="mm"><svg viewBox="0 0 32 32" width="22" height="22" aria-hidden="true" focusable="false"><path d="M6.5 25.5V12.2c0-2.8 1.9-4.7 4.4-4.7 2.1 0 3.7 1.2 5.1 3.3 1.4-2.1 3-3.3 5.1-3.3 2.5 0 4.4 1.9 4.4 4.7v13.3c0 1.1-.9 2-2 2H8.5c-1.1 0-2-.9-2-2z" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linejoin="round"/><circle cx="12.2" cy="16.2" r="1.3" fill="currentColor"/><circle cx="19.8" cy="16.2" r="1.3" fill="currentColor"/><ellipse cx="16" cy="20.2" rx="3.2" ry="2.4" fill="none" stroke="currentColor" stroke-width="1.5"/><ellipse cx="16" cy="19.3" rx="1.1" ry=".8" fill="currentColor"/><circle cx="9.8" cy="19.6" r="1.1" fill="currentColor" opacity=".25"/><circle cx="22.2" cy="19.6" r="1.1" fill="currentColor" opacity=".25"/></svg><span class="t">built by molly-maker<i></i></span></span></footer>

## 보내기 전에 마지막 확인표 (하나라도 빠졌으면 고쳐서 보내)
- [ ] 위 점검 틀 두 `<script>` 블록과 제품 점검 `<script>`(molly.test ... molly.run();)가 들어 있다
- [ ] **맨 아래 배지 코드(`<footer id="molly-mark">`)와 그 스타일이 들어 있다**
- [ ] 사용자가 쓴 글은 `textContent`로만 화면에 넣었다(innerHTML에 날것으로 넣지 않았다)
- [ ] 저장은 위 `store` 도우미만 썼고 `localStorage`를 직접 쓰지 않았다
- [ ] 입력칸 글자 16px 이상, 버튼 높이 44px 이상, 입력칸마다 label이 있다
- [ ] 인터넷에서 불러오는 것(CDN, 외부 글꼴, 이미지 주소)이 없다

## 명세서
[여기에 명세서를 붙여넣으세요]
````
