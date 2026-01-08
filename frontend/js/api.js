const API_BASE = 'http://localhost/Inventory-system/backend/public';
async function api(path, {method='GET', body, headers}={}){
  const opts = { method, credentials: 'include', headers: {'Content-Type':'application/json', ...(headers||{})} };
  if (body) opts.body = JSON.stringify(body);
  const res = await fetch(API_BASE + path, opts);
  if (!res.ok) throw new Error((await res.json().catch(()=>({}))).error || res.statusText);
  return res.headers.get('Content-Type')?.includes('application/json') ? res.json() : res.text();
}
async function me(){ try { const r = await api('/auth/me'); return r.user; } catch { return null; } }
