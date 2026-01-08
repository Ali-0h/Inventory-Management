async function requireAuth(){ const user = await me(); if(!user){ location.href = 'login.html'; return null; } return user; }
async function loadDashboard(){ const user = await requireAuth(); if(!user) return; document.getElementById('userName').textContent = user.name;
  const items = await api('/items');
  const low = await api('/alerts/low-stock');
  document.getElementById('kpiItems').textContent = items.length;
  document.getElementById('kpiLow').textContent = low.length;
  let onhand = 0; try { items.forEach(i=>{onhand += (i.on_hand||0)});} catch {}
  document.getElementById('kpiOnHand').textContent = onhand;
  const today = new Date().toISOString().slice(0,10);
  const mv = await api(`/stock/movements?date_from=${today} 00:00:00`);
  document.getElementById('kpiMov').textContent = mv.length;
  const tbody = document.querySelector('#lowStock tbody'); tbody.innerHTML='';
  low.forEach(r=>{ const tr=document.createElement('tr'); tr.innerHTML = `<td>${r.sku}</td><td>${r.name}</td><td>${r.on_hand}</td><td>${r.min_stock}</td>`; tbody.appendChild(tr); });
  
  // Charts
  const catData={}, topItems=[];
  items.forEach(i=>{
    const cat=i.category||'Other';
    catData[cat]=(catData[cat]||0)+(i.on_hand||0);
    topItems.push({name:i.name, value:(i.on_hand||0)*i.price});
  });
  topItems.sort((a,b)=>b.value-a.value);
  new Chart(document.getElementById('chartCategory'),{type:'doughnut',data:{labels:Object.keys(catData),datasets:[{data:Object.values(catData),backgroundColor:['#0ea5e9','#14b8a6','#8b5cf6','#f59e0b','#ef4444','#10b981','#ec4899','#6366f1']}]},options:{plugins:{legend:{position:'right'}}}});
  new Chart(document.getElementById('chartTop'),{type:'bar',data:{labels:topItems.slice(0,5).map(i=>i.name.slice(0,20)),datasets:[{label:'Value (₱)',data:topItems.slice(0,5).map(i=>i.value),backgroundColor:'#0ea5e9'}]},options:{indexAxis:'y',plugins:{legend:{display:false}}}});
}
async function doLogin(e){ e.preventDefault(); const email=document.getElementById('email').value; const password=document.getElementById('password').value; try{ await api('/auth/login',{method:'POST', body:{email,password}}); location.href = 'index.html'; }catch(err){ alert(err.message);} }
