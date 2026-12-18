// 긴 글(대화·메모·마크다운 원문)을 보여 줄 때 쓰는 변환 도우미. 마크다운 기호(##, -, **)를 그대로 보여 주지 않고 읽기 좋게 바꾼다.
// 쓰는 법: 제품 코드(2)에 esc() 와 함께 복사해 `el.innerHTML = mdHTML(text)` 로 쓴다. 입력은 먼저 escape 되므로 안전하다.
// 필요한 CSS: snippets/markdown.css. 문장 끝(한글+. ? !)마다 줄을 바꾼다.
const esc = s => String(s).replace(/[&<>"]/g, c => ({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;"}[c]));
function mdHTML(t){
  var inl=function(x){x=esc(x).replace(/([가-힣][.?!])\s+(?=\S)/g,"$1<br>");
    x=x.replace(/`([^`]+)`/g,"<code>$1</code>").replace(/\*\*([^*]+)\*\*/g,"<b>$1</b>");
    x=x.replace(/\[([^\]]+)\]\((https?:\/\/[^\s)]+)\)/g,'<a href="$2" target="_blank" rel="noopener noreferrer">$1</a>');
    return x.replace(/(^|[\s(])(https?:\/\/[^\s<)]+)/g,function(m,a,u){return a+'<a href="'+u+'" target="_blank" rel="noopener noreferrer">'+(u.length>38?u.slice(0,36)+"…":u)+"</a>";});};
  var out=[],tags="",L=t.replace(/\r/g,"").split("\n"),i=0,m;
  if((m=L[0].match(/^\s*((?:\[[^\]\n]{1,10}\]\s*)+)(.*)$/))){tags=m[1].match(/\[[^\]]+\]/g).map(function(g){return '<span class="tag">'+esc(g.slice(1,-1))+"</span>";}).join("");L[0]=m[2];}
  var tb=[];
  var flush=function(){if(tb.length){out.push('<div class="tbl">'+tb.join("")+"</div>");tb=[];}};
  for(;i<L.length;i++){var l=L[i];
    if(/^\s*\|/.test(l)){if(/^\s*\|[\s:|-]+\|?\s*$/.test(l))continue;tb.push('<div class="tr">'+l.replace(/^\s*\||\|\s*$/g,"").split("|").map(function(c){return "<span>"+inl(c.trim())+"</span>";}).join("")+"</div>");continue;}
    flush();
    if(!l.trim()){out.push('<div class="gap"></div>');continue;}
    if((m=l.match(/^\s*#{1,6}\s+(.*)$/)))out.push('<div class="h">'+inl(m[1])+"</div>");
    else if((m=l.match(/^(\s*)[-*]\s+(.*)$/)))out.push('<div class="li" style="margin-left:'+Math.min(m[1].length,6)*6+'px"><i>•</i><span>'+inl(m[2])+"</span></div>");
    else if((m=l.match(/^\s*(\d+)[.)]\s+(.*)$/)))out.push('<div class="li"><i>'+m[1]+'.</i><span>'+inl(m[2])+"</span></div>");
    else if(/^\s*(-{3,}|\*{3,})\s*$/.test(l))out.push("<hr>");
    else if((m=l.match(/^\s*>\s?(.*)$/)))out.push('<div class="qt">'+inl(m[1])+"</div>");
    else out.push("<div>"+inl(l)+"</div>");}
  flush();
  return (tags?'<div class="tags">'+tags+"</div>":"")+out.join("").replace(/^(<div class="gap"><\/div>)+|(<div class="gap"><\/div>)+$/g,"");
}

const F='<circle cx="20" cy="23" r="11" fill="#fff4e0"/><circle cx="16.3" cy="22" r="1.4" fill="#2a2118"/><circle cx="23.7" cy="22" r="1.4" fill="#2a2118"/><path d="M16.5 27c2 2 5 2 7 0" stroke="#2a2118" stroke-width="1.4" fill="none" stroke-linecap="round"/>';
const AVS={
 USER:F+'<path d="M11 15l3 4 6-7 6 7 3-4v-3H11z" fill="#e8b84a"/>',
 CLAUDE:F+'<path d="M10 24v-3a10 10 0 0 1 20 0v3" stroke="#fff4e0" stroke-width="2" fill="none"/><rect x="8.5" y="22" width="3.4" height="6" rx="1.5" fill="#fff4e0"/><rect x="28.1" y="22" width="3.4" height="6" rx="1.5" fill="#fff4e0"/>',
 MUSE:F+'<path d="M12 15c1-5 7-7 12-5 3 1 4 3 4 5-3-2-9-3-16 0z" fill="#fff4e0"/><path d="M26 7l5 3-5 3z" fill="#fff4e0"/>',
 DUET:'<circle cx="15" cy="23" r="8" fill="#fff4e0"/><circle cx="25" cy="23" r="8" fill="#e9dcc4"/><circle cx="12.7" cy="22" r="1.2" fill="#2a2118"/><circle cx="17.3" cy="22" r="1.2" fill="#2a2118"/><circle cx="22.7" cy="22" r="1.2" fill="#2a2118"/><circle cx="27.3" cy="22" r="1.2" fill="#2a2118"/><path d="M12 8l16 8" stroke="#fff4e0" stroke-width="2" stroke-linecap="round"/>',
 SONNET:F+'<circle cx="16" cy="22" r="4.6" fill="none" stroke="#1c6b86" stroke-width="1.6"/><circle cx="24" cy="22" r="4.6" fill="none" stroke="#1c6b86" stroke-width="1.6"/><path d="M20.6 22h-1.2" stroke="#1c6b86" stroke-width="1.6"/>',
 PICKLE:'<rect x="11" y="6" width="18" height="30" rx="9" fill="#9dc25a"/><circle cx="14.5" cy="13" r="1.1" fill="#6f9433"/><circle cx="26" cy="17" r="1.1" fill="#6f9433"/><circle cx="14" cy="30" r="1.1" fill="#6f9433"/><circle cx="16.3" cy="19" r="1.5" fill="#1d2a10"/><circle cx="23.7" cy="19" r="1.5" fill="#1d2a10"/><path d="M16.5 25c2 2 5 2 7 0" stroke="#1d2a10" stroke-width="1.5" fill="none" stroke-linecap="round"/>',
 CODEX:F+'<path d="M12.5 12l-4 4 4 4M27.5 12l4 4-4 4" stroke="#fff4e0" stroke-width="2" fill="none" stroke-linecap="round" stroke-linejoin="round"/>',
 GATE:'<path d="M20 6l12 4v9c0 8-5 13-12 16C13 32 8 27 8 19v-9z" fill="#fff4e0"/><path d="M14.5 20l4 4 7-8" stroke="#6b5d4d" stroke-width="2.4" fill="none" stroke-linecap="round" stroke-linejoin="round"/>'
};
const avHTML=k=>AVS[k]?'<svg viewBox="0 0 40 40" width="100%" height="100%" aria-hidden="true">'+AVS[k]+'</svg>':(INI[k]||"?");
