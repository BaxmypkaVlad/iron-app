/* IRON 1.14 — дневник силовых тренировок Влада.
   Логика из fitness_bot (Telegram) + таймер отдыха, история весов, подсказка прогрессии,
   калькулятор блинов, заметки, вес тела и замеры, расчётный 1ПМ, свои тренировки и суперсеты,
   автокопия, напоминания и уведомление таймера при заблокированном экране.
   Все данные — только на телефоне (localStorage WebView). */
'use strict';

// ---------- хранилище ----------
const P = 'iron:';
const S = {
  get(k, d) { try { const v = localStorage.getItem(P + k); return v === null ? d : JSON.parse(v); } catch { return d; } },
  set(k, v) {
    try { localStorage.setItem(P + k, JSON.stringify(v)); }
    catch (e) { tell('Не удалось сохранить', 'Закончилось место. Удали фото у пары упражнений.'); }
  },
  del(k) { try { localStorage.removeItem(P + k); } catch {} },
};
const $ = (s) => document.querySelector(s);

// ---------- журнал ошибок ----------
const appVer = () => { try { return APP_VERSION; } catch { return '?'; } };
function logErr(kind, msg, stack) {
  try {
    const L = S.get('errlog', []), m = String(msg || 'неизвестная ошибка').slice(0, 300), last = L[L.length - 1];
    if (last && last.m === m && Date.now() - last.t < 10000) last.n = (last.n || 1) + 1;
    else L.push({ t: Date.now(), v: appVer(), h: location.hash || '#/', k: kind, m, s: String(stack || '').split('\n').slice(0, 5).map((x) => x.trim().replace(/file:\/\/\/android_asset\/www\//g, '')).join(' | ').slice(0, 600) });
    localStorage.setItem(P + 'errlog', JSON.stringify(L.slice(-40)));
  } catch {}
}
window.addEventListener('error', (e) => logErr('error', e.message, (e.error && e.error.stack) || `${e.filename}:${e.lineno}:${e.colno}`));
window.addEventListener('unhandledrejection', (e) => logErr('promise', (e.reason && e.reason.message) || e.reason, e.reason && e.reason.stack));
const esc = (s) => String(s ?? '').replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
const num = (v) => { const n = parseFloat(String(v ?? '').replace(',', '.')); return isFinite(n) ? n : NaN; };
const r2 = (v) => Math.round(v * 100) / 100;
const fmtW = (w) => String(r2(w)).replace('.', ',');
const setStr = (s) => `${fmtW(+s.w)} × ${s.r}`;
const go = (h) => { if (location.hash === h) route(); else location.hash = h; };
const pad2 = (n) => String(n).padStart(2, '0');
function mmss(sec) {
  sec = Math.max(0, Math.floor(sec));
  const h = Math.floor(sec / 3600), m = Math.floor((sec % 3600) / 60), s = sec % 60;
  return h ? `${h}:${pad2(m)}:${pad2(s)}` : `${pad2(m)}:${pad2(s)}`;
}
const dShort = (iso) => new Date(iso).toLocaleDateString('ru-RU', { day: 'numeric', month: 'short' }).replace('.', '');
const dFull = (iso) => new Date(iso).toLocaleDateString('ru-RU', { day: 'numeric', month: 'long', weekday: 'short' });
const sameDay = (a, b) => new Date(a).toDateString() === new Date(b).toDateString();
const isoDay = (d = new Date()) => `${d.getFullYear()}-${pad2(d.getMonth() + 1)}-${pad2(d.getDate())}`;
const uid = (p) => p + Date.now().toString(36) + Math.random().toString(36).slice(2, 5);
const NATIVE = () => !!(window.Android && Android.notifyAt);
function toast(msg) {
  const t = $('#toast'); t.textContent = msg; t.classList.add('on');
  clearTimeout(toast._t); toast._t = setTimeout(() => t.classList.remove('on'), 2000);
}

// ---------- константы (как в боте) ----------
const TYPES0 = ['Руки + грудь', 'Ноги', 'Плечи + спина'];
const LIGHT = 'Лёгкая тренировка';
const LIGHT_SIZE = 4;
const DOW = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
const DOW_FULL = ['понедельник', 'вторник', 'среда', 'четверг', 'пятница', 'суббота', 'воскресенье'];
const DEF_SCHED_NAMES = ['Руки + грудь', 'Отдых', 'Ноги', 'Отдых', 'Плечи + спина', 'Анализ', 'Отдых'];
const PLATES = [25, 20, 15, 10, 5, 2.5, 1.25];
const wdIdx = (d = new Date()) => (d.getDay() + 6) % 7;
const DEF_SET = { rest: 90, sets: 3, step: 2.5, warmup: true, goal: 10, bar: 20, autoBackup: 'week', vibe: 'short', motiv: true, abs: true, autoUpd: true, feel: true, haptic: true, deloadTip: true, remind: false, remindTime: '17:00', lastAuto: null, warmSets: true };
const settings = () => ({ ...DEF_SET, ...S.get('settings', {}) });
const setSettings = (patch) => S.set('settings', { ...S.get('settings', {}), ...patch });

const TREADMILL = { t: 'Разминка 1 · беговая дорожка', min: 6, text: '5–7 минут в лёгком темпе. Нужно разогнать пульс, разогреть мышцы и связки перед нагрузкой.' };
const BODY = { t: 'Разминка 2 · всё тело', min: 5, text: 'Суставная гимнастика и динамическая растяжка: шея, плечи, локти, кисти, корпус, поясница, тазобедренные, колени, голеностоп. 5 минут — и можно начинать.' };
const SKIP_WARNING = 'Без разминки риск травмы выше в разы — холодные мышцы и связки плохо переносят рабочие веса. И в полную силу без разогрева не поработаешь.';
const RECOVERY = ['Лёгкая прогулка 20–40 минут', 'Растяжка 10–15 минут', 'Мобилити для спины и плеч', 'Сон и отдых', 'Массаж / ролл / расслабление мышц', 'Тёплый душ', 'Пить больше воды'];
const FINISH = {
  weak: ['Сегодня получилось не очень мощно. Это лучше, чем ничего, но в следующий раз попробуй дойти хотя бы до половины.',
    'Старт был, до конца не дошёл. В следующий раз попробуй закрыть хотя бы 50% плана.',
    'Сегодня поработал по минимуму. Лучше нуля, но впереди есть к чему стремиться.'],
  good: ['Неплохо, ты сделал большую часть тренировки. До полного результата осталось совсем немного.',
    'Хороший заход — основное сделано. В следующий раз можно добить до конца.',
    'Крепкая тренировка, почти полный план. Финиш близко — добей в следующий раз.'],
  perfect: ['Отлично, молодец. Тренировка выполнена полностью — сегодня ты реально закрыл план.',
    'Чистая работа. Все упражнения выполнены, сегодня без слабых мест.',
    '100% плана. Тренировка закрыта на максимум. Так и держим.'],
};
const MOTIVATION = ['Главное — не пропускать. Регулярность всё решает.', 'Маленькие шаги складываются в результат.', 'Тело помнит каждое усилие.',
  'Сравнивай только с собой вчерашним.', 'Прогресс — это марафон, не спринт.', 'Каждая тренировка — вклад в результат.',
  'Дисциплина бьёт мотивацию. Завтра снова в зал.', 'Сильнее становится тот, кто возвращается.'];
const pick = (a) => a[Math.floor(Math.random() * a.length)];

// ---------- данные: упражнения, тренировки, расписание ----------
function migrate() {
  if (!S.get('lib', null)) {
    const src = ((window.BUNDLE && BUNDLE.lib) || []).slice().sort((a, b) => (a.order || 99) - (b.order || 99));
    S.set('lib', src.map((e, i) => ({
      id: 'x' + (i + 1), name: e.exercise_name, type: e.workout_type, muscle: e.muscle_group || '',
      desc: e.description || '', yt: e.youtube_url || '', photo: e.photo_url ? 'img/' + String(e.photo_url).split('/').pop() : '', order: e.order || 99,
    })));
  }
  // 1.0 → 1.1: тип упражнения превращается в тренировку-программу, расписание — в id программ
  if (!S.get('programs', null)) {
    const L = S.get('lib', []);
    const ps = TYPES0.map((t, i) => ({
      id: 'p' + (i + 1), name: t,
      items: L.filter((e) => e.type === t).sort((a, b) => (a.order || 99) - (b.order || 99)).map((e) => ({ id: e.id, ss: false })),
    }));
    S.set('programs', ps);
    const sc = S.get('schedule', null) || DEF_SCHED_NAMES;
    S.set('schedule', sc.map((v) => v === 'Отдых' ? 'rest' : v === 'Анализ' ? 'analysis' : ((ps.find((p) => p.name === v) || {}).id || 'rest')));
  }
  if (!S.get('workouts', null)) S.set('workouts', (window.BUNDLE && BUNDLE.seed) || []);
  if (!S.get('body', null)) S.set('body', []);
  if (!S.get('skips', null)) S.set('skips', []);
  // 1.20: названия, набранные КАПСОМ, — в обычный регистр (история переименовывается вместе с ними)
  if (!S.get('capsFix', 0)) {
    const L = S.get('lib', []), ren = {};
    L.forEach((e) => { const n = e.name || ''; if (/[А-ЯЁA-Z]{4}/.test(n) && n === n.toUpperCase()) { const m = n.charAt(0) + n.slice(1).toLowerCase(); ren[n] = m; e.name = m; } });
    if (Object.keys(ren).length) {
      S.set('lib', L);
      const ws = S.get('workouts', []); ws.forEach((w) => { (w.list || []).forEach((x) => { if (ren[x.name]) x.name = ren[x.name]; }); w.records = (w.records || []).map((r) => ren[r] || r); }); S.set('workouts', ws);
      const a = S.get('active', null); if (a) { a.list.forEach((x) => { if (ren[x.name]) x.name = ren[x.name]; }); S.set('active', a); }
    }
    S.set('capsFix', 1);
  }
  if (!S.get('since', null)) {
    const own = hist().filter((w) => !w.imported && w.status === 'completed').map((w) => isoDay(new Date(w.start))).sort();
    S.set('since', own[0] || isoDay());
  }
}
const lib = () => S.get('lib', []);
const exById = (id) => lib().find((e) => e.id === id);
const exInfo = (name) => lib().find((e) => e.name === name);
const progs = () => S.get('programs', []);
const progById = (id) => progs().find((p) => p.id === id);
const progEx = (p) => (p ? p.items.map((it) => ({ ...exById(it.id), ss: it.ss })).filter((e) => e.id) : []);
const sched = () => { const s = S.get('schedule', null); return Array.isArray(s) && s.length === 7 ? s : ['p1', 'rest', 'p2', 'rest', 'p3', 'analysis', 'rest']; };
function schedEntry(i) {
  const v = sched()[i];
  if (v === 'analysis') return { kind: 'analysis' };
  const p = progById(v);
  return p ? { kind: 'prog', p } : { kind: 'rest' };
}
// разовые изменения плана на конкретную дату: { 'YYYY-MM-DD': pid | 'rest' }
const moves = () => S.get('moves', {});
function planFor(iso) {
  const base = schedEntry(wdIdx(new Date(iso + 'T12:00:00')));
  const raw = moves()[iso];
  if (raw !== undefined) {
    const v = typeof raw === 'string' ? { pid: raw, t: '' } : raw;
    if (v.pid === 'rest') return { kind: 'rest', moved: true, t: 'move', orig: base };
    const p = progById(v.pid);
    if (p) {
      let t = v.t || (base.kind === 'prog' && base.p.id !== p.id ? 'swap' : 'move');
      if (t === 'swap' && base.kind !== 'prog') t = 'add';
      return { kind: 'prog', p, moved: true, t, orig: base };
    }
  }
  return base;
}
const isSwap = (w) => !!(w && w.plan && w.plan.pid && w.pid !== w.plan.pid);
const shortName = (n) => { const w = String(n).split(/[\s+]+/).filter(Boolean)[0] || ''; return w.length > 7 ? w.slice(0, 6) + '.' : w; };
const ytUrl = (e) => (e && e.yt) || ('https://www.youtube.com/results?search_query=' + encodeURIComponent((e ? e.name : '') + ' техника'));
const photoOf = (name) => { const e = exInfo(name); return e && e.photo ? e.photo : ''; };
const bg = (u) => u ? `background-image:url('${String(u).replace(/'/g, '%27')}')` : '';
function openUrl(u) { if (window.Android && Android.openUrl) Android.openUrl(u); else window.open(u, '_blank'); }

// ---------- история и расчёты ----------
const hist = () => S.get('workouts', []);
function exSessions(name) {
  const out = [];
  for (const w of hist()) {
    if (w.status !== 'completed') continue;
    for (const x of w.list) if (x.name === name && x.st === 'done' && x.sets.length) out.push({ date: w.start, wid: w.id, type: w.type, sets: x.sets, rec: !!w.rec && w.recKind !== 'back' });
  }
  return out.sort((a, b) => (a.date < b.date ? -1 : 1));
}
const maxOf = (sets) => sets.length ? Math.max(...sets.map((s) => +s.w || 0)) : 0;
const bestSet = (sets) => sets.reduce((b, s) => (!b || +s.w > +b.w || (+s.w === +b.w && +s.r > +b.r)) ? s : b, null);
const tonnage = (sets) => sets.reduce((t, s) => t + (+s.w || 0) * (+s.r || 0), 0);
const E1_MAXR = 12; // выше 12 повторов формула сильно завышает — считаем как 12
const e1 = (w, r) => (+r <= 1 ? +w : +w * (1 + Math.min(+r, E1_MAXR) / 30)); // формула Эпли
const e1Of = (sets) => sets.reduce((m, s) => Math.max(m, e1(s.w, s.r)), 0);
const prevResult = (name) => { const ss = exSessions(name), n = ss.filter((x) => !x.rec); const src = n.length ? n : ss; return src.length ? src[src.length - 1] : null; };
const prOf = (name) => exSessions(name).reduce((m, s) => Math.max(m, maxOf(s.sets)), 0);
const goalOf = (name) => +((exInfo(name) || {}).goal) || settings().goal;

// Подсказка прогрессии (двойная прогрессия): все рабочие подходы на цель повторов → прибавляй вес
// + оценка тяжести подходов (e: 1 легко, 2 норм, 3 на пределе)
const FEEL_E = { 1: 'легко', 2: 'норм', 3: 'на пределе' };
const roundStep = (w) => { const st = settings().step || 2.5; return r2(Math.max(0, Math.round(w / st) * st)); };
function suggestion(name) {
  const prev = prevResult(name); if (!prev) return null;
  const st = settings(), goal = goalOf(name), m = maxOf(prev.sets);
  if (!(m > 0)) return null;
  const top = prev.sets.filter((s) => +s.w === m), reps = top.map((s) => +s.r);
  const rated = top.filter((s) => s.e), easy = rated.length && rated.every((s) => s.e === 1), hard = rated.some((s) => s.e === 3);
  const how = rated.length ? ` (${[...new Set(rated.map((s) => FEEL_E[s.e]))].join(' / ')})` : '';
  if (reps.every((r) => r >= goal)) {
    if (hard) return { w: m, up: false, text: `В прошлый раз ${fmtW(m)} кг × ${reps.join(', ')} — цель выполнена, но <b>на пределе</b>. Закрепи: <b>${fmtW(m)} кг</b> ещё раз, пусть станет «норм» — тогда прибавишь.` };
    const w = r2(m + st.step * (easy ? 2 : 1));
    return { w, up: true, text: `В прошлый раз ${fmtW(m)} кг × ${reps.join(', ')}${how} — цель ${goal} повторов выполнена. <b>Сегодня бери ${fmtW(w)} кг.</b>${easy ? ' Было легко — шаг двойной.' : ''}` };
  }
  if (hard && rated.every((s) => s.e === 3) && Math.min(...reps) <= goal - 3) {
    const w = roundStep(m - st.step);
    return { w, up: false, down: true, text: `В прошлый раз ${fmtW(m)} кг × ${reps.join(', ')} — на пределе и далеко от цели ${goal}. Сбрось до <b>${fmtW(w)} кг</b>, сделай чисто ${goal} повторов и иди вверх заново.` };
  }
  return { w: m, up: false, text: `Оставь <b>${fmtW(m)} кг</b> и добери до ${goal} повторов в рабочих подходах (в прошлый раз: ${reps.join(', ')}${how}). Получится — прибавишь вес.` };
}
// застой: 3 последние обычные тренировки не сильнее той, что была перед ними
function plateauOf(name) {
  const ss = exSessions(name).filter((x) => !x.rec);
  if (ss.length < 4) return null;
  const e = ss.map((x) => e1Of(x.sets)), ref = e[e.length - 4], recent = Math.max(...e.slice(-3));
  if (!(ref > 0) || recent > ref * 1.005) return null;
  return { ref, recent, since: ss[ss.length - 3].date };
}
const setExGoal = (name, g) => { const L = lib(), e = L.find((x) => x.name === name); if (e) { e.goal = g; S.set('lib', L); } };
function plateauHtml(name) {
  const p = plateauOf(name); if (!p) return '';
  const g = goalOf(name), heavy = g >= 8;
  return `<div class="note bad-b" style="margin-top:8px"><div class="eyebrow" style="margin-bottom:6px;color:var(--bad)">Застой · 3 тренировки без роста</div>
    1ПМ держится около <b>${fmtW(Math.round(p.recent * 2) / 2)} кг</b>. Мышцы привыкли — пора встряхнуть. Варианты:
    <div class="gap8"></div><button class="btn btn-dark btn-sm" onclick="setExGoal(active().list[active().cur].name,${heavy ? 6 : 12});renderExercise();toast('Цель изменена: ${heavy ? 6 : 12} повторов')">${heavy ? 'Тяжелее: цель 6 повторов' : 'Объём: цель 12 повторов'}</button>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="swapExModal(active().cur)">⇄ Заменить на похожее</button>
    <div class="faint" style="font-size:12px;margin-top:6px">Или разгрузочная неделя: −15% веса, и через неделю обычно идёт новый рост.</div></div>`;
}

// ---------- разгрузочная неделя ----------
const deloadNow = () => { const d = S.get('deload', null), t = isoDay(); return d && t >= d.from && t <= d.to ? d : null; };
function deloadNeed() {
  // недели подряд с ≥2 обычными тренировками после последней разгрузки
  const ws = hist().filter((w) => w.status === 'completed' && !w.rec), d = S.get('deload', null);
  const after = d ? ws.filter((w) => w.start.slice(0, 10) > d.to) : ws;
  let weeks = 0;
  const mon = weekDates()[0];
  for (let k = 1; k <= 26; k++) {
    const a = new Date(mon); a.setDate(a.getDate() - 7 * k); const b = new Date(a); b.setDate(b.getDate() + 7);
    if (after.filter((w) => new Date(w.start) >= a && new Date(w.start) < b).length >= 2) weeks++; else break;
  }
  const stuck = [...new Set(ws.flatMap((w) => w.list.map((x) => x.name)))].filter((n) => plateauOf(n)).length;
  return { weeks, stuck, need: weeks >= 6 || stuck >= 3 };
}
function deloadCard() {
  const st = settings(); if (!st.deloadTip) return '';
  const d = deloadNow();
  if (d) return `<div class="note" style="border-left:3px solid #7AA2F7;margin-top:10px"><b>Разгрузочная неделя</b> до ${dShort(d.to)}: веса ~85%, без отказа и рекордов. Тренировки засчитываются как восстановление.
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="endDeload()">Закончить разгрузку</button></div>`;
  if (active() || (S.get('deloadSnooze', 0) > Date.now())) return '';
  const n = deloadNeed(); if (!n.need) return '';
  return `<div class="note" style="border-left:3px solid #7AA2F7;margin-top:10px"><b>Пора разгрузочная неделя</b><br>${n.weeks >= 6 ? `${n.weeks} недель подряд под нагрузкой` : `Застой в ${n.stuck} упражнениях`}. Неделя на ~85% веса даст связкам и нервной системе восстановиться — после неё обычно идут новые рекорды.
    <div class="gap8"></div><div class="btn-row"><button class="btn btn-dark btn-sm" onclick="startDeload()">Начать (7 дней)</button><button class="btn btn-ghost btn-sm" onclick="S.set('deloadSnooze',Date.now()+7*864e5);route()">Позже</button></div></div>`;
}
function startDeload() { const t = new Date(), e = new Date(); e.setDate(e.getDate() + 6); S.set('deload', { from: isoDay(t), to: isoDay(e) }); toast('Разгрузка на 7 дней'); route(); }
function endDeload() { const d = S.get('deload', null); if (d) { const y = new Date(); y.setDate(y.getDate() - 1); d.to = isoDay(y); S.set('deload', d); } route(); }

// ---------- самочувствие перед тренировкой ----------
let _feel = null, _feelPend = null;
function feelModal(pid) {
  _feel = _feel && _feel.pid === pid ? _feel : { pid, s: 0, e: 0 };
  const row = (k, lo, hi) => `<div class="feel-row">${[1, 2, 3, 4, 5].map((v) => `<button class="${_feel[k] === v ? 'on' : ''}" onclick="feelPick('${k}',${v},this)">${v}</button>`).join('')}</div><div class="feel-lbl"><span>${lo}</span><span>${hi}</span></div>`;
  modal(`<h2>Как ты сегодня?</h2><div class="faint" style="font-size:13px">Две секунды — и тренировка подстроится под самочувствие.</div>
    <div class="lab">Сон</div>${row('s', 'плохо спал', 'выспался')}
    <div class="lab">Энергия</div>${row('e', 'разбит', 'полон сил')}
    <div class="gap14"></div><button id="feel-go" class="btn btn-primary" ${_feel.s && _feel.e ? '' : 'disabled style="opacity:.4"'} onclick="feelGo()">Начать тренировку</button>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="closeModal();startProgram('${pid}',{feel:null})">Пропустить вопрос</button>`);
}
// выбор цифры меняет только кнопки, без перерисовки окна (иначе мерцание)
function feelPick(k, v, btn) {
  if (!_feel) return;
  _feel[k] = v;
  btn.parentNode.querySelectorAll('button').forEach((b) => b.classList.toggle('on', b === btn));
  const go = document.getElementById('feel-go');
  if (go) { const ok = !!(_feel.s && _feel.e); go.disabled = !ok; go.style.opacity = ok ? '' : '.4'; }
}
function feelGo() {
  const f = { s: _feel.s, e: _feel.e }, pid = _feel.pid, sc = (f.s + f.e) / 2;
  _feel = null; _feelPend = f;
  if (sc <= 2 && !deloadNow()) {
    modal(`<h2>Тело просит пощады</h2><div class="faint" style="font-size:14px;line-height:1.5">Сон ${f.s}/5, энергия ${f.e}/5. В таком состоянии рекорды не ставятся, а риск травмы выше.<br><br>Предлагаю <b>облегчённый вариант</b>: веса ~85%, без отказа. Тренировка засчитается как восстановительная и не испортит подсказки прибавки.</div>
      <div class="gap14"></div><button class="btn btn-primary" onclick="closeModal();startProgram('${pid}',{feel:_feelPend,mode:'light'})">Облегчённый вариант</button>
      <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="closeModal();startProgram('${pid}',{feel:_feelPend})">Всё равно обычная</button>`);
    return;
  }
  closeModal(); startProgram(pid, { feel: f });
}
const modeK = (a) => (a && a.mode ? 0.85 : 1);

// ---------- активная тренировка ----------
const active = () => S.get('active', null);
const saveActive = (a) => S.set('active', a);
function buildList(items) {
  // items: [{id, ss}] ; ss — суперсет со следующим упражнением
  const valid = items.map((it) => ({ e: exById(it.id), ss: it.ss })).filter((o) => o.e);
  let g = 0;
  return valid.map((o, k) => {
    const prevSs = k > 0 && valid[k - 1].ss;
    const linked = (o.ss && k < valid.length - 1) || prevSs;
    let sg = null;
    if (linked) { if (!prevSs) g++; sg = g; }
    return { name: o.e.name, muscle: o.e.muscle || '', st: 'todo', sets: [], sg };
  });
}
function newWorkout(name, items, pid, opt) {
  opt = opt || {};
  const pe = planFor(isoDay());
  const pp = pe.kind === 'prog' ? (pe.t === 'swap' && pe.orig && pe.orig.kind === 'prog' ? pe.orig.p : pe.p) : null;
  const a = { id: 'w' + Date.now(), type: name, pid: pid || null, plan: pp ? { pid: pp.id, name: pp.name } : null, start: new Date().toISOString(), list: buildList(items), cur: null, warm: settings().warmup ? 0 : 2, feel: opt.feel || null, mode: deloadNow() ? 'deload' : opt.mode || null };
  a.askExtra = lastExtras(a).xs.length > 0;
  saveActive(a);
  return a;
}
function startProgram(pid, opt) {
  if (active()) { go('#/w'); return; }
  const p = progById(pid); if (!p) return;
  if (!progEx(p).length) { tell('Тренировка пустая', 'В ней пока нет упражнений. Добавь их во вкладке «Упражнения».'); return; }
  if (!opt && settings().feel) { feelModal(pid); return; }
  newWorkout(p.name, p.items, p.id, opt);
  go('#/w');
}
function startLight() {
  if (active()) { go('#/w'); return; }
  const all = lib();
  if (all.length < LIGHT_SIZE) { tell('Мало упражнений', 'Для лёгкой тренировки нужно хотя бы 4 упражнения в библиотеке.'); return; }
  const picked = all.slice().sort(() => Math.random() - 0.5).slice(0, LIGHT_SIZE).map((e) => ({ id: e.id, ss: false }));
  newWorkout(LIGHT, picked);
  go('#/w');
}
// начатое, но не доделанное упражнение (подходов меньше плана) — к нему всегда возвращаемся
function openIdx(a) {
  if (!a) return -1;
  const need = settings().sets;
  const isOpen = (k) => { const x = a.list[k]; return x && x.st === 'todo' && x.sets.length > 0 && x.sets.length < need; };
  if (a.cur != null && groupOf(a, a.cur).some(isOpen)) return a.cur;
  return a.list.findIndex((x, k) => isOpen(k));
}
const nextTodo = (a) => { const o = openIdx(a); return o >= 0 ? o : a.list.findIndex((x) => x.st === 'todo'); };
function resumeWorkout() {
  const a = active(); if (!a) return go('#/');
  const o = openIdx(a);
  if (o >= 0 && a.warm >= 2) { a.cur = o; saveActive(a); go('#/w/ex'); } else go('#/w');
}
const groupOf = (a, i) => { const g = a.list[i].sg; return g == null ? [i] : a.list.map((x, k) => (x.sg === g ? k : -1)).filter((k) => k >= 0); };
function beginExercise(i, force) {
  const a = active(); if (!a) return go('#/');
  if (a.warm < 2) { go('#/w/warm'); return; }
  if (i == null || i < 0) i = nextTodo(a);
  if (i < 0) { go('#/w'); return; }
  const o = openIdx(a);
  if (!force && o >= 0 && o !== i && !groupOf(a, o).includes(i)) {
    const x = a.list[o];
    modal(`<h2>Сначала закончи упражнение</h2>
      <div class="note acc-b"><b>${esc(x.name)}</b><br>Сделано ${x.sets.length} из ${settings().sets} подходов: ${x.sets.map(setStr).join(' · ')}</div>
      <div class="gap14"></div><button class="btn btn-primary" onclick="closeModal();beginExercise(${o},true)">Вернуться к «${esc(x.name)}»</button>
      <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="closeModal();finishEarly(${o},${i})">Закончить его досрочно и перейти</button>`);
    return;
  }
  if (a.cur != null && a.cur !== i && !groupOf(a, a.cur).includes(i)) {
    for (const k of groupOf(a, a.cur)) { const c = a.list[k]; if (c.sets.length && c.st === 'todo') c.st = 'done'; }
  }
  if (a.list[i].st === 'skip') a.list[i].st = 'todo';
  a.cur = i; a.msg = null;
  saveActive(a);
  go('#/w/ex');
}
function finishEarly(o, next) {
  const a = active(); if (!a) return;
  for (const k of groupOf(a, o)) { const c = a.list[k]; if (c.st === 'todo') c.st = c.sets.length ? 'done' : 'skip'; }
  if (a.cur != null && groupOf(a, o).includes(a.cur)) a.cur = null;
  saveActive(a);
  beginExercise(next, true);
}
async function warmDone(skip) {
  if (skip && !(await ask('Пропустить разминку?', SKIP_WARNING, { ok: 'Всё равно пропустить', no: 'Сделаю разминку', bad: true }))) return;
  const a = active(); if (!a) return;
  a.warm = Math.min(2, a.warm + 1);
  saveActive(a);
  if (a.warm < 2) route(); else beginExercise(nextTodo(a));
}
function recordSet() {
  const a = active(); if (!a || a.cur == null) return;
  const x = a.list[a.cur];
  const w = num($('#inW').value), r = Math.round(num($('#inR').value));
  if (!(w >= 0)) { toast('Введи вес'); return; }
  if (!(r > 0)) { toast('Введи повторы'); return; }
  const histPr = prOf(x.name), prBefore = Math.max(histPr, maxOf(x.sets));
  x.sets.push({ w, r, t: Date.now() });
  const st = settings();
  if (histPr > 0 && w > prBefore) toast('Новый рекорд: ' + fmtW(w) + ' кг');
  else toast(`Подход ${x.sets.length} записан: ${setStr({ w, r })}`);
  const grp = groupOf(a, a.cur);
  if (grp.length > 1) {
    // суперсет: переходим к следующему упражнению связки, отдых — после полного круга
    const pos = grp.indexOf(a.cur);
    let nextK = null;
    for (let s = 1; s <= grp.length; s++) { const k = grp[(pos + s) % grp.length]; if (a.list[k].st === 'todo' && a.list[k].sets.length < st.sets) { nextK = k; break; } }
    const wrapped = nextK == null || grp.indexOf(nextK) <= pos;
    if (nextK != null && nextK !== a.cur) { a.cur = nextK; setTimeout(() => toast(`Суперсет → ${a.list[nextK].name}`), 50); }
    if (wrapped && nextK != null) startRest(restOf(x.name));
  } else if (x.sets.length < st.sets) startRest(restOf(x.name));
  saveActive(a);
  renderExercise();
}
function rateSet(j, e) {
  const a = active(); if (!a || a.cur == null) return; const s0 = a.list[a.cur].sets[j]; if (!s0) return;
  s0.e = s0.e === e ? undefined : e; saveActive(a); renderExercise();
}
function delSet(k) {
  const a = active(); if (!a || a.cur == null) return;
  const cur = a.cur, s0 = a.list[cur].sets.splice(k, 1)[0]; if (!s0) return;
  saveActive(a); renderExercise();
  undoBar(`Подход ${k + 1} удалён (${setStr(s0)})`, () => {
    const b = active(); if (!b || !b.list[cur]) return;
    b.list[cur].sets.splice(Math.min(k, b.list[cur].sets.length), 0, s0); saveActive(b);
    if ((location.hash || '') === '#/w/ex') renderExercise();
  });
}
function undoBar(text, fn) {
  let el = $('#undoBar');
  if (!el) { el = document.createElement('div'); el.id = 'undoBar'; el.className = 'undo-bar'; document.body.appendChild(el); }
  el.innerHTML = `<span>${esc(text)}</span><button>Вернуть</button>`;
  el.querySelector('button').onclick = () => { clearTimeout(undoBar._t); el.classList.remove('on'); fn(); };
  el.classList.add('on'); clearTimeout(undoBar._t); undoBar._t = setTimeout(() => el.classList.remove('on'), 5000);
}
function editSet(k) {
  const a = active(); if (!a || a.cur == null) return; const s0 = a.list[a.cur].sets[k]; if (!s0) return; const st = settings();
  modal(`<h2>Подход ${k + 1}</h2><div class="faint" style="font-size:13px">Исправь, если ошибся при записи.</div><div class="gap14"></div>
    <div class="inputs">
      <div class="stepper"><div class="l">Вес, кг</div><div class="ctl"><button onclick="bump('eW',-${st.step})">−</button><input id="eW" type="text" inputmode="decimal" autocomplete="off" value="${+s0.w}"><button onclick="bump('eW',${st.step})">+</button></div></div>
      <div class="stepper"><div class="l">Повторы</div><div class="ctl"><button onclick="bump('eR',-1)">−</button><input id="eR" type="text" inputmode="numeric" autocomplete="off" value="${s0.r}"><button onclick="bump('eR',1)">+</button></div></div>
    </div>
    <div class="gap14"></div><button class="btn btn-primary" onclick="saveSet(${k})">Сохранить</button>
    <div class="gap8"></div><div class="btn-row"><button class="btn btn-ghost btn-sm" onclick="closeModal();delSet(${k})">Удалить подход</button><button class="btn btn-ghost btn-sm" onclick="closeModal()">Отмена</button></div>`);
}
function saveSet(k) {
  const a = active(); if (!a || a.cur == null) return; const s0 = a.list[a.cur].sets[k]; if (!s0) return;
  const w = num($('#eW').value), r = Math.round(num($('#eR').value));
  if (!(w >= 0) || !(r > 0)) { toast('Проверь вес и повторы'); return; }
  s0.w = w; s0.r = r; saveActive(a); closeModal(); renderExercise(); toast('Подход исправлен');
}
function compareMsg(name, sets) {
  const cur = maxOf(sets), prev = prevResult(name);
  if (!prev) return { kind: 'acc', text: `Первая запись по упражнению: <b>${fmtW(cur)} кг</b>. Это точка отсчёта.` };
  const pm = maxOf(prev.sets);
  if (cur > pm) return { kind: 'good', text: `Новый рекорд по упражнению.<br>Было: <b>${fmtW(pm)} кг</b> · Сегодня: <b>${fmtW(cur)} кг</b>` };
  if (cur === pm) return { kind: 'acc', text: `Вес такой же, как в прошлый раз (${fmtW(cur)} кг). Хорошая стабильность.` };
  return { kind: 'bad', text: `Сегодня вес ниже прошлого результата (${fmtW(cur)} против ${fmtW(pm)} кг). Это нормально, главное — техника и регулярность.` };
}
async function finishExercise(sure) {
  const a = active(); if (!a || a.cur == null) return;
  const grp = groupOf(a, a.cur);
  const need = settings().sets, short = grp.map((k) => a.list[k]).filter((x) => x.sets.length > 0 && x.sets.length < need);
  const cur = a.list[a.cur].name, still = () => { const b = active(); return b && b.cur != null && b.list[b.cur].name === cur; }; // пока окно открыто, часы могли уйти дальше
  if (!sure && short.length) {
    if (await ask('Закончить досрочно?', short.map((x) => `«${x.name}»: сделано ${x.sets.length} из ${need} подходов`).join('\n'), { ok: 'Закончить упражнение', no: 'Доделаю подходы' }) && still()) finishExercise(true);
    return;
  }
  if (!grp.some((k) => a.list[k].sets.length)) { if (await ask('Пропустить упражнение?', 'Ни одного подхода не записано.', { ok: 'Пропустить', no: 'Вернуться' }) && still()) skipExercise(); return; }
  const parts = [];
  let kind = 'acc';
  for (const k of grp) {
    const x = a.list[k];
    if (x.sets.length) {
      const m = compareMsg(x.name, x.sets); x.st = 'done';
      parts.push(grp.length > 1 ? `<b>${esc(x.name)}:</b> ${m.text}` : m.text);
      if (m.kind === 'good') kind = 'good'; else if (m.kind === 'bad' && kind !== 'good') kind = 'bad';
    } else if (x.st === 'todo') x.st = 'skip';
  }
  a.msg = { name: grp.length > 1 ? 'Суперсет' : a.list[a.cur].name, kind, text: parts.join('<br><br>') };
  a.cur = null;
  saveActive(a);
  go('#/w');
}
function skipExercise() {
  const a = active(); if (!a || a.cur == null) return;
  const x = a.list[a.cur];
  x.st = x.sets.length ? 'done' : 'skip';
  a.cur = null; a.msg = null;
  saveActive(a);
  const n = nextTodo(a);
  if (n >= 0) beginExercise(n); else go('#/w');
}
async function finishWorkout(mode) {
  const a = active(); if (!a) return;
  if (!mode && settings().abs && !a.absOffered && a.type !== LIGHT && a.list.some((x) => x.st === 'done' || x.sets.length)
      && !a.list.some((x) => isAbsEx(x) && x.sets.length)) { stopRest(); go('#/w/abs'); return; }
  const doneN = a.list.filter((x) => x.st === 'done' || (x.sets.length && a.cur != null && groupOf(a, a.cur).includes(a.list.indexOf(x)))).length, total = countedList(a).length;
  if (!doneN) {
    if (!(await ask('Закончить без записи?', 'Ни одного упражнения не выполнено, поэтому тренировка не сохранится.', { ok: 'Закончить', no: 'Продолжить тренировку', bad: true }))) return;
    const b = active(); if (!b || b.id !== a.id) return;
    if (b.list.some((x) => x.sets.length)) { finishWorkout(); return; } // подход успел прийти с часов
    S.del('active'); stopRest(); go('#/'); return;
  }
  if (!mode) {
    modal(`<h2>Закончить тренировку</h2>
      <div class="faint" style="font-size:13px">Выполнено ${doneN} из ${total} упражнений${a.mode ? ` · ${a.mode === 'deload' ? 'разгрузка' : 'облегчённый день'} — засчитается без оценки` : ''}</div>
      <div class="gap14"></div><button class="btn btn-primary" onclick="closeModal();finishWorkout('normal')">${doneN < total ? 'Завершить как обычную' : 'Завершить'}</button>
      <div class="gap8"></div><button class="btn btn-dark" style="border:1px solid #3aa6a0;color:#7fd6cf" onclick="closeModal();finishWorkout('back')">↺ Возвращение после перерыва</button>
      <div class="faint" style="font-size:12px;margin:6px 2px 0">Первая тренировка после паузы: без оценки за пропущенные упражнения, сегодняшние веса — новая точка отсчёта.</div>
      <div class="gap8"></div><button class="btn btn-dark" style="border:1px solid #3aa6a0;color:#7fd6cf" onclick="closeModal();finishWorkout('rec')">Восстановительная (лёгкий день)</button>
      <div class="faint" style="font-size:12px;margin:6px 2px 0">Без оценки; подсказки прибавки веса будут смотреть на обычные тренировки.</div>
      <div class="gap14"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Продолжить тренировку</button>`);
    return;
  }
  if (a.cur != null) for (const k of groupOf(a, a.cur)) { const c = a.list[k]; if (c.sets.length) c.st = 'done'; }
  a.list = countedList(a);
  const records = [];
  for (const x of a.list) if (x.st === 'done') { const pr = prOf(x.name); if (pr > 0 && maxOf(x.sets) > pr) records.push(x.name); }
  for (const x of a.list) if (x.st !== 'done' && x.st !== 'skip') x.st = 'skip';
  const w = { id: a.id, type: a.type, pid: a.pid || null, plan: a.plan || null, abs: a.list.some((x) => x.abs && x.sets.length) || a.list.some((x) => isAbsEx(x) && x.sets.length) ? 'done' : a.absSkip ? 'skip' : undefined, rec: mode === 'rec' || mode === 'back' || (mode === 'normal' && !!a.mode), recKind: mode === 'back' ? 'back' : mode === 'rec' || a.mode ? 'light' : undefined, deload: a.mode === 'deload' || undefined, feel: a.feel || undefined, start: a.start, end: new Date().toISOString(), status: 'completed', list: a.list, records };
  const all = hist(); all.push(w); S.set('workouts', all);
  S.del('active'); stopRest();
  scheduleReminders();
  autoBackup(true);
  coachSync(true);
  go('#/done/' + w.id);
  if (settings().motiv) setTimeout(showMotiv, 900);
}
async function cancelWorkout() {
  const a = active(); if (!a) return;
  const n = a.list.reduce((k, x) => k + x.sets.length, 0);
  if (!(await ask('Отменить тренировку?', n ? `Записанные подходы (${n}) не сохранятся.` : 'Она не попадёт в историю.', { ok: 'Отменить тренировку', no: 'Продолжить тренировку', bad: true }))) return;
  if ((active() || {}).id !== a.id) return;
  S.del('active'); stopRest(); go('#/');
}

// ---------- ПРЕСС В КОНЦЕ ТРЕНИРОВКИ ----------
// одно упражнение на пресс за тренировку, каждый раз следующее по кругу
const ABS_LIST = [
  ['Crunches', '3 × 20'], ['Hanging Leg Raise', '3 × 12'], ['Plank', '3 × 40 сек'], ['Cable Crunch', '3 × 15'],
  ['Russian Twist', '3 × 20'], ['Reverse Crunch', '3 × 15'], ['Side Bridge', '3 × 30 сек на сторону'], ['Ab Roller', '3 × 10'],
  ['Knee/Hip Raise On Parallel Bars', '3 × 12'], ['Air Bike', '3 × 20'], ['Oblique Crunches - On The Floor', '3 × 15 на сторону'],
  ['Dead Bug', '3 × 12'], ['Exercise Ball Crunch', '3 × 15'], ['Flutter Kicks', '3 × 30 сек'], ['Mountain Climbers', '3 × 30 сек'],
];
const ABS_MOT = [
  'Пресс — это 5 минут. Ты уже в зале, переодет и разогрет. Уйти сейчас — значит оставить работу недоделанной.',
  'Сильный кор держит спину в каждом приседе и тяге. Пресс — страховка для твоих рабочих весов.',
  'Кубики видно не у тех, кто качает пресс иногда, а у тех, кто не пропускает.',
  'Самая короткая часть тренировки осталась. Не отдавай её лени.',
  '«В следующий раз» — это день, который не наступает. Пять минут — прямо сейчас.',
  'Ты сделал тяжёлое. Пресс — это десерт.',
  'Сильный корпус — меньше болей в пояснице. Особенно когда много сидишь и за рулём.',
  'Три коротких подхода — и тренировка закрыта на 100%.',
  'Хочешь сильнее жать и тянуть — нужен сильный кор. Это не ради кубиков, это фундамент.',
  'Не обсуждай с собой. Просто ляг на коврик — дальше пойдёт само.',
  'Мышцы пресса восстанавливаются быстро — их можно и нужно тренировать после каждой тренировки.',
  'Через месяц без пропусков почувствуешь разницу в каждом упражнении. Начинается всё с сегодняшних пяти минут.',
  'Пока остываешь — делаешь пресс. Время всё равно уйдёт, пусть уйдёт с пользой.',
  'Те, у кого есть пресс, тоже уставали в конце тренировки. Они просто делали его уставшими.',
  'Серия — это сила привычки. Каждый пропуск её обнуляет, каждый подход — укрепляет.',
];
const absState = () => ({ idx: 0, ...S.get('abs', {}) });
const isAbsEx = (x) => /пресс|abdominal/i.test(x.muscle || '');
function absStreak() {
  let n = 0;
  for (const w of hist().filter((x) => x.status === 'completed').sort((a, b) => (a.start < b.start ? 1 : -1))) {
    if (w.abs === 'done') n++; else if (w.abs === 'skip' || w.abs === undefined) break;
  }
  return n;
}
function absRecent(k = 5) { const ws = hist().filter((x) => x.status === 'completed' && x.abs).sort((a, b) => (a.start < b.start ? 1 : -1)).slice(0, k); return [ws.filter((w) => w.abs === 'done').length, ws.length]; }
function ensureDbEx(enName) {
  const e = DB().find((x) => x.n === enName); if (!e) return null;
  const all = lib();
  let ex = all.find((x) => x.src === e.id) || all.find((x) => x.name === e.ru);
  if (ex) return ex;
  ex = { id: uid('x'), name: e.ru, muscle: musRu(e.m), desc: e.i.join('\n'), yt: '', photo: dbImg(e.k, 0), photo2: e.im > 1 ? dbImg(e.k, 1) : '', src: e.id, note: '', goal: '' };
  all.push(ex); S.set('lib', all);
  return ex;
}
const absPair = () => [ABS_LIST[absState().idx % ABS_LIST.length]].map(([n, t]) => { const e = DB().find((x) => x.n === n); return { n, t, ru: e ? e.ru : n, img: e ? dbImg(e.k, 0) : '' }; });
function renderAbs() {
  const a = active(); if (!a) return go('#/');
  if (a.absMot == null) { a.absMot = Math.floor(Math.random() * ABS_MOT.length); saveActive(a); }
  const pair = absPair(), streak = absStreak(), [dn, tot] = absRecent();
  view(`${wkTop('Пресс', '#/w', 'Финиш тренировки')}
  <div class="pad" style="padding-top:8px">
    <h1 style="font-size:32px">Не забудь<br>про пресс</h1><div class="gap14"></div>
    <div class="note acc-b" style="font-size:16px;line-height:1.55">${ABS_MOT[a.absMot % ABS_MOT.length]}</div>
    <div class="gap8"></div>
    <div class="stat-row" style="grid-template-columns:1fr 1fr"><div class="stat"><div class="num acc">${streak}</div><div class="lbl">Серия с прессом</div></div><div class="stat"><div class="num">${tot ? dn + '/' + tot : '—'}</div><div class="lbl">Из последних тренировок</div></div></div>
    <div class="lab">Сегодня на пресс · ~5 минут</div>
    <div class="list">${pair.map((p) => `<div class="row"><div class="th" style="background-color:#fff;${bg(p.img)}"></div><div class="mid"><div class="t">${esc(p.ru)}</div><div class="s">${esc(p.t)}</div></div></div>`).join('')}</div>
    <div class="gap14"></div><button class="btn btn-primary" onclick="startAbs()">Делаю пресс</button>
    <div class="gap24"></div><button class="btn btn-ghost btn-sm" onclick="skipAbs()">Пропустить сегодня</button>
    <div style="height:110px"></div></div>`);
}
function startAbs() {
  const a = active(); if (!a) return;
  const st = absState(), pair = [ABS_LIST[st.idx % ABS_LIST.length]];
  st.idx++; S.set('abs', st);
  const start = a.list.length;
  for (const [n, t] of pair) {
    const ex = ensureDbEx(n); if (!ex) continue;
    if (a.list.some((x) => x.name === ex.name && x.abs)) continue;
    a.list.push({ name: ex.name, muscle: ex.muscle || 'Пресс', st: 'todo', sets: [], sg: null, abs: true, target: t });
  }
  a.absOffered = true; a.absDo = true;
  saveActive(a);
  beginExercise(start, true);
}
function skipAbs(sure) {
  const a = active(); if (!a) return;
  if (!sure) {
    const streak = absStreak();
    modal(`<h2>Точно пропустить?</h2>
      <div class="note acc-b" style="font-size:15px">Это всего ~5 минут.${streak ? ` Твоя серия — <b>${streak}</b> ${streak === 1 ? 'тренировка' : streak < 5 ? 'тренировки' : 'тренировок'} подряд с прессом — прервётся.` : ' Начни серию сегодня — завтра будет проще.'}<br><br>Обычно самое трудное — лечь на коврик. Дальше идёт само.</div>
      <div class="gap14"></div><button class="btn btn-primary" onclick="closeModal();startAbs()">Ладно, делаю</button>
      <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="closeModal();skipAbs(true)">Всё-таки пропустить сегодня</button>`);
    return;
  }
  a.absOffered = true; a.absSkip = true; saveActive(a);
  finishWorkout();
}

// ---------- таймер отдыха (+ системное уведомление, если телефон заблокирован) ----------
const TIMER_ID = 1;
let _audio = null;
function beep(times = 3) {
  try {
    _audio = _audio || new (window.AudioContext || window.webkitAudioContext)();
    for (let i = 0; i < times; i++) {
      const o = _audio.createOscillator(), g = _audio.createGain(), t0 = _audio.currentTime + i * 0.32;
      o.frequency.value = i === times - 1 ? 1320 : 880; o.type = 'square';
      g.gain.setValueAtTime(0.0001, t0); g.gain.exponentialRampToValueAtTime(0.25, t0 + 0.02); g.gain.exponentialRampToValueAtTime(0.0001, t0 + 0.22);
      o.connect(g); g.connect(_audio.destination); o.start(t0); o.stop(t0 + 0.25);
    }
  } catch {}
}
document.addEventListener('pointerdown', () => { try { _audio = _audio || new (window.AudioContext || window.webkitAudioContext)(); if (_audio.state === 'suspended') _audio.resume(); } catch {} }, { passive: true });
function nativeTimer(t) {
  if (!NATIVE()) return;
  try {
    if (t) Android.notifyAt(TIMER_ID, String(Math.round(t.end)), t.label === 'Разминка' ? 'Разминка окончена' : 'Отдых окончен', 'Пора на следующий подход');
    else Android.cancelAlarm(TIMER_ID);
  } catch {}
}
function syncVibe() { try { if (window.Android && Android.setVibeLong) Android.setVibeLong(settings().vibe === 'long'); } catch {} }
function vibrate() {
  try { if (window.Android && Android.buzz) Android.buzz(); else if (navigator.vibrate) navigator.vibrate(settings().vibe === 'long' ? [600, 250, 600, 250, 900] : [200, 120, 200]); } catch {}
}
function startRest(sec, label = 'Отдых') { const t = { end: Date.now() + sec * 1000, dur: sec, label }; S.set('timer', t); nativeTimer(t); _over = 0; tick(); }
function addRest(sec) { const t = S.get('timer', null); if (!t) return; t.end += sec * 1000; t.dur = Math.max(1, t.dur + sec); S.set('timer', t); nativeTimer(t); tick(); }
function stopRest() { S.del('timer'); nativeTimer(null); _over = 0; tick(); }
let _over = 0;
function timerDone(t) {
  S.del('timer');
  // Системный будильник НЕ отменяем: если экран погашен или приложение свёрнуто, сигнал подаёт Android.
  // Если приложение на экране — Android сам пропустит уведомление, а сигнал дадим здесь.
  if (document.hidden || Date.now() - t.end > 4000) { _over = 0; tick(); return; }
  if (!watchBuzzes()) { vibrate(); beep(3); }
  _over = Date.now() + 5000;
  const el = $('#rest');
  el.className = 'rest over' + (isWk() ? ' in-wk' : '');
  el.innerHTML = `<div class="mid"><div class="lbl">${esc(t.label)} окончен</div><div class="tm">Следующий подход</div></div><button onclick="stopRest()">OK</button>`;
}
const isWk = () => (location.hash || '').startsWith('#/w');
function tick() {
  document.querySelectorAll('[data-since]').forEach((el) => { el.textContent = mmss((Date.now() - new Date(el.dataset.since)) / 1000); });
  const el = $('#rest'); if (!el) return;
  const t = S.get('timer', null);
  if (!t) {
    if (_over && Date.now() < _over) return;
    if (_over) _over = 0;
    if (window.Motion && !el.classList.contains('hidden')) Motion.ghost(el, 'rest-out');
    el.className = 'rest hidden'; el.innerHTML = ''; return;
  }
  const left = (t.end - Date.now()) / 1000;
  if (left <= 0) { timerDone(t); return; }
  if (!el.querySelector('.tm') || el.classList.contains('over')) {
    el.innerHTML = `<div class="mid"><div class="lbl">${esc(t.label)}</div><div class="tm"></div><div class="bar"><i></i></div></div>
      <button onclick="addRest(-15)">−15</button><button onclick="addRest(15)">+15</button><button onclick="stopRest()">✕</button>`;
  }
  el.className = 'rest' + (isWk() ? ' in-wk' : '');
  el.querySelector('.tm').textContent = mmss(Math.ceil(left));
  el.querySelector('.bar i').style.width = Math.max(0, Math.min(100, (left / t.dur) * 100)) + '%';
}
setInterval(tick, 250);
document.addEventListener('visibilitychange', tick);

// ---------- напоминания о тренировке ----------
const REM_BASE = 100, REM_DAYS = 14;
function scheduleReminders() {
  if (!NATIVE()) return;
  try {
    for (let k = 0; k < REM_DAYS; k++) Android.cancelAlarm(REM_BASE + k);
    const st = settings(); if (!st.remind) return;
    const [hh, mm] = String(st.remindTime || '17:00').split(':').map(Number);
    const now = new Date();
    for (let k = 0; k < REM_DAYS; k++) {
      const d = new Date(now); d.setDate(now.getDate() + k); d.setHours(hh || 0, mm || 0, 0, 0);
      if (d <= now) continue;
      const e = planFor(isoDay(d)); if (e.kind !== 'prog') continue;
      if (k === 0 && hist().some((w) => w.status === 'completed' && sameDay(w.start, now))) continue;
      if (skips().some((x) => x.d === isoDay(d))) continue;
      Android.notifyAt(REM_BASE + k, String(d.getTime()), `Сегодня: ${e.p.name}`, `${progEx(e.p).length} упражнений по плану. Открой IRON в зале.`);
    }
  } catch {}
}

// ---------- иконки и навигация ----------
const IC = {
  plan: '<path d="M4 6h16M4 12h10M4 18h7"/><circle cx="19" cy="16" r="3"/>',
  prog: '<path d="M4 19V9M10 19V5M16 19v-7M22 19H2"/>',
  lib: '<path d="M6 7v10M18 7v10M3 10v4M21 10v4M6 12h12"/>',
  set: '<circle cx="12" cy="12" r="3"/><path d="M12 2v3M12 19v3M4.2 4.2l2.1 2.1M17.7 17.7l2.1 2.1M2 12h3M19 12h3M4.2 19.8l2.1-2.1M17.7 6.3l2.1-2.1"/>',
};
// значки в кружках — SVG, чтобы стояли ровно по центру (текстовые ▶ ✓ смещаются из-за шрифта)
const IC_PLAY = '<svg class="mk-ic" viewBox="0 0 24 24" width="12" height="12"><path d="M8 5v14l11-7z" fill="currentColor"/></svg>';
const IC_CHECK = '<svg class="mk-ic" viewBox="0 0 24 24" width="14" height="14"><path d="M5 12.5l4.5 4.5L19 7.5" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"/></svg>';
const svg = (p) => `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">${p}</svg>`;
const TABS = [['plan', 'План', '#/'], ['prog', 'Прогресс', '#/progress'], ['lib', 'Упражнения', '#/lib'], ['set', 'Настройки', '#/settings']];
function renderNav() {
  const h = location.hash || '#/';
  const wk = h.startsWith('#/w') || h.startsWith('#/done');
  $('#nav').className = 'nav' + (wk ? ' hidden' : '');
  $('#app').classList.toggle('no-nav', wk);
  const on = h.startsWith('#/progress') || h.startsWith('#/month') || h.startsWith('#/ex/') || h.startsWith('#/h/') || h.startsWith('#/body') || h.startsWith('#/motiv') || h.startsWith('#/goals') || h.startsWith('#/ach') ? 'prog'
    : h.startsWith('#/lib') || h.startsWith('#/prog/') || h.startsWith('#/db') ? 'lib' : h.startsWith('#/settings') ? 'set' : 'plan';
  $('#nav').innerHTML = TABS.map(([k, t, href]) => `<a href="${href}" class="${k === on ? 'on' : ''}">${k === on ? '<i class="pill"></i>' : ''}${svg(IC[k])}<span>${t}</span></a>`).join('');
}
// перерисовка того же экрана (переключатели, запись подхода) — без прокрутки наверх и без анимации
let _lastView = null;
const _pos = {}; // где была прокрутка экрана, когда с него ушли
const view = (html) => {
  closeModal();
  const h = location.hash || '#/', same = h === _lastView, y = window.scrollY;
  if (!same && _lastView) _pos[_lastView] = y;
  const snap = window.Motion ? Motion.before(same) : null; // motion.js: что было на экране до перерисовки
  $('#view').innerHTML = `<div class="screen${same ? ' still' : ''}">${html}</div>`;
  window.scrollTo(0, same ? y : 0);
  _lastView = h;
  if (window.Motion) Motion.after(same, snap);
};

function route() {
  const h = location.hash || '#/';
  try { if (window.Android && Android.keepScreen) Android.keepScreen(!!active()); } catch {}
  renderNav();
  if (h === '#/w') return renderOverview();
  if (h === '#/w/warm') return renderWarm();
  if (h === '#/w/ex') return renderExercise();
  if (h === '#/w/abs') return renderAbs();
  if (h.startsWith('#/done/')) return renderDone(h.slice(7));
  if (h === '#/progress') return renderProgress();
  if (h === '#/body') return renderBody();
  if (h.startsWith('#/ex/')) return renderExHistory(decodeURIComponent(h.slice(5)));
  if (h.startsWith('#/h/')) return renderWorkoutDetail(h.slice(4));
  if (h === '#/lib') return renderLib();
  if (h.startsWith('#/lib/')) return renderEdit(decodeURIComponent(h.slice(6)));
  if (h.startsWith('#/prog/')) return renderProgEdit(decodeURIComponent(h.slice(7)));
  if (h === '#/db' || h.startsWith('#/db?')) return renderDb(h.split('?')[1] || '');
  if (h.startsWith('#/db/')) return renderDbItem(h.slice(5));
  if (h === '#/cal' || h.startsWith('#/cal?')) return renderCal(h.split('?')[1] || '');
  if (h === '#/motiv') return renderMotivList();
  if (h === '#/settings') return renderSettings();
  if (h === '#/recover') return renderRecover();
  if (h === '#/tpl') return renderTpl();
  if (h === '#/gen') return renderGen();
  if (h === '#/cycle') return renderCycle();
  if (h === '#/cycle/new') return renderCycleNew();
  if (h === '#/coach') return renderCoach();
  if (h === '#/analysis') return renderAnalysis();
  if (h === '#/goals') return renderGoals();
  if (h === '#/ach') return renderAch();
  if (h === '#/month' || h.startsWith('#/month?')) return renderMonth(h.split('?')[1] || '');
  return renderHome();
}

// ---------- ГЛАВНАЯ ----------
function weekDates() {
  const now = new Date(); const mon = new Date(now); mon.setHours(0, 0, 0, 0); mon.setDate(now.getDate() - wdIdx(now));
  return Array.from({ length: 7 }, (_, i) => { const d = new Date(mon); d.setDate(mon.getDate() + i); return d; });
}
// ---------- ПРОПУСКИ И КАЛЕНДАРЬ ----------
const SKIP_REASONS = ['Болею', 'Нет времени', 'Работа', 'Усталость / восстановление', 'Травма', 'Поездка', 'Другое'];
const skips = () => S.get('skips', []);
const since = () => S.get('since', isoDay());
const dayDate = (iso) => new Date(iso + 'T12:00:00');
const doneOn = (iso) => hist().filter((w) => w.status === 'completed' && isoDay(new Date(w.start)) === iso);
// done | skip | missed | plan | rest | analysis
function dayStatus(iso) {
  if (doneOn(iso).length) return 'done';
  if (skips().some((x) => x.d === iso)) return 'skip';
  const e = planFor(iso);
  if (e.kind === 'prog') return iso < isoDay() && iso >= since() ? 'missed' : 'plan';
  return e.kind;
}
function skipModal(iso) {
  iso = iso || isoDay();
  const e = planFor(iso);
  const sk = skips().find((x) => x.d === iso);
  modal(`<h2>Пропустить тренировку</h2>
    <div class="faint" style="font-size:13px">${dFull(dayDate(iso))}${e.kind === 'prog' ? ' · ' + esc(e.p.name) : ''}</div>
    <div class="lab">Причина</div>
    <div class="seg" id="skR">${SKIP_REASONS.map((r) => `<button class="${(sk ? sk.reason === r : r === SKIP_REASONS[0]) ? 'on' : ''}" onclick="document.querySelectorAll('#skR button').forEach((b)=>b.classList.remove('on'));this.classList.add('on')">${r}</button>`).join('')}</div>
    <div class="field"><label>Комментарий (необязательно)</label><input id="skC" value="${esc(sk ? sk.note : '')}" placeholder="Например: температура, перенёс на субботу"></div>
    <div class="gap14"></div><button class="btn btn-danger" style="border-color:var(--bad)" onclick="doSkip('${iso}')">Отметить пропуск</button>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Отмена</button>`);
}
function doSkip(iso) {
  const btn = document.querySelector('#skR button.on');
  const e = planFor(iso);
  const all = skips().filter((x) => x.d !== iso);
  all.push({ d: iso, pid: e.kind === 'prog' ? e.p.id : null, name: e.kind === 'prog' ? e.p.name : '', reason: btn ? btn.textContent : 'Другое', note: ($('#skC').value || '').trim() });
  all.sort((a, b) => (a.d < b.d ? -1 : 1));
  S.set('skips', all);
  closeModal(); scheduleReminders();
  toast('Тренировка отмечена как пропущенная');
  route();
}
function unskip(iso) {
  S.set('skips', skips().filter((x) => x.d !== iso));
  closeModal(); scheduleReminders(); toast('Пропуск отменён'); route();
}
function dayModal(iso) {
  const st = dayStatus(iso), e = planFor(iso), ws = doneOn(iso), sk = skips().find((x) => x.d === iso);
  const isToday = iso === isoDay(), future = iso > isoDay();
  let body = '';
  if (ws.length) body += `<div class="lab">Выполнено</div><div class="list">${ws.map(workoutRow).join('')}</div>${extrasHtml(ws)}`;
  const sw = ws.find(isSwap);
  if (sw) body += `<div class="note acc-b" style="margin-top:12px">Замена: вместо «${esc(sw.plan.name)}» сделана «${esc(sw.type)}»</div>`;
  if (sk) body += `<div class="note bad-b" style="margin-top:12px"><div class="eyebrow" style="margin-bottom:4px;color:var(--bad)">Пропуск${sk.name ? ' · ' + esc(sk.name) : ''}</div><b>${esc(sk.reason)}</b>${sk.note ? '<br>' + esc(sk.note) : ''}</div>
    <div class="gap8"></div><div class="btn-row"><button class="btn btn-dark btn-sm" onclick="skipModal('${iso}')">Изменить причину</button><button class="btn btn-ghost btn-sm" onclick="unskip('${iso}')">Отменить пропуск</button></div>`;
  if (st === 'missed') body += `<div class="note bad-b" style="margin-top:12px">По плану была тренировка «${esc(e.p.name)}», но она не записана.</div><div class="gap8"></div><button class="btn btn-dark btn-sm" onclick="skipModal('${iso}')">Указать причину пропуска</button>`;
  if (st === 'plan') body += `<div class="note ${e.t === 'swap' ? 'acc-b' : ''}" style="margin-top:12px">${isToday ? 'Сегодня' : future ? 'В плане' : 'Было в плане'}: <b>${esc(e.p.name)}</b> · ${progEx(e.p).length} упр.${e.moved ? '<br><span class="faint">' + esc(planLabel(e)) + '</span>' : ''}</div>
    <div class="gap8"></div>${isToday ? `<button class="btn btn-primary btn-sm" onclick="closeModal();startProgram('${e.p.id}')">Начать</button><div class="gap8"></div>` : ''}
    ${isToday || future ? `<div class="btn-row"><button class="btn btn-dark btn-sm" onclick="replaceModal('${iso}')">⇄ Заменить</button><button class="btn btn-dark btn-sm" onclick="moveModal('${iso}')">↪ Перенести</button></div><div class="gap8"></div>` : ''}
    <button class="btn btn-ghost btn-sm" onclick="skipModal('${iso}')">${future ? 'Заранее отметить пропуск' : 'Пропустить тренировку'}</button>`;
  if (!ws.length && st === 'rest' && iso >= isoDay()) body += `<div class="gap8"></div><button class="btn btn-dark btn-sm" onclick="replaceModal('${iso}')">＋ Поставить тренировку на этот день</button>`;
  if (e.moved && iso >= isoDay() && !ws.length) body += `<div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="resetPlan('${iso}')">${e.orig && e.orig.kind === 'prog' ? 'Вернуть «' + esc(e.orig.p.name) + '»' : 'Вернуть как по расписанию'}</button>`;
  if (!ws.length && (st === 'rest' || st === 'analysis')) body += `<div class="note" style="margin-top:12px">${st === 'rest' ? 'День отдыха' : 'День анализа'}</div>`;
  modal(`<h2>${dFull(dayDate(iso))}</h2>${body}<div class="gap14"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Закрыть</button>`);
}
function replaceModal(iso) {
  iso = iso || isoDay();
  const e = planFor(iso), cur = e.kind === 'prog' ? e.p.id : null;
  const base = e.orig || e, baseId = base.kind === 'prog' ? base.p.id : null;
  const list = progs().filter((p) => p.id !== cur);
  modal(`<h2>${baseId ? 'Заменить тренировку' : 'Поставить тренировку'}</h2>
    <div class="faint" style="font-size:13px;margin-bottom:10px">${dFull(dayDate(iso))}${baseId ? ' · по расписанию «' + esc(base.p.name) + '»' : ' · по расписанию отдых'}</div>
    <div class="list">${list.map((p) => `<button class="row" onclick="doReplace('${iso}','${p.id}')"><div class="th" style="${bg((progEx(p)[0] || {}).photo)}"></div><div class="mid"><div class="t">${esc(p.name)}</div><div class="s">${progEx(p).length} упр.${p.id === baseId ? ' · вернуть как по расписанию' : ''}</div></div><div class="r acc">⇄</div></button>`).join('')}</div>
    <div class="faint" style="font-size:12px;margin-top:10px">Замена только на этот день. Начнёшь сам, когда будешь готов. Со следующей недели — снова по расписанию.</div>
    <div class="gap14"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Отмена</button>`);
}
function doReplace(iso, pid) {
  const base = schedEntry(wdIdx(dayDate(iso)));
  const mv = moves();
  if (base.kind === 'prog' && base.p.id === pid) delete mv[iso];
  else mv[iso] = { pid, t: 'swap' };
  S.set('moves', mv);
  S.set('skips', skips().filter((x) => x.d !== iso));
  closeModal(); scheduleReminders();
  const e = planFor(iso);
  toast(e.t === 'swap' ? `${iso === isoDay() ? 'Сегодня' : dShort(dayDate(iso))}: «${e.p.name}» вместо «${e.orig.p.name}»` : `План на ${dShort(dayDate(iso))}: ${e.p.name}`);
  route();
}
function moveModal(iso) {
  const e = planFor(iso); if (e.kind !== 'prog') return;
  const start = iso > isoDay() ? dayDate(iso) : new Date();
  const opts = [];
  for (let k = 1; k <= 7; k++) {
    const d = new Date(start); d.setDate(start.getDate() + k); const t = isoDay(d);
    const pe = planFor(t);
    opts.push(`<button class="row" onclick="doMove('${iso}','${t}')"><div class="mid"><div class="t">${dFull(d)}</div><div class="s">${pe.kind === 'prog' ? 'Сейчас: ' + esc(pe.p.name) + ' — будет заменена' : pe.kind === 'analysis' ? 'День анализа' : 'День отдыха'}</div></div><div class="r acc">↪</div></button>`);
  }
  modal(`<h2>Перенести «${esc(e.p.name)}»</h2><div class="faint" style="font-size:13px;margin-bottom:10px">С ${dFull(dayDate(iso))} на:</div><div class="list">${opts.join('')}</div>
    <div class="gap14"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Отмена</button>`);
}
function doMove(from, to) {
  const e = planFor(from); if (e.kind !== 'prog') return;
  const mv = moves(); mv[from] = { pid: 'rest', t: 'move' }; mv[to] = { pid: e.p.id, t: 'move' }; S.set('moves', mv);
  S.set('skips', skips().filter((x) => x.d !== from && x.d !== to));
  closeModal(); scheduleReminders(); toast(`«${e.p.name}» перенесена на ${dShort(dayDate(to))}`); route();
}
function resetPlan(iso) { const mv = moves(); delete mv[iso]; S.set('moves', mv); closeModal(); scheduleReminders(); toast('Вернул как по расписанию'); route(); }
const planLabel = (e) => e.t === 'swap' ? `«${e.p.name}» вместо «${e.orig.p.name}»` : e.t === 'add' ? `«${e.p.name}» (добавлена в день отдыха)` : e.t === 'move' ? (e.kind === 'prog' ? `«${e.p.name}» (перенесена)` : 'тренировка перенесена на другой день') : '';
function calCell(iso, extra) {
  const d = dayDate(iso), st = dayStatus(iso), e = planFor(iso);
  const w0 = st === 'done' ? doneOn(iso)[0] : null, swap = isSwap(w0), plus = st === 'done' ? plusCount(doneOn(iso)) : 0;
  const rec = st === 'done' && doneOn(iso).every((w) => w.rec);
  const tag = rec ? (doneOn(iso).some((w) => w.recKind === 'back') ? '↺ возвр.' : '✓ восст.') : st === 'done' ? (swap ? '⇄ ' : '✓ ') + shortName(w0.type) : st === 'skip' ? 'пропуск' : st === 'missed' ? 'пропуск'
    : e.kind === 'prog' ? (e.t === 'swap' ? '⇄ ' : e.t === 'add' ? '+ ' : e.moved ? '↪ ' : '') + shortName(e.p.name) : e.moved ? 'перенос' : e.kind === 'analysis' ? 'Анализ' : '';
  return `<div class="d ${e.kind === 'prog' ? 'train' : ''} s-${st} ${rec ? 's-rec' : swap || (st !== 'done' && e.t === 'swap') ? 's-swap' : ''} ${e.moved ? 's-moved' : ''} ${iso === isoDay() ? 'today' : ''}" onclick="dayModal('${iso}')">${plus ? `<i class="plus">+${plus}</i>` : ''}${extra || ''}<div class="dn">${d.getDate()}</div><div class="tag">${esc(tag)}</div></div>`;
}
function renderCal(q) {
  const now = new Date();
  let [y, m] = (q && /^m=\d{4}-\d{2}$/.test(q) ? q.slice(2) : `${now.getFullYear()}-${pad2(now.getMonth() + 1)}`).split('-').map(Number);
  const first = new Date(y, m - 1, 1), daysIn = new Date(y, m, 0).getDate();
  const lead = wdIdx(first);
  const cells = [];
  for (let i = 0; i < lead; i++) cells.push('<div></div>');
  let done = 0, skipped = 0, missed = 0;
  const reasons = {};
  for (let dd = 1; dd <= daysIn; dd++) {
    const iso = `${y}-${pad2(m)}-${pad2(dd)}`, st = dayStatus(iso);
    if (st === 'done') done++;
    if (st === 'skip') { skipped++; const r = (skips().find((x) => x.d === iso) || {}).reason || 'Другое'; reasons[r] = (reasons[r] || 0) + 1; }
    if (st === 'missed') missed++;
    cells.push(calCell(iso));
  }
  const planned = done + skipped + missed;
  const pm = new Date(y, m - 2, 1), nm = new Date(y, m, 1);
  const mk = (d) => `${d.getFullYear()}-${pad2(d.getMonth() + 1)}`;
  const title = first.toLocaleDateString('ru-RU', { month: 'long', year: 'numeric' });
  view(`<div class="wk-top"><button class="ic-btn" onclick="goBack('#/')">←</button><div class="mid"><div class="eyebrow">Календарь</div><div class="ttl">${title}</div></div>
    <button class="ic-btn" onclick="go('#/cal?m=${mk(pm)}')">‹</button><button class="ic-btn" onclick="go('#/cal?m=${mk(nm)}')">›</button></div>
  <div class="pad" style="padding-top:4px">
    <div class="stat-row"><div class="stat"><div class="num" style="color:var(--good)">${done}</div><div class="lbl">Тренировок</div></div>
      <div class="stat"><div class="num" style="color:var(--bad)">${skipped + missed}</div><div class="lbl">Пропусков</div></div>
      <div class="stat"><div class="num acc">${planned ? Math.round((done / planned) * 100) : 0}%</div><div class="lbl">Дисциплина</div></div></div>
    <div class="gap14"></div>
    <div class="cal month">${DOW.map((d) => `<div class="hd">${d}</div>`).join('')}${cells.join('')}</div>
    <div class="legend"><span><i style="border-color:var(--good)"></i>сделано</span><span><i style="border-color:var(--bad);background:rgba(224,96,90,.15)"></i>пропуск</span><span><i style="border-color:var(--bad);border-style:dashed"></i>не записано</span><span><i style="border-color:#7AA2F7"></i>⇄ замена</span><span><i style="border-color:#3aa6a0"></i>возвращение / восстановление</span><span style="color:var(--accent)">↪ перенос</span><span style="color:var(--accent)">+1 доп. упражнение</span><span><i></i>план</span></div>
    ${skipped || missed ? `<div class="lab">Причины пропусков</div><div class="note">${Object.entries(reasons).map(([r, n]) => `${esc(r)} — <b>${n}</b>`).join('<br>')}${missed ? `${skipped ? '<br>' : ''}Без отметки — <b>${missed}</b> <span class="faint">(нажми на день, чтобы указать причину)</span>` : ''}</div>` : ''}
    <div class="faint" style="font-size:12px;margin-top:12px">Нажми на день, чтобы посмотреть тренировку, отметить пропуск или отменить его.</div>
    <div class="gap24"></div></div>`);
}

function renderHome() {
  const now = new Date(), i = wdIdx(now), today = planFor(isoDay()), a = active();
  const done = hist().filter((w) => w.status === 'completed');
  const days = weekDates();
  const weekDone = done.filter((w) => new Date(w.start) >= days[0]).length;
  const weekPlan = days.filter((d) => planFor(isoDay(d)).kind === 'prog').length;
  const monthAgo = Date.now() - 30 * 864e5;
  const recs = done.filter((w) => new Date(w.start) >= monthAgo).reduce((n, w) => n + (w.records || []).length, 0);
  const todayDone = done.some((w) => sameDay(w.start, now));

  let hero;
  if (a) {
    const d = a.list.filter((x) => x.st === 'done').length;
    hero = `<div class="hero" style="${bg(photoOf((a.list[a.cur ?? Math.max(0, nextTodo(a))] || a.list[0]).name))}"><div class="shade">
      <span class="tag live">Идёт тренировка</span><h1>${esc(a.type)}</h1>
      <div class="s">Выполнено ${d} из ${a.list.length} · <span data-since="${a.start}">${mmss((Date.now() - new Date(a.start)) / 1000)}</span></div>
      <div class="gap14"></div><button class="btn btn-primary" onclick="resumeWorkout()">Продолжить${openIdx(a) >= 0 ? ': ' + esc(a.list[openIdx(a)].name) : ''}</button></div></div>`;
  } else if (today.kind === 'prog' && !todayDone && skips().some((x) => x.d === isoDay())) {
    const sk = skips().find((x) => x.d === isoDay());
    hero = `<div class="hero"><div class="shade" style="padding-top:28px">
      <span class="tag" style="background:var(--bad);color:#fff">Пропуск · ${DOW_FULL[i]}</span><h1>${esc(today.p.name)}</h1>
      <div class="s">Тренировка пропущена: <b>${esc(sk.reason)}</b>${sk.note ? ' — ' + esc(sk.note) : ''}</div><div class="gap14"></div>
      <div class="btn-row"><button class="btn btn-primary btn-sm" onclick="unskip('${isoDay()}');startProgram('${today.p.id}')">Всё-таки тренируюсь</button>
      <button class="btn btn-dark btn-sm" onclick="unskip('${isoDay()}')">Отменить пропуск</button></div></div></div>`;
  } else if (todayDone && done.filter((w) => sameDay(w.start, now)).every((w) => w.rec)) {
    const tw = done.filter((w) => sameDay(w.start, now)).slice(-1)[0];
    hero = `<div class="hero"><div class="shade" style="padding-top:28px">
      <span class="tag" style="background:#3aa6a0;color:#071a19">Сегодня · ${tw.recKind === 'back' ? '↺ возвращение после перерыва' : '✓ восстановление'}</span><h1>${esc(tw.type)}</h1>
      <div class="s">${tw.recKind === 'back' ? 'С возвращением! Старт засчитан' : 'Лёгкий день засчитан'}. Выполнено ${tw.list.filter((x) => x.st === 'done').length} из ${tw.list.length} — без оценки.</div><div class="gap14"></div>
      <div class="btn-row"><button class="btn btn-dark btn-sm" onclick="go('#/h/${tw.id}')">Итоги</button><button class="btn btn-ghost btn-sm" onclick="askManual()">Ещё тренировка</button></div></div></div>`;
  } else if (today.kind === 'prog' && todayDone && isSwap(done.filter((w) => sameDay(w.start, now)).slice(-1)[0])) {
    const tw = done.filter((w) => sameDay(w.start, now)).slice(-1)[0];
    hero = `<div class="hero" style="${bg(photoOf((tw.list[0] || {}).name))}"><div class="shade">
      <span class="tag" style="background:#7AA2F7;color:#0b1020">Сегодня · ✓ сделано · замена</span><h1>${esc(tw.type)}</h1>
      <div class="s">По плану были «${esc(tw.plan.name)}» — заменено. Выполнено ${tw.list.filter((x) => x.st === 'done').length} из ${tw.list.length}.</div><div class="gap14"></div>
      <div class="btn-row"><button class="btn btn-dark btn-sm" onclick="go('#/h/${tw.id}')">Итоги</button><button class="btn btn-ghost btn-sm" onclick="askManual()">Ещё тренировка</button></div></div></div>`;
  } else if (today.kind === 'prog') {
    const ex = progEx(today.p);
    hero = `<div class="hero" style="${bg(ex[0] && ex[0].photo)}"><div class="shade">
      <span class="tag" ${today.t === 'swap' ? 'style="background:#7AA2F7;color:#0b1020"' : ''}>Сегодня · ${DOW_FULL[i]}${today.t === 'swap' ? ' · замена' : today.t === 'add' ? ' · добавлена' : today.moved ? ' · перенесена' : ''}${todayDone ? ' · ✓ сделано' : ''}</span><h1>${esc(today.p.name)}</h1>
      ${today.t === 'swap' ? `<div class="s" style="margin-bottom:4px">Вместо «${esc(today.orig.p.name)}» · <a style="color:var(--accent)" onclick="resetPlan('${isoDay()}')">вернуть</a></div>` : ''}
      <div class="s">${ex.length} упражнений · ≈${Math.max(30, ex.length * 8 + 12)} мин</div>
      <div class="names${ex.length > 4 ? ' clip' : ''}">${ex.map((e, k) => `<div>${k + 1}. ${esc(e.name)}${e.ss && k < ex.length - 1 ? ' <span class="acc">⛓</span>' : ''}</div>`).join('')}${ex.length > 4 ? `<a class="more" onclick="this.parentNode.classList.remove('clip')">ещё ${ex.length - 3} ›</a>` : ''}</div>
      <button class="btn btn-primary" onclick="startProgram('${today.p.id}')">${todayDone ? 'Ещё раз' : 'Начать тренировку'}</button>
      ${todayDone ? '' : `<div class="gap8"></div><div class="btn-row btn-row3"><button class="btn btn-ghost btn-sm" onclick="replaceModal()">⇄ Заменить</button><button class="btn btn-ghost btn-sm" onclick="moveModal('${isoDay()}')">↪ Перенести</button><button class="btn btn-ghost btn-sm" onclick="skipModal()">Пропустить</button></div>`}</div></div>`;
  } else if (today.kind === 'analysis') {
    hero = `<div class="hero"><div class="shade" style="padding-top:28px">
      <span class="tag">Сегодня · ${DOW_FULL[i]}</span><h1>День анализа</h1>
      <div class="s">Разбери неделю: веса, рекорды, динамика по упражнениям.</div><div class="gap14"></div>
      <button class="btn btn-primary" onclick="go('#/analysis')">Сводка недели</button>
      <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="askManual()">Всё равно потренироваться</button></div></div>`;
  } else {
    hero = `<div class="hero"><div class="shade" style="padding-top:28px">
      <span class="tag">Сегодня · ${DOW_FULL[i]}</span><h1>День отдыха</h1>
      <div class="s">Тренировка не запланирована. Что выберешь?</div><div class="gap14"></div>
      <div class="btn-row"><button class="btn btn-primary btn-sm" onclick="go('#/gen')">🎲 Собрать микс</button><button class="btn btn-dark btn-sm" onclick="startLight()">Лёгкая (4 упр.)</button></div><div class="gap8"></div><div class="btn-row">
      <button class="btn btn-dark btn-sm" onclick="go('#/recover')">Восстановиться</button></div>
      <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="askManual()">Выбрать тренировку вручную</button></div></div>`;
  }

  const cal = days.map((d, k) => calCell(isoDay(d), `<div class="dow">${DOW[k]}</div>`)).join('');
  const weekSkips = days.filter((d) => ['skip', 'missed'].includes(dayStatus(isoDay(d)))).length;

  const types = progs().map((p) => { const ex = progEx(p); return `<button class="type-card" style="${bg(ex[0] && ex[0].photo)}" onclick="startManual('${p.id}')"><div class="in"><div class="t">${esc(p.name)}</div><div class="s">${ex.length} упр.</div></div></button>`; }).join('');

  const last = done.slice().sort((x, y) => (x.start < y.start ? 1 : -1))[0];
  const body = S.get('body', []); const lastBody = body.length ? body[body.length - 1] : null;
  const upd = updState().avail;
  view(`${upd ? `<div class="upd-bar" onclick="updateModal()">⬆ Доступна версия ${esc(upd.ver)} — нажми, чтобы обновить</div>` : ''}<div class="topbar"><div class="wordmark">IR<b>O</b>N</div><div class="date">${now.toLocaleDateString('ru-RU', { day: 'numeric', month: 'long' })}</div></div>
  <div class="pad" style="padding-top:4px">
    ${hero}
    <div class="stat-row">
      <div class="stat"><div class="num">${weekDone}<span class="faint" style="font-size:16px">/${weekPlan}</span></div><div class="lbl">Неделя</div></div>
      <div class="stat"><div class="num" style="${weekSkips ? 'color:var(--bad)' : ''}">${weekSkips}</div><div class="lbl">Пропусков · нед</div></div>
      <div class="stat"><div class="num acc">${recs}</div><div class="lbl">Рекорды · 30 дн</div></div>
    </div>
    ${coachCard()}${cycleCard()}${deloadCard()}${monthBanner()}${homeGoalHtml()}
    <div class="section-h"><div class="eyebrow">Неделя · нажми на день</div><a class="eyebrow acc" style="text-decoration:none" href="#/cal">Календарь месяца ›</a></div>
    <div class="cal">${cal}</div>
    <div class="section-h"><div class="eyebrow">Все тренировки</div><a class="eyebrow" style="text-decoration:none" href="#/lib">Изменить</a></div>
    <div class="type-grid">${types}</div>
    <div class="gap8"></div>
    <button class="row" onclick="go('#/body')"><div class="mark">⚖</div><div class="mid"><div class="t">Вес тела и замеры</div><div class="s">${lastBody ? `Последний: ${lastBody.w ? fmtW(lastBody.w) + ' кг · ' : ''}${dShort(lastBody.d)}` : 'Пока нет записей'}</div></div><div class="r faint">›</div></button>
    ${last ? `<div class="section-h"><div class="eyebrow">Последняя</div></div>${workoutRow(last)}` : ''}
    <div class="gap24"></div>
  </div>`);
}
async function startManual(pid) {
  if (active()) { go('#/w'); return; }
  const p = progById(pid); if (!p) return;
  if (!settings().feel && !(await ask('Начать тренировку?', p.name, { ok: 'Начать' }))) return;
  startProgram(pid);
}
function askManual() {
  modal(`<h2>Выбери тренировку</h2><div class="list">
    ${progs().map((p) => `<button class="btn btn-dark" onclick="closeModal();startProgram('${p.id}')">${esc(p.name)}</button>`).join('')}
    <button class="btn btn-dark" onclick="closeModal();startLight()">${LIGHT}</button>
    <button class="btn btn-dark" onclick="closeModal();go('#/gen')">🎲 Собрать микс под себя</button>
    <button class="btn btn-ghost" onclick="closeModal()">Отмена</button></div>`);
}
function workoutRow(w) {
  const d = w.list.filter((x) => x.st === 'done').length;
  const dur = w.end ? mmss((new Date(w.end) - new Date(w.start)) / 1000) : '';
  return `<button class="row" onclick="go('#/h/${w.id}')"><div class="mid"><div class="t">${esc(w.type)}</div>
    <div class="s">${w.rec ? `<span style="color:#7fd6cf">${w.recKind === 'back' ? '↺ возвращение' : 'восстановление'}</span> · ` : ''}${dFull(w.start)} · ${d}/${w.list.length} упр.${extrasOf(w).length ? ` · <span class="acc">+${extrasOf(w).length} доп.</span>` : ''}${dur ? ' · ' + dur : ''}${w.imported ? ' · из бота' : ''}</div></div>
    <div class="r">${(w.records || []).length ? `<span class="chip2 acc">${w.records.length} PR</span>` : ''}</div></button>`;
}
function renderRecover() {
  view(`<div class="wk-top"><button class="ic-btn" onclick="goBack('#/')">←</button><div class="mid"><div class="ttl">Восстановление</div></div></div>
  <div class="pad"><div class="note acc-b"><b>Сегодня можно восстановиться.</b> Без тяжёлой нагрузки — это тоже часть прогресса.</div>
  <div class="lab">Варианты</div><div class="list">${RECOVERY.map((r, k) => `<div class="row"><div class="mark">${k + 1}</div><div class="mid"><div class="t">${r}</div></div></div>`).join('')}</div>
  <div class="gap14"></div><button class="btn btn-ghost" onclick="startLight()">Всё же лёгкая тренировка</button><div class="gap24"></div></div>`);
}
function renderAnalysis() {
  const days = weekDates();
  const ws = hist().filter((w) => w.status === 'completed' && new Date(w.start) >= days[0]);
  const recs = ws.flatMap((w) => w.records || []);
  const sets = ws.reduce((n, w) => n + w.list.reduce((m, x) => m + x.sets.length, 0), 0);
  const ton = ws.reduce((n, w) => n + w.list.reduce((m, x) => m + tonnage(x.sets), 0), 0);
  const body = S.get('body', []).filter((b) => b.w);
  const bNow = body.length ? body[body.length - 1] : null;
  const bWeek = body.filter((b) => new Date(b.d) < days[0]).pop();
  view(`<div class="wk-top"><button class="ic-btn" onclick="goBack('#/')">←</button><div class="mid"><div class="ttl">Анализ недели</div></div></div>
  <div class="pad">
    <div class="stat-row"><div class="stat"><div class="num">${ws.length}</div><div class="lbl">Тренировок</div></div>
    <div class="stat"><div class="num">${sets}</div><div class="lbl">Подходов</div></div>
    <div class="stat"><div class="num">${fmtW(Math.round(ton / 100) / 10)}</div><div class="lbl">Тоннаж, т</div></div></div>
    ${bNow ? `<div class="gap8"></div><div class="note">Вес тела: <b>${fmtW(bNow.w)} кг</b>${bWeek ? ` · за неделю ${bNow.w - bWeek.w >= 0 ? '+' : ''}${fmtW(r2(bNow.w - bWeek.w))} кг` : ''}</div>` : ''}
    ${(() => { const ds = days.map((d) => isoDay(d)).filter((iso) => ['skip', 'missed'].includes(dayStatus(iso))); return ds.length ? `<div class="lab">Пропуски недели · ${ds.length}</div><div class="note bad-b">${ds.map((iso) => { const sk = skips().find((x) => x.d === iso); return `${dShort(dayDate(iso))} — ${sk ? `<b>${esc(sk.reason)}</b>${sk.note ? ' (' + esc(sk.note) + ')' : ''}` : 'без отметки'}`; }).join('<br>')}</div>` : ''; })()}
    ${recs.length ? `<div class="lab">Рекорды недели</div><div class="note good-b">${recs.map((r) => `<b>${esc(r)}</b> — ${fmtW(prOf(r))} кг`).join('<br>')}</div>` : ''}
    <div class="lab">Тренировки</div>
    <div class="list">${ws.length ? ws.slice().reverse().map(workoutRow).join('') : '<div class="empty">На этой неделе тренировок пока не было</div>'}</div>
    <div class="gap14"></div><button class="btn btn-dark" onclick="go('#/progress')">Весь прогресс и графики</button>
    <div class="gap8"></div><button class="btn btn-ghost" onclick="exportCSV()">Экспорт журнала в Excel</button><div class="gap24"></div>
  </div>`);
}

// ---------- ТРЕНИРОВКА ----------
function wkTop(title, back, sub) {
  const a = active();
  return `<div class="wk-top"><button class="ic-btn" onclick="go('${back}')">←</button>
    <div class="mid"><div class="eyebrow">${sub || ''}</div><div class="ttl">${esc(title)}</div></div>
    ${a ? `<div class="clock" data-since="${a.start}">${mmss((Date.now() - new Date(a.start)) / 1000)}</div>` : ''}</div>`;
}
function renderOverview() {
  const a = active(); if (!a) return go('#/');
  const d = a.list.filter((x) => x.st === 'done').length;
  const nt = nextTodo(a);
  const rows = a.list.map((x, k) => {
    const cls = x.st === 'done' ? 'done' : x.st === 'skip' ? 'skip' : k === a.cur ? 'cur' : '';
    const mk = x.st === 'done' ? IC_CHECK : x.st === 'skip' ? '↷' : k === a.cur ? IC_PLAY : k + 1;
    const best = x.sets.length ? bestSet(x.sets) : null;
    const ssTag = x.sg != null ? '<span class="chip2 acc" style="padding:2px 6px;font-size:10px;margin-left:6px">СС</span>' : x.abs ? '<span class="chip2 acc" style="padding:2px 6px;font-size:10px;margin-left:6px">ПРЕСС</span>' : x.extra ? EXTRA_TAG : '';
    const canSwap = x.st === 'todo' && !x.sets.length;
    return `<div class="row ${cls}" style="cursor:pointer" onclick="beginExercise(${k})"><div class="mark ${cls}">${mk}</div><div class="th" style="${bg(photoOf(x.name))}"></div>
      <div class="mid"><div class="t">${esc(x.name)}${ssTag}</div><div class="s">${esc(x.muscle)}${x.sets.length ? ' · ' + x.sets.length + ' подх.' : ''}${x.from ? ' · вместо «' + esc(x.from) + '»' : ''}</div></div>
      ${best ? `<div class="r"><div class="big">${fmtW(+best.w)}</div><div class="s faint" style="font-size:10px">кг × ${best.r}</div></div>` : ''}
      ${canSwap ? `<button class="mini" title="Заменить" onclick="event.stopPropagation();swapExModal(${k})">⇄</button>` : ''}${x.extra && !x.sets.length ? `<button class="mini" title="Убрать" onclick="event.stopPropagation();removeExtra(${k})">×</button>` : ''}</div>`;
  }).join('');
  const msg = a.msg ? `<div class="note ${a.msg.kind}-b"><div class="eyebrow" style="margin-bottom:6px">${esc(a.msg.name)}</div>${a.msg.text}</div><div class="gap14"></div>` : '';
  const warm = a.warm < 2 ? `<button class="row cur" onclick="go('#/w/warm')"><div class="mark cur">!</div><div class="mid"><div class="t">Разминка</div><div class="s">${a.warm === 0 ? 'Дорожка + всё тело' : 'Осталось: всё тело'}</div></div></button>` : '';
  let main;
  const oi = openIdx(a);
  if (oi >= 0) main = `<button class="btn btn-primary" onclick="beginExercise(${oi},true)">Вернуться: ${esc(a.list[oi].name)} · ${a.list[oi].sets.length}/${settings().sets}</button>`;
  else if (a.cur != null) main = `<button class="btn btn-primary" onclick="go('#/w/ex')">Вернуться: ${esc(a.list[a.cur].name)}</button>`;
  else if (a.warm < 2) main = `<button class="btn btn-primary" onclick="go('#/w/warm')">Начать с разминки</button>`;
  else if (nt >= 0) main = `<button class="btn btn-primary" onclick="beginExercise(${nt})">${d ? 'Следующее' : 'Первое'}: ${esc(a.list[nt].name)}</button>`;
  else main = `<div class="note good-b center">Все упражнения выполнены. Можно завершать тренировку.</div><div class="gap8"></div><button class="btn btn-primary" onclick="finishWorkout()">Закончить тренировку</button>`;
  view(`${wkTop(a.type, '#/', `Выполнено ${d} из ${a.list.length}`)}
  <div class="pad" style="padding-top:8px">${msg}<div class="list">${warm}${rows}</div>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="addExModal()">＋ Добавить упражнение</button>
    <div class="gap14"></div>${main}
    <div class="gap24"></div>
    <div class="btn-row"><button class="btn btn-dark btn-sm" onclick="finishWorkout()">Закончить</button><button class="btn btn-danger btn-sm" onclick="cancelWorkout()">Отменить</button></div>
    <div style="height:110px"></div></div>`);
  if (a.askExtra) askExtras();
}
function renderWarm() {
  const a = active(); if (!a) return go('#/');
  if (a.warm >= 2) return go('#/w');
  const W = a.warm === 0 ? TREADMILL : BODY;
  view(`${wkTop('Разминка', '#/w', `Этап ${a.warm + 1} из 2`)}
  <div class="pad"><h1 style="font-size:30px">${W.t}</h1><div class="gap14"></div>
  <div class="note acc-b" style="font-size:15px">${W.text}</div><div class="gap14"></div>
  <button class="btn btn-dark" onclick="startRest(${W.min * 60}, 'Разминка')">Таймер ${W.min} мин</button>
  <div class="gap8"></div><button class="btn btn-primary" onclick="stopRest();warmDone(false)">Размялся, готов</button>
  <div class="gap24"></div><button class="btn btn-ghost btn-sm" onclick="warmDone(true)">Пропустить</button><div style="height:110px"></div></div>`);
}
// какие вес и повторы подставить в следующий подход (этим же пользуются часы, см. watch.js)
function prefillOf(a, x) {
  const st = settings(), k = x.sets.length, prev = prevResult(x.name), sug = suggestion(x.name);
  const lastHere = x.sets[k - 1];
  const prevK = prev ? (prev.sets[k] || prev.sets[prev.sets.length - 1]) : null;
  let pw = lastHere ? lastHere.w : prevK ? prevK.w : '';
  if (!lastHere && sug && (sug.up || sug.down) && prevK && +prevK.w === maxOf(prev.sets)) pw = sug.w;
  if (!lastHere && a.mode && pw !== '' && +pw > 0) pw = roundStep(+pw * modeK(a));
  let liveTip = '';
  if (lastHere && lastHere.e === 1 && +lastHere.r >= goalOf(x.name) && !a.mode) { pw = r2(+lastHere.w + st.step); liveTip = `Прошлый подход был лёгким — поставил <b>${fmtW(pw)} кг</b>.`; }
  else if (lastHere && lastHere.e === 3 && +lastHere.r <= goalOf(x.name) - 3) liveTip = `Подход на пределе и далеко от цели — можно сбросить до <b>${fmtW(roundStep(+lastHere.w - st.step))} кг</b>, чтобы добрать повторы.`;
  if (x.abs && pw === '') pw = 0;
  let r = prevK ? prevK.r : lastHere ? lastHere.r : '';
  if (x.abs && r === '' && x.target) r = parseInt(x.target.split('×')[1], 10) || '';
  return { w: pw, r, liveTip };
}
function renderExercise() {
  const a = active(); if (!a) return go('#/');
  if (a.cur == null) return go('#/w');
  const x = a.list[a.cur], info = exInfo(x.name) || { name: x.name }, st = settings();
  const prev = prevResult(x.name), pr = prOf(x.name), sug = suggestion(x.name);
  const k = x.sets.length;
  const lastHere = x.sets[k - 1];
  const { w: pw, r: pr_r, liveTip } = prefillOf(a, x);
  const grp = groupOf(a, a.cur);
  const ssHtml = grp.length > 1 ? `<div class="note acc-b"><div class="eyebrow" style="margin-bottom:6px">Суперсет · отдых после круга</div>${grp.map((j) => `<span class="chip2 ${j === a.cur ? 'acc' : ''}" onclick="beginExercise(${j})">${esc(a.list[j].name)} · ${a.list[j].sets.length}/${st.sets}</span>`).join(' ')}</div><div class="gap8"></div>` : '';
  const noteHtml = info.note ? `<div class="note acc-b" onclick="editNote()"><div class="eyebrow" style="margin-bottom:4px">Заметка</div>${esc(info.note).replace(/\n/g, '<br>')}</div><div class="gap8"></div>` : '';
  const prevHtml = prev
    ? `<div class="note"><div class="eyebrow">Прошлый раз · ${dFull(prev.date)}</div>
        <div class="chips">${prev.sets.map((s) => `<span class="chip2">${setStr(s)}</span>`).join('')}</div>
        <div style="margin-top:10px">Макс <b>${fmtW(maxOf(prev.sets))} кг</b> · Рекорд <b class="acc">${fmtW(pr)} кг</b> · 1ПМ ≈ <b>${fmtW(Math.round(e1Of(prev.sets) * 2) / 2)} кг</b></div></div>`
    : `<div class="note acc-b">Первый раз с этим упражнением. Начни с лёгкого веса и подбери такой, чтобы сделать ${goalOf(x.name)} повторов и осталось сил ещё на 2.</div>`;
  const sugHtml = sug ? `<div class="note ${sug.up ? 'good-b' : 'acc-b'}" style="margin-top:8px"><div class="eyebrow" style="margin-bottom:6px">${sug.up ? 'Пора прибавить' : 'Цель на сегодня'}</div>${sug.text}
      ${sug.up ? `<div class="gap8"></div><button class="btn btn-dark btn-sm" onclick="$('#inW').value='${sug.w}'">Поставить ${fmtW(sug.w)} кг</button>` : ''}</div>` : '';
  let runMax = Math.max(pr, 0);
  const setsHtml = x.sets.map((s, j) => {
    const isPr = pr > 0 && +s.w > runMax; if (+s.w > runMax) runMax = +s.w;
    return `<div class="set" data-j="${j}"><span class="n">№ ${j + 1}</span><span class="v" onclick="editSet(${j})">${fmtW(+s.w)} <span class="faint" style="font-size:14px">кг ×</span> ${s.r}</span>${s.e ? `<span class="rpe e${s.e}">${FEEL_E[s.e]}</span>` : ''}${isPr ? '<span class="pr">Рекорд</span>' : ''}<button class="x" onclick="delSet(${j})">×</button></div>`;
  }).join('') + (lastHere ? `<div class="rate"><span>Как подход №${k}?</span>${[1, 2, 3].map((e) => `<button class="e${e} ${lastHere.e === e ? 'on' : ''}" onclick="rateSet(${k - 1},${e})">${FEEL_E[e]}</button>`).join('')}</div>` : '');
  const modeHtml = a.mode ? `<div class="note" style="border-left:3px solid #7AA2F7;margin-top:8px">${a.mode === 'deload' ? 'Разгрузочная неделя' : 'Облегчённый день'}: вес поставлен на ~85%. Не до отказа — оставляй 3–4 повтора в запасе.</div>` : '';
  const full = k >= st.sets;
  const photo = info.photo;
  view(`${wkTop(x.name, '#/w', `Упражнение ${a.cur + 1} / ${a.list.length}`)}
  <div class="ex-hero ${photo ? '' : 'nophoto'}" style="${bg(photo)}" onclick="techCur()">${info.photo2 ? `<div class="f2" style="${bg(info.photo2)}"></div>` : ''}<span class="chip">${esc(x.muscle || info.muscle || '')}</span><span class="play-b">▶ Техника</span></div>
  ${a.list.length > 1 ? `<div class="ex-dots">${a.list.map((y, j) => `<i class="${j === a.cur ? 'on' : y.st === 'done' ? 'dn' : ''}"></i>`).join('')}</div>` : ''}
  <div class="pad">
    ${!S.get('swipeHint', 0) && a.list.length > 1 ? '<div class="faint center" style="font-size:12px;margin:-6px 0 10px">← Свайпни, чтобы перейти к соседнему упражнению →</div>' : ''}
    ${ssHtml}${noteHtml}${prevHtml}${a.mode ? modeHtml : sugHtml + plateauHtml(x.name)}${liveTip ? `<div class="note acc-b" style="margin-top:8px">${liveTip}</div>` : ''}
    ${x.target ? `<div class="note acc-b" style="margin-top:8px">Пресс · цель <b>${esc(x.target)}</b>${/сек/.test(x.target) ? '<br><span class="faint">В поле «Повторы» записывай секунды удержания, вес — 0.</span>' : ''}</div>` : ''}
    <div class="lab lab-row"><span>Подходы · ${k} / ${st.sets} · цель ${x.target ? esc(x.target) : goalOf(x.name) + ' повт.'}</span><a onclick="restModal()">отдых ${restLbl(restOf(x.name))} ✎</a></div>
    ${!k && !x.abs ? warmHintHtml(x.name, pw) : ''}
    <div class="sets">${setsHtml || '<div class="faint" style="font-size:13px">Ещё ни одного подхода</div>'}</div>
    <div class="inputs">
      <div class="stepper"><div class="l">Вес, кг</div><div class="ctl"><button onclick="bump('inW',-${st.step})">−</button><input id="inW" type="text" inputmode="decimal" autocomplete="off" value="${pw === '' ? '' : +pw}" placeholder="0"><button onclick="bump('inW',${st.step})">+</button></div></div>
      <div class="stepper"><div class="l">Повторы</div><div class="ctl"><button onclick="bump('inR',-1)">−</button><input id="inR" type="text" inputmode="numeric" autocomplete="off" value="${pr_r}" placeholder="0"><button onclick="bump('inR',1)">+</button></div></div>
    </div>
    <div class="gap8"></div>
    ${lastHere ? `<div class="btn-row" style="grid-template-columns:2fr 1fr"><button class="btn ${full ? 'btn-dark' : 'btn-primary'}" onclick="recordSet()">${full ? 'Ещё подход' : `Записать ${k + 1} / ${st.sets}`}</button><button class="btn btn-dark" onclick="repeatSet()">↻ ${fmtW(+lastHere.w)}×${lastHere.r}</button></div>`
      : `<button class="btn ${full ? 'btn-dark' : 'btn-primary'}" onclick="recordSet()">${full ? 'Ещё подход (сверх плана)' : `Записать подход ${k + 1} / ${st.sets}`}</button>`}
    <div class="gap8"></div>
    <div class="btn-row btn-row3"><button class="btn btn-ghost btn-sm" onclick="startRest(${restOf(x.name)})">⏱ ${restLbl(restOf(x.name))}</button><button class="btn btn-ghost btn-sm" onclick="platesModal()">Блины</button><button class="btn btn-ghost btn-sm" onclick="editNote()">Заметка</button></div>
    <div class="gap8"></div><div class="btn-row"><button class="btn btn-ghost btn-sm" onclick="swapExModal(${a.cur})">⇄ Заменить</button><button class="btn btn-ghost btn-sm" onclick="go('#/ex/${encodeURIComponent(x.name)}')">История и графики</button></div>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="addExModal()">＋ Добавить упражнение в тренировку</button>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="techCur()">▶ Техника: анимация, мышцы, видео</button>
  </div>
  <div class="wk-foot raised"><div class="btn-row" style="grid-template-columns:2fr 1fr">
    <button class="btn ${full ? 'btn-primary' : 'btn-dark'}" onclick="finishExercise()">${grp.length > 1 ? 'Закончить суперсет' : 'Закончить упражнение'}</button>
    <button class="btn btn-ghost" onclick="skipExercise()">Пропустить</button></div></div>`);
}
function repeatSet() {
  const a = active(); if (!a || a.cur == null) return; const x = a.list[a.cur], l = x.sets[x.sets.length - 1]; if (!l) return;
  $('#inW').value = +l.w; $('#inR').value = l.r; recordSet();
}
function bump(id, d) {
  const el = $('#' + id); const v = num(el.value);
  let n = (isFinite(v) ? v : 0) + d; if (n < 0) n = 0;
  el.value = /R$/.test(id) ? Math.round(n) : r2(n);
}
function editNote() {
  const a = active(); if (!a || a.cur == null) return;
  const e = exInfo(a.list[a.cur].name);
  if (!e) { toast('Упражнения нет в библиотеке'); return; }
  modal(`<h2>Заметка</h2><div class="faint" style="font-size:13px;margin-bottom:8px">${esc(e.name)} — будет видна каждый раз. Например: «сиденье на 4», «хват узкий».</div>
    <div class="field"><textarea id="noteTa" placeholder="Настройки тренажёра, хват, ощущения…">${esc(e.note || '')}</textarea></div>
    <div class="gap8"></div><button class="btn btn-primary" onclick="saveNote('${e.id}')">Сохранить</button>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Отмена</button>`);
}
function saveNote(id) {
  const all = lib(), e = all.find((x) => x.id === id); if (!e) return;
  e.note = $('#noteTa').value.trim(); S.set('lib', all); renderExercise(); toast('Заметка сохранена');
}

// ---------- ЗАМЕНА УПРАЖНЕНИЯ ВО ВРЕМЯ ТРЕНИРОВКИ ----------
let _swapK = null;
// популярные упражнения базы — их предлагаем первыми
const DB_POP = new Set(["Dumbbell Bench Press", "Incline Dumbbell Press", "Barbell Bench Press - Medium Grip", "Barbell Incline Bench Press - Medium Grip", "Dips - Chest Version", "Cable Crossover", "Dumbbell Flyes", "Incline Dumbbell Flyes", "Pushups", "Machine Bench Press", "Leverage Chest Press", "Butterfly", "Close-Grip Barbell Bench Press", "Decline Barbell Bench Press", "Smith Machine Bench Press", "Smith Machine Incline Bench Press", "Wide-Grip Lat Pulldown", "Close-Grip Front Lat Pulldown", "V-Bar Pulldown", "Seated Cable Rows", "Bent Over Barbell Row", "One-Arm Dumbbell Row", "Pullups", "Chin-Up", "T-Bar Row with Handle", "Lying T-Bar Row", "Face Pull", "Straight-Arm Pulldown", "Leverage High Row", "Barbell Squat", "Barbell Full Squat", "Front Barbell Squat", "Leg Press", "Hack Squat", "Goblet Squat", "Romanian Deadlift", "Barbell Deadlift", "Sumo Deadlift", "Stiff-Legged Dumbbell Deadlift", "Dumbbell Lunges", "Barbell Walking Lunge", "Split Squat with Dumbbells", "Leg Extensions", "Lying Leg Curls", "Seated Leg Curl", "Standing Calf Raises", "Seated Calf Raise", "Barbell Hip Thrust", "Barbell Glute Bridge", "Thigh Abductor", "Thigh Adductor", "Dumbbell Shoulder Press", "Seated Dumbbell Press", "Barbell Shoulder Press", "Standing Military Press", "Arnold Dumbbell Press", "Machine Shoulder (Military) Press", "Side Lateral Raise", "Cable Seated Lateral Raise", "Front Dumbbell Raise", "Reverse Flyes", "Reverse Machine Flyes", "Cable Rear Delt Fly", "Upright Barbell Row", "Barbell Shrug", "Dumbbell Shrug", "Barbell Curl", "Dumbbell Bicep Curl", "Hammer Curls", "Preacher Curl", "EZ-Bar Curl", "Concentration Curls", "Incline Dumbbell Curl", "Cable Hammer Curls - Rope Attachment", "Standing Biceps Cable Curl", "Triceps Pushdown", "Triceps Pushdown - Rope Attachment", "Triceps Pushdown - V-Bar Attachment", "EZ-Bar Skullcrusher", "Lying Triceps Press", "Cable Rope Overhead Triceps Extension", "Dips - Triceps Version", "Bench Dips", "Tricep Dumbbell Kickback", "Standing Dumbbell Triceps Extension", "Crunches", "Hanging Leg Raise", "Plank", "Cable Crunch", "Ab Roller", "Russian Twist", "Hyperextensions (Back Extensions)", "Machine Bicep Curl", "Machine Triceps Extension", "Leverage Shoulder Press", "Smith Machine Squat", "Smith Machine Overhead Shoulder Press"]);
const musSet = (m) => new Set(String(m || '').toLowerCase().split(/[,/\s]+/).map((x) => x.trim().slice(0, 4)).filter((x) => x.length >= 3));
function swapExModal(k) {
  const a = active(); if (!a || !a.list[k]) return;
  _swapK = k;
  const x = a.list[k];
  modal(`<h2>Заменить упражнение</h2>
    <div class="faint" style="font-size:13px">${esc(x.name)}${x.sets.length ? ' · записанные подходы останутся у него' : ''}</div>
    <div class="field"><input id="swQ" type="search" placeholder="Поиск: жим, тяга, гантели…" oninput="swapList()"></div>
    <div id="swList" style="margin-top:10px"></div>
    ${a.pid && !x.extra ? `<label style="display:flex;gap:10px;align-items:center;margin-top:12px;font-size:13px;color:var(--ink-soft)"><input id="swPerm" type="checkbox" style="width:20px;height:20px;accent-color:var(--accent)">Заменить и в тренировке «${esc(a.type)}» навсегда</label>` : ''}
    <div class="gap14"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Отмена</button>`);
  swapList();
}
function swapList() {
  const a = active(), el = $('#swList'); if (!a || !el) return;
  const add = _swapK === -1; // добавление: похожие — на мышцы всей тренировки
  const x = add ? { name: '', muscle: a.list.filter((y) => !y.abs).map((y) => y.muscle || (exInfo(y.name) || {}).muscle || '').join(',') } : a.list[_swapK], q = norm(($('#swQ') || {}).value || '').trim();
  const inWk = new Set(a.list.map((y) => y.name));
  const target = musSet(x.muscle || (exInfo(x.name) || {}).muscle);
  const score = (e) => [...musSet(e.muscle)].filter((m) => target.has(m)).length;
  const mine = lib().filter((e) => !inWk.has(e.name) && (q ? norm(e.name).includes(q) || norm(e.muscle).includes(q) : score(e) > 0))
    .sort((p, r) => score(r) - score(p) || p.name.localeCompare(r.name, 'ru')).slice(0, q ? 30 : 12);
  const libSrc = inLibSrc();
  const fromDb = q ? DB().filter((e) => !libSrc.has(e.id) && (norm(e.ru).includes(q) || norm(e.n).includes(q))).slice(0, 20)
    : DB().filter((e) => !libSrc.has(e.id) && e.cat === 'strength' && [...musSet(musRu(e.m))].some((m) => target.has(m)))
        .map((e) => [e, (DB_POP.has(e.n) ? 6 : 0) + (['barbell', 'dumbbell', 'cable', 'machine'].includes(e.eq) ? 2 : 0) + (e.mech === 'compound' ? 1 : 0) + (e.lv !== 'expert' ? 1 : 0) - (e.s.length > 3 ? 1 : 0)])
        .sort((p, r) => r[1] - p[1]).map((x) => x[0]).slice(0, 10);
  const row = (img, t, sub, on) => `<button class="row" onclick="${on}"><div class="th" style="background-color:#fff;${bg(img)}"></div><div class="mid"><div class="t">${esc(t)}</div><div class="s">${esc(sub)}</div></div><div class="r acc"${add ? ' style="font-size:22px"' : ''}>${add ? '＋' : '⇄'}</div></button>`;
  const fnMine = add ? 'doAddEx' : 'doSwapEx', fnDb = add ? 'doAddDb' : 'doSwapDb';
  const before = add && !q ? addedBefore(a) : [], beforeIds = new Set(before.map((e) => e.id));
  const mineRest = mine.filter((e) => !beforeIds.has(e.id));
  const own = add && q && !lib().some((e) => norm(e.name) === q) ? `<div class="gap8"></div><button class="btn btn-dark btn-sm" onclick="doAddOwn()">Создать своё: «${esc($('#swQ').value.trim())}»</button>` : '';
  el.innerHTML = `${before.length ? `<div class="lab" style="margin-top:4px">Добавлял раньше</div><div class="list">${before.map((e) => row(e.photo, e.name, e.muscle, `doAddEx('${e.id}')`)).join('')}</div>` : ''}${mineRest.length || q ? `<div class="lab" style="margin-top:4px">${q ? 'Мои упражнения' : 'Похожие из моих'}</div><div class="list">${mineRest.map((e) => row(e.photo, e.name, e.muscle, `${fnMine}('${e.id}')`)).join('') || '<div class="faint" style="font-size:13px">Не найдено среди моих</div>'}</div>` : ''}
    ${q || fromDb.length ? `<div class="lab">${q ? 'Из базы (' + fromDb.length + ')' : 'Похожие из базы'}</div><div class="list">${fromDb.map((e) => row(dbImg(e.k), e.ru, musRu(e.m) + ' · ' + (EQ_RU[e.eq] || e.eq), `${fnDb}(${e.k})`)).join('') || '<div class="faint" style="font-size:13px">В базе не найдено</div>'}</div>`
      : ''}${own}<div class="faint" style="font-size:12px;margin-top:10px">${q ? '' : 'Начни вводить название, чтобы искать по всей базе (876).'}</div>`;
}
function doSwapDb(k) {
  const e = DB()[k]; if (!e) return;
  const all = lib();
  let name = e.ru; if (all.some((x) => x.name.toLowerCase() === name.toLowerCase())) name = e.ru + ' (' + e.n + ')';
  const ex = { id: uid('x'), name, muscle: musRu(e.m), desc: e.i.join('\n'), yt: '', photo: dbImg(e.k, 0), photo2: e.im > 1 ? dbImg(e.k, 1) : '', src: e.id, note: '', goal: '' };
  all.push(ex); S.set('lib', all);
  doSwapEx(ex.id);
}
let _swapPerm = false;
function doSwapEx(newId, mode) {
  const a = active(), e = exById(newId); if (!a || !e) return;
  const k = _swapK, x = a.list[k]; if (!x) return;
  if (!mode) _swapPerm = !!($('#swPerm') && $('#swPerm').checked);
  const perm = _swapPerm;
  const oldName = x.name;
  if (x.sets.length && !mode) {
    modal(`<h2>Заменить «${esc(oldName)}»?</h2>
      <div class="faint" style="font-size:13px">Уже записано подходов: ${x.sets.length} (${x.sets.map(setStr).join(' · ')})</div>
      <div class="gap14"></div><button class="btn btn-primary" onclick="doSwapEx('${newId}','replace')">Заменить на «${esc(e.name)}»</button>
      <div class="faint" style="font-size:12px;margin:6px 2px 0">Записанные подходы удалятся, упражнение поменяется на этом же месте.</div>
      <div class="gap14"></div><button class="btn btn-dark btn-sm" onclick="doSwapEx('${newId}','keep')">Оставить сделанное и добавить новое следующим</button>
      <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Отмена</button>`);
    return;
  }
  let idx = k;
  if (x.sets.length && mode === 'keep') {
    // подходы уже есть — старое упражнение засчитываем, новое ставим следующим
    x.st = 'done';
    a.list.splice(k + 1, 0, { name: e.name, muscle: e.muscle || '', st: 'todo', sets: [], sg: null, from: oldName, orig: x.orig || oldName, extra: x.extra });
    idx = k + 1;
  } else {
    Object.assign(x, { name: e.name, muscle: e.muscle || '', st: 'todo', sets: [], from: x.from || oldName, orig: x.orig || oldName });
  }
  if (a.cur === k) a.cur = idx;
  a.msg = null;
  saveActive(a);
  if (perm && a.pid) {
    const origName = a.list[idx].orig || oldName;
    const old = exInfo(origName) || exInfo(oldName);
    progUpd(a.pid, (p) => { const it = p.items.find((i) => old && i.id === old.id); if (it && !p.items.some((i) => i.id === e.id)) it.id = e.id; });
  }
  closeModal();
  toast(`«${oldName}» → «${e.name}»${perm ? ' (и в программе)' : ''}`);
  route();
}

// ---------- калькулятор блинов ----------
function calcPlates(total, bar) {
  let side = r2((total - bar) / 2);
  if (side < 0) return null;
  const out = [];
  for (const p of PLATES) while (side >= p - 1e-9) { out.push(p); side = r2(side - p); }
  return { out, rest: side };
}
function platesModal() {
  const st = settings(), w = $('#inW') ? $('#inW').value : '';
  modal(`<h2>Калькулятор блинов</h2>
    <div class="field"><label>Вес на штанге, кг</label><input id="plW" type="text" inputmode="decimal" value="${esc(w)}" oninput="drawPlates()"></div>
    <div class="lab">Гриф</div><div class="seg" id="plBar">${[20, 15, 10, 0].map((b) => `<button class="${st.bar === b ? 'on' : ''}" onclick="setSettings({bar:${b}});document.querySelectorAll('#plBar button').forEach(x=>x.classList.remove('on'));this.classList.add('on');drawPlates()">${b ? b + ' кг' : 'Без грифа'}</button>`).join('')}</div>
    <div class="gap14"></div><div id="plOut"></div>
    <div class="gap14"></div><button class="btn btn-ghost" onclick="closeModal()">Закрыть</button>`);
  drawPlates();
}
function drawPlates() {
  const out = $('#plOut'); if (!out) return;
  const total = num($('#plW').value), bar = settings().bar;
  if (!(total > 0)) { out.innerHTML = '<div class="faint">Введи вес</div>'; return; }
  const r = calcPlates(total, bar);
  if (!r) { out.innerHTML = `<div class="note bad-b">Вес меньше грифа (${bar} кг)</div>`; return; }
  const H = { 25: 92, 20: 86, 15: 76, 10: 64, 5: 50, 2.5: 40, 1.25: 32 };
  const C = { 25: '#C0392B', 20: '#2E6FD6', 15: '#E3B341', 10: '#3FA45B', 5: '#EDEDEF', 2.5: '#888', 1.25: '#555' };
  const pl = r.out.map((p) => `<div style="width:${p >= 10 ? 16 : 12}px;height:${H[p]}px;background:${C[p]};border-radius:3px"></div>`).join('');
  out.innerHTML = `<div class="note"><div class="eyebrow" style="margin-bottom:10px">На каждую сторону</div>
    <div style="display:flex;align-items:center;gap:3px;height:96px"><div style="width:34px;height:8px;background:#777;border-radius:2px"></div>${pl || '<span class="faint" style="margin-left:8px">ничего — только гриф</span>'}<div style="width:18px;height:8px;background:#777;border-radius:2px"></div></div>
    <div style="margin-top:10px;font-size:15px">${r.out.length ? r.out.map((p) => `<b>${fmtW(p)}</b>`).join(' + ') + ' кг' : '—'}</div>
    ${r.rest > 0 ? `<div class="faint" style="margin-top:6px;font-size:12px">Точно не собрать: не хватает ${fmtW(r.rest)} кг на сторону</div>` : ''}</div>`;
}

function renderDone(id) {
  const w = hist().find((x) => x.id === id); if (!w) return go('#/');
  const done = w.list.filter((x) => x.st === 'done'), total = w.list.length;
  const r = done.length / total, tier = r < 0.5 ? 'weak' : r < 1 ? 'good' : 'perfect';
  const ton = done.reduce((n, x) => n + tonnage(x.sets), 0);
  view(`<div class="pad" style="padding-top:40px">
    <div class="eyebrow center">${w.rec ? `<span style="color:#7fd6cf">${w.recKind === 'back' ? '↺ Возвращение после перерыва' : 'Восстановительная тренировка'}</span>` : 'Тренировка закрыта'}</div><div class="gap14"></div>
    <div class="center"><div class="big-num">${done.length}<span class="faint" style="font-size:28px"> / ${total}</span></div><div class="eyebrow" style="margin-top:6px">упражнений · ${mmss((new Date(w.end) - new Date(w.start)) / 1000)} · ${fmtW(Math.round(ton))} кг тоннаж</div></div>
    <div class="gap24"></div>${w.rec ? `<div class="note" style="font-size:15px;border-left:3px solid #3aa6a0">${w.recKind === 'back' ? '<b>С возвращением!</b> Первая тренировка после перерыва — самая важная, и она сделана. Сегодняшние веса — точка старта: мышцы помнят нагрузку, и уже через пару недель ты вернёшься к прежним цифрам. Первые дни возможна крепатура — это нормально.' : 'Восстановление засчитано. Лёгкий день — тоже часть прогресса: тело получило движение и кровоток без лишней нагрузки.'}</div>` : `<div class="note ${tier === 'perfect' ? 'good' : tier === 'good' ? 'acc' : 'bad'}-b" style="font-size:15px">${pick(FINISH[tier])}</div>`}
    ${w.abs === 'done' ? `<div class="gap8"></div><div class="note good-b">Пресс сделан · серия: <b>${absStreak()}</b> подряд</div>` : w.abs === 'skip' ? `<div class="gap8"></div><div class="note bad-b">Пресс сегодня пропущен — в следующий раз не забудь</div>` : ''}
    ${w.records.length ? `<div class="lab">Новые рекорды</div><div class="note good-b">${w.records.map((n) => `<b>${esc(n)}</b> — ${fmtW(maxOf(w.list.find((x) => x.name === n).sets))} кг`).join('<br>')}</div>` : ''}
    ${doneExtrasHtml(w)}${cycleDoneHtml(w)}
    <div class="lab">Лучшие результаты сегодня</div>
    <div class="list">${done.map((x) => `<div class="row"><div class="th" style="${bg(photoOf(x.name))}"></div><div class="mid"><div class="t">${esc(x.name)}${x.extra ? EXTRA_TAG : ''}</div><div class="s">${x.sets.map(setStr).join(' · ')}</div></div><div class="r"><div class="big">${fmtW(+bestSet(x.sets).w)}</div><div class="s faint" style="font-size:10px">кг × ${bestSet(x.sets).r}</div></div></div>`).join('')}</div>
    <div class="gap14"></div><div class="note center">${pick(MOTIVATION)}</div>
    <div class="gap14"></div><button class="btn btn-primary" onclick="go('#/')">Готово</button><div class="gap24"></div></div>`);
}

// ---------- МОТИВАЦИЯ ПОСЛЕ ТРЕНИРОВКИ ----------
// 96 базовых карточек + новый набор каждый месяц (открывается 1-го числа). Без повторов, пока не прочитаны все.
const MOT_KIND = { motive: ['Мотивация', '🔥'], story: ['Микроистория', '📖'], fact: ['Польза', '🧠'], tip: ['Совет', '💡'] };
const MON_RU = ['январе', 'феврале', 'марте', 'апреле', 'мае', 'июне', 'июле', 'августе', 'сентябре', 'октябре', 'ноябре', 'декабре'];
const curMonth = () => isoDay().slice(0, 7);
const motAll = () => (window.MOTIV || []).filter((x) => !x.m || x.m <= curMonth());
const motState = () => ({ seen: [], fav: [], ...S.get('mot', {}) });
function pickMotiv() {
  const st = motState(), all = motAll();
  if (!all.length) return null;
  let pool = all.filter((x) => !st.seen.includes(x.id));
  if (!pool.length) { st.seen = []; pool = all; }                 // всё прочитано — новый круг
  const fresh = pool.filter((x) => x.m === curMonth());            // сначала — набор этого месяца
  const from = fresh.length ? fresh : pool;
  const it = from[Math.floor(Math.random() * from.length)];
  st.seen.push(it.id); S.set('mot', st);
  return it;
}
function motCard(it) {
  const st = motState(), fav = st.fav.includes(it.id), [kn, ic] = MOT_KIND[it.k] || ['', ''];
  const isNew = it.m && it.m === curMonth();
  return `<div class="mot"><div class="mot-k">${ic} ${kn}${isNew ? ` · <span class="acc">новое в ${MON_RU[+it.m.slice(5) - 1]}</span>` : ''}</div>
    <h2 style="margin:10px 0 10px;font-size:24px">${esc(it.t)}</h2><div class="mot-x">${esc(it.x)}</div></div>
    <div class="gap14"></div><div class="btn-row btn-row3">
      <button class="btn btn-ghost btn-sm" onclick="favMotiv(${it.id})">${fav ? '♥ В избранном' : '♡ Сохранить'}</button>
      <button class="btn btn-dark btn-sm" onclick="showMotiv()">Ещё одну</button>
      <button class="btn btn-primary btn-sm" onclick="closeModal()">Спасибо</button></div>`;
}
function showMotiv(it) { it = it && it.id ? it : pickMotiv(); if (it) modal(motCard(it)); }
function favMotiv(id) {
  const st = motState(); st.fav = st.fav.includes(id) ? st.fav.filter((x) => x !== id) : [...st.fav, id]; S.set('mot', st);
  const it = (window.MOTIV || []).find((x) => x.id === id); if (it && $('#modal-root').innerHTML) modal(motCard(it));
  if ((location.hash || '') === '#/motiv') renderMotivList();
}
let _motTab = 'fav';
function renderMotivList() {
  const st = motState(), all = motAll();
  const list = (_motTab === 'fav' ? all.filter((x) => st.fav.includes(x.id)) : all.filter((x) => st.seen.includes(x.id))).slice().reverse();
  const next = (window.MOTIV || []).filter((x) => x.m && x.m > curMonth()).map((x) => x.m).sort()[0];
  view(`<div class="wk-top"><button class="ic-btn" onclick="goBack('#/progress')">←</button><div class="mid"><div class="eyebrow">Мотивация</div><div class="ttl">Прочитано ${new Set(st.seen).size} из ${all.length}</div></div></div>
  <div class="pad" style="padding-top:4px">
    ${next ? `<div class="faint" style="font-size:12px">Новый набор откроется 1 ${['января','февраля','марта','апреля','мая','июня','июля','августа','сентября','октября','ноября','декабря'][+next.slice(5) - 1]}.</div><div class="gap8"></div>` : ''}
    <button class="btn btn-primary btn-sm" onclick="showMotiv()">Показать новую карточку</button>
    <div class="seg" style="margin-top:12px">${[['fav', '♥ Избранное · ' + st.fav.length], ['seen', 'Прочитанные']].map(([k, l]) => `<button class="${_motTab === k ? 'on' : ''}" onclick="_motTab='${k}';renderMotivList()">${l}</button>`).join('')}</div>
    <div class="gap8"></div><div class="list">${list.map((it) => `<button class="row" onclick="showMotiv((window.MOTIV||[]).find((x)=>x.id===${it.id}))"><div class="mark">${(MOT_KIND[it.k] || ['', '•'])[1]}</div><div class="mid"><div class="t">${esc(it.t)}</div><div class="s">${esc(it.x.slice(0, 70))}…</div></div>${st.fav.includes(it.id) ? '<div class="r acc">♥</div>' : ''}</button>`).join('') || `<div class="empty">${_motTab === 'fav' ? 'Нажимай «♡ Сохранить» на карточках, которые понравились' : 'Карточки появляются после каждой тренировки'}</div>`}</div>
    <div class="gap24"></div></div>`);
}

// ---------- ПРОГРЕСС ----------
function renderProgress() {
  const ws = hist().filter((w) => w.status === 'completed').sort((a, b) => (a.start < b.start ? 1 : -1));
  const sets = ws.reduce((n, w) => n + w.list.reduce((m, x) => m + x.sets.length, 0), 0);
  const ton = ws.reduce((n, w) => n + w.list.reduce((m, x) => m + tonnage(x.sets), 0), 0);
  const names = [...new Set([...lib().map((e) => e.name), ...ws.flatMap((w) => w.list.map((x) => x.name))])];
  const recs = names.map((n) => ({ n, ss: exSessions(n) })).filter((o) => o.ss.length);
  const recRows = recs.map(({ n, ss }) => {
    const last = maxOf(ss[ss.length - 1].sets), prevM = ss.length > 1 ? maxOf(ss[ss.length - 2].sets) : null;
    const tr = prevM == null ? '' : last > prevM ? '<span style="color:var(--good)">▲</span>' : last < prevM ? '<span style="color:var(--bad)">▼</span>' : '<span class="faint">=</span>';
    return `<button class="row" onclick="go('#/ex/${encodeURIComponent(n)}')"><div class="th" style="${bg(photoOf(n))}"></div><div class="mid"><div class="t">${esc(n)}</div>
      <div class="s">${ss.length} трен. · последний ${fmtW(last)} кг ${tr} · 1ПМ ≈ ${fmtW(Math.round(e1Of(ss[ss.length - 1].sets) * 2) / 2)}</div></div><div class="r"><div class="big acc">${fmtW(prOf(n))}</div><div class="s faint" style="font-size:10px">рекорд, кг</div></div></button>`;
  }).join('');
  const body = S.get('body', []); const lb = body.length ? body[body.length - 1] : null;
  view(`<div class="topbar"><div class="wordmark">ПРОГРЕСС</div></div>
  <div class="pad" style="padding-top:4px">
    <div class="stat-row"><div class="stat"><div class="num">${ws.length}</div><div class="lbl">Тренировок</div></div>
    <div class="stat"><div class="num">${sets}</div><div class="lbl">Подходов</div></div>
    <div class="stat"><div class="num">${fmtW(Math.round(ton / 100) / 10)}</div><div class="lbl">Тоннаж, т</div></div></div>
    <div class="gap8"></div>
    <button class="row" onclick="go('#/body')"><div class="mark">⚖</div><div class="mid"><div class="t">Вес тела и замеры</div><div class="s">${lb ? `${lb.w ? fmtW(lb.w) + ' кг · ' : ''}${dShort(lb.d)}` : 'Добавь первую запись'}</div></div><div class="r faint">›</div></button>
    <button class="row" onclick="go('#/motiv')"><div class="mark">🔥</div><div class="mid"><div class="t">Мотивация</div><div class="s">Прочитано ${new Set(motState().seen).size} из ${motAll().length} · избранное ${motState().fav.length}</div></div><div class="r faint">›</div></button>
    <button class="row" onclick="go('#/goals')"><div class="mark">◎</div><div class="mid"><div class="t">Цели</div><div class="s">${goalsSummary()}</div></div><div class="r faint">›</div></button>
    <button class="row" onclick="go('#/ach')"><div class="mark">🏅</div><div class="mid"><div class="t">Достижения и серии</div><div class="s">${achSummary()}</div></div><div class="r faint">›</div></button>
    <button class="row" onclick="go('#/month')"><div class="mark">★</div><div class="mid"><div class="t">Итог месяца</div><div class="s">Сила, тоннаж, рекорды, пропуски, самочувствие</div></div><div class="r faint">›</div></button>
    <button class="row" onclick="go('#/cal')"><div class="mark">▦</div><div class="mid"><div class="t">Календарь и пропуски</div><div class="s">Месяц: тренировки, пропуски с причинами, дисциплина</div></div><div class="r faint">›</div></button>
    ${weeklyHtml()}${muscleHtml()}${plateauListHtml(recs.map((o) => o.n))}
    <div class="lab">История весов по упражнениям</div>
    <div class="list">${recRows || '<div class="empty">Заверши первую тренировку — здесь появятся веса и рекорды</div>'}</div>
    <div class="lab">Все тренировки</div>
    <div class="list">${ws.slice(0, 10).map(workoutRow).join('') || '<div class="empty">Пока пусто</div>'}${ws.length > 10 ? `<div id="moreWs" style="display:none" class="list">${ws.slice(10).map(workoutRow).join('')}</div><button class="btn btn-ghost btn-sm" onclick="$('#moreWs').style.display='flex';this.remove()">Показать все (${ws.length})</button>` : ''}</div>
    <div class="gap24"></div></div>`);
}
// ---------- баланс по мышцам ----------
const MG = [['Ноги', ['бицепс бедра', 'квадр', 'ног', 'ягод', 'икр', 'бедр', 'привод', 'отвод']], ['Грудь', ['груд']], ['Спина', ['спин', 'широч', 'поясниц', 'трапец', 'тяга']], ['Плечи', ['плеч', 'дельт']],
  ['Трицепс', ['трицеп']], ['Бицепс', ['бицеп']], ['Пресс', ['пресс', 'кор']], ['Предплечья', ['предплеч']]];
const MG_RANGE = { 'Ноги': [10, 20], 'Грудь': [10, 20], 'Спина': [10, 20], 'Плечи': [8, 16], 'Трицепс': [6, 14], 'Бицепс': [6, 14], 'Пресс': [6, 15], 'Предплечья': [4, 12] };
function bigGroup(m, name) {
  const t = String(m || '').toLowerCase() + ' | ' + String(name || '').toLowerCase();
  let best = null, at = 1e9;
  for (const [g, keys] of MG) for (const k of keys) { const i = t.indexOf(k); if (i >= 0 && i < at) { at = i; best = g; } }
  return best || 'Другое';
}
function muscleSets(fromMs, toMs) {
  const out = {};
  for (const w of hist()) {
    if (w.status !== 'completed') continue; const t = new Date(w.start).getTime(); if (t < fromMs || t >= toMs) continue;
    for (const x of w.list) if (x.sets.length) { const g = bigGroup(x.muscle || (exInfo(x.name) || {}).muscle, x.name); out[g] = (out[g] || 0) + x.sets.length; }
  }
  return out;
}
function muscleHtml() {
  const now = Date.now(), wk = muscleSets(now - 7 * 864e5, now + 1), m4 = muscleSets(now - 28 * 864e5, now + 1);
  const groups = MG.map((g) => g[0]).filter((g) => wk[g] || m4[g]);
  if (!groups.length) return '';
  const rows = groups.map((g) => {
    const v = wk[g] || 0, avg = Math.round((m4[g] || 0) / 4 * 10) / 10, [lo, hi] = MG_RANGE[g] || [6, 16];
    const cls = v < lo * 0.6 ? 'low' : v < lo ? 'mid' : v > hi ? 'high' : 'ok';
    const pct = Math.min(100, Math.round(v / (hi * 1.2) * 100)), l = Math.round(lo / (hi * 1.2) * 100), r = Math.round(hi / (hi * 1.2) * 100);
    return `<div class="mg"><div class="mg-h"><b>${g}</b><span class="mg-v ${cls}">${v} подх.</span></div>
      <div class="mg-bar"><i class="${cls}" style="width:${pct}%"></i><span class="zone" style="left:${l}%;width:${r - l}%"></span></div>
      <div class="mg-s">норма ${lo}–${hi} в неделю · в среднем ${fmtW(avg)} за 4 недели</div></div>`;
  }).join('');
  const lowG = groups.filter((g) => (wk[g] || 0) < (MG_RANGE[g] || [6])[0] * 0.6 && g !== 'Предплечья');
  const wkTotal = Object.values(wk).reduce((a, b) => a + b, 0);
  return `<div class="lab">Нагрузка по мышцам · 7 дней</div><div class="note">${rows}
    ${!wkTotal ? '<div class="mg-tip">За последние 7 дней тренировок не было — полоски заполнятся после следующей.</div>' : lowG.length ? `<div class="mg-tip">Отстают: <b>${lowG.join(', ')}</b> — добавь по 2–3 подхода на эти группы.</div>` : '<div class="mg-tip good">Баланс в норме 👍</div>'}
    <div class="faint" style="font-size:11px;margin-top:6px">Считаются рабочие подходы. Светлая зона на полоске — рекомендуемый объём для роста.</div></div>`;
}
function plateauListHtml(names) {
  const st = names.filter((n) => plateauOf(n));
  if (!st.length) return '';
  return `<div class="lab">Застой</div><div class="note bad-b">${st.map((n) => `<a style="color:var(--ink)" onclick="go('#/ex/${encodeURIComponent(n)}')"><b>${esc(n)}</b></a>`).join(', ')} — 3 тренировки без роста силы.
    <div class="faint" style="font-size:12px;margin-top:6px">На экране упражнения появятся варианты: сменить схему повторов или заменить упражнение. При застое в 3+ упражнениях приложение предложит разгрузочную неделю.</div></div>`;
}

// ---------- итог месяца ----------
const MONTHS = ['январь', 'февраль', 'март', 'апрель', 'май', 'июнь', 'июль', 'август', 'сентябрь', 'октябрь', 'ноябрь', 'декабрь'];
const MONTHS_G = ['января', 'февраля', 'марта', 'апреля', 'мая', 'июня', 'июля', 'августа', 'сентября', 'октября', 'ноября', 'декабря'];
const ymOf = (d) => `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}`;
function monthStats(ym) {
  const [y, m] = ym.split('-').map(Number), from = new Date(y, m - 1, 1), to = new Date(y, m, 1), today = new Date();
  const all = hist().filter((w) => w.status === 'completed');
  const ws = all.filter((w) => { const t = new Date(w.start); return t >= from && t < to; });
  let planned = 0, skipped = 0, missed = 0;
  for (let d = new Date(from); d < to && d <= today; d.setDate(d.getDate() + 1)) {
    const iso = isoDay(d); if (planFor(iso).kind === 'prog') planned++;
    const st = dayStatus(iso); if (st === 'skip') skipped++; if (st === 'missed') missed++;
  }
  const sets = ws.reduce((n, w) => n + w.list.reduce((k, x) => k + x.sets.length, 0), 0);
  const ton = ws.reduce((n, w) => n + w.list.reduce((k, x) => k + tonnage(x.sets), 0), 0);
  const recs = ws.reduce((n, w) => n + (w.records || []).length, 0);
  const dur = ws.filter((w) => w.end).map((w) => (new Date(w.end) - new Date(w.start)) / 1000);
  const feels = ws.filter((w) => w.feel).map((w) => (w.feel.s + w.feel.e) / 2);
  // рост силы: лучший 1ПМ в месяце против последнего значения до месяца (или первой тренировки месяца)
  const names = [...new Set(ws.flatMap((w) => w.list.filter((x) => x.st === 'done' && x.sets.length).map((x) => x.name)))];
  const growth = names.map((n) => {
    const ss = exSessions(n).filter((x) => !x.rec), inM = ss.filter((x) => { const t = new Date(x.date); return t >= from && t < to; });
    if (!inM.length) return null;
    const before = ss.filter((x) => new Date(x.date) < from), base = before.length ? before[before.length - 1] : inM.length > 1 ? inM[0] : null;
    if (!base) return null;
    const b = e1Of(base.sets), now = Math.max(...inM.filter((x) => x !== base).map((x) => e1Of(x.sets)));
    if (!(b > 0) || !isFinite(now)) return null;
    return { n, b, now, pct: (now - b) / b * 100 };
  }).filter(Boolean).sort((p, q) => q.pct - p.pct);
  return { ym, y, m, ws, planned, skipped, missed, sets, ton, recs, dur, feels, growth };
}
function renderMonth(q) {
  const ym = /^\d{4}-\d{2}$/.test(q) ? q : ymOf(new Date());
  const ms = monthStats(ym), [y, m] = [ms.y, ms.m];
  const prevYm = ymOf(new Date(y, m - 2, 1)), nextYm = ymOf(new Date(y, m, 1)), isCur = ym === ymOf(new Date());
  const avgDur = ms.dur.length ? ms.dur.reduce((a, b) => a + b, 0) / ms.dur.length : 0;
  const feelAvg = ms.feels.length ? ms.feels.reduce((a, b) => a + b, 0) / ms.feels.length : null;
  const disc = ms.planned ? Math.round(Math.min(ms.ws.filter((w) => !w.rec || w.recKind === 'back').length, ms.planned) / ms.planned * 100) : null;
  const up = ms.growth.filter((g) => g.pct > 0.5).slice(0, 3), down = ms.growth.filter((g) => g.pct < -0.5).slice(-2).reverse();
  const g = (o) => `<div class="row"><div class="th" style="${bg(photoOf(o.n))}"></div><div class="mid"><div class="t">${esc(o.n)}</div><div class="s">1ПМ ${fmtW(Math.round(o.b * 2) / 2)} → ${fmtW(Math.round(o.now * 2) / 2)} кг</div></div><div class="r"><div class="big" style="color:${o.pct >= 0 ? 'var(--good)' : 'var(--bad)'}">${o.pct >= 0 ? '+' : ''}${fmtW(Math.round(o.pct))}%</div></div></div>`;
  let verdict;
  if (!ms.ws.length) verdict = isCur ? 'Месяц только начался — первая тренировка задаст тон.' : 'В этом месяце тренировок не было.';
  else if (disc != null && disc >= 90 && up.length) verdict = 'Сильный месяц: почти без пропусков и сила растёт. Так и продолжай.';
  else if (up.length && !down.length) verdict = 'Хороший месяц — сила растёт. Чем меньше пропусков, тем быстрее рост.';
  else if (down.length && feelAvg != null && feelAvg < 3) verdict = 'Сила просела, и самочувствие было слабым. Подтяни сон — и подумай о разгрузочной неделе.';
  else if (down.length) verdict = 'Есть просадки. Проверь сон и питание; если застой держится — разгрузочная неделя.';
  else verdict = 'Стабильный месяц. Для роста добавляй вес, как только выполняешь цель повторов.';
  view(`<div class="wk-top"><button class="ic-btn" onclick="goBack('#/progress')">←</button><div class="mid"><div class="eyebrow">Итог месяца</div><div class="ttl">${MONTHS[m - 1]} ${y}</div></div></div>
  <div class="pad" style="padding-top:6px">
    <div class="btn-row"><button class="btn btn-ghost btn-sm" onclick="go('#/month?${prevYm}')">‹ ${MONTHS[new Date(y, m - 2, 1).getMonth()]}</button>${isCur ? '<span></span>' : `<button class="btn btn-ghost btn-sm" onclick="go('#/month?${nextYm}')">${MONTHS[new Date(y, m, 1).getMonth()]} ›</button>`}</div>
    <div class="gap14"></div><div class="note acc-b" style="font-size:15px">${verdict}</div>
    <div class="stat-row" style="margin-top:10px"><div class="stat"><div class="num">${ms.ws.length}</div><div class="lbl">Тренировок</div></div>
      <div class="stat"><div class="num">${disc == null ? '—' : disc + '%'}</div><div class="lbl">Дисциплина</div></div>
      <div class="stat"><div class="num" style="${ms.skipped + ms.missed ? 'color:var(--bad)' : ''}">${ms.skipped + ms.missed}</div><div class="lbl">Пропусков</div></div></div>
    <div class="stat-row"><div class="stat"><div class="num">${fmtW(Math.round(ms.ton / 100) / 10)}</div><div class="lbl">Тоннаж, т</div></div>
      <div class="stat"><div class="num acc">${ms.recs}</div><div class="lbl">Рекордов</div></div>
      <div class="stat"><div class="num">${avgDur ? Math.round(avgDur / 60) : '—'}</div><div class="lbl">Мин / трен.</div></div></div>
    ${feelAvg != null ? `<div class="note" style="margin-top:8px">Самочувствие в среднем <b>${fmtW(Math.round(feelAvg * 10) / 10)} из 5</b>${feelAvg < 3 ? ' — маловато. Сон 7–9 часов даёт больше, чем любая добавка.' : ''}</div>` : ''}
    ${up.length ? `<div class="lab">Сила выросла</div><div class="list">${up.map(g).join('')}</div>` : ''}
    ${down.length ? `<div class="lab">Просело</div><div class="list">${down.map(g).join('')}</div>` : ''}
    <div class="gap24"></div></div>`);
  if (!isCur) S.set('monthSeen', ym);
}
function monthBanner() {
  const now = new Date(); if (now.getDate() > 10) return '';
  const prev = ymOf(new Date(now.getFullYear(), now.getMonth() - 1, 1));
  if (S.get('monthSeen', '') >= prev) return '';
  if (!hist().some((w) => w.status === 'completed' && w.start.slice(0, 7) === prev)) return '';
  return `<button class="row" style="margin-top:10px;border-color:var(--accent)" onclick="go('#/month?${prev}')"><div class="mark">★</div><div class="mid"><div class="t">Итоги ${MONTHS_G[+prev.slice(5) - 1]} готовы</div><div class="s">Сила, рекорды, пропуски — посмотри, как прошёл месяц</div></div><div class="r faint">›</div></button>`;
}
function chartSvg(points, color = '#E3B341') {
  const W = 340, H = 170, L = 38, R = 10, T = 14, B = 26;
  if (!points.length) return '';
  const ys = points.map((p) => p.y); let lo = Math.min(...ys), hi = Math.max(...ys);
  if (lo === hi) { lo = Math.max(0, lo - 5); hi = hi + 5; }
  const padY = (hi - lo) * 0.12; lo = Math.max(0, lo - padY); hi += padY;
  const X = (i) => points.length === 1 ? (L + (W - L - R) / 2) : L + (i * (W - L - R)) / (points.length - 1);
  const Y = (v) => T + (H - T - B) * (1 - (v - lo) / (hi - lo));
  const grid = [0, 0.5, 1].map((f) => { const v = lo + (hi - lo) * f; return `<line x1="${L}" x2="${W - R}" y1="${Y(v)}" y2="${Y(v)}" stroke="#2A2D33"/><text x="${L - 6}" y="${Y(v) + 4}" fill="#666B74" font-size="10" text-anchor="end">${fmtW(Math.round(v * 10) / 10)}</text>`; }).join('');
  const path = points.map((p, i) => `${i ? 'L' : 'M'}${X(i).toFixed(1)},${Y(p.y).toFixed(1)}`).join(' ');
  const gid = 'g' + Math.random().toString(36).slice(2, 7);
  const area = `${path} L${X(points.length - 1).toFixed(1)},${H - B} L${X(0).toFixed(1)},${H - B} Z`;
  const step = Math.ceil(points.length / 6);
  const labels = points.map((p, i) => (i % step === 0 || i === points.length - 1) ? `<text x="${X(i)}" y="${H - 8}" fill="#666B74" font-size="10" text-anchor="middle">${p.x}</text>` : '').join('');
  const dots = points.map((p, i) => `<circle cx="${X(i)}" cy="${Y(p.y)}" r="3.5" fill="${color}"/>`).join('');
  return `<svg viewBox="0 0 ${W} ${H}"><defs><linearGradient id="${gid}" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="${color}" stop-opacity=".28"/><stop offset="1" stop-color="${color}" stop-opacity="0"/></linearGradient></defs>${grid}<path d="${area}" fill="url(#${gid})"/><path d="${path}" fill="none" stroke="${color}" stroke-width="2.2" stroke-linejoin="round"/>${dots}${labels}</svg>`;
}
function renderExHistory(name) {
  const ss = exSessions(name), info = exInfo(name) || {};
  const a = active();
  const back = a && a.cur != null && a.list[a.cur].name === name ? '#/w/ex' : '#/progress';
  const pts = ss.map((s) => ({ x: dShort(s.date), y: maxOf(s.sets) }));
  const one = ss.map((s) => ({ x: dShort(s.date), y: Math.round(e1Of(s.sets) * 10) / 10 }));
  const vol = ss.map((s) => ({ x: dShort(s.date), y: tonnage(s.sets) }));
  view(`<div class="wk-top"><button class="ic-btn" onclick="go('${back}')">←</button><div class="mid"><div class="eyebrow">${esc(info.muscle || '')}</div><div class="ttl">${esc(name)}</div></div></div>
  <div class="pad" style="padding-top:6px">
    ${info.note ? `<div class="note acc-b"><div class="eyebrow" style="margin-bottom:4px">Заметка</div>${esc(info.note).replace(/\n/g, '<br>')}</div><div class="gap8"></div>` : ''}
    ${ss.length ? `<div class="stat-row"><div class="stat"><div class="num acc">${fmtW(prOf(name))}</div><div class="lbl">Рекорд, кг</div></div>
      <div class="stat"><div class="num">${fmtW(Math.round(Math.max(...ss.map((s) => e1Of(s.sets))) * 2) / 2)}</div><div class="lbl">Лучший 1ПМ</div></div>
      <div class="stat"><div class="num">${ss.length}</div><div class="lbl">Тренировок</div></div></div>
    <div class="lab">Максимальный вес, кг</div><div class="chart">${chartSvg(pts)}</div>
    <div class="lab">Расчётный 1ПМ, кг <span style="text-transform:none;letter-spacing:0">(вес на 1 повтор)</span></div><div class="chart">${chartSvg(one, '#5BC27A')}</div>
    ${ss.length > 1 ? `<div class="lab">Объём (вес × повторы), кг</div><div class="chart">${chartSvg(vol, '#7AA2F7')}</div>` : ''}
    <div class="lab">Все подходы</div>
    <div class="list">${ss.slice().reverse().map((s) => `<div class="row"><div class="mid"><div class="t">${dFull(s.date)}</div><div class="s">${s.sets.map((x) => setStr(x)).join(' · ')}</div></div><div class="r"><div class="big">${fmtW(maxOf(s.sets))}</div><div class="s faint" style="font-size:10px">макс · 1ПМ ${fmtW(Math.round(e1Of(s.sets) * 2) / 2)}</div></div></div>`).join('')}</div>`
    : '<div class="empty">По этому упражнению пока нет записей</div>'}
    <div class="gap24"></div></div>`);
}
function renderWorkoutDetail(id) {
  const w = hist().find((x) => x.id === id); if (!w) return go('#/progress');
  view(`<div class="wk-top"><button class="ic-btn" onclick="goBack('#/progress')">←</button><div class="mid"><div class="eyebrow">${dFull(w.start)}</div><div class="ttl">${esc(w.type)}</div></div></div>
  <div class="pad" style="padding-top:6px">
    <div class="note">${w.rec ? `<span style="color:#7fd6cf">${w.recKind === 'back' ? '↺ Возвращение после перерыва' : 'Восстановительная тренировка'}</span><br>` : ''}Длительность <b>${w.end ? mmss((new Date(w.end) - new Date(w.start)) / 1000) : '—'}</b> · выполнено <b>${w.list.filter((x) => x.st === 'done').length} из ${w.list.length}</b>${w.imported ? ' · перенесено из Telegram-бота' : ''}${isSwap(w) ? `<br>Замена: по плану была «${esc(w.plan.name)}»` : ''}</div>
    <div class="faint" style="font-size:12px;margin:12px 2px 8px">Ошиблась цифра? Нажми ✎ справа от упражнения.</div><div class="list">${w.list.map((x, xi) => `<div class="hrow"><button class="row ${x.st === 'done' ? '' : 'skip'}" onclick="go('#/ex/${encodeURIComponent(x.name)}')"><div class="mark ${x.st === 'done' ? 'done' : 'skip'}">${x.st === 'done' ? IC_CHECK : '↷'}</div><div class="mid"><div class="t">${esc(x.name)}${x.extra ? EXTRA_TAG : ''}</div>
      <div class="s">${x.sets.length ? x.sets.map(setStr).join(' · ') : 'пропущено'}${x.from ? ' · вместо «' + esc(x.from) + '»' : ''}</div></div>${(w.records || []).includes(x.name) ? '<span class="chip2 acc">PR</span>' : ''}</button><button class="hedit" onclick="editHistEx('${w.id}',${xi})" aria-label="Исправить">✎</button></div>`).join('')}</div>
    <div class="gap24"></div>${w.rec ? `<button class="btn btn-dark btn-sm" onclick="toggleRec('${w.id}')">Снять отметку «${recName(w)}»</button>`
      : `<div class="btn-row"><button class="btn btn-dark btn-sm" onclick="toggleRec('${w.id}','back')">↺ Возвращение</button><button class="btn btn-dark btn-sm" onclick="toggleRec('${w.id}','light')">Восстановление</button></div>`}
    <div class="gap8"></div><button class="btn btn-danger btn-sm" onclick="delWorkout('${w.id}')">Удалить тренировку</button><div class="gap24"></div></div>`);
}
// ---------- правка подходов в завершённой тренировке ----------
let _he = null;
function editHistEx(wid, xi) {
  const w = hist().find((x) => x.id === wid); if (!w || !w.list[xi]) return;
  _he = { wid, xi, name: w.list[xi].name, sets: w.list[xi].sets.map((z) => ({ ...z })) };
  if (!_he.sets.length) _he.sets.push({ w: 0, r: 0 });
  heRender();
}
function heSync() { _he.sets.forEach((z, i) => { const a = $('#hw' + i), b = $('#hr' + i); if (a) z.w = a.value; if (b) z.r = b.value; }); }
function heRender() {
  modal(`<h2>${esc(_he.name)}</h2><div class="faint" style="font-size:13px">Исправь вес и повторы. Рекорды и графики пересчитаются сами.</div><div class="gap14"></div>
    ${_he.sets.map((z, i) => `<div class="eset"><span class="n">№${i + 1}</span><input id="hw${i}" type="text" inputmode="decimal" autocomplete="off" value="${esc(String(z.w))}"><span class="u">кг ×</span><input id="hr${i}" type="text" inputmode="numeric" autocomplete="off" value="${esc(String(z.r))}"><button onclick="heDel(${i})" aria-label="Удалить">×</button></div>`).join('')}
    <button class="btn btn-ghost btn-sm" style="margin-top:8px" onclick="heAdd()">+ подход</button>
    <div class="gap14"></div><button class="btn btn-primary" onclick="heSave()">Сохранить</button>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Отмена</button>`);
}
function heDel(i) { heSync(); _he.sets.splice(i, 1); heRender(); }
function heAdd() { heSync(); const l = _he.sets[_he.sets.length - 1] || { w: 0, r: 0 }; _he.sets.push({ w: l.w, r: l.r }); heRender(); }
async function heSave() {
  heSync();
  const sets = [];
  for (const z of _he.sets) {
    const w = num(z.w), r = Math.round(num(z.r));
    if (!(w >= 0) || !(r >= 0) || isNaN(w) || isNaN(r)) { toast('Проверь цифры'); return; }
    if (r > 0) sets.push({ w, r });
  }
  const he = _he;
  if (sets.some((z) => z.r > 60) && !(await ask('Точно так?', 'В одном подходе больше 60 повторов.', { ok: 'Да, сохранить', no: 'Исправлю' }))) return;
  if (_he !== he) return;
  const all = hist(), w = all.find((x) => x.id === _he.wid); if (!w || !w.list[_he.xi]) return;
  const x = w.list[_he.xi], old = x.sets;
  x.sets = sets.map((z, i) => ({ ...(old[i] || {}), w: z.w, r: z.r }));
  x.st = sets.length ? 'done' : 'skip';
  recalcRecords(all); S.set('workouts', all); closeModal(); toast('Исправлено'); route();
}
// рекорды тренировки = упражнения, где максимум веса превысил всё, что было раньше
function recalcRecords(all) {
  const best = {};
  all.slice().sort((a, b) => (a.start < b.start ? -1 : 1)).forEach((w) => {
    if (w.status && w.status !== 'completed') return;
    const recs = [];
    for (const x of w.list || []) {
      if (x.st !== 'done' || !x.sets.length) continue;
      const m = maxOf(x.sets), pr = best[x.name] || 0;
      if (pr > 0 && m > pr) recs.push(x.name);
      if (m > pr) best[x.name] = m;
    }
    w.records = recs;
  });
}
const recName = (w) => (w.recKind === 'back' ? 'возвращение после перерыва' : w.deload ? 'разгрузка' : 'восстановление');
function toggleRec(id, kind) {
  const all = hist(), w = all.find((x) => x.id === id); if (!w) return;
  if (w.rec) { w.rec = false; delete w.recKind; } else { w.rec = true; w.recKind = kind || 'light'; }
  S.set('workouts', all);
  toast(w.rec ? 'Записано: ' + recName(w) : 'Отметка снята'); route();
}
async function delWorkout(id) {
  if (!(await ask('Удалить тренировку?', 'Она пропадёт из истории. Это нельзя отменить.', { ok: 'Удалить', bad: true }))) return;
  S.set('workouts', hist().filter((w) => w.id !== id)); go('#/progress');
}

// ---------- ВЕС ТЕЛА И ЗАМЕРЫ ----------
const BODY_F = [['w', 'Вес', 'кг'], ['waist', 'Талия', 'см'], ['chest', 'Грудь', 'см'], ['arm', 'Бицепс', 'см'], ['hips', 'Бёдра', 'см']];
function renderBody() {
  const body = S.get('body', []).slice().sort((a, b) => (a.d < b.d ? -1 : 1));
  const last = body[body.length - 1] || {};
  const wpts = body.filter((b) => b.w).map((b) => ({ x: dShort(b.d), y: +b.w }));
  const today = isoDay();
  const cur = body.find((b) => b.d === today) || {};
  view(`<div class="wk-top"><button class="ic-btn" onclick="goBack('#/progress')">←</button><div class="mid"><div class="ttl">Вес тела и замеры</div></div></div>
  <div class="pad" style="padding-top:6px">
    <div class="field" style="margin-top:0"><label>Дата</label><input id="bD" type="date" value="${today}" onchange="fillBody(this.value)"></div>
    <div class="inputs" style="margin-top:4px">${BODY_F.map(([k, l, u]) => `<div class="field" style="margin-top:8px"><label>${l}, ${u}</label><input id="b_${k}" type="text" inputmode="decimal" value="${cur[k] ?? ''}" placeholder="${last[k] ? fmtW(last[k]) : ''}"></div>`).join('')}</div>
    <div class="gap14"></div><button class="btn btn-primary" onclick="saveBody()">Сохранить</button>
    ${wpts.length ? `<div class="lab">Вес тела, кг</div><div class="chart">${chartSvg(wpts, '#7AA2F7')}</div>` : ''}
    ${bodyPhotosHtml()}
    <div class="lab">История</div>
    <div class="list">${body.slice().reverse().map((b) => `<div class="row"><div class="mid"><div class="t">${dFull(b.d)}</div><div class="s">${BODY_F.filter(([k]) => b[k]).map(([k, l, u]) => `${l} ${fmtW(b[k])} ${u}`).join(' · ')}</div></div><button class="mini" onclick="delBody('${b.d}')">×</button></div>`).join('') || '<div class="empty">Пока нет записей. Взвешивайся утром натощак — так цифры честнее.</div>'}</div>
    <div class="gap24"></div></div>`);
}
function fillBody(d) {
  const b = S.get('body', []).find((x) => x.d === d) || {};
  BODY_F.forEach(([k]) => { $('#b_' + k).value = b[k] ?? ''; });
}
function saveBody() {
  const d = $('#bD').value || isoDay();
  const rec = { d };
  let any = false;
  BODY_F.forEach(([k]) => { const v = num($('#b_' + k).value); if (v > 0) { rec[k] = v; any = true; } });
  if (!any) { toast('Заполни хотя бы одно поле'); return; }
  const all = S.get('body', []).filter((x) => x.d !== d); all.push(rec); all.sort((a, b) => (a.d < b.d ? -1 : 1));
  S.set('body', all); toast('Сохранено'); renderBody();
}
async function delBody(d) { if (!(await ask('Удалить запись?', dFull(d), { ok: 'Удалить', bad: true }))) return; S.set('body', S.get('body', []).filter((x) => x.d !== d)); renderBody(); }

// ---------- УПРАЖНЕНИЯ И ТРЕНИРОВКИ ----------
function renderLib() {
  const ps = progs(), sc = sched();
  const all = lib().slice().sort((a, b) => a.name.localeCompare(b.name, 'ru'));
  const inProgs = (id) => ps.filter((p) => p.items.some((it) => it.id === id)).map((p) => p.name);
  view(`<div class="topbar"><div class="wordmark">УПРАЖНЕНИЯ</div></div>
  <div class="pad" style="padding-top:4px">
    <div class="lab" style="margin-top:8px">Тренировки · ${ps.length}</div>
    <div class="list">${ps.map((p) => { const ex = progEx(p); const days = sc.map((v, k) => (v === p.id ? DOW[k] : '')).filter(Boolean); return `<button class="row" onclick="go('#/prog/${p.id}')"><div class="th" style="${bg(ex[0] && ex[0].photo)}"></div><div class="mid"><div class="t">${esc(p.name)}</div><div class="s">${ex.length} упр.${p.items.some((i) => i.ss) ? ' · суперсеты' : ''}${days.length ? ' · ' + days.join(', ') : ''}</div></div><div class="r faint">›</div></button>`; }).join('')}</div>
    <div class="gap8"></div><div class="btn-row"><button class="btn btn-primary btn-sm" onclick="go('#/tpl')">📋 Готовые программы</button><button class="btn btn-dark btn-sm" onclick="go('#/gen')">🎲 Собрать микс</button></div>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="newProgram()">+ Новая тренировка с нуля</button>
    ${ps.length ? cycleLibRow() : ''}
    <div class="lab">Все упражнения · ${all.length}</div>
    <div class="btn-row"><button class="btn btn-primary btn-sm" onclick="go('#/db')">🔍 Из базы (${DB().length})</button><button class="btn btn-dark btn-sm" onclick="go('#/lib/new')">+ Своё</button></div><div class="gap8"></div>
    <div class="list">${all.map((e) => { const ip = inProgs(e.id); return `<button class="row" onclick="go('#/lib/${e.id}')"><div class="th" style="${bg(e.photo)}"></div>
      <div class="mid"><div class="t">${esc(e.name)}</div><div class="s">${esc(e.muscle)}${ip.length ? ' · ' + esc(ip.join(', ')) : ' · <span style="color:var(--bad)">не в тренировке</span>'}</div></div></button>`; }).join('')}</div>
    <div class="gap24"></div></div>`);
}
function newProgram() {
  modal(`<h2>Новая тренировка</h2><div class="field"><label>Название</label><input id="npName" placeholder="Например: Спина + бицепс"></div>
    <div class="gap14"></div><button class="btn btn-primary" onclick="createProgram()">Создать</button><div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Отмена</button>`);
  setTimeout(() => { const i = $('#npName'); if (i) i.focus(); }, 50);
}
function createProgram() {
  const name = ($('#npName').value || '').trim(); if (!name) { toast('Введи название'); return; }
  const ps = progs(); const p = { id: uid('p'), name, items: [] }; ps.push(p); S.set('programs', ps);
  closeModal(); go('#/prog/' + p.id);
}
function renderProgEdit(id) {
  const p = progById(id); if (!p) return go('#/lib');
  const ex = progEx(p);
  const rows = ex.map((e, k) => `<div class="pi">
    <div class="row"><div class="drag-h">≡</div><div class="th" style="${bg(e.photo)}" onclick="techModal(null,'${e.id}')"></div><div class="mid" onclick="go('#/lib/${e.id}')"><div class="t">${k + 1}. ${esc(e.name)}</div><div class="s">${esc(e.muscle)}</div></div>
      <button class="mini" onclick="progRemove('${id}',${k})">×</button></div>
    ${k < ex.length - 1 ? `<button class="ss-link ${e.ss ? 'on' : ''}" onclick="progSs('${id}',${k})">${e.ss ? '⛓ суперсет со следующим · разъединить' : '＋ суперсет со следующим'}</button>` : ''}</div>`).join('');
  const days = sched().map((v, k) => (v === id ? DOW[k] : '')).filter(Boolean);
  view(`<div class="wk-top"><button class="ic-btn" onclick="go('#/lib')">←</button><div class="mid"><div class="eyebrow">Тренировка</div><div class="ttl">${esc(p.name)}</div></div></div>
  <div class="pad" style="padding-top:4px">
    <div class="field" style="margin-top:0"><label>Название</label><input id="pName" value="${esc(p.name)}" onchange="progRename('${id}',this.value)"></div>
    <div class="faint" style="font-size:12px;margin-top:8px">${days.length ? 'В расписании: ' + days.join(', ') : 'Не стоит в расписании — назначь день в «Настройках»'}</div>
    <div class="lab">Упражнения · ${ex.length}</div>
    ${ex.length > 1 ? '<div class="faint" style="font-size:11px;margin:-4px 0 8px">Зажми ≡ и тащи, чтобы поменять порядок. Нажми на фото — техника.</div>' : ''}
    <div class="list prog-list" data-pid="${id}">${rows || '<div class="faint" style="font-size:13px">Пусто — добавь упражнения</div>'}</div>
    <div class="gap8"></div><button class="btn btn-dark btn-sm" onclick="progAddModal('${id}')">+ Добавить упражнение</button>
    <div class="gap14"></div><button class="btn btn-primary" onclick="startProgram('${id}')">Начать эту тренировку</button>
    <div class="gap24"></div><button class="btn btn-danger btn-sm" onclick="progDelete('${id}')">Удалить тренировку</button><div class="gap24"></div></div>`);
}
function progUpd(id, fn) {
  const ps = progs(), p = ps.find((x) => x.id === id); if (!p) return;
  p.items = p.items.filter((i) => exById(i.id));
  fn(p);
  if (p.items.length) p.items[p.items.length - 1].ss = false;
  S.set('programs', ps);
}
function progRename(id, v) { v = v.trim(); if (!v) return; progUpd(id, (p) => { p.name = v; }); scheduleReminders(); toast('Сохранено'); }
function progMove(id, k, d) { progUpd(id, (p) => { const j = k + d; if (j < 0 || j >= p.items.length) return; [p.items[k], p.items[j]] = [p.items[j], p.items[k]]; }); renderProgEdit(id); }
function progRemove(id, k) { progUpd(id, (p) => { p.items.splice(k, 1); }); renderProgEdit(id); }
function progSs(id, k) { progUpd(id, (p) => { p.items[k].ss = !p.items[k].ss; }); renderProgEdit(id); }
function progAddModal(id) {
  const p = progById(id); if (!p) return;
  const have = new Set(p.items.map((i) => i.id));
  const rest = lib().filter((e) => !have.has(e.id)).sort((a, b) => a.name.localeCompare(b.name, 'ru'));
  modal(`<h2>Добавить в «${esc(p.name)}»</h2><div class="list">
    ${rest.map((e) => `<button class="row" onclick="progAdd('${id}','${e.id}')"><div class="th" style="${bg(e.photo)}"></div><div class="mid"><div class="t">${esc(e.name)}</div><div class="s">${esc(e.muscle)}</div></div><div class="r acc" style="font-size:22px">＋</div></button>`).join('') || '<div class="faint">Все упражнения уже в этой тренировке</div>'}
    <button class="btn btn-primary btn-sm" onclick="closeModal();go('#/db?p=${id}')">🔍 Найти в базе (${DB().length})</button>
    <button class="btn btn-dark btn-sm" onclick="closeModal();go('#/lib/new?p=${id}')">Создать своё упражнение</button>
    <button class="btn btn-ghost btn-sm" onclick="closeModal()">Готово</button></div>`);
}
function progAdd(id, exId) { progUpd(id, (p) => { p.items.push({ id: exId, ss: false }); }); renderProgEdit(id); progAddModal(id); toast('Добавлено'); }
async function progDelete(id) {
  const p = progById(id); if (!p) return;
  if (!(await ask('Удалить тренировку?', `«${p.name}» уберётся из расписания. Упражнения и история останутся.`, { ok: 'Удалить', bad: true }))) return;
  S.set('programs', progs().filter((x) => x.id !== id));
  S.set('schedule', sched().map((v) => (v === id ? 'rest' : v)));
  scheduleReminders(); go('#/lib');
}

let _editPhoto = null;
function renderEdit(arg) {
  const [id, q] = arg.split('?');
  const isNew = id === 'new';
  const forProg = q && q.startsWith('p=') ? q.slice(2) : '';
  const e = isNew ? { name: '', muscle: '', desc: '', yt: '', photo: '', note: '', goal: '' } : exById(id);
  if (!e) return go('#/lib');
  _editPhoto = e.photo || '';
  const ps = progs();
  const member = (p) => (isNew ? p.id === forProg : p.items.some((i) => i.id === e.id));
  const back = forProg ? '#/prog/' + forProg : '#/lib';
  view(`<div class="wk-top"><button class="ic-btn" onclick="go('${back}')">←</button><div class="mid"><div class="ttl">${isNew ? 'Новое упражнение' : 'Редактирование'}</div></div></div>
  <div class="pad" style="padding-top:4px">
    <div class="photo-prev ${_editPhoto ? 'has' : ''}" id="phPrev" style="${bg(_editPhoto)}">${_editPhoto ? '' : 'Нет фото'}</div>
    <div class="gap8"></div><div class="btn-row"><button class="btn btn-dark btn-sm" onclick="pickPhoto()">${_editPhoto ? 'Заменить фото' : 'Добавить фото'}</button><button class="btn btn-ghost btn-sm" onclick="clearPhoto()">Без фото</button></div>
    <div class="field"><label>Название</label><input id="fName" value="${esc(e.name)}" placeholder="Например: Жим гантелей лёжа"></div>
    <div class="field"><label>Мышечная группа</label><input id="fMuscle" value="${esc(e.muscle)}" placeholder="Грудь, спина, бицепс…"></div>
    <div class="field"><label>В тренировках</label><div class="seg" id="fProgs">${ps.map((p) => `<button class="${member(p) ? 'on' : ''}" data-id="${p.id}" onclick="this.classList.toggle('on')">${esc(p.name)}</button>`).join('')}</div></div>
    <div class="field"><label>Цель повторов (для подсказки прибавки)</label><input id="fGoal" type="text" inputmode="numeric" value="${esc(e.goal || '')}" placeholder="По умолчанию ${settings().goal}"></div>
    <div class="field"><label>Отдых между подходами</label>${restSegHtml(e.rest || '', 'fRest')}</div>
    <div class="field"><label>Заметка</label><textarea id="fNote" placeholder="Сиденье на 4, хват узкий…">${esc(e.note || '')}</textarea></div>
    <div class="field"><label>Техника</label><textarea id="fDesc" placeholder="Как правильно выполнять">${esc(e.desc)}</textarea></div>
    <div class="field"><label>Ссылка на видео (необязательно)</label><input id="fYt" value="${esc(e.yt)}" placeholder="Пусто — поиск на YouTube по названию"></div>
    <div class="gap14"></div><button class="btn btn-primary" onclick="saveEx('${isNew ? '' : e.id}','${forProg}')">Сохранить</button>
    ${isNew ? '' : `<div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="go('#/ex/${encodeURIComponent(e.name)}')">История и графики</button><div class="gap8"></div><button class="btn btn-danger btn-sm" onclick="deleteEx('${e.id}')">Удалить упражнение</button>`}
    <div class="gap24"></div></div>`);
}
function pickPhoto() {
  const inp = document.createElement('input'); inp.type = 'file'; inp.accept = 'image/*';
  inp.onchange = () => {
    const f = inp.files && inp.files[0]; if (!f) return;
    const img = new Image(), url = URL.createObjectURL(f);
    img.onload = () => {
      const k = Math.min(1, 640 / Math.max(img.width, img.height));
      const c = document.createElement('canvas'); c.width = Math.round(img.width * k); c.height = Math.round(img.height * k);
      const g = c.getContext('2d'); g.fillStyle = '#fff'; g.fillRect(0, 0, c.width, c.height); g.drawImage(img, 0, 0, c.width, c.height);
      _editPhoto = c.toDataURL('image/jpeg', 0.8); URL.revokeObjectURL(url);
      const p = $('#phPrev'); p.style.backgroundImage = `url('${_editPhoto}')`; p.textContent = ''; p.classList.add('has');
    };
    img.onerror = () => tell('Не получилось открыть картинку');
    img.src = url;
  };
  inp.click();
}
function clearPhoto() { _editPhoto = ''; const p = $('#phPrev'); p.style.backgroundImage = ''; p.textContent = 'Нет фото'; p.classList.remove('has'); }
function saveEx(id, forProg) {
  const name = $('#fName').value.trim().replace(/\s+/g, ' ');
  if (!name) { toast('Введи название'); return; }
  const all = lib();
  if (all.some((x) => x.name.toLowerCase() === name.toLowerCase() && x.id !== id)) { tell('Такое название уже есть', 'Назови упражнение по-другому.'); return; }
  let e = id ? all.find((x) => x.id === id) : null;
  const oldName = e ? e.name : null;
  if (!e) { e = { id: uid('x') }; all.push(e); }
  const goal = Math.round(num($('#fGoal').value));
  if ((e.photo || '') !== (_editPhoto || '')) e.photo2 = '';
  Object.assign(e, { name, muscle: $('#fMuscle').value.trim(), desc: $('#fDesc').value.trim(), note: $('#fNote').value.trim(), yt: $('#fYt').value.trim(), photo: _editPhoto || '', goal: goal > 0 ? goal : '', rest: +(($('#fRest .on') || {}).dataset || {}).v || '' });
  S.set('lib', all);
  // членство в тренировках
  const want = new Set([...document.querySelectorAll('#fProgs button.on')].map((b) => b.dataset.id));
  const ps = progs();
  for (const p of ps) {
    const has = p.items.some((i) => i.id === e.id);
    if (want.has(p.id) && !has) p.items.push({ id: e.id, ss: false });
    if (!want.has(p.id) && has) p.items = p.items.filter((i) => i.id !== e.id);
    if (p.items.length) p.items[p.items.length - 1].ss = false;
  }
  S.set('programs', ps);
  // переименование — история остаётся привязанной к упражнению
  if (oldName && oldName !== name) {
    const ws = hist(); ws.forEach((w) => { w.list.forEach((x) => { if (x.name === oldName) x.name = name; }); w.records = (w.records || []).map((r) => (r === oldName ? name : r)); });
    S.set('workouts', ws);
    const a = active(); if (a) { a.list.forEach((x) => { if (x.name === oldName) x.name = name; }); saveActive(a); }
  }
  toast('Сохранено');
  go(forProg ? '#/prog/' + forProg : '#/lib');
}
async function deleteEx(id) {
  const e = exById(id); if (!e) return;
  if (!(await ask('Удалить упражнение?', `«${e.name}» уберётся из всех тренировок. История подходов сохранится.`, { ok: 'Удалить', bad: true }))) return;
  S.set('lib', lib().filter((x) => x.id !== id));
  const ps = progs(); ps.forEach((p) => { p.items = p.items.filter((i) => i.id !== id); if (p.items.length) p.items[p.items.length - 1].ss = false; }); S.set('programs', ps);
  go('#/lib');
}

// ---------- БАЗА УПРАЖНЕНИЙ (free-exercise-db, 876 шт.) ----------
const MUS_RU = { abdominals: 'Пресс', shoulders: 'Плечи', quadriceps: 'Квадрицепс', chest: 'Грудь', hamstrings: 'Бицепс бедра', triceps: 'Трицепс', biceps: 'Бицепс', lats: 'Широчайшие', 'middle back': 'Середина спины', calves: 'Икры', 'lower back': 'Поясница', forearms: 'Предплечья', glutes: 'Ягодицы', traps: 'Трапеции', adductors: 'Приводящие', neck: 'Шея', abductors: 'Отводящие' };
const EQ_RU = { barbell: 'Штанга', dumbbell: 'Гантели', cable: 'Блок / кроссовер', machine: 'Тренажёр', 'body only': 'Свой вес', kettlebells: 'Гири', bands: 'Резина', 'e-z curl bar': 'EZ-гриф', 'medicine ball': 'Медбол', 'exercise ball': 'Фитбол', 'foam roll': 'Ролик', other: 'Другое', none: 'Без инвентаря' };
const CAT_RU = { strength: 'Силовые', powerlifting: 'Пауэрлифтинг', 'olympic weightlifting': 'Тяжёлая атлетика', plyometrics: 'Плиометрика', strongman: 'Стронгмен', cardio: 'Кардио', stretching: 'Растяжка' };
const LV_RU = { beginner: 'Новичок', intermediate: 'Средний', expert: 'Продвинутый' };
const DB = () => window.EXDB || [];
const dbImg = (k, j = 0) => `img/db/${k}-${j}.jpg`;
const musRu = (arr) => (arr || []).map((m) => MUS_RU[m] || m).join(', ');
let _dbF = { q: '', m: '', eq: '', cat: 'strength', lim: 60, p: '' };
const norm = (s) => String(s || '').toLowerCase().replace(/ё/g, 'е');
function dbFilter() {
  const q = norm(_dbF.q).trim();
  return DB().filter((e) => (!_dbF.m || e.m.includes(_dbF.m)) && (!_dbF.eq || e.eq === _dbF.eq) && (!_dbF.cat || e.cat === _dbF.cat)
    && (!q || norm(e.ru).includes(q) || norm(e.n).includes(q)));
}
const inLibSrc = () => new Set(lib().map((e) => e.src).filter(Boolean));
function renderDb(q) {
  const p = (q || '').startsWith('p=') ? q.slice(2) : '';
  if (p !== _dbF.p) { _dbF.p = p; }
  const prog = p ? progById(p) : null;
  const back = prog ? '#/prog/' + p : '#/lib';
  const sel = (id, val, opts, all) => `<select id="${id}" onchange="dbSet('${id}',this.value)" style="flex:1;min-width:0;background:var(--card);border:1px solid var(--line);border-radius:9px;color:var(--ink);padding:10px 8px;font-size:13px"><option value="">${all}</option>${opts.map(([v, l]) => `<option value="${esc(v)}" ${v === val ? 'selected' : ''}>${esc(l)}</option>`).join('')}</select>`;
  view(`<div class="wk-top"><button class="ic-btn" onclick="go('${back}')">←</button><div class="mid"><div class="eyebrow">${prog ? 'Добавить в «' + esc(prog.name) + '»' : 'База упражнений'}</div><div class="ttl">${DB().length} упражнений</div></div></div>
  <div class="pad" style="padding-top:4px">
    <div class="field" style="margin-top:0"><input id="dbQ" type="search" placeholder="Поиск: жим, тяга, squat…" value="${esc(_dbF.q)}" oninput="dbSet('q',this.value)"></div>
    <div style="display:flex;gap:6px;margin-top:8px">
      ${sel('m', _dbF.m, Object.entries(MUS_RU).sort((a, b) => a[1].localeCompare(b[1], 'ru')), 'Все мышцы')}
      ${sel('eq', _dbF.eq, Object.entries(EQ_RU), 'Любой инвентарь')}
    </div>
    <div class="seg" style="margin-top:8px">${[['strength', 'Силовые'], ['powerlifting', 'Пауэрлифтинг'], ['stretching', 'Растяжка'], ['', 'Все']].map(([v, l]) => `<button class="${_dbF.cat === v ? 'on' : ''}" onclick="dbSet('cat','${v}')">${l}</button>`).join('')}</div>
    <div id="dbList"></div>
    <div class="gap24"></div></div>`);
  dbList();
}
let _dbT = null;
function dbSet(k, v) {
  _dbF[k] = v; _dbF.lim = 60;
  if (k === 'q') { clearTimeout(_dbT); _dbT = setTimeout(dbList, 150); return; }
  if (k === 'cat') document.querySelectorAll('.seg button').forEach((b) => b.classList.toggle('on', b.getAttribute('onclick') === `dbSet('cat','${v}')`));
  dbList();
}
function dbList() {
  const el = $('#dbList'); if (!el) return;
  const res = dbFilter(), have = inLibSrc();
  const rows = res.slice(0, _dbF.lim).map((e) => `<button class="row" onclick="go('#/db/${e.k}${_dbF.p ? '?p=' + _dbF.p : ''}')"><div class="th" style="background-color:#fff;${bg(dbImg(e.k))}"></div>
    <div class="mid"><div class="t">${esc(e.ru)}</div><div class="s">${esc(musRu(e.m))} · ${esc(EQ_RU[e.eq] || e.eq)}</div></div>${have.has(e.id) ? '<div class="r acc">✓</div>' : ''}</button>`).join('');
  el.innerHTML = `<div class="lab">Найдено: ${res.length}</div><div class="list">${rows || '<div class="empty">Ничего не найдено. Попробуй другое слово или «Все»</div>'}</div>
    ${res.length > _dbF.lim ? `<div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="_dbF.lim+=80;dbList()">Показать ещё (${res.length - _dbF.lim})</button>` : ''}`;
}
function renderDbItem(arg) {
  const [ks, q] = String(arg).split('?');
  const p = q && q.startsWith('p=') ? q.slice(2) : '';
  const e = DB()[+ks]; if (!e) return go('#/db');
  const have = lib().find((x) => x.src === e.id);
  const yt = 'https://www.youtube.com/results?search_query=' + encodeURIComponent(e.ru + ' техника');
  view(`<div class="wk-top"><button class="ic-btn" onclick="go('#/db${p ? '?p=' + p : ''}')">←</button><div class="mid"><div class="eyebrow">${esc(CAT_RU[e.cat] || e.cat || '')}</div><div class="ttl">${esc(e.ru)}</div></div></div>
  <div class="ex-hero" style="${bg(dbImg(e.k, 0))}" onclick="techModal(${e.k})"><span class="play-b">▶ Техника</span>${e.im > 1 ? `<div class="f2" style="${bg(dbImg(e.k, 1))}"></div>` : ''}<span class="chip">${esc(musRu(e.m))}</span></div>
  <div class="pad">
    <div class="faint" style="font-size:12px">${esc(e.n)}</div>
    <div class="chips" style="margin-top:10px">${e.m.map((m) => `<span class="chip2 acc">${esc(MUS_RU[m] || m)}</span>`).join('')}${e.s.map((m) => `<span class="chip2">${esc(MUS_RU[m] || m)}</span>`).join('')}</div>
    <div class="chips"><span class="chip2">${esc(EQ_RU[e.eq] || e.eq)}</span>${e.lv ? `<span class="chip2">${LV_RU[e.lv] || e.lv}</span>` : ''}${e.mech ? `<span class="chip2">${e.mech === 'compound' ? 'Базовое' : 'Изолирующее'}</span>` : ''}</div>
    <div class="gap14"></div>
    ${have ? `<div class="note good-b">Уже в твоих упражнениях как «${esc(have.name)}»</div><div class="gap8"></div><button class="btn btn-dark" onclick="go('#/lib/${have.id}')">Открыть</button>`
      : `<button class="btn btn-primary" onclick="dbAddModal(${e.k},'${p}')">Добавить в мои упражнения</button>`}
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="openUrl('${esc(yt).replace(/'/g, '%27')}')">▶ Видео техники на YouTube</button>
    <div class="lab">Техника (на английском)</div>
    <div class="note"><ol style="margin:0;padding-left:18px;line-height:1.55">${e.i.map((s) => `<li>${esc(s)}</li>`).join('')}</ol></div>
    <div class="gap24"></div></div>`);
}
function dbAddModal(k, p) {
  const e = DB()[k]; if (!e) return;
  modal(`<h2>Добавить упражнение</h2>
    <div class="field"><label>Название</label><input id="daName" value="${esc(e.ru)}"></div>
    <div class="field"><label>В тренировки (можно несколько или ни одной)</label><div class="seg" id="daProgs">${progs().map((pr) => `<button class="${pr.id === p ? 'on' : ''}" data-id="${pr.id}" onclick="this.classList.toggle('on')">${esc(pr.name)}</button>`).join('')}</div></div>
    <div class="gap14"></div><button class="btn btn-primary" onclick="dbAdd(${k},'${p}')">Добавить</button>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Отмена</button>`);
}
function dbAdd(k, p) {
  const e = DB()[k]; if (!e) return;
  const name = $('#daName').value.trim().replace(/\s+/g, ' ');
  if (!name) { toast('Введи название'); return; }
  const all = lib();
  if (all.some((x) => x.name.toLowerCase() === name.toLowerCase())) { tell('Такое название уже есть', 'Назови упражнение по-другому.'); return; }
  const ex = { id: uid('x'), name, muscle: musRu(e.m), desc: e.i.join('\n'), yt: '', photo: dbImg(e.k, 0), photo2: e.im > 1 ? dbImg(e.k, 1) : '', src: e.id, note: '', goal: '' };
  all.push(ex); S.set('lib', all);
  const want = new Set([...document.querySelectorAll('#daProgs button.on')].map((b) => b.dataset.id));
  const ps = progs(); ps.forEach((pr) => { if (want.has(pr.id)) { pr.items.push({ id: ex.id, ss: false }); } }); S.set('programs', ps);
  closeModal();
  toast(want.size ? `Добавлено в: ${ps.filter((pr) => want.has(pr.id)).map((pr) => pr.name).join(', ')}` : 'Добавлено в упражнения');
  if (p) go('#/prog/' + p); else renderDbItem(String(k));
}

// ---------- ВЕРСИЯ И ОБНОВЛЕНИЯ (GitHub Releases) ----------
const APP_VERSION = '1.26';
const UPDATE_REPO = 'BaxmypkaVlad/iron-app';
const CHANGELOG = {
  '1.26': ['Конец отдыха сигналит только одно устройство: часы на руке — вибрируют часы, а телефон молчит. Часов нет, они сняты или не на связи — вибрирует телефон'],
  '1.25': ['Оценка подхода прямо на часах: «легко», «норм» или «предел» во время отдыха. Подсказка веса учитывает её так же, как на телефоне'],
  '1.24': ['Тренировка на часах Pixel Watch: начал на телефоне — продолжаешь на часах. Упражнение, вес и повторы, «Готово», отдых с вибрацией и «Продолжить» прямо на запястье', 'Подходы с часов сами появляются в телефоне, даже если он был заблокирован или далеко', 'Приложение для часов ставится отдельно: «Настройки → Часы»'],
  '1.23': ['ИИ-тренер: приложение само отправляет отчёт за неделю в твой закрытый репозиторий, а в понедельник приходят советы: на что сделать упор, что изменить и что добавить', 'Когда советы готовы, они видны на главной, а в понедельник в 10:00 приходит уведомление', 'Подключается один раз: «Настройки» → «ИИ-тренер»'],
  '1.22': ['Программа месяца: каждые 30 дней приложение предложит собрать новую комбинацию. Основные упражнения остаются, вспомогательные меняются на похожие', 'Собираешь вместе с приложением: отвечаешь, как прошёл месяц и на что сделать упор, и можешь поменять или вернуть любое упражнение', 'Задача на месяц на выбор: число тренировок, рекорды или вес в основном упражнении, прогресс виден на главной', 'После тренировки можно оценить новое упражнение 👍 или 👎. Если не понравилось, сразу предложу замену', 'Прошлую программу можно вернуть одной кнопкой'],
  '1.21': ['«Назад» из упражнения возвращает на то же место списка, а не в начало. Так же в базе, прогрессе и календаре', 'Дополнительные упражнения: кнопка «＋ Добавить упражнение» прямо во время тренировки — из своих, из базы или новое', 'На следующей такой же тренировке приложение спросит, повторить ли то, что ты добавлял в прошлый раз', 'В календаре день с добавленным отмечен «+1», по нажатию видно, какие упражнения и подходы'],
  '1.20.1': ['Кнопка «Назад» на телефоне с экранов «Цели», «Достижения», «Итог месяца», «Готовые программы» и «Собери микс» возвращает на предыдущий экран, а не на главную'],
  '1.20': ['Цели: «жим 100 кг к марту» или вес тела — полоска прогресса и прогноз даты по твоему темпу («Прогресс» → «Цели»)', 'Достижения и серии недель без пропусков — 27 наград, новые показываются в итогах тренировки', 'Свой отдых для каждого упражнения: на тренировке «отдых … ✎» над подходами', 'Разминочные подходы: лесенка 40–60–80% к рабочему весу с раскладкой блинов', 'График по неделям на «Прогрессе»: тоннаж, рост силы и число тренировок', 'Фото прогресса тела рядом с замерами и сравнение «было / стало»', 'Настройки разбиты на группы, главная компактнее, кнопки больше не обрезаются, названия без капса'],
  '1.19': ['Готовые программы: фулбади, верх/низ, тяни-толкай-ноги, сила, дома с гантелями — в одно касание вместе с расписанием', '«Собери микс»: выбираешь мышцы, инвентарь и время — приложение подбирает тренировку, менее нагруженные мышцы первыми', 'Экран техники: плавная анимация движения, пауза и скорость, схема работающих мышц, видео. Нажми на картинку упражнения', 'Свайп влево/вправо на тренировке — соседнее упражнение, свайп подхода влево — удалить', 'Кнопка «↻» повторяет прошлый подход в одно касание', 'Порядок упражнений в тренировке — перетаскиванием за ≡', 'Лёгкая вибрация на нажатия (выключается в настройках)'],
  '1.18.1': ['Самочувствие: выбор цифр сна и энергии больше не мерцает — окно не перерисовывается целиком'],
  '1.18': ['Оценка подхода: «легко / норм / на пределе» — подсказка веса учитывает, насколько было тяжело', 'Застой: если 3 тренировки нет роста, приложение предложит сменить схему или упражнение', 'Разгрузочная неделя: после 6 недель нагрузки или застоя — неделя на ~85% веса', 'Самочувствие перед тренировкой: сон и энергия; если всё плохо — облегчённый вариант', 'Нагрузка по мышцам за неделю и итог месяца — во вкладке «Прогресс»'],
  '1.17': ['Подходы можно исправить и в завершённой тренировке: «Прогресс» → тренировка → ✎ у упражнения', 'Рекорды и графики пересчитываются после правки', '1ПМ больше не раздувается: подходы больше 12 повторов считаются как 12 (формула на многоповторке врёт)'],
  '1.16.1': ['Клавиатура больше не наплывает на вес и повторы: поле само встаёт по центру, таймер и меню прячутся, пока печатаешь', 'При нажатии на поле число сразу выделяется — новое просто вбиваешь поверх', 'Кнопка «Далее» на клавиатуре переходит с веса на повторы, «Готово» закрывает клавиатуру', 'Перед скачиванием обновления приложение перепроверяет, какая версия последняя'],
  '1.16': ['Удалил подход по ошибке — внизу 5 секунд висит «Вернуть»', 'Нажми на записанный подход, чтобы исправить вес или повторы', 'Зажми − или + — значение крутится быстро', 'Экран не гаснет только во время тренировки, в остальное время экономит батарею', 'Журнал ошибок: «Настройки → Журнал ошибок → Скопировать отчёт для Claude»'],
  '1.15.1': ['Обновление скачивается через браузер: автоустановку блокировала защита Google Play, вернул надёжный способ', 'Полоса загрузки внутри приложения убрана вместе с автоустановкой'],
  '1.14': ['Проверка обновлений: «Настройки → Версия и обновления»', 'Окно «Что нового» после обновления', 'Автопроверка раз в день, если есть интернет'],
  '1.13.2': ['Настройки и экран упражнения больше не прыгают наверх при переключении'],
  '1.13.1': ['Пресс: одно упражнение за тренировку, 15 вариаций по кругу'],
  '1.13': ['«Не забудь про пресс» в конце тренировки, серия с прессом'],
  '1.12': ['Отметки «Возвращение после перерыва» и «Восстановительная»'],
  '1.11': ['Всегда возвращает к начатому, но не доделанному упражнению'],
  '1.10': ['Замена упражнения прямо во время тренировки'],
};
const verNum = (v) => String(v || '').replace(/^v/i, '').split('.').map((x) => parseInt(x, 10) || 0);
function verCmp(a, b) { const x = verNum(a), y = verNum(b); for (let i = 0; i < Math.max(x.length, y.length); i++) { const d = (x[i] || 0) - (y[i] || 0); if (d) return d; } return 0; }
const updState = () => S.get('upd', { last: 0, avail: null });
function notesHtml(text) {
  const lines = String(text || '').split(/\r?\n/).map((l) => l.trim()).filter(Boolean);
  const items = lines.map((l) => l.replace(/^[-*•]\s*/, '')).filter((l) => !/^#/.test(l));
  return items.length ? `<ul class="plain">${items.map((l) => `<li>${esc(l)}</li>`).join('')}</ul>` : '<div class="faint">Без описания</div>';
}
async function checkUpdate(manual) {
  if (manual) toast('Проверяю обновления…');
  try {
    // основной канал: version.json в ветке dist (там же лежит IRON.apk); запасной — GitHub Releases
    const st = { last: Date.now(), avail: null };
    let info = null;
    try {
      const r = await fetch(`https://raw.githubusercontent.com/${UPDATE_REPO}/dist/version.json?t=${Date.now()}`, { cache: 'no-store' });
      if (r.ok) { const j = await r.json(); info = { ver: String(j.ver || ''), notes: Array.isArray(j.notes) ? j.notes.map((x) => '- ' + x).join('\n') : (j.notes || ''), url: j.url || `https://github.com/${UPDATE_REPO}/raw/dist/IRON.apk`, size: j.size || 0 }; }
    } catch {}
    if (!info) {
      const r = await fetch(`https://api.github.com/repos/${UPDATE_REPO}/releases/latest`, { cache: 'no-store', headers: { Accept: 'application/vnd.github+json' } });
      if (r.ok) {
        const j = await r.json(); const apk = (j.assets || []).find((x) => /\.apk$/i.test(x.name));
        if (apk) info = { ver: String(j.tag_name || '').replace(/^v/i, ''), notes: j.body || '', url: apk.browser_download_url, size: apk.size };
      } else if (r.status !== 404) throw new Error('GitHub ответил ' + r.status);
    }
    if (info && info.ver && verCmp(info.ver, APP_VERSION) > 0) st.avail = info;
    S.set('upd', st);
    if (st.avail) { if (manual) updateModal(); else if ((location.hash || '#/') === '#/') renderHome(); }
    else if (manual) tell('Обновлений нет', `У тебя последняя версия — ${APP_VERSION}.`);
    if ((location.hash || '') === '#/settings') renderSettings();
  } catch (e) {
    if (manual) tell('Не удалось проверить обновление', e.message || 'Похоже, нет интернета.');
  }
}
function updateModal() {
  const u = updState().avail; if (!u) return;
  modal(`<h2>Доступна версия ${esc(u.ver)}</h2>
    <div class="faint" style="font-size:13px">Сейчас установлена ${APP_VERSION}${u.size ? ' · размер ' + Math.round(u.size / 1e6) + ' МБ' : ''}</div>
    <div class="lab">Что нового</div><div class="note">${notesHtml(u.notes)}</div>
    <div class="gap14"></div><button class="btn btn-primary" onclick="installUpdate()">Скачать и установить</button>
    <div class="faint" style="font-size:12px;margin:8px 2px 0">Файл скачается через браузер. Когда загрузка закончится, нажми на уведомление «Открыть» и затем «Обновить». Если Google покажет предупреждение — это из-за того, что приложение не из Маркета: выбери «Всё равно установить». Все данные сохранятся.</div>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Позже</button>`);
}
async function installUpdate() {
  // перед скачиванием перепроверяем, какая версия последняя (чтобы не тянуть устаревшую ссылку)
  toast('Проверяю последнюю версию…');
  try { await checkUpdate(false); } catch {}
  const u = updState().avail;
  if (!u) { closeModal(); tell('Обновлений нет', `У тебя уже последняя версия — ${APP_VERSION}.`); return; }
  // страховка: свежая копия данных в «Загрузки/IRON» перед обновлением
  if (window.Android && Android.saveFileB64) { try { saveFile(`IRON-перед-обновлением-${isoDay()}.json`, 'application/json', backupData(), true); } catch {} }
  openUrl(u.url); closeModal();
  toast(`Скачиваю ${u.ver} — смотри уведомление`);
}
function whatsNew() {
  const prev = S.get('lastVer', null);
  if (prev === APP_VERSION) return;
  S.set('lastVer', APP_VERSION);
  const st = updState(); if (st.avail && verCmp(st.avail.ver, APP_VERSION) <= 0) S.set('upd', { ...st, avail: null, dl: null });
  if (!prev) return; // первая установка — без окна
  const vers = Object.keys(CHANGELOG).filter((v) => verCmp(v, prev) > 0 && verCmp(v, APP_VERSION) <= 0).sort((a, b) => verCmp(b, a));
  if (!vers.length) return;
  setTimeout(() => modal(`<h2>Что нового в ${APP_VERSION}</h2>${vers.map((v) => `<div class="lab">Версия ${v}</div><ul class="plain">${CHANGELOG[v].map((l) => `<li>${esc(l)}</li>`).join('')}</ul>`).join('')}
    <div class="gap14"></div><button class="btn btn-primary" onclick="closeModal()">Отлично</button>`), 600);
}
function autoCheckUpdate() {
  if (settings().autoUpd === false) return;
  if (Date.now() - (updState().last || 0) < 20 * 3600e3) return;
  setTimeout(() => checkUpdate(false), 2500);
}

// ---------- НАСТРОЙКИ ----------
function setGrp(id) { const o = S.get('setOpen', {}); o[id] = !o[id]; S.set('setOpen', o); renderSettings(); }
function renderSettings() {
  const sc = sched(), st = settings(), ps = progs(), open = S.get('setOpen', {});
  const opts = [...ps.map((p) => [p.id, p.name]), ['rest', 'Отдых'], ['analysis', 'Анализ']];
  const seg = (key, vals, fmt) => `<div class="seg">${vals.map((v) => `<button class="${st[key] === v ? 'on' : ''}" onclick='setSetting("${key}",${JSON.stringify(v)})'>${fmt ? fmt(v) : v}</button>`).join('')}</div>`;
  const grp = (id, ic, title, sub, body) => `<div class="sgrp ${open[id] ? 'open' : ''}"><button class="sgrp-h" onclick="setGrp('${id}')"><span class="ic">${ic}</span><span class="mid"><span class="t">${title}</span><span class="s">${sub}</span></span><span class="chev">›</span></button>${open[id] ? `<div class="sgrp-b">${body}</div>` : ''}</div>`;
  let used = 0; try { for (let i = 0; i < localStorage.length; i++) { const k = localStorage.key(i); used += k.length + (localStorage.getItem(k) || '').length; } } catch {}
  const restF = (v) => (v < 120 ? v + ' с' : String(v / 60).replace('.', ',') + ' мин');
  const schedSub = DOW.map((d, i) => sc[i] === 'rest' || sc[i] === 'analysis' ? '' : d).filter(Boolean).join(', ') || 'нет тренировок';
  const upd = updState();
  view(`<div class="topbar"><div class="wordmark">НАСТРОЙКИ</div></div>
  <div class="pad" style="padding-top:4px">
    ${coachSettingsRow()}
    ${watchSettingsRow()}
    ${grp('sched', '▦', 'Расписание и напоминания', `Тренировки: ${schedSub}${st.remind ? ' · напоминание в ' + esc(st.remindTime) : ''}`, `
      ${DOW.map((d, i) => `<div class="sched-row"><span class="d">${d}</span><select onchange="setSched(${i},this.value)">${opts.map(([v, l]) => `<option value="${v}" ${v === sc[i] ? 'selected' : ''}>${esc(l)}</option>`).join('')}</select></div>`).join('')}
      <div class="lab">Напоминание в дни тренировок</div>
      ${seg('remind', [true, false], (v) => (v ? 'Включено' : 'Выключено'))}
      ${st.remind ? `<div class="field"><label>Время напоминания</label><input type="time" value="${esc(st.remindTime)}" onchange="setSetting('remindTime',this.value)"></div>` : ''}
      ${NATIVE() ? '' : '<div class="faint" style="font-size:12px;margin-top:6px">Напоминания работают только в приложении на телефоне.</div>'}
      ${NATIVE() ? `<div class="lab">Уведомления</div><div id="notifBox">${notifBoxHtml()}</div>` : ''}`)}
    ${grp('train', '⏱', 'Тренировка', `${st.sets} подхода · цель ${st.goal} повт. · шаг ${fmtW(st.step)} кг · отдых ${restF(st.rest)}`, `
      <div class="lab" style="margin-top:4px">Таймер отдыха между подходами</div>${seg('rest', [60, 90, 120, 150, 180, 240], restF)}
      <div class="faint" style="font-size:12px;margin-top:6px">Это значение по умолчанию. Для отдельного упражнения отдых меняется прямо на тренировке: «отдых … ✎» над подходами.</div>
      <div class="lab">Подходов в упражнении</div>${seg('sets', [2, 3, 4, 5])}
      <div class="lab">Цель повторов (подсказка прибавки веса)</div>${seg('goal', [6, 8, 10, 12, 15])}
      <div class="lab">Шаг веса (кнопки − / + и прибавка)</div>${seg('step', [1, 1.25, 2.5, 5], (v) => fmtW(v) + ' кг')}
      <div class="lab">Разминка перед тренировкой</div>${seg('warmup', [true, false], (v) => (v ? 'Обязательна' : 'Не спрашивать'))}
      <div class="lab">Разминочные подходы к рабочему весу</div>${seg('warmSets', [true, false], (v) => (v ? 'Подсказывать' : 'Не показывать'))}
      <div class="lab">Пресс в конце тренировки</div>${seg('abs', [true, false], (v) => (v ? 'Напоминать' : 'Не напоминать'))}
      <div class="lab">Самочувствие перед тренировкой</div>${seg('feel', [true, false], (v) => (v ? 'Спрашивать' : 'Не спрашивать'))}
      <div class="lab">Советовать разгрузочную неделю</div>${seg('deloadTip', [true, false], (v) => (v ? 'Да' : 'Нет'))}
      <div class="lab">Мотивация после тренировки</div>${seg('motiv', [true, false], (v) => (v ? 'Показывать' : 'Не показывать'))}`)}
    ${grp('vibe', '〰', 'Вибрация', `Конец отдыха: ${st.vibe === 'long' ? 'длинная' : 'короткая'} · отклик ${st.haptic === false ? 'выкл' : 'вкл'}`, `
      <div class="lab" style="margin-top:4px">Вибрация в конце отдыха</div>${seg('vibe', ['short', 'long'], (v) => (v === 'short' ? 'Короткая' : 'Длинная (если в кармане)'))}
      <div class="faint" style="font-size:12px;margin-top:6px">Если экран погашен — придёт уведомление с вибрацией, а пока идёт отдых, на заблокированном экране виден обратный отсчёт.</div>
      <div class="lab">Отклик вибрацией на нажатия</div>${seg('haptic', [true, false], (v) => (v ? 'Включён' : 'Выключен'))}`)}
    ${window.Motion ? grp('motion', '✦', 'Анимация', st.motion === 'off' ? 'Выключена' : 'Плавные переходы', `
      <div class="lab" style="margin-top:4px">Переходы и эффекты</div>${seg('motion', ['full', 'off'], (v) => (v === 'full' ? 'Включены' : 'Выключены'))}`) : ''}
    ${grp('data', '⛁', 'Данные и копии', `Занято ≈ ${Math.round(used / 1024)} КБ · последняя копия: ${st.lastAuto ? new Date(st.lastAuto).toLocaleDateString('ru-RU', { day: 'numeric', month: 'short' }) : 'не было'}`, `
      <div class="note" style="margin-top:4px">Все тренировки и веса хранятся на этом телефоне, интернет не нужен. Если подключён ИИ-тренер, отчёт за неделю уходит в твой закрытый репозиторий. При удалении приложения данные стираются — копии в «Загрузки/IRON» спасают.</div>
      <div class="lab">Автокопия в «Загрузки/IRON»</div>${seg('autoBackup', ['each', 'week', 'off'], (v) => ({ each: 'После каждой тренировки', week: 'Раз в неделю', off: 'Выключена' })[v])}
      <div class="faint" style="font-size:12px;margin-top:6px">Последняя копия: ${st.lastAuto ? new Date(st.lastAuto).toLocaleString('ru-RU', { day: 'numeric', month: 'long', hour: '2-digit', minute: '2-digit' }) : 'ещё не было'}</div>
      <div class="gap14"></div><button class="btn btn-dark" onclick="exportCSV()">Экспорт журнала в Excel</button>
      <div class="gap8"></div><button class="btn btn-dark" onclick="backupExport()">Резервная копия сейчас</button>
      <div class="gap8"></div><button class="btn btn-ghost" onclick="backupImport()">Восстановить из копии</button>
      <div class="gap8"></div><button class="btn btn-danger btn-sm" onclick="resetAll()">Стереть всю историю</button>`)}
    ${grp('upd', '⬆', 'Версия и обновления', `Версия ${APP_VERSION}${upd.avail ? ` · <b class="acc">доступна ${esc(upd.avail.ver)}</b>` : ''}`, `
      <div class="note" style="margin-top:4px">Установлена версия <b>${APP_VERSION}</b>${upd.last ? `<br><span class="faint">Проверено: ${new Date(upd.last).toLocaleString('ru-RU', { day: 'numeric', month: 'long', hour: '2-digit', minute: '2-digit' })}</span>` : ''}
        ${upd.avail ? `<br><b class="acc">Доступна версия ${esc(upd.avail.ver)}</b>` : ''}</div>
      <div class="gap8"></div>${upd.avail ? `<button class="btn btn-primary" onclick="updateModal()">Обновить до ${esc(upd.avail.ver)}</button>` : `<button class="btn btn-dark" onclick="checkUpdate(true)">Проверить обновление</button>`}
      <div class="gap8"></div>${seg('autoUpd', [true, false], (v) => (v ? 'Проверять раз в день' : 'Только вручную'))}
      <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="showChangelog()">Что нового в этой версии</button>`)}
    ${grp('err', '⚠', 'Журнал ошибок', S.get('errlog', []).length ? `Записей: ${S.get('errlog', []).length}` : 'Ошибок не было', errBoxHtml())}
    <div class="gap24"></div><div class="faint center" style="font-size:11px">IRON ${APP_VERSION} · по мотивам fitness_bot</div><div class="gap24"></div>
  </div>`);
}
function errBoxHtml() {
  const L = S.get('errlog', []);
  if (!L.length) return '<div class="note">Ошибок не было. Если что-то сломается, приложение запишет это сюда.</div>';
  const last = L[L.length - 1];
  return `<div class="note">Записано ошибок: <b>${L.length}</b> · последняя ${new Date(last.t).toLocaleString('ru-RU', { day: 'numeric', month: 'long', hour: '2-digit', minute: '2-digit' })}<br><span class="faint" style="font-size:12px">${esc(last.m)}</span></div>
    <div class="gap8"></div><button class="btn btn-dark" onclick="copyErrLog()">Скопировать отчёт для Claude</button>
    <div class="gap8"></div><div class="btn-row"><button class="btn btn-ghost btn-sm" onclick="showErrLog()">Показать</button><button class="btn btn-ghost btn-sm" onclick="clearErrLog()">Очистить</button></div>`;
}
function errLogText() {
  const L = S.get('errlog', []);
  return [`IRON ${APP_VERSION} · отчёт об ошибках · ${new Date().toLocaleString('ru-RU')}`, navigator.userAgent, '']
    .concat(L.map((e, i) => `#${i + 1} ${new Date(e.t).toLocaleString('ru-RU')} · v${e.v} · экран ${e.h}${e.n > 1 ? ' · ×' + e.n : ''}\n${e.m}${e.s ? '\n  ' + e.s : ''}`)).join('\n');
}
function copyErrLog() {
  const t = errLogText();
  const fallback = () => {
    const ta = document.createElement('textarea'); ta.value = t; ta.style.position = 'fixed'; ta.style.opacity = '0'; document.body.appendChild(ta); ta.select();
    let ok = false; try { ok = document.execCommand('copy'); } catch {} ta.remove();
    if (ok) toast('Отчёт скопирован — вставь его в чат'); else { saveFile(`IRON-ошибки-${isoDay()}.txt`, 'text/plain', t); }
  };
  if (navigator.clipboard && navigator.clipboard.writeText) navigator.clipboard.writeText(t).then(() => toast('Отчёт скопирован — вставь его в чат'), fallback); else fallback();
}
function showErrLog() {
  const L = S.get('errlog', []).slice(-10).reverse();
  modal(`<h2>Журнал ошибок</h2><div class="faint" style="font-size:12px">Последние ${L.length}</div>
    ${L.map((e) => `<div class="note" style="margin-top:8px;font-size:12px"><b>${new Date(e.t).toLocaleString('ru-RU', { day: 'numeric', month: 'short', hour: '2-digit', minute: '2-digit' })}</b> · v${esc(e.v)} · ${esc(e.h)}${e.n > 1 ? ' · ×' + e.n : ''}<br>${esc(e.m)}${e.s ? `<div class="faint" style="margin-top:4px;word-break:break-all">${esc(e.s)}</div>` : ''}</div>`).join('')}
    <div class="gap14"></div><button class="btn btn-primary" onclick="copyErrLog()">Скопировать отчёт</button>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Закрыть</button>`);
}
async function clearErrLog() { if (!(await ask('Очистить журнал ошибок?', '', { ok: 'Очистить' }))) return; S.del('errlog'); renderSettings(); }
function notifStatus() {
  try { const s = String(Android.notifStatus()); return { n: /n=true/.test(s), e: /e=true/.test(s) }; } catch { return { n: true, e: true }; }
}
function notifBoxHtml() {
  const st = notifStatus();
  const row = (ok, t, fix) => `<div class="row" style="margin-top:6px"><div class="mark ${ok ? 'done' : ''}" style="${ok ? '' : 'border-color:var(--bad);color:var(--bad)'}">${ok ? '✓' : '!'}</div><div class="mid"><div class="t">${t}</div><div class="s">${ok ? 'Включено' : 'Выключено — без этого сигнал не придёт'}</div></div>${ok ? '' : `<button class="btn btn-primary btn-sm" style="width:auto;padding:10px 12px" onclick="${fix}">Включить</button>`}</div>`;
  return row(st.n, 'Разрешение на уведомления', "Android.askNotifications()") +
    row(st.e, 'Точные будильники (таймер вовремя)', "Android.openAppSettings('android.settings.REQUEST_SCHEDULE_EXACT_ALARM')") +
    `<div class="gap8"></div><div class="btn-row"><button class="btn btn-dark btn-sm" onclick="testVibro()">Проверить вибрацию</button><button class="btn btn-dark btn-sm" onclick="testNotif()">Сигнал через 10 с</button></div>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="Android.openAppSettings('android.settings.APPLICATION_DETAILS_SETTINGS')">Батарея: «Без ограничений» (если сигнал опаздывает)</button>`;
}
function testVibro() {
  vibrate();
  setTimeout(async () => {
    if (!(await ask('Телефон завибрировал?', '', { ok: 'Да', no: 'Нет' }))) {
      tell('Вибрация выключена в настройках телефона', 'Открой: Настройки → Звук и вибрация → Вибрация и тактильный отклик.\nВключи «Использовать вибрацию», а также «Вибрация будильника» и «Вибрация при уведомлениях».\n\nЕщё проверь: не стоит ли режим звука «Без звука» (кнопка громкости → значок колокольчика).');
    } else toast('Вибрация работает');
  }, 2800);
}
function testNotif() {
  try { Android.notifyAt(2, String(Date.now() + 10000), 'IRON · проверка', 'Уведомления работают — таймер отдыха разбудит тебя'); } catch {}
  tell('Сигнал через 10 секунд', 'Придёт уведомление с вибрацией. Погаси экран кнопкой питания прямо сейчас и подожди.');
}
document.addEventListener('visibilitychange', () => { if (!document.hidden && (location.hash || '') === '#/settings' && $('#notifBox')) $('#notifBox').innerHTML = notifBoxHtml(); });
function setSched(i, v) { const sc = sched().slice(); sc[i] = v; S.set('schedule', sc); scheduleReminders(); toast('Расписание сохранено'); }
function setSetting(k, v) {
  setSettings({ [k]: v });
  if (k === 'vibe') { syncVibe(); vibrate(); }
  if (k === 'motion' && window.Motion) Motion.sync();
  if (k === 'remind' || k === 'remindTime') {
    if (k === 'remind' && v && window.Android && Android.askNotifications) { try { Android.askNotifications(); } catch {} }
    scheduleReminders();
    if (v) toast('Напоминание в дни тренировок в ' + settings().remindTime);
  }
  renderSettings();
}
async function resetAll() {
  if (!(await ask('Стереть всю историю?', 'Все записанные тренировки удалятся. Упражнения, программы и настройки останутся.', { ok: 'Стереть историю', bad: true }))) return;
  if (!(await ask('Точно стереть?', `Тренировок в истории: ${hist().length}. Это нельзя отменить.`, { ok: 'Да, стереть навсегда', bad: true }))) return;
  S.set('workouts', []); S.del('active'); stopRest(); go('#/');
}

// ---------- файлы: экспорт, копия, автокопия ----------
function u8ToB64(u8) { let s = ''; for (let i = 0; i < u8.length; i += 0x8000) s += String.fromCharCode.apply(null, u8.subarray(i, i + 0x8000)); return btoa(s); }
function saveFile(name, mime, text, silent) {
  const u8 = new TextEncoder().encode(text);
  if (window.Android && Android.saveFileB64) {
    const res = Android.saveFileB64(name, mime, u8ToB64(u8));
    if (!silent) { if (res === 'ok') tell('Файл сохранён', 'Папка «Загрузки/IRON»:\n' + name); else tell('Не удалось сохранить файл', String(res)); }
    return res === 'ok';
  }
  if (silent) return false;
  const url = URL.createObjectURL(new Blob([u8], { type: mime }));
  const a = document.createElement('a'); a.href = url; a.download = name; document.body.appendChild(a); a.click(); a.remove();
  setTimeout(() => URL.revokeObjectURL(url), 1000);
  return true;
}
function exportCSV() {
  const ws = hist().filter((w) => w.status === 'completed').sort((a, b) => (a.start < b.start ? -1 : 1));
  if (!ws.length) { tell('Пока нечего экспортировать', 'Заверши хотя бы одну тренировку.'); return; }
  const q = (v) => { const s = String(v ?? '').replace(/"/g, '""'); return /[";\n]/.test(s) ? `"${s}"` : s; };
  const c = (v) => String(v).replace('.', ',');
  const rows = [['Дата', 'День недели', 'Тренировка', 'Упражнение', 'Мышцы', 'Подход', 'Вес (кг)', 'Повторы', 'Макс за день (кг)', '1ПМ расчётный (кг)', 'Рекорд']];
  for (const w of ws) {
    const d = new Date(w.start);
    for (const x of w.list) {
      if (x.st !== 'done') continue;
      x.sets.forEach((s, i) => rows.push([d.toLocaleDateString('ru-RU'), DOW_FULL[wdIdx(d)], isSwap(w) ? `${w.type} (вместо: ${w.plan.name})` : w.type, x.name, x.muscle, i + 1, c(s.w), s.r,
        i === 0 ? c(maxOf(x.sets)) : '', i === 0 ? c(Math.round(e1Of(x.sets) * 10) / 10) : '', i === 0 && (w.records || []).includes(x.name) ? 'да' : '']));
    }
  }
  const sk = skips();
  if (sk.length) {
    rows.push([]); rows.push(['Пропуски']); rows.push(['Дата', 'Тренировка', 'Причина', 'Комментарий']);
    sk.forEach((x) => rows.push([dayDate(x.d).toLocaleDateString('ru-RU'), x.name, x.reason, x.note]));
  }
  const body = S.get('body', []);
  if (body.length) {
    rows.push([]); rows.push(['Вес тела и замеры']); rows.push(['Дата', ...BODY_F.map(([, l, u]) => `${l} (${u})`)]);
    body.forEach((b) => rows.push([new Date(b.d).toLocaleDateString('ru-RU'), ...BODY_F.map(([k]) => (b[k] ? c(b[k]) : ''))]));
  }
  saveFile(`IRON-журнал-${isoDay()}.csv`, 'text/csv', '﻿' + rows.map((r) => r.map(q).join(';')).join('\r\n'));
}
function backupData() {
  const o = {};
  for (let i = 0; i < localStorage.length; i++) { const k = localStorage.key(i); if (k && k.indexOf(P) === 0 && k !== P + 'timer' && k !== P + 'coachKey') o[k] = localStorage.getItem(k); }
  return JSON.stringify({ app: 'IRON', v: 2, saved: new Date().toISOString(), data: o });
}
function backupExport() {
  if (saveFile(`IRON-копия-${isoDay()}.json`, 'application/json', backupData())) { setSettings({ lastAuto: new Date().toISOString() }); if ((location.hash || '') === '#/settings') renderSettings(); }
}
function autoBackup(afterWorkout) {
  const st = settings();
  if (st.autoBackup === 'off' || !(window.Android && Android.saveFileB64)) return;
  const age = st.lastAuto ? Date.now() - new Date(st.lastAuto) : Infinity;
  if (st.autoBackup === 'each' ? !afterWorkout : age < 6.5 * 864e5) return;
  if (!hist().length) return;
  if (saveFile(`IRON-автокопия-${isoDay()}.json`, 'application/json', backupData(), true)) {
    setSettings({ lastAuto: new Date().toISOString() });
    setTimeout(() => toast('Автокопия сохранена в «Загрузки/IRON»'), 700);
  }
}
function backupImport() {
  const inp = document.createElement('input'); inp.type = 'file';
  inp.onchange = () => {
    const f = inp.files && inp.files[0]; if (!f) return;
    f.text().then(async (t) => {
      let j; try { j = JSON.parse(t); } catch { tell('Не тот файл', 'Это не резервная копия IRON.'); return; }
      const data = j && j.app === 'IRON' && j.data;
      if (!data || !Object.keys(data).length) { tell('Не тот файл', 'В нём нет данных IRON.'); return; }
      if (!(await ask('Восстановить из копии?', `Копия от ${j.saved ? new Date(j.saved).toLocaleString('ru-RU', { day: 'numeric', month: 'long', hour: '2-digit', minute: '2-digit' }) : '?'}. Она заменит все данные в этом приложении.`, { ok: 'Восстановить', bad: true }))) return;
      Object.keys(localStorage).filter((k) => k.indexOf(P) === 0 && k !== P + 'coachKey').forEach((k) => localStorage.removeItem(k));
      Object.entries(data).forEach(([k, v]) => { if (k.indexOf(P) === 0) localStorage.setItem(k, v); });
      try { sessionStorage.setItem('ironRestored', '1'); } catch {} location.hash = '#/'; location.reload();
    });
  };
  inp.click();
}

// ---------- модалка ----------
function modal(html) { $('#modal-root').innerHTML = `<div class="modal-bg" onclick="if(event.target===this)closeModal()"><div class="modal">${html}</div></div>`; }
function closeModal() { const m = $('#modal-root'); if (m && m.innerHTML) { m.innerHTML = ''; return true; } return false; }

// ---------- клавиатура: ничего не наплывает на поля ввода ----------
(() => {
  let base = window.innerHeight;
  const focused = () => { const el = document.activeElement; return el && el.matches && el.matches('input, textarea') ? el : null; };
  const center = (el) => { const box = el.closest('.inputs') || el.closest('.stepper') || el; box.scrollIntoView({ block: 'center', behavior: 'smooth' }); };
  const upd = () => {
    const h = window.innerHeight; if (h > base) base = h;
    const open = h < base - 120;
    document.body.classList.toggle('kb', open);
    const el = focused(); if (open && el) setTimeout(() => center(el), 40);
  };
  window.addEventListener('resize', upd);
  window.addEventListener('orientationchange', () => { base = 0; setTimeout(upd, 400); });
  document.addEventListener('focusin', (e) => {
    const el = e.target; if (!el.matches || !el.matches('input, textarea')) return;
    if (el.matches('.ctl input')) {
      const all = [...document.querySelectorAll('.ctl input')];
      el.enterKeyHint = all.indexOf(el) < all.length - 1 ? 'next' : 'done';
      setTimeout(() => { try { el.select(); } catch {} }, 0); // сразу выделяем число — новое просто вбиваешь поверх
    }
    setTimeout(() => { if (document.activeElement === el) center(el); }, 320);
  });
  document.addEventListener('focusout', () => setTimeout(() => { if (!focused()) document.body.classList.remove('kb'); }, 150));
  document.addEventListener('keydown', (e) => {
    if (e.key !== 'Enter' || !e.target.matches || !e.target.matches('.ctl input')) return;
    e.preventDefault();
    const all = [...document.querySelectorAll('.ctl input')], i = all.indexOf(e.target);
    if (i >= 0 && i < all.length - 1) all[i + 1].focus(); else e.target.blur();
  });
})();
// ---------- удержание − / + : быстро крутит значение ----------
document.addEventListener('pointerdown', (e) => {
  const b = e.target.closest && e.target.closest('.ctl button'); if (!b) return;
  let rep = null, n = 0;
  const t0 = setTimeout(() => { rep = setInterval(() => { b.click(); n++; if (n === 12) { clearInterval(rep); rep = setInterval(() => b.click(), 45); } }, 110); }, 400);
  const stop = () => { clearTimeout(t0); clearInterval(rep); ['pointerup', 'pointercancel', 'pointerleave'].forEach((t) => b.removeEventListener(t, stop)); };
  ['pointerup', 'pointercancel', 'pointerleave'].forEach((t) => b.addEventListener(t, stop));
});
// ---------- системная кнопка «Назад» (Android) ----------
// история переходов: «Назад» возвращает туда, откуда пришёл (Прогресс → Цели → Назад = Прогресс)
const _hist = [location.hash || '#/'];
let _isBack = false; // последний переход — возврат на предыдущий экран
const hPath = (h) => (h || '#/').split('?')[0];
window.addEventListener('hashchange', () => {
  const h = location.hash || '#/';
  _isBack = _hist.length > 1 && _hist[_hist.length - 2] === h;
  if (_isBack) { _hist.pop(); return; } // вернулись назад
  if (_hist.length && hPath(_hist[_hist.length - 1]) === hPath(h) && h.includes('?')) { _hist[_hist.length - 1] = h; return; } // листание месяцев и фильтры
  _hist.push(h); if (_hist.length > 30) _hist.shift();
});
// возврат — на то же место списка; после отрисовки, потому что база дорисовывает список отдельно
function routeChange() {
  const h = location.hash || '#/';
  route();
  if (_isBack && _lastView === h && _pos[h]) window.scrollTo(0, _pos[h]);
}
function goBack(fallback) {
  const cur = location.hash || '#/';
  const prev = _hist.length > 1 && _hist[_hist.length - 1] === cur ? _hist[_hist.length - 2] : null;
  go(prev && !prev.startsWith('#/w') && !prev.startsWith('#/done') && prev !== cur ? prev : fallback);
}
window.__androidBack = function () {
  if (askClose()) return;
  if (closeModal()) return;
  const h = location.hash || '#/';
  if (h.startsWith('#/ex/')) { const a = active(); go(a && a.cur != null ? '#/w/ex' : '#/progress'); return; }
  if (h.startsWith('#/lib/') && h.includes('?p=')) { go('#/prog/' + h.split('?p=')[1]); return; }
  const map = [['#/w/ex', '#/w'], ['#/w/warm', '#/w'], ['#/w/abs', '#/w'], ['#/w', '#/'], ['#/done/', '#/'], ['#/h/', '#/progress'], ['#/body', '#/progress'], ['#/motiv', '#/progress'], ['#/goals', '#/progress'], ['#/ach', '#/progress'], ['#/month', '#/progress'], ['#/tpl', '#/lib'], ['#/lib/', '#/lib'], ['#/prog/', '#/lib']];
  if (!h.startsWith('#/w') && !h.startsWith('#/done') && !h.startsWith('#/db') && !h.startsWith('#/lib/') && !h.startsWith('#/ex/') && h !== '#/') {
    const t = map.find(([p]) => h === p || (p.endsWith('/') && h.startsWith(p)));
    goBack(t ? t[1] : '#/'); return;
  }
  if (h.startsWith('#/cal')) { go('#/'); return; }
  if (h.startsWith('#/db/')) { const q = h.split('?')[1]; go('#/db' + (q ? '?' + q : '')); return; }
  if (h.startsWith('#/db')) { const q = h.split('?')[1]; go(q && q.startsWith('p=') ? '#/prog/' + q.slice(2) : '#/lib'); return; }
  for (const [p, to] of map) if (h === p || (p.endsWith('/') && h.startsWith(p))) { go(to); return; }
  // остальные экраны: туда же, куда ведёт стрелка «←» в шапке
  const arrow = document.querySelector('#view .wk-top .ic-btn');
  if (arrow && h !== '#/') { arrow.click(); return; }
  if (h !== '#/' && h !== '#' && h !== '') { go('#/'); return; }
  if (window.Android) Android.exit();
};

// ---------- старт ----------
// запуск после загрузки всех скриптов (plus.js, more.js добавляют свои экраны)
document.addEventListener('DOMContentLoaded', () => {
  migrate();
  whatsNew();
  autoCheckUpdate();
  window.addEventListener('hashchange', routeChange);
  $('#nav').addEventListener('click', () => { for (const k in _pos) delete _pos[k]; }); // вкладка снизу открывается с начала
  route();
  tick();
  scheduleReminders();
  syncVibe();
  autoBackup(false);
  try { if (sessionStorage.getItem('ironRestored')) { sessionStorage.removeItem('ironRestored'); tell('Данные восстановлены', `Тренировок в истории: ${hist().filter((w) => w.status === 'completed').length}.`); } } catch {}
  (function resume() {
    const a = active(); const h = location.hash || '#/';
    if (a && openIdx(a) >= 0 && a.warm >= 2 && h !== '#/w/ex') { resumeWorkout(); toast('Продолжаем: ' + a.list[openIdx(a)].name); }
    else if (a && !h.startsWith('#/w')) toast('Есть незавершённая тренировка — она на главном экране');
    const t = S.get('timer', null); if (t && t.end > Date.now()) nativeTimer(t);
  })();
});
