/* Телефон (настоящая страница www в Chromium) и часы (настоящий Core.java) обмениваются снимками и событиями.
   Запуск: см. wear/README.md. Проверяется сценарий тренировки и случайные действия с обеих сторон при пропаданиях связи. */
const { chromium } = require('playwright'), { spawn } = require('child_process'), path = require('path'), assert = require('assert');
const CP = process.env.PEER_CP; if (!CP) throw new Error('PEER_CP не задан');
const peer = spawn('java', ['-cp', CP, 'com.iron.tracker.Peer'], { stdio: ['pipe', 'pipe', 'ignore'] });
const rl = require('readline').createInterface({ input: peer.stdout }), wait = [];
rl.on('line', (l) => wait.shift()(JSON.parse(l)));
const watch = (cmd, o = {}) => new Promise((r) => { wait.push(r); peer.stdin.write(JSON.stringify({ do: cmd, now: Date.now(), ...o }) + '\n'); });
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
let seed = +process.env.SEED || 7; const rnd = (n) => { seed = (seed * 1103515245 + 12345) & 0x7fffffff; return (seed >> 8) % n; };

(async () => {
  const b = await chromium.launch(), p = await b.newPage({ viewport: { width: 400, height: 860 } }), errs = [];
  p.on('pageerror', (e) => errs.push(e.message)); p.on('dialog', (d) => d.accept());
  await p.addInitScript(() => {
    window.__put = null; window.__inbox = null; window.__alarms = [];
    window.Android = new Proxy({ watchPut: (j) => { window.__put = j; }, watchInbox: () => window.__inbox, watchHello: () => '{"ver":"1.0","t":1}', watchPull() {}, notifStatus: () => 'n=true e=true', notifyAt: (...a) => { window.__alarms.push(a); }, saveFileB64: () => 'ok' }, { get: (t, k) => (k in t ? t[k] : () => {}) });
  });
  await p.route(/^https?:/, (r) => r.abort());
  await p.goto('file://' + path.resolve(__dirname, '../../www/index.html'));
  const start = (setup) => p.evaluate((setup) => {
    closeModal(); S.del('active'); stopRest(); setSettings({ warmup: setup.warm, sets: 3 });
    const pr = progs().find((x) => progEx(x).length >= 4), items = progEx(pr).slice(0, 4).map((e, i) => ({ id: e.id, ss: setup.ss && i === 1 }));
    newWorkout(pr.name, items, pr.id, {}); const a = active(); a.askExtra = false; saveActive(a); go('#/w');
  }, setup);
  const toWatch = async () => { await sleep(90); return watch('state', { j: await p.evaluate(() => window.__put) }); };
  const toPhone = async (r) => { await p.evaluate((e) => { window.__inbox = e; __watch(); }, r.events); };
  const phone = () => p.evaluate(() => { const a = active(); return a && { cur: a.cur == null ? null : a.list[a.cur].name, warm: a.warm, list: a.list.map((x) => ({ n: x.name, st: x.st, s: x.sets.map((s) => [+s.w, +s.r, s.t, s.e || 0]) })) }; });
  const norm = (v) => v && { cur: v.cur, warm: v.warm, list: v.list.map((x) => ({ n: x.name, st: x.st, s: x.sets.map((s) => [s.w, s.r, s.t, s.e || 0]) })) };
  const same = async (r, m) => assert.deepStrictEqual(norm(r.view), await phone(), m);
  const both = async (r) => { await toPhone(r); r = await toWatch(); assert.strictEqual(JSON.parse(r.events).ev.length, 0, 'очередь подтверждена'); await same(r, 'после обмена'); return r; };

  // 1. обычная тренировка целиком с часов
  await start({ warm: true, ss: false });
  let r = await toWatch(); assert.strictEqual(r.screen, 'WARM');
  r = await watch('warm'); assert.strictEqual(r.screen, 'WARM'); r = await watch('warm'); assert.strictEqual(r.screen, 'EXERCISE');
  r = await both(r);
  const n = r.view.list.length;
  for (let i = 0; i < n; i++) {
    for (let k = 0; k < 3; k++) {
      assert.strictEqual(r.screen, 'EXERCISE');
      const want = await p.evaluate(() => { const a = active(), f = prefillOf(a, a.list[a.cur]); return [f.w === '' ? 0 : +f.w, f.r === '' ? null : +f.r]; });
      assert.strictEqual(r.w, want[0], 'вес как на телефоне'); if (want[1] != null) assert.strictEqual(r.r, want[1], 'повторы как на телефоне');
      r = await watch('record', { w: r.w || 20, r: r.r || 10 });
      r = await watch('rate', { e: 1 + (i + k) % 3 }); if (k < 2) { assert.strictEqual(r.screen, 'REST'); r = await both(r); assert(await p.evaluate(() => S.get('timer', null) && !document.querySelector('#rest').classList.contains('hidden')), 'таймер виден на телефоне'); r = await watch('endRest'); }
      r = await both(r);
    }
    assert.strictEqual(r.screen, 'FULL'); r = await both(await watch('move', { to: null }));
  }
  assert.strictEqual(r.screen, 'ALL_DONE'); assert.strictEqual(await p.evaluate(() => location.hash), '#/w');
  console.log('ok  тренировка целиком с часов');

  // 2. телефон завершил тренировку, а последний подход с часов дошёл позже
  await start({ warm: false, ss: false }); r = await toWatch(); r = await both(await watch('move', { to: null }));
  r = await both(await watch('record', { w: 50, r: 10 })); const late = await watch('record', { w: 60, r: 8 });
  const wid = await p.evaluate(() => { const id = active().id; finishWorkout('normal'); return id; });
  await toPhone(late); r = await toWatch(); assert.strictEqual(r.screen, 'IDLE'); assert.strictEqual(JSON.parse(r.events).ev.length, 0);
  assert.deepStrictEqual(await p.evaluate((id) => hist().find((w) => w.id === id).list.flatMap((x) => x.sets.map((s) => s.w)), wid), [50, 60]);
  console.log('ok  опоздавший подход попал в историю');

  // 3. суперсет: отдых только после круга
  await start({ warm: false, ss: true }); r = await toWatch(); const ss = r.view.list[1].name, ss2 = r.view.list[2].name;
  r = await both(await watch('move', { to: ss })); r = await watch('record', { w: 30, r: 10 }); assert.strictEqual(r.view.cur, ss2); assert.strictEqual(r.screen, 'EXERCISE');
  r = await watch('record', { w: 30, r: 10 }); assert.strictEqual(r.view.cur, ss); assert.strictEqual(r.screen, 'REST'); await both(r);
  console.log('ok  суперсет');

  // 4. случайные действия с обеих сторон, связь то есть, то нет
  const rounds = +process.env.ROUNDS || 25; let acts = 0;
  for (let i = 0; i < rounds; i++) {
    await start({ warm: false, ss: i % 2 === 1 }); r = await toWatch();
    const saved = new Set();
    for (let j = 0; j < 25; j++) {
      await sleep(3); acts++;
      const names = r.view.list.map((x) => x.name);
      switch (rnd(9)) {
        case 0: case 1: case 2: { const before = JSON.parse(r.events).ev.length; r = await watch('record', { w: 5 * rnd(20), r: 1 + rnd(12) }); const e = JSON.parse(r.events).ev; if (e.length > before && e[e.length - 1].set) saved.add(e[e.length - 1].set.t); break; }
        case 3: r = await watch('endRest'); break;
        case 4: r = await watch('move', { to: rnd(2) ? names[rnd(names.length)] : null }); break;
        case 5: { const t = await p.evaluate(() => { const a = active(), i = a.list.findIndex((x) => x.st === 'todo'); if (i < 0) return null; a.cur = i; saveActive(a); go('#/w/ex'); renderExercise(); $('#inW').value = 40; $('#inR').value = 9; recordSet(); return active().list[i].sets.slice(-1)[0].t; }); if (t) saved.add(t); break; }
        case 6: { const l = r.view.list.flatMap((x) => x.sets).reduce((m, s) => Math.max(m, s.t), 0); r = await watch('undo'); saved.delete(l); break; }
        case 8: r = await watch('rate', { e: 1 + rnd(3) }); break;
        case 7: if (rnd(2)) await toPhone(r); else r = await toWatch(); break;
      }
    }
    await toPhone(r); r = await toWatch(); await toPhone(r); r = await toWatch();
    assert.strictEqual(JSON.parse(r.events).ev.length, 0); await same(r, `раунд ${i}`);
    const have = new Set((await phone()).list.flatMap((x) => x.s.map((s) => s[2])));
    assert.deepStrictEqual([...have].sort(), [...saved].sort(), `раунд ${i}: подходы не потеряны и не задвоены`);
  }
  console.log(`ok  случайные действия: ${rounds} тренировок, ${acts} действий`);
  assert.deepStrictEqual(errs, []); assert.deepStrictEqual(await p.evaluate(() => S.get('errlog', []).map((e) => e.m)), []);
  await b.close(); peer.kill(); console.log('Всё сошлось');
})().catch((e) => { console.error(e); peer.kill(); process.exit(1); });
