/* IRON — дневник силовых тренировок Влада.
   Логика перенесена из fitness_bot (Telegram): расписание по дням недели, разминка,
   подходы «вес × повторы», предыдущий результат, рекорды, лёгкая тренировка, восстановление,
   редактор упражнений. Плюс таймер отдыха и история весов с графиком.
   Всё хранится только на телефоне (localStorage), интернет не нужен. */
'use strict';

// ---------- хранилище ----------
const P = 'iron:';
const S = {
  get(k, d) { try { const v = localStorage.getItem(P + k); return v === null ? d : JSON.parse(v); } catch { return d; } },
  set(k, v) {
    try { localStorage.setItem(P + k, JSON.stringify(v)); }
    catch (e) { alert('Не удалось сохранить данные: закончилось место. Удали фото у пары упражнений.'); }
  },
  del(k) { try { localStorage.removeItem(P + k); } catch {} },
};
const $ = (s) => document.querySelector(s);
const esc = (s) => String(s ?? '').replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
const num = (v) => { const n = parseFloat(String(v).replace(',', '.')); return isFinite(n) ? n : NaN; };
const fmtW = (w) => String(Math.round(w * 100) / 100).replace('.', ',');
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
const sameDay = (a, b) => { a = new Date(a); b = new Date(b); return a.toDateString() === b.toDateString(); };
function toast(msg) {
  const t = $('#toast'); t.textContent = msg; t.classList.add('on');
  clearTimeout(toast._t); toast._t = setTimeout(() => t.classList.remove('on'), 1800);
}

// ---------- константы (как в боте) ----------
const TYPES = ['Руки + грудь', 'Ноги', 'Плечи + спина'];
const LIGHT = 'Лёгкая тренировка';
const LIGHT_SIZE = 4;
const DOW = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
const DOW_FULL = ['понедельник', 'вторник', 'среда', 'четверг', 'пятница', 'суббота', 'воскресенье'];
const DEF_SCHED = ['Руки + грудь', 'Отдых', 'Ноги', 'Отдых', 'Плечи + спина', 'Анализ', 'Отдых'];
const SHORT = { 'Руки + грудь': 'Руки', 'Ноги': 'Ноги', 'Плечи + спина': 'Плечи', 'Отдых': '', 'Анализ': 'Анализ' };
const wdIdx = (d = new Date()) => (d.getDay() + 6) % 7;
const sched = () => S.get('schedule', DEF_SCHED);
const settings = () => ({ rest: 90, sets: 3, step: 2.5, warmup: true, ...S.get('settings', {}) });

const TREADMILL = { t: 'Разминка 1 · беговая дорожка', min: 6, text: '5–7 минут в лёгком темпе. Нужно разогнать пульс, разогреть мышцы и связки перед нагрузкой.' };
const BODY = { t: 'Разминка 2 · всё тело', min: 5, text: 'Суставная гимнастика и динамическая растяжка: шея, плечи, локти, кисти, корпус, поясница, тазобедренные, колени, голеностоп. 5 минут — и можно начинать.' };
const SKIP_WARNING = 'Разминка обязательна.\n\nБез разминки риск травмы выше в разы — холодные мышцы и связки плохо переносят рабочие веса. И в полную силу без разогрева не поработаешь.\n\nТочно пропустить?';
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

// ---------- библиотека упражнений ----------
function seed() {
  if (!S.get('lib', null)) {
    const src = ((window.BUNDLE && BUNDLE.lib) || []).slice().sort((a, b) => (a.order || 99) - (b.order || 99));
    S.set('lib', src.map((e, i) => ({
      id: 'x' + (i + 1), name: e.exercise_name, type: e.workout_type, muscle: e.muscle_group || '',
      desc: e.description || '', yt: e.youtube_url || '', photo: e.photo_url ? 'img/' + String(e.photo_url).split('/').pop() : '', order: e.order || 99,
    })));
  }
  if (!S.get('workouts', null)) S.set('workouts', (window.BUNDLE && BUNDLE.seed) || []);
}
const lib = () => S.get('lib', []);
const byType = (t) => lib().filter((e) => e.type === t).sort((a, b) => a.order - b.order);
const exInfo = (name) => lib().find((e) => e.name === name);
const ytUrl = (e) => (e && e.yt) || ('https://www.youtube.com/results?search_query=' + encodeURIComponent((e ? e.name : '') + ' техника'));
const photoOf = (name) => { const e = exInfo(name); return e && e.photo ? e.photo : ''; };
const bg = (u) => u ? `background-image:url('${String(u).replace(/'/g, '%27')}')` : '';
function openUrl(u) { if (window.Android && Android.openUrl) Android.openUrl(u); else window.open(u, '_blank'); }

// ---------- история ----------
const hist = () => S.get('workouts', []);
function exSessions(name) {
  const out = [];
  for (const w of hist()) {
    if (w.status !== 'completed') continue;
    for (const x of w.list) if (x.name === name && x.st === 'done' && x.sets.length) out.push({ date: w.start, wid: w.id, type: w.type, sets: x.sets });
  }
  return out.sort((a, b) => (a.date < b.date ? -1 : 1));
}
const maxOf = (sets) => sets.length ? Math.max(...sets.map((s) => +s.w || 0)) : 0;
const bestSet = (sets) => sets.reduce((b, s) => (!b || +s.w > +b.w || (+s.w === +b.w && +s.r > +b.r)) ? s : b, null);
const tonnage = (sets) => sets.reduce((t, s) => t + (+s.w || 0) * (+s.r || 0), 0);
const prevResult = (name) => { const ss = exSessions(name); return ss.length ? ss[ss.length - 1] : null; };
const prOf = (name) => exSessions(name).reduce((m, s) => Math.max(m, maxOf(s.sets)), 0);

// ---------- активная тренировка ----------
const active = () => S.get('active', null);
const saveActive = (a) => S.set('active', a);
function newWorkout(type, names) {
  const list = (names || byType(type).map((e) => e.name)).map((n) => ({ name: n, muscle: (exInfo(n) || {}).muscle || '', st: 'todo', sets: [] }));
  const a = { id: 'w' + Date.now(), type, start: new Date().toISOString(), list, cur: null, warm: settings().warmup ? 0 : 2 };
  saveActive(a);
  return a;
}
function startType(type) {
  if (active()) { go('#/w'); return; }
  const a = newWorkout(type);
  if (!a.list.length) { S.del('active'); alert('В этой тренировке пока нет упражнений. Добавь их во вкладке «Упражнения».'); return; }
  go('#/w');
}
function startLight() {
  if (active()) { go('#/w'); return; }
  const all = lib();
  if (all.length < LIGHT_SIZE) { alert('В библиотеке слишком мало упражнений для лёгкой тренировки. Добавь хотя бы 4.'); return; }
  const names = all.map((e) => e.name).sort(() => Math.random() - 0.5).slice(0, LIGHT_SIZE);
  newWorkout(LIGHT, names);
  go('#/w');
}
const nextTodo = (a) => a.list.findIndex((x) => x.st === 'todo');
function beginExercise(i) {
  const a = active(); if (!a) return go('#/');
  if (a.warm < 2) { go('#/w/warm'); return; }
  if (i == null || i < 0) i = nextTodo(a);
  if (i < 0) { go('#/w'); return; }
  // если переключаемся с начатого упражнения — оно засчитывается
  if (a.cur != null && a.cur !== i) { const c = a.list[a.cur]; if (c && c.sets.length && c.st === 'todo') c.st = 'done'; }
  if (a.list[i].st === 'skip') a.list[i].st = 'todo';
  a.cur = i; a.msg = null;
  saveActive(a);
  go('#/w/ex');
}
function warmDone(skip) {
  const a = active(); if (!a) return;
  if (skip && !confirm(SKIP_WARNING)) return;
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
  saveActive(a);
  const st = settings();
  if (histPr > 0 && w > prBefore) toast('Новый рекорд: ' + fmtW(w) + ' кг');
  else toast(`Подход ${x.sets.length} записан: ${setStr({ w, r })}`);
  if (x.sets.length < st.sets) startRest(st.rest);
  renderExercise();
}
function delSet(k) {
  const a = active(); if (!a || a.cur == null) return;
  if (!confirm('Удалить этот подход?')) return;
  a.list[a.cur].sets.splice(k, 1);
  saveActive(a); renderExercise();
}
function compareMsg(name, sets) {
  const cur = maxOf(sets), prev = prevResult(name), pr = prOf(name);
  if (!prev) return { kind: 'acc', text: `Первая запись по упражнению: <b>${fmtW(cur)} кг</b>. Это точка отсчёта.` };
  const pm = maxOf(prev.sets);
  if (cur > pm) return { kind: 'good', text: `Новый рекорд по упражнению.<br>Было: <b>${fmtW(pm)} кг</b> · Сегодня: <b>${fmtW(cur)} кг</b>${cur > pr ? '' : ''}` };
  if (cur === pm) return { kind: 'acc', text: `Вес такой же, как в прошлый раз (${fmtW(cur)} кг). Хорошая стабильность.` };
  return { kind: 'bad', text: `Сегодня вес ниже прошлого результата (${fmtW(cur)} против ${fmtW(pm)} кг). Это нормально, главное — техника и регулярность.` };
}
function finishExercise() {
  const a = active(); if (!a || a.cur == null) return;
  const x = a.list[a.cur];
  if (!x.sets.length) { if (confirm('Ни одного подхода не записано. Пропустить упражнение?')) skipExercise(); return; }
  x.st = 'done';
  const m = compareMsg(x.name, x.sets);
  a.msg = { name: x.name, ...m };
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
function finishWorkout() {
  const a = active(); if (!a) return;
  if (a.cur != null) { const c = a.list[a.cur]; if (c.sets.length) c.st = 'done'; }
  const done = a.list.filter((x) => x.st === 'done').length, total = a.list.length;
  if (!done) {
    if (!confirm('Ни одного упражнения не выполнено — тренировка не сохранится. Закончить?')) return;
    S.del('active'); stopRest(); go('#/'); return;
  }
  if (done < total && !confirm(`Выполнено ${done} из ${total} упражнений. Завершить тренировку?`)) return;
  const records = [];
  for (const x of a.list) if (x.st === 'done') { const pr = prOf(x.name); if (pr > 0 && maxOf(x.sets) > pr) records.push(x.name); }
  for (const x of a.list) if (x.st !== 'done' && x.st !== 'skip') x.st = 'skip';
  const w = { id: a.id, type: a.type, start: a.start, end: new Date().toISOString(), status: 'completed', list: a.list, records };
  const all = hist(); all.push(w); S.set('workouts', all);
  S.del('active'); stopRest();
  go('#/done/' + w.id);
}
function cancelWorkout() {
  if (!confirm('Отменить тренировку? Записанные подходы не сохранятся.')) return;
  S.del('active'); stopRest(); go('#/');
}

// ---------- таймер отдыха ----------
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
function startRest(sec, label = 'Отдых') { S.set('timer', { end: Date.now() + sec * 1000, dur: sec, label }); _over = 0; tick(); }
function addRest(sec) { const t = S.get('timer', null); if (!t) return; t.end += sec * 1000; t.dur = Math.max(1, t.dur + sec); S.set('timer', t); tick(); }
function stopRest() { S.del('timer'); _over = 0; tick(); }
let _over = 0;
function timerDone(t) {
  S.del('timer');
  try { navigator.vibrate && navigator.vibrate([400, 200, 400, 200, 600]); } catch {}
  beep(3);
  _over = Date.now() + 5000;
  const el = $('#rest');
  el.className = 'rest over' + (isWk() ? ' in-wk' : '');
  el.innerHTML = `<div class="mid"><div class="lbl">${esc(t.label)} окончен</div><div class="tm">Следующий подход</div></div><button onclick="stopRest()">OK</button>`;
}
const isWk = () => (location.hash || '').startsWith('#/w');
function tick() {
  document.querySelectorAll('[data-since]').forEach((el) => { el.textContent = mmss((Date.now() - new Date(el.dataset.since)) / 1000); });
  const el = $('#rest');
  const t = S.get('timer', null);
  if (!t) {
    if (_over && Date.now() < _over) return;
    if (_over) _over = 0;
    el.className = 'rest hidden'; el.innerHTML = ''; return;
  }
  const left = (t.end - Date.now()) / 1000;
  if (left <= 0) { timerDone(t); return; }
  if (!el.querySelector('.tm') || el.classList.contains('over')) {
    el.innerHTML = `<div class="mid"><div class="lbl">${esc(t.label)}</div><div style="display:flex;align-items:baseline;gap:10px"><div class="tm"></div></div><div class="bar"><i></i></div></div>
      <button onclick="addRest(-15)">−15</button><button onclick="addRest(15)">+15</button><button onclick="stopRest()">✕</button>`;
  }
  el.className = 'rest' + (isWk() ? ' in-wk' : '');
  el.querySelector('.tm').textContent = mmss(Math.ceil(left));
  el.querySelector('.bar i').style.width = Math.max(0, Math.min(100, (left / t.dur) * 100)) + '%';
}
setInterval(tick, 250);
document.addEventListener('visibilitychange', tick);

// ---------- иконки и навигация ----------
const IC = {
  plan: '<path d="M4 6h16M4 12h10M4 18h7"/><circle cx="19" cy="16" r="3"/>',
  prog: '<path d="M4 19V9M10 19V5M16 19v-7M22 19H2"/>',
  lib: '<path d="M6 7v10M18 7v10M3 10v4M21 10v4M6 12h12"/>',
  set: '<circle cx="12" cy="12" r="3"/><path d="M12 2v3M12 19v3M4.2 4.2l2.1 2.1M17.7 17.7l2.1 2.1M2 12h3M19 12h3M4.2 19.8l2.1-2.1M17.7 6.3l2.1-2.1"/>',
};
const svg = (p) => `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">${p}</svg>`;
const TABS = [['plan', 'План', '#/'], ['prog', 'Прогресс', '#/progress'], ['lib', 'Упражнения', '#/lib'], ['set', 'Настройки', '#/settings']];
function renderNav() {
  const h = location.hash || '#/';
  const wk = h.startsWith('#/w') || h.startsWith('#/done');
  $('#nav').className = 'nav' + (wk ? ' hidden' : '');
  $('#app').classList.toggle('no-nav', wk);
  const on = h.startsWith('#/progress') || h.startsWith('#/ex/') || h.startsWith('#/h/') ? 'prog'
    : h.startsWith('#/lib') ? 'lib' : h.startsWith('#/settings') ? 'set' : 'plan';
  $('#nav').innerHTML = TABS.map(([k, t, href]) => `<a href="${href}" class="${k === on ? 'on' : ''}">${svg(IC[k])}<span>${t}</span></a>`).join('');
}
const view = (html) => { $('#view').innerHTML = `<div class="screen">${html}</div>`; window.scrollTo(0, 0); };

function route() {
  closeModal();
  const h = location.hash || '#/';
  renderNav();
  if (h === '#/w') return renderOverview();
  if (h === '#/w/warm') return renderWarm();
  if (h === '#/w/ex') return renderExercise();
  if (h.startsWith('#/done/')) return renderDone(h.slice(7));
  if (h === '#/progress') return renderProgress();
  if (h.startsWith('#/ex/')) return renderExHistory(decodeURIComponent(h.slice(5)));
  if (h.startsWith('#/h/')) return renderWorkoutDetail(h.slice(4));
  if (h === '#/lib') return renderLib();
  if (h.startsWith('#/lib/')) return renderEdit(decodeURIComponent(h.slice(6)));
  if (h === '#/settings') return renderSettings();
  if (h === '#/recover') return renderRecover();
  if (h === '#/analysis') return renderAnalysis();
  return renderHome();
}

// ---------- ГЛАВНАЯ ----------
function weekDates() {
  const now = new Date(); const mon = new Date(now); mon.setHours(0, 0, 0, 0); mon.setDate(now.getDate() - wdIdx(now));
  return Array.from({ length: 7 }, (_, i) => { const d = new Date(mon); d.setDate(mon.getDate() + i); return d; });
}
function renderHome() {
  const now = new Date(), i = wdIdx(now), sc = sched(), plan = sc[i], a = active();
  const done = hist().filter((w) => w.status === 'completed');
  const days = weekDates();
  const weekDone = done.filter((w) => new Date(w.start) >= days[0]).length;
  const weekPlan = sc.filter((t) => TYPES.includes(t)).length;
  const monthAgo = Date.now() - 30 * 864e5;
  const recs = done.filter((w) => new Date(w.start) >= monthAgo).reduce((n, w) => n + (w.records || []).length, 0);

  let hero;
  if (a) {
    const d = a.list.filter((x) => x.st === 'done').length;
    hero = `<div class="hero" style="${bg(photoOf((a.list[a.cur ?? Math.max(0, nextTodo(a))] || a.list[0]).name))}"><div class="shade">
      <span class="tag live">Идёт тренировка</span><h1>${esc(a.type)}</h1>
      <div class="s">Выполнено ${d} из ${a.list.length} · <span data-since="${a.start}">${mmss((Date.now() - new Date(a.start)) / 1000)}</span></div>
      <div class="gap14"></div><button class="btn btn-primary" onclick="go('#/w')">Продолжить</button></div></div>`;
  } else if (TYPES.includes(plan)) {
    const ex = byType(plan);
    hero = `<div class="hero" style="${bg(ex[0] && ex[0].photo)}"><div class="shade">
      <span class="tag">Сегодня · ${DOW_FULL[i]}</span><h1>${esc(plan)}</h1>
      <div class="s">${ex.length} упражнений · ≈${Math.max(30, ex.length * 8 + 12)} мин</div>
      <div class="names">${ex.map((e, k) => `${k + 1}. ${esc(e.name)}`).join('<br>')}</div>
      <button class="btn btn-primary" onclick="startType('${plan}')">Начать тренировку</button></div></div>`;
  } else if (plan === 'Анализ') {
    hero = `<div class="hero"><div class="shade" style="padding-top:28px">
      <span class="tag">Сегодня · ${DOW_FULL[i]}</span><h1>День анализа</h1>
      <div class="s">Разбери неделю: веса, рекорды, динамика по упражнениям.</div><div class="gap14"></div>
      <button class="btn btn-primary" onclick="go('#/analysis')">Сводка недели</button>
      <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="askManual()">Всё равно потренироваться</button></div></div>`;
  } else {
    hero = `<div class="hero"><div class="shade" style="padding-top:28px">
      <span class="tag">Сегодня · ${DOW_FULL[i]}</span><h1>День отдыха</h1>
      <div class="s">Тренировка не запланирована. Что выберешь?</div><div class="gap14"></div>
      <div class="btn-row"><button class="btn btn-primary btn-sm" onclick="startLight()">Лёгкая (4 упр.)</button>
      <button class="btn btn-dark btn-sm" onclick="go('#/recover')">Восстановиться</button></div>
      <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="askManual()">Выбрать тренировку вручную</button></div></div>`;
  }

  const cal = days.map((d, k) => {
    const t = sc[k], isT = TYPES.includes(t), isDone = done.some((w) => sameDay(w.start, d));
    return `<div class="d ${isT ? 'train' : ''} ${isDone ? 'done' : ''} ${k === i ? 'today' : ''}">
      <div class="dow">${DOW[k]}</div><div class="dn">${d.getDate()}</div><div class="tag">${isDone ? '✓ ' : ''}${esc(SHORT[t] ?? t)}</div></div>`;
  }).join('');

  const types = TYPES.map((t) => { const ex = byType(t); return `<button class="type-card" style="${bg(ex[0] && ex[0].photo)}" onclick="startManual('${t}')"><div class="in"><div class="t">${esc(t)}</div><div class="s">${ex.length} упр.</div></div></button>`; }).join('');

  const last = done.slice().sort((x, y) => (x.start < y.start ? 1 : -1))[0];
  view(`<div class="topbar"><div class="wordmark">IR<b>O</b>N</div><div class="date">${now.toLocaleDateString('ru-RU', { day: 'numeric', month: 'long' })}</div></div>
  <div class="pad" style="padding-top:4px">
    ${hero}
    <div class="stat-row">
      <div class="stat"><div class="num">${weekDone}<span class="faint" style="font-size:16px">/${weekPlan}</span></div><div class="lbl">Неделя</div></div>
      <div class="stat"><div class="num">${done.length}</div><div class="lbl">Всего</div></div>
      <div class="stat"><div class="num acc">${recs}</div><div class="lbl">Рекорды · 30 дн</div></div>
    </div>
    <div class="section-h"><div class="eyebrow">Неделя</div><a class="eyebrow" style="text-decoration:none" href="#/settings">Расписание</a></div>
    <div class="cal">${cal}</div>
    <div class="section-h"><div class="eyebrow">Все тренировки</div></div>
    <div class="type-grid">${types}</div>
    ${last ? `<div class="section-h"><div class="eyebrow">Последняя</div></div>${workoutRow(last)}` : ''}
    <div class="gap24"></div>
  </div>`);
}
function startManual(t) {
  if (active()) { go('#/w'); return; }
  if (!confirm(`Начать тренировку «${t}»?`)) return;
  startType(t);
}
function askManual() {
  modal(`<h2>Выбери тренировку</h2><div class="list">
    ${TYPES.map((t) => `<button class="btn btn-dark" onclick="closeModal();startType('${t}')">${esc(t)}</button>`).join('')}
    <button class="btn btn-dark" onclick="closeModal();startLight()">${LIGHT}</button>
    <button class="btn btn-ghost" onclick="closeModal()">Отмена</button></div>`);
}
function workoutRow(w) {
  const d = w.list.filter((x) => x.st === 'done').length;
  const dur = w.end ? mmss((new Date(w.end) - new Date(w.start)) / 1000) : '';
  return `<button class="row" onclick="go('#/h/${w.id}')"><div class="mid"><div class="t">${esc(w.type)}</div>
    <div class="s">${dFull(w.start)} · ${d}/${w.list.length} упр.${dur ? ' · ' + dur : ''}${w.imported ? ' · из бота' : ''}</div></div>
    <div class="r">${(w.records || []).length ? `<span class="chip2 acc">${w.records.length} PR</span>` : ''}</div></button>`;
}
function renderRecover() {
  view(`<div class="wk-top"><button class="ic-btn" onclick="go('#/')">←</button><div class="mid"><div class="ttl">Восстановление</div></div></div>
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
  view(`<div class="wk-top"><button class="ic-btn" onclick="go('#/')">←</button><div class="mid"><div class="ttl">Анализ недели</div></div></div>
  <div class="pad">
    <div class="stat-row"><div class="stat"><div class="num">${ws.length}</div><div class="lbl">Тренировок</div></div>
    <div class="stat"><div class="num">${sets}</div><div class="lbl">Подходов</div></div>
    <div class="stat"><div class="num">${fmtW(Math.round(ton / 100) / 10)}</div><div class="lbl">Тоннаж, т</div></div></div>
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
    const mk = x.st === 'done' ? '✓' : x.st === 'skip' ? '↷' : k === a.cur ? '▶' : k + 1;
    const best = x.sets.length ? bestSet(x.sets) : null;
    return `<button class="row ${cls}" onclick="beginExercise(${k})"><div class="mark ${cls}">${mk}</div><div class="th" style="${bg(photoOf(x.name))}"></div>
      <div class="mid"><div class="t">${esc(x.name)}</div><div class="s">${esc(x.muscle)}${x.sets.length ? ' · ' + x.sets.length + ' подх.' : ''}</div></div>
      <div class="r">${best ? `<div class="big">${fmtW(+best.w)}</div><div class="s faint" style="font-size:10px">кг × ${best.r}</div>` : ''}</div></button>`;
  }).join('');
  const msg = a.msg ? `<div class="note ${a.msg.kind}-b"><div class="eyebrow" style="margin-bottom:6px">${esc(a.msg.name)}</div>${a.msg.text}</div><div class="gap14"></div>` : '';
  const warm = a.warm < 2 ? `<button class="row cur" onclick="go('#/w/warm')"><div class="mark cur">!</div><div class="mid"><div class="t">Разминка</div><div class="s">${a.warm === 0 ? 'Дорожка + всё тело' : 'Осталось: всё тело'}</div></div></button>` : '';
  let main;
  if (a.cur != null) main = `<button class="btn btn-primary" onclick="go('#/w/ex')">Вернуться: ${esc(a.list[a.cur].name)}</button>`;
  else if (a.warm < 2) main = `<button class="btn btn-primary" onclick="go('#/w/warm')">Начать с разминки</button>`;
  else if (nt >= 0) main = `<button class="btn btn-primary" onclick="beginExercise(${nt})">${d ? 'Следующее' : 'Первое'}: ${esc(a.list[nt].name)}</button>`;
  else main = `<div class="note good-b center">Все упражнения выполнены. Можно завершать тренировку.</div><div class="gap8"></div><button class="btn btn-primary" onclick="finishWorkout()">Закончить тренировку</button>`;
  view(`${wkTop(a.type, '#/', `Выполнено ${d} из ${a.list.length}`)}
  <div class="pad" style="padding-top:8px">${msg}<div class="list">${warm}${rows}</div>
    <div class="gap14"></div>${main}
    <div class="gap24"></div>
    <div class="btn-row"><button class="btn btn-dark btn-sm" onclick="finishWorkout()">Закончить</button><button class="btn btn-danger btn-sm" onclick="cancelWorkout()">Отменить</button></div>
    <div style="height:110px"></div></div>`);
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
function renderExercise() {
  const a = active(); if (!a) return go('#/');
  if (a.cur == null) return go('#/w');
  const x = a.list[a.cur], info = exInfo(x.name) || { name: x.name }, st = settings();
  const prev = prevResult(x.name), pr = prOf(x.name);
  const k = x.sets.length;
  const lastHere = x.sets[k - 1];
  const pw = lastHere ? lastHere.w : prev ? (prev.sets[k] || prev.sets[prev.sets.length - 1]).w : '';
  const pr_r = prev ? (prev.sets[k] || prev.sets[prev.sets.length - 1]).r : lastHere ? lastHere.r : '';
  const prevHtml = prev
    ? `<div class="note prev"><div class="eyebrow">Прошлый раз · ${dFull(prev.date)}</div>
        <div class="chips">${prev.sets.map((s) => `<span class="chip2">${setStr(s)}</span>`).join('')}</div>
        <div style="margin-top:10px">Макс <b>${fmtW(maxOf(prev.sets))} кг</b> · Лучший подход <b>${setStr(bestSet(prev.sets))}</b> · Рекорд <b class="acc">${fmtW(pr)} кг</b></div></div>`
    : `<div class="note prev acc-b">По этому упражнению пока нет прошлых данных. Сегодня будет первая запись.</div>`;
  let runMax = Math.max(pr, 0);
  const setsHtml = x.sets.map((s, j) => {
    const isPr = pr > 0 && +s.w > runMax; if (+s.w > runMax) runMax = +s.w;
    return `<div class="set"><span class="n">№ ${j + 1}</span><span class="v">${fmtW(+s.w)} <span class="faint" style="font-size:14px">кг ×</span> ${s.r}</span>${isPr ? '<span class="pr">Рекорд</span>' : ''}<button class="x" onclick="delSet(${j})">×</button></div>`;
  }).join('');
  const full = k >= st.sets;
  const photo = info.photo;
  view(`${wkTop(x.name, '#/w', `Упражнение ${a.cur + 1} / ${a.list.length}`)}
  <div class="ex-hero ${photo ? '' : 'nophoto'}" style="${bg(photo)}"><span class="chip">${esc(x.muscle || info.muscle || '')}</span></div>
  <div class="pad">
    ${prevHtml}
    <div class="lab">Подходы · ${k} / ${st.sets}</div>
    <div class="sets">${setsHtml || '<div class="faint" style="font-size:13px">Ещё ни одного подхода</div>'}</div>
    <div class="inputs">
      <div class="stepper"><div class="l">Вес, кг</div><div class="ctl"><button onclick="bump('inW',-${st.step})">−</button><input id="inW" type="text" inputmode="decimal" autocomplete="off" value="${pw === '' ? '' : +pw}" placeholder="0"><button onclick="bump('inW',${st.step})">+</button></div></div>
      <div class="stepper"><div class="l">Повторы</div><div class="ctl"><button onclick="bump('inR',-1)">−</button><input id="inR" type="text" inputmode="numeric" autocomplete="off" value="${pr_r}" placeholder="0"><button onclick="bump('inR',1)">+</button></div></div>
    </div>
    <div class="gap8"></div>
    <button class="btn ${full ? 'btn-dark' : 'btn-primary'}" onclick="recordSet()">${full ? 'Ещё подход (сверх плана)' : `Записать подход ${k + 1} / ${st.sets}`}</button>
    <div class="gap8"></div>
    <div class="btn-row"><button class="btn btn-ghost btn-sm" onclick="startRest(${st.rest})">Таймер ${st.rest} с</button><button class="btn btn-ghost btn-sm" onclick="go('#/ex/${encodeURIComponent(x.name)}')">История</button></div>
    <details class="tech"><summary>Техника выполнения</summary><div class="b">${esc(info.desc || 'Описание не добавлено.')}<div class="gap14"></div>
      <button class="btn btn-dark btn-sm" onclick="openUrl('${esc(ytUrl(info)).replace(/'/g, '%27')}')">▶ Видео техники на YouTube</button></div></details>
  </div>
  <div class="wk-foot raised"><div class="btn-row" style="grid-template-columns:2fr 1fr">
    <button class="btn ${full ? 'btn-primary' : 'btn-dark'}" onclick="finishExercise()">Закончить упражнение</button>
    <button class="btn btn-ghost" onclick="skipExercise()">Пропустить</button></div></div>`);
}
function bump(id, d) {
  const el = $('#' + id); const v = num(el.value);
  let n = (isFinite(v) ? v : 0) + d; if (n < 0) n = 0;
  el.value = id === 'inR' ? Math.round(n) : Math.round(n * 100) / 100;
}
function renderDone(id) {
  const w = hist().find((x) => x.id === id); if (!w) return go('#/');
  const done = w.list.filter((x) => x.st === 'done'), total = w.list.length;
  const r = done.length / total, tier = r < 0.5 ? 'weak' : r < 1 ? 'good' : 'perfect';
  const ton = done.reduce((n, x) => n + tonnage(x.sets), 0);
  view(`<div class="pad" style="padding-top:40px">
    <div class="eyebrow center">Тренировка закрыта</div><div class="gap14"></div>
    <div class="center"><div class="big-num">${done.length}<span class="faint" style="font-size:28px"> / ${total}</span></div><div class="eyebrow" style="margin-top:6px">упражнений · ${mmss((new Date(w.end) - new Date(w.start)) / 1000)} · ${fmtW(Math.round(ton))} кг тоннаж</div></div>
    <div class="gap24"></div><div class="note ${tier === 'perfect' ? 'good' : tier === 'good' ? 'acc' : 'bad'}-b" style="font-size:15px">${pick(FINISH[tier])}</div>
    ${w.records.length ? `<div class="lab">Новые рекорды</div><div class="note good-b">${w.records.map((n) => `<b>${esc(n)}</b> — ${fmtW(maxOf(w.list.find((x) => x.name === n).sets))} кг`).join('<br>')}</div>` : ''}
    <div class="lab">Лучшие результаты сегодня</div>
    <div class="list">${done.map((x) => `<div class="row"><div class="th" style="${bg(photoOf(x.name))}"></div><div class="mid"><div class="t">${esc(x.name)}</div><div class="s">${x.sets.map(setStr).join(' · ')}</div></div><div class="r"><div class="big">${fmtW(+bestSet(x.sets).w)}</div><div class="s faint" style="font-size:10px">кг × ${bestSet(x.sets).r}</div></div></div>`).join('')}</div>
    <div class="gap14"></div><div class="note center">${pick(MOTIVATION)}</div>
    <div class="gap14"></div><button class="btn btn-primary" onclick="go('#/')">Готово</button><div class="gap24"></div></div>`);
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
      <div class="s">${ss.length} трен. · последний ${fmtW(last)} кг ${tr}</div></div><div class="r"><div class="big acc">${fmtW(prOf(n))}</div><div class="s faint" style="font-size:10px">рекорд, кг</div></div></button>`;
  }).join('');
  view(`<div class="topbar"><div class="wordmark">ПРОГРЕСС</div></div>
  <div class="pad" style="padding-top:4px">
    <div class="stat-row"><div class="stat"><div class="num">${ws.length}</div><div class="lbl">Тренировок</div></div>
    <div class="stat"><div class="num">${sets}</div><div class="lbl">Подходов</div></div>
    <div class="stat"><div class="num">${fmtW(Math.round(ton / 100) / 10)}</div><div class="lbl">Тоннаж, т</div></div></div>
    <div class="lab">История весов по упражнениям</div>
    <div class="list">${recRows || '<div class="empty">Заверши первую тренировку — здесь появятся веса и рекорды</div>'}</div>
    <div class="lab">Все тренировки</div>
    <div class="list">${ws.map(workoutRow).join('') || '<div class="empty">Пока пусто</div>'}</div>
    <div class="gap24"></div></div>`);
}
function chartSvg(points) {
  // points: [{x: label, y: number}]
  const W = 340, H = 170, L = 34, R = 10, T = 14, B = 26;
  if (!points.length) return '';
  const ys = points.map((p) => p.y); let lo = Math.min(...ys), hi = Math.max(...ys);
  if (lo === hi) { lo = Math.max(0, lo - 5); hi = hi + 5; }
  const padY = (hi - lo) * 0.12; lo = Math.max(0, lo - padY); hi += padY;
  const X = (i) => points.length === 1 ? (L + (W - L - R) / 2) : L + (i * (W - L - R)) / (points.length - 1);
  const Y = (v) => T + (H - T - B) * (1 - (v - lo) / (hi - lo));
  const grid = [0, 0.5, 1].map((f) => { const v = lo + (hi - lo) * f; return `<line x1="${L}" x2="${W - R}" y1="${Y(v)}" y2="${Y(v)}" stroke="#2A2D33"/><text x="${L - 6}" y="${Y(v) + 4}" fill="#666B74" font-size="10" text-anchor="end">${fmtW(Math.round(v * 10) / 10)}</text>`; }).join('');
  const path = points.map((p, i) => `${i ? 'L' : 'M'}${X(i).toFixed(1)},${Y(p.y).toFixed(1)}`).join(' ');
  const area = `${path} L${X(points.length - 1).toFixed(1)},${H - B} L${X(0).toFixed(1)},${H - B} Z`;
  const step = Math.ceil(points.length / 6);
  const labels = points.map((p, i) => (i % step === 0 || i === points.length - 1) ? `<text x="${X(i)}" y="${H - 8}" fill="#666B74" font-size="10" text-anchor="middle">${p.x}</text>` : '').join('');
  const dots = points.map((p, i) => `<circle cx="${X(i)}" cy="${Y(p.y)}" r="3.5" fill="#E3B341"/>`).join('');
  return `<svg viewBox="0 0 ${W} ${H}"><defs><linearGradient id="ga" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#E3B341" stop-opacity=".28"/><stop offset="1" stop-color="#E3B341" stop-opacity="0"/></linearGradient></defs>${grid}<path d="${area}" fill="url(#ga)"/><path d="${path}" fill="none" stroke="#E3B341" stroke-width="2.2" stroke-linejoin="round"/>${dots}${labels}</svg>`;
}
function renderExHistory(name) {
  const ss = exSessions(name), info = exInfo(name) || {};
  const back = isWk() ? '#/w/ex' : (active() && active().cur != null && active().list[active().cur].name === name ? '#/w/ex' : '#/progress');
  const pts = ss.map((s) => ({ x: dShort(s.date), y: maxOf(s.sets) }));
  const vol = ss.map((s) => ({ x: dShort(s.date), y: tonnage(s.sets) }));
  view(`<div class="wk-top"><button class="ic-btn" onclick="go('${back}')">←</button><div class="mid"><div class="eyebrow">${esc(info.muscle || '')}</div><div class="ttl">${esc(name)}</div></div></div>
  <div class="pad" style="padding-top:6px">
    ${ss.length ? `<div class="stat-row"><div class="stat"><div class="num acc">${fmtW(prOf(name))}</div><div class="lbl">Рекорд, кг</div></div>
      <div class="stat"><div class="num">${fmtW(maxOf(ss[ss.length - 1].sets))}</div><div class="lbl">Последний</div></div>
      <div class="stat"><div class="num">${ss.length}</div><div class="lbl">Тренировок</div></div></div>
    <div class="lab">Максимальный вес, кг</div><div class="chart">${chartSvg(pts)}</div>
    ${ss.length > 1 ? `<div class="lab">Объём (вес × повторы), кг</div><div class="chart">${chartSvg(vol)}</div>` : ''}
    <div class="lab">Все подходы</div>
    <div class="list">${ss.slice().reverse().map((s) => `<div class="row"><div class="mid"><div class="t">${dFull(s.date)}</div><div class="s">${s.sets.map((x) => setStr(x)).join(' · ')}</div></div><div class="r"><div class="big">${fmtW(maxOf(s.sets))}</div><div class="s faint" style="font-size:10px">макс, кг</div></div></div>`).join('')}</div>`
    : '<div class="empty">По этому упражнению пока нет записей</div>'}
    <div class="gap24"></div></div>`);
}
function renderWorkoutDetail(id) {
  const w = hist().find((x) => x.id === id); if (!w) return go('#/progress');
  view(`<div class="wk-top"><button class="ic-btn" onclick="go('#/progress')">←</button><div class="mid"><div class="eyebrow">${dFull(w.start)}</div><div class="ttl">${esc(w.type)}</div></div></div>
  <div class="pad" style="padding-top:6px">
    <div class="note">Длительность <b>${w.end ? mmss((new Date(w.end) - new Date(w.start)) / 1000) : '—'}</b> · выполнено <b>${w.list.filter((x) => x.st === 'done').length} из ${w.list.length}</b>${w.imported ? ' · перенесено из Telegram-бота' : ''}</div>
    <div class="gap14"></div><div class="list">${w.list.map((x) => `<button class="row ${x.st === 'done' ? '' : 'skip'}" onclick="go('#/ex/${encodeURIComponent(x.name)}')"><div class="mark ${x.st === 'done' ? 'done' : 'skip'}">${x.st === 'done' ? '✓' : '↷'}</div><div class="mid"><div class="t">${esc(x.name)}</div>
      <div class="s">${x.sets.length ? x.sets.map(setStr).join(' · ') : 'пропущено'}</div></div>${(w.records || []).includes(x.name) ? '<span class="chip2 acc">PR</span>' : ''}</button>`).join('')}</div>
    <div class="gap24"></div><button class="btn btn-danger btn-sm" onclick="delWorkout('${w.id}')">Удалить тренировку</button><div class="gap24"></div></div>`);
}
function delWorkout(id) {
  if (!confirm('Удалить эту тренировку из истории? Это нельзя отменить.')) return;
  S.set('workouts', hist().filter((w) => w.id !== id)); go('#/progress');
}

// ---------- УПРАЖНЕНИЯ ----------
function renderLib() {
  const sec = TYPES.map((t) => {
    const ex = byType(t);
    return `<div class="lab">${esc(t)} · ${ex.length}</div><div class="list">${ex.map((e, k) => `<div class="row"><div class="th" style="${bg(e.photo)}" onclick="go('#/lib/${e.id}')"></div>
      <div class="mid" onclick="go('#/lib/${e.id}')"><div class="t">${esc(e.name)}</div><div class="s">${esc(e.muscle)}</div></div>
      <button class="mini" ${k === 0 ? 'disabled style="opacity:.3"' : ''} onclick="moveEx('${e.id}',-1)">↑</button><button class="mini" ${k === ex.length - 1 ? 'disabled style="opacity:.3"' : ''} onclick="moveEx('${e.id}',1)">↓</button></div>`).join('') || '<div class="faint" style="font-size:13px">Нет упражнений</div>'}</div>`;
  }).join('');
  view(`<div class="topbar"><div class="wordmark">УПРАЖНЕНИЯ</div></div>
  <div class="pad" style="padding-top:4px"><button class="btn btn-primary" onclick="go('#/lib/new')">+ Добавить упражнение</button>${sec}<div class="gap24"></div></div>`);
}
function moveEx(id, d) {
  const all = lib(), e = all.find((x) => x.id === id); if (!e) return;
  const grp = all.filter((x) => x.type === e.type).sort((a, b) => a.order - b.order);
  const i = grp.indexOf(e), j = i + d; if (j < 0 || j >= grp.length) return;
  [grp[i], grp[j]] = [grp[j], grp[i]];
  grp.forEach((x, k) => { x.order = k + 1; });
  S.set('lib', all); renderLib();
}
let _editPhoto = null;
function renderEdit(id) {
  const isNew = id === 'new';
  const e = isNew ? { name: '', type: TYPES[0], muscle: '', desc: '', yt: '', photo: '' } : lib().find((x) => x.id === id);
  if (!e) return go('#/lib');
  _editPhoto = e.photo || '';
  const pos = isNew ? '' : byType(e.type).indexOf(e) + 1;
  view(`<div class="wk-top"><button class="ic-btn" onclick="go('#/lib')">←</button><div class="mid"><div class="ttl">${isNew ? 'Новое упражнение' : 'Редактирование'}</div></div></div>
  <div class="pad" style="padding-top:4px">
    <div class="photo-prev ${_editPhoto ? 'has' : ''}" id="phPrev" style="${bg(_editPhoto)}">${_editPhoto ? '' : 'Нет фото'}</div>
    <div class="gap8"></div><div class="btn-row"><button class="btn btn-dark btn-sm" onclick="pickPhoto()">${_editPhoto ? 'Заменить фото' : 'Добавить фото'}</button><button class="btn btn-ghost btn-sm" onclick="clearPhoto()">Без фото</button></div>
    <div class="field"><label>Название</label><input id="fName" value="${esc(e.name)}" placeholder="Например: Жим гантелей лёжа"></div>
    <div class="field"><label>Тренировка</label><select id="fType">${TYPES.map((t) => `<option ${t === e.type ? 'selected' : ''}>${esc(t)}</option>`).join('')}</select></div>
    ${isNew ? '' : `<div class="field"><label>Позиция в тренировке</label><input id="fPos" type="number" inputmode="numeric" value="${pos}"></div>`}
    <div class="field"><label>Мышечная группа</label><input id="fMuscle" value="${esc(e.muscle)}" placeholder="Грудь, спина, бицепс…"></div>
    <div class="field"><label>Техника</label><textarea id="fDesc" placeholder="Как правильно выполнять">${esc(e.desc)}</textarea></div>
    <div class="field"><label>Ссылка на видео (необязательно)</label><input id="fYt" value="${esc(e.yt)}" placeholder="Пусто — поиск на YouTube по названию"></div>
    <div class="gap14"></div><button class="btn btn-primary" onclick="saveEx('${isNew ? '' : e.id}')">Сохранить</button>
    ${isNew ? '' : `<div class="gap8"></div><button class="btn btn-danger btn-sm" onclick="deleteEx('${e.id}')">Удалить упражнение</button>`}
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
    img.onerror = () => alert('Не получилось открыть картинку');
    img.src = url;
  };
  inp.click();
}
function clearPhoto() { _editPhoto = ''; const p = $('#phPrev'); p.style.backgroundImage = ''; p.textContent = 'Нет фото'; p.classList.remove('has'); }
function saveEx(id) {
  const name = $('#fName').value.trim().replace(/\s+/g, ' ');
  if (!name) { toast('Введи название'); return; }
  const all = lib();
  if (all.some((x) => x.name.toLowerCase() === name.toLowerCase() && x.id !== id)) { alert('Упражнение с таким названием уже есть'); return; }
  const type = $('#fType').value;
  let e = id ? all.find((x) => x.id === id) : null;
  const oldName = e ? e.name : null, oldType = e ? e.type : null;
  if (!e) { e = { id: 'x' + Date.now(), order: 999 }; all.push(e); }
  Object.assign(e, { name, type, muscle: $('#fMuscle').value.trim(), desc: $('#fDesc').value.trim(), yt: $('#fYt').value.trim(), photo: _editPhoto || '' });
  // порядок внутри тренировки
  const grp = all.filter((x) => x.type === type && x !== e).sort((a, b) => a.order - b.order);
  let pos = $('#fPos') && oldType === type ? parseInt($('#fPos').value, 10) : grp.length + 1;
  if (!(pos >= 1)) pos = grp.length + 1;
  grp.splice(Math.min(pos - 1, grp.length), 0, e);
  grp.forEach((x, k) => { x.order = k + 1; });
  S.set('lib', all);
  // переименование — история остаётся привязанной к упражнению
  if (oldName && oldName !== name) {
    const ws = hist(); ws.forEach((w) => { w.list.forEach((x) => { if (x.name === oldName) x.name = name; }); w.records = (w.records || []).map((r) => (r === oldName ? name : r)); });
    S.set('workouts', ws);
    const a = active(); if (a) { a.list.forEach((x) => { if (x.name === oldName) x.name = name; }); saveActive(a); }
  }
  toast('Сохранено'); go('#/lib');
}
function deleteEx(id) {
  const e = lib().find((x) => x.id === id); if (!e) return;
  if (!confirm(`Удалить «${e.name}» из тренировки? История подходов по нему сохранится.`)) return;
  S.set('lib', lib().filter((x) => x.id !== id)); go('#/lib');
}

// ---------- НАСТРОЙКИ ----------
function renderSettings() {
  const sc = sched(), st = settings();
  const opts = [...TYPES, 'Отдых', 'Анализ'];
  const seg = (key, vals, fmt) => `<div class="seg">${vals.map((v) => `<button class="${st[key] === v ? 'on' : ''}" onclick="setSetting('${key}',${JSON.stringify(v)})">${fmt ? fmt(v) : v}</button>`).join('')}</div>`;
  let used = 0; try { for (let i = 0; i < localStorage.length; i++) { const k = localStorage.key(i); used += k.length + (localStorage.getItem(k) || '').length; } } catch {}
  view(`<div class="topbar"><div class="wordmark">НАСТРОЙКИ</div></div>
  <div class="pad" style="padding-top:4px">
    <div class="lab">Расписание недели</div>
    ${DOW.map((d, i) => `<div class="sched-row"><span class="d">${d}</span><select onchange="setSched(${i},this.value)">${opts.map((o) => `<option ${o === sc[i] ? 'selected' : ''}>${esc(o)}</option>`).join('')}</select></div>`).join('')}
    <div class="lab">Таймер отдыха между подходами</div>${seg('rest', [60, 90, 120, 150, 180, 240], (v) => v < 120 ? v + ' с' : (v / 60 % 1 ? (v / 60).toFixed(1).replace('.', ',') : v / 60) + ' мин')}
    <div class="lab">Подходов в упражнении</div>${seg('sets', [2, 3, 4, 5])}
    <div class="lab">Шаг веса (кнопки − / +)</div>${seg('step', [1, 1.25, 2.5, 5], (v) => fmtW(v) + ' кг')}
    <div class="lab">Разминка перед тренировкой</div>${seg('warmup', [true, false], (v) => v ? 'Обязательна' : 'Не спрашивать')}
    <div class="lab">Данные</div>
    <div class="note">Все тренировки и веса хранятся только на этом телефоне, интернет не нужен. При удалении приложения данные стираются — время от времени делай резервную копию. Занято ≈ ${Math.round(used / 1024)} КБ.</div>
    <div class="gap8"></div><button class="btn btn-dark" onclick="exportCSV()">Экспорт журнала в Excel</button>
    <div class="gap8"></div><button class="btn btn-dark" onclick="backupExport()">Резервная копия</button>
    <div class="gap8"></div><button class="btn btn-ghost" onclick="backupImport()">Восстановить из копии</button>
    <div class="gap8"></div><button class="btn btn-danger btn-sm" onclick="resetAll()">Стереть всю историю</button>
    <div class="gap24"></div><div class="faint center" style="font-size:11px">IRON 1.0 · по мотивам fitness_bot</div><div class="gap24"></div>
  </div>`);
}
function setSched(i, v) { const sc = sched().slice(); sc[i] = v; S.set('schedule', sc); toast('Расписание сохранено'); }
function setSetting(k, v) { const st = S.get('settings', {}); st[k] = v; S.set('settings', st); renderSettings(); }
function resetAll() {
  if (!confirm('Стереть всю историю тренировок? Упражнения и настройки останутся.')) return;
  if (!confirm('Точно? Это нельзя отменить.')) return;
  S.set('workouts', []); S.del('active'); stopRest(); go('#/');
}

// ---------- файлы: экспорт, копия ----------
function u8ToB64(u8) { let s = ''; for (let i = 0; i < u8.length; i += 0x8000) s += String.fromCharCode.apply(null, u8.subarray(i, i + 0x8000)); return btoa(s); }
function saveFile(name, mime, text) {
  const u8 = new TextEncoder().encode(text);
  if (window.Android && Android.saveFileB64) {
    const res = Android.saveFileB64(name, mime, u8ToB64(u8));
    alert(res === 'ok' ? 'Файл сохранён в «Загрузки/IRON»:\n' + name : 'Не удалось сохранить файл: ' + res);
    return;
  }
  const url = URL.createObjectURL(new Blob([u8], { type: mime }));
  const a = document.createElement('a'); a.href = url; a.download = name; document.body.appendChild(a); a.click(); a.remove();
  setTimeout(() => URL.revokeObjectURL(url), 1000);
}
function exportCSV() {
  const ws = hist().filter((w) => w.status === 'completed').sort((a, b) => (a.start < b.start ? -1 : 1));
  if (!ws.length) { alert('Пока нечего экспортировать — заверши хотя бы одну тренировку.'); return; }
  const q = (v) => { const s = String(v ?? '').replace(/"/g, '""'); return /[";\n]/.test(s) ? `"${s}"` : s; };
  const rows = [['Дата', 'День недели', 'Тренировка', 'Упражнение', 'Мышцы', 'Подход', 'Вес (кг)', 'Повторы', 'Макс за день (кг)', 'Рекорд']];
  for (const w of ws) {
    const d = new Date(w.start);
    for (const x of w.list) {
      if (x.st !== 'done') continue;
      x.sets.forEach((s, i) => rows.push([d.toLocaleDateString('ru-RU'), DOW_FULL[wdIdx(d)], w.type, x.name, x.muscle, i + 1, String(s.w).replace('.', ','), s.r, i === 0 ? String(maxOf(x.sets)).replace('.', ',') : '', i === 0 && (w.records || []).includes(x.name) ? 'да' : '']));
    }
  }
  saveFile(`IRON-журнал-${new Date().toISOString().slice(0, 10)}.csv`, 'text/csv', '﻿' + rows.map((r) => r.map(q).join(';')).join('\r\n'));
}
function backupExport() {
  const o = {};
  for (let i = 0; i < localStorage.length; i++) { const k = localStorage.key(i); if (k && k.indexOf(P) === 0) o[k] = localStorage.getItem(k); }
  saveFile(`IRON-копия-${new Date().toISOString().slice(0, 10)}.json`, 'application/json', JSON.stringify({ app: 'IRON', v: 1, saved: new Date().toISOString(), data: o }));
}
function backupImport() {
  const inp = document.createElement('input'); inp.type = 'file';
  inp.onchange = () => {
    const f = inp.files && inp.files[0]; if (!f) return;
    f.text().then((t) => {
      let j; try { j = JSON.parse(t); } catch { alert('Это не файл резервной копии IRON'); return; }
      const data = j && j.app === 'IRON' && j.data;
      if (!data || !Object.keys(data).length) { alert('В файле нет данных IRON'); return; }
      if (!confirm('Заменить все данные на телефоне данными из копии от ' + (j.saved ? new Date(j.saved).toLocaleString('ru-RU') : '?') + '?')) return;
      Object.keys(localStorage).filter((k) => k.indexOf(P) === 0).forEach((k) => localStorage.removeItem(k));
      Object.entries(data).forEach(([k, v]) => { if (k.indexOf(P) === 0) localStorage.setItem(k, v); });
      alert('Данные восстановлены'); location.hash = '#/'; location.reload();
    });
  };
  inp.click();
}

// ---------- модалка ----------
function modal(html) { $('#modal-root').innerHTML = `<div class="modal-bg" onclick="if(event.target===this)closeModal()"><div class="modal">${html}</div></div>`; }
function closeModal() { const m = $('#modal-root'); if (m && m.innerHTML) { m.innerHTML = ''; return true; } return false; }

// ---------- системная кнопка «Назад» (Android) ----------
window.__androidBack = function () {
  if (closeModal()) return;
  const h = location.hash || '#/';
  const map = [['#/w/ex', '#/w'], ['#/w/warm', '#/w'], ['#/w', '#/'], ['#/done/', '#/'], ['#/h/', '#/progress'], ['#/lib/', '#/lib']];
  if (h.startsWith('#/ex/')) { const a = active(); go(a && a.cur != null ? '#/w/ex' : '#/progress'); return; }
  for (const [p, to] of map) if (h === p || (p.endsWith('/') && h.startsWith(p))) { go(to); return; }
  if (h !== '#/' && h !== '#' && h !== '') { go('#/'); return; }
  if (window.Android) Android.exit();
};

// ---------- старт ----------
seed();
window.addEventListener('hashchange', route);
route();
tick();
// незавершённая тренировка после перезапуска приложения
(function resume() {
  const a = active(); const h = location.hash || '#/';
  if (a && !h.startsWith('#/w')) toast('Есть незавершённая тренировка — она на главном экране');
})();
