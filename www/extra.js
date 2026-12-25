/* IRON 1.21 — дополнительные упражнения: добавить прямо во время тренировки, увидеть в календаре
   и повторить на следующей такой же тренировке. Подключается после app.js.
   Добавленное упражнение — обычный элемент списка тренировки с пометкой extra: true. */
'use strict';

const EXTRA_TAG = '<span class="chip2 acc" style="padding:2px 6px;font-size:10px;margin-left:6px">ДОП</span>';
// добавленные и реально сделанные (без подходов — не считаются)
const extrasOf = (w) => (w.list || []).filter((x) => x.extra && x.sets.length);
const plusCount = (ws) => ws.reduce((n, w) => n + extrasOf(w).length, 0);
// список без добавленных, но так и не начатых упражнений: они не должны портить «выполнено N из M»
const countedList = (a) => a.list.filter((x) => !x.extra || x.sets.length);

// ---------- прошлые такие же тренировки ----------
const sameWorkout = (w, a) => (a.pid ? w.pid === a.pid || (!w.pid && w.type === a.type) : !w.pid && w.type === a.type);
const pastSame = (a) => hist().filter((w) => w.status === 'completed' && w.id !== a.id && sameWorkout(w, a)).sort((p, q) => (p.start < q.start ? 1 : -1));
const notInWorkout = (a, xs) => { const have = new Set(a.list.map((x) => x.name)); return xs.filter((x) => !have.has(x.name) && have.add(x.name)); };
// что добавлял в прошлый раз (только последняя такая же тренировка)
function lastExtras(a) {
  const w = pastSame(a)[0];
  return { w, xs: w ? notInWorkout(a, extrasOf(w)) : [] };
}

// ---------- добавить во время тренировки ----------
function addExModal() {
  const a = active(); if (!a) return;
  _swapK = -1; // общий со «Заменить» список: -1 = не замена, а добавление
  modal(`<h2>Добавить упражнение</h2>
    <div class="faint" style="font-size:13px">Только в сегодняшнюю тренировку. В следующий раз предложу повторить.</div>
    <div class="field"><input id="swQ" type="search" placeholder="Поиск: жим, тяга, гантели…" oninput="swapList()"></div>
    <div id="swList" style="margin-top:10px"></div>
    <div class="gap14"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Отмена</button>`);
  swapList();
}
// при пустом поиске — то, что уже добавлял в такую тренировку раньше
const addedBefore = (a) => notInWorkout(a, pastSame(a).flatMap(extrasOf)).map((x) => exInfo(x.name)).filter(Boolean).slice(0, 6);

function pushExtra(a, name, muscle) { a.list.push({ name, muscle: muscle || '', st: 'todo', sets: [], sg: null, extra: true }); }
function doAddEx(id) {
  const a = active(), e = exById(id); if (!a || !e) return;
  if (a.list.some((x) => x.name === e.name)) { toast('Это упражнение уже есть в тренировке'); return; }
  pushExtra(a, e.name, e.muscle); a.msg = null;
  saveActive(a); closeModal(); rerenderKeepInputs();
  toast(`Добавлено: ${e.name}`);
}
function doAddDb(k) { const ex = ensureDbK(k); if (ex) doAddEx(ex.id); }
function doAddOwn() {
  const name = (($('#swQ') || {}).value || '').trim(); if (!name) return;
  const all = lib();
  let ex = all.find((x) => x.name.toLowerCase() === name.toLowerCase());
  if (!ex) { ex = { id: uid('x'), name, muscle: '', desc: '', yt: '', photo: '', note: '', goal: '' }; all.push(ex); S.set('lib', all); }
  doAddEx(ex.id);
}
// перерисовка экрана без потери уже набранных веса и повторов
function rerenderKeepInputs() {
  const v = ['inW', 'inR'].map((id) => [id, $('#' + id) ? $('#' + id).value : null]);
  route();
  v.forEach(([id, val]) => { if (val != null && $('#' + id)) $('#' + id).value = val; });
}
function removeExtra(k) {
  const a = active(), x = a && a.list[k]; if (!x || !x.extra || x.sets.length) return;
  a.list.splice(k, 1);
  if (a.cur === k) a.cur = null; else if (a.cur > k) a.cur--;
  saveActive(a); route(); toast(`Убрано: ${x.name}`);
}

// ---------- «повторить, как в прошлый раз?» ----------
function askExtras() {
  const a = active(); if (!a || !a.askExtra) return;
  const { w, xs } = lastExtras(a);
  if (!xs.length) { a.askExtra = false; saveActive(a); return; }
  modal(`<h2>Повторить, как в прошлый раз?</h2>
    <div class="faint" style="font-size:13px">${dFull(w.start)} в тренировку «${esc(a.type)}» ты добавлял:</div>
    <div class="list" style="margin-top:10px">${xs.map((x, i) => `<label class="row"><div class="th" style="${bg(photoOf(x.name))}"></div><div class="mid"><div class="t">${esc(x.name)}</div><div class="s">${x.sets.map(setStr).join(' · ')}</div></div>
      <input class="ax" type="checkbox" checked data-i="${i}" style="width:22px;height:22px;accent-color:var(--accent)"></label>`).join('')}</div>
    <div class="gap14"></div><button class="btn btn-primary" onclick="answerExtras(true)">${xs.length > 1 ? 'Добавить отмеченные' : 'Да, добавить'}</button>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="answerExtras(false)">Не сегодня</button>`);
}
function answerExtras(yes) {
  const a = active(); if (!a) return closeModal();
  const on = new Set([...document.querySelectorAll('.ax:checked')].map((c) => +c.dataset.i));
  const xs = yes ? lastExtras(a).xs.filter((x, i) => on.has(i)) : [];
  xs.forEach((x) => pushExtra(a, x.name, x.muscle));
  a.askExtra = false; saveActive(a); closeModal(); route();
  if (xs.length) toast(`Добавлено: ${xs.map((x) => x.name).join(', ')}`);
}

// ---------- календарь ----------
function extrasHtml(ws) {
  const xs = ws.flatMap(extrasOf); if (!xs.length) return '';
  return `<div class="note acc-b" style="margin-top:12px"><div class="eyebrow" style="margin-bottom:6px">Добавлено дополнительно</div>${xs.map((x) => `<b>${esc(x.name)}</b><br><span class="faint">${x.sets.map(setStr).join(' · ')}</span>`).join('<br>')}</div>`;
}
