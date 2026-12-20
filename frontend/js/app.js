const toggle=document.querySelector("#toggle"),nav=document.querySelector("#nav");
toggle.addEventListener("click",()=>{const open=nav.classList.toggle("open");toggle.setAttribute("aria-expanded",String(open));});
document.querySelector("#year").textContent=new Date().getFullYear();
