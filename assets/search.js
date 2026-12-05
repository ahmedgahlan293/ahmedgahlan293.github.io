function nz(s){return (s||"").toLowerCase().replace(/[\u064B-\u0652\u0640]/g,"").replace(/[أإآ]/g,"ا").replace(/ى/g,"ي").replace(/ة/g,"ه")}
var q=new URLSearchParams(location.search).get("q")||"";var inp=document.getElementById("sq");inp.value=q;
function run(v){var out=document.getElementById("sres");var n=nz(v).split(/\s+/).filter(Boolean);if(!n.length){out.innerHTML="<p>اكتب كلمة للبحث.</p>";return}
var r=SEARCH_INDEX.map(function(e){var tt=nz(e.t),dd=nz(e.d),sc=0;for(var i=0;i<n.length;i++){if(tt.indexOf(n[i])>-1)sc+=3;else if(dd.indexOf(n[i])>-1)sc+=1;else return null}return {e:e,sc:sc}}).filter(Boolean).sort(function(a,b){return b.sc-a.sc});
out.innerHTML=r.length?r.map(function(x){return '<a class="card res" href="'+x.e.u+'"><span class="chip">'+x.e.k+'</span><h3>'+x.e.t+'</h3><p>'+x.e.d.slice(0,140)+'</p></a>'}).join(""):"<p>لا توجد نتائج لـ \u201c"+v.replace(/</g,"")+"\u201d. جرّب كلمة أخرى.</p>"}
run(q);inp.addEventListener("input",function(){run(inp.value)});
