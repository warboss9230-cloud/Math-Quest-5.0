export const defaults={name:"Player",level:"Nursery",xp:0,coins:100,trophies:0,streak:0,happiness:70,pet:"🐼",matches:0,best:0,questions:0,lastScore:0,completedLessons:[]};
let saved={};try{saved=JSON.parse(localStorage.getItem("mathQuest5")||"{}")}catch{}
export const state={...defaults,...saved};
export function save(){localStorage.setItem("mathQuest5",JSON.stringify(state));updateUI()}
export function updateUI(){
 const map={xp:state.xp,coins:state.coins,trophies:state.trophies,streak:state.streak,happiness:state.happiness,pet:state.pet,playerName:state.name,selectedLevel:state.level,profileXP:state.xp,matches:state.matches,bestScore:state.best};
 Object.entries(map).forEach(([id,v])=>{const el=document.getElementById(id);if(el)el.textContent=v});
 const hb=document.getElementById("happinessBar");if(hb)hb.style.width=state.happiness+"%";
 const mb=document.getElementById("missionBar");if(mb)mb.style.width=Math.min(100,state.questions/5*100)+"%";
 const mt=document.getElementById("missionText");if(mt)mt.textContent=Math.min(5,state.questions)+" / 5 completed";
}