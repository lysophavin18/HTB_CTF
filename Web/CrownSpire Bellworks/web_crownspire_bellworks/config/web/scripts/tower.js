import * as THREE from 'three';
import { EffectComposer } from '/design/vendor/jsm/postprocessing/EffectComposer.js';
import { RenderPass } from '/design/vendor/jsm/postprocessing/RenderPass.js';
import { UnrealBloomPass } from '/design/vendor/jsm/postprocessing/UnrealBloomPass.js';
import { OutputPass } from '/design/vendor/jsm/postprocessing/OutputPass.js';

const N = 46, H = 1.0;
const R_BASE = 5.2, R_TOP = 4.2;
const FOUND_TOP = 0.0;
const TURNS = 2.2;
const reduced = matchMedia('(prefers-reduced-motion: reduce)').matches;

const HALLS = [
  {slug:'viewer-hall', c:10, title:'Viewer Hall', lv:'Hall I',   color:0x54a89d, minRole:0, side:'right',
    blocks:['notices','register','cadences']},
  {slug:'scribe-hall', c:24, title:'Scribe Hall', lv:'Hall II',  color:0xc99f52, minRole:1, side:'left',
    blocks:['route-review','notices','register','cadences']},
  {slug:'keeper-hall', c:38, title:'Keeper Hall', lv:'Hall III', color:0xdd4a3a, minRole:2, side:'right',
    blocks:['keeper-access','service-runner','emergency-ring','route-review','notices','register','cadences','ledger']}
];
const APEX = {slug:'bell', title:'The Great Bell', bell:true};

const ROLES = {
  guest: {ceil:4,  lvl:-1, chip:'vg', label:'Signed out &middot; Visitor',    reg:'Unsigned visitor'},
  viewer:{ceil:14, lvl:0,  chip:'vv', label:'Citizen &middot; Viewer',        reg:'Viewer &middot; signed citizen'},
  scribe:{ceil:28, lvl:1,  chip:'v1', label:'Verified &middot; Bell-scribe',  reg:'Bell-scribe &middot; verified citizen'},
  keeper:{ceil:N,  lvl:2,  chip:'v2', label:'Keeper of the Bell',             reg:'Keeper of the Bell'}
};

let role = 'guest';
{
  const saved = localStorage.getItem('bellworks.standing');
  if (ROLES[saved]) role = saved;
}

const rAt = i => R_BASE + (R_TOP - R_BASE) * (i / N);

if('scrollRestoration' in history) history.scrollRestoration = 'manual';

const canvas = document.getElementById('gl');
let renderer;
try{
  renderer = new THREE.WebGLRenderer({canvas, antialias:true, powerPreference:'high-performance'});
}catch(e){
  document.getElementById('tbFallback').style.display = 'grid';
  throw e;
}
renderer.setPixelRatio(Math.min(devicePixelRatio, 2));
renderer.toneMapping = THREE.ACESFilmicToneMapping;
renderer.toneMappingExposure = 1.18;

const scene = new THREE.Scene();
scene.fog = new THREE.FogExp2(0x060810, 0.0075);
const camera = new THREE.PerspectiveCamera(45, innerWidth/innerHeight, 0.1, 900);

const composer = new EffectComposer(renderer);
composer.addPass(new RenderPass(scene, camera));
const bloom = new UnrealBloomPass(new THREE.Vector2(innerWidth, innerHeight), 0.55, 0.7, 0.72);
composer.addPass(bloom);
composer.addPass(new OutputPass());

function tex(w, h, draw){
  const c = document.createElement('canvas'); c.width = w; c.height = h;
  draw(c.getContext('2d'), w, h);
  const t = new THREE.CanvasTexture(c);
  t.colorSpace = THREE.SRGBColorSpace;
  t.wrapS = t.wrapT = THREE.RepeatWrapping;
  t.anisotropy = 8;
  return t;
}
const rnd = (() => { let s = 7; return () => (s = (s * 16807) % 2147483647) / 2147483647; })();

function drawStone(g, w, h, shift){
  const grad = g.createLinearGradient(0,0,0,h);
  grad.addColorStop(0,'#3a332a'); grad.addColorStop(1,'#241f18');
  g.fillStyle = grad; g.fillRect(0,0,w,h);
  const bw = w/10, joint = 3;
  g.save(); g.translate(-shift*bw, 0);
  for(let b=-1; b<11; b++){
    const x = b*bw;
    const l = 0.86 + rnd()*0.30;
    g.fillStyle = `rgb(${Math.round(52*l)},${Math.round(45*l)},${Math.round(36*l)})`;
    g.fillRect(x+joint, joint, bw-joint*2, h-joint*2);
    const hg = g.createLinearGradient(0,0,0,h);
    hg.addColorStop(0,'rgba(230,200,140,.10)'); hg.addColorStop(.25,'rgba(0,0,0,0)');
    hg.addColorStop(.85,'rgba(0,0,0,.28)'); hg.addColorStop(1,'rgba(0,0,0,.42)');
    g.fillStyle = hg; g.fillRect(x+joint, joint, bw-joint*2, h-joint*2);
  }
  g.restore();
  for(let i=0;i<900;i++){
    g.fillStyle = rnd()>.5 ? 'rgba(0,0,0,.16)' : 'rgba(235,215,170,.05)';
    g.fillRect(rnd()*w, rnd()*h, 1.4, 1.4);
  }
}
const stoneA = tex(640,160,(g,w,h)=>drawStone(g,w,h,0));
const stoneB = tex(640,160,(g,w,h)=>drawStone(g,w,h,0.5));
stoneA.repeat.set(3,1); stoneB.repeat.set(3,1);

const bandTex = tex(512,160,(g,w,h)=>{
  const grad = g.createLinearGradient(0,0,0,h);
  grad.addColorStop(0,'#57452a'); grad.addColorStop(.5,'#3d3220'); grad.addColorStop(1,'#2a2115');
  g.fillStyle = grad; g.fillRect(0,0,w,h);
  g.fillStyle = '#6e5626'; g.fillRect(0,0,w,7); g.fillRect(0,h-7,w,7);
  g.fillStyle = 'rgba(240,215,150,.35)'; g.fillRect(0,7,w,1); g.fillRect(0,h-8,w,1);
  const pw = w/8;
  for(let p=0;p<8;p++){
    const x = p*pw;
    g.fillStyle = 'rgba(0,0,0,.30)';
    g.beginPath();
    g.moveTo(x+pw*.28, h-18); g.lineTo(x+pw*.28, h*.42);
    g.arc(x+pw*.5, h*.42, pw*.22, Math.PI, 0);
    g.lineTo(x+pw*.72, h-18); g.closePath(); g.fill();
    g.strokeStyle = 'rgba(230,200,140,.16)'; g.stroke();
  }
  for(let i=0;i<500;i++){ g.fillStyle='rgba(0,0,0,.14)'; g.fillRect(rnd()*w, rnd()*h, 1.3, 1.3); }
});
bandTex.repeat.set(2,1);

const rockTex = tex(512,512,(g,w,h)=>{
  g.fillStyle = '#1a1712'; g.fillRect(0,0,w,h);
  for(let i=0;i<160;i++){
    const l = .6 + rnd()*.9;
    g.fillStyle = `rgba(${Math.round(44*l)},${Math.round(39*l)},${Math.round(31*l)},.85)`;
    const x=rnd()*w, y=rnd()*h, s=12+rnd()*46;
    g.beginPath(); g.ellipse(x,y,s,s*(.4+rnd()*.5),rnd()*3,0,7); g.fill();
  }
  for(let i=0;i<1400;i++){ g.fillStyle = rnd()>.5?'rgba(0,0,0,.2)':'rgba(220,200,160,.04)'; g.fillRect(rnd()*w,rnd()*h,1.6,1.6); }
});
rockTex.repeat.set(3,2);

const plazaTex = tex(1024,1024,(g,w,h)=>{
  const cx=w/2, cy=h/2;
  g.fillStyle='#15130f'; g.fillRect(0,0,w,h);
  for(let ring=0; ring<11; ring++){
    const r0 = 40+ring*44, r1 = r0+40;
    const segs = 10+ring*4;
    for(let s=0; s<segs; s++){
      const a0 = (s/segs)*Math.PI*2 + ring*.24, a1 = a0 + (Math.PI*2/segs)*.94;
      const l = .8+rnd()*.5;
      g.fillStyle = `rgb(${Math.round(38*l)},${Math.round(34*l)},${Math.round(27*l)})`;
      g.beginPath(); g.arc(cx,cy,r1,a0,a1); g.arc(cx,cy,r0,a1,a0,true); g.closePath(); g.fill();
    }
  }
  g.strokeStyle='rgba(201,159,82,.5)'; g.lineWidth=5;
  g.beginPath(); g.arc(cx,cy,118,0,7); g.stroke();
  g.strokeStyle='rgba(201,159,82,.22)'; g.lineWidth=2;
  g.beginPath(); g.arc(cx,cy,132,0,7); g.stroke();
  for(let i=0;i<2400;i++){ g.fillStyle='rgba(0,0,0,.16)'; g.fillRect(rnd()*w,rnd()*h,1.6,1.6); }
});

const copperTex = tex(256,256,(g,w,h)=>{
  const grad = g.createLinearGradient(0,0,0,h);
  grad.addColorStop(0,'#2e4640'); grad.addColorStop(1,'#1a2a27');
  g.fillStyle=grad; g.fillRect(0,0,w,h);
  for(let x=0;x<w;x+=32){ g.fillStyle='rgba(0,0,0,.3)'; g.fillRect(x,0,3,h); g.fillStyle='rgba(180,220,205,.07)'; g.fillRect(x+3,0,2,h); }
  for(let i=0;i<400;i++){ g.fillStyle='rgba(0,0,0,.12)'; g.fillRect(rnd()*w,rnd()*h,2,2); }
});
copperTex.repeat.set(4,1);

function glowSprite(inner, outer){
  return tex(128,128,(g)=>{
    const gr = g.createRadialGradient(64,64,2,64,64,62);
    gr.addColorStop(0,inner); gr.addColorStop(.4,outer); gr.addColorStop(1,'rgba(0,0,0,0)');
    g.fillStyle=gr; g.fillRect(0,0,128,128);
  });
}
const warmGlow = glowSprite('rgba(255,220,150,.95)','rgba(230,160,70,.28)');
const emberTex = glowSprite('rgba(255,200,120,1)','rgba(255,130,40,.35)');

const archTex = tex(128,192,(g,w,h)=>{
  g.clearRect(0,0,w,h);
  g.beginPath();
  g.moveTo(w*.2,h); g.lineTo(w*.2,h*.38);
  g.arc(w*.5,h*.38,w*.3,Math.PI,0);
  g.lineTo(w*.8,h); g.closePath();
  const gr = g.createRadialGradient(w/2,h*.55,4,w/2,h*.55,h*.6);
  gr.addColorStop(0,'rgba(255,255,255,1)'); gr.addColorStop(.55,'rgba(255,255,255,.85)'); gr.addColorStop(1,'rgba(255,255,255,.4)');
  g.fillStyle=gr; g.fill();
});
archTex.wrapS = archTex.wrapT = THREE.ClampToEdgeWrapping;

const cloudTex = tex(512,512,(g,w,h)=>{
  g.clearRect(0,0,w,h);
  for(let i=0;i<26;i++){
    const x=w*.5+(rnd()-.5)*w*.7, y=h*.5+(rnd()-.5)*h*.7, r=30+rnd()*90;
    const gr=g.createRadialGradient(x,y,1,x,y,r);
    gr.addColorStop(0,'rgba(190,200,215,.16)'); gr.addColorStop(1,'rgba(190,200,215,0)');
    g.fillStyle=gr; g.beginPath(); g.arc(x,y,r,0,7); g.fill();
  }
});
cloudTex.wrapS = cloudTex.wrapT = THREE.ClampToEdgeWrapping;

scene.add(new THREE.Mesh(
  new THREE.SphereGeometry(700, 32, 18),
  new THREE.ShaderMaterial({
    side: THREE.BackSide, depthWrite:false, fog:false,
    vertexShader:'varying vec3 vP; void main(){ vP=position; gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.); }',
    fragmentShader:`varying vec3 vP;
      void main(){
        float t = clamp(vP.y/700., -1., 1.);
        vec3 zen = vec3(.004,.007,.016);
        vec3 mid = vec3(.010,.014,.027);
        vec3 hor = vec3(.052,.032,.020);
        vec3 c = t>0. ? mix(mid, zen, pow(t,.55)) : mix(mid, hor*.6, pow(-t,.5));
        float band = exp(-abs(vP.y-8.)/34.);
        c += vec3(.055,.030,.014)*band;
        gl_FragColor = vec4(c,1.);
      }`
  })
));

{
  const n = 1100, pos = new Float32Array(n*3), col = new Float32Array(n*3);
  for(let i=0;i<n;i++){
    const a = rnd()*Math.PI*2, e = Math.asin(rnd()*.98), r = 640;
    pos[i*3]   = Math.cos(a)*Math.cos(e)*r;
    pos[i*3+1] = Math.sin(e)*r + 10;
    pos[i*3+2] = Math.sin(a)*Math.cos(e)*r;
    const b = .35 + rnd()*.65, w = rnd();
    col[i*3] = b*(w>.8?1:.85); col[i*3+1] = b*.9; col[i*3+2] = b*(w>.8?.8:1);
  }
  const g = new THREE.BufferGeometry();
  g.setAttribute('position', new THREE.BufferAttribute(pos,3));
  g.setAttribute('color', new THREE.BufferAttribute(col,3));
  scene.add(new THREE.Points(g, new THREE.PointsMaterial({size:1.7, sizeAttenuation:false, vertexColors:true, transparent:true, opacity:.9, fog:false, depthWrite:false})));
}

const moonDir = new THREE.Vector3(-0.55, 0.62, -0.56).normalize();
{
  const moon = new THREE.Sprite(new THREE.SpriteMaterial({map:glowSprite('rgba(225,235,250,1)','rgba(170,195,230,.35)'), fog:false, depthWrite:false, transparent:true}));
  moon.position.copy(moonDir).multiplyScalar(560); moon.scale.setScalar(120);
  scene.add(moon);
}
const moonLight = new THREE.DirectionalLight(0x9db4d8, 2.4);
moonLight.position.copy(moonDir).multiplyScalar(100);
scene.add(moonLight);
scene.add(new THREE.HemisphereLight(0x2a3550, 0x241a10, 0.85));
const camFill = new THREE.PointLight(0xffd9a0, 320, 80, 2);
scene.add(camFill);
const cityGlow = new THREE.PointLight(0xc98a3a, 150, 260, 1.9);
cityGlow.position.set(0, -4, 0);
scene.add(cityGlow);

{
  const ground = new THREE.Mesh(new THREE.CircleGeometry(500, 48), new THREE.MeshStandardMaterial({color:0x07080b, roughness:1}));
  ground.rotation.x = -Math.PI/2; ground.position.y = -6.5; scene.add(ground);

  const cragGeo = new THREE.CylinderGeometry(13.5, 24, 6.5, 40, 4, true);
  const p = cragGeo.attributes.position;
  for(let i=0;i<p.count;i++){
    const x=p.getX(i), y=p.getY(i), z=p.getZ(i);
    const a=Math.atan2(z,x), k=1+(Math.sin(a*7+y)+Math.sin(a*13-y*2))*.045;
    p.setX(i,x*k); p.setZ(i,z*k);
  }
  cragGeo.computeVertexNormals();
  const crag = new THREE.Mesh(cragGeo, new THREE.MeshStandardMaterial({map:rockTex, roughness:1, flatShading:true}));
  crag.position.y = -3.25; scene.add(crag);

  const plaza = new THREE.Mesh(new THREE.CircleGeometry(13.5, 48), new THREE.MeshStandardMaterial({map:plazaTex, roughness:.95}));
  plaza.rotation.x = -Math.PI/2; plaza.position.y = 0.02; scene.add(plaza);

  for(let i=0;i<8;i++){
    const a = i/8*Math.PI*2 + .3;
    const x = Math.cos(a)*11.6, z = Math.sin(a)*11.6;
    const pole = new THREE.Mesh(new THREE.CylinderGeometry(.05,.07,1.9,6), new THREE.MeshStandardMaterial({color:0x1c1a16, roughness:.8}));
    pole.position.set(x, .95, z); scene.add(pole);
    const head = new THREE.Mesh(new THREE.SphereGeometry(.13,10,8), new THREE.MeshBasicMaterial({color:0xffc87a}));
    head.position.set(x, 1.95, z); scene.add(head);
    const gl2 = new THREE.Sprite(new THREE.SpriteMaterial({map:warmGlow, transparent:true, opacity:.8, depthWrite:false, blending:THREE.AdditiveBlending}));
    gl2.position.set(x, 1.95, z); gl2.scale.setScalar(1.6); scene.add(gl2);
  }
}

{
  const boxGeo = new THREE.BoxGeometry(1,1,1);
  boxGeo.translate(0,.5,0);
  const inst = new THREE.InstancedMesh(boxGeo, new THREE.MeshStandardMaterial({color:0x11141b, roughness:.95}), 260);
  const m = new THREE.Matrix4(), q = new THREE.Quaternion(), sc = new THREE.Vector3(), tp = new THREE.Vector3(), e = new THREE.Euler();
  for(let i=0;i<260;i++){
    const a = rnd()*Math.PI*2, r = 48 + Math.pow(rnd(), .7)*120;
    tp.set(Math.cos(a)*r, -6.5, Math.sin(a)*r);
    e.set(0, rnd()*Math.PI, 0); q.setFromEuler(e);
    sc.set(2.5+rnd()*4, 1.2+rnd()*4.2, 2.5+rnd()*4);
    m.compose(tp, q, sc); inst.setMatrixAt(i, m);
    inst.setColorAt(i, new THREE.Color().setHSL(.08, .12, .04+rnd()*.05));
  }
  scene.add(inst);

  const n = 210, pos = new Float32Array(n*3), col = new Float32Array(n*3);
  for(let i=0;i<n;i++){
    const a = rnd()*Math.PI*2, r = 32 + Math.pow(rnd(), .8)*140;
    pos[i*3] = Math.cos(a)*r; pos[i*3+1] = -6.2 + rnd()*5.4; pos[i*3+2] = Math.sin(a)*r;
    const w = .5+rnd()*.5;
    col[i*3]=w; col[i*3+1]=w*.66; col[i*3+2]=w*.3;
  }
  const g = new THREE.BufferGeometry();
  g.setAttribute('position', new THREE.BufferAttribute(pos,3));
  g.setAttribute('color', new THREE.BufferAttribute(col,3));
  scene.add(new THREE.Points(g, new THREE.PointsMaterial({map:emberTex, size:.9, vertexColors:true, transparent:true, opacity:.85, depthWrite:false, blending:THREE.AdditiveBlending})));
}

const tower = new THREE.Group(); scene.add(tower);

{
  const f = new THREE.Mesh(new THREE.CylinderGeometry(R_BASE+.9, R_BASE+1.6, 2.6, 36), new THREE.MeshStandardMaterial({map:rockTex, roughness:1}));
  f.position.y = -1.3; tower.add(f);
  const lip = new THREE.Mesh(new THREE.CylinderGeometry(R_BASE+1.0, R_BASE+1.0, .35, 36), new THREE.MeshStandardMaterial({map:stoneA, roughness:.9}));
  lip.position.y = .17 - .35; tower.add(lip);
}

const matStoneA = new THREE.MeshStandardMaterial({map:stoneA, bumpMap:stoneA, bumpScale:.6, roughness:.94, metalness:.02});
const matBand  = new THREE.MeshStandardMaterial({map:bandTex, roughness:.85, metalness:.08});
const matBandOpen = new THREE.MeshStandardMaterial({map:bandTex, roughness:.85, metalness:.08, side:THREE.DoubleSide});
const matBrass = new THREE.MeshStandardMaterial({color:0x8a6a2c, emissive:0x3a2708, roughness:.4, metalness:.85});

const hallByCourse = {};
HALLS.forEach(f => hallByCourse[f.c] = f);

const brickTex = tex(128,128,(g,w,h)=>{
  g.fillStyle='#544838'; g.fillRect(0,0,w,h);
  for(let i=0;i<40;i++){
    const l=.7+rnd()*.6;
    g.fillStyle='rgba('+(78*l|0)+','+(67*l|0)+','+(53*l|0)+',.55)';
    const x=rnd()*w,y=rnd()*h,s=8+rnd()*26;
    g.beginPath(); g.ellipse(x,y,s,s*.6,rnd()*3,0,7); g.fill();
  }
  for(let i=0;i<320;i++){ g.fillStyle=rnd()>.5?'rgba(0,0,0,.18)':'rgba(230,205,160,.06)'; g.fillRect(rnd()*w,rnd()*h,1.5,1.5); }
  const eg=g.createRadialGradient(w/2,h/2,w*.3,w/2,h/2,w*.74);
  eg.addColorStop(0,'rgba(0,0,0,0)'); eg.addColorStop(1,'rgba(0,0,0,.32)');
  g.fillStyle=eg; g.fillRect(0,0,w,h);
});
brickTex.wrapS = brickTex.wrapT = THREE.ClampToEdgeWrapping;

const woodTex = tex(256,256,(g,w,h)=>{
  g.fillStyle='#4a3a26'; g.fillRect(0,0,w,h);
  for(let p=0;p<8;p++){
    const y=p*32, l=.75+rnd()*.5;
    g.fillStyle='rgb('+(74*l|0)+','+(56*l|0)+','+(36*l|0)+')';
    g.fillRect(0,y+1,w,30);
    g.strokeStyle='rgba(0,0,0,.35)';
    for(let k=0;k<4;k++){ const gy=y+4+rnd()*24; g.beginPath(); g.moveTo(0,gy); g.bezierCurveTo(w*.3,gy+rnd()*4-2,w*.6,gy+rnd()*4-2,w,gy); g.stroke(); }
  }
  for(let i=0;i<500;i++){ g.fillStyle='rgba(0,0,0,.22)'; g.fillRect(rnd()*w,rnd()*h,1.4,1.4); }
});

const BPC = 24;
const FLY = 10;
const TOTAL_B = N*BPC;
const bricks = [];
const brickLast = new Float32Array(TOTAL_B).fill(-1);
const slitDefs = [];

for(let i=0;i<N;i++){
  const r = rAt(i) - .30;
  const arc = (Math.PI*2*r)/BPC;
  const slitJ = (i%7===3 && !hallByCourse[i]) ? (i*5)%BPC : -1;
  for(let j=0;j<BPC;j++){
    const a = ((j + (i%2)*.5)/BPC)*Math.PI*2;
    if(j===slitJ) slitDefs.push({c:i, a, r});
    bricks.push({a, r, y:FOUND_TOP + i*H + .48, sx:arc-.04, tint:.82+rnd()*.34, skip:j===slitJ, seed:rnd()});
  }
}
const brickMesh = new THREE.InstancedMesh(
  new THREE.BoxGeometry(1,.97,.62),
  new THREE.MeshStandardMaterial({map:brickTex, roughness:.95, metalness:.02}),
  TOTAL_B);
brickMesh.instanceMatrix.setUsage(THREE.DynamicDrawUsage);
{
  const zero = new THREE.Matrix4().makeScale(0,0,0);
  const white = new THREE.Color(1,1,1);
  for(let b=0;b<TOTAL_B;b++){ brickMesh.setMatrixAt(b, zero); brickMesh.setColorAt(b, white); }
}
brickMesh.instanceColor.setUsage(THREE.DynamicDrawUsage);
brickMesh.frustumCulled = false;
tower.add(brickMesh);

const slitMeshes = slitDefs.map(sd=>{
  const m = new THREE.Mesh(new THREE.PlaneGeometry(.5,.74),
    new THREE.MeshBasicMaterial({color:0xffc87a, transparent:true, opacity:0, depthWrite:false}));
  m.position.set(Math.cos(sd.a)*sd.r, FOUND_TOP+sd.c*H+.5, Math.sin(sd.a)*sd.r);
  m.lookAt(Math.cos(sd.a)*(sd.r+2), FOUND_TOP+sd.c*H+.5, Math.sin(sd.a)*(sd.r+2));
  m.visible = false; tower.add(m);
  return {mesh:m, c:sd.c};
});

const prefabs = [];
HALLS.forEach(fl=>{
  const grp = new THREE.Group();
  const r = rAt(fl.c) + .32;
  const band = new THREE.Mesh(new THREE.CylinderGeometry(r, r+.06, H, 32, 1, true), matBandOpen);
  band.position.y = .5; grp.add(band);
  const trimT = new THREE.Mesh(new THREE.TorusGeometry(r+.02, .055, 8, 40), matBrass);
  trimT.rotation.x = Math.PI/2; trimT.position.y = H-.03; grp.add(trimT);
  const trimB = new THREE.Mesh(new THREE.TorusGeometry(r+.06, .055, 8, 40), matBrass);
  trimB.rotation.x = Math.PI/2; trimB.position.y = .03; grp.add(trimB);
  const col = new THREE.Color(fl.color);
  fl.winMats = [];
  for(let k=0;k<4;k++){
    const a = k*Math.PI/2 + Math.PI/4;
    const wm = new THREE.MeshBasicMaterial({map:archTex, transparent:true, depthWrite:false, color:col.clone().multiplyScalar(1.6)});
    const win = new THREE.Mesh(new THREE.PlaneGeometry(.52,.78), wm);
    win.position.set(Math.cos(a)*(r+.075), .5, Math.sin(a)*(r+.075));
    win.lookAt(Math.cos(a)*(r+2), .5, Math.sin(a)*(r+2));
    grp.add(win); fl.winMats.push(wm);
    const gm = new THREE.SpriteMaterial({map:warmGlow, color:col, transparent:true, opacity:0, depthWrite:false, blending:THREE.AdditiveBlending});
    const gs = new THREE.Sprite(gm);
    gs.position.set(Math.cos(a)*(r+.35), .5, Math.sin(a)*(r+.35)); gs.scale.setScalar(1.7);
    grp.add(gs); fl.winMats.push(gm);
  }
  grp.position.y = FOUND_TOP + fl.c*H; grp.visible = false;
  tower.add(grp);
  prefabs.push({grp, c:fl.c, floor:fl});
});
for(let i=0;i<N;i++){
  if(i%6!==5 || hallByCourse[i]) continue;
  const grp = new THREE.Group();
  const ring = new THREE.Mesh(new THREE.CylinderGeometry(rAt(i)+.12, rAt(i)+.17, .22, 30), matStoneA);
  ring.position.y = .11; grp.add(ring);
  grp.position.y = FOUND_TOP + i*H; grp.visible = false;
  tower.add(grp);
  prefabs.push({grp, c:i});
}

const newelGeo = new THREE.CylinderGeometry(.4,.5,1,12);
newelGeo.translate(0,.5,0);
const newel = new THREE.Mesh(newelGeo, new THREE.MeshStandardMaterial({color:0x2b241b, roughness:1}));
newel.position.y = FOUND_TOP; newel.visible = false; tower.add(newel);

const SPC = 5, STEP_TURN = Math.PI*2/10;
const stepDefs = [];
for(let s=0;s<N*SPC;s++){
  const course = s/SPC;
  if(HALLS.some(f => course >= f.c-.15 && course < f.c+1)) continue;
  const len = 1.85;
  stepDefs.push({a:s*STEP_TURN, y:FOUND_TOP + s*(H/SPC)+.08, c:course, len, cx:.42+len/2});
}
const stepMesh = new THREE.InstancedMesh(
  new THREE.BoxGeometry(1,.13,.72),
  new THREE.MeshStandardMaterial({map:woodTex, roughness:.9}),
  stepDefs.length);
stepMesh.instanceMatrix.setUsage(THREE.DynamicDrawUsage);
{ const zero = new THREE.Matrix4().makeScale(0,0,0); for(let s=0;s<stepDefs.length;s++) stepMesh.setMatrixAt(s, zero); }
stepMesh.frustumCulled = false;
tower.add(stepMesh);
const stepLast = new Float32Array(stepDefs.length).fill(-1);

HALLS.forEach(f=>{
  const grp = new THREE.Group();
  const innerR = rAt(f.c) - .55;
  const disc = new THREE.Mesh(new THREE.CylinderGeometry(innerR, innerR, .12, 28), new THREE.MeshStandardMaterial({map:woodTex, roughness:.9}));
  disc.position.y = .06; grp.add(disc);
  const rug = new THREE.Mesh(new THREE.CylinderGeometry(1.5,1.5,.03,20), new THREE.MeshStandardMaterial({color:0x47201b, roughness:1}));
  rug.position.y = .14; grp.add(rug);
  const da = f.side==='left' ? .8 : 3.9;
  const desk = new THREE.Mesh(new THREE.BoxGeometry(.9,.95,.5), new THREE.MeshStandardMaterial({map:woodTex, roughness:.85}));
  desk.position.set(Math.cos(da)*2.3, .6, Math.sin(da)*2.3); desk.rotation.y = -da; grp.add(desk);
  const candleM = new THREE.SpriteMaterial({map:warmGlow, color:0xffc87a, transparent:true, opacity:0, depthWrite:false, blending:THREE.AdditiveBlending});
  const candle = new THREE.Sprite(candleM);
  candle.position.set(Math.cos(da)*2.3, 1.5, Math.sin(da)*2.3); candle.scale.setScalar(1.5); grp.add(candle);
  f.candle = candleM;
  grp.position.y = FOUND_TOP + f.c*H; grp.visible = false;
  tower.add(grp); f.room = grp;
});

const lantern = new THREE.PointLight(0xffb060, 55, 22, 2);
lantern.position.set(0, 2, 0); scene.add(lantern);

const flyGlows = [];
for(let k=0;k<8;k++){
  const s = new THREE.Sprite(new THREE.SpriteMaterial({map:emberTex, color:0xffc060, transparent:true, opacity:0, depthWrite:false, blending:THREE.AdditiveBlending}));
  s.scale.setScalar(1.15); scene.add(s); flyGlows.push(s);
}
const HOT = new THREE.Color(2.2,1.5,.65);
const _M = new THREE.Matrix4(), _Q = new THREE.Quaternion(), _E = new THREE.Euler(), _S = new THREE.Vector3(), _P = new THREE.Vector3(), _C = new THREE.Color();

const TOP_Y = FOUND_TOP + N*H;
const belfry = new THREE.Group();
belfry.position.y = TOP_Y; belfry.visible = false;
tower.add(belfry);
let bellPivot, bellLight, bellGlowMat;
{
  const rT = R_TOP;
  const deck = new THREE.Mesh(new THREE.CylinderGeometry(rT+.9, rT+1.05, .5, 32), matBand);
  deck.position.y = .25; belfry.add(deck);
  const deckTrim = new THREE.Mesh(new THREE.TorusGeometry(rT+.95, .07, 8, 40), matBrass);
  deckTrim.rotation.x = Math.PI/2; deckTrim.position.y = .5; belfry.add(deckTrim);
  for(let k=0;k<6;k++){
    const a = k/6*Math.PI*2;
    const colm = new THREE.Mesh(new THREE.CylinderGeometry(.20,.25,3.3,10), matStoneA);
    colm.position.set(Math.cos(a)*(rT+.15), .5+1.65, Math.sin(a)*(rT+.15));
    belfry.add(colm);
  }
  const arch = new THREE.Mesh(new THREE.CylinderGeometry(rT+.8, rT+.8, .5, 32), matBand);
  arch.position.y = 4.05; belfry.add(arch);
  const roof = new THREE.Mesh(new THREE.ConeGeometry(rT+1.25, 3.6, 12, 1), new THREE.MeshStandardMaterial({map:copperTex, roughness:.55, metalness:.35, flatShading:true}));
  roof.position.y = 4.3+1.8; belfry.add(roof);
  const spire = new THREE.Mesh(new THREE.CylinderGeometry(.05,.09,1.4,8), matBrass);
  spire.position.y = 4.3+3.6+.6; belfry.add(spire);
  const finial = new THREE.Mesh(new THREE.SphereGeometry(.2,12,10), new THREE.MeshStandardMaterial({color:0xc99f52, emissive:0x9a6f22, emissiveIntensity:.9, metalness:.9, roughness:.3}));
  finial.position.y = 4.3+3.6+1.3; belfry.add(finial);

  const prof = [[.02,0],[ .96,.02],[1.10,.10],[1.24,.22],[1.02,.42],[.90,.72],[.84,1.10],[.80,1.44],[.66,1.72],[.42,1.88],[.05,1.94]]
    .map(p => new THREE.Vector2(p[0]*.92, p[1]*.92));
  const bell = new THREE.Mesh(new THREE.LatheGeometry(prof, 30), new THREE.MeshStandardMaterial({color:0xd8a84e, emissive:0x33210a, metalness:.92, roughness:.32}));
  bellPivot = new THREE.Group(); bellPivot.position.y = 3.9; belfry.add(bellPivot);
  bell.position.y = -2.0; bellPivot.add(bell);
  const clapper = new THREE.Mesh(new THREE.SphereGeometry(.14,10,8), matBrass);
  clapper.position.y = -1.95; bellPivot.add(clapper);
  bellLight = new THREE.PointLight(0xffb85e, 60, 22, 2);
  bellLight.position.y = 2.2; belfry.add(bellLight);
  bellGlowMat = new THREE.SpriteMaterial({map:warmGlow, color:0xffc87a, transparent:true, opacity:.0, depthWrite:false, blending:THREE.AdditiveBlending});
  const bg = new THREE.Sprite(bellGlowMat); bg.position.y = 2.1; bg.scale.setScalar(7); belfry.add(bg);
}

const gateRing = new THREE.Group(); tower.add(gateRing);
const gateBits = [];
{
  const gMat = new THREE.MeshStandardMaterial({color:0xc99f52, emissive:0xa87c2a, emissiveIntensity:1.2, metalness:.8, roughness:.35});
  for(let k=0;k<22;k++){
    const b = new THREE.Mesh(new THREE.OctahedronGeometry(.13), gMat);
    gateBits.push(b); gateRing.add(b);
  }
  const halo = new THREE.Mesh(new THREE.TorusGeometry(1, .02, 6, 64),
    new THREE.MeshBasicMaterial({color:0xc99f52, transparent:true, opacity:.3, depthWrite:false, blending:THREE.AdditiveBlending}));
  halo.rotation.x = Math.PI/2; halo.name = 'halo'; gateRing.add(halo);
}

const cloudLayers = [];
[14.5, 23, 31.5, 39.5].forEach((cy, li) => {
  const layer = new THREE.Group(); layer.position.y = cy;
  for(let k=0;k<2;k++){
    const m = new THREE.Mesh(new THREE.PlaneGeometry(110,110),
      new THREE.MeshBasicMaterial({map:cloudTex, transparent:true, opacity:.34, depthWrite:false, color:0x9aa6bb, fog:false}));
    m.rotation.x = -Math.PI/2; m.rotation.z = rnd()*Math.PI*2; m.position.y = k*1.6;
    layer.add(m);
  }
  layer.userData.spin = (li%2? -1:1) * (0.006 + rnd()*0.008);
  scene.add(layer); cloudLayers.push(layer);
});

const EMBERS = reduced ? 0 : 150;
let emberGeo, emberVel = [];
if(EMBERS){
  const pos = new Float32Array(EMBERS*3);
  for(let i=0;i<EMBERS;i++){
    const a=rnd()*Math.PI*2, r=6.0+rnd()*2.4;
    pos[i*3]=Math.cos(a)*r; pos[i*3+1]=rnd()*(TOP_Y+10); pos[i*3+2]=Math.sin(a)*r;
    emberVel.push(.35+rnd()*.85);
  }
  emberGeo = new THREE.BufferGeometry();
  emberGeo.setAttribute('position', new THREE.BufferAttribute(pos,3));
  const em = new THREE.Points(emberGeo, new THREE.PointsMaterial({map:emberTex, color:0xffa860, size:.34, transparent:true, opacity:.75, depthWrite:false, blending:THREE.AdditiveBlending}));
  scene.add(em);
}

const dustPool = [];
{
  const dm = new THREE.SpriteMaterial({map:warmGlow, color:0xcbb78e, transparent:true, opacity:0, depthWrite:false});
  for(let i=0;i<36;i++){
    const s = new THREE.Sprite(dm.clone());
    s.visible = false; scene.add(s);
    dustPool.push({s, life:0, vx:0, vy:0, vz:0});
  }
}
function burst(x, y, z, n, gold){
  for(let k=0;k<n;k++){
    const d = dustPool.find(d=>d.life<=0); if(!d) return;
    d.s.visible = true; d.life = .9;
    d.s.position.set(x+(rnd()-.5)*1.4, y+rnd()*.3, z+(rnd()-.5)*1.4);
    d.s.scale.setScalar(gold? .5+rnd()*.6 : 1.1+rnd()*1.3);
    d.s.material.color.set(gold? 0xffce7a : 0x8d8272);
    d.s.material.blending = gold? THREE.AdditiveBlending : THREE.NormalBlending;
    d.vx=(rnd()-.5)*2.2; d.vy=.4+rnd()*1.2; d.vz=(rnd()-.5)*2.2;
  }
}

const shocks = [];
function shockwave3D(){
  for(let k=0;k<3;k++){
    const m = new THREE.Mesh(new THREE.TorusGeometry(1,.05,8,64),
      new THREE.MeshBasicMaterial({color:0xf0c878, transparent:true, opacity:.85, depthWrite:false, blending:THREE.AdditiveBlending}));
    m.rotation.x = Math.PI/2; m.position.y = TOP_Y + 2.2;
    m.userData = {t:-k*.22};
    scene.add(m); shocks.push(m);
  }
}

const $ = id => document.getElementById(id);
const spacer=$('tbSpacer'), chip=$('tbChip'), hint=$('tbHint'),
      fillEl=$('tbFill'), ceilEl=$('tbCeil'), altEl=$('tbAlt'), gate=$('tbGate'),
      titleEl=$('tbTitle'), labelsBox=$('tbLabels'), flash=$('tbFlash'),
      gateCap=$('gateCap'), gateText=$('gateText'), gateBtn=$('gateBtn'),
      apexCard=$('apexCard'), apexLine=$('apexLine'),
      signin=$('signin'), signinCancel=$('signinCancel'), ssoContinue=$('ssoContinue'), ssoState=$('ssoState'),
      goHallBtn=$('tbGoHall'), signoutBtn=$('tbSignout');

HALLS.forEach(f => {
  const el = document.createElement('div');
  el.className = 'fl ' + f.side;
  el.innerHTML = '<span class="dash"></span><span class="tx">'+f.title+'</span><span class="lv">'+f.lv+'</span>';
  el.addEventListener('click', () => { if(f.minRole <= ROLES[role].lvl) jumpToStation(f.slug); });
  labelsBox.appendChild(el); f.label = el;
});
HALLS.forEach(f => { f.panelEl = document.querySelector('[data-hall="'+f.slug+'"]'); });

const blockEl = id => document.querySelector('[data-block="'+id+'"]');

document.addEventListener('click', (e)=>{
  const head = e.target.closest('.desk-h');
  if(!head) return;
  const desk = head.parentElement;
  const open = desk.classList.contains('open');
  desk.parentElement.querySelectorAll(':scope > .desk.open').forEach(d => d.classList.remove('open'));
  if(!open) desk.classList.add('open');
});

function hallFooterHtml(h){
  const idx = track.stations.indexOf(h), n = track.stations.length;
  let msg, arrow = true;
  if(role === 'keeper' && idx === n-1) msg = 'the great bell waits above';
  else if(idx === n-1){ msg = 'your climb rests here'; arrow = false; }
  else msg = 'the tower climbs on';
  return 'Hall '+(idx+1)+' of '+n+' &middot; '+msg+(arrow? ' <i>&darr;</i>':'');
}

let activeKey = null, urlSlug = null;
function syncUrl(slug){
  if(slug === urlSlug) return;
  urlSlug = slug;
  history.replaceState(null, '', slug ? '?station='+slug : location.pathname);
  if(slug === 'bell'){
    apexLine.innerHTML = localStorage.getItem('bellworks.committed') === '1'
      ? 'The relief cadence is scheduled &middot; the wards follow'
      : 'The climb ends here &middot; the city listens';
  }
}

function dockHall(h){
  const body = h.panelEl.querySelector('[data-hall-body]');
  h.blocks.forEach(id => { const b = blockEl(id); if(b) body.appendChild(b); });
  body.querySelectorAll(':scope > .desk').forEach((d,i) => d.classList.toggle('open', i===0));
  body.scrollTop = 0;
  h.panelEl.querySelector('[data-hall-foot]').innerHTML = hallFooterHtml(h);
  activeKey = h.slug;
  syncUrl(h.slug);
}
function hideHalls(){
  HALLS.forEach(h => h.panelEl.classList.remove('show'));
  if(activeKey){ activeKey = null; syncUrl(null); }
}

const DWELL = 5;
let track = null;

const spacerPx = () => innerHeight*.55 + Math.max(track.U, 10)*105;
function makeTrack(rc){
  const segs = [], stations = [];
  let u = 0, c = 0;
  HALLS.forEach(f=>{
    if(f.c+1 > rc.ceil) return;
    if(f.c+1 > c){ segs.push({t:'b', u0:u, u1:u+(f.c+1-c), c0:c, c1:f.c+1, pd:segs.length>0}); u += f.c+1-c; c = f.c+1; }
    segs.push({t:'d', u0:u, u1:u+DWELL, f, built:c, apex:false}); u += DWELL;
    stations.push(f);
  });
  if(c < rc.ceil){ segs.push({t:'b', u0:u, u1:u+(rc.ceil-c), c0:c, c1:rc.ceil, pd:segs.length>0}); u += rc.ceil-c; }
  if(rc.ceil >= N){ segs.push({t:'d', u0:u, u1:u+DWELL, f:APEX, built:rc.ceil, apex:true}); u += DWELL; }
  return {U:u, segs, stations};
}
function evalTrack(tr, p){
  const u = Math.max(0, Math.min(tr.U, p*tr.U));
  for(const s of tr.segs){
    if(u > s.u1) continue;
    if(s.t==='b'){
      const k = (s.u1===s.u0) ? 1 : (u-s.u0)/(s.u1-s.u0);
      const built = s.c0+(s.c1-s.c0)*k;
      const settle = s.pd ? 1 - Math.min(1, (built-s.c0)/.8) : 0;
      return {built, st:null, dt:0, apex:false, settle};
    }
    const dt2 = (u-s.u0)/(s.u1-s.u0);
    return {built:s.built, st:s.f, dt:dt2, apex:!!s.apex, settle:Math.min(1, dt2/.35)};
  }
  const last = tr.segs[tr.segs.length-1];
  return last.t==='b' ? {built:last.c1, st:null, dt:0, apex:false, settle:0}
                      : {built:last.built, st:last.f, dt:1, apex:!!last.apex, settle:1};
}
function pOfBuilt(tr, built){
  for(const s of tr.segs)
    if(s.t==='b' && built>=s.c0 && built<=s.c1) return (s.u0 + (built-s.c0))/tr.U;
  return 1;
}
function pOfStation(slug){
  for(const s of track.segs)
    if(s.t==='d' && s.f.slug === slug) return (s.u0 + DWELL*.5)/track.U;
  return null;
}

const GATE_COPY = {
  guest:  {cap:'The register awaits', text:'The tower answers to <b>signed citizens</b>. Sign the civic register and the first hall will open to you.', btn:'Sign the register'},
  viewer: {cap:'Construction sealed',  text:'Sealed above the <b>Viewer hall</b>. The floors beyond answer to the verified bell-scribes.', btn:null},
  scribe: {cap:'Construction sealed',  text:'Sealed above the <b>Scribe hall</b>. From here up, the tower answers to the <b>Keeper</b> alone.', btn:null},
  keeper: {cap:'', text:'', btn:null}
};

function setRole(r, resetScroll){
  const prevTrack = track;
  const prevBuilt = prevTrack ? evalTrack(prevTrack, smoothP).built : 0;
  const prevAz = prevTrack ? smoothP*TURNS*Math.PI*2*(ROLES[role].ceil/N) : 0;
  role = r;
  const rc = ROLES[r];
  chip.className = 'chip '+rc.chip;
  chip.innerHTML = '<span>Standing</span><b>'+rc.label+'</b>';
  signoutBtn.hidden = (r === 'guest');
  const gc = GATE_COPY[r];
  gateCap.textContent = gc.cap;
  gateText.innerHTML = gc.text;
  gateBtn.hidden = !gc.btn;
  if(gc.btn) gateBtn.textContent = gc.btn;
  const regSub = document.querySelector('[data-register-subject]');
  const regStand = document.querySelector('[data-register-standing]');
  if(regSub) regSub.textContent = localStorage.getItem('bellworks.subject') || 'citizen of Crownspire';
  if(regStand) regStand.innerHTML = rc.reg;
  track = makeTrack(rc);
  spacer.style.height = spacerPx() + 'px';
  ceilEl.style.height = ((1 - rc.ceil/N)*100) + '%';
  HALLS.forEach(f => f.label.classList.toggle('locked', f.minRole > rc.lvl));

  const gaugeEl = document.querySelector('.tb-gauge');
  gaugeEl.querySelectorAll('.tick').forEach(el => el.remove());
  HALLS.forEach(f=>{
    const tk = document.createElement('span');
    tk.className = 'tick' + (f.c+1 > rc.ceil ? ' off' : '');
    tk.style.bottom = (((f.c+1)/N)*100) + '%';
    gaugeEl.appendChild(tk);
  });

  const gy = FOUND_TOP + rc.ceil*H + 1.1, gr = rAt(Math.min(rc.ceil, N-1))+1.25;
  gateRing.position.y = gy;
  gateBits.forEach((b,k)=>{ b.userData = {a:k/gateBits.length*Math.PI*2, r:gr}; });
  gateRing.getObjectByName('halo').scale.setScalar(gr);
  gateRing.visible = (r!=='keeper');
  hideHalls();
  if(resetScroll){
    scrollTo(0,0);
  } else if(prevTrack){

    const newP = pOfBuilt(track, Math.min(prevBuilt, rc.ceil));
    const max = Math.max(1, document.documentElement.scrollHeight - innerHeight);
    scrollTo(0, newP*max);
    smoothP = newP;
    azOffset += prevAz - newP*TURNS*Math.PI*2*(rc.ceil/N);
  }
  readScroll();
}

function setStanding(r, resetScroll){
  localStorage.setItem('bellworks.standing', r);
  setRole(r, !!resetScroll);
}

signoutBtn.addEventListener('click', () => {
  try { localStorage.removeItem('bellworks.standing'); localStorage.removeItem('bellworks.subject'); } catch(e){}
  location.href = '/logout';
});

let pendingStation = null, ssoBusy = false;
function openSignin(){
  ssoBusy = false;
  ssoState.className = 'sso-state'; ssoState.textContent = 'ready';
  ssoContinue.disabled = false; ssoContinue.textContent = 'Continue with your city pass';
  signin.classList.add('show');
}
function closeSignin(){ if(!ssoBusy) signin.classList.remove('show'); }
signinCancel.addEventListener('click', closeSignin);
signin.addEventListener('click', e => { if(e.target === signin) closeSignin(); });

ssoContinue.addEventListener('click', () => {
  if(ssoBusy) return;
  ssoBusy = true;
  ssoState.className = 'sso-state working'; ssoState.textContent = 'at the pass office';
  ssoContinue.disabled = true; ssoContinue.textContent = 'Signing you in...';

  const relay = (pendingStation && /^[a-z-]+$/.test(pendingStation))
    ? '/?station=' + pendingStation : '/?station=viewer-hall';
  location.href = '/login?RelayState=' + encodeURIComponent(relay);
});
gateBtn.addEventListener('click', () => { if(role === 'guest') openSignin(); });

let scrollAnim = null;
function cancelScrollAnim(){ if(scrollAnim){ cancelAnimationFrame(scrollAnim); scrollAnim = null; } }
function animateScrollTo(y, ms){
  cancelScrollAnim();
  if(reduced || ms<=0){
    scrollTo(0,y); readScroll(); smoothP = targetP;
    return;
  }
  const y0 = scrollY, t0 = performance.now();
  const step = tn => {
    const k = Math.min(1,(tn-t0)/ms);
    const e = k<.5 ? 2*k*k : 1-Math.pow(-2*k+2,2)/2;
    scrollTo(0, y0+(y-y0)*e);
    scrollAnim = k<1 ? requestAnimationFrame(step) : null;
  };
  scrollAnim = requestAnimationFrame(step);
}
addEventListener('wheel', cancelScrollAnim, {passive:true});
addEventListener('touchstart', cancelScrollAnim, {passive:true});

function jumpToStation(slug, instant){
  const p = pOfStation(slug);
  if(p == null) return false;
  const max = Math.max(1, document.documentElement.scrollHeight - innerHeight);
  const y = p*max;
  animateScrollTo(y, instant ? 0 : Math.min(3000, Math.max(1400, Math.abs(y-scrollY)*.55)));
  return true;
}

goHallBtn.addEventListener('click', () => {
  if(role === 'guest'){ pendingStation = null; openSignin(); return; }
  const mine = [...HALLS].reverse().find(h => h.minRole <= ROLES[role].lvl);
  if(mine) jumpToStation(mine.slug);
});

let ringT = -1, bloomPulse = 0, shakeT = 0, pendingRing = false;
function gong(){
  try{
    const A = new (window.AudioContext||window.webkitAudioContext)();
    const out = A.createGain(); out.gain.value = .16; out.connect(A.destination);
    [[164.8,4.5,.9],[219.4,3.6,.5],[329.6,2.2,.28],[82.4,6,.5]].forEach(([f,dur,amp])=>{
      const o=A.createOscillator(), g=A.createGain();
      o.type='sine'; o.frequency.value=f*(1+(Math.sin(f)*.002));
      g.gain.setValueAtTime(0,A.currentTime);
      g.gain.linearRampToValueAtTime(amp,A.currentTime+.015);
      g.gain.exponentialRampToValueAtTime(.0001,A.currentTime+dur);
      o.connect(g); g.connect(out); o.start(); o.stop(A.currentTime+dur+.1);
    });
  }catch(e){}
}
function ringBell(){
  if(ringT>=0 && ringT<1.5) return;
  ringT = 0; bloomPulse = 1; shakeT = reduced? 0 : .7;
  shockwave3D(); gong();
  flash.style.transition='none'; flash.style.opacity='.9';
  requestAnimationFrame(()=>{ flash.style.transition='opacity 1.4s ease'; flash.style.opacity='0'; });
}

const commitBtn = document.querySelector('[data-commit-ring]');
if(commitBtn) commitBtn.addEventListener('click', () => {
  if(ROLES[role].lvl < 2) return;
  pendingRing = true;
  apexLine.innerHTML = 'The relief cadence is scheduled &middot; the wards follow';
  setTimeout(()=> jumpToStation('bell'), 500);
});

let targetP = 0;
function readScroll(){
  const max = Math.max(1, document.documentElement.scrollHeight - innerHeight);
  targetP = Math.min(1, Math.max(0, scrollY/max));
}
addEventListener('scroll', readScroll, {passive:true});

let dragAz = 0, dragTarget = 0, dragging = false, lastX = 0, azOffset = 0;
addEventListener('pointerdown', e => {
  if(e.target.closest('.hall,.tb-role,.tb-gate,.tb-top,.signin,.fl,button,input,textarea,a')) return;
  dragging = true; lastX = e.clientX; canvas.classList.add('dragging');
});
addEventListener('pointermove', e => {
  if(dragging){ dragTarget += (e.clientX-lastX)*.006; lastX = e.clientX; }
  mx = (e.clientX/innerWidth-.5)*2; my = (e.clientY/innerHeight-.5)*2;
});
addEventListener('pointerup', () => { dragging=false; canvas.classList.remove('dragging'); });
let mx=0, my=0, pmx=0, pmy=0;

addEventListener('resize', () => {
  camera.aspect = innerWidth/innerHeight; camera.updateProjectionMatrix();
  renderer.setSize(innerWidth, innerHeight); composer.setSize(innerWidth, innerHeight);
  spacer.style.height = spacerPx() + 'px';
  readScroll();
});
renderer.setSize(innerWidth, innerHeight);
composer.setSize(innerWidth, innerHeight);

const ease = t => 1-Math.pow(1-t,3);
const clamp01 = t => Math.min(1,Math.max(0,t));
const lerp = (a,b,t) => a+(b-a)*t;
const smoothstep = (a,b,t) => { const x = clamp01((t-a)/(b-a)); return x*x*(3-2*x); };

let smoothP = 0, tPrev = performance.now();

function tick(tNow){
  const dt = Math.min(.05, (tNow-tPrev)/1000); tPrev = tNow;
  const t = tNow/1000;
  const rc = ROLES[role];

  smoothP += (targetP-smoothP)*(1-Math.pow(.0018,dt));
  const p = smoothP;
  const ev = evalTrack(track, p);
  const builtF = ev.built, station = ev.st, stT = ev.dt, apexSt = ev.apex;
  const builtI = Math.floor(builtF);

  dragAz += (dragTarget-dragAz)*(1-Math.pow(.002,dt));
  pmx += (mx-pmx)*(1-Math.pow(.01,dt)); pmy += (my-pmy)*(1-Math.pow(.01,dt));
  const drift = reduced? 0 : t*.018;
  const az = p*TURNS*Math.PI*2*(rc.ceil/N) + dragAz + drift + azOffset;

  const settle = Math.max(ev.settle, smoothstep(rc.ceil-.9, rc.ceil, builtF));
  const FLY_EFF = Math.max(.001, FLY*(1-settle));
  const gB = builtF*BPC;
  const capB = rc.ceil*BPC;
  let dirtyM = false, dirtyC = false;
  for(let b=0;b<TOTAL_B;b++){
    const ap = b>=capB ? 0 : clamp01((gB-b)/FLY_EFF);
    if(ap === brickLast[b]) continue;
    const def = bricks[b];
    if(def.skip){ brickLast[b] = ap; continue; }
    if(ap>=1 && brickLast[b]>=0 && brickLast[b]<1 && !reduced && (b%5===0))
      burst(Math.cos(def.a)*(def.r+.5), def.y, Math.sin(def.a)*(def.r+.5), 1, true);
    brickLast[b] = ap;
    if(ap<=0){ _M.makeScale(0,0,0); brickMesh.setMatrixAt(b,_M); dirtyM = true; continue; }
    const e2 = ease(ap);
    const aa = def.a + (1-e2)*1.15;
    const rr = def.r + (1-e2)*6.0;
    const yy = def.y + (1-e2)*4.0 + Math.sin(e2*Math.PI)*(1-e2)*2.0;
    _P.set(Math.cos(aa)*rr, yy, Math.sin(aa)*rr);
    _E.set((1-e2)*(def.seed-.5)*3.0, Math.PI/2-aa + (1-e2)*1.4, (1-e2)*(def.seed-.5)*2.0);
    _Q.setFromEuler(_E);
    _S.set(def.sx,1,1);
    _M.compose(_P,_Q,_S);
    brickMesh.setMatrixAt(b,_M); dirtyM = true;
    _C.setScalar(def.tint).lerp(HOT, 1-e2);
    brickMesh.setColorAt(b,_C); dirtyC = true;
  }
  if(dirtyM) brickMesh.instanceMatrix.needsUpdate = true;
  if(dirtyC) brickMesh.instanceColor.needsUpdate = true;

  let fg = 0;
  const b0 = Math.max(0, Math.ceil(gB-FLY_EFF)), b1 = Math.min(capB-1, TOTAL_B-1, Math.floor(gB));
  for(let b=b0;b<=b1 && fg<flyGlows.length;b++){
    const ap = clamp01((gB-b)/FLY_EFF);
    if(ap<=0 || ap>=1) continue;
    const def = bricks[b]; if(def.skip) continue;
    const e2 = ease(ap);
    const aa = def.a + (1-e2)*1.15;
    const rr = def.r + (1-e2)*6.0;
    const yy = def.y + (1-e2)*4.0 + Math.sin(e2*Math.PI)*(1-e2)*2.0;
    const s4 = flyGlows[fg++];
    s4.position.set(Math.cos(aa)*rr, yy, Math.sin(aa)*rr);
    s4.material.opacity = .18 + .72*(1-e2);
  }
  for(;fg<flyGlows.length;fg++) flyGlows[fg].material.opacity = 0;

  prefabs.forEach(pf=>{
    const ap = clamp01(builtF - pf.c);
    if(ap<=0){
      pf.grp.visible = false;
      if(pf.floor && pf.floor.room) pf.floor.room.visible = false;
      return;
    }
    pf.grp.visible = true;
    const e2 = ease(ap);
    pf.grp.position.y = (FOUND_TOP + pf.c*H) + (1-e2)*5.5;
    const s3 = .6+.4*e2;
    pf.grp.scale.set(s3,1,s3);
    if(pf.floor){
      pf.floor.winMats.forEach(m2=>{ m2.opacity = (m2.isSpriteMaterial? .5 : .95)*e2; });
      pf.floor.room.visible = true;
      pf.floor.room.position.y = pf.grp.position.y;
      pf.floor.candle.opacity = .85*e2;
    }
  });

  let dirtyS = false;
  for(let s2=0;s2<stepDefs.length;s2++){
    const d3 = stepDefs[s2];
    const ap = clamp01((builtF - d3.c)*2.5);
    if(ap === stepLast[s2]) continue;
    stepLast[s2] = ap;
    if(ap<=0){ _M.makeScale(0,0,0); stepMesh.setMatrixAt(s2,_M); dirtyS = true; continue; }
    const e2 = ease(ap);
    _P.set(Math.cos(d3.a)*d3.cx, d3.y + (1-e2)*1.4, Math.sin(d3.a)*d3.cx);
    _E.set(0, Math.PI/2-d3.a, 0); _Q.setFromEuler(_E);
    _S.set(d3.len,1,1);
    _M.compose(_P,_Q,_S);
    stepMesh.setMatrixAt(s2,_M); dirtyS = true;
  }
  if(dirtyS) stepMesh.instanceMatrix.needsUpdate = true;

  newel.visible = builtF > .3;
  if(newel.visible) newel.scale.y = Math.max(.001, (builtF-.2)*H);
  lantern.position.set(0, Math.min(FOUND_TOP + builtF*H + 1.6, TOP_Y + 2.2), 0);
  lantern.intensity = 55*clamp01(builtF*.7);

  slitMeshes.forEach(sl=>{
    const on = builtF > sl.c + .6;
    sl.mesh.visible = on;
    if(on) sl.mesh.material.opacity = .85*clamp01((builtF - sl.c - .6)*2);
  });

  const bap = rc.ceil>=N ? clamp01((builtF-(N-1.5))/1.5) : 0;
  belfry.visible = bap>0;
  if(bap>0){
    const e3 = ease(bap);
    belfry.position.y = TOP_Y + (1-e3)*6;
    belfry.scale.setScalar(.75+.25*e3);
    bellGlowMat.opacity = .34*e3;
    bellLight.intensity = 60*e3;
  }

  if(ringT>=0){
    ringT += dt;
    bellPivot.rotation.z = Math.sin(ringT*7)*0.5*Math.exp(-ringT*.9);
    if(ringT>6) ringT = -1, bellPivot.rotation.z = 0;
  }
  for(let i=shocks.length-1;i>=0;i--){
    const s3 = shocks[i]; s3.userData.t += dt;
    const st = s3.userData.t;
    if(st<0) continue;
    const k3 = st/1.6;
    if(k3>=1){ scene.remove(s3); s3.geometry.dispose(); s3.material.dispose(); shocks.splice(i,1); continue; }
    s3.scale.setScalar(1+k3*46);
    s3.material.opacity = .85*(1-k3);
  }
  bloomPulse = Math.max(0, bloomPulse-dt*.8);
  bloom.strength = .55 + bloomPulse*.9;

  const edgeY = FOUND_TOP + builtF*H;
  let lookY = Math.max(2.0, edgeY-2.2);
  let camY = lookY + 5.4;
  let rad = (22.5 - 2.0*smoothstep(0,6,builtF)) * (camera.aspect<1 ? 1.35 : 1);

  const dock = station && !apexSt ? smoothstep(0,.16,stT)*(1-smoothstep(.86,1,stT)) : 0;
  if(dock>0){
    const fy = FOUND_TOP + station.c*H + .5;
    lookY = lerp(lookY, fy, dock);
    camY = lerp(camY, fy+4.2, dock);
    rad *= (1 - .3*dock);
  }

  const a4 = Math.max((rc.ceil>=N) ? smoothstep(.985,1,p) : 0, apexSt ? smoothstep(0,.16,stT) : 0);
  lookY = lerp(lookY, TOP_Y+2.6, a4);
  camY = lerp(camY, TOP_Y+5.6, a4);
  rad = lerp(rad, 21, a4);

  const dockVis = station ? (apexSt ? smoothstep(0,.16,stT) : dock) : 0;
  const shift = dockVis * 5.2 * (camera.aspect<1 ? .25 : 1);
  const shx = Math.sin(az)*shift, shz = -Math.cos(az)*shift;
  camera.position.set(
    Math.cos(az)*rad + pmx*(reduced?0:1.0) + shx,
    camY + pmy*(reduced?0:-.7) + (shakeT>0 ? (Math.random()-.5)*shakeT*.5 : 0),
    Math.sin(az)*rad + shz
  );
  camera.lookAt(shx, lookY + (shakeT>0 ? (Math.random()-.5)*shakeT*.4 : 0), shz);
  camFill.position.copy(camera.position);
  shakeT = Math.max(0, shakeT-dt);

  if(gateRing.visible){
    gateRing.rotation.y = t*.4;
    const capped = builtF >= rc.ceil-.02;
    const gp = clamp01((builtF-(rc.ceil-6))/6);
    gateBits.forEach((b,k)=>{
      const u = b.userData;
      b.position.set(Math.cos(u.a)*u.r, Math.sin(t*2+k)*.16, Math.sin(u.a)*u.r);
      b.rotation.x = t+k; b.rotation.y = t*1.4;
      b.scale.setScalar(gp * (capped? 1.15+Math.sin(t*3+k)*.18 : .8));
      b.visible = gp>0.01;
    });
    const halo = gateRing.getObjectByName('halo');
    halo.material.opacity = gp*(capped? .45+Math.sin(t*2.4)*.12 : .18);
    halo.visible = gp>0.01;
  }

  cloudLayers.forEach(l => {
    l.rotation.y += l.userData.spin*dt;
    const fade = clamp01((Math.abs(camera.position.y - l.position.y) - 1.2)/3.2);
    l.children.forEach(m2 => { m2.material.opacity = .3*fade; });
  });
  if(EMBERS){
    const pos = emberGeo.attributes.position;
    for(let i=0;i<EMBERS;i++){
      let y2 = pos.getY(i) + emberVel[i]*dt;
      if(y2 > TOP_Y+12) y2 = -2;
      pos.setY(i, y2);
    }
    pos.needsUpdate = true;
  }
  dustPool.forEach(d=>{
    if(d.life<=0) return;
    d.life -= dt*1.4;
    if(d.life<=0){ d.s.visible=false; return; }
    d.s.position.x += d.vx*dt; d.s.position.y += d.vy*dt; d.s.position.z += d.vz*dt;
    d.vy -= dt*1.6;
    d.s.material.opacity = Math.min(.7, d.life);
  });

  titleEl.style.opacity = String(clamp01(1-p*16));
  hint.style.opacity = p>.03 ? '0' : '1';
  fillEl.style.height = (builtF/N*100).toFixed(1)+'%';
  const deg = ((az%(Math.PI*2))*180/Math.PI+360)%360;
  let active = null;
  for(const f of HALLS) if(f.c < builtF) active = f;
  const altTitle = (station && stT>.1) ? (station.bell ? 'The Great Bell' : station.title)
    : (builtI<=0 ? 'Ground' : (active? 'Above '+active.title : 'Course '+builtI));
  altEl.innerHTML = '<b>'+altTitle+'</b>'
    +'<span>'+(builtI*7)+' ft &middot; '+Math.round(p*100)+'%</span>'
    +'<span class="deg">'+String(Math.round(deg)).padStart(3,'0')+'&deg;</span>';
  altEl.style.opacity = (station && stT>.03 && !station.bell) ? '0' : '1';

  const v = new THREE.Vector3();
  HALLS.forEach(f=>{
    const built = f.c < builtF;
    const fy = FOUND_TOP + f.c*H + .5;
    if(!built){ f.label.style.opacity = 0; return; }
    v.set(Math.cos(az)*(rAt(f.c)+.4), fy, Math.sin(az)*(rAt(f.c)+.4)).project(camera);
    if(v.z>1){ f.label.style.opacity = 0; return; }
    const sx = (v.x*.5+.5)*innerWidth, sy = (-v.y*.5+.5)*innerHeight;
    f.label.style.left = '0'; f.label.style.top = '0';
    f.label.style.transform = f.side==='left'
      ? 'translate('+(sx-120)+'px,'+(sy-8)+'px) translateX(-100%)'
      : 'translate('+(sx+120)+'px,'+(sy-8)+'px)';
    const vis = clamp01(1.3-Math.abs(fy-lookY)/10) * clamp01((sy-70)/60) * clamp01((innerHeight-90-sy)/60);
    f.label.style.opacity = vis.toFixed(2);
  });

  if(station && !station.bell){
    if(activeKey !== station.slug) dockHall(station);
    station.panelEl.classList.toggle('show', stT>.03 && stT<.985);
  } else {
    hideHalls();
  }

  const apexShow = !!(station && station.bell && stT>.05);
  apexCard.classList.toggle('show', apexShow);
  if(apexShow && urlSlug !== 'bell') syncUrl('bell');
  if(pendingRing && station && station.bell && stT>.15){
    pendingRing = false;
    ringBell();
  }

  const capped = builtF >= rc.ceil-.35 && role!=='keeper';
  gate.classList.toggle('show', capped && p>.85 && !signin.classList.contains('show'));

  composer.render();
  requestAnimationFrame(tick);
}

setRole(role, false);
readScroll();

const wantStation = new URLSearchParams(location.search).get('station');
function honorStation(){
  if(!wantStation) return;
  requestAnimationFrame(() => requestAnimationFrame(() => {
    if(role === 'guest'){
      pendingStation = wantStation;
      openSignin();
    } else if(!jumpToStation(wantStation, true)){

      const max = Math.max(1, document.documentElement.scrollHeight - innerHeight);
      animateScrollTo(max, 0);
    }
  }));
}

fetch('/api/standing', {credentials:'same-origin', headers:{'Accept':'application/json'}})
  .then(r => r.ok ? r.json() : null)
  .then(d => {
    const mapped = (d && ROLES[d.role]) ? d.role : 'guest';
    if(d && d.authed){
      const subject = d.displayName || d.email || '';
      if(subject) localStorage.setItem('bellworks.subject', subject);
    } else {
      try { localStorage.removeItem('bellworks.subject'); } catch(e){}
    }
    setStanding(mapped, false);
    honorStation();
  })
  .catch(honorStation);

requestAnimationFrame(tick);
