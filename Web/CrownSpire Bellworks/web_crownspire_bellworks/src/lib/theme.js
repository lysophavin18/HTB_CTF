const ART_EMBLEM = '/static/art/emblem.png';

const THEME_CSS = `
@font-face{font-family:'EB Garamond';src:url('/assets/rpgui/EBGaramond.ttf') format('truetype');font-weight:400 800;font-display:swap;}
@font-face{font-family:'Cinzel';src:url('/assets/rpgui/Cinzel.ttf') format('truetype');font-weight:400 800;font-display:swap;}

:root{
  --body:'EB Garamond','Iowan Old Style',Georgia,'Times New Roman',serif;
  --display:'Cinzel','EB Garamond',Georgia,serif;
  --mono:ui-monospace,'SF Mono',Menlo,Consolas,monospace;
  --ground:#080b0e; --ground-2:#0c1116; --panel:#131b22; --panel-2:#0f161c; --panel-3:#0b1116;
  --line:#22303a; --line-2:#33454f;
  --text:#dbe1e7; --text-dim:#93a2ab; --faint:#63737d;
  --brass:#c99f52; --brass-hi:#e6c884; --brass-dim:#8f7a48; --brass-deep:#5f5027;
  --ash:#bb4640; --ash-hi:#d46a63; --ash-deep:#5f1f1c;
  --brine:#54a89d; --brine-hi:#7ecabf; --brine-deep:#204f49;
  --amber:#c9902f;
  --col:980px;
}

*{box-sizing:border-box}
html,body{margin:0;min-height:100%}
body{font-family:var(--body);color:var(--text);font-size:16.5px;line-height:1.62;
  background:var(--ground);
  background-image:
    radial-gradient(1200px 560px at 50% -12%,rgba(201,159,82,.07),transparent 60%),
    radial-gradient(780px 520px at 88% 118%,rgba(84,168,157,.05),transparent 55%),
    linear-gradient(180deg,#0b1015,#080b0e 62%,#06080b);
  background-attachment:fixed;
  -webkit-font-smoothing:antialiased;}
#embers{position:fixed;inset:0;width:100%;height:100%;z-index:0;pointer-events:none;opacity:.55;}
::selection{background:rgba(201,159,82,.26);color:#f0f3f6;}
html{scrollbar-color:var(--brass-deep) var(--ground);}

.topbar{position:sticky;top:0;z-index:40;}
.topnav{background:linear-gradient(180deg,#12181f,#0d1218);border-bottom:1px solid var(--line-2);
  box-shadow:0 2px 0 rgba(0,0,0,.4),0 14px 30px -20px #000;}
.bar-in{max-width:var(--col);margin:0 auto;padding:0 26px;}
.topnav .bar-in{display:flex;align-items:center;gap:16px;min-height:62px;flex-wrap:wrap;}
.brand{display:flex;align-items:center;gap:12px;text-decoration:none;border:0;}
.brand img{width:34px;height:37px;display:block;filter:drop-shadow(0 2px 6px rgba(0,0,0,.6));}
.brand .wm{font-family:var(--display);font-weight:600;font-size:21px;line-height:1;color:var(--brass-hi);letter-spacing:2.5px;}
.brand .wm small{display:block;font-family:var(--mono);font-size:9px;letter-spacing:2px;text-transform:uppercase;
  color:var(--faint);margin-top:5px;}
.nav-spacer{flex:1}
.navlinks{display:flex;align-items:center;gap:3px;flex-wrap:wrap;}
.navlinks a{font-family:var(--display);font-size:14px;letter-spacing:1px;color:var(--text-dim);
  text-decoration:none;border:0;padding:8px 11px;transition:.13s;}
.navlinks a:hover{color:var(--brass-hi);}
.navlinks a.active{color:var(--brass-hi);box-shadow:inset 0 -2px 0 var(--brass-dim);}
.navlinks a.cta{color:#1c1409;background:linear-gradient(180deg,#e6c884,#c99f52);border:1px solid var(--brass-hi);border-radius:3px;padding:7px 14px;font-weight:600;}
.navlinks a.cta:hover{background:linear-gradient(180deg,#f1d99b,#d4ac5d);color:#1c1409;}
.navlinks a.logout{color:var(--ash-hi);}
.navlinks a.logout:hover{color:#e0837c;}
.navlinks .standing{font-family:var(--mono);font-size:10.5px;letter-spacing:1px;text-transform:uppercase;color:var(--text-dim);
  border:1px solid var(--line-2);border-left:3px solid var(--brass-dim);border-radius:3px;padding:4px 9px;margin-left:5px;}

.realmbar{background:rgba(0,0,0,.32);border-bottom:1px solid var(--line);}
.realmbar .bar-in{padding:7px 26px;font-family:var(--mono);font-size:11px;letter-spacing:.4px;color:var(--faint);
  display:flex;flex-wrap:wrap;gap:2px 9px;align-items:baseline;}
.realmbar .rb b{font-style:normal;text-transform:uppercase;letter-spacing:.5px;color:var(--text-dim);font-weight:600;}
.realmbar .rb-sep{color:var(--line-2);}
.realmbar .rb.accent b,.realmbar .rb.accent{color:var(--ash-hi);}

.shell{position:relative;z-index:1;max-width:var(--col);margin:0 auto;padding:30px 26px 64px;}
main.gate{margin:0;} main.gate.narrow{max-width:620px;margin:0 auto;}

.leaf{position:relative;background:linear-gradient(180deg,var(--panel),var(--panel-2));
  color:var(--text);border:1px solid var(--line-2);border-top:2px solid var(--brass-dim);border-radius:4px;margin:0 0 22px;
  box-shadow:inset 0 1px 0 rgba(255,255,255,.03),0 22px 48px -30px #000,0 2px 8px -3px rgba(0,0,0,.5);}
.leaf::before{content:"";position:absolute;inset:5px;border:1px solid rgba(201,159,82,.08);border-radius:2px;pointer-events:none;}
.leaf-hd{display:flex;align-items:baseline;gap:12px;padding:16px 26px 12px;margin:0 14px;
  border-bottom:1px solid var(--line-2);}
.leaf-hd .ttl{font-family:var(--display);font-weight:600;font-size:18px;letter-spacing:1.5px;color:var(--brass-hi);}
.leaf-hd .folio{margin-left:auto;font-family:var(--mono);font-size:11px;letter-spacing:.5px;text-transform:uppercase;color:var(--faint);}
.leaf-bd{padding:19px 30px 26px;}

.kicker{font-family:var(--mono);font-size:11px;letter-spacing:1.6px;text-transform:uppercase;color:var(--brass);display:block;margin-bottom:11px;}
h3{font-family:var(--display);font-weight:600;font-size:17px;letter-spacing:1px;color:var(--brass-hi);margin:0 0 10px;}
.leaf-bd .lede{font-size:16.5px;line-height:1.6;color:var(--text);margin:0 0 16px;max-width:64ch;}
.lede{font-size:16.5px;line-height:1.6;margin:0 0 16px;max-width:64ch;}
.lede.illuminated::first-letter{font-family:var(--display);font-size:3.1em;line-height:.82;float:left;margin:5px 12px 0 0;
  color:var(--brass-hi);}
.leaf-bd p{font-size:15.5px;line-height:1.6;margin:0 0 12px;color:var(--text);}
p{font-size:16px;line-height:1.6;margin:0 0 12px;}
.leaf-bd a{color:var(--brass-hi);text-decoration:none;border-bottom:1px solid rgba(201,159,82,.35);}
.leaf-bd a:hover{color:var(--brass-hi);border-color:var(--brass-hi);}
a{color:var(--brass-hi);text-decoration:none;border-bottom:1px solid rgba(201,159,82,.3);}
a:hover{color:var(--brass-hi);border-color:var(--brass-hi);}
strong{font-weight:700;color:#f0f3f6;}
.leaf-bd strong{color:#f0f3f6;}
code,.mono{font-family:var(--mono);font-size:.85em;color:var(--brine-hi);background:rgba(84,168,157,.1);padding:1px 5px;border-radius:3px;}
.muted{color:var(--text-dim);} .dim{color:var(--faint);}

label{display:block;font-family:var(--display);font-size:13.5px;letter-spacing:1.2px;color:var(--text-dim);margin:18px 0 6px;}
input,textarea{font-family:var(--body);width:100%;color:var(--text);font-size:16px;background:var(--panel-3);
  border:1px solid var(--line-2);border-radius:3px;padding:10px 12px;outline:none;transition:.12s;
  box-shadow:inset 0 1px 3px rgba(0,0,0,.4);}
input:focus,textarea:focus{border-color:var(--brass);box-shadow:inset 0 1px 3px rgba(0,0,0,.4),0 0 0 2px rgba(201,159,82,.22);}
input::placeholder,textarea::placeholder{color:#5c6873;}
textarea{resize:vertical;min-height:92px;font-family:var(--mono);font-size:13.5px;line-height:1.5;}

.actions{display:flex;gap:14px;flex-wrap:wrap;align-items:center;margin-top:22px;}
.actions .spacer{flex:1}.actions a{font-size:15px;}
.btn{display:inline-flex;align-items:center;gap:9px;cursor:pointer;font-family:var(--display);font-weight:600;
  font-size:15.5px;letter-spacing:1px;color:#1c1409;background:linear-gradient(180deg,#e6c884,#c99f52);
  border:1px solid var(--brass-hi);border-radius:3px;padding:9px 20px;text-decoration:none;
  box-shadow:0 2px 0 var(--brass-deep),0 8px 16px -9px rgba(0,0,0,.7);transition:.12s;}
.btn:hover{background:linear-gradient(180deg,#f1d99b,#d4ac5d);color:#1c1409;transform:translateY(-1px);}
.btn:active{transform:translateY(1px);box-shadow:0 1px 0 var(--brass-deep);}
.btn p{margin:0;}
.btn.ghost{background:transparent;color:var(--brass-hi);border:1px solid var(--brass-dim);box-shadow:none;}
.btn.ghost:hover{background:rgba(201,159,82,.08);color:var(--brass-hi);transform:none;}

.flash{font-size:15.5px;line-height:1.5;padding:11px 14px;margin:0 0 16px;border:1px solid;border-left-width:4px;
  background:rgba(255,255,255,.03);display:flex;gap:9px;align-items:baseline;color:var(--text);}
.flash::before{font-family:var(--display);font-weight:600;letter-spacing:1px;font-size:13px;}
.flash.err{border-color:var(--ash);color:#e79a94;}
.flash.err::before{content:"Refused";color:var(--ash-hi);}
.flash.ok{border-color:var(--brine);color:#9bd6cc;}
.flash.ok::before{content:"Recorded";color:var(--brine-hi);}

.records{list-style:none;margin:0;padding:0;}
.records li{display:grid;grid-template-columns:96px 1fr auto;align-items:center;gap:4px 16px;padding:14px 2px;
  border-bottom:1px solid var(--line);}
.records li:last-child{border-bottom:0;}
.records .rid{font-family:var(--mono);font-size:12px;letter-spacing:.3px;color:var(--brass);align-self:start;padding-top:4px;}
.records .name{font-size:16px;color:var(--text);word-break:break-word;}
.records .kind{display:block;font-size:13px;color:var(--text-dim);font-style:italic;margin-top:2px;}

.status{display:inline-flex;align-items:center;gap:8px;white-space:nowrap;}
.status i{width:9px;height:9px;border-radius:50%;box-shadow:0 0 8px rgba(0,0,0,.4);background:var(--amber);}
.status em{font-style:normal;font-family:var(--mono);font-size:10.5px;letter-spacing:1px;text-transform:uppercase;color:var(--text-dim);}
.status.sealed i{background:var(--ash);box-shadow:0 0 9px rgba(187,70,64,.55);} .status.sealed em{color:var(--ash-hi);}
.status.pending i{background:var(--amber);box-shadow:0 0 9px rgba(201,144,47,.5);} .status.pending em{color:var(--amber);}
.status.reviewed i,.status.complete i,.status.open i,.status.cleared i{background:var(--brine);box-shadow:0 0 9px rgba(84,168,157,.5);}
.status.reviewed em,.status.complete em,.status.open em,.status.cleared em{color:var(--brine-hi);}

.meta{display:grid;grid-template-columns:max-content 1fr;gap:11px 22px;margin:0;}
.meta dt{font-family:var(--display);font-size:13.5px;letter-spacing:1px;color:var(--text-dim);align-self:center;}
.meta dd{margin:0;font-size:16px;color:var(--text);word-break:break-word;}
.meta dd.api-key{font-family:var(--mono);font-size:13.5px;color:var(--brine-hi);background:var(--panel-3);border:1px solid var(--line-2);
  border-left:3px solid var(--brass);padding:9px 11px;word-break:break-all;}

.tiles{display:grid;grid-template-columns:repeat(auto-fit,minmax(228px,1fr));gap:14px;margin-top:6px;}
.tile{position:relative;display:flex;flex-direction:column;gap:8px;padding:17px 18px;text-decoration:none;
  background:var(--panel-2);border:1px solid var(--line-2);border-radius:4px;transition:.13s;}
.tile:hover{border-color:var(--brass-dim);background:var(--panel);transform:translateY(-1px);}
.tile .t{font-family:var(--display);font-weight:600;font-size:16.5px;letter-spacing:1px;color:var(--brass-hi);}
.tile .d{font-size:14px;color:var(--text-dim);line-height:1.5;}
.tile .badge{position:absolute;top:14px;right:14px;font-family:var(--mono);font-size:10px;letter-spacing:1px;text-transform:uppercase;
  color:var(--ash-hi);border:1px solid rgba(187,70,64,.4);padding:2px 8px;border-radius:3px;}
.tile.locked{opacity:.5;}.tile.locked:hover{border-color:var(--line-2);background:var(--panel-2);transform:none;}

.kv{display:flex;flex-direction:column;gap:8px;margin-top:8px;}
.kv-row{display:grid;grid-template-columns:1fr 1.3fr auto;gap:8px;align-items:center;}
.kv-row input{margin:0;}
.kv-del{position:relative;width:40px;height:42px;cursor:pointer;background:transparent;border:1px solid var(--line-2);border-radius:3px;transition:.12s;}
.kv-del::before,.kv-del::after{content:"";position:absolute;left:50%;top:50%;width:13px;height:1.5px;background:var(--ash);}
.kv-del::before{transform:translate(-50%,-50%) rotate(45deg);}.kv-del::after{transform:translate(-50%,-50%) rotate(-45deg);}
.kv-del:hover{background:rgba(187,70,64,.1);}
.kv-add{margin-top:9px;font-family:var(--display);font-size:14px;letter-spacing:1px;color:var(--text-dim);
  background:transparent;border:1px dashed var(--line-2);border-radius:3px;padding:9px 14px;cursor:pointer;transition:.12s;}
.kv-add:hover{border-color:var(--brass);color:var(--brass-hi);}

.reply-head{display:flex;align-items:baseline;gap:10px;margin:22px 0 0;padding-bottom:7px;border-bottom:1px solid var(--line-2);}
.reply-head .rh-title{font-family:var(--display);font-size:14px;letter-spacing:1.5px;color:var(--text-dim);}
.reply-head .spacer{flex:1}
.status-dot{font-family:var(--mono);font-size:11.5px;letter-spacing:.5px;color:var(--faint);}
.status-dot b{color:var(--brine-hi);font-weight:600;}
.console-out,.reply-body{margin-top:12px;padding:14px;border:1px solid var(--line);background:#06090c;
  font-family:var(--mono);font-size:12.5px;color:#9aa7b3;white-space:pre-wrap;word-break:break-all;line-height:1.55;max-height:360px;overflow:auto;}
.reply-body.empty{color:var(--faint);font-style:italic;}

.divider{height:0;border:0;border-top:1px solid var(--line-2);margin:20px 0;}

.entry{text-align:center;padding:36px 10px 24px;}
.entry .crest{width:150px;height:164px;display:block;margin:0 auto 8px;filter:drop-shadow(0 12px 28px rgba(0,0,0,.65));}
.entry h1{font-family:var(--display);font-weight:700;font-size:clamp(42px,8vw,72px);line-height:.98;color:var(--brass-hi);margin:8px 0 0;letter-spacing:4px;
  text-shadow:0 2px 24px rgba(201,159,82,.2);}
.entry .sub{font-family:var(--mono);font-size:12px;letter-spacing:3px;text-transform:uppercase;color:var(--brass-dim);margin:14px 0 0;}
.entry .lede{max-width:60ch;margin:20px auto 0;color:var(--text);text-align:left;font-size:16.5px;}
.entry .lede.illuminated::first-letter{color:var(--brass-hi);}
.entry .actions{justify-content:center;margin-top:26px;}
.entry-foot{font-family:var(--mono);font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--faint);margin-top:22px;}

.frontispiece{background:linear-gradient(180deg,var(--panel),var(--panel-2));
  border:1px solid var(--line-2);border-top:2px solid var(--brass-dim);border-radius:4px;padding:6px;
  box-shadow:0 26px 56px -34px #000;}

footer{position:relative;z-index:1;text-align:center;font-family:var(--display);color:var(--faint);
  font-size:12.5px;letter-spacing:2px;padding:26px 14px 10px;border-top:1px solid var(--line);margin-top:32px;}

@media (max-width:640px){
  .bar-in,.shell{padding-left:16px;padding-right:16px;}
  .topnav .bar-in{min-height:0;padding-top:10px;padding-bottom:10px;}
  .leaf-bd{padding:18px;}.leaf-hd{margin:0 10px;padding:16px 12px 10px;}
  .records li{grid-template-columns:1fr auto;}.records .rid{grid-column:1/-1;padding-top:0;}
  .kv-row{grid-template-columns:1fr;}.kv-del{width:100%;height:34px;}
  .meta{grid-template-columns:1fr;gap:3px 0;}
}
`;

const THEME_JS = `(function(){
  if (window.matchMedia && window.matchMedia('(prefers-reduced-motion:reduce)').matches) return;
  var c=document.getElementById('embers'); if(!c) return;
  var ctx=c.getContext('2d'), W=0,H=0,parts=[];
  function size(){W=c.clientWidth;H=c.clientHeight;c.width=W;c.height=H;}
  function rnd(a,b){return a+Math.random()*(b-a);}
  function spawn(y){return {x:rnd(0,W),y:y==null?rnd(0,H):y,s:rnd(.5,1.4),v:rnd(4,10),drift:rnd(-3,3),a:rnd(.04,.13),tw:rnd(0,6.28),tws:rnd(.3,.8)};}
  function init(){size();var n=Math.round(Math.min(22,W*H/54000));parts=[];for(var i=0;i<n;i++)parts.push(spawn());}
  var last=performance.now();
  function frame(t){var dt=Math.min(.05,(t-last)/1000);last=t;ctx.clearRect(0,0,W,H);
    for(var i=0;i<parts.length;i++){var p=parts[i];p.y-=p.v*dt;p.x+=p.drift*dt;p.tw+=p.tws*dt;
      if(p.y<-4){parts[i]=spawn(H+4);continue;}
      var fl=p.a*(.5+.5*Math.sin(p.tw));
      ctx.fillStyle='rgba(230,200,132,'+fl.toFixed(3)+')';
      ctx.fillRect(Math.floor(p.x),Math.floor(p.y),p.s,p.s);}
    requestAnimationFrame(frame);}
  init();requestAnimationFrame(frame);
  var to;window.addEventListener('resize',function(){clearTimeout(to);to=setTimeout(init,180);});
})();`;

const ASSET_V = require('node:crypto').createHash('md5').update(THEME_CSS + THEME_JS).digest('hex').slice(0, 10);

module.exports = { ART_EMBLEM, THEME_CSS, THEME_JS, ASSET_V };
