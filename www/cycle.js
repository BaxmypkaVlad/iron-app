/* IRON 1.22 — программа месяца: раз в 30 дней приложение вместе с тобой собирает новую комбинацию.
   Основные упражнения остаются (по ним виден рост), вспомогательные меняются на похожие.
   Подключается последним. Данные: cycle — текущий месяц, cycHist — прошлые, cycDraft — черновик, exLike — оценки. */
'use strict';

const CYC_DAYS = 30, CYC_MIN_WK = 6, CYC_MAX_EX = 9;

// ---------- семейства взаимозаменяемых упражнений ----------
// t: base — базовое (может быть основным), iso — вспомогательное; g — группа; x — названия из базы, популярные первыми
const FAM = {
  press: { t: 'base', g: 'Грудь', x: ['Barbell Bench Press - Medium Grip', 'Dumbbell Bench Press', 'Machine Bench Press', 'Leverage Chest Press', 'Smith Machine Bench Press', 'Dumbbell Bench Press with Neutral Grip', 'Cable Chest Press', 'Decline Barbell Bench Press', 'Pushups'] },
  incl: { t: 'base', g: 'Грудь', x: ['Incline Dumbbell Press', 'Barbell Incline Bench Press - Medium Grip', 'Smith Machine Incline Bench Press', 'Leverage Incline Chest Press', 'Hammer Grip Incline DB Bench Press'] },
  fly: { t: 'iso', g: 'Грудь', x: ['Dumbbell Flyes', 'Cable Crossover', 'Butterfly', 'Incline Dumbbell Flyes', 'Low Cable Crossover', 'Flat Bench Cable Flyes', 'Straight-Arm Dumbbell Pullover'] },
  pull: { t: 'base', g: 'Спина', x: ['Wide-Grip Lat Pulldown', 'Pullups', 'Close-Grip Front Lat Pulldown', 'V-Bar Pulldown', 'Chin-Up', 'Underhand Cable Pulldowns', 'One Arm Lat Pulldown'] },
  row: { t: 'base', g: 'Спина', x: ['Seated Cable Rows', 'Bent Over Barbell Row', 'One-Arm Dumbbell Row', 'T-Bar Row with Handle', 'Lying T-Bar Row', 'Leverage High Row', 'Dumbbell Incline Row', 'Smith Machine Bent Over Row'] },
  pullover: { t: 'iso', g: 'Спина', x: ['Straight-Arm Pulldown', 'Rope Straight-Arm Pulldown'] },
  shrug: { t: 'iso', g: 'Спина', x: ['Barbell Shrug', 'Dumbbell Shrug', 'Leverage Shrug', 'Cable Shrugs'] },
  ohp: { t: 'base', g: 'Плечи', x: ['Seated Dumbbell Press', 'Standing Military Press', 'Dumbbell Shoulder Press', 'Barbell Shoulder Press', 'Seated Barbell Military Press', 'Arnold Dumbbell Press', 'Machine Shoulder (Military) Press', 'Leverage Shoulder Press', 'Smith Machine Overhead Shoulder Press'] },
  side: { t: 'iso', g: 'Плечи', x: ['Side Lateral Raise', 'Cable Seated Lateral Raise', 'Seated Side Lateral Raise', 'One-Arm Side Laterals', 'Standing Low-Pulley Deltoid Raise', 'Upright Barbell Row'] },
  rear: { t: 'iso', g: 'Плечи', x: ['Face Pull', 'Reverse Machine Flyes', 'Reverse Flyes', 'Cable Rear Delt Fly', 'Seated Bent-Over Rear Delt Raise'] },
  front: { t: 'iso', g: 'Плечи', x: ['Front Dumbbell Raise', 'Front Cable Raise', 'Front Two-Dumbbell Raise'] },
  squat: { t: 'base', g: 'Ноги', x: ['Barbell Squat', 'Barbell Full Squat', 'Leg Press', 'Hack Squat', 'Smith Machine Squat', 'Front Barbell Squat', 'Goblet Squat', 'Lying Machine Squat'] },
  lunge: { t: 'iso', g: 'Ноги', x: ['Dumbbell Lunges', 'Split Squat with Dumbbells', 'Barbell Walking Lunge', 'Barbell Lunge', 'Dumbbell Step Ups', 'Dumbbell Rear Lunge', 'Smith Single-Leg Split Squat'] },
  legext: { t: 'iso', g: 'Ноги', x: ['Leg Extensions', 'Single-Leg Leg Extension'] },
  hinge: { t: 'base', g: 'Ноги', x: ['Romanian Deadlift', 'Barbell Deadlift', 'Stiff-Legged Dumbbell Deadlift', 'Stiff-Legged Barbell Deadlift', 'Sumo Deadlift'] },
  legcurl: { t: 'iso', g: 'Ноги', x: ['Lying Leg Curls', 'Seated Leg Curl', 'Standing Leg Curl'] },
  glute: { t: 'iso', g: 'Ноги', x: ['Barbell Hip Thrust', 'Barbell Glute Bridge', 'Pull Through', 'One-Legged Cable Kickback'] },
  calf: { t: 'iso', g: 'Ноги', x: ['Standing Calf Raises', 'Seated Calf Raise', 'Calf Press On The Leg Press Machine', 'Smith Machine Calf Raise', 'Standing Dumbbell Calf Raise'] },
  curl: { t: 'iso', g: 'Бицепс', x: ['Barbell Curl', 'EZ-Bar Curl', 'Dumbbell Bicep Curl', 'Incline Dumbbell Curl', 'Preacher Curl', 'Standing Biceps Cable Curl', 'Concentration Curls', 'Machine Bicep Curl', 'Cable Preacher Curl'] },
  hammer: { t: 'iso', g: 'Бицепс', x: ['Hammer Curls', 'Alternate Hammer Curl', 'Cable Hammer Curls - Rope Attachment', 'Cross Body Hammer Curl', 'Incline Hammer Curls', 'Preacher Hammer Dumbbell Curl'] },
  skull: { t: 'iso', g: 'Трицепс', x: ['EZ-Bar Skullcrusher', 'Lying Triceps Press', 'Cable Rope Overhead Triceps Extension', 'Standing Dumbbell Triceps Extension', 'Lying Dumbbell Tricep Extension', 'Seated Triceps Press'] },
  push: { t: 'iso', g: 'Трицепс', x: ['Triceps Pushdown', 'Triceps Pushdown - Rope Attachment', 'Triceps Pushdown - V-Bar Attachment', 'Reverse Grip Triceps Pushdown', 'Machine Triceps Extension', 'Dips - Triceps Version', 'Close-Grip Barbell Bench Press', 'Tricep Dumbbell Kickback'] },
  abs: { t: 'iso', g: 'Пресс', x: ['Cable Crunch', 'Hanging Leg Raise', 'Crunches', 'Ab Roller', 'Russian Twist', 'Plank'] },
};
// встроенные упражнения не связаны с базой: узнаём их по картинке, чтобы не предложить то же самое под другим именем
const BUNDLE_DB = { zhim_shtangi_lyozha: 'Barbell Bench Press - Medium Grip', zhim_ganteley_na_naklonnoy: 'Incline Dumbbell Press', razvedeniya_ganteley_lyozha: 'Dumbbell Flyes', barbell_curl: 'Barbell Curl', alternate_hammer_curl: 'Hammer Curls', ez_bar_skullcrusher: 'EZ-Bar Skullcrusher', triceps_pushdown: 'Triceps Pushdown', leg_press: 'Leg Press', barbell_full_squat: 'Barbell Squat', lying_leg_curls: 'Lying Leg Curls', standing_calf_raises: 'Standing Calf Raises', seated_dumbbell_press: 'Seated Dumbbell Press', side_lateral_raise: 'Side Lateral Raise', wide_grip_lat_pulldown: 'Wide-Grip Lat Pulldown', seated_cable_rows: 'Seated Cable Rows', zhim_v_trenazhere_sidya_pered_soboy: 'Machine Bench Press' };
// порядок важен: первое совпадение побеждает
const FAM_RE = [['calf', /икр|носк/], ['abs', /пресс(?!а )|скруч|планк/], ['shrug', /шраг|трапец/], ['hammer', /молот/], ['skull', /француз|из-за головы/], ['push', /трицеп/], ['curl', /бицепс(?! бедр)|скотт/],
  ['legcurl', /сгибани\S* ног/], ['legext', /разгибани\S* ног/], ['lunge', /выпад|зашаг|сплит|болгар/], ['hinge', /станов|румын|мертв/], ['glute', /ягодичн|отведени\S* ног/], ['squat', /присед|жим\S* ног|гакк|квадр/],
  ['rear', /задн\S* дельт|к лицу|обратн\S* бабоч/], ['front', /перед собой.*(плеч|дельт)/], ['side', /(мах|развед|подъ[её]м).*(плеч|дельт)|средн\S* дельт/], ['ohp', /жим.*(плеч|дельт)|армейск/],
  ['fly', /(развед|сведен|бабоч|пуловер|кроссовер).*груд/], ['incl', /жим.*наклон/], ['press', /жим.*груд|отжиман|жим.*л[её]жа/], ['pullover', /пуловер/], ['pull', /подтяг|верхн\S* (блок|тяг)/], ['row', /тяг|спин/]];

const dbOfEx = (e) => (e && (DB().find((x) => (e.src ? x.id === e.src : x.ru === e.name)) || dbByName(BUNDLE_DB[String(e.photo || '').split('/').pop().replace(/\.\w+$/, '')]))) || null;
const famOfDb = (n) => Object.keys(FAM).find((f) => FAM[f].x.includes(n)) || null;
function famOf(e) {
  if (!e) return null;
  const d = dbOfEx(e), f = d && famOfDb(d.n); if (f) return f;
  const t = `${e.name} | ${e.muscle || ''}`.toLowerCase(), r = FAM_RE.find(([, re]) => re.test(t));
  return r ? r[0] : null;
}

// ---------- текущий месяц ----------
const cycAt = (iso) => new Date(iso + 'T00:00:00').toISOString();
function cycle() {
  const c = S.get('cycle', null); if (c) return c;
  const from = since(), d = Math.floor((Date.now() - new Date(cycAt(from))) / 864e5);
  const n = { n: Math.max(1, Math.floor(d / CYC_DAYS)), at: cycAt(from), ins: [], outs: [], ch: null, prev: null };
  S.set('cycle', n); return n;
}
// поставлена другая программа целиком — месяц считается заново
function cycRestart() { S.set('cycle', { n: 1, at: new Date().toISOString(), ins: [], outs: [], ch: null, prev: null }); S.del('cycDraft'); S.del('cycSnooze'); }
const cycWk = (c) => hist().filter((w) => w.status === 'completed' && new Date(w.start) >= new Date(c.at));
const cycDay = (c) => Math.floor((new Date(isoDay() + 'T12:00:00') - new Date(isoDay(new Date(c.at)) + 'T12:00:00')) / 864e5 + 0.5) + 1;
const cycLeft = (c) => Math.max(0, CYC_DAYS - cycDay(c) + 1);
const cycNeed = (c) => Math.max(0, CYC_MIN_WK - cycWk(c).length);
const cycDue = (c) => !cycLeft(c) && !cycNeed(c);
const cycProgs = () => { const on = new Set(sched()), ps = progs().filter((p) => p.items.length), s = ps.filter((p) => on.has(p.id)); return s.length ? s : ps; };
const plural = (n, a, b, c) => { const d = n % 10, h = n % 100; return d === 1 && h !== 11 ? a : d >= 2 && d <= 4 && (h < 12 || h > 14) ? b : c; };
const wkWord = (n) => plural(n, 'тренировка', 'тренировки', 'тренировок');

function cycGrowth(c) {
  const names = [...new Set(cycWk(c).flatMap((w) => w.list.filter((x) => x.st === 'done' && x.sets.length).map((x) => x.name)))];
  return names.map((n) => {
    const ss = exSessions(n).filter((x) => !x.rec), old = ss.filter((x) => new Date(x.date) < new Date(c.at)), cur = ss.filter((x) => new Date(x.date) >= new Date(c.at));
    const base = old.length ? old[old.length - 1] : cur.shift(); if (!base || !cur.length) return null;
    const b = e1Of(base.sets), now = Math.max(...cur.map((x) => e1Of(x.sets)));
    return b > 0 ? { n, b, now, pct: (now - b) / b * 100 } : null;
  }).filter(Boolean).sort((p, q) => q.pct - p.pct);
}

// ---------- основные и вспомогательные ----------
// основные: цели из «Целей», дальше — по одному базовому на группу, всего не меньше двух на тренировку
function cycMains() {
  const out = new Set(), goalEx = new Set(goals().filter((g) => g.ex && !g.done).map((g) => g.ex));
  for (const p of cycProgs()) {
    const ex = progEx(p), base = ex.filter((e) => (FAM[famOf(e)] || {}).t === 'base');
    const pickd = ex.filter((e) => goalEx.has(e.name));
    const grp = (e) => FAM[famOf(e)].g;
    base.forEach((e) => { if (!pickd.includes(e) && !pickd.some((y) => famOf(y) && grp(y) === grp(e))) pickd.push(e); });
    const free = base.filter((e) => !pickd.includes(e)); // второе лучше из другого семейства: лёжа + наклонная, а не два жима лёжа
    free.sort((x, y) => pickd.some((e) => famOf(e) === famOf(x)) - pickd.some((e) => famOf(e) === famOf(y)));
    while (pickd.length < 2 && free.length) pickd.push(free.shift());
    pickd.forEach((e) => out.add(e.id));
  }
  return out;
}

// ---------- подбор замен ----------
const likes = () => S.get('exLike', {});
const cycEq = () => { const q = genPrefs().eq; return q.includes('barbell') && !q.includes('e-z curl bar') ? q.concat('e-z curl bar') : q; };
// вариант: 'k:12' — из базы, 'x:id' — из моих
const optInfo = (o) => { if (o[0] === 'x') { const e = exById(o.slice(2)); return e ? { name: e.name, muscle: e.muscle, img: e.photo, d: dbOfEx(e) } : null; } const d = DB()[+o.slice(2)]; return d ? { name: d.ru, muscle: musRu(d.m), img: dbImg(d.k), d } : null; };
function famOpts(fam, notDb, notIds, curEq) {
  if (!fam) return [];
  const L = lib(), lk = likes(), eq = cycEq(), rested = new Set(cycle().outs || []);
  const byDb = new Map(L.map((e) => [(dbOfEx(e) || {}).n, e]).filter(([n]) => n));
  const res = [];
  FAM[fam].x.forEach((n, i) => {
    const d = dbByName(n); if (!d || notDb.has(n) || !eq.includes(d.eq)) return;
    const mine = byDb.get(n); if ((mine && notIds.has(mine.id)) || lk[mine ? mine.name : d.ru] === -1) return;
    res.push({ o: mine ? 'x:' + mine.id : 'k:' + d.k, s: -i * 0.6 + (d.eq !== curEq ? 1.5 : 0) + (mine && lk[mine.name] === 1 ? 2 : 0) - (mine && rested.has(mine.id) ? 20 : 0) + Math.random() * 2.5 });
  });
  // свои упражнения, которых нет в базе
  L.filter((e) => !dbOfEx(e) && !notIds.has(e.id) && lk[e.name] !== -1 && famOf(e) === fam).forEach((e) => res.push({ o: 'x:' + e.id, s: 1 - (rested.has(e.id) ? 20 : 0) + Math.random() * 2 }));
  return res.sort((a, b) => b.s - a.s).map((r) => r.o);
}

// ---------- черновик ----------
const cycSig = () => JSON.stringify(cycProgs().map((p) => [p.id, p.items.map((i) => i.id)]));
const GROUPS = ['Грудь', 'Спина', 'Плечи', 'Ноги', 'Бицепс', 'Трицепс'];
const FOCUS_FAM = { 'Грудь': ['incl', 'fly', 'press'], 'Спина': ['row', 'pull', 'pullover'], 'Плечи': ['side', 'rear', 'ohp'], 'Ноги': ['lunge', 'legext', 'legcurl', 'glute'], 'Бицепс': ['hammer', 'curl'], 'Трицепс': ['push', 'skull'] };
function lagGroup() { // самая недогруженная группа за 4 недели
  const m = muscleSets(Date.now() - 28 * 864e5, Date.now() + 1);
  return GROUPS.map((g) => [g, (m[g] || 0) / 4 / MG_RANGE[g][0]]).filter((x) => x[1] < 1).sort((a, b) => a[1] - b[1]).map((x) => x[0])[0] || null;
}
function cycBuild(ans) {
  const ps = cycProgs(), mains = cycMains();
  const curIds = new Set(ps.flatMap((p) => p.items.map((i) => i.id)));
  const curDb = new Set([...curIds].map((id) => (dbOfEx(exById(id)) || {}).n).filter(Boolean));
  const taken = new Set(); // чтобы одно и то же новое упражнение не попало в две тренировки
  const first = (opts) => { let i = opts.findIndex((o) => !taken.has(o)); if (i >= 0) taken.add(opts[i]); return i; };
  const D = { ans, sig: cycSig(), made: Date.now(), light: ans.feel === 3, ch: 0, chs: null, note: '', ps: [] };
  for (const p of ps) {
    const items = p.items.filter((i) => exById(i.id)).map((i) => { const e = exById(i.id); return { id: i.id, ss: !!i.ss, opts: famOpts(famOf(e), curDb, curIds, (dbOfEx(e) || {}).eq), i: -1 }; });
    let acc = items.filter((s) => !mains.has(s.id) && s.opts.length);
    if (ans.much === 1) acc = acc.sort((a, b) => rankOld(b.id) - rankOld(a.id)).slice(0, Math.ceil(acc.length / 2));
    acc.forEach((s) => { s.i = first(s.opts); });
    D.ps.push({ pid: p.id, items });
  }
  // упор: по одному дополнительному упражнению на выбранную группу
  let focus = ans.feel === 3 ? [] : ans.focus.slice(0, 2);
  if (ans.feel === 1 && !focus.length) { const l = lagGroup(); if (l) { focus = [l]; D.note = `Месяц был лёгким, поэтому добавил упражнение на группу, где подходов было меньше всего: ${l.toLowerCase()}.`; } }
  if (ans.feel === 3 && ans.focus.length) D.note = 'Месяц был тяжёлым, поэтому лишних упражнений не добавляю, упор пока только в выборе замен.';
  const full = [];
  for (const g of focus) {
    const fams = (q) => q.items.map((s) => slotFam(s)), cnt = (q) => fams(q).filter((f) => f && FAM[f].g === g).length;
    const q = D.ps.filter((x) => x.items.length < CYC_MAX_EX).sort((a, b) => cnt(b) - cnt(a) || a.items.length - b.items.length)[0];
    if (!q) { full.push(g); continue; }
    const have = fams(q), order = FOCUS_FAM[g].slice().sort((a, b) => have.filter((f) => f === a).length - have.filter((f) => f === b).length);
    const opts = order.flatMap((f) => famOpts(f, curDb, curIds, '')), i = first(opts);
    if (i >= 0) q.items.push({ id: null, ss: false, opts, i, add: g }); else full.push(g);
  }
  if (full.length) D.note = `Для упора (${full.join(', ').toLowerCase()}) не нашлось места или подходящего упражнения.`;
  D.chs = cycChallenges();
  return D;
}
const rankOld = (id) => { const e = exById(id); return (likes()[e.name] === -1 ? 1000 : 0) + (plateauOf(e.name) ? 500 : 0) + exSessions(e.name).length; };
const slotFam = (s) => (s.id ? famOf(exById(s.id)) : s.opts.length ? famOfOpt(s.opts[s.i]) : null);
const famOfOpt = (o) => (o[0] === 'x' ? famOf(exById(o.slice(2))) : famOfDb((DB()[+o.slice(2)] || {}).n));

// ---------- задача месяца ----------
function cycChallenges() {
  const c = cycle(), per = sched().filter((v) => progById(v)).length || 3, n = Math.max(4, Math.round(per * CYC_DAYS / 7 * 0.9));
  const recs = cycWk(c).reduce((k, w) => k + (w.records || []).length, 0);
  const out = [{ k: 'count', to: n }, { k: 'recs', to: Math.min(15, Math.max(3, recs + 1)) }];
  const mains = [...cycMains()].map(exById).filter((e) => e && prOf(e.name) > 0).sort((a, b) => exSessions(b.name).length - exSessions(a.name).length)[0];
  if (mains) out.push({ k: 'lift', ex: mains.name, base: prOf(mains.name), to: r2(prOf(mains.name) + 2 * (settings().step || 2.5)) });
  return out;
}
const chTitle = (h) => (h.k === 'count' ? `${h.to} ${wkWord(h.to)} за месяц` : h.k === 'recs' ? `${h.to} ${plural(h.to, 'рекорд', 'рекорда', 'рекордов')} за месяц` : `${h.ex}: ${fmtW(h.to)} кг`);
const chSub = (h) => (h.k === 'count' ? 'Почти без пропусков по твоему расписанию' : h.k === 'recs' ? 'В любых упражнениях, новые тоже считаются со второго раза' : `Сейчас рекорд ${fmtW(h.base)} кг`);
function chStat(h, c) {
  const ws = cycWk(c);
  if (h.k === 'lift') { const m = ws.reduce((k, w) => Math.max(k, ...w.list.filter((x) => x.name === h.ex).map((x) => maxOf(x.sets))), h.base); return { v: `${fmtW(m)} / ${fmtW(h.to)} кг`, p: Math.min(1, Math.max(0, (m - h.base) / (h.to - h.base))), ok: m >= h.to }; }
  const n = h.k === 'count' ? ws.length : ws.reduce((k, w) => k + (w.records || []).length, 0);
  return { v: `${n} / ${h.to}`, p: Math.min(1, n / h.to), ok: n >= h.to };
}
const chHtml = (c) => { if (!c.ch) return ''; const s = chStat(c.ch, c); return `<div style="margin-top:8px">${s.ok ? '🏁' : '🎯'} <b>${esc(chTitle(c.ch))}</b> · ${s.ok ? '<span style="color:var(--good)">выполнено</span>' : s.v}<span class="bar"><i style="width:${Math.round(s.p * 100)}%${s.ok ? ';background:var(--good)' : ''}"></i></span></div>`; };

// ---------- карточка на главной ----------
function cycleCard() {
  if (active() || !cycProgs().length) return '';
  const c = cycle();
  if (cycDue(c)) {
    if (S.get('cycSnooze', 0) > Date.now()) return '';
    const dr = S.get('cycDraft', null);
    return `<div class="note acc-b" style="margin-top:10px"><b>Месяц позади — пора обновить программу</b><br>Основные упражнения оставим, вспомогательные сменим. Соберём вместе за минуту.
      <div class="gap8"></div><div class="btn-row"><button class="btn btn-primary btn-sm" onclick="go('#/cycle/new')">${dr ? 'Продолжить' : 'Собрать вместе'}</button><button class="btn btn-ghost btn-sm" onclick="S.set('cycSnooze',Date.now()+3*864e5);route();toast('Напомню через 3 дня')">Позже</button></div></div>`;
  }
  const left = cycLeft(c), need = cycNeed(c);
  return `<button class="row" style="margin-top:10px" onclick="go('#/cycle')"><div class="mark">${c.n}</div><div class="mid"><div class="t">Программа месяца</div><div class="s">${left ? `День ${cycDay(c)} из ${CYC_DAYS}` : `До новой программы: ещё ${need} ${wkWord(need)}`}${c.ch ? ` · ${chStat(c.ch, c).ok ? '🏁 задача выполнена' : `🎯 ${chStat(c.ch, c).v}`}` : ''}</div></div><div class="r faint">›</div></button>`;
}

// ---------- экран текущего месяца ----------
function cycleLibRow() { const c = cycle(); return `<div class="gap8"></div><button class="row" onclick="go('#/cycle')"><div class="mark">${c.n}</div><div class="mid"><div class="t">Программа месяца</div><div class="s">${cycDue(c) ? 'Пора собрать новую комбинацию' : 'Новая комбинация каждые 30 дней'}</div></div><div class="r faint">›</div></button>`; }
const likeBtns = (name, i, fn) => { const v = likes()[name]; return `<button class="mini cyc-like ${v === 1 ? 'on' : ''}" onclick="${fn}(${i},1)">👍</button><button class="mini cyc-like ${v === -1 ? 'on' : ''}" onclick="${fn}(${i},-1)">👎</button>`; };
function renderCycle() {
  const c = cycle(), ws = cycWk(c), up = cycGrowth(c).filter((g) => g.pct > 0.5).slice(0, 3), left = cycLeft(c), need = cycNeed(c);
  const ins = c.ins.map((n) => exInfo(n)).filter(Boolean), mains = [...cycMains()].map(exById).filter(Boolean);
  view(`<div class="wk-top"><button class="ic-btn" onclick="goBack('#/')">←</button><div class="mid"><div class="eyebrow">Программа месяца</div><div class="ttl">Месяц ${c.n}</div></div></div>
  <div class="pad" style="padding-top:6px">
    <div class="note acc-b">${cycDue(c) ? '<b>Месяц пройден.</b> Можно собирать новую комбинацию.' : left ? `День <b>${cycDay(c)}</b> из ${CYC_DAYS}. ${need ? `До обновления нужно ещё ${need} ${wkWord(need)}, чтобы программа успела сработать.` : 'Когда месяц закончится, предложу новую комбинацию.'}` : `Месяц прошёл, но тренировок было мало. Ещё ${need} — и предложу новую комбинацию.`}${chHtml(c)}</div>
    <div class="stat-row" style="margin-top:10px"><div class="stat"><div class="num">${ws.length}</div><div class="lbl">Тренировок</div></div><div class="stat"><div class="num acc">${ws.reduce((n, w) => n + (w.records || []).length, 0)}</div><div class="lbl">Рекордов</div></div><div class="stat"><div class="num">${up[0] ? '+' + Math.round(up[0].pct) + '%' : '—'}</div><div class="lbl">Лучший рост</div></div></div>
    ${ins.length ? `<div class="lab">Новые в этом месяце</div><div class="list">${ins.map((e, i) => `<div class="row"><div class="th" style="${bg(e.photo)}" onclick="techModal(null,'${e.id}')"></div><div class="mid"><div class="t">${esc(e.name)}</div><div class="s">${esc(e.muscle)}</div></div>${likeBtns(e.name, c.ins.indexOf(e.name), 'cycLike')}</div>`).join('')}</div><div class="faint" style="font-size:11px;margin-top:6px">👎 — сразу предложу замену и больше не буду ставить это упражнение.</div>` : ''}
    ${mains.length ? `<div class="lab">Основные · остаются каждый месяц</div><div class="list">${mains.map((e) => `<div class="row"><div class="th" style="${bg(e.photo)}"></div><div class="mid"><div class="t">${esc(e.name)}</div><div class="s">${prOf(e.name) ? `Рекорд ${fmtW(prOf(e.name))} кг` : esc(e.muscle)}</div></div></div>`).join('')}</div>` : ''}
    <div class="gap14"></div><button class="btn ${cycDue(c) ? 'btn-primary' : 'btn-dark btn-sm'}" onclick="go('#/cycle/new')">${cycDue(c) ? 'Собрать новую программу' : 'Собрать новую сейчас'}</button>
    ${cycDue(c) ? '<div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="cycKeep()">Оставить эту ещё на месяц</button>' : ''}
    ${c.prev ? '<div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="cycUndo()">↩ Вернуть прошлую программу</button>' : ''}
    <div class="gap24"></div></div>`);
}

// ---------- шаг 1: вопросы ----------
let _cq = null;
function renderCycleNew() {
  if (active()) { toast('Сначала закончи тренировку'); return go('#/'); }
  if (!cycProgs().length) { toast('Сначала добавь тренировку'); return go('#/lib'); }
  const dr = S.get('cycDraft', null);
  if (dr && dr.sig === cycSig() && Date.now() - dr.made < 7 * 864e5) return renderCycDraft(dr);
  if (dr) S.del('cycDraft');
  if (!_cq) _cq = { feel: 0, focus: [], much: 2 };
  const c = cycle(), ws = cycWk(c), g = cycGrowth(c).filter((x) => x.pct > 0.5).slice(0, 3), pf = genPrefs();
  const seg = (k, arr) => `<div class="seg">${arr.map(([v, l]) => `<button class="${_cq[k] === v ? 'on' : ''}" onclick="cycSet('${k}',${v})">${l}</button>`).join('')}</div>`;
  view(`<div class="wk-top"><button class="ic-btn" onclick="goBack('#/')">←</button><div class="mid"><div class="eyebrow">Шаг 1 из 2</div><div class="ttl">Новая программа</div></div></div>
  <div class="pad" style="padding-top:6px">
    <div class="note acc-b">За месяц: <b>${ws.length} ${wkWord(ws.length)}</b>, рекордов: <b>${ws.reduce((n, w) => n + (w.records || []).length, 0)}</b>.${g.length ? ` Лучше всего выросли: ${g.map((x) => `<b>${esc(x.n)}</b> +${Math.round(x.pct)}%`).join(', ')}.` : ''}${chHtml(c)}</div>
    <div class="lab">Как прошёл месяц?</div>${seg('feel', [[1, 'Легко'], [2, 'В самый раз'], [3, 'Тяжело']])}
    <div class="lab">На что сделать упор?</div><div class="seg"><button class="${_cq.focus.length ? '' : 'on'}" onclick="cycFocus()">Равномерно</button>${GROUPS.map((x, i) => `<button class="${_cq.focus.includes(x) ? 'on' : ''}" onclick="cycFocus(${i})">${x}</button>`).join('')}</div>
    <div class="faint" style="font-size:11px;margin-top:6px">До двух групп: добавлю по одному упражнению на каждую.</div>
    <div class="lab">Сколько менять?</div>${seg('much', [[1, 'Немного'], [2, 'Все вспомогательные']])}
    <div class="lab">Что есть в зале</div><div class="seg seg-s">${GEN_EQ.filter(([v]) => v !== 'e-z curl bar' && v !== 'kettlebells').map(([v, l]) => `<button class="${pf.eq.includes(v) ? 'on' : ''}" onclick="cycEqT('${v}')">${l}</button>`).join('')}</div>
    <div class="gap24"></div><button class="btn btn-primary" ${_cq.feel ? '' : 'disabled'} onclick="cycGo()">${_cq.feel ? 'Показать программу' : 'Ответь, как прошёл месяц'}</button><div class="gap24"></div></div>`);
}
function cycSet(k, v) { _cq[k] = v; haptic(); renderCycleNew(); }
function cycFocus(i) {
  if (i == null) _cq.focus = [];
  else { const g = GROUPS[i], at = _cq.focus.indexOf(g); if (at >= 0) _cq.focus.splice(at, 1); else { _cq.focus.push(g); if (_cq.focus.length > 2) _cq.focus.shift(); } }
  haptic(); renderCycleNew();
}
function cycEqT(v) { const pf = genPrefs(), i = pf.eq.indexOf(v); if (i >= 0) { if (pf.eq.length === 1) return; pf.eq.splice(i, 1); } else pf.eq.push(v); S.set('gen', pf); haptic(); renderCycleNew(); }
function cycGo() { S.set('cycDraft', cycBuild(_cq)); haptic(20); renderCycleNew(); window.scrollTo(0, 0); }

// ---------- шаг 2: что предлагаю, можно поменять каждое ----------
function renderCycDraft(D) {
  const mains = cycMains(); let ch = 0;
  const blocks = D.ps.map((q, a) => {
    const p = progById(q.pid);
    const rows = q.items.map((s, b) => {
      const old = s.id ? exById(s.id) : null, nu = s.i >= 0 ? optInfo(s.opts[s.i]) : null, main = old && mains.has(s.id);
      if (nu) ch++;
      const v = nu || { name: old.name, muscle: old.muscle, img: old.photo };
      const tag = s.add ? `<span class="chip2 acc cyc-tag">УПОР</span>` : nu ? '<span class="chip2 acc cyc-tag">НОВОЕ</span>' : main ? '<span class="chip2 cyc-tag">ОСНОВНОЕ</span>' : '';
      const sub = s.add ? `Дополнительно: ${s.add.toLowerCase()}` : nu ? `Вместо: ${esc(old.name)}` : plateauOf(old.name) ? 'Застой 3 тренировки, можно сменить' : s.opts.length ? 'Без изменений' : 'Без изменений, похожей замены нет';
      return `<div class="row${nu ? ' cur' : ''}"><div class="th" style="background-color:#fff;${bg(v.img)}" onclick="cycTech(${a},${b})"></div><div class="mid" onclick="cycTech(${a},${b})"><div class="t">${esc(v.name)}</div><div class="s">${sub}</div>${tag}</div>
        ${s.add ? `<button class="mini" onclick="cycDrop(${a},${b})">×</button>` : nu ? `<button class="mini" onclick="cycBack(${a},${b})">↩</button>` : ''}${s.opts.length > (nu ? 1 : 0) ? `<button class="mini" onclick="cycNext(${a},${b})">↻</button>` : ''}</div>`;
    }).join('');
    return `<div class="lab">${esc(p.name)} · ${q.items.length} упр.</div><div class="list">${rows}</div>`;
  }).join('');
  view(`<div class="wk-top"><button class="ic-btn" onclick="cycRestep()">←</button><div class="mid"><div class="eyebrow">Шаг 2 из 2</div><div class="ttl">Вот что предлагаю</div></div></div>
  <div class="pad" style="padding-top:6px">
    <div class="note acc-b">Новых упражнений: <b>${ch}</b>. <b>↻</b> — другой вариант, <b>↩</b> — вернуть прежнее. Нажми на упражнение, чтобы посмотреть технику.${D.note ? `<br>${esc(D.note)}` : ''}</div>
    ${blocks}
    ${D.ans.feel === 3 && !deloadNow() ? `<div class="lab">Лёгкий старт</div><label class="row"><div class="mid"><div class="t">Первая неделя разгрузочная</div><div class="s">Веса около 85%, чтобы восстановиться после тяжёлого месяца</div></div><input type="checkbox" ${D.light ? 'checked' : ''} onchange="cycLight(this.checked)" style="width:22px;height:22px;accent-color:var(--accent)"></label>` : ''}
    <div class="lab">Задача на месяц</div><div class="list">${D.chs.map((h, i) => `<button class="row${D.ch === i ? ' cur' : ''}" onclick="cycCh(${i})"><div class="mark">${D.ch === i ? '✓' : ''}</div><div class="mid"><div class="t">${esc(chTitle(h))}</div><div class="s">${esc(chSub(h))}</div></div></button>`).join('')}
      <button class="row${D.ch === -1 ? ' cur' : ''}" onclick="cycCh(-1)"><div class="mark">${D.ch === -1 ? '✓' : ''}</div><div class="mid"><div class="t">Без задачи</div></div></button></div>
    <div class="gap24"></div><button class="btn btn-primary" onclick="cycApply()">Начать новый месяц</button>
    <div class="faint center" style="font-size:12px;margin-top:8px">История и рекорды сохранятся. Прошлую программу можно вернуть.</div><div class="gap24"></div></div>`);
}
function cycEdit(fn) { const D = S.get('cycDraft', null); if (!D) return; if (fn(D) === false) return; S.set('cycDraft', D); haptic(); renderCycleNew(); }
function cycNext(a, b) {
  cycEdit((D) => {
    const s = D.ps[a].items[b], used = new Set(D.ps.flatMap((q) => q.items).filter((x) => x !== s && x.i >= 0).map((x) => x.opts[x.i]));
    for (let k = 1; k <= s.opts.length; k++) { const j = (s.i + k) % s.opts.length; if (j !== s.i && !used.has(s.opts[j])) { s.i = j; return true; } }
    toast('Других вариантов нет'); return false;
  });
}
function cycBack(a, b) { cycEdit((D) => { D.ps[a].items[b].i = -1; }); }
function cycDrop(a, b) { cycEdit((D) => { D.ps[a].items.splice(b, 1); }); }
function cycCh(i) { cycEdit((D) => { D.ch = i; }); }
function cycLight(v) { cycEdit((D) => { D.light = v; }); }
function cycTech(a, b) { const s = S.get('cycDraft', null).ps[a].items[b], o = s.i >= 0 ? s.opts[s.i] : 'x:' + s.id; if (o[0] === 'k') techModal(+o.slice(2)); else techModal(null, o.slice(2)); }
function cycRestep() { const D = S.get('cycDraft', null); if (D) _cq = D.ans; S.del('cycDraft'); renderCycleNew(); window.scrollTo(0, 0); }

// ---------- применить / оставить / вернуть ----------
function cycClose(c) { S.set('cycHist', S.get('cycHist', []).concat({ n: c.n, at: c.at, end: new Date().toISOString(), ins: c.ins, ch: c.ch, ok: c.ch ? chStat(c.ch, c).ok : null }).slice(-36)); }
function cycApply() {
  const D = S.get('cycDraft', null); if (!D || active()) return;
  if (D.sig !== cycSig()) { S.del('cycDraft'); toast('Тренировки изменились, соберём заново'); renderCycleNew(); return; }
  const c = cycle(), ps = progs(), ins = [], outs = [], prev = [];
  const idOf = (o) => (o[0] === 'x' ? exById(o.slice(2)) : ensureDbK(+o.slice(2)));
  for (const q of D.ps) {
    const p = ps.find((x) => x.id === q.pid); if (!p) continue;
    prev.push({ pid: p.id, items: p.items });
    const have = new Set(), items = [];
    for (const s of q.items) {
      const e = s.i >= 0 ? idOf(s.opts[s.i]) : exById(s.id); if (!e || have.has(e.id)) continue;
      have.add(e.id); items.push({ id: e.id, ss: s.ss });
      if (s.i >= 0) { ins.push(e.name); if (s.id) outs.push(s.id); }
    }
    if (items.length) items[items.length - 1].ss = false;
    p.items = items;
  }
  const { prev: _p, ...last } = c;
  cycClose(c);
  S.set('programs', ps);
  S.set('cycle', { n: c.n + 1, at: new Date().toISOString(), ins: [...new Set(ins)], outs: [...new Set(outs)], ch: D.chs[D.ch] || null, prev: { ps: prev, last } });
  S.del('cycDraft'); S.del('cycSnooze'); _cq = null;
  if (D.light && !deloadNow()) startDeload();
  scheduleReminders(); haptic(30); go('#/'); toast(`Месяц ${c.n + 1} начался. Удачи!`);
}
function cycKeep() {
  const c = cycle(); cycClose(c);
  S.set('cycle', { n: c.n + 1, at: new Date().toISOString(), ins: [], outs: c.outs, ch: cycChallenges()[0], prev: null });
  S.del('cycDraft'); S.del('cycSnooze'); go('#/'); toast('Оставил программу ещё на месяц');
}
async function cycUndo() {
  if (!cycle().prev || !(await ask('Вернуть прошлую программу?', 'Вернутся упражнения прошлого месяца. История и рекорды останутся.', { ok: 'Вернуть' }))) return;
  const c = cycle(); if (!c.prev) return;
  const ps = progs();
  c.prev.ps.forEach((o) => { const p = ps.find((x) => x.id === o.pid); if (p) p.items = o.items.filter((i) => exById(i.id)); });
  S.set('programs', ps); S.set('cycle', { ...c.prev.last, prev: null });
  S.set('cycHist', S.get('cycHist', []).slice(0, -1)); S.set('cycSnooze', Date.now() + 3 * 864e5);
  scheduleReminders(); go('#/'); toast('Прошлая программа вернулась');
}

// ---------- оценка новых упражнений ----------
function cycleDoneHtml(w) {
  const c = cycle(), lk = likes();
  const xs = !w ? [] : c.ins.map((n, i) => ({ n, i })).filter((o) => !lk[o.n] && w.list.some((x) => x.name === o.n && x.st === 'done' && x.sets.length));
  if (!xs.length) return '<div id="cycRate"></div>';
  return `<div id="cycRate"><div class="lab">Как тебе новые упражнения?</div><div class="list">${xs.map((o) => `<div class="row"><div class="th" style="${bg(photoOf(o.n))}"></div><div class="mid"><div class="t">${esc(o.n)}</div></div>${likeBtns(o.n, o.i, 'cycLike')}</div>`).join('')}</div></div>`;
}
function cycLike(i, v) {
  const n = cycle().ins[i]; if (!n) return;
  const lk = likes(); if (lk[n] === v) delete lk[n]; else lk[n] = v;
  S.set('exLike', lk); haptic();
  const e = exInfo(n), p = lk[n] === -1 && e && cycProgs().find((q) => q.items.some((it) => it.id === e.id));
  cycRefresh();
  if (!p) { if (lk[n] === 1) toast('Запомнил: нравится'); return; }
  const ids = new Set(cycProgs().flatMap((q) => q.items.map((it) => it.id))), dbs = new Set([...ids].map((id) => (dbOfEx(exById(id)) || {}).n).filter(Boolean));
  const opts = famOpts(famOf(e), dbs, ids, '').slice(0, 4);
  modal(`<h2>Заменить «${esc(n)}»?</h2><div class="faint" style="font-size:13px">В следующие месяцы его не предложу. ${opts.length ? 'Можно сменить прямо сейчас:' : 'Похожей замены в базе не нашлось.'}</div>
    <div class="list" style="margin-top:10px">${opts.map((o) => { const x = optInfo(o); return `<button class="row" onclick="cycSwap(${i},'${o}')"><div class="th" style="background-color:#fff;${bg(x.img)}"></div><div class="mid"><div class="t">${esc(x.name)}</div><div class="s">${esc(x.muscle)}</div></div><div class="r acc">⇄</div></button>`; }).join('')}</div>
    <div class="gap14"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Оставить до конца месяца</button>`);
}
// на экране итогов меняем только блок оценок: полная перерисовка убрала бы новые достижения
function cycRefresh() {
  const h = location.hash || '', el = $('#cycRate');
  if (h.startsWith('#/done/') && el) el.outerHTML = cycleDoneHtml(hist().find((w) => w.id === h.slice(7)));
  else route();
}
function cycSwap(i, o) {
  const c = cycle(), old = exInfo(c.ins[i]), e = o[0] === 'x' ? exById(o.slice(2)) : ensureDbK(+o.slice(2)); if (!old || !e) return closeModal();
  const ps = progs(), on = new Set(cycProgs().map((p) => p.id));
  ps.forEach((p) => { if (on.has(p.id) && !p.items.some((it) => it.id === e.id)) p.items.forEach((it) => { if (it.id === old.id) it.id = e.id; }); });
  S.set('programs', ps); c.ins[i] = e.name; S.set('cycle', c);
  closeModal(); cycRefresh(); toast(`«${old.name}» → «${e.name}»`);
}
