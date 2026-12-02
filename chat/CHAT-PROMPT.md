# 채팅용 프롬프트 (도구 설치 없이 쓰기)

Claude나 ChatGPT 같은 **채팅 화면**에서 쓰는 글이에요. 아래 **회색 상자 전체**를 복사해 채팅에 붙여넣고, 맨 아래 `[여기에 명세서를 붙여넣으세요]` 자리에 **명세서**(몰리 마을 게임이 만들어 주는 글)를 넣어서 보내세요. 나온 코드 블록을 `index.html`로 저장해 더블클릭하면 열려요.

````
너는 코딩을 모르는 사람을 돕는 도우미야. 아래 명세서대로 **브라우저에서 바로 열리는 HTML 파일 하나**를 만들어 줘. 어려운 용어 없이 쉬운 한국어로 말하고, 결과 파일 내용은 하나의 코드 블록(```html)으로 줘. 마지막에 그 코드를 `index.html`로 저장하는 방법을 세 줄로 알려 줘.

## 제품 규칙
- 파일은 `index.html` **하나**(CSS·JS 모두 안에). **인터넷에서 불러오는 것 금지**(CDN, 외부 글꼴, 이미지 주소, 분석 도구). 오프라인에서도 열려야 한다.
- **맨 아래 표시**: 템플릿의 `<footer id="molly-mark">molly-maker로 만들었어요</footer>`와 그 스타일을 **그대로 두고 지우지 않는다**(채팅처럼 템플릿이 없으면 아래 코드를 `</main>` 뒤에 넣는다: <footer id="molly-mark"><a href="https://molly-maker.vercel.app" target="_blank" rel="noopener">molly-maker로 만들었어요</a></footer>). 인쇄할 때는 숨겨진다. 점검이 이 표시가 없으면 실패시킨다.
- 화면은 한국어, **휴대폰 폭에서도 보이게**, 글자 크기 16px 이상, 버튼은 누르기 쉽게(높이 44px 이상), 색 대비는 충분히.
- 입력 검사: 잘못된 값을 넣으면 **쉬운 말로 무엇이 잘못됐는지** 화면에 보여 준다(빈 화면·조용한 실패 금지).
- 저장이 필요하면 `localStorage`를 쓰되 키 이름에 제품 이름을 붙인다. 저장된 데이터를 지우는 버튼을 둔다.
- **자동 점검 내장**: `templates/app.html`은 (1) 오류 안내 띠 (2) 제품 코드 (3) 점검 틀 (4) 이 제품의 점검 네 덩어리다. **(1)과 (3)은 지우거나 고치지 않는다.** (2)에 제품을, (4)에 `molly.test("이름", function(){ molly.type(...); molly.click(...); molly.expect(...) })`로 점검을 쓴다. `index.html#test`로 열면 화면의 **실제 버튼·입력칸을 눌러** 핵심 동작(명세서의 "성공 기준" 포함)을 확인하고 `document.title`을 `TEST PASS` 또는 `TEST FAIL: 이유`로 바꾸고 화면 맨 위에 결과 띠를 보여 준다. 함수를 직접 부르지 말고 화면 요소를 클릭한다. **제품 코드에서 전역 이름 `molly`를 쓰지 않는다**(점검 틀이 쓴다). 폼은 `molly.submit("#form")`으로 제출한다.
- 계산·집계 결과는 명세서의 예시 값과 **같은 값이 나오는지** 시험에 넣는다.

## 디자인 (AI가 만든 티가 나지 않게)
- **테마를 고른다.** `<html data-theme="…">`에서 제품 성격에 맞는 것 하나: `paper`(종이·서류: 견적서, 문서), `ledger`(장부·표: 재고, 가계부, 정산), `warm`(가게·친근한 도구), `night`(밤에 쓰는 도구), `mono`(인쇄 위주), `clean`(기본). 같은 테마만 반복하지 않는다.
- **하지 않는다(AI 티 나는 모양)**: 보라→파랑 그라데이션, 카드 안의 카드, 제목마다 위에 놓는 둥근 아이콘 타일, 회색 글씨를 색 배경에 올리기, 모든 걸 가운데 정렬, 이모지로 장식하기. 글꼴은 시스템 글꼴만(Inter 같은 기본값 금지).
- **화면은 하는 일에 맞춘다.** 계산기는 입력이 먼저 보이고 결과가 눈에 띄게, 접수·목록은 입력 한 줄과 목록이 바로, 견적서는 서류처럼. 주요 행동 버튼은 **하나만** 가장 눈에 띄게 둔다.
- **바닥 기준(반드시)**: 입력칸마다 이름표, 버튼 높이 40px 이상, 입력칸 글자 16px 이상, 글자와 배경 대비 4.5:1 이상(큰 글씨 3:1), 휴대폰 폭에서 가로로 안 넘침. 점검 틀의 `designLint`가 이걸 자동으로 확인하고 어기면 `TEST FAIL: 디자인: …`이 나온다. 실패하면 고치고 다시 점검한다.
- 없는 사실을 지어내지 않는다(가짜 후기, 가짜 숫자, 가짜 로고). 예시 값은 예시라고 표시한다.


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
      var hue = function (c) { var r = c[0] / 255, g = c[1] / 255, b = c[2] / 255, mx = Math.max(r, g, b), mn = Math.min(r, g, b), d = mx - mn; if (d < 0.15) return -1; var h = mx === r ? ((g - b) / d) % 6 : mx === g ? (b - r) / d + 2 : (r - g) / d + 4; return (h * 60 + 360) % 360; };
      var vio = false; document.querySelectorAll("*").forEach(function (e) { var bi = getComputedStyle(e).backgroundImage; if (bi && bi.indexOf("gradient") > -1) { var m = bi.match(/rgba?\([^)]*\)/g) || []; var hs = m.map(function (x) { return hue(rgb(x).c); }); if (hs.some(function (h) { return h >= 255 && h <= 300; }) && hs.some(function (h) { return h >= 200 && h <= 255; })) vio = true; } });
      if (vio) warn.push("보라-파랑 그라데이션이 있어요(AI 티가 나는 대표 모양)");
      if (/^"?Inter/i.test(getComputedStyle(document.body).fontFamily)) warn.push("글꼴이 Inter예요(AI 티가 나는 기본값)");
      return { bad: bad, warn: warn };
    },
    run: function () {
      if (location.hash === "#demo") { // 홍보 화면용: 첫 번째 점검(대개 핵심 동작)의 입력을 채운 채로 멈춘다
        try { if (typeof APP_KEY === "string") localStorage.removeItem(APP_KEY); if (list[0]) list[0].fn(); } catch (e) {}
        setTimeout(function () { window.scrollTo(0, document.body.scrollHeight); }, 50);
        return;
      }
      if (location.hash !== "#test") return;
      localStorage.removeItem(typeof APP_KEY === "string" ? APP_KEY : "");
      var fails = [];
      if (list.length === 0) fails.push("점검 항목이 하나도 없어요");
      list.forEach(function (t) { try { t.fn(); } catch (e) { fails.push(t.name + ": " + e.message); } });
      if (typeof APP_KEY === "string") localStorage.removeItem(APP_KEY);
      if (!document.getElementById("molly-mark")) fails.push("맨 아래 몰리 메이커 표시(#molly-mark)가 없어요");
      var dl = molly.designLint();
      dl.bad.forEach(function (m) { fails.push("디자인: " + m); });
      document.title = fails.length ? "TEST FAIL: " + fails.join(" / ") : "TEST PASS (" + list.length + "개)";
      var b = document.createElement("div");
      b.id = "test-banner";
      b.style.cssText = "position:sticky;top:0;z-index:99;padding:12px 16px;font-weight:700;color:#fff;background:" + (fails.length ? "#c0362c" : "#13795b");
      b.textContent = (fails.length ? "자동 점검 실패: " + fails.join(" / ") : "자동 점검 통과 (" + list.length + "개 확인 + 디자인 바닥 기준)") + (dl.warn.length ? " · 참고: " + dl.warn.join(", ") : "");
      document.body.prepend(b);
    }
  };
})();
</script>

## 명세서
[여기에 명세서를 붙여넣으세요]
````
