/* =====================================================================
   motorvia.js — Interface da versão 2.
   Só trata de desenhar e animar. Ler e gravar dados é sempre feito pela
   API Flask (/v2/api/...), que valida e executa o SQL em database_v2.py.
   ===================================================================== */

/* ---------- dados de arranque (injetados pelo Flask) ---------- */
const ARRANQUE = JSON.parse(document.getElementById('arranque').textContent);
let T = ARRANQUE.tabelas;           // cache: veiculos, clientes, testdrives_pendentes
const ENUM = ARRANQUE.enum;         // combustivel, estadoVeiculo, estadoTestdrive

/* ---------- utilitários ---------- */
const $ = s => document.querySelector(s);
const esc = s => String(s ?? '').replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const eur = n => Number(n).toLocaleString('pt-PT',{maximumFractionDigits:0}) + ' €';
const km = n => Number(n).toLocaleString('pt-PT') + ' km';
const pad = n => String(n).padStart(2,'0');
const today = () => { const d=new Date(); return `${d.getFullYear()}-${pad(d.getMonth()+1)}-${pad(d.getDate())}`; };
const fmtDate = s => { if(!s) return ''; const [d,t]=s.split(' '); const [y,m,dd]=d.split('-'); return `${dd}/${m}/${y}`+(t?` ${t}`:''); };

const veiculo = id => T.veiculos.find(v=>v.id===id);
const cliente = id => T.clientes.find(c=>c.id===id);
const nomeVeiculo = v => `${v.marca} ${v.modelo}`;

/* ---------- ligação à API Flask ---------- */
async function api(metodo, caminho, corpo){
  const r = await fetch(API + caminho, {
    method: metodo,
    headers: corpo ? {'Content-Type':'application/json'} : {},
    body: corpo ? JSON.stringify(corpo) : undefined,
  });
  let j;
  try { j = await r.json(); } catch { throw new Error(`Erro ${r.status} no servidor.`); }
  if (j.sql && j.sql.length) sql(j.sql.join('\n\n'));
  if (!r.ok) throw new Error(j.erro || `Erro ${r.status}`);
  return j.dados;
}
const qs = o => {
  const p = new URLSearchParams();
  Object.entries(o).forEach(([k,v]) => { if (v !== '' && v != null) p.set(k, v); });
  const s = p.toString(); return s ? '?' + s : '';
};
/* Volta a carregar a cache depois de qualquer alteração */
async function recarregar(){ T = await api('GET','/tabelas'); }
/* Executa uma escrita e atualiza a cache */
async function gravar(metodo, caminho, corpo){ const r = await api(metodo, caminho, corpo); await recarregar(); return r; }

const DB = {
  pesquisarStock: f => api('GET', '/stock' + qs(f)),
  detalhe: id => api('GET', `/veiculos/${id}`),
  testdrivesCliente: idc => api('GET', `/clientes/${idc}/testdrives`),
  comprasCliente: idc => api('GET', `/clientes/${idc}/compras`),
  agendarTestdrive: t => gravar('POST', '/testdrives', t),
  cancelarTestdrive: (id, idc) => gravar('POST', `/testdrives/${id}/cancelar`, {cliente_id: idc}),
  painel: () => api('GET', '/painel'),
  listarStock: f => api('GET', '/gestao/stock' + qs(f)),
  guardarVeiculo: v => v.id ? gravar('PUT', `/veiculos/${v.id}`, v) : gravar('POST', '/veiculos', v),
  eliminarVeiculo: id => gravar('DELETE', `/veiculos/${id}`),
  mudarEstadoVeiculo: (id, estado) => gravar('PATCH', `/veiculos/${id}/estado`, {estado}),
  listarTestdrives: f => api('GET', '/testdrives' + qs(f)),
  mudarEstadoTestdrive: (id, estado) => gravar('PATCH', `/testdrives/${id}`, {estado}),
  listarVendas: () => api('GET', '/vendas'),
  registarVenda: v => gravar('POST', '/vendas', v),
  anularVenda: id => gravar('POST', `/vendas/${id}/anular`),
  listarClientes: () => api('GET', '/clientes'),
  criarCliente: c => gravar('POST', '/clientes', c),
  eliminarCliente: id => gravar('DELETE', `/clientes/${id}`),
};

/* ---------- registo SQL (gaveta) ---------- */
const sqlLog = [];
function highlight(s){
  return esc(s)
    .replace(/(N?&#39;(?:[^&]|&(?!#39;))*?&#39;)/g,'<span class="st">$1</span>')
    .replace(/^(--.*)$/gm,'<span class="cm">$1</span>')
    .replace(/\b(SELECT|FROM|WHERE|JOIN|LEFT|ON|AND|OR|ORDER BY|GROUP BY|INSERT INTO|VALUES|UPDATE|SET|DELETE|AS|COUNT|SUM|COALESCE|CONCAT|DESC|ASC|LIKE|IN|NOT|NULL|EXISTS|CASE|WHEN|THEN|ELSE|END|OUTPUT|INSERTED|WITH|UPDLOCK|BEGIN TRANSACTION|COMMIT|ROLLBACK|YEAR|MONTH|GETDATE)\b/g,'<span class="kw">$1</span>');
}
function sql(text){
  const t = text.trim();
  sqlLog.unshift({t, at:new Date().toLocaleTimeString('pt-PT')});
  if (sqlLog.length > 30) sqlLog.pop();
  $('#sql-last').textContent = t.replace(/\s+/g,' ');
  renderSqlLog();
}
function renderSqlLog(){
  $('#sql-log').innerHTML = sqlLog.map(e=>`<pre><time>${e.at}</time>${highlight(e.t)}</pre>`).join('');
}
$('#sql-toggle').addEventListener('click',()=>{
  const log=$('#sql-log'); log.hidden=!log.hidden;
  $('#sql-toggle').setAttribute('aria-expanded',String(!log.hidden));
  $('#sql-hint').textContent = log.hidden ? 'ver histórico' : 'fechar';
  $('#sql-toggle b').textContent = log.hidden ? 'SQL ▸' : 'SQL ▾';
});

function toast(msg){
  const el=document.createElement('div'); el.className='toast'; el.textContent=msg;
  $('#toast-root').replaceChildren(el); setTimeout(()=>el.remove(),2600);
}
/* Qualquer erro da API que não foi tratado num formulário aparece num toast */
window.addEventListener('unhandledrejection', e => { toast(e.reason?.message || 'Ocorreu um erro.'); });

/* =====================================================================
   DESENHO DOS VEÍCULOS
   Se o veículo tiver imagem_url mostra a foto; senão uma silhueta.
   ===================================================================== */
const BODY = [
  {b:'M20 100 L26 76 Q32 64 52 62 L98 58 L134 34 Q142 28 158 28 L222 28 Q238 28 248 42 L274 66 Q298 70 302 84 L304 100 Z',w:'M106 60 L138 38 Q144 34 156 34 L218 34 Q230 34 238 46 L254 62 Z'},
  {b:'M12 100 L16 80 Q20 70 40 68 L94 62 L130 38 Q138 32 154 32 L210 32 Q226 32 238 44 L258 62 L292 68 Q308 72 308 88 L308 100 Z',w:'M102 62 L134 40 Q140 36 152 36 L208 36 Q220 36 230 46 L246 62 Z'},
  {b:'M16 100 L18 70 Q20 58 38 56 L82 52 L110 24 Q116 18 130 18 L240 18 Q254 18 262 30 L284 56 Q302 60 304 76 L304 100 Z',w:'M92 54 L116 28 Q120 24 132 24 L236 24 Q248 24 254 34 L270 54 Z'},
  {b:'M12 100 L16 78 Q20 68 40 66 L92 60 L126 34 Q134 28 150 28 L270 28 Q284 28 290 40 L300 64 Q308 70 308 86 L308 100 Z',w:'M100 60 L130 38 Q136 34 150 34 L268 34 Q278 34 282 42 L290 60 Z'},
];
const CORES = ['#2f5f9e','#8a959d','#23292d','#b8312f','#f1f3f4','#8cc7ad','#c3c9ce','#e07a2e'];
function carSVG(v){
  if (v.imagem_url) return `<img src="${esc(v.imagem_url)}" alt="${esc(nomeVeiculo(v))}" loading="lazy">`;
  const s=BODY[v.id % BODY.length], fill=CORES[v.id % CORES.length];
  const light=['#f1f3f4','#c3c9ce','#8cc7ad'].includes(fill);
  return `<svg viewBox="0 0 320 132" role="img" aria-label="${esc(nomeVeiculo(v))}">
    <ellipse cx="162" cy="122" rx="150" ry="7" fill="currentColor" opacity=".12"/>
    <path d="${s.b}" fill="${fill}" stroke="${light?'#9aa6ae':'rgba(0,0,0,.25)'}" stroke-width="1.5"/>
    <path d="${s.w}" fill="#1b2a33" opacity=".82"/>
    <rect x="22" y="84" width="280" height="3" fill="#000" opacity=".12"/>
    ${[80,246].map(x=>`<circle cx="${x}" cy="102" r="20" fill="#1a1f22"/><circle cx="${x}" cy="102" r="10" fill="#b7c0c6"/><circle cx="${x}" cy="102" r="3" fill="#1a1f22"/>`).join('')}
    <rect x="292" y="74" width="12" height="5" rx="2" fill="#f2a900"/>
  </svg>`;
}

/* =====================================================================
   ESTADO DA INTERFACE
   ===================================================================== */
const S = {
  modo:'cliente', idCliente:T.clientes[0]?.id ?? null,
  tabCliente:'stock', tabGestao:'painel',
  filtros:{marca:'',combustivel:'',preco_max:'',ano_min:'',texto:'',ordem:'recentes'},
  stockF:{estado:'',texto:''}, tdF:{estado:'Pendente'},
};
try{ const m=localStorage.getItem('mv-modo'); if(m==='vendedor'||m==='cliente') S.modo=m; }catch(e){}

const pillEstado = e => `<span class="pill ${({'Disponível':'p-ok','Reservado':'p-warn','Vendido':'p-muted','Pendente':'p-warn','Confirmado':'p-info','Realizado':'p-ok','Cancelado':'p-muted'})[e]||'p-muted'}">${esc(e)}</span>`;

async function render(){
  $('#mode-cliente').setAttribute('aria-pressed',S.modo==='cliente');
  $('#mode-vendedor').setAttribute('aria-pressed',S.modo==='vendedor');
  // A gestão não tem "sessão"; o cliente escolhe quem é na lista de clientes
  $('#who').hidden = S.modo!=='cliente';
  if (S.idCliente && !cliente(S.idCliente)) S.idCliente = T.clientes[0]?.id ?? null;
  $('#who-select').innerHTML=T.clientes.map(c=>`<option value="${c.id}" ${c.id===S.idCliente?'selected':''}>${esc(c.nome)}</option>`).join('');
  renderTabs(); await renderMain();
}
function renderTabs(){
  const tabs = S.modo==='cliente'
    ? [['stock','Veículos'],['testdrives','Os meus test drives'],['compras','As minhas compras']]
    : [['painel','Painel'],['stock','Stock'],['testdrives','Test drives',T.testdrives_pendentes],['vendas','Vendas'],['clientes','Clientes']];
  const cur = S.modo==='cliente'?S.tabCliente:S.tabGestao;
  $('#tabs').innerHTML = tabs.map(([k,l,c])=>`<button role="tab" data-tab="${k}" aria-selected="${k===cur}">${l}${c?`<span class="count">${c}</span>`:''}</button>`).join('');
}
async function renderMain(){
  const app=$('#app');
  if(S.modo==='cliente') await ({stock:vStock,testdrives:vTestdrivesCliente,compras:vCompras})[S.tabCliente](app);
  else await ({painel:vPainel,stock:vGestaoStock,testdrives:vTestdrives,vendas:vVendas,clientes:vClientes})[S.tabGestao](app);
}

$('#mode-cliente').onclick=()=>{S.modo='cliente';try{localStorage.setItem('mv-modo','cliente')}catch(e){};render();};
$('#mode-vendedor').onclick=()=>{S.modo='vendedor';try{localStorage.setItem('mv-modo','vendedor')}catch(e){};render();};
$('#who-select').onchange=e=>{ S.idCliente=+e.target.value; render(); };
$('#tabs').onclick=e=>{const b=e.target.closest('[data-tab]'); if(!b) return;
  if(S.modo==='cliente') S.tabCliente=b.dataset.tab; else S.tabGestao=b.dataset.tab; render(); };

const semCliente = `<div class="empty"><b>Sem clientes registados</b>Crie um cliente na área de Gestão → Clientes.</div>`;

/* =====================================================================
   VISTA CLIENTE
   ===================================================================== */
function cardHTML(v){
  return `<button class="card" type="button" data-ver="${v.id}">
    <div class="card-img">${carSVG(v)}
      <div class="badge-row"><span></span><span>${v.estado!=='Disponível'?pillEstado(v.estado):''}</span></div>
    </div>
    <div class="card-body">
      <div class="card-title">${esc(nomeVeiculo(v))}</div>
      <div class="specs num"><span>${v.ano}</span><span>${km(v.quilometragem)}</span><span>${esc(v.combustivel)}</span></div>
      <div class="card-foot"><span class="price">${eur(v.preco)}</span><span class="ref">Ref. #${v.id}</span></div>
    </div></button>`;
}
function bindCards(root){ root.querySelectorAll('[data-ver]').forEach(b=>b.onclick=()=>abrirDetalhe(+b.dataset.ver)); }

let pesquisaSeq = 0;
async function vStock(app){
  const f=S.filtros;
  const marcas=[...new Set(T.veiculos.filter(v=>v.estado!=='Vendido').map(v=>v.marca))].sort((a,b)=>a.localeCompare(b,'pt'));
  const opt=(arr,val,all)=>`<option value="">${all}</option>`+arr.map(x=>`<option ${x==val?'selected':''}>${esc(x)}</option>`).join('');
  app.innerHTML=`
  <section class="search">
    <h1>Usados com garantia, <em>prontos a andar</em></h1>
    <form class="filters" id="f-search">
      <label>Pesquisa<input id="f-texto" placeholder="Ex.: Golf, Tesla…" value="${esc(f.texto)}"></label>
      <label>Marca<select id="f-marca">${opt(marcas,f.marca,'Todas')}</select></label>
      <label>Combustível<select id="f-comb">${opt(ENUM.combustivel,f.combustivel,'Todos')}</select></label>
      <label>Preço até<select id="f-preco"><option value="">Sem limite</option>${[15000,20000,25000,30000,40000].map(p=>`<option value="${p}" ${p==f.preco_max?'selected':''}>${eur(p)}</option>`).join('')}</select></label>
      <label>Ano desde<select id="f-ano"><option value="">Qualquer</option>${[2018,2019,2020,2021,2022,2023].map(a=>`<option ${a==f.ano_min?'selected':''}>${a}</option>`).join('')}</select></label>
    </form>
  </section>
  <div class="section-head"><div><span class="eyebrow">Stock</span><h2 id="res-count"></h2></div>
    <label class="toolbar" style="margin:0">Ordenar
      <select id="f-ordem">${[['recentes','Mais recentes no stand'],['preco_asc','Preço: mais baixo'],['preco_desc','Preço: mais alto'],['km_asc','Menos quilómetros'],['ano_desc','Ano mais recente']].map(([k,l])=>`<option value="${k}" ${k===f.ordem?'selected':''}>${l}</option>`).join('')}</select></label>
  </div>
  <div class="grid" id="res"></div>`;
  const run=async()=>{
    const seq=++pesquisaSeq;
    const r=await DB.pesquisarStock(f);
    if(seq!==pesquisaSeq || !$('#res')) return;   // chegou uma resposta mais recente
    $('#res-count').textContent=`${r.length} ${r.length===1?'veículo':'veículos'}`;
    $('#res').innerHTML=r.length?r.map(cardHTML).join(''):`<div class="empty" style="grid-column:1/-1"><b>Sem resultados</b>Experimente alargar o preço ou retirar filtros.</div>`;
    bindCards($('#res'));
  };
  const bind=(id,k)=>$(id).addEventListener('change',e=>{f[k]=e.target.value;run();});
  bind('#f-marca','marca');bind('#f-comb','combustivel');bind('#f-preco','preco_max');bind('#f-ano','ano_min');bind('#f-ordem','ordem');
  let tm; $('#f-texto').addEventListener('input',e=>{clearTimeout(tm);tm=setTimeout(()=>{f.texto=e.target.value.trim();run();},300);});
  $('#f-search').onsubmit=e=>e.preventDefault();
  await run();
}

async function vTestdrivesCliente(app){
  if(!S.idCliente){ app.innerHTML=semCliente; return; }
  const r=await DB.testdrivesCliente(S.idCliente);
  app.innerHTML=`<div class="section-head"><div><span class="eyebrow">${esc(cliente(S.idCliente).nome)}</span><h2>Os meus test drives</h2></div></div>
  ${r.length?`<div class="table-wrap"><table><thead><tr><th>Veículo</th><th>Data / hora</th><th>Observações</th><th>Estado</th><th></th></tr></thead><tbody>
  ${r.map(t=>`<tr><td><b>${esc(t.marca)} ${esc(t.modelo)}</b></td><td class="num">${fmtDate(t.data_hora)}</td><td style="max-width:300px">${esc(t.observacoes||'—')}</td><td>${pillEstado(t.estado)}</td>
  <td>${t.estado==='Pendente'?`<button class="btn btn-sm btn-danger" data-cancel="${t.id}">Cancelar</button>`:''}</td></tr>`).join('')}
  </tbody></table></div>`:`<div class="empty"><b>Sem test drives</b>Marque um test drive a partir da ficha de qualquer veículo.</div>`}`;
  app.querySelectorAll('[data-cancel]').forEach(b=>b.onclick=async()=>{await DB.cancelarTestdrive(+b.dataset.cancel,S.idCliente);toast('Test drive cancelado');render();});
}

async function vCompras(app){
  if(!S.idCliente){ app.innerHTML=semCliente; return; }
  const r=await DB.comprasCliente(S.idCliente);
  app.innerHTML=`<div class="section-head"><div><span class="eyebrow">${esc(cliente(S.idCliente).nome)}</span><h2>As minhas compras</h2></div></div>
  ${r.length?`<div class="grid">${r.map(vd=>{const v={id:vd.veiculo_id,marca:vd.marca,modelo:vd.modelo,imagem_url:vd.imagem_url};return `<div class="card" style="cursor:default"><div class="card-img">${carSVG(v)}</div><div class="card-body">
    <div class="card-title">${esc(nomeVeiculo(v))}</div>
    <div class="specs"><span>Comprado a ${fmtDate(vd.data_venda)}</span><span>${vd.ano}</span><span>${km(vd.quilometragem)}</span><span>${esc(vd.combustivel)}</span></div>
    <div class="card-foot"><span class="price">${eur(vd.preco_final)}</span><span class="ref">Venda #${vd.id}</span></div></div></div>`;}).join('')}</div>`
  :`<div class="empty"><b>Ainda sem compras</b>Os veículos que comprar no stand aparecem aqui.</div>`}`;
}

function prestacao(capital,meses,tan=8.5){const i=tan/100/12; return capital<=0?0:capital*i/(1-Math.pow(1+i,-meses));}

/* Valor por omissão do datetime-local: amanhã às 10:00 */
function amanha10(){ const d=new Date(); d.setDate(d.getDate()+1); return `${d.getFullYear()}-${pad(d.getMonth()+1)}-${pad(d.getDate())}T10:00`; }

async function abrirDetalhe(id){
  const v=await DB.detalhe(id);
  const spec=[['Ano',v.ano],['Quilómetros',km(v.quilometragem)],['Combustível',v.combustivel],['Referência',`#${v.id}`]];
  const podeMarcar = S.modo==='cliente' && S.idCliente && v.estado==='Disponível';
  openModal(`
  <div class="modal-head"><div><span class="eyebrow">Ref. #${v.id}</span><h2>${esc(nomeVeiculo(v))}</h2></div><button class="btn btn-ghost" data-close aria-label="Fechar">✕</button></div>
  <div class="modal-body">
    <div class="detail">
      <div style="display:grid;gap:14px;align-content:start">
        <div class="detail-img">${carSVG(v)}</div>
      </div>
      <div style="display:grid;gap:14px;align-content:start">
        <div style="display:flex;justify-content:space-between;align-items:center;gap:10px;flex-wrap:wrap"><span class="price" style="font-size:36px">${eur(v.preco)}</span>${pillEstado(v.estado)}</div>
        <dl class="spec-table" style="margin:0">${spec.map(([k,val])=>`<div><dt>${k}</dt><dd class="num">${esc(val)}</dd></div>`).join('')}</dl>
        <div class="sim">
          <span class="eyebrow">Simular financiamento · TAN 8,5%</span>
          <div class="form"><label>Entrada<input id="sim-ent" type="number" min="0" step="500" value="${Math.round(v.preco*0.2/500)*500}"></label>
          <label>Prazo<select id="sim-mes">${[36,48,60,72,84].map(m=>`<option ${m===72?'selected':''} value="${m}">${m} meses</option>`).join('')}</select></label></div>
          <div class="sim-out num" id="sim-out"></div>
        </div>
      </div>
    </div>
    ${S.modo==='cliente'?`<form class="form" id="f-td" style="border-top:1px solid var(--line);padding-top:16px">
      <span class="eyebrow full">Marcar test drive</span>
      <label>Data e hora<input id="td-data" type="datetime-local" required value="${amanha10()}"></label>
      <label class="full">Observações<textarea id="td-obs" placeholder="Ex.: Interessado em financiamento."></textarea></label>
      <div class="full" style="display:flex;gap:8px;flex-wrap:wrap;justify-content:flex-end">
        <button type="submit" class="btn btn-primary" ${podeMarcar?'':'disabled'}>${S.idCliente?`Marcar como ${esc(cliente(S.idCliente).nome)}`:'Sem cliente selecionado'}</button>
      </div>${v.estado!=='Disponível'?'<p class="sub full" style="margin:0">Este veículo não está disponível para test drive.</p>':''}<div class="err full" id="td-err"></div></form>`:''}
  </div>`);
  const sim=()=>{const e=+$('#sim-ent').value||0,m=+$('#sim-mes').value; const p=prestacao(v.preco-e,m);
    $('#sim-out').innerHTML=`${p.toLocaleString('pt-PT',{maximumFractionDigits:0})} €<small> /mês · ${m} prestações · financiado ${eur(Math.max(0,v.preco-e))}</small>`;};
  $('#sim-ent').oninput=sim; $('#sim-mes').onchange=sim; sim();
  if(S.modo==='cliente'){
    $('#f-td').onsubmit=async e=>{e.preventDefault();
      try{
        await DB.agendarTestdrive({cliente_id:S.idCliente,veiculo_id:id,data_hora:$('#td-data').value,observacoes:$('#td-obs').value.trim()});
        closeModal();toast('Test drive marcado. Entraremos em contacto para confirmar.');render();
      }catch(err){$('#td-err').textContent=err.message;}
    };
  }
}

/* =====================================================================
   VISTA GESTÃO
   ===================================================================== */
async function vPainel(app){
  const {kpis:k,por_marca:pm,por_combustivel:pc,pendentes:pend}=await DB.painel();
  const maxM=Math.max(1,...pm.map(x=>x.total_vendido)), maxC=Math.max(1,...pc.map(x=>x.n));
  app.innerHTML=`
  <div class="section-head"><div><span class="eyebrow">Gestão</span><h2>Painel do stand</h2></div>
    <div style="display:flex;gap:8px;flex-wrap:wrap"><button class="btn btn-primary" id="go-add">Adicionar veículo</button><button class="btn btn-dark" id="go-sale">Registar venda</button></div></div>
  <div class="kpis">
    <div class="kpi"><b>${k.em_stock}</b><span>veículos em stock</span></div>
    <div class="kpi"><b>${eur(k.valor_stock)}</b><span>valor do stock</span></div>
    <div class="kpi"><b>${k.pendentes}</b><span>test drives pendentes</span></div>
    <div class="kpi"><b>${k.vendas_mes}</b><span>vendas este mês</span></div>
  </div>
  <div class="cols">
    <div class="panel"><h3>Test drives por confirmar</h3>
      ${pend.length?`<div class="list">${pend.map(t=>`<div class="list-item"><div class="meta"><b>${esc(t.cliente_nome)} · ${esc(t.marca)} ${esc(t.modelo)}</b><span>${fmtDate(t.data_hora)}${t.observacoes?` — “${esc(t.observacoes)}”`:''}</span><span>${esc(t.cliente_telefone||'sem telefone')}</span></div>
      <button class="btn btn-sm" data-confirm="${t.id}">Confirmar</button></div>`).join('')}</div>`:'<p class="sub">Tudo confirmado.</p>'}
    </div>
    <div style="display:grid;gap:18px;align-content:start">
      <div class="panel"><h3>Vendas por marca</h3>${pm.length?`<div class="bars">${pm.map(x=>`<div class="bar-row"><span>${esc(x.marca)}</span><div class="bar"><i data-w="${x.total_vendido/maxM*100}" style="width:0"></i></div><span class="num">${x.n_vendas} · ${eur(x.total_vendido)}</span></div>`).join('')}</div>`:'<p class="sub">Ainda sem vendas.</p>'}</div>
      <div class="panel"><h3>Stock por combustível</h3><div class="bars">${pc.map(x=>`<div class="bar-row"><span>${esc(x.combustivel)}</span><div class="bar"><i data-w="${x.n/maxC*100}" style="width:0"></i></div><span class="num">${x.n}</span></div>`).join('')}</div></div>
    </div>
  </div>`;
  // Barras crescem a partir de 0 (transição em CSS)
  requestAnimationFrame(()=>requestAnimationFrame(()=>app.querySelectorAll('.bar i').forEach(i=>i.style.width=i.dataset.w+'%')));
  $('#go-add').onclick=()=>formVeiculo(); $('#go-sale').onclick=()=>formVenda();
  app.querySelectorAll('[data-confirm]').forEach(b=>b.onclick=async()=>{await DB.mudarEstadoTestdrive(+b.dataset.confirm,'Confirmado');toast('Test drive confirmado');render();});
}

async function vGestaoStock(app){
  const f=S.stockF;
  app.innerHTML=`<div class="section-head"><div><span class="eyebrow">Tabela Veiculos</span><h2>Gestão de stock</h2></div><button class="btn btn-primary" id="add">Adicionar veículo</button></div>
  <div class="toolbar">
    <input id="s-txt" placeholder="Procurar marca ou modelo" value="${esc(f.texto)}">
    <select id="s-est"><option value="">Todos os estados</option>${ENUM.estadoVeiculo.map(e=>`<option ${e===f.estado?'selected':''}>${e}</option>`).join('')}</select>
  </div><div id="s-res"></div>`;
  const run=async()=>{
    const r=await DB.listarStock(f);
    $('#s-res').innerHTML=r.length?`<div class="table-wrap"><table><thead><tr><th>#</th><th>Veículo</th><th class="r">Ano</th><th class="r">Km</th><th class="r">Preço</th><th>Estado</th><th></th></tr></thead><tbody>
    ${r.map(v=>`<tr><td class="num">${v.id}</td><td><b>${esc(nomeVeiculo(v))}</b><span class="sub">${esc(v.combustivel)}</span></td>
    <td class="r num">${v.ano}</td><td class="r num">${km(v.quilometragem)}</td><td class="r num"><b>${eur(v.preco)}</b></td>
    <td>${v.estado==='Vendido'?pillEstado('Vendido'):`<select class="inline-select" data-estado="${v.id}" aria-label="Estado">${['Disponível','Reservado'].map(e=>`<option ${e===v.estado?'selected':''}>${e}</option>`).join('')}</select>`}</td>
    <td style="white-space:nowrap"><button class="btn btn-sm" data-edit="${v.id}">Editar</button> <button class="btn btn-sm btn-danger" data-del="${v.id}">Eliminar</button></td></tr>`).join('')}
    </tbody></table></div>`:`<div class="empty"><b>Nenhum veículo encontrado</b>Ajuste a pesquisa ou adicione um veículo novo.</div>`;
    $('#s-res').querySelectorAll('[data-edit]').forEach(b=>b.onclick=()=>formVeiculo(+b.dataset.edit));
    $('#s-res').querySelectorAll('[data-del]').forEach(b=>b.onclick=()=>confirmarEliminar(+b.dataset.del));
    $('#s-res').querySelectorAll('[data-estado]').forEach(s=>s.onchange=async()=>{
      try{await DB.mudarEstadoVeiculo(+s.dataset.estado,s.value);toast(`Estado alterado para ${s.value}`);}
      catch(err){toast(err.message);run();}
    });
  };
  let tm; $('#s-txt').oninput=e=>{clearTimeout(tm);tm=setTimeout(()=>{f.texto=e.target.value.trim();run();},300);};
  $('#s-est').onchange=e=>{f.estado=e.target.value;run();};
  $('#add').onclick=()=>formVeiculo();
  await run();
}

function confirmarEliminar(id){
  const v=veiculo(id);
  openModal(`<div class="modal-head"><h2>Eliminar veículo?</h2><button class="btn btn-ghost" data-close aria-label="Fechar">✕</button></div>
  <div class="modal-body"><p style="margin:0">Vai eliminar <b>${esc(nomeVeiculo(v))}</b> (#${v.id}). Os test drives associados também são apagados (ON DELETE CASCADE).</p><div class="err" id="del-err"></div></div>
  <div class="modal-foot"><button class="btn" data-close>Manter</button><button class="btn btn-danger" id="del-ok">Eliminar veículo</button></div>`,'480px');
  $('#del-ok').onclick=async()=>{try{await DB.eliminarVeiculo(id);closeModal();toast('Veículo eliminado');render();}catch(err){$('#del-err').textContent=err.message;}};
}

function formVeiculo(id){
  const v=id?{...veiculo(id)}:{marca:'',modelo:'',ano:new Date().getFullYear()-3,preco:15000,quilometragem:0,combustivel:ENUM.combustivel[0],disponivel:true,imagem_url:''};
  const marcas=[...new Set(T.veiculos.map(x=>x.marca))].sort((a,b)=>a.localeCompare(b,'pt'));
  openModal(`<div class="modal-head"><div><span class="eyebrow">${id?`Veiculos.id = ${id}`:'Nova linha em Veiculos'}</span><h2>${id?'Editar veículo':'Adicionar veículo'}</h2></div><button class="btn btn-ghost" data-close aria-label="Fechar">✕</button></div>
  <form id="f-v"><div class="modal-body"><div class="form">
    <label>Marca<input id="v-marca" required list="lista-marcas" value="${esc(v.marca)}"><datalist id="lista-marcas">${marcas.map(m=>`<option value="${esc(m)}">`).join('')}</datalist></label>
    <label>Modelo<input id="v-modelo" required value="${esc(v.modelo)}" placeholder="Ex.: Golf 1.6 TDI"></label>
    <label>Ano<input id="v-ano" type="number" min="1950" max="${new Date().getFullYear()+1}" required value="${v.ano}"></label>
    <label>Preço (€)<input id="v-preco" type="number" min="0" step="0.01" required value="${v.preco}"></label>
    <label>Quilómetros<input id="v-km" type="number" min="0" step="1" required value="${v.quilometragem}"></label>
    <label>Combustível<select id="v-comb">${ENUM.combustivel.map(c=>`<option ${c===v.combustivel?'selected':''}>${esc(c)}</option>`).join('')}</select></label>
    <label class="full">URL da imagem<input id="v-img" type="url" value="${esc(v.imagem_url||'')}" placeholder="https://… (opcional)"></label>
    <label class="check full"><input type="checkbox" id="v-disp" ${v.disponivel?'checked':''} ${v.estado==='Vendido'?'disabled':''}> Disponível para venda</label>
  </div><div class="err" id="v-err"></div></div>
  <div class="modal-foot"><button type="button" class="btn" data-close>Cancelar</button><button class="btn btn-primary" type="submit">${id?'Guardar alterações':'Adicionar ao stock'}</button></div></form>`,'640px');
  $('#f-v').onsubmit=async e=>{e.preventDefault();
    const out={id:id||null,marca:$('#v-marca').value.trim(),modelo:$('#v-modelo').value.trim(),ano:$('#v-ano').value,preco:$('#v-preco').value,
      quilometragem:$('#v-km').value,combustivel:$('#v-comb').value,imagem_url:$('#v-img').value.trim(),disponivel:$('#v-disp').checked};
    try{await DB.guardarVeiculo(out);closeModal();toast(id?'Alterações guardadas':'Veículo adicionado ao stock');render();}catch(err){$('#v-err').textContent=err.message;}
  };
}

async function vTestdrives(app){
  const f=S.tdF;
  app.innerHTML=`<div class="section-head"><div><span class="eyebrow">Tabela TestDrives</span><h2>Test drives</h2></div></div>
  <div class="toolbar">
    <select id="tf-est"><option value="">Todos os estados</option>${ENUM.estadoTestdrive.map(e=>`<option ${e===f.estado?'selected':''}>${e}</option>`).join('')}</select>
  </div><div id="t-res"></div>`;
  const run=async()=>{
    const r=await DB.listarTestdrives(f);
    $('#t-res').innerHTML=r.length?`<div class="table-wrap"><table><thead><tr><th>#</th><th>Cliente</th><th>Veículo</th><th>Data / hora</th><th>Observações</th><th>Estado</th></tr></thead><tbody>
    ${r.map(t=>`<tr><td class="num">${t.id}</td><td><b>${esc(t.cliente_nome)}</b><span class="sub">${esc(t.cliente_telefone||'—')}</span></td><td>${esc(t.marca)} ${esc(t.modelo)}</td><td class="num">${fmtDate(t.data_hora)}</td><td style="max-width:260px">${esc(t.observacoes||'—')}</td>
    <td><select class="inline-select" data-est="${t.id}" aria-label="Estado">${ENUM.estadoTestdrive.map(e=>`<option ${e===t.estado?'selected':''}>${e}</option>`).join('')}</select></td></tr>`).join('')}
    </tbody></table></div>`:`<div class="empty"><b>Sem test drives neste filtro</b>Escolha “Todos os estados” para ver o histórico.</div>`;
    $('#t-res').querySelectorAll('[data-est]').forEach(s=>s.onchange=async()=>{
      try{await DB.mudarEstadoTestdrive(+s.dataset.est,s.value);toast(`Test drive marcado como ${s.value}`);renderTabs();}
      catch(err){toast(err.message);run();}
    });
  };
  $('#tf-est').onchange=e=>{f.estado=e.target.value;run();};
  await run();
}

async function vVendas(app){
  const r=await DB.listarVendas(); const tot=r.reduce((a,v)=>a+v.preco_final,0);
  app.innerHTML=`<div class="section-head"><div><span class="eyebrow">Tabela Vendas · ${r.length} registos · ${eur(tot)}</span><h2>Vendas</h2></div><button class="btn btn-dark" id="new-sale">Registar venda</button></div>
  ${r.length?`<div class="table-wrap"><table><thead><tr><th>#</th><th>Data</th><th>Veículo</th><th>Cliente</th><th class="r">Preço anunciado</th><th class="r">Preço final</th><th></th></tr></thead><tbody>
  ${r.map(vd=>`<tr><td class="num">${vd.id}</td><td class="num">${fmtDate(vd.data_venda)}</td><td><b>${esc(vd.marca)} ${esc(vd.modelo)}</b><span class="sub">${vd.ano}</span></td><td>${esc(vd.cliente_nome)}<span class="sub">NIF ${esc(vd.cliente_nif)}</span></td><td class="r num">${eur(vd.preco_anunciado)}</td><td class="r num"><b>${eur(vd.preco_final)}</b></td>
  <td><button class="btn btn-sm btn-danger" data-anular="${vd.id}">Anular</button></td></tr>`).join('')}
  </tbody></table></div>`:`<div class="empty"><b>Sem vendas registadas</b>Use “Registar venda” quando fechar negócio.</div>`}`;
  $('#new-sale').onclick=()=>formVenda();
  app.querySelectorAll('[data-anular]').forEach(b=>b.onclick=async()=>{
    if(!confirm('Anular esta venda? O veículo volta a ficar disponível.')) return;
    await DB.anularVenda(+b.dataset.anular);toast('Venda anulada; veículo novamente disponível');render();
  });
}

function formVenda(){
  const disp=T.veiculos.filter(v=>v.estado!=='Vendido');
  if(!disp.length){toast('Não há veículos por vender');return;}
  if(!T.clientes.length){toast('Crie primeiro um cliente');return;}
  openModal(`<div class="modal-head"><div><span class="eyebrow">INSERT INTO Vendas</span><h2>Registar venda</h2></div><button class="btn btn-ghost" data-close aria-label="Fechar">✕</button></div>
  <form id="f-sale"><div class="modal-body"><div class="form">
    <label class="full">Veículo<select id="sv-v">${disp.map(v=>`<option value="${v.id}">${esc(nomeVeiculo(v))} · ${v.ano} · ${eur(v.preco)}${v.estado==='Reservado'?' (reservado)':''}</option>`).join('')}</select></label>
    <label>Cliente<select id="sv-c">${T.clientes.map(c=>`<option value="${c.id}">${esc(c.nome)}</option>`).join('')}</select></label>
    <label>Preço final (€)<input id="sv-p" type="number" min="0" step="0.01"></label>
  </div><p class="sub" style="margin:0">Corre numa transação: bloqueia o veículo (UPDLOCK), marca-o como indisponível e insere a venda.</p><div class="err" id="sv-err"></div></div>
  <div class="modal-foot"><button type="button" class="btn" data-close>Cancelar</button><button class="btn btn-primary" type="submit">Registar venda</button></div></form>`,'620px');
  const setP=()=>{$('#sv-p').value=veiculo(+$('#sv-v').value).preco;}; $('#sv-v').onchange=setP; setP();
  $('#f-sale').onsubmit=async e=>{e.preventDefault();
    try{await DB.registarVenda({veiculo_id:+$('#sv-v').value,cliente_id:+$('#sv-c').value,preco_final:$('#sv-p').value});
      closeModal();toast('Venda registada');S.tabGestao='vendas';render();}catch(err){$('#sv-err').textContent=err.message;}};
}

async function vClientes(app){
  const r=await DB.listarClientes();
  app.innerHTML=`<div class="section-head"><div><span class="eyebrow">Tabela Clientes</span><h2>Clientes</h2></div><button class="btn btn-primary" id="new-cli">Novo cliente</button></div>
  ${r.length?`<div class="table-wrap"><table><thead><tr><th>#</th><th>Nome</th><th>Contacto</th><th>NIF</th><th class="r">Test drives</th><th class="r">Compras</th><th class="r">Total gasto</th><th></th></tr></thead><tbody>
  ${r.map(c=>`<tr><td class="num">${c.id}</td><td><b>${esc(c.nome)}</b></td><td>${esc(c.email)}<span class="sub">${esc(c.telefone||'—')}</span></td><td class="num">${esc(c.nif)}</td><td class="r num">${c.n_testdrives}</td><td class="r num">${c.n_compras}</td><td class="r num">${c.total_gasto?eur(c.total_gasto):'—'}</td>
  <td><button class="btn btn-sm btn-danger" data-del-cli="${c.id}">Eliminar</button></td></tr>`).join('')}
  </tbody></table></div>`:`<div class="empty"><b>Sem clientes</b>Use “Novo cliente” para criar o primeiro.</div>`}`;
  app.querySelectorAll('[data-del-cli]').forEach(b=>b.onclick=async()=>{
    if(!confirm('Eliminar este cliente? Os test drives dele também são apagados.')) return;
    await DB.eliminarCliente(+b.dataset.delCli);toast('Cliente eliminado');render();
  });
  $('#new-cli').onclick=()=>{
    openModal(`<div class="modal-head"><div><span class="eyebrow">INSERT INTO Clientes</span><h2>Novo cliente</h2></div><button class="btn btn-ghost" data-close aria-label="Fechar">✕</button></div>
    <form id="f-cli"><div class="modal-body"><div class="form">
      <label class="full">Nome<input id="c-nome" required></label>
      <label>Email<input id="c-email" type="email" required></label>
      <label>Telefone<input id="c-tel" placeholder="9xx xxx xxx"></label>
      <label>NIF<input id="c-nif" required pattern="[0-9]{9}" maxlength="9" placeholder="9 dígitos"></label>
    </div><div class="err" id="c-err"></div></div>
    <div class="modal-foot"><button type="button" class="btn" data-close>Cancelar</button><button class="btn btn-primary" type="submit">Criar cliente</button></div></form>`,'560px');
    $('#f-cli').onsubmit=async e=>{e.preventDefault();
      try{await DB.criarCliente({nome:$('#c-nome').value,email:$('#c-email').value,telefone:$('#c-tel').value,nif:$('#c-nif').value});
        closeModal();toast('Cliente criado');render();}catch(err){$('#c-err').textContent=err.message;}};
  };
}

/* ---------- modal ---------- */
function openModal(html,maxw){
  $('#modal-root').innerHTML=`<div class="overlay" id="ov"><div class="modal" role="dialog" aria-modal="true" ${maxw?`style="max-width:${maxw}"`:''}>${html}</div></div>`;
  $('#ov').addEventListener('click',e=>{if(e.target.id==='ov'||e.target.closest('[data-close]')) closeModal();});
  const first=$('#ov').querySelector('input,select,textarea,button:not([data-close])'); if(first) first.focus({preventScroll:true});
}
function closeModal(){ $('#modal-root').innerHTML=''; }
document.addEventListener('keydown',e=>{if(e.key==='Escape') closeModal();});

render();
