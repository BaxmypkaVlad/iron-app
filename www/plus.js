/* IRON 1.19 — готовые программы, «собери тренировку», экран техники со схемой мышц,
   свайпы, перетаскивание, отклик на нажатия. Подключается после app.js. */
'use strict';

// ---------- общие помощники ----------
const dbByName = (n) => DB().find((x) => x.n === n);
// добавить упражнение из базы в библиотеку (или найти уже добавленное) по номеру k
function ensureDbK(k) {
  const e = DB()[k]; if (!e) return null;
  const all = lib();
  let ex = all.find((x) => x.src === e.id) || all.find((x) => x.name === e.ru);
  if (ex) return ex;
  ex = { id: uid('x'), name: e.ru, muscle: musRu(e.m), desc: e.i.join('\n'), yt: '', photo: dbImg(e.k, 0), photo2: e.im > 1 ? dbImg(e.k, 1) : '', src: e.id, note: '', goal: '' };
  all.push(ex); S.set('lib', all);
  return ex;
}
function haptic(ms = 8) { try { if (settings().haptic !== false && navigator.vibrate) navigator.vibrate(ms); } catch {} }

// ---------- ГОТОВЫЕ ПРОГРАММЫ ----------
// упражнения — по английскому названию из базы; «+» в конце — суперсет со следующим
const TPL = [
  { id: 'fb', name: 'Фулбади 3 раза в неделю', lv: 'Новичок / средний', days: 3, desc: 'Всё тело за тренировку, две чередующиеся тренировки A и B. Лучший вариант, если в зал 3 раза в неделю.',
    progs: [
      { n: 'Фулбади A', x: ['Barbell Squat', 'Barbell Bench Press - Medium Grip', 'Bent Over Barbell Row', 'Dumbbell Shoulder Press', 'Lying Leg Curls', 'Barbell Curl+', 'Triceps Pushdown'] },
      { n: 'Фулбади B', x: ['Romanian Deadlift', 'Incline Dumbbell Press', 'Wide-Grip Lat Pulldown', 'Leg Press', 'Side Lateral Raise', 'Hammer Curls+', 'EZ-Bar Skullcrusher'] },
    ], sched: [0, 'rest', 1, 'rest', 0, 'rest', 'rest'] },
  { id: 'ul', name: 'Верх / низ (4 дня)', lv: 'Средний', days: 4, desc: 'Верх тела и ноги по очереди. Каждая мышца дважды в неделю — хороший рост силы и массы.',
    progs: [
      { n: 'Верх A', x: ['Barbell Bench Press - Medium Grip', 'Bent Over Barbell Row', 'Standing Military Press', 'Wide-Grip Lat Pulldown', 'Barbell Curl+', 'Triceps Pushdown'] },
      { n: 'Низ A', x: ['Barbell Squat', 'Romanian Deadlift', 'Leg Extensions', 'Lying Leg Curls', 'Standing Calf Raises'] },
      { n: 'Верх B', x: ['Incline Dumbbell Press', 'Seated Cable Rows', 'Dumbbell Shoulder Press', 'Pullups', 'Side Lateral Raise', 'Hammer Curls+', 'EZ-Bar Skullcrusher'] },
      { n: 'Низ B', x: ['Leg Press', 'Barbell Hip Thrust', 'Dumbbell Lunges', 'Lying Leg Curls', 'Seated Calf Raise'] },
    ], sched: [0, 1, 'rest', 2, 3, 'rest', 'rest'] },
  { id: 'ppl', name: 'Тяни · толкай · ноги', lv: 'Средний', days: 3, desc: 'Классический сплит: жимы (грудь, плечи, трицепс), тяги (спина, бицепс) и ноги отдельными днями.',
    progs: [
      { n: 'Толкай', x: ['Barbell Bench Press - Medium Grip', 'Incline Dumbbell Press', 'Seated Dumbbell Press', 'Side Lateral Raise', 'Triceps Pushdown+', 'Standing Dumbbell Triceps Extension'] },
      { n: 'Тяни', x: ['Pullups', 'Bent Over Barbell Row', 'Seated Cable Rows', 'Face Pull', 'Barbell Curl+', 'Hammer Curls'] },
      { n: 'Ноги', x: ['Barbell Squat', 'Romanian Deadlift', 'Leg Press', 'Lying Leg Curls', 'Standing Calf Raises'] },
    ], sched: [0, 'rest', 1, 'rest', 2, 'rest', 'rest'] },
  { id: 'str', name: 'Сила: база', lv: 'Средний', days: 3, desc: 'Мало упражнений, тяжёлые базовые движения. Ставь 5 подходов в настройках и прибавляй понемногу каждую тренировку.',
    progs: [
      { n: 'Сила A', x: ['Barbell Squat', 'Barbell Bench Press - Medium Grip', 'Bent Over Barbell Row'] },
      { n: 'Сила B', x: ['Barbell Squat', 'Standing Military Press', 'Barbell Deadlift'] },
    ], sched: [0, 'rest', 1, 'rest', 0, 'rest', 'rest'] },
  { id: 'home', name: 'Дома с гантелями', lv: 'Новичок', days: 3, desc: 'Нужны только гантели и пол. Подходит для отпуска, командировки или когда не успеваешь в зал.',
    progs: [
      { n: 'Дом A', x: ['Goblet Squat', 'Dumbbell Bench Press', 'One-Arm Dumbbell Row', 'Dumbbell Shoulder Press', 'Dumbbell Bicep Curl+', 'Tricep Dumbbell Kickback', 'Plank'] },
      { n: 'Дом B', x: ['Dumbbell Lunges', 'Pushups', 'Bent Over Two-Dumbbell Row', 'Stiff-Legged Dumbbell Deadlift', 'Side Lateral Raise+', 'Hammer Curls', 'Butt Lift (Bridge)'] },
    ], sched: [0, 'rest', 1, 'rest', 0, 'rest', 'rest'] },
];
const tplItems = (pr) => pr.x.map((s) => ({ n: s.replace(/\+$/, ''), ss: /\+$/.test(s) })).map((o) => ({ ...o, e: dbByName(o.n) })).filter((o) => o.e);
function renderTpl() {
  view(`<div class="wk-top"><button class="ic-btn" onclick="go('#/lib')">←</button><div class="mid"><div class="eyebrow">Готовые программы</div><div class="ttl">Выбери и начни</div></div></div>
  <div class="pad" style="padding-top:4px">
    <div class="faint" style="font-size:13px">Программа добавит свои тренировки к твоим. Расписание можно поменять на её — или оставить своё.</div>
    <div class="gap8"></div><div class="list">${TPL.map((t) => {
      const ph = tplItems(t.progs[0])[0];
      return `<button class="tpl-card" onclick="tplModal('${t.id}')"><div class="th" style="background-color:#fff;${ph ? bg(dbImg(ph.e.k)) : ''}"></div>
        <div class="mid"><div class="t">${esc(t.name)}</div><div class="s">${t.days} дн/нед · ${esc(t.lv)} · ${t.progs.map((p) => esc(p.n)).join(', ')}</div><div class="d">${esc(t.desc)}</div></div></button>`;
    }).join('')}</div>
    <div class="gap14"></div><button class="btn btn-dark" onclick="go('#/gen')">🎲 Собрать тренировку за меня</button>
    <div class="gap24"></div></div>`);
}
function tplModal(id) {
  const t = TPL.find((x) => x.id === id); if (!t) return;
  const days = t.sched.map((v, k) => (v === 'rest' ? '' : `${DOW[k]} — ${t.progs[v].n}`)).filter(Boolean).join(' · ');
  modal(`<h2>${esc(t.name)}</h2><div class="faint" style="font-size:13px;margin-top:6px">${esc(t.desc)}</div>
    ${t.progs.map((p) => `<div class="lab">${esc(p.n)}</div><div class="list">${tplItems(p).map((o, i) => `<div class="row" onclick="techModal(${o.e.k})"><div class="th" style="background-color:#fff;${bg(dbImg(o.e.k))}"></div><div class="mid"><div class="t">${i + 1}. ${esc(o.e.ru)}${o.ss ? ' <span class="acc">⛓</span>' : ''}</div><div class="s">${esc(musRu(o.e.m))}</div></div></div>`).join('')}</div>`).join('')}
    <div class="lab">Расписание программы</div><div class="note" style="font-size:13px">${days}</div>
    <label class="chk"><input type="checkbox" id="tplSched" checked> Поставить это расписание вместо моего</label>
    <div class="gap14"></div><button class="btn btn-primary" onclick="tplInstall('${id}')">Добавить программу</button>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Отмена</button>`);
}
function tplInstall(id) {
  const t = TPL.find((x) => x.id === id); if (!t) return;
  const useSched = !!($('#tplSched') || {}).checked;
  const ps = progs(), made = [];
  for (const pr of t.progs) {
    const items = tplItems(pr).map((o) => ({ id: ensureDbK(o.e.k).id, ss: o.ss }));
    if (items.length) items[items.length - 1].ss = false;
    let name = pr.n, n = 2; while (ps.some((p) => p.name === name)) name = `${pr.n} (${n++})`;
    const p = { id: uid('p'), name, items }; ps.push(p); made.push(p);
  }
  S.set('programs', ps);
  if (useSched) {
    const old = sched();
    S.set('schedule', t.sched.map((v, k) => (v === 'rest' ? (old[k] === 'analysis' ? 'analysis' : 'rest') : made[v].id)));
    S.set('moves', {});
    cycRestart();
    scheduleReminders();
  }
  closeModal(); haptic(20);
  toast(useSched ? `«${t.name}» добавлена и стоит в расписании` : `Добавлено тренировок: ${made.length}`);
  go(useSched ? '#/' : '#/lib');
}

// ---------- СОБЕРИ ТРЕНИРОВКУ ----------
const GEN_G = [['Грудь', ['chest']], ['Спина', ['lats', 'middle back', 'lower back', 'traps']], ['Плечи', ['shoulders']], ['Ноги', ['quadriceps', 'hamstrings', 'glutes', 'calves']],
  ['Бицепс', ['biceps']], ['Трицепс', ['triceps']], ['Пресс', ['abdominals']]];
const GEN_EQ = [['barbell', 'Штанга'], ['dumbbell', 'Гантели'], ['cable', 'Блок'], ['machine', 'Тренажёр'], ['body only', 'Свой вес'], ['kettlebells', 'Гири'], ['e-z curl bar', 'EZ-гриф']];
const GEN_PRESET = { 'Всё тело': ['Грудь', 'Спина', 'Ноги', 'Плечи'], 'Верх': ['Грудь', 'Спина', 'Плечи', 'Бицепс', 'Трицепс'], 'Низ': ['Ноги', 'Пресс'], 'Руки': ['Бицепс', 'Трицепс', 'Плечи'] };
const GEN_MIN = [[30, 4], [45, 5], [60, 6], [75, 8]];
// популярные упражнения — им приоритет, чтобы не попадались экзотические
const GEN_POP = new Set(TPL.flatMap((t) => t.progs.flatMap((p) => p.x.map((s) => s.replace(/\+$/, '')))).concat(['Barbell Full Squat', 'Hack Squat', 'Smith Machine Squat', 'Dumbbell Flyes', 'Cable Crossover', 'Butterfly', 'Machine Bench Press', 'Dips - Chest Version', 'Dips - Triceps Version', 'Chin-Up', 'Close-Grip Front Lat Pulldown', 'Straight-Arm Pulldown', 'Barbell Shrug', 'Dumbbell Shrug', 'Arnold Dumbbell Press', 'Front Dumbbell Raise', 'Reverse Flyes', 'Reverse Machine Flyes', 'Incline Dumbbell Curl', 'Close-Grip Barbell Bench Press', 'Dumbbell Step Ups', 'Barbell Lunge', 'Hanging Leg Raise', 'Cable Crunch', 'Crunches', 'Inverted Row', 'One-Arm Kettlebell Swings', 'Seated Bent-Over Rear Delt Raise']));
const genPrefs = () => ({ g: ['Грудь', 'Спина'], eq: ['barbell', 'dumbbell', 'cable', 'machine', 'body only'], min: 60, ...S.get('gen', {}) });
let _gen = null; // { list: [k], ... }
function genPool(pf) {
  const gm = new Set(pf.g.flatMap((g) => (GEN_G.find((x) => x[0] === g) || [0, []])[1]));
  const libSrc = inLibSrc();
  return DB().filter((e) => (e.cat === 'strength' || e.cat === 'powerlifting') && pf.eq.includes(e.eq) && gm.has(e.m[0]))
    .map((e) => {
      const mine = libSrc.has(e.id);
      const done = mine && exSessions((lib().find((x) => x.src === e.id) || {}).name || '').length;
      return { e, score: (GEN_POP.has(e.n) ? 5 : 0) + (mine ? 2 : 0) + (done ? 2 : 0) + (e.mech === 'compound' ? 1.5 : 0) + (e.lv === 'expert' ? -3 : 0) + Math.random() * 3 };
    });
}
const genGroupOf = (e) => (GEN_G.find((g) => g[1].includes(e.m[0])) || ['?'])[0];
function genBuild(keepIdx) {
  const pf = genPrefs(), n = (GEN_MIN.find((x) => x[0] === pf.min) || [60, 6])[1];
  if (!pf.g.length || !pf.eq.length) { _gen = { list: [] }; return; }
  const pool = genPool(pf).filter((o) => o.score > 2.5 || pf.g.length > 3).sort((a, b) => b.score - a.score);
  // мышцы, которые на этой неделе нагружены меньше, идут первыми
  const now = Date.now(), wk = muscleSets(now - 7 * 864e5, now + 1);
  const order = pf.g.slice().sort((a, b) => (wk[a] || 0) - (wk[b] || 0));
  const keep = keepIdx ? (_gen && _gen.list || []).filter((k, i) => keepIdx.includes(i)) : [];
  const chosen = keep.map((k) => DB()[k]).filter(Boolean);
  const big = (g) => ['Грудь', 'Спина', 'Ноги'].includes(g);
  const slots = []; let r = 0;
  while (slots.length < n && r < 10) { for (const g of order) { if (slots.length >= n) break; const cnt = slots.filter((x) => x === g).length; if (g === 'Пресс' && cnt >= 1) continue; if (r === 0 || big(g) || (r % 2 === 1 && cnt < 2)) slots.push(g); } r++; }
  for (const g of slots.slice(chosen.length)) {
    const usedM = new Set(chosen.map((e) => e.m[0]));
    const c = pool.filter((o) => genGroupOf(o.e) === g && !chosen.includes(o.e))
      .map((o) => ({ ...o, s2: o.score - (usedM.has(o.e.m[0]) ? 2.5 : 0) - (chosen.some((e) => e.eq === o.e.eq && e.m[0] === o.e.m[0]) ? 3 : 0)
        - (chosen.some((e) => e.m[0] === o.e.m[0] && e.mech === 'compound' && o.e.mech === 'compound') ? 3 : 0) }))
      .sort((a, b) => b.s2 - a.s2)[0];
    if (c) chosen.push(c.e);
  }
  // базовые — в начало, пресс — в конец
  const rank = (e) => (e.m[0] === 'abdominals' ? 3 : e.mech === 'compound' ? 0 : ['biceps', 'triceps', 'calves'].includes(e.m[0]) ? 2 : 1);
  chosen.sort((a, b) => rank(a) - rank(b));
  _gen = { list: chosen.map((e) => e.k) };
}
function genToggle(kind, v) {
  const pf = genPrefs();
  if (kind === 'preset') pf.g = GEN_PRESET[v].slice();
  else if (kind === 'min') pf.min = v;
  else { const arr = pf[kind]; const i = arr.indexOf(v); if (i >= 0) arr.splice(i, 1); else arr.push(v); }
  S.set('gen', pf); genBuild(); renderGen();
}
function genReroll(i) {
  const pf = genPrefs(); if (!_gen || !_gen.list[i] && _gen.list[i] !== 0) return;
  const cur = DB()[_gen.list[i]], g = genGroupOf(cur);
  const c = genPool(pf).filter((o) => genGroupOf(o.e) === g && !_gen.list.includes(o.e.k) && o.score > 3).sort((a, b) => b.score - a.score);
  if (!c.length) { toast('Больше вариантов нет — добавь инвентарь'); return; }
  _gen.list[i] = c[Math.floor(Math.random() * Math.min(4, c.length))].e.k; haptic(); renderGen();
}
function genRemove(i) { _gen.list.splice(i, 1); renderGen(); }
function genName() {
  const ms = [...new Set(_gen.list.map((k) => genGroupOf(DB()[k])))];
  return 'Микс: ' + (ms.length > 3 ? 'всё тело' : ms.join(' + ').toLowerCase());
}
function renderGen() {
  if (!_gen) genBuild();
  const pf = genPrefs();
  const chip = (kind, v, l, on) => `<button class="${on ? 'on' : ''}" onclick='genToggle("${kind}",${JSON.stringify(v)})'>${l}</button>`;
  const now = Date.now(), wk = muscleSets(now - 7 * 864e5, now + 1);
  const rows = _gen.list.map((k, i) => { const e = DB()[k]; return `<div class="row"><div class="th" style="background-color:#fff;${bg(dbImg(k))}" onclick="techModal(${k})"></div>
    <div class="mid" onclick="techModal(${k})"><div class="t">${i + 1}. ${esc(e.ru)}</div><div class="s">${esc(musRu(e.m))} · ${esc(EQ_RU[e.eq] || e.eq)}</div></div>
    <button class="mini" onclick="genReroll(${i})" title="Другое">↻</button><button class="mini" onclick="genRemove(${i})">×</button></div>`; }).join('');
  view(`<div class="wk-top"><button class="ic-btn" onclick="history.length>1?history.back():go('#/')">←</button><div class="mid"><div class="eyebrow">Собери тренировку</div><div class="ttl">Микс на сегодня</div></div></div>
  <div class="pad" style="padding-top:4px">
    <div class="lab" style="margin-top:4px">Быстрый выбор</div><div class="seg">${Object.keys(GEN_PRESET).map((p) => chip('preset', p, p, GEN_PRESET[p].length === pf.g.length && GEN_PRESET[p].every((g) => pf.g.includes(g)))).join('')}</div>
    <div class="lab">Мышцы</div><div class="seg">${GEN_G.map(([g]) => chip('g', g, g + (wk[g] ? ` <span class="sub">${wk[g]}</span>` : ''), pf.g.includes(g))).join('')}</div>
    <div class="faint" style="font-size:11px;margin-top:6px">Цифра — подходов на эту мышцу за 7 дней. Менее нагруженные идут первыми.</div>
    <div class="lab">Инвентарь</div><div class="seg">${GEN_EQ.map(([v, l]) => chip('eq', v, l, pf.eq.includes(v))).join('')}</div>
    <div class="lab">Время</div><div class="seg">${GEN_MIN.map(([m, n]) => chip('min', m, `${m} мин · ${n} упр.`, pf.min === m)).join('')}</div>
    <div class="section-h"><div class="eyebrow">Тренировка · ${_gen.list.length} упр.</div><a class="eyebrow acc" style="text-decoration:none" onclick="haptic();genBuild();renderGen()">🎲 Перемешать</a></div>
    <div class="list">${rows || '<div class="empty">Выбери хотя бы одну мышцу и инвентарь</div>'}</div>
    <div class="faint" style="font-size:11px;margin-top:6px">↻ — заменить упражнение, нажми на упражнение — посмотреть технику.</div>
    <div class="gap14"></div><button class="btn btn-primary" ${_gen.list.length ? '' : 'disabled'} onclick="genStart()">Начать тренировку</button>
    <div class="gap8"></div><button class="btn btn-dark btn-sm" ${_gen.list.length ? '' : 'disabled'} onclick="genSave()">Сохранить как мою тренировку</button>
    <div class="gap24"></div></div>`);
}
function genStart() {
  if (active()) { go('#/w'); return; }
  if (!_gen || !_gen.list.length) return;
  const items = _gen.list.map((k) => ({ id: ensureDbK(k).id, ss: false }));
  newWorkout(genName(), items); haptic(20); go('#/w');
}
async function genSave() {
  if (!_gen || !_gen.list.length) return;
  const name = await askText('Название тренировки', genName()); if (!name || !_gen) return;
  const ps = progs(); const p = { id: uid('p'), name: name.trim(), items: _gen.list.map((k) => ({ id: ensureDbK(k).id, ss: false })) };
  ps.push(p); S.set('programs', ps); toast('Сохранено. Назначить день — в «Настройках»'); go('#/prog/' + p.id);
}

// ---------- ЭКРАН ТЕХНИКИ: анимация, схема мышц, шаги ----------
// схема тела: прямоугольники-«мышцы», спереди и сзади
const MAP_F = [['neck', 46, 18, 8, 8], ['traps', 36, 24, 28, 6], ['shoulders', 24, 28, 12, 12], ['shoulders', 64, 28, 12, 12], ['chest', 37, 30, 26, 14],
  ['biceps', 22, 41, 9, 15], ['biceps', 69, 41, 9, 15], ['forearms', 19, 57, 8, 17], ['forearms', 73, 57, 8, 17], ['abdominals', 40, 45, 20, 23],
  ['adductors', 44, 70, 12, 14], ['quadriceps', 34, 70, 12, 28], ['quadriceps', 54, 70, 12, 28], ['calves', 35, 102, 10, 22], ['calves', 55, 102, 10, 22]];
const MAP_B = [['neck', 46, 18, 8, 8], ['traps', 34, 24, 32, 12], ['shoulders', 24, 28, 12, 12], ['shoulders', 64, 28, 12, 12], ['triceps', 22, 41, 9, 15], ['triceps', 69, 41, 9, 15],
  ['forearms', 19, 57, 8, 17], ['forearms', 73, 57, 8, 17], ['lats', 34, 36, 10, 20], ['lats', 56, 36, 10, 20], ['middle back', 44, 36, 12, 16], ['lower back', 41, 53, 18, 12],
  ['glutes', 36, 66, 28, 12], ['abductors', 32, 66, 4, 12], ['abductors', 64, 66, 4, 12], ['hamstrings', 34, 79, 12, 21], ['hamstrings', 54, 79, 12, 21], ['calves', 35, 102, 10, 22], ['calves', 55, 102, 10, 22]];
function bodySvg(parts, prim, sec, label) {
  const fill = (m) => (prim.includes(m) ? 'var(--accent)' : sec.includes(m) ? 'rgba(227,179,65,.4)' : '#2c3036');
  return `<svg viewBox="0 0 100 128" class="body-svg"><circle cx="50" cy="9" r="8" fill="#2c3036"/>${parts.map(([m, x, y, w, h]) => `<rect x="${x}" y="${y}" width="${w}" height="${h}" rx="4" fill="${fill(m)}"/>`).join('')}<text x="50" y="127" text-anchor="middle" font-size="7" fill="#666B74">${label}</text></svg>`;
}
function musMap(prim, sec) {
  return `<div class="musmap">${bodySvg(MAP_F, prim, sec, 'СПЕРЕДИ')}${bodySvg(MAP_B, prim, sec, 'СЗАДИ')}</div>
    <div class="chips" style="justify-content:center">${prim.map((m) => `<span class="chip2 acc">${esc(MUS_RU[m] || m)}</span>`).join('')}${sec.map((m) => `<span class="chip2">${esc(MUS_RU[m] || m)}</span>`).join('')}</div>`;
}
// мышцы по русскому названию группы — для своих упражнений без связи с базой
const RU_MUS = Object.fromEntries(Object.entries(MUS_RU).map(([k, v]) => [v.toLowerCase(), k]));
function guessMus(text) {
  const t = String(text || '').toLowerCase(), out = [];
  for (const [ru, en] of Object.entries(RU_MUS)) if (t.includes(ru.slice(0, 5))) out.push(en);
  if (/спин/.test(t) && !out.length) out.push('lats', 'middle back');
  if (/ног/.test(t) && !out.length) out.push('quadriceps', 'hamstrings');
  if (/груд/.test(t) && !out.includes('chest')) out.push('chest');
  return out;
}
let _tech = null;
function techModal(k, libId) {
  let e = k != null && k !== '' ? DB()[k] : null, mine = libId ? exById(libId) : null;
  if (!e && mine && mine.src) e = DB().find((x) => x.id === mine.src);
  if (!e && !mine) return;
  const name = mine ? mine.name : e.ru;
  const f0 = e ? dbImg(e.k, 0) : mine.photo, f1 = e ? (e.im > 1 ? dbImg(e.k, 1) : '') : mine.photo2;
  const prim = e ? e.m : guessMus(mine.muscle), sec = e ? e.s : [];
  const steps = e ? e.i : String(mine.desc || '').split(/\n+/).filter(Boolean);
  const yt = (mine && mine.yt) || 'https://www.youtube.com/results?search_query=' + encodeURIComponent(name + ' техника');
  _tech = { play: true, sp: 1, f: 0 };
  modal(`<div class="tech-v">
    <div class="tech-top"><div><div class="eyebrow">Техника</div><h2 style="font-size:22px">${esc(name)}</h2></div><button class="ic-btn" onclick="techClose()">×</button></div>
    <div class="tech-anim ${f0 ? '' : 'nophoto'}" id="techAnim" onclick="techTap()">
      ${f0 ? `<div class="fr" style="${bg(f0)}"></div>` : '<div class="faint" style="padding:60px 0;text-align:center">Нет картинки</div>'}${f1 ? `<div class="fr fr2" id="techF2" style="${bg(f1)}"></div>` : ''}
      ${f1 ? '<div class="tech-ph" id="techPh">старт</div>' : ''}</div>
    ${f1 ? `<div class="seg tech-ctl"><button id="techPlay" class="on" onclick="techPlay()">❚❚ Пауза</button>${[[0.6, 'Медленно'], [1, 'Норм'], [1.7, 'Быстро']].map(([s, l]) => `<button data-sp="${s}" class="${s === 1 ? 'on' : ''}" onclick="techSpeed(${s})">${l}</button>`).join('')}</div>
      <div class="faint" style="font-size:11px;margin-top:6px;text-align:center">На паузе нажимай на картинку — переключай старт / финиш</div>` : ''}
    ${prim.length ? `<div class="lab">Работают мышцы</div>${musMap(prim, sec)}` : ''}
    ${steps.length ? `<div class="lab">Как выполнять${e && !mine ? ' (на английском)' : ''}</div><div class="note"><ol style="margin:0;padding-left:18px;line-height:1.55">${steps.map((s) => `<li>${esc(s)}</li>`).join('')}</ol></div>` : ''}
    <div class="gap14"></div><button class="btn btn-dark" onclick="openUrl('${esc(yt).replace(/'/g, '%27')}')">▶ Видео на YouTube</button>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="techClose()">Закрыть</button></div>`);
  document.querySelector('#modal-root .modal').classList.add('full');
  techRun();
}
function techRun() {
  clearInterval(techRun._t);
  const f2 = $('#techF2'); if (!f2 || !_tech) return;
  const show = () => { f2.style.opacity = _tech.f ? 1 : 0; const ph = $('#techPh'); if (ph) ph.textContent = _tech.f ? 'финиш' : 'старт'; };
  f2.style.transition = `opacity ${Math.round(700 / _tech.sp)}ms ease-in-out`;
  show();
  if (_tech.play) techRun._t = setInterval(() => { if (!$('#techF2')) { clearInterval(techRun._t); return; } _tech.f = 1 - _tech.f; show(); }, Math.round(1500 / _tech.sp));
}
function techPlay() { _tech.play = !_tech.play; const b = $('#techPlay'); b.textContent = _tech.play ? '❚❚ Пауза' : '▶ Пуск'; b.classList.toggle('on', _tech.play); haptic(); techRun(); }
function techSpeed(s) { _tech.sp = s; document.querySelectorAll('.tech-ctl [data-sp]').forEach((b) => b.classList.toggle('on', +b.dataset.sp === s)); if (!_tech.play) techPlay(); else techRun(); }
function techTap() { if (!_tech || !$('#techF2')) return; if (_tech.play) { techPlay(); } _tech.f = 1 - _tech.f; haptic(); techRun(); }
function techClose() { clearInterval(techRun._t); closeModal(); }
function techCur() { const a = active(); if (!a || a.cur == null) return; const info = exInfo(a.list[a.cur].name); if (info) techModal(null, info.id); else toast('Упражнения нет в библиотеке'); }

// ---------- ЖЕСТЫ ----------
// свайп влево/вправо на экране упражнения — соседнее упражнение; свайп подхода влево — удалить
(() => {
  let sx = 0, sy = 0, st = 0, el = null, lock = '', setEl = null;
  const skip = (t) => t.closest('input, textarea, select, .modal-bg, .rest, .wk-foot, .inputs');
  document.addEventListener('touchstart', (ev) => {
    if (ev.touches.length !== 1) { el = null; return; }
    const t = ev.target; if (skip(t)) { el = null; return; }
    sx = ev.touches[0].clientX; sy = ev.touches[0].clientY; st = Date.now(); el = t; lock = '';
    setEl = t.closest('.set[data-j]');
  }, { passive: true });
  document.addEventListener('touchmove', (ev) => {
    if (!el) return;
    const dx = ev.touches[0].clientX - sx, dy = ev.touches[0].clientY - sy;
    if (!lock && (Math.abs(dx) > 12 || Math.abs(dy) > 12)) lock = Math.abs(dx) > Math.abs(dy) * 1.5 ? 'x' : 'y';
    if (lock === 'x' && setEl) { const v = Math.min(0, dx); setEl.style.transform = `translateX(${v}px)`; setEl.style.opacity = String(Math.max(0.3, 1 + v / 220)); setEl.classList.toggle('kill', v < -90); }
  }, { passive: true });
  document.addEventListener('touchend', (ev) => {
    if (!el) return;
    const dx = ev.changedTouches[0].clientX - sx, dy = ev.changedTouches[0].clientY - sy, fast = Date.now() - st < 600;
    const s = setEl; el = null; setEl = null;
    if (s) {
      if (lock === 'x' && dx < -90) { haptic(15); delSet(+s.dataset.j); return; }
      s.style.transform = ''; s.style.opacity = ''; s.classList.remove('kill');
      if (lock === 'x') return;
    }
    if (lock !== 'x' || Math.abs(dx) < 70 || Math.abs(dx) < Math.abs(dy) * 1.8) return;
    if ((location.hash || '') === '#/w/ex' && (fast || Math.abs(dx) > 140)) exSwipe(dx < 0 ? 1 : -1);
  }, { passive: true });
})();
function exSwipe(dir) {
  const a = active(); if (!a || a.cur == null) return;
  const grp = groupOf(a, a.cur);
  let i = dir > 0 ? Math.max(...grp) + 1 : Math.min(...grp) - 1;
  if (dir < 0 && i >= 0) i = Math.min(...groupOf(a, i));
  if (i < 0 || i >= a.list.length) { toast(dir > 0 ? 'Это последнее упражнение' : 'Это первое упражнение'); return; }
  haptic(10); S.set('swipeHint', 1);
  beginExercise(i);
  const sc = $('#view .screen');
  if ((location.hash || '') === '#/w/ex' && sc) { sc.classList.remove('still'); void sc.offsetWidth; sc.classList.add(dir > 0 ? 'slide-l' : 'slide-r'); }
}
// перетаскивание упражнений в редакторе тренировки за «≡»
(() => {
  let drag = null;
  const items = () => [...document.querySelectorAll('.prog-list .pi')];
  document.addEventListener('touchstart', (ev) => {
    const h = ev.target.closest('.drag-h'); if (!h) return;
    const it = h.closest('.pi'); const list = items();
    drag = { it, from: list.indexOf(it), y0: ev.touches[0].clientY, to: list.indexOf(it), pid: it.closest('.prog-list').dataset.pid, rects: list.map((x) => x.getBoundingClientRect()) };
    it.classList.add('dragging'); haptic(12);
  }, { passive: true });
  document.addEventListener('touchmove', (ev) => {
    if (!drag) return; ev.preventDefault();
    const y = ev.touches[0].clientY, dy = y - drag.y0; drag.it.style.transform = `translateY(${dy}px)`;
    const list = items(); let to = drag.from;
    drag.rects.forEach((r, k) => { const mid = r.top + r.height / 2; if (k < drag.from && y < mid) to = Math.min(to, k); if (k > drag.from && y > mid) to = Math.max(to, k); });
    if (to !== drag.to) { haptic(6); drag.to = to; }
    const h = drag.rects[drag.from].height + 6;
    list.forEach((x, k) => { if (x === drag.it) return; let s = 0; if (drag.from < to && k > drag.from && k <= to) s = -h; if (drag.from > to && k >= to && k < drag.from) s = h; x.style.transform = s ? `translateY(${s}px)` : ''; });
  }, { passive: false });
  const end = () => {
    if (!drag) return; const d = drag; drag = null;
    if (d.to !== d.from) { progUpd(d.pid, (p) => { const [m] = p.items.splice(d.from, 1); p.items.splice(d.to, 0, m); }); toast('Порядок изменён'); }
    renderProgEdit(d.pid);
  };
  document.addEventListener('touchend', end); document.addEventListener('touchcancel', end);
})();
// лёгкий отклик вибрацией на нажатия кнопок
document.addEventListener('click', (ev) => { if (ev.target.closest('button, .row[onclick], .chip2[onclick], a[onclick]')) haptic(); }, true);
