/* IRON Тест — отдельное приложение для пробы нового интерфейса. Файл попадает только в тестовую сборку (lab/build.sh).
   Здесь всё, что не даёт пробной версии мешать основной: свои файлы копий, без обновлений, отчётов тренеру и часов. */
'use strict';

const LAB_VER = '2';

// Первый запуск или данные только что перенесены из основной IRON: выключаем то, что задвоилось бы.
(() => {
  if (S.get('lab', null)) return;
  setSettings({ remind: false, autoBackup: 'off', autoUpd: false });
  ['active', 'timer', 'upd', 'coach', 'coachKey', 'watchAck', 'errlog'].forEach((k) => S.del(k));
  S.set('lastVer', APP_VERSION);
  S.set('lab', { at: Date.now() });
})();

autoCheckUpdate = () => {};
checkUpdate = async (manual) => { if (manual) tell('Это тестовая версия', 'Новую сборку Claude пришлёт файлом в чат. Основная IRON обновляется сама по себе.'); };
coachSync = () => Promise.resolve(false);
coachConnect = async () => toast('Отчёты отправляет только основная IRON');
coachSettingsRow = () => '';
watchSettingsRow = () => '';
watchPush = () => {};
watchReceive = () => {};
WATCH_KEYS.clear();
const _labSave = saveFile;
saveFile = (name, ...a) => _labSave(name.replace(/^IRON-/, 'IRON-тест-'), ...a);

// ---------- данные для пробы ----------
function labModal() {
  modal(`<h2>IRON Тест</h2>
    <div class="note acc-b">Пробная версия с плавным интерфейсом. Она стоит отдельно: основная IRON и её данные не меняются, а тренировки отсюда туда не попадают.</div>
    <div class="lab">Посмотреть со своими тренировками</div>
    <div class="note"><ol class="plain coach-ul"><li>В основной IRON: «Настройки → Данные и копии → Резервная копия сейчас».</li><li>Здесь нажми кнопку ниже и выбери самый свежий файл в «Загрузки/IRON».</li></ol></div>
    <div class="gap14"></div><button class="btn btn-primary" onclick="backupImport()">Выбрать мою копию</button>
    <div class="gap8"></div><button class="btn btn-dark" onclick="labDemo()">Показать на примерах</button>
    <div class="gap8"></div><button class="btn btn-ghost btn-sm" onclick="closeModal()">Позже</button>`);
}
// выдуманная история на 8 недель, чтобы были видны графики, рекорды и календарь
function labDemo() {
  const ws = hist().filter((w) => !w.demo), sc = sched(), best = {};
  for (let k = 55; k >= 1; k--) {
    const d = new Date(); d.setDate(d.getDate() - k); d.setHours(18, 10, 0, 0);
    const p = progById(sc[wdIdx(d)]); if (!p || k % 17 === 0 || ws.some((w) => sameDay(w.start, d))) continue;
    const week = Math.floor((55 - k) / 7), t0 = d.getTime(), records = [];
    const list = progEx(p).slice(0, 6).map((e, i) => {
      const w = roundStep(20 + (i * 7) % 35 + Math.floor((week + i % 3) / 2) * 2.5), pr = best[e.name] || 0;
      if (pr && w > pr) records.push(e.name); best[e.name] = Math.max(pr, w);
      return { name: e.name, muscle: e.muscle, st: 'done', sg: null, sets: [0, 1, 2].map((j) => ({ w, r: 11 - j - (week % 2), t: t0 + (i * 8 + j * 2) * 60000 })) };
    });
    if (list.length) ws.push({ id: 'wdemo' + k, demo: true, type: p.name, pid: p.id, plan: null, rec: false, start: d.toISOString(), end: new Date(t0 + (46 + k % 14) * 60000).toISOString(), status: 'completed', list, records });
  }
  S.set('workouts', ws);
  const s = new Date(); s.setDate(s.getDate() - 55); if (isoDay(s) < since()) S.set('since', isoDay(s));
  if (!S.get('body', []).length) S.set('body', [56, 42, 28, 14, 3].map((n, i) => { const d = new Date(); d.setDate(d.getDate() - n); return { d: isoDay(d), w: 82.4 - i * 0.6 }; }));
  closeModal(); go('#/'); toast('Примеры добавлены');
}

document.addEventListener('DOMContentLoaded', () => {
  const css = document.createElement('style');
  css.textContent = `.topbar .wordmark::after { content: 'тест ${LAB_VER}'; display: inline-block; vertical-align: middle; margin-left: 8px; padding: 3px 7px; border-radius: 6px; background: #4B3A8C; color: #fff; font: 700 10px var(--sans); letter-spacing: .08em; }`;
  document.head.appendChild(css);
  if (!hist().some((w) => !w.imported) && !active()) setTimeout(labModal, 700);
});
