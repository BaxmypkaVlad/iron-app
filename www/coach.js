/* IRON 1.23 — ИИ-тренер: отчёт за неделю уходит в закрытый репозиторий, оттуда же приходят советы.
   Отчёт: weeks/<понедельник>.json, советы: advice/<понедельник>.json (неделя, которую разобрали).
   Данные: coachKey — ключ GitHub (в копии и файлы не попадает), coach — состояние отправки, coachAdv — полученные советы. */
'use strict';

const COACH_REPO = 'BaxmypkaVlad/iron-reports';
const COACH_API = `https://api.github.com/repos/${COACH_REPO}`;
const COACH_ALARM = 130, COACH_HOUR = 10; // понедельник, 10:00 — к этому времени разбор уже готов
const COACH_KEY_URL = 'https://github.com/settings/personal-access-tokens/new?name=IRON&description=' + encodeURIComponent('Отчёты приложения IRON') + '&target_name=BaxmypkaVlad&expires_in=366&contents=write';
const coachKey = () => S.get('coachKey', '');
const coachSt = () => ({ sent: {}, last: 0, poll: 0, err: '', ...S.get('coach', {}) });
const coachSet = (patch) => S.set('coach', { ...coachSt(), ...patch });
const coachAdv = () => S.get('coachAdv', []); // новые первыми

// ---------- отчёт ----------
const addDays = (d, n) => { const x = new Date(d); x.setDate(x.getDate() + n); return x; };
const r1 = (v) => Math.round(v * 10) / 10;
const setArr = (s) => (s.e ? [+s.w || 0, +s.r || 0, s.e] : [+s.w || 0, +s.r || 0]);
function coachReport(mon) {
  const from = new Date(mon), to = addDays(from, 7), st = settings();
  const ws = hist().filter((w) => w.status === 'completed' && new Date(w.start) >= from && new Date(w.start) < to).sort((a, b) => (a.start < b.start ? -1 : 1));
  const days = Array.from({ length: 7 }, (_, i) => {
    const iso = isoDay(addDays(from, i)), e = planFor(iso), sk = skips().find((x) => x.d === iso);
    return { d: iso, status: dayStatus(iso), plan: e.kind === 'prog' ? e.p.name : e.kind, reason: sk ? sk.reason : undefined };
  });
  const names = [...new Set(ws.flatMap((w) => w.list.map((x) => x.name)))];
  const c = cycle(), body = S.get('body', []).filter((b) => new Date(b.d) < to).slice(-6);
  return {
    v: 1, from: isoDay(from), to: isoDay(addDays(from, 6)), days,
    workouts: ws.map((w) => ({
      d: isoDay(new Date(w.start)), name: w.type, min: w.end ? Math.round((new Date(w.end) - new Date(w.start)) / 60000) : undefined,
      kind: w.deload ? 'deload' : w.recKind || (w.rec ? 'light' : 'normal'), feel: w.feel ? { sleep: w.feel.s, energy: w.feel.e } : undefined, records: w.records || [],
      ex: w.list.map((x) => ({ n: x.name, m: x.muscle || undefined, st: x.st, extra: x.extra || undefined, abs: x.abs || undefined, sets: x.sets.map(setArr) })),
    })),
    history: Object.fromEntries(names.map((n) => [n, exSessions(n).filter((x) => new Date(x.date) < to).slice(-6).map((x) => ({ d: isoDay(new Date(x.date)), e1rm: r1(e1Of(x.sets)), light: x.rec || undefined, sets: x.sets.map(setArr) }))])),
    plateau: names.filter((n) => plateauOf(n)),
    muscles: { week: muscleSets(+from, +to), avg4w: Object.fromEntries(Object.entries(muscleSets(+addDays(to, -28), +to)).map(([g, n]) => [g, r1(n / 4)])), norm: MG_RANGE },
    weeks: weeklyData(8).map((x) => ({ d: isoDay(new Date(x.t)), workouts: x.cnt, tonnage: Math.round(x.ton), strengthPct: x.str })),
    body, goals: goals().map((g) => ({ title: goalTitle(g), done: g.done || undefined })),
    program: progs().map((p) => ({ name: p.name, days: DOW.filter((_, i) => sched()[i] === p.id), ex: progEx(p).map((e) => ({ n: e.name, m: e.muscle, goal: goalOf(e.name), superset: e.ss || undefined })) })),
    month: { n: c.n, day: cycDay(c), task: c.ch ? chTitle(c.ch) : undefined, fresh: c.ins },
    likes: likes(), settings: { sets: st.sets, goal: st.goal, step: st.step, rest: st.rest }, deload: deloadNow() || undefined,
    legend: 'sets: [кг, повторы, тяжесть 1 легко / 2 норм / 3 на пределе]; feel 1-5; st: done/skip',
  };
}
const coachHash = (s) => { let h = 5381; for (let i = 0; i < s.length; i++) h = ((h * 33) ^ s.charCodeAt(i)) >>> 0; return h.toString(36) + s.length; };
// прошлая неделя и текущая: если что-то изменилось с прошлой отправки (в том числе правка подходов), файл обновляется
function coachPending() {
  const now = weekStart(Date.now()), prev = +addDays(new Date(now), -7), sent = coachSt().sent, first = since();
  return [prev, now].map((t) => ({ id: isoDay(new Date(t)), end: isoDay(addDays(new Date(t), 6)), t })).filter((w) => w.end >= first).map((w) => {
    const rep = coachReport(w.t); if (w.t === now && !rep.workouts.length && !rep.days.some((d) => d.status === 'skip')) return null;
    const h = coachHash(JSON.stringify([rep.days, rep.workouts, rep.body, rep.goals, rep.program])); // без полей, которые меняются каждый день сами
    return sent[w.id] === h ? null : { id: w.id, body: JSON.stringify(rep), h };
  }).filter(Boolean);
}

// ---------- GitHub ----------
class CoachErr extends Error {}
class NetErr extends Error {}
async function gh(path, opt = {}) {
  const r = await fetch(COACH_API + path, { method: opt.method || 'GET', cache: 'no-store', body: opt.body, headers: { Authorization: 'Bearer ' + (opt.key || coachKey()), Accept: opt.raw ? 'application/vnd.github.raw+json' : 'application/vnd.github+json' } }).catch(() => { throw new NetErr('нет сети'); });
  if (r.status === 401) throw new CoachErr('Ключ не подходит или закончился срок. Создай новый.');
  if (r.status === 403 && r.headers.get('x-ratelimit-remaining') !== '0') throw new CoachErr('У ключа нет права записи. Нужно Contents: Read and write.');
  return r;
}
async function coachPut(w) {
  const path = `/contents/weeks/${w.id}.json`, old = await gh(path);
  if (!old.ok && old.status !== 404) throw new Error('GitHub ' + old.status);
  const sha = old.ok ? (await old.json()).sha : undefined;
  const r = await gh(path, { method: 'PUT', body: JSON.stringify({ message: `Неделя ${w.id}`, content: u8ToB64(new TextEncoder().encode(w.body)), sha }) });
  if (r.status === 404) throw new CoachErr('Ключ не видит репозиторий iron-reports. Выбери его при создании ключа.');
  if (!r.ok) throw new Error('GitHub ' + r.status);
}
async function coachPull() {
  const r = await gh('/contents/advice');
  if (r.status === 404) return false; // советов ещё не было
  if (!r.ok) throw new Error('GitHub ' + r.status);
  const have = coachAdv(), files = (await r.json()).filter((f) => /^\d{4}-\d\d-\d\d\.json$/.test(f.name)).sort((a, b) => (a.name < b.name ? 1 : -1)).slice(0, 12);
  let fresh = false; const out = [];
  for (const f of files) {
    const id = f.name.slice(0, 10), old = have.find((a) => a.id === id);
    if (old && old.sha === f.sha) { out.push(old); continue; }
    const q = await gh('/contents/advice/' + f.name, { raw: true }); if (!q.ok) throw new Error('GitHub ' + q.status);
    let j; try { j = JSON.parse(await q.text()); } catch { if (old) out.push(old); continue; }
    const arr = (v) => (Array.isArray(v) ? v.map(String) : []);
    out.push({ id, sha: f.sha, read: !!old && old.read, title: String(j.title || 'Разбор недели'), summary: String(j.summary || ''), focus: arr(j.focus), change: arr(j.change), add: arr(j.add) });
    if (!old) fresh = true;
  }
  S.set('coachAdv', out);
  return fresh;
}
let _coachRun = null;
function coachSync(force) {
  if (!coachKey()) return Promise.resolve(false);
  if (_coachRun) return force ? _coachRun.then(() => coachSync(true)) : _coachRun;
  if (!force && Date.now() - coachSt().poll < 15 * 60e3) return Promise.resolve(false);
  _coachRun = (async () => {
    let fresh = false;
    try {
      for (const w of coachPending()) { await coachPut(w); const s = coachSt(); coachSet({ sent: { ...Object.fromEntries(Object.entries(s.sent).slice(-6)), [w.id]: w.h }, last: Date.now() }); }
      fresh = await coachPull();
      coachSet({ poll: Date.now(), err: '' });
    } catch (e) {
      // нет сети — молча повторим при следующем открытии; проблему с ключом показываем
      if (e instanceof CoachErr) coachSet({ err: e.message, poll: Date.now() }); else if (!(e instanceof NetErr)) logErr('coach', e.message, e.stack);
    }
    _coachRun = null;
    coachAlarm();
    const h = location.hash || '#/', busy = !!$('#modal-root').innerHTML || !!active();
    if (h === '#/' && !busy) { route(); if (fresh) coachModal(); }
    else if (h === '#/coach' && !$('#coachKeyIn')) renderCoach();
    return fresh;
  })();
  return _coachRun;
}
// уведомление в понедельник: телефон сам в фоне в сеть не ходит, поэтому зовёт открыть приложение
function coachAlarm() {
  if (!NATIVE()) return;
  try {
    Android.cancelAlarm(COACH_ALARM);
    const mon = new Date(weekStart(Date.now())), at = new Date(mon); at.setHours(COACH_HOUR, 0, 0, 0);
    const wk = at > new Date() ? addDays(mon, -7) : mon; // какую неделю будут разбирать
    if (at <= new Date()) at.setDate(at.getDate() + 7);
    const id = isoDay(wk);
    if (!coachKey() || !coachSt().sent[id] || coachAdv().some((a) => a.id === id)) return;
    Android.notifyAt(COACH_ALARM, String(at.getTime()), 'Советы от ИИ-тренера', 'Открой IRON: разбор прошлой недели и на что сделать упор.');
  } catch {}
}

// ---------- советы ----------
const advRange = (id) => { const a = dayDate(id); return `${dShort(a)} – ${dShort(addDays(a, 6))}`; };
const advHtml = (a) => `<div class="note acc-b">${esc(a.summary)}</div>` + [['focus', 'На что сделать упор'], ['change', 'Что изменить'], ['add', 'Что добавить']]
  .filter(([k]) => a[k].length).map(([k, t]) => `<div class="lab">${t}</div><div class="note"><ul class="plain coach-ul">${a[k].map((x) => `<li>${esc(x)}</li>`).join('')}</ul></div>`).join('');
function coachRead(id) { const L = coachAdv(), a = L.find((x) => x.id === id); if (a && !a.read) { a.read = true; S.set('coachAdv', L); } }
function coachModal() {
  const a = coachAdv()[0]; if (!a || a.read) return;
  modal(`<h2>Новые советы от ИИ-тренера</h2><div class="faint" style="font-size:13px">Неделя ${advRange(a.id)}</div><div class="gap8"></div><div class="note acc-b"><b>${esc(a.title)}</b><br>${esc(a.summary)}</div>
    <div class="gap14"></div><button class="btn btn-primary" onclick="closeModal();go('#/coach')">Посмотреть советы</button><div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Позже</button>`);
}
function coachCard() {
  if (!coachKey()) return '';
  const a = coachAdv()[0], err = coachSt().err;
  return (a && !a.read ? `<button class="row cur" style="margin-top:10px" onclick="go('#/coach')"><div class="mark">ИИ</div><div class="mid"><div class="t">Новые советы от ИИ-тренера</div><div class="s">${esc(a.title)}</div></div><div class="r acc">›</div></button>` : '')
    + (err ? `<div class="note bad-b" style="margin-top:10px" onclick="go('#/coach')"><b>Отчёты тренеру не уходят.</b> ${esc(err)}</div>` : '');
}
function renderCoach() {
  const key = coachKey(), st = coachSt(), L = coachAdv(), a = L[0];
  if (a) coachRead(a.id);
  const time = (t) => new Date(t).toLocaleString('ru-RU', { day: 'numeric', month: 'long', hour: '2-digit', minute: '2-digit' });
  const setup = `<div class="note acc-b">После каждой тренировки приложение отправляет отчёт за неделю в твой закрытый репозиторий. В понедельник ИИ-тренер его разбирает, и советы появляются здесь.</div>
    <div class="lab">Подключить за 3 шага</div><div class="note"><ol class="plain coach-ul"><li>Нажми «Создать ключ» и войди в GitHub.</li><li>В «Repository access» выбери «Only select repositories» и отметь <b>iron-reports</b>. Права уже заполнены. Внизу нажми «Generate token».</li><li>Скопируй ключ и вставь его сюда.</li></ol></div>
    <div class="gap8"></div><button class="btn btn-dark" onclick="openUrl(COACH_KEY_URL)">Создать ключ на GitHub</button>
    <div class="field"><label>Ключ</label><input id="coachKeyIn" type="password" autocomplete="off" placeholder="github_pat_…"></div>
    <div class="gap14"></div><button class="btn btn-primary" id="coachGo" onclick="coachConnect()">Подключить</button>
    <div class="faint" style="font-size:12px;margin-top:8px">Ключ хранится только на этом телефоне и не попадает в файлы резервных копий. Отправляются тренировки, веса, пропуски, самочувствие, вес тела, замеры и цели. Фото не отправляются.</div>`;
  const status = `${st.err ? `<div class="note bad-b"><b>Отчёты не уходят.</b> ${esc(st.err)}</div><div class="gap8"></div>` : ''}<div class="note">${st.last ? `Последний отчёт отправлен ${time(st.last)}.` : 'Отчёт ещё не отправлялся.'} Разбор приходит в понедельник.</div>
    <div class="gap8"></div><div class="btn-row"><button class="btn btn-dark btn-sm" onclick="coachNow()">Проверить сейчас</button><button class="btn btn-ghost btn-sm" onclick="coachOff()">Отключить</button></div>`;
  view(`<div class="wk-top"><button class="ic-btn" onclick="goBack('#/')">←</button><div class="mid"><div class="eyebrow">ИИ-тренер</div><div class="ttl">${a ? esc(a.title) : 'Советы по неделе'}</div></div></div>
  <div class="pad" style="padding-top:6px">${a ? `<div class="faint" style="font-size:12px;margin-bottom:8px">Неделя ${advRange(a.id)}</div>${advHtml(a)}<div class="lab">Отчёты</div>` : ''}
    ${key ? status : setup}
    ${L.length > 1 ? `<div class="lab">Прошлые разборы</div><div class="list">${L.slice(1).map((x) => `<button class="row" onclick="coachOld('${x.id}')"><div class="mid"><div class="t">${esc(x.title)}</div><div class="s">${advRange(x.id)}</div></div><div class="r faint">›</div></button>`).join('')}</div>` : ''}
    <div class="gap24"></div></div>`);
}
function coachOld(id) { const a = coachAdv().find((x) => x.id === id); if (!a) return; coachRead(id); modal(`<h2>${esc(a.title)}</h2><div class="faint" style="font-size:13px">Неделя ${advRange(id)}</div><div class="gap8"></div>${advHtml(a)}<div class="gap14"></div><button class="btn btn-primary" onclick="closeModal()">Закрыть</button>`); }
async function coachConnect() {
  const key = ($('#coachKeyIn').value || '').trim(), b = $('#coachGo'); if (!key) { toast('Вставь ключ'); return; }
  b.disabled = true; b.textContent = 'Проверяю…';
  let msg = '';
  try {
    const r = await gh('', { key });
    if (r.status === 404) msg = 'Ключ не видит репозиторий iron-reports. Выбери его в «Repository access» при создании ключа.';
    else if (!r.ok) msg = 'GitHub ответил ' + r.status + '. Попробуй позже.';
    else if (!(await r.json()).private) msg = 'Репозиторий iron-reports открыт для всех, отчёты туда не отправляю. Сделай его закрытым.';
  } catch (e) { msg = e instanceof CoachErr ? e.message : 'Нет связи с GitHub. Проверь интернет.'; }
  if (msg) { tell('Не получилось подключить', msg); if (b.isConnected) { b.disabled = false; b.textContent = 'Подключить'; } return; }
  S.set('coachKey', key); S.del('coach');
  if (window.Android && Android.askNotifications) { try { Android.askNotifications(); } catch {} }
  if ((location.hash || '') === '#/coach') renderCoach();
  await coachSync(true);
  toast(coachSt().err ? 'Ключ сохранён, но отчёт не ушёл' : 'Готово, тренер подключён');
}
async function coachNow() {
  toast('Проверяю…'); const n = coachAdv().length; await coachSync(true);
  const s = coachSt(); toast(s.err ? s.err : Date.now() - s.poll > 60e3 ? 'Нет связи с GitHub' : coachAdv().length > n ? 'Пришли новые советы' : 'Новых советов пока нет');
}
async function coachOff() { if (!(await ask('Отключить ИИ-тренера?', 'Ключ удалится с телефона, полученные советы останутся.', { ok: 'Отключить', bad: true }))) return; S.del('coachKey'); S.del('coach'); coachAlarm(); renderCoach(); }
function coachSettingsRow() { const st = coachSt(); return `<button class="row" style="margin-bottom:10px" onclick="go('#/coach')"><div class="mark">ИИ</div><div class="mid"><div class="t">ИИ-тренер</div><div class="s">${!coachKey() ? 'Советы раз в неделю по твоим тренировкам' : st.err ? 'Нужен новый ключ' : st.last ? 'Отчёт отправлен ' + dShort(st.last) : 'Подключён'}</div></div><div class="r faint">›</div></button>`; }

document.addEventListener('DOMContentLoaded', () => { setTimeout(() => coachSync(), 1500); });
document.addEventListener('visibilitychange', () => { if (!document.hidden) coachSync(); });
