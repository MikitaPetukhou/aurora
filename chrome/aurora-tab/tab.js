'use strict';
const $ = selector => document.querySelector(selector);
const defaults = [
  ['ChatGPT','https://chatgpt.com/'],
  ['GitHub','https://github.com/'],
  ['Gmail','https://mail.google.com/'],
  ['Calendar','https://calendar.google.com/'],
  ['YouTube','https://www.youtube.com/']
];
const paths = [
  'M12 3C6 3 2 6.7 2 11.5c0 2.4 1 4.4 3 6L4 21l5-1.6c1 .3 2 .5 3 .5 6 0 10-3.6 10-8.4S18 3 12 3ZM7 11h.3m4.5 0h.3m4.5 0h.3',
  'M9 22v-3.7c0-1 .2-1.5.7-2C6 16 3 14.5 3 9.5c0-1.5.6-2.8 1.6-3.8-.4-1-.3-2.2.1-3.5 1.6 0 3 .7 4.1 1.4a15 15 0 0 1 6.4 0c1.1-.7 2.5-1.4 4.1-1.4.4 1.3.5 2.5.1 3.5 1 1 1.6 2.3 1.6 3.8 0 5-3 6.5-6.7 6.8.5.5.7 1 .7 2V22M9 19c-5 1.6-4-3-7-3',
  'M2 6q0-2 2-2h16q2 0 2 2v12q0 2-2 2H4q-2 0-2-2ZM3 6l9 7 9-7',
  'M5 5h14q2 0 2 2v12q0 2-2 2H5q-2 0-2-2V7q0-2 2-2ZM7 3v4m10-4v4M3 10h18M8 14h1m3 0h1m3 0h1m-9 3h1m3 0h1',
  'M2 12Q2 6 4 5.5q8-1 16 0 2 .5 2 6.5t-2 6.5q-8 1-16 0Q2 18 2 12ZM10 9l5 3-5 3Z'
];
const phrases=[
 ['平常心','Сохраняй спокойствие независимо от обстоятельств.','Stay calm, whatever the circumstances.'],
 ['一期一会','Цени эту встречу. Она неповторима.','Treasure this encounter. It comes only once.'],
 ['急がば回れ','Спешишь — выбирай надёжный путь.','When in a hurry, take the sure path.'],
 ['七転び八起き','Семь раз упади, восемь раз встань.','Fall seven times, stand up eight.'],
 ['初心忘るべからず','Помни, с чего начинал.','Remember what it was like to be a beginner.'],
 ['継続は力なり','Сила в постоянстве.','There is strength in consistency.'],
 ['雨降って地固まる','После дождя земля становится крепче.','After the rain, the ground grows firmer.'],
 ['石の上にも三年','Терпение приносит плоды.','Patience bears fruit.'],
 ['温故知新','Изучай прошлое, чтобы открывать новое.','Study the past to discover something new.'],
 ['足るを知る','Знай, когда тебе достаточно.','Know when you have enough.']
];
let prefs={lang:'ru',mode:'daily'};
try {
  const saved=JSON.parse(localStorage.getItem('auroraPrefs'));
  if(saved?.lang==='en') prefs.lang='en';
  if(saved?.mode==='fixed') prefs.mode='fixed';
} catch {}
const tr=(ru,en)=>prefs.lang==='en'?en:ru;
function localize(){
  $('html').lang=prefs.lang;
  document.title=tr('Новая вкладка','New Tab');
  const search=$('#search input');
  search.placeholder=tr('Поиск в Google','Search Google');
  search.setAttribute('aria-label',search.placeholder);
  $('#search button').setAttribute('aria-label',tr('Найти','Search'));
  $('nav').setAttribute('aria-label',tr('Быстрые ссылки','Shortcuts'));
  $('#edit').title=tr('Настройки','Settings');
  $('#edit').setAttribute('aria-label',$('#edit').title);
  for(const [id,ru,en] of [
    ['heading','Настройки','Settings'],['languageLabel','Язык','Language'],
    ['phraseLabel','Фраза','Quote'],['daily','Менять каждый день','Change daily'],
    ['fixed','Всегда 平常心','Always 平常心'],['shortcuts','Быстрые ссылки','Shortcuts'],
    ['hint','Оставь строку пустой, чтобы скрыть ссылку.','Leave a row blank to hide a shortcut.'],
    ['reset','Сбросить ссылки','Reset links'],['cancel','Отмена','Cancel'],['save','Сохранить','Save']
  ]) $('#'+id).textContent=tr(ru,en);
}
localize();
let timer;
function tick(){
  clearTimeout(timer);
  const now=new Date();
  $('#clock').textContent=now.toTimeString().slice(0,5);
  $('#clock').dateTime=now.toISOString();
  $('#date').textContent=now.toLocaleDateString(tr('ru-RU','en-GB'),{weekday:'long',day:'numeric',month:'long'});
  const day=(Date.UTC(now.getFullYear(),now.getMonth(),now.getDate())-Date.UTC(2026,11,27))/86400000;
  const n=phrases.length;
  const phrase=phrases[prefs.mode==='fixed'?0:(day%n+n)%n];
  $('footer span').textContent=phrase[0];
  $('footer p').textContent=tr(phrase[1],phrase[2]);
  timer=setTimeout(tick,60010-now.getSeconds()*1000-now.getMilliseconds());
}
tick();
document.addEventListener('visibilitychange',()=>{if(!document.hidden)tick()});
function clean(name,address){
  name=name.trim(); address=address.trim();
  if(!name && !address) return ['',''];
  if(!address || !name || !/^https?:\/\//i.test(address)) throw Error();
  const url=new URL(address);
  if(url.username || url.password) throw Error();
  return [name,url.href];
}
let links=defaults;
try {
  const saved=JSON.parse(localStorage.getItem('links'));
  if(saved?.length===5) links=saved.map(pair=>clean(...pair));
} catch {}
function render(){
  $('nav').replaceChildren();
  for(const [name,url] of links){
    if(!name) continue;
    const a=document.createElement('a'),icon=document.createElement('i'),label=document.createElement('span');
    a.href=url; a.title=name+' · '+new URL(url).hostname;
    a.rel='noreferrer'; icon.setAttribute('aria-hidden','true');
    const idx=defaults.findIndex(pair=>new URL(pair[1]).hostname===new URL(url).hostname);
    if(idx<0) icon.textContent=Array.from(name)[0].toUpperCase();
    else icon.innerHTML='<svg viewBox="0 0 24 24"><path d="'+paths[idx]+'"/></svg>';
    label.textContent=name; a.append(icon,label); $('nav').append(a);
  }
}
render();
function populate(data){
  $('#error').textContent='';
  $('#rows').replaceChildren();
  data.forEach((pair,index)=>{
    const row=document.createElement('div'); row.className='row';
    pair.forEach((value,i)=>{
      const input=document.createElement('input');
      input.value=value; input.placeholder=i?'https://…':tr('Название','Name');
      input.maxLength=i?2048:24;
      input.setAttribute('aria-label',(i?tr('Адрес ','URL '):tr('Название ','Name '))+(index+1));
      row.append(input);
    });
    $('#rows').append(row);
  });
}
$('#edit').onclick=()=>{$('#lang').value=prefs.lang; $('#mode').value=prefs.mode; populate(links);$('dialog').showModal()};
$('#cancel').onclick=()=>$('dialog').close();
$('#reset').onclick=()=>populate(defaults);
$('#settings').onsubmit=e=>{
  e.preventDefault();
  const data=[];
  for(const row of document.querySelectorAll('.row')){
    try{data.push(clean(row.children[0].value,row.children[1].value))}
    catch{$('#error').textContent=tr('Строка ','Row ')+(data.length+1)+tr('. Укажи название и адрес с https:// или http://.','. Enter a name and a URL starting with https:// or http://.');return}
  }
  const next={lang:$('#lang').value,mode:$('#mode').value};
  try{
    localStorage.setItem('links',JSON.stringify(data));
    localStorage.setItem('auroraPrefs',JSON.stringify(next));
  }
  catch{$('#error').textContent=tr('Не удалось сохранить настройки.','Could not save settings.');return}
  prefs=next; localize(); tick(); links=data; render(); $('dialog').close();
};
$('#search').onsubmit=e=>{
  const field=e.currentTarget.elements.q;
  field.value=field.value.trim();
  if(!field.value)e.preventDefault();
};
document.addEventListener('keydown',e=>{
  if(e.key==='/'&&!e.metaKey&&!e.ctrlKey&&!e.altKey&&!$('dialog').open&&e.target.tagName!=='INPUT'){
    e.preventDefault(); $('#search input').focus();
  }
});
