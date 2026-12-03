/* PatoTech Systems website
   Configure SUPABASE_URL and SUPABASE_ANON_KEY to enable cloud storage.
   Never put a Supabase service_role key in browser code. */
const SUPABASE_URL = "";
const SUPABASE_ANON_KEY = "";
const WHATSAPP_NUMBER = "254725096952";
let db = null;
if (SUPABASE_URL && SUPABASE_ANON_KEY && window.supabase) {
  db = window.supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY);
}
const $ = (s, root=document) => root.querySelector(s);
const nav = $("#mainNav");
$("#menuToggle")?.addEventListener("click",()=>nav.classList.toggle("open"));
nav?.querySelectorAll("a").forEach(a=>a.addEventListener("click",()=>nav.classList.remove("open")));
document.querySelectorAll("[data-scroll]").forEach(b=>b.addEventListener("click",()=>$(b.dataset.scroll)?.scrollIntoView({behavior:"smooth"})));
$("#year").textContent = new Date().getFullYear();
const modal=$("#repairModal");
function showRepair(){modal.classList.add("open");modal.setAttribute("aria-hidden","false")}
function hideRepair(){modal.classList.remove("open");modal.setAttribute("aria-hidden","true")}
$("#openRepair")?.addEventListener("click",showRepair);
$("#closeRepair")?.addEventListener("click",hideRepair);
modal?.addEventListener("click",e=>{if(e.target===modal)hideRepair()});
document.addEventListener("keydown",e=>{if(e.key==="Escape")hideRepair()});
function whatsapp(text){window.open("https://wa.me/"+WHATSAPP_NUMBER+"?text="+encodeURIComponent(text),"_blank","noopener")}
document.querySelectorAll("[data-product]").forEach(b=>b.addEventListener("click",()=>whatsapp("Hello PatoTech Systems, I would like to enquire about "+b.dataset.product+". Please share availability and pricing.")));
async function saveRequest(table,payload){
  if(db){const {error}=await db.from(table).insert(payload);if(error)throw error;return "saved"}
  const key="patotech_"+table;const entries=JSON.parse(localStorage.getItem(key)||"[]");entries.unshift({...payload,id:crypto.randomUUID?.()||String(Date.now()),created_at:new Date().toISOString()});localStorage.setItem(key,JSON.stringify(entries));return "local";
}
$("#contactForm")?.addEventListener("submit",async e=>{
  e.preventDefault();const form=e.currentTarget;const data=Object.fromEntries(new FormData(form).entries());const status=$("#contactStatus");const btn=form.querySelector("button[type=submit]");btn.disabled=true;btn.textContent="Sending...";
  try{await saveRequest("enquiries",{...data,status:"new"});status.textContent=db?"Thank you. Your enquiry has been received.":"Enquiry saved on this device. Opening WhatsApp so you can send it to our team.";if(!db)whatsapp("Hello PatoTech Systems. New enquiry from "+data.name+" ("+data.phone+"). Service: "+data.service+". Message: "+data.message);form.reset();}
  catch(err){status.textContent="We couldn't save the enquiry online. Please contact us on WhatsApp.";whatsapp("Hello PatoTech Systems. I need help: "+data.message);}
  finally{btn.disabled=false;btn.innerHTML='Send enquiry <span>→</span>';}
});
$("#repairForm")?.addEventListener("submit",async e=>{
  e.preventDefault();const form=e.currentTarget;const data=Object.fromEntries(new FormData(form).entries());const status=$("#repairStatus");const btn=form.querySelector("button");btn.disabled=true;btn.textContent="Submitting...";
  try{await saveRequest("repair_requests",{...data,status:"received"});status.textContent=db?"Repair request received. We will contact you.":"Request saved on this device. Opening WhatsApp to confirm with our team.";if(!db)whatsapp("Hello PatoTech Systems, repair booking request. Name: "+data.name+". Phone: "+data.phone+". Device: "+data.device+". Problem: "+data.issue);form.reset();setTimeout(hideRepair,1600);}
  catch(err){status.textContent="Unable to submit online. Please contact us via WhatsApp.";whatsapp("Hello, I need a repair. "+data.issue);}
  finally{btn.disabled=false;btn.textContent="Submit repair request →";}
});