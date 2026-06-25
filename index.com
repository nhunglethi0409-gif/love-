<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Yêu cục mỡ béo 💕</title>
<link href="https://fonts.googleapis.com/css2?family=Dancing+Script:wght@700&display=swap" rel="stylesheet">
<style>
  *{margin:0;padding:0;box-sizing:border-box}
  html,body{width:100%;height:100%;overflow:hidden}
  body{
    background:radial-gradient(ellipse at 50% 60%,#1a0020 0%,#0d0010 70%);
    display:flex;flex-direction:column;
    align-items:center;justify-content:center;
    font-family:'Dancing Script',cursive,serif;
    min-height:100vh;position:relative;
  }
  canvas#particles{
    position:fixed;top:0;left:0;
    width:100%;height:100%;
    pointer-events:none;z-index:0;
  }
  #heart-wrap{
    position:relative;z-index:2;
    width:280px;height:280px;
    display:flex;align-items:center;justify-content:center;
  }
  svg#heart{
    animation:heartbeat 1.4s ease-in-out infinite;
    filter:drop-shadow(0 0 20px #ff4488cc);
  }
  @keyframes heartbeat{
    0%  {transform:scale(1);    filter:drop-shadow(0 0 14px #ff4488bb)}
    14% {transform:scale(1.12); filter:drop-shadow(0 0 30px #ff44aaff)}
    28% {transform:scale(1);    filter:drop-shadow(0 0 14px #ff4488bb)}
    42% {transform:scale(1.07); filter:drop-shadow(0 0 24px #ff44aaff)}
    70% {transform:scale(1);    filter:drop-shadow(0 0 14px #ff4488bb)}
    100%{transform:scale(1);    filter:drop-shadow(0 0 14px #ff4488bb)}
  }
  #text-block{
    position:relative;z-index:2;
    text-align:center;margin-top:20px;
  }
  #main-text{
    font-size:clamp(32px,8vw,52px);
    font-weight:700;color:#fff;
    letter-spacing:1px;
    animation:glow 2.8s ease-in-out infinite alternate;
    text-shadow:0 0 20px #ff88bbcc,0 0 40px #ff448866;
  }
  #sub-text{
    margin-top:10px;
    font-size:clamp(18px,4.5vw,26px);
    color:#ffaad4cc;
    letter-spacing:2px;
    animation:fadeinup 1.8s ease forwards;
    opacity:0;
  }
  @keyframes glow{
    from{text-shadow:0 0 16px #ff88bbaa,0 0 32px #ff448844}
    to  {text-shadow:0 0 32px #ff88ffcc,0 0 64px #ff448899}
  }
  @keyframes fadeinup{
    from{opacity:0;transform:translateY(14px)}
    to  {opacity:1;transform:translateY(0)}
  }
  .sparkle{
    position:fixed;border-radius:50%;background:#fff;
    animation:twinkle 2s ease-in-out infinite;pointer-events:none;z-index:1;
  }
  @keyframes twinkle{
    0%,100%{opacity:.1;transform:scale(.7)}
    50%    {opacity:1; transform:scale(1.3)}
  }
</style>
</head>
<body>

<canvas id="particles"></canvas>

<div id="heart-wrap">
  <svg id="heart" viewBox="0 0 200 180" width="250" height="250" xmlns="http://www.w3.org/2000/svg">
    <defs>
      <radialGradient id="hg" cx="50%" cy="35%" r="65%">
        <stop offset="0%"   stop-color="#ff88cc"/>
        <stop offset="55%"  stop-color="#ff2266"/>
        <stop offset="100%" stop-color="#990033"/>
      </radialGradient>
      <radialGradient id="hshine" cx="38%" cy="28%" r="30%">
        <stop offset="0%"   stop-color="#ffffff" stop-opacity="0.55"/>
        <stop offset="100%" stop-color="#ffffff" stop-opacity="0"/>
      </radialGradient>
    </defs>
    <path d="M100 160 C60 135,10 105,10 65 C10 35,30 15,55 15 C72 15,87 25,100 42 C113 25,128 15,145 15 C170 15,190 35,190 65 C190 105,140 135,100 160 Z"
      fill="url(#hg)" stroke="#ff1155" stroke-width="1.5"/>
    <path d="M100 160 C60 135,10 105,10 65 C10 35,30 15,55 15 C72 15,87 25,100 42 C113 25,128 15,145 15 C170 15,190 35,190 65 C190 105,140 135,100 160 Z"
      fill="url(#hshine)"/>
    <text x="100" y="98" text-anchor="middle" font-size="40" fill="#fff" opacity="0.85" font-family="serif">♡</text>
  </svg>
</div>

<div id="text-block">
  <div id="main-text">Yêu cục mỡ béo 💕</div>
  <div id="sub-text">Yêu cục mỡ béo 🌹</div>
</div>

<script>
const canvas = document.getElementById('particles');
const ctx = canvas.getContext('2d');

function resize(){
  canvas.width  = window.innerWidth;
  canvas.height = window.innerHeight;
}
resize();
window.addEventListener('resize', resize);

const hearts = ['♥','❤','💕','♡','🌸'];
const NUM = 60;
const particles = [];
function rand(a,b){return Math.random()*(b-a)+a;}

for(let i=0;i<NUM;i++){
  particles.push({
    x: rand(0, window.innerWidth),
    y: rand(-40, window.innerHeight),
    size:  rand(10,24),
    speed: rand(0.4,1.4),
    drift: rand(-0.3,0.3),
    opacity: rand(0.15,0.7),
    char:  hearts[Math.floor(Math.random()*hearts.length)],
    phase: rand(0,Math.PI*2),
    hue:   rand(310,360)
  });
}

function draw(){
  ctx.clearRect(0,0,canvas.width,canvas.height);
  const t = performance.now()/1000;
  particles.forEach(p=>{
    p.y -= p.speed;
    p.x += p.drift + Math.sin(t*0.9+p.phase)*0.5;
    if(p.y < -40){
      p.y = canvas.height+10;
      p.x = rand(0,canvas.width);
    }
    ctx.save();
    ctx.globalAlpha = p.opacity*(0.6+0.4*Math.sin(t*1.3+p.phase));
    ctx.font = `${p.size}px serif`;
    ctx.fillStyle = `hsl(${p.hue},90%,72%)`;
    ctx.fillText(p.char, p.x, p.y);
    ctx.restore();
  });
  requestAnimationFrame(draw);
}
draw();

const sparkles=[
  {top:'10%',left:'7%',  size:4,delay:'0s'},
  {top:'17%',left:'89%', size:3,delay:'0.5s'},
  {top:'52%',left:'4%',  size:5,delay:'1s'},
  {top:'68%',left:'93%', size:3,delay:'0.3s'},
  {top:'83%',left:'14%', size:4,delay:'0.8s'},
  {top:'28%',left:'82%', size:5,delay:'1.2s'},
  {top:'88%',left:'76%', size:3,delay:'0.6s'},
];
sparkles.forEach(s=>{
  const el=document.createElement('div');
  el.className='sparkle';
  el.style.cssText=`top:${s.top};left:${s.left};width:${s.size}px;height:${s.size}px;animation-delay:${s.delay}`;
  document.body.appendChild(el);
});
</script>
</body>
</html>
