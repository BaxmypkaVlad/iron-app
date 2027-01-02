/* IRON — свои окна вместо системных confirm/alert/prompt и выпадающих списков.
   ask/tell/askText возвращают Promise: пока окно открыто, приложение живёт (таймер, часы), поэтому после ответа
   данные надо читать заново, а не брать прочитанные до вопроса. Окна лежат в своём слое поверх обычных modal(). */
'use strict';

const _ask = { cur: null, q: [] };
function askOpen(o) {
  return new Promise((done) => {
    if (_ask.cur && (_ask.cur.key === o.key || _ask.q.some((x) => x.key === o.key))) { done(o.none); return; } // двойное нажатие
    o.done = done; if (_ask.cur) _ask.q.push(o); else askShow(o);
  });
}
function askShow(o) {
  _ask.cur = o; o.hash = location.hash;
  const r = $('#ask-root');
  r.innerHTML = `<div class="modal-bg"><div class="modal ask" role="dialog" aria-modal="true">${o.html}</div></div>`;
  r.querySelector('.modal-bg').addEventListener('click', (e) => {
    if (e.target === e.currentTarget) { askClose(); return; }
    const b = e.target.closest('[data-v]'); if (b && !b.disabled) askClose(o.val(b.dataset.v, r));
  });
  if (o.ready) o.ready(r);
}
// закрыть окно; без ответа — то же, что «Отмена»
function askClose(v) {
  const o = _ask.cur; if (!o) return false;
  if (window.Motion) Motion.sheetOut($('#ask-root .modal-bg'));
  $('#ask-root').innerHTML = ''; _ask.cur = null;
  o.done(v === undefined ? o.none : v);
  setTimeout(() => { if (!_ask.cur && _ask.q.length) askShow(_ask.q.shift()); }, 0);
  return true;
}
// экран под вопросом сменился (например, с часов) — вопрос больше не к месту
window.addEventListener('hashchange', () => { if (_ask.cur && _ask.cur.close && _ask.cur.hash !== location.hash) askClose(); });

const askBody = (t, text) => `<h2>${esc(t)}</h2>${text ? `<div class="ask-x">${esc(text)}</div>` : ''}<div class="gap14"></div>`;
// вопрос: ok — надпись на кнопке действия, no — на кнопке отказа, bad — действие удаляет данные
const ask = (t, text, { ok = 'Да', no = 'Отмена', bad = false } = {}) => askOpen({
  key: t + text, none: false, close: true, val: (v) => v === '1',
  html: `${askBody(t, text)}<button class="btn ${bad ? 'btn-bad' : 'btn-primary'}" data-v="1">${esc(ok)}</button><div class="gap8"></div><button class="btn btn-ghost" data-v="0">${esc(no)}</button>`,
});
const tell = (t, text = '') => askOpen({ key: t + text, none: undefined, val: () => undefined, html: `${askBody(t, text)}<button class="btn btn-primary" data-v="1">Понятно</button>` });
const askText = (t, val = '', ok = 'Сохранить') => askOpen({
  key: t, none: null, close: true, val: (v, r) => (v === '1' ? r.querySelector('input').value.trim() || null : null),
  html: `<h2>${esc(t)}</h2><div class="field"><input id="askIn" maxlength="60" autocomplete="off" enterkeyhint="done" value="${esc(val)}"></div><div class="gap14"></div>
    <button class="btn btn-primary" data-v="1">${esc(ok)}</button><div class="gap8"></div><button class="btn btn-ghost" data-v="0">Отмена</button>`,
  ready: (r) => {
    const i = r.querySelector('input'), b = r.querySelector('[data-v="1"]');
    i.addEventListener('input', () => { b.disabled = !i.value.trim(); });
    i.addEventListener('keydown', (e) => { if (e.key === 'Enter' && i.value.trim()) { e.preventDefault(); b.click(); } });
    setTimeout(() => { if (i.isConnected) { i.focus(); i.select(); } }, 60);
  },
});

// ---------- выпадающие списки ----------
// сам <select> нажатия не ловит (styles.css), поэтому системный список не открывается; значение и onchange остаются его
document.addEventListener('click', (e) => {
  const s = [...document.querySelectorAll('select')].find((x) => {
    if (!x.parentElement || !x.parentElement.contains(e.target)) return false;
    const r = x.getBoundingClientRect(); return e.clientX >= r.left && e.clientX <= r.right && e.clientY >= r.top && e.clientY <= r.bottom;
  });
  if (!s || s.disabled) return;
  e.preventDefault(); e.stopPropagation(); haptic();
  const lab = s.closest('.field, .sched-row'), t = (lab && (lab.querySelector('label, .d') || {}).textContent) || 'Выбери';
  const day = DOW.indexOf(t);
  askOpen({
    key: 'select', none: null, close: true, val: (v) => +v,
    html: `<h2>${esc(day >= 0 ? DOW_FULL[day] : t)}</h2><div class="list">${[...s.options].map((o, i) => `<button class="row ${i === s.selectedIndex ? 'cur' : ''}" data-v="${i}" ${o.disabled ? 'disabled' : ''}><div class="mid"><div class="t">${esc(o.textContent)}</div></div>${i === s.selectedIndex ? `<div class="mark cur">${IC_CHECK}</div>` : ''}</button>`).join('')}</div>`,
    ready: (r) => { const c = r.querySelector('.cur'), m = r.querySelector('.modal'); if (c) m.scrollTop = c.offsetTop - m.clientHeight / 2; },
  }).then((i) => {
    if (i === null || !s.isConnected || i === s.selectedIndex) return;
    s.selectedIndex = i; s.dispatchEvent(new Event('input', { bubbles: true })); s.dispatchEvent(new Event('change', { bubbles: true }));
  });
}, true);
