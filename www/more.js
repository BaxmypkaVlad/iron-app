/* IRON 1.20 — свой отдых для упражнения, разминочные подходы, цели с прогнозом,
   график по неделям, фото прогресса тела, достижения и серии. Подключается после plus.js. */
'use strict';

const DAY = 864e5;
const fmtDate = (t) => new Date(t).toLocaleDateString('ru-RU', { day: 'numeric', month: 'long' });

// ---------- СВОЙ ОТДЫХ ДЛЯ УПРАЖНЕНИЯ ----------
const REST_VALS = [60, 90, 120, 150, 180, 240, 300];
const restLbl = (v) => (v < 120 ? v + ' с' : String(v / 60).replace('.', ',') + ' мин');
const restOf = (name) => +((exInfo(name) || {}).rest) || settings().rest;
function restSegHtml(val, id) {
  const b = (v, l) => `<button data-v="${v}" class="${String(val || '') === String(v) ? 'on' : ''}" onclick="this.parentNode.querySelectorAll('button').forEach((x)=>x.classList.toggle('on',x===this))">${l}</button>`;
  return `<div class="seg" id="${id}">${b('', `Как в настройках · ${restLbl(settings().rest)}`)}${REST_VALS.map((v) => b(v, restLbl(v))).join('')}</div>`;
}
function restModal() {
  const a = active(); if (!a || a.cur == null) return;
  const name = a.list[a.cur].name, e = exInfo(name);
  if (!e) { toast('Упражнения нет в библиотеке'); return; }
  modal(`<h2>Отдых</h2><div class="faint" style="font-size:13px">Для «${esc(name)}». На тяжёлых базовых обычно 2–3 минуты, на изолирующих 60–90 секунд.</div>
    <div class="gap14"></div>${restSegHtml(e.rest || '', 'mRest')}
    <div class="gap14"></div><button class="btn btn-primary" onclick="restSave()">Сохранить</button>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Отмена</button>`);
}
function restSave() {
  const a = active(); if (!a || a.cur == null) return;
  const name = a.list[a.cur].name, all = lib(), e = all.find((x) => x.name === name); if (!e) return;
  e.rest = +(($('#mRest .on') || {}).dataset || {}).v || '';
  S.set('lib', all); closeModal(); toast('Отдых: ' + restLbl(restOf(name))); renderExercise();
}

// ---------- РАЗМИНОЧНЫЕ ПОДХОДЫ ----------
function warmLadder(W) {
  const st = settings(), bar = st.bar || 0, out = [];
  if (!(W >= 40)) return out;
  if (bar && W >= bar * 2) out.push({ w: bar, r: 10, p: 0 });
  [[0.4, 8], [0.6, 5], [0.8, 3]].forEach(([k, r]) => {
    const w = roundStep(W * k), last = out[out.length - 1];
    if (w > 0 && w < W && (!last || w > last.w) && (!bar || w >= bar)) out.push({ w, r, p: Math.round(k * 100) });
  });
  return out;
}
function warmHintHtml(name, pw) {
  if (!settings().warmSets) return '';
  const W = num(pw), L = warmLadder(W); if (L.length < 2) return '';
  return `<div class="warm-hint" onclick="warmModal(${W})"><span class="eyebrow">Разминка к ${fmtW(W)} кг</span><span>${L.map((s) => `${fmtW(s.w)}×${s.r}`).join(' · ')}</span><span class="acc">›</span></div>`;
}
function warmModal(W) {
  const inW = $('#inW'); if (inW && num(inW.value) > 0) W = num(inW.value);
  const bar = settings().bar || 0, L = warmLadder(W);
  modal(`<h2>Разминочные подходы</h2>
    <div class="faint" style="font-size:13px">Лесенка к рабочему весу <b>${fmtW(W)} кг</b>. Отдых между ними 30–60 секунд, до отказа не доводи. В журнал они не пишутся.</div>
    <div class="gap14"></div><div class="list">${L.map((s, i) => {
      const pl = bar ? calcPlates(s.w, bar) : null;
      return `<div class="row"><div class="mark">${i + 1}</div><div class="mid"><div class="t">${fmtW(s.w)} кг × ${s.r}</div><div class="s">${s.p ? s.p + '% от рабочего' : 'пустой гриф'}${pl && pl.out.length ? ' · на сторону: ' + pl.out.map(fmtW).join(' + ') : ''}</div></div></div>`;
    }).join('')}
      <div class="row cur"><div class="mark cur">✓</div><div class="mid"><div class="t">${fmtW(W)} кг — рабочие подходы</div><div class="s">${bar ? 'Гриф ' + bar + ' кг · меняется в «Блинах»' : 'Без грифа'}</div></div></div></div>
    <div class="gap14"></div><button class="btn btn-primary" onclick="closeModal()">Понятно</button>`);
}

// ---------- ЦЕЛИ ----------
const goals = () => S.get('goals', []);
const bodyW = () => S.get('body', []).filter((b) => b.w).sort((a, b) => (a.d < b.d ? -1 : 1));
function slopePerDay(pts) { // pts: [{t, y}] → кг в день (метод наименьших квадратов)
  if (pts.length < 2) return null;
  const n = pts.length, mx = pts.reduce((s, p) => s + p.t, 0) / n, my = pts.reduce((s, p) => s + p.y, 0) / n;
  const den = pts.reduce((s, p) => s + (p.t - mx) ** 2, 0); if (!den) return null;
  return pts.reduce((s, p) => s + (p.t - mx) * (p.y - my), 0) / den;
}
function goalStat(g) {
  let cur, pts;
  if (g.kind === 'body') {
    const b = bodyW(); cur = b.length ? +b[b.length - 1].w : g.start;
    pts = b.filter((x) => new Date(x.d) >= Date.now() - 60 * DAY).map((x) => ({ t: new Date(x.d) / DAY, y: +x.w }));
  } else {
    cur = prOf(g.ex);
    pts = exSessions(g.ex).filter((s) => !s.rec && new Date(s.date) >= Date.now() - 90 * DAY).map((s) => ({ t: new Date(s.date) / DAY, y: maxOf(s.sets) }));
  }
  const up = g.target >= g.start;
  const reached = up ? cur >= g.target : cur <= g.target;
  const span = Math.abs(g.target - g.start) || 1;
  const pct = reached ? 100 : Math.max(0, Math.min(99, Math.round((up ? cur - g.start : g.start - cur) / span * 100)));
  const sl = slopePerDay(pts);
  let eta = null;
  if (!reached && sl && (up ? sl > 0.005 : sl < -0.005)) eta = Date.now() + ((g.target - cur) / sl) * DAY;
  if (eta && eta - Date.now() > 3 * 365 * DAY) eta = null;
  const late = g.by && eta && eta > new Date(g.by + 'T23:59').getTime();
  return { cur, pct, reached, eta, late, perWeek: sl ? sl * 7 : null };
}
function goalTitle(g) { return g.kind === 'body' ? `Вес тела ${fmtW(g.target)} кг` : `${g.ex} — ${fmtW(g.target)} кг`; }
function goalForecast(g, st) {
  if (st.reached) return `<span style="color:var(--good)">✓ Достигнута${g.done ? ' ' + fmtDate(g.done) : ''}</span>`;
  const by = g.by ? `срок ${fmtDate(g.by)}` : '';
  if (!st.eta) return [by, 'темп пока не виден — нужно ещё пару тренировок с ростом'].filter(Boolean).join(' · ');
  return `${st.late ? '<span style="color:var(--bad)">' : '<span style="color:var(--good)">'}прогноз ${fmtDate(st.eta)}</span>${by ? ' · ' + by : ''} · ${st.perWeek > 0 ? '+' : ''}${fmtW(Math.round(st.perWeek * 10) / 10)} кг/нед`;
}
function markGoals() { // запоминает дату достижения
  const G = goals(); let ch = false, fresh = [];
  G.forEach((g) => { if (!g.done && goalStat(g).reached) { g.done = isoDay(); ch = true; fresh.push(g); } });
  if (ch) S.set('goals', G);
  return fresh;
}
function goalCard(g) {
  const st = goalStat(g);
  return `<div class="goal ${st.reached ? 'ok' : ''}"><div class="goal-h"><div class="t">${esc(goalTitle(g))}</div><button class="mini" onclick="goalDel('${g.id}')">×</button></div>
    <div class="goal-s">Сейчас <b>${fmtW(st.cur)} кг</b> · старт ${fmtW(g.start)} кг</div>
    <div class="bar"><i style="width:${st.pct}%"></i></div>
    <div class="goal-s">${st.pct}% · ${goalForecast(g, st)}</div></div>`;
}
function goalsSummary() {
  const G = goals(); if (!G.length) return 'Поставь цель — приложение посчитает, когда дойдёшь';
  const act = G.filter((g) => !goalStat(g).reached).length;
  return `Активных ${act} · достигнуто ${G.length - act}`;
}
function homeGoalHtml() {
  const G = goals().map((g) => ({ g, st: goalStat(g) })).filter((o) => !o.st.reached).sort((a, b) => b.st.pct - a.st.pct);
  if (!G.length) return '';
  const { g, st } = G[0];
  return `<button class="goal-mini" onclick="go('#/goals')"><span class="ic">◎</span><span class="mid"><span class="t">${esc(goalTitle(g))}</span><span class="bar"><i style="width:${st.pct}%"></i></span><span class="s">${st.pct}%${st.eta ? ' · прогноз ' + fmtDate(st.eta) : ''}${G.length > 1 ? ` · ещё целей: ${G.length - 1}` : ''}</span></span><span class="faint">›</span></button>`;
}
function renderGoals() {
  markGoals();
  const G = goals(), act = G.filter((g) => !g.done), done = G.filter((g) => g.done);
  view(`<div class="wk-top"><button class="ic-btn" onclick="goBack('#/progress')">←</button><div class="mid"><div class="eyebrow">Прогресс</div><div class="ttl">Цели</div></div></div>
  <div class="pad" style="padding-top:6px">
    <button class="btn btn-primary" onclick="goalModal()">+ Новая цель</button>
    ${act.length ? `<div class="lab">В работе</div><div class="list">${act.map(goalCard).join('')}</div>` : `<div class="gap14"></div><div class="empty">Целей пока нет. Например: «Жим лёжа 100 кг к 1 апреля» или «Вес тела 80 кг». Прогноз строится по темпу роста за последние 3 месяца.</div>`}
    ${done.length ? `<div class="lab">Достигнутые</div><div class="list">${done.map(goalCard).join('')}</div>` : ''}
    <div class="gap24"></div></div>`);
}
function goalModal() {
  const names = [...new Set(hist().filter((w) => w.status === 'completed').flatMap((w) => w.list.filter((x) => x.sets.length).map((x) => x.name)))].sort((a, b) => a.localeCompare(b, 'ru'));
  modal(`<h2>Новая цель</h2>
    <div class="field" style="margin-top:0"><label>Что</label><select id="gEx" onchange="goalHint()"><option value="__body">Вес тела</option>${names.map((n) => `<option value="${esc(n)}" ${n === names[0] ? 'selected' : ''}>${esc(n)}</option>`).join('')}</select></div>
    <div class="faint" style="font-size:12px;margin-top:6px" id="gHint"></div>
    <div class="field"><label>Целевой вес, кг</label><input id="gT" type="text" inputmode="decimal" placeholder="100"></div>
    <div class="field"><label>К какому числу (необязательно)</label><input id="gBy" type="date"></div>
    <div class="gap14"></div><button class="btn btn-primary" onclick="goalSave()">Сохранить</button>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Отмена</button>`);
  goalHint();
}
function goalHint() {
  const v = $('#gEx').value, h = $('#gHint'); if (!h) return;
  if (v === '__body') { const b = bodyW(); h.textContent = b.length ? `Последний вес: ${fmtW(b[b.length - 1].w)} кг` : 'Сначала добавь вес в «Вес тела и замеры»'; }
  else h.textContent = `Твой рекорд: ${fmtW(prOf(v))} кг`;
}
function goalSave() {
  const v = $('#gEx').value, t = num($('#gT').value), by = $('#gBy').value || '';
  if (!(t > 0)) { toast('Введи целевой вес'); return; }
  let start;
  if (v === '__body') { const b = bodyW(); if (!b.length) { toast('Сначала запиши вес тела'); return; } start = +b[b.length - 1].w; }
  else start = prOf(v);
  if (v !== '__body' && t <= start) { toast('Это уже сделано — рекорд ' + fmtW(start) + ' кг'); return; }
  const G = goals(); G.push({ id: uid('g'), kind: v === '__body' ? 'body' : 'ex', ex: v === '__body' ? '' : v, target: t, start, by, made: isoDay() });
  S.set('goals', G); closeModal(); toast('Цель поставлена'); renderGoals();
}
async function goalDel(id) { if (!(await ask('Удалить цель?', goalTitle(goals().find((g) => g.id === id) || {}), { ok: 'Удалить', bad: true }))) return; S.set('goals', goals().filter((g) => g.id !== id)); renderGoals(); }

// ---------- ПО НЕДЕЛЯМ ----------
let _wk = 'ton';
const weekStart = (t) => { const d = new Date(t); d.setHours(0, 0, 0, 0); d.setDate(d.getDate() - wdIdx(d)); return d.getTime(); };
function weeklyData(n = 12) {
  const ws = hist().filter((w) => w.status === 'completed'), now = weekStart(Date.now());
  const weeks = Array.from({ length: n }, (_, i) => ({ t: now - (n - 1 - i) * 7 * DAY, ton: 0, cnt: 0, str: [] }));
  const base = {};
  ws.slice().sort((a, b) => (a.start < b.start ? -1 : 1)).forEach((w) => {
    const k = weeks.findIndex((x) => x.t === weekStart(w.start));
    w.list.forEach((x) => {
      if (x.st !== 'done' || !x.sets.length) return;
      const e = e1Of(x.sets); if (!(e > 0)) return;
      if (!w.rec && base[x.name] == null) base[x.name] = e;
      if (k >= 0) { weeks[k].ton += tonnage(x.sets); if (!w.rec && base[x.name]) weeks[k].str.push(e / base[x.name]); }
    });
    if (k >= 0) weeks[k].cnt++;
  });
  weeks.forEach((x) => { x.str = x.str.length ? Math.round((x.str.reduce((a, b) => a + b, 0) / x.str.length - 1) * 1000) / 10 : null; });
  return weeks;
}
function barSvg(vals, labels, color, fmt) {
  const W = 340, H = 160, L = 8, R = 8, T = 18, B = 24, n = vals.length, bw = (W - L - R) / n;
  const hasNeg = vals.some((v) => v != null && v < 0);
  let hi = Math.max(0, ...vals.filter((v) => v != null)), lo = hasNeg ? Math.min(0, ...vals.filter((v) => v != null)) : 0;
  if (hi === lo) hi = lo + 1;
  const Y = (v) => T + (H - T - B) * (1 - (v - lo) / (hi - lo)), y0 = Y(0);
  const bars = vals.map((v, i) => {
    if (v == null) return '';
    const x = L + i * bw + bw * 0.18, w = bw * 0.64, y = Math.min(Y(v), y0), h = Math.max(2, Math.abs(Y(v) - y0));
    const last = i === n - 1;
    return `<rect x="${x.toFixed(1)}" y="${y.toFixed(1)}" width="${w.toFixed(1)}" height="${h.toFixed(1)}" rx="3" fill="${v < 0 ? '#E0605A' : color}" opacity="${last ? 1 : 0.75}"/>${v ? `<text x="${(x + w / 2).toFixed(1)}" y="${(v < 0 ? y + h + 11 : y - 4).toFixed(1)}" fill="#A2A6AE" font-size="9" text-anchor="middle">${fmt(v)}</text>` : ''}`;
  }).join('');
  const lab = labels.map((l, i) => (i % 2 === (n - 1) % 2 ? `<text x="${(L + i * bw + bw / 2).toFixed(1)}" y="${H - 8}" fill="#666B74" font-size="9" text-anchor="middle">${l}</text>` : '')).join('');
  return `<svg viewBox="0 0 ${W} ${H}"><line x1="${L}" x2="${W - R}" y1="${y0}" y2="${y0}" stroke="#2A2D33"/>${bars}${lab}</svg>`;
}
function weeklyChart() {
  const d = weeklyData(), lab = d.map((x) => new Date(x.t).toLocaleDateString('ru-RU', { day: 'numeric', month: 'numeric' }));
  if (_wk === 'cnt') return barSvg(d.map((x) => x.cnt), lab, '#7AA2F7', (v) => v);
  if (_wk === 'str') return barSvg(d.map((x) => x.str), lab, '#5BC27A', (v) => (v > 0 ? '+' : '') + fmtW(Math.round(v)) + '%');
  return barSvg(d.map((x) => Math.round(x.ton / 100) / 10), lab, '#E3B341', (v) => fmtW(v));
}
const WK_NOTE = { ton: 'Тоннаж за неделю, тонн (вес × повторы).', str: 'Сила: насколько расчётный 1ПМ выше, чем в первый раз, в среднем по упражнениям недели.', cnt: 'Тренировок за неделю.' };
function weeklyHtml() {
  if (!hist().some((w) => w.status === 'completed')) return '';
  return `<div class="lab">По неделям · 12 недель</div><div class="seg seg-s" id="wkSeg">${[['ton', 'Тоннаж'], ['str', 'Сила'], ['cnt', 'Тренировки']].map(([k, l]) => `<button class="${_wk === k ? 'on' : ''}" onclick="wkSet('${k}')">${l}</button>`).join('')}</div>
    <div class="gap8"></div><div class="chart" id="wkChart">${weeklyChart()}</div><div class="faint" id="wkNote" style="font-size:11px;margin-top:6px">${WK_NOTE[_wk]}</div>`;
}
function wkSet(k) {
  _wk = k; $('#wkChart').innerHTML = weeklyChart(); $('#wkNote').textContent = WK_NOTE[k];
  document.querySelectorAll('#wkSeg button').forEach((b, i) => b.classList.toggle('on', ['ton', 'str', 'cnt'][i] === k));
}

// ---------- ФОТО ПРОГРЕССА ТЕЛА ----------
const bph = () => S.get('bphotos', []).slice().sort((a, b) => (a.d < b.d ? -1 : 1));
function bodyPhotosHtml() {
  const L = bph();
  return `<div class="lab lab-row"><span>Фото прогресса</span>${L.length > 1 ? '<a onclick="bphCompare()">Сравнить ›</a>' : ''}</div>
    <div class="bph">${L.slice().reverse().map((p) => `<button class="bph-i" style="${bg(p.img)}" onclick="bphView('${p.id}')"><span>${dShort(p.d)}</span></button>`).join('')}
      <button class="bph-i add" onclick="bphAdd()"><span class="plus">+</span><span>Фото</span></button></div>
    ${L.length ? '' : '<div class="faint" style="font-size:12px;margin-top:6px">Фоткайся раз в 2–4 недели в одном месте и при одном свете — разница будет видна честно.</div>'}`;
}
function bphAdd() {
  const inp = document.createElement('input'); inp.type = 'file'; inp.accept = 'image/*';
  inp.onchange = () => {
    const f = inp.files && inp.files[0]; if (!f) return;
    const img = new Image(), url = URL.createObjectURL(f);
    img.onload = () => {
      const k = Math.min(1, 720 / Math.max(img.width, img.height));
      const c = document.createElement('canvas'); c.width = Math.round(img.width * k); c.height = Math.round(img.height * k);
      c.getContext('2d').drawImage(img, 0, 0, c.width, c.height); URL.revokeObjectURL(url);
      const d = ($('#bD') && $('#bD').value) || isoDay();
      const L = S.get('bphotos', []); L.push({ id: uid('ph'), d, img: c.toDataURL('image/jpeg', 0.75) });
      S.set('bphotos', L); toast('Фото добавлено · ' + dShort(d)); renderBody();
    };
    img.onerror = () => tell('Не получилось открыть картинку');
    img.src = url;
  };
  inp.click();
}
function bphView(id) {
  const p = bph().find((x) => x.id === id); if (!p) return;
  const b = S.get('body', []).find((x) => x.d === p.d);
  modal(`<h2>${dFull(p.d)}</h2>${b && b.w ? `<div class="faint" style="font-size:13px">Вес в этот день: ${fmtW(b.w)} кг</div><div class="gap8"></div>` : ''}
    <img class="bph-big" src="${p.img}" alt="">
    <div class="gap14"></div><div class="btn-row"><button class="btn btn-ghost btn-sm" onclick="bphDel('${p.id}')">Удалить</button><button class="btn btn-dark btn-sm" onclick="closeModal()">Закрыть</button></div>`);
}
async function bphDel(id) { if (!(await ask('Удалить фото?', 'Это нельзя отменить.', { ok: 'Удалить', bad: true }))) return; S.set('bphotos', S.get('bphotos', []).filter((x) => x.id !== id)); closeModal(); renderBody(); }
function bphCompare(a, b) {
  const L = bph(); if (L.length < 2) return;
  a = a || L[0].id; b = b || L[L.length - 1].id;
  const A = L.find((x) => x.id === a), B = L.find((x) => x.id === b), body = S.get('body', []);
  const wOf = (d) => { const r = body.filter((x) => x.w && x.d <= d).pop(); return r ? +r.w : null; };
  const wa = wOf(A.d), wb = wOf(B.d), days = Math.round((new Date(B.d) - new Date(A.d)) / DAY);
  const sel = (cur, side) => `<select onchange="bphCompare(${side === 'a' ? 'this.value' : `'${a}'`},${side === 'b' ? 'this.value' : `'${b}'`})">${L.map((p) => `<option value="${p.id}" ${p.id === cur ? 'selected' : ''}>${dShort(p.d)}</option>`).join('')}</select>`;
  modal(`<h2>Было / стало</h2><div class="faint" style="font-size:13px">${Math.abs(days)} дн.${wa && wb ? ` · вес ${fmtW(wa)} → ${fmtW(wb)} кг (${wb - wa > 0 ? '+' : ''}${fmtW(r2(wb - wa))})` : ''}</div>
    <div class="gap8"></div><div class="cmp"><div><div class="field" style="margin:0 0 6px">${sel(a, 'a')}</div><img src="${A.img}" alt=""></div><div><div class="field" style="margin:0 0 6px">${sel(b, 'b')}</div><img src="${B.img}" alt=""></div></div>
    <div class="gap14"></div><button class="btn btn-dark" onclick="closeModal()">Закрыть</button>`);
}

// ---------- ДОСТИЖЕНИЯ И СЕРИИ ----------
function weekStreaks() { // недели подряд, где была хотя бы одна тренировка
  const set = new Set(hist().filter((w) => w.status === 'completed').map((w) => weekStart(w.start)));
  const ks = [...set].sort((a, b) => a - b);
  let best = 0, run = 0, prev = null;
  ks.forEach((k) => { run = prev != null && Math.round((k - prev) / (7 * DAY)) === 1 ? run + 1 : 1; best = Math.max(best, run); prev = k; });
  let cur = 0, w = weekStart(Date.now());
  if (!set.has(w)) w -= 7 * DAY; // текущая неделя ещё не закончилась
  while (set.has(w)) { cur++; w -= 7 * DAY; }
  return { cur, best };
}
function achStats() {
  const ws = hist().filter((w) => w.status === 'completed');
  const tons = ws.map((w) => w.list.reduce((m, x) => m + (x.st === 'done' ? tonnage(x.sets) : 0), 0));
  const maxW = ws.reduce((m, w) => Math.max(m, ...w.list.map((x) => maxOf(x.sets))), 0);
  const byMonth = {}; ws.forEach((w) => { const k = w.start.slice(0, 7); byMonth[k] = (byMonth[k] || 0) + 1; });
  let absBest = 0, run = 0;
  ws.slice().sort((a, b) => (a.start < b.start ? -1 : 1)).forEach((w) => { if (w.abs === 'done') { run++; absBest = Math.max(absBest, run); } else if (w.abs === 'skip' || w.abs === undefined) run = 0; });
  return {
    n: ws.length, tonMax: Math.max(0, ...tons) / 1000, tonAll: tons.reduce((a, b) => a + b, 0) / 1000, maxW,
    recs: ws.reduce((n, w) => n + (w.records || []).length, 0), streak: weekStreaks(), absBest,
    full: ws.filter((w) => w.list.length >= 3 && w.list.every((x) => x.st === 'done')).length,
    early: ws.some((w) => new Date(w.start).getHours() < 8), late: ws.some((w) => new Date(w.start).getHours() >= 21),
    back: ws.some((w) => w.recKind === 'back'), month: Math.max(0, ...Object.values(byMonth)),
    goals: goals().filter((g) => g.done).length, photos: S.get('bphotos', []).length,
  };
}
const ACH = [
  ['w1', '🏁', 'Первый шаг', 'Первая тренировка', (s) => [s.n, 1]],
  ['w10', '💪', 'Втянулся', '10 тренировок', (s) => [s.n, 10]],
  ['w25', '🔩', 'Железный', '25 тренировок', (s) => [s.n, 25]],
  ['w50', '⚙', 'Привычка', '50 тренировок', (s) => [s.n, 50]],
  ['w100', '🏛', 'Сотня', '100 тренировок', (s) => [s.n, 100]],
  ['w250', '👑', 'Ветеран', '250 тренировок', (s) => [s.n, 250]],
  ['s4', '🔥', 'Месяц без пропусков', '4 недели подряд с тренировками', (s) => [s.streak.best, 4]],
  ['s12', '🔥', 'Сезон', '12 недель подряд', (s) => [s.streak.best, 12]],
  ['s26', '🔥', 'Полгода', '26 недель подряд', (s) => [s.streak.best, 26]],
  ['s52', '☄', 'Год в железе', '52 недели подряд', (s) => [s.streak.best, 52]],
  ['m12', '📅', 'Плотный месяц', '12 тренировок за месяц', (s) => [s.month, 12]],
  ['kg60', '🏋', '60 кг', 'Поднять 60 кг в любом упражнении', (s) => [s.maxW, 60]],
  ['kg100', '🏋', 'Сотка', 'Поднять 100 кг', (s) => [s.maxW, 100]],
  ['kg140', '🦍', '140 кг', 'Поднять 140 кг', (s) => [s.maxW, 140]],
  ['t5', '🚚', '5 тонн за раз', 'Тоннаж тренировки 5 т', (s) => [s.tonMax, 5]],
  ['t10', '🚛', '10 тонн за раз', 'Тоннаж тренировки 10 т', (s) => [s.tonMax, 10]],
  ['ta100', '⛰', '100 тонн', 'Всего поднято 100 т', (s) => [s.tonAll, 100]],
  ['ta500', '🗻', '500 тонн', 'Всего поднято 500 т', (s) => [s.tonAll, 500]],
  ['r10', '⭐', 'Рекордсмен', '10 личных рекордов', (s) => [s.recs, 10]],
  ['r50', '🌟', 'Машина рекордов', '50 личных рекордов', (s) => [s.recs, 50]],
  ['full10', '✅', 'До конца', '10 тренировок без пропущенных упражнений', (s) => [s.full, 10]],
  ['abs10', '🧱', 'Кубики', 'Пресс 10 тренировок подряд', (s) => [s.absBest, 10]],
  ['goal1', '🎯', 'В цель', 'Достичь поставленной цели', (s) => [s.goals, 1]],
  ['ph3', '📸', 'Летопись', '3 фото прогресса', (s) => [s.photos, 3]],
  ['early', '🌅', 'Ранняя пташка', 'Тренировка до 8 утра', (s) => [+s.early, 1]],
  ['late', '🌙', 'Ночная смена', 'Тренировка после 21:00', (s) => [+s.late, 1]],
  ['back', '↺', 'Возвращение', 'Вернуться после перерыва', (s) => [+s.back, 1]],
];
function achList() {
  const s = achStats();
  return { s, list: ACH.map(([id, ic, t, d, f]) => { const [c, need] = f(s); return { id, ic, t, d, c: Math.min(c, need), need, ok: c >= need }; }) };
}
function achNew() { // новые с прошлого раза; при первом запуске всё уже полученное считается увиденным
  const { list } = achList(), seen = S.get('achSeen', null) || {}, first = !S.get('achSeen', null), fresh = [];
  list.forEach((a) => { if (a.ok && !seen[a.id]) { seen[a.id] = isoDay(); if (!first) fresh.push(a); } });
  S.set('achSeen', seen);
  return fresh;
}
function achSummary() {
  const { s, list } = achList();
  return `Получено ${list.filter((a) => a.ok).length} из ${list.length} · серия ${s.streak.cur} нед.`;
}
function renderAch() {
  achNew();
  const { s, list } = achList(), seen = S.get('achSeen', {});
  const ok = list.filter((a) => a.ok), no = list.filter((a) => !a.ok).sort((a, b) => b.c / b.need - a.c / a.need);
  const card = (a) => `<div class="ach ${a.ok ? 'ok' : ''}"><div class="ic">${a.ic}</div><div class="t">${esc(a.t)}</div><div class="d">${esc(a.d)}</div>
    ${a.ok ? `<div class="d acc">${seen[a.id] ? fmtDate(seen[a.id]) : 'получено'}</div>` : `<div class="bar"><i style="width:${Math.round(a.c / a.need * 100)}%"></i></div><div class="d">${a.need > 1 ? `${fmtW(Math.floor(a.c * 10) / 10)} / ${a.need}` : 'ещё нет'}</div>`}</div>`;
  view(`<div class="wk-top"><button class="ic-btn" onclick="goBack('#/progress')">←</button><div class="mid"><div class="eyebrow">Прогресс</div><div class="ttl">Достижения и серии</div></div></div>
  <div class="pad" style="padding-top:6px">
    <div class="stat-row"><div class="stat"><div class="num acc">${s.streak.cur}</div><div class="lbl">Серия, нед</div></div>
      <div class="stat"><div class="num">${s.streak.best}</div><div class="lbl">Лучшая серия</div></div>
      <div class="stat"><div class="num">${ok.length}<span class="faint" style="font-size:16px">/${list.length}</span></div><div class="lbl">Получено</div></div></div>
    <div class="faint" style="font-size:12px;margin-top:8px">Серия — недели подряд, в которых была хотя бы одна тренировка. Текущая неделя засчитается, как только потренируешься.</div>
    ${ok.length ? `<div class="lab">Получено</div><div class="ach-grid">${ok.map(card).join('')}</div>` : ''}
    <div class="lab">Впереди</div><div class="ach-grid">${no.map(card).join('')}</div>
    <div class="gap24"></div></div>`);
}

// ---------- ИТОГ ТРЕНИРОВКИ: новые достижения и цели ----------
function doneExtrasHtml(w) {
  const latest = hist().filter((x) => x.status === 'completed').sort((a, b) => (a.start < b.start ? 1 : -1))[0];
  if (!latest || latest.id !== w.id) return '';
  const a = achNew(), g = markGoals();
  if (!a.length && !g.length) return '';
  return `${g.length ? `<div class="lab">Цель достигнута</div><div class="note good-b">${g.map((x) => `🎯 <b>${esc(goalTitle(x))}</b>`).join('<br>')}</div>` : ''}
    ${a.length ? `<div class="lab">Новые достижения</div><div class="ach-grid">${a.map((x) => `<div class="ach ok pop"><div class="ic">${x.ic}</div><div class="t">${esc(x.t)}</div><div class="d">${esc(x.d)}</div></div>`).join('')}</div>` : ''}`;
}

// ---------- ЧТО НОВОГО (по кнопке) ----------
function showChangelog() {
  const vers = Object.keys(CHANGELOG).sort((a, b) => verCmp(b, a)).slice(0, 3);
  modal(`<h2>Что нового</h2>${vers.map((v) => `<div class="lab">Версия ${v}</div><ul class="plain">${CHANGELOG[v].map((l) => `<li>${esc(l)}</li>`).join('')}</ul>`).join('')}
    <div class="gap14"></div><button class="btn btn-primary" onclick="closeModal()">Закрыть</button>`);
}

// уже полученные достижения при первом запуске 1.20 не показываем как новые
document.addEventListener('DOMContentLoaded', () => { if (S.get('achSeen', null) === null) { try { achNew(); } catch (e) { logErr('error', e.message, e.stack); } } });
