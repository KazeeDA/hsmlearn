document.addEventListener('DOMContentLoaded',()=>{const io=new IntersectionObserver(es=>es.forEach(e=>{if(e.isIntersecting)e.target.classList.add('show')}),{threshold:.08});document.querySelectorAll('.reveal').forEach(e=>io.observe(e));document.querySelectorAll('.eye').forEach(b=>b.addEventListener('click',()=>{const i=document.getElementById(b.dataset.target);i.type=i.type==='password'?'text':'password';b.textContent=i.type==='password'?'◉':'◌'}));document.querySelectorAll('[data-tilt]').forEach(c=>{c.addEventListener('mousemove',e=>{const r=c.getBoundingClientRect(),x=e.clientX/r.width-r.left/r.width-.5,y=e.clientY/r.height-r.top/r.height-.5;c.style.transform=`perspective(800px) rotateX(${y*-3}deg) rotateY(${x*4}deg) translateY(-3px)`});c.addEventListener('mouseleave',()=>c.style.transform='')})});
document.addEventListener('DOMContentLoaded',()=>{
  const form=document.getElementById('quizForm');
  if(!form)return;
  const radios=[...form.querySelectorAll('input[type="radio"]')];
  const count=document.getElementById('answeredCount');
  const bar=document.getElementById('quizProgressBar');
  const update=()=>{
    const names=new Set(radios.filter(r=>r.checked).map(r=>r.name));
    const total=new Set(radios.map(r=>r.name)).size;
    const done=names.size;
    if(count)count.textContent=done;
    if(bar)bar.style.width=(total?Math.round(done/total*100):0)+'%';
  };
  radios.forEach(r=>r.addEventListener('change',update));
  update();
});
