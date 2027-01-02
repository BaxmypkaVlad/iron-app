/* IRON — плавность интерфейса. Подключается последним и только украшает: данные и логика тренировок здесь не меняются.
   Переходы между экранами — View Transitions (WebView 111+); где их нет, экраны просто проявляются.
   app.js зовёт Motion.before/after вокруг каждой перерисовки экрана и Motion.ghost для исчезающих деталей. */
'use strict';

DEF_SET.motion = matchMedia('(prefers-reduced-motion: reduce)').matches ? 'off' : 'full';

const Motion = window.Motion = (() => {
  const root = document.documentElement;
  const on = () => settings().motion !== 'off';
  const sync = () => root.classList.toggle('mo', on());
  sync();
  const hasVT = () => !!document.startViewTransition;
  const visible = (el) => { const r = el.getBoundingClientRect(); return r.width > 0 && r.bottom > 0 && r.top < innerHeight; };

  // копия исчезающего элемента доигрывает уход; номера и обработчики у неё снимаются, чтобы её никто не нашёл и не нажал
  function ghost(el, cls) {
    if (!on()) return;
    const g = el.cloneNode(true); g.classList.add('ghost', cls);
    [g, ...g.querySelectorAll('[id]')].forEach((x) => x.removeAttribute('id'));
    document.body.appendChild(g); setTimeout(() => g.remove(), 320);
  }

  // ---------- перерисовка экрана ----------
  const key = (s) => s && s.querySelector('.wk-top .ttl') ? s.querySelector('.wk-top .ttl').textContent : '';
  function before(same) {
    if (!same || !on()) return null;
    const s = $('#view .screen'); if (!s) return null;
    const inp = s.querySelector('.inputs');
    return {
      key: key(s), inp: inp ? inp.getBoundingClientRect().top : null,
      sets: [...s.querySelectorAll('.set[data-j]')].map((x) => ({ t: x.querySelector('.v').textContent, top: x.getBoundingClientRect().top })),
      seg: [...s.querySelectorAll('.seg')].map((g) => [...g.children].findIndex((b) => b.classList.contains('on'))),
      rate: !!s.querySelector('.rate .on'),
      grp: [...s.querySelectorAll('.sgrp')].map((g) => ({ open: g.classList.contains('open'), h: g.offsetHeight })),
    };
  }
  const flip = (el, dy) => { if (Math.abs(dy) > 1) el.animate([{ translate: `0 ${dy}px` }, { translate: '0 0' }], { duration: 340, easing: 'cubic-bezier(.22,.9,.28,1)' }); };
  function after(same, b) {
    if (!on()) return;
    const s = $('#view .screen'); if (!s) return;
    if (!same) { enter(s); return; }
    if (!b) return;
    if (b.key !== key(s)) { if (s.querySelector('.ex-hero')) s.classList.add('slide-l'); return; } // суперсет сам перешёл к следующему
    const sets = [...s.querySelectorAll('.set[data-j]')], n = sets.length, was = b.sets.length;
    if (n === was + 1) { const x = sets[n - 1]; x.classList.add(x.querySelector('.pr') ? 'set-pr' : 'set-new'); }
    else if (n === was - 1) {
      let k = sets.findIndex((x, j) => x.querySelector('.v').textContent !== b.sets[j].t); if (k < 0) k = n;
      sets.slice(k).forEach((x, j) => flip(x, b.sets[k + j + 1].top - x.getBoundingClientRect().top));
    }
    const inp = s.querySelector('.inputs');
    if (inp && b.inp != null && n !== was) { const dy = b.inp - inp.getBoundingClientRect().top; for (let e = inp; e; e = e.nextElementSibling) flip(e, dy); }
    const r = s.querySelector('.rate .on'); if (r && n === was) r.classList.add('pick');
    s.querySelectorAll('.seg').forEach((g, i) => {
      const now = [...g.children].findIndex((x) => x.classList.contains('on')), old = b.seg[i];
      if (old == null || old < 0 || now < 0 || old === now || b.seg.length !== s.querySelectorAll('.seg').length) return;
      const A = g.children[now], B = g.children[old], ca = getComputedStyle(A), cb = getComputedStyle(B);
      const f = (c) => ({ backgroundColor: c.backgroundColor, borderColor: c.borderColor, color: c.color }), o = { duration: 220, easing: 'ease' };
      A.animate([f(cb), f(ca)], o); B.animate([f(ca), f(cb)], o);
    });
    const gs = [...s.querySelectorAll('.sgrp')];
    if (gs.length === b.grp.length) gs.forEach((g, i) => {
      if (g.classList.contains('open') === b.grp[i].open) return;
      g.animate([{ height: b.grp[i].h + 'px' }, { height: g.offsetHeight + 'px' }], { duration: 320, easing: 'cubic-bezier(.32,.72,0,1)' });
      const c = g.querySelector('.chev'); if (c) c.animate([{ transform: b.grp[i].open ? 'rotate(90deg)' : 'rotate(0)' }, { transform: b.grp[i].open ? 'rotate(0)' : 'rotate(90deg)' }], { duration: 260, easing: 'ease' });
    });
  }

  // ---------- появление нового экрана ----------
  let _back = false, _casc = true; // каскад карточек — при запуске, начале и итоге тренировки; остальные экраны едут целиком
  function enter(s) {
    if (_back) return; // при возврате экран должен стоять на месте, без повторного появления
    charts(s);
    s.classList.add('enter'); if (_casc) s.classList.add('cascade');
    let i = 0;
    s.querySelectorAll('.pad').forEach((p) => [...p.children].forEach((c) => {
      if (c.classList.contains('list')) [...c.children].slice(0, 14).forEach((x) => x.style.setProperty('--i', i++));
      else c.style.setProperty('--i', /^gap/.test(c.className) ? i : i++);
    }));
    setTimeout(() => s.classList.remove('enter', 'cascade'), 1500);
    s.querySelectorAll('.stat .num, .big-num').forEach(countUp);
    const h = location.hash;
    if (h.startsWith('#/done/')) { const w = hist().find((x) => x.id === h.slice(7)); if (w && !w.rec && w.list.filter((x) => x.st === 'done').length / w.list.length >= 0.5) setTimeout(confetti, 350, (w.records || []).length); }
  }
  function countUp(el) {
    const t = el.firstChild; if (!t || t.nodeType !== 3) return;
    const end = t.data, m = /^\s*(\d+)(?:,(\d+))?\s*$/.exec(end); if (!m) return;
    const to = parseFloat(m[1] + '.' + (m[2] || 0)), d = (m[2] || '').length; if (to < 2) return;
    const t0 = performance.now(), dur = Math.min(900, 380 + to * 12);
    const step = (now) => {
      const p = Math.min(1, Math.max(0, (now - t0) / dur)), v = to * (1 - Math.pow(1 - p, 3));
      if (p >= 1 || !el.isConnected) { t.data = end; return; }
      t.data = v.toFixed(d).replace('.', ','); requestAnimationFrame(step);
    };
    t.data = d ? '0,' + '0'.repeat(d) : '0'; requestAnimationFrame(step);
  }
  const io = 'IntersectionObserver' in window ? new IntersectionObserver((es) => es.forEach((e) => {
    if (!e.isIntersecting) return; io.unobserve(e.target); e.target.classList.remove('ch-wait'); e.target.classList.add('ch-go');
  }), { threshold: 0.15 }) : null;
  function charts(box) {
    if (!io || !on()) return;
    box.querySelectorAll('.chart svg').forEach((v) => {
      v.querySelectorAll('path[fill=none]').forEach((p) => p.setAttribute('pathLength', 1));
      ['rect', 'circle'].forEach((q) => v.querySelectorAll(q).forEach((x, i) => x.style.setProperty('--i', i)));
      v.classList.add('ch-wait'); io.observe(v);
    });
  }

  // ---------- переходы ----------
  const TAB = ['#/', '#/progress', '#/lib', '#/settings'];
  let _from = location.hash || '#/', _tap = null, _vt = 0;
  document.addEventListener('click', (e) => { const r = e.target.closest && e.target.closest('.row, .tpl-card'); const th = r && r.querySelector('.th'); _tap = th ? { th, t: Date.now() } : null; }, true);
  function kind(from, to) {
    const a = TAB.indexOf(from), b = TAB.indexOf(to);
    if (a >= 0 && b >= 0) return b > a ? 'tab-r' : 'tab-l';
    if (to.startsWith('#/done/') || (from === '#/' && to.startsWith('#/w'))) return 'zoom';
    if (_isBack || b >= 0 || (to === '#/w' && from.startsWith('#/w/'))) return 'back';
    return 'fwd';
  }
  const HERO = '.ex-hero, .photo-prev';
  const img = (el) => el.style.backgroundImage;
  const named = new Set();
  const name = (el, n) => { el.style.setProperty('view-transition-name', n, 'important'); named.add(el); };
  const unname = () => { named.forEach((el) => el.style.removeProperty('view-transition-name')); named.clear(); };
  function run(k, work) {
    const id = ++_vt;
    root.dataset.nav = k;
    const vt = document.startViewTransition(work);
    vt.ready.catch(() => {}); // новый переход перебил прежний — это нормально
    vt.finished.catch(() => {}).then(() => { if (id === _vt) { unname(); delete root.dataset.nav; } });
  }
  const _route = routeChange;
  routeChange = function () {
    const from = _from, to = location.hash || '#/'; _from = to;
    if (!on() || from === to || document.hidden) { _back = _isBack; _route(); return; }
    let k = kind(from, to); _back = k === 'back'; _casc = k === 'zoom' || !hasVT();
    if (!hasVT()) { _route(); return; }
    unname();
    // общее фото: строка списка ↔ крупный снимок упражнения
    let src = null;
    const hero = $('#view').querySelector(HERO);
    if (k === 'fwd' && _tap && Date.now() - _tap.t < 700 && _tap.th.isConnected && img(_tap.th) && visible(_tap.th)) src = _tap.th;
    else if (k === 'fwd' && from === '#/w' && to === '#/w/ex') { const a = active(), ph = a && a.cur != null && a.list[a.cur] ? photoOf(a.list[a.cur].name) : ''; if (ph) src = [...document.querySelectorAll('#view .th')].find((t) => img(t).includes(ph) && visible(t)) || null; }
    else if (k === 'back' && hero && img(hero) && visible(hero)) src = hero;
    _tap = null;
    const pic = src && img(src);
    if (src) name(src, 'photo');
    const sheet = [...document.querySelectorAll('.modal-bg')].pop(); if (sheet) name(sheet, 'sheet');
    run(k, () => {
      _quiet = true; try { _route(); } finally { _quiet = false; }
      document.querySelectorAll('.modal-bg.ghost').forEach((g) => g.remove());
      unname();
      if (!pic) return;
      const t = [...$('#view').querySelectorAll(k === 'back' ? '.th' : HERO)].find((x) => img(x) === pic && visible(x));
      if (t) { name(t, 'photo'); root.dataset.nav = k === 'back' ? 'photo-back' : 'photo'; }
    });
  };

  // ---------- окна: выезжают снизу, закрываются вниз, их можно смахнуть ----------
  let _quiet = false; // внутри перехода окно уводит сам переход
  const _modal = modal;
  modal = function (html) {
    const old = $('#modal-root .modal'), h = old ? old.offsetHeight : 0;
    _modal(html);
    if (!on() || !old) return;
    $('#modal-root .modal-bg').classList.add('swap'); // окно сменило содержимое: не выезжает заново, а подстраивает высоту
    const m = $('#modal-root .modal'), h2 = m.offsetHeight;
    if (Math.abs(h2 - h) > 4) m.animate([{ height: h + 'px' }, { height: h2 + 'px' }], { duration: 300, easing: 'cubic-bezier(.32,.72,0,1)' });
  };
  function sheetOut(bg) {
    if (bg && on() && !_quiet && !document.hidden) {
      const m = bg.querySelector('.modal'), y = m.scrollTop, g = bg.cloneNode(true);
      g.classList.remove('swap'); g.classList.add('ghost'); g.removeAttribute('onclick'); g.style.zIndex = getComputedStyle(bg).zIndex;
      g.querySelectorAll('[id]').forEach((x) => x.removeAttribute('id'));
      document.body.appendChild(g); g.querySelector('.modal').scrollTop = y;
      if (m._dy) { g.querySelector('.modal').style.cssText += `;animation:none;transform:translateY(${m._dy}px);transition:transform .2s ease-in`; requestAnimationFrame(() => requestAnimationFrame(() => { g.querySelector('.modal').style.transform = 'translateY(105%)'; })); }
      setTimeout(() => g.remove(), 280);
    }
  }
  const _close = closeModal;
  closeModal = function () { sheetOut($('#modal-root .modal-bg')); return _close(); };
  [[$('#modal-root'), () => closeModal()], [$('#ask-root'), () => askClose()]].forEach(([box, shut]) => {
    let d = null;
    box.addEventListener('touchstart', (e) => {
      const m = e.target.closest('.modal'); d = null;
      if (!m || !on() || e.touches.length !== 1 || e.target.closest('input, textarea, select')) return;
      for (let x = e.target; x && x !== m; x = x.parentElement) if (x.scrollTop > 0) return;
      if (m.scrollTop > 0) return;
      d = { m, x: e.touches[0].clientX, y: e.touches[0].clientY, t: Date.now(), go: false };
    }, { passive: true });
    box.addEventListener('touchmove', (e) => {
      if (!d) return;
      const dy = e.touches[0].clientY - d.y, dx = e.touches[0].clientX - d.x;
      if (!d.go) { if (Math.abs(dx) > 10 && Math.abs(dx) > dy) { d = null; return; } if (dy < -4) { d = null; return; } if (dy < 8) return; d.go = true; d.y += 8; d.m.style.animation = 'none'; d.m.style.transition = 'none'; }
      if (e.cancelable) e.preventDefault();
      d.m._dy = Math.max(0, e.touches[0].clientY - d.y); d.m.style.transform = `translateY(${d.m._dy}px)`;
    }, { passive: false });
    const end = (e) => {
      if (!d || !d.go) { d = null; return; }
      const { m, t } = d, dy = m._dy; d = null;
      const v = dy / Math.max(1, Date.now() - t);
      if (e.type === 'touchend' && (dy > m.offsetHeight * 0.32 || (v > 0.55 && dy > 40))) { shut(); return; }
      m._dy = 0; m.style.transition = 'transform .34s cubic-bezier(.22,.9,.28,1)'; m.style.transform = 'none';
    };
    box.addEventListener('touchend', end); box.addEventListener('touchcancel', end);
  });

  // ---------- соседнее упражнение: экран едет за пальцем ----------
  let _swiped = false;
  const canSwipe = (dir) => {
    const a = active(); if (!a || a.cur == null) return false;
    const g = groupOf(a, a.cur); let i = dir > 0 ? Math.max(...g) + 1 : Math.min(...g) - 1;
    if (dir < 0 && i >= 0) i = Math.min(...groupOf(a, i));
    if (i < 0 || i >= a.list.length) return false;
    const o = openIdx(a); return !(o >= 0 && o !== i && !groupOf(a, o).includes(i));
  };
  const _swipe = exSwipe;
  exSwipe = function (dir) {
    if (!on() || !hasVT() || !canSwipe(dir)) { _swipe(dir); return; }
    _swiped = true;
    run(dir > 0 ? 'next' : 'prev', () => { _swipe(dir); const s = $('#view .screen'); if (s) s.classList.remove('slide-l', 'slide-r'); });
  };
  (() => {
    let p = null;
    document.addEventListener('touchstart', (e) => {
      p = null;
      if (!on() || location.hash !== '#/w/ex' || e.touches.length !== 1 || e.target.closest('input, textarea, select, .modal-bg, .rest, .wk-foot, .inputs, .set[data-j], .nav')) return;
      p = { x: e.touches[0].clientX, y: e.touches[0].clientY, s: $('#view .screen'), lock: '' }; _swiped = false;
    }, { passive: true });
    document.addEventListener('touchmove', (e) => {
      if (!p) return;
      const dx = e.touches[0].clientX - p.x, dy = e.touches[0].clientY - p.y;
      if (!p.lock && (Math.abs(dx) > 12 || Math.abs(dy) > 12)) { p.lock = Math.abs(dx) > Math.abs(dy) * 1.5 ? 'x' : 'y'; p.ok = canSwipe(dx < 0 ? 1 : -1); }
      if (p.lock !== 'x') return;
      p.s.style.transition = 'none'; p.s.style.transform = `translateX(${dx * (canSwipe(dx < 0 ? 1 : -1) ? 0.55 : 0.16)}px)`;
    }, { passive: true });
    const end = () => {
      const q = p; p = null; if (!q || q.lock !== 'x' || _swiped || !q.s.isConnected) return;
      q.s.style.transition = 'transform .4s cubic-bezier(.22,.9,.28,1)'; q.s.style.transform = 'translateX(0)';
      setTimeout(() => { q.s.style.transition = ''; q.s.style.transform = ''; }, 420);
    };
    document.addEventListener('touchend', end, { passive: true }); document.addEventListener('touchcancel', end, { passive: true });
  })();

  // ---------- касания ----------
  const RIP = '.btn, .row[onclick], button.row, .type-card, .tpl-card, .sgrp-h, .nav a, .goal-mini, .ic-btn, .mini, .cal .d, .hedit';
  let ripT = 0;
  document.addEventListener('pointerdown', (e) => {
    const el = on() && e.target.closest && e.target.closest(RIP); if (!el || el.disabled) return;
    const x = e.clientX, y = e.clientY;
    clearTimeout(ripT);
    ripT = setTimeout(() => { // небольшая пауза: при прокрутке списка волна не мелькает
      if (!el.isConnected) return;
      const r = el.getBoundingClientRect(), R = Math.hypot(Math.max(x - r.left, r.right - x), Math.max(y - r.top, r.bottom - y));
      const w = document.createElement('span'), i = document.createElement('i'); w.className = 'rip';
      i.style.cssText = `width:${2 * R}px;height:${2 * R}px;left:${x - r.left - R}px;top:${y - r.top - R}px`;
      w.appendChild(i); el.appendChild(w); setTimeout(() => w.remove(), 600);
    }, 45);
  }, { passive: true });
  document.addEventListener('pointercancel', () => clearTimeout(ripT), { passive: true });
  const _bump = bump;
  bump = function (id, d) {
    _bump(id, d); if (!on()) return;
    const el = $('#' + id); if (el) el.animate([{ transform: `translateY(${d > 0 ? 9 : -9}px)`, opacity: 0.35 }, { transform: 'none', opacity: 1 }], { duration: 170, easing: 'cubic-bezier(.22,.9,.28,1)' });
  };
  const _wkSet = wkSet;
  wkSet = function (k) { _wkSet(k); charts($('#wkChart').parentNode); };

  // ---------- салют в конце тренировки ----------
  function confetti(rec) {
    if (!on() || document.hidden || !location.hash.startsWith('#/done/') || $('#confetti')) return;
    const c = document.createElement('canvas'); c.id = 'confetti'; document.body.appendChild(c);
    const q = Math.min(2, devicePixelRatio || 1), W = c.width = innerWidth * q, H = c.height = innerHeight * q, g = c.getContext('2d');
    const col = ['#E3B341', '#F2D58A', '#5BC27A', '#EDEDEF'], N = rec ? 120 : 70;
    const ps = Array.from({ length: N }, (_, i) => { const l = i % 2, a = (l ? -62 : -118) * Math.PI / 180 + (Math.random() - 0.5) * 0.9, v = (0.55 + Math.random() * 0.75) * H * 1.15; return { x: l ? 0 : W, y: H * 0.62, vx: Math.cos(a) * v * 0.62, vy: Math.sin(a) * v, r: Math.random() * 6, w: (Math.random() - 0.5) * 14, s: (4 + Math.random() * 5) * q, c: col[i % col.length] }; });
    let last = performance.now(); const t0 = last;
    const f = (now) => {
      const dt = Math.min(0.04, Math.max(0, (now - last) / 1000)), age = now - t0; last = now;
      g.clearRect(0, 0, W, H); g.globalAlpha = Math.max(0, Math.min(1, (2400 - age) / 700));
      for (const p of ps) { p.vy += H * 1.5 * dt; p.vx *= 1 - 1.1 * dt; p.vy *= 1 - 0.9 * dt; p.x += p.vx * dt; p.y += p.vy * dt; p.r += p.w * dt; g.save(); g.translate(p.x, p.y); g.rotate(p.r); g.fillStyle = p.c; g.fillRect(-p.s / 2, -p.s / 3, p.s, p.s * 0.66 * Math.abs(Math.cos(p.r * 1.3)) + 1); g.restore(); }
      if (age < 2400 && location.hash.startsWith('#/done/')) requestAnimationFrame(f); else c.remove();
    };
    requestAnimationFrame(f); haptic([18, 40, 18]);
  }

  return { on, sync, before, after, ghost, sheetOut };
})();
