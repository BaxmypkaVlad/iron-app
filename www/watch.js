/* IRON 1.24 — тренировка на часах (Wear OS). Подключается последним.
   Телефон отдаёт часам снимок тренировки, часы присылают очередь событий («записан подход», «упражнение закончено»…).
   Часы работают сами по себе и повторяют события, пока телефон их не подтвердит (ack), поэтому телефон может быть
   заблокирован или вне связи. Формат описан в wear/README.md. Снимок и события одинаково применяет Core.java на часах. */
'use strict';

const WATCH = () => !!(window.Android && Android.watchPut);
const watchHello = () => { try { return JSON.parse(Android.watchHello() || 'null'); } catch { return null; } };

// часы на руке и уже завели этот таймер — сигнал подадут они
const watchBuzzes = () => { try { return !!(window.Android && Android.watchBuzzes && Android.watchBuzzes() === true); } catch { return false; } };

// ---------- телефон → часы ----------
function watchState() {
  const a = active(), st = settings(), t = S.get('timer', null);
  const out = { v: 1, ack: S.get('watchAck', {}), id: null };
  if (!a) return out;
  return {
    ...out, id: a.id, type: a.type, start: Date.parse(a.start), warm: a.warm, mode: a.mode || null,
    need: st.sets, step: st.step, vibe: st.vibe,
    cur: a.cur != null && a.list[a.cur] ? a.list[a.cur].name : null,
    timer: t && t.end > Date.now() ? { end: Math.round(t.end), dur: t.dur, label: t.label } : null,
    list: a.list.map((x) => {
      const f = prefillOf(a, { ...x, sets: [] }), prev = prevResult(x.name);
      return {
        name: x.name, st: x.st, sg: x.sg ?? null, target: x.target || null, goal: goalOf(x.name), rest: restOf(x.name),
        w0: f.w === '' ? null : +f.w, r0: f.r === '' ? null : +f.r,
        prev: prev ? prev.sets.map((s) => ({ w: +s.w, r: +s.r })) : [],
        sets: x.sets.map((s) => ({ w: +s.w, r: +s.r, t: s.t || 0, ...(s.e ? { e: s.e } : {}) })),
      };
    }),
  };
}
let _wLast = null, _wT = null;
function watchPush(force) {
  if (!WATCH()) return;
  try {
    const s = JSON.stringify(watchState());
    if (s === _wLast && !force) return;
    _wLast = s;
    Android.watchPut(s.replace('{', `{"rev":${Date.now()},`));
  } catch (e) { logErr('watch', e.message, e.stack); }
}
// любое изменение тренировки, таймера, настроек или упражнений уходит на часы одной пачкой
const WATCH_KEYS = new Set(['active', 'timer', 'settings', 'lib', 'watchAck']);
const watchTouch = (k) => { if (WATCH_KEYS.has(k) && WATCH()) { clearTimeout(_wT); _wT = setTimeout(watchPush, 60); } };
const _sSet = S.set, _sDel = S.del;
S.set = function (k, v) { _sSet.call(S, k, v); watchTouch(k); };
S.del = function (k) { _sDel.call(S, k); watchTouch(k); };

// ---------- часы → телефон ----------
// Одно событие применяется к тренировке. true — что-то изменилось.
function watchApply(w, ev) {
  const find = (name) => w.list.find((x) => x.name === name);
  if (ev.set) {
    let x = find(ev.set.ex);
    // упражнение успели заменить на телефоне: подход всё равно не теряем
    if (!x) { x = { name: ev.set.ex, muscle: (exInfo(ev.set.ex) || {}).muscle || '', st: 'todo', sets: [], sg: null, extra: true }; w.list.push(x); }
    if (!x.sets.some((s) => s.t === ev.set.t)) x.sets.push({ w: ev.set.w, r: ev.set.r, t: ev.set.t });
    if (x.st === 'skip') x.st = 'todo';
  }
  if (ev.del) { const x = find(ev.del.ex), j = x ? x.sets.findIndex((s) => s.t === ev.del.t) : -1; if (j >= 0) x.sets.splice(j, 1); }
  if (ev.rate) { const x = find(ev.rate.ex), s = x && x.sets.find((z) => z.t === ev.rate.t); if (s) { if (ev.rate.e) s.e = ev.rate.e; else delete s.e; } }
  if (ev.st) for (const n in ev.st) { const x = find(n); if (x) x.st = ev.st[n] === 'skip' && x.sets.length ? 'done' : ev.st[n]; }
  if ('warm' in ev && ev.warm > w.warm) w.warm = ev.warm;
  if ('cur' in ev) { const i = ev.cur == null ? -1 : w.list.findIndex((x) => x.name === ev.cur); w.cur = i < 0 ? null : i; }
}
// тренировку уже завершили на телефоне, а подходы с часов дошли позже — дописываем в историю
function watchApplyHist(evs) {
  const all = hist(); let n = 0;
  for (const ev of evs) {
    const w = all.find((x) => x.id === ev.wid); if (!w || !(ev.set || ev.del || ev.rate)) continue;
    watchApply(w, { set: ev.set, del: ev.del, rate: ev.rate }); delete w.cur; n++;
    w.list.forEach((x) => { if (x.sets.length) x.st = 'done'; else if (x.st !== 'skip') x.st = 'skip'; });
  }
  if (n) { recalcRecords(all); S.set('workouts', all); }
  return n;
}
function watchReceive() {
  if (!WATCH()) return;
  let box; try { box = JSON.parse(Android.watchInbox() || 'null'); } catch { box = null; }
  if (!box || !box.src || !Array.isArray(box.ev)) return;
  const ack = S.get('watchAck', {}), from = ack[box.src] || 0;
  const evs = box.ev.filter((e) => e.n > from).sort((p, q) => p.n - q.n);
  if (!evs.length) { if (box.ev.length) watchPush(true); return; } // часы не получили подтверждение — повторим
  const a = active(), mine = a ? evs.filter((e) => e.wid === a.id) : [], late = evs.filter((e) => !a || e.wid !== a.id);
  const setsN = mine.filter((e) => e.set).length;
  if (mine.length) { mine.forEach((e) => watchApply(a, e)); a.msg = null; saveActive(a); }
  const lateN = watchApplyHist(late);
  S.set('watchAck', { [box.src]: evs[evs.length - 1].n });
  const tm = mine.filter((e) => 'timer' in e).pop();
  if (tm) {
    if (tm.timer && tm.timer.end > Date.now()) { S.set('timer', tm.timer); nativeTimer(tm.timer); _over = 0; tick(); }
    else if (S.get('timer', null) || !tm.timer) stopRest();
  }
  const h = location.hash || '#/';
  if (mine.length && isWk()) { if (h === '#/w/ex' && a.cur == null) go('#/w'); else if (h === '#/w/warm' && a.warm >= 2) go('#/w'); else if (h === '#/w' && a.cur != null && setsN) go('#/w/ex'); else route(); }
  else if (h === '#/' || (lateN && (h.startsWith('#/h/') || h.startsWith('#/done/')))) route();
  if (setsN || lateN) toast(setsN + lateN > 1 ? `С часов: подходов — ${setsN + lateN}` : 'Подход с часов записан');
}
window.__watch = () => { try { watchReceive(); } catch (e) { logErr('watch', e.message, e.stack); } };

// ---------- настройки ----------
function watchSettingsRow() {
  if (!WATCH()) return '';
  const h = watchHello();
  return `<button class="row" style="margin-bottom:10px" onclick="watchModal()"><div class="mark">⌚</div><div class="mid"><div class="t">Часы</div><div class="s">${h ? `Подключены · IRON ${esc(h.ver)}` : 'Тренировка на Pixel Watch: не подключены'}</div></div><div class="r faint">›</div></button>`;
}
function watchModal() {
  const h = watchHello();
  modal(`<h2>Часы</h2>
    <div class="note acc-b">Начни тренировку на телефоне и открой IRON на часах: там то же упражнение, вес и повторы, отдых и «Продолжить». Подходы с часов появятся здесь сами. Конец отдыха сигналит одно устройство: часы, если они на руке, иначе телефон.</div>
    <div class="gap8"></div><div class="note">${h ? `На часах стоит IRON <b>${esc(h.ver)}</b>. Последняя связь: ${new Date(h.t).toLocaleString('ru-RU', { day: 'numeric', month: 'long', hour: '2-digit', minute: '2-digit' })}.` : 'Приложение на часах ещё не найдено. Оно ставится отдельно, один раз через компьютер.'}</div>
    <div class="gap14"></div><button class="btn btn-primary" onclick="watchPush(true);closeModal();toast('Отправлено на часы')">Отправить тренировку на часы</button>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Закрыть</button>`);
}

document.addEventListener('DOMContentLoaded', () => { if (!WATCH()) return; try { Android.watchPull(); } catch {} __watch(); watchPush(); });
document.addEventListener('visibilitychange', () => { if (!document.hidden && WATCH()) { try { Android.watchPull(); } catch {} __watch(); } });
