package com.iron.tracker;

import android.Manifest;
import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.HapticFeedbackConstants;
import android.view.InputDevice;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.TextView;
import java.util.Objects;
import org.json.JSONObject;

/** Главный экран: показывает то, что сейчас нужно в тренировке (подход, отдых, «Продолжить», следующее упражнение). */
public class MainActivity extends Activity {
    static boolean visible;

    private final Handler h = new Handler(Looper.getMainLooper());
    private Store store;
    private FrameLayout root;
    private int d;
    private Core.Screen shown;
    private String shownKey;
    private double w;
    private int r;
    private boolean editReps; // что крутит колёсико
    private float scroll;
    private TextView wv, rv, clock;
    private Ring ring;

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        store = Store.get(this);
        root = new FrameLayout(this);
        root.setFocusableInTouchMode(true);
        setContentView(root);
        root.addOnLayoutChangeListener((v, l, t, rr, bb, ol, ot, or, ob) -> { if (rr - l != d) { d = rr - l; h.post(() -> render(true)); } });
        if (checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED)
            requestPermissions(new String[]{Manifest.permission.POST_NOTIFICATIONS}, 1);
    }

    @Override
    protected void onResume() {
        super.onResume();
        visible = true;
        store.listener = () -> render(false);
        store.hello();
        store.send();
        store.pull();
        root.requestFocus();
        h.post(tick);
    }

    @Override
    protected void onPause() {
        visible = false;
        store.listener = null;
        h.removeCallbacks(tick);
        super.onPause();
    }

    private final Runnable tick = new Runnable() {
        @Override public void run() { render(false); h.postDelayed(this, 250); }
    };

    private void act(java.util.function.Consumer<Core> what) {
        root.performHapticFeedback(HapticFeedbackConstants.CONFIRM);
        store.act(what);
    }

    private static long now() { return System.currentTimeMillis(); }

    // ---------- отрисовка ----------
    void render(boolean force) {
        if (d == 0) return;
        Core c = store.core;
        Core.Screen s = c.screen(now());
        JSONObject v = c.view(), x = c.cur();
        // ключ меняется, когда меняется содержимое экрана; набранные вес и повторы при этом не сбрасываются зря
        String key = s + "|" + (v == null ? "" : v.optInt("warm") + "|" + c.need() + "|" + c.step()) + "|" + (x == null ? "" : x.toString()) + "|" + (s == Core.Screen.REST || s == Core.Screen.FULL ? c.lastSet() : "") + "|" + (s == Core.Screen.NEXT ? c.next(null) : "");
        if (force || s != shown || !Objects.equals(key, shownKey)) {
            shown = s; shownKey = key;
            root.removeAllViews();
            wv = rv = clock = null; ring = null;
            switch (s) {
                case IDLE: idle(); break;
                case WARM: warm(v); break;
                case EXERCISE: exercise(c, x); break;
                case FULL: full(c, x); break;
                case REST: rest(c, x); break;
                case REST_OVER: over(c, x); break;
                case NEXT: next(c.next(null)); break;
                case ALL_DONE: allDone(v); break;
            }
        }
        if (s == Core.Screen.REST && clock != null) {
            long left = c.rest.optLong("end") - now();
            long sec = Math.max(0, (left + 999) / 1000);
            clock.setText(String.format(java.util.Locale.ROOT, "%d:%02d", sec / 60, sec % 60));
            ring.part = Math.max(0, Math.min(1, left / 1000f / Math.max(1, c.rest.optInt("dur"))));
            ring.invalidate();
        }
    }

    private TextView txt(CharSequence s, float size, int color, boolean bold, float cy, float width, float height, int lines) {
        TextView t = Ui.text(this, s, size * d, color, bold);
        t.setMaxLines(lines);
        return Ui.put(root, t, d, .5f, cy, width, height);
    }

    private TextView main(CharSequence s, float cy, View.OnClickListener on) {
        return Ui.put(root, Ui.button(this, s, .075f * d, Ui.ACC, Ui.ACC_INK, on), d, .5f, cy, .62f, .17f);
    }

    private TextView small(CharSequence s, float cx, float cy, float width, View.OnClickListener on) {
        return Ui.put(root, Ui.button(this, s, .062f * d, Ui.CARD, Ui.INK, on), d, cx, cy, width, .14f);
    }

    private void menuButton(float cy) {
        TextView b = small("•••", .5f, cy, .24f, v -> startActivity(new Intent(this, MenuActivity.class)));
        b.setContentDescription("Список упражнений и действия");
    }

    private void idle() {
        txt("IRON", .11f, Ui.ACC, true, .24f, .6f, .14f, 1);
        txt("Начни тренировку на телефоне, она появится здесь", .066f, Ui.INK, false, .48f, .76f, .3f, 4);
        menuButton(.78f);
    }

    private void warm(JSONObject v) {
        boolean first = v.optInt("warm") == 0;
        txt("Разминка " + (first ? 1 : 2) + " из 2", .06f, Ui.SOFT, false, .16f, .6f, .09f, 1);
        txt(first ? "Беговая дорожка" : "Всё тело", .085f, Ui.INK, true, .32f, .8f, .2f, 2);
        int min = first ? 6 : 5;
        small("Таймер " + min + " мин", .5f, .54f, .58f, b -> act(c -> c.warmTimer(min, now())));
        main("Готов", .75f, b -> act(Core::warmDone));
    }

    private void exercise(Core c, JSONObject x) {
        int k = Core.count(x);
        w = c.weight(x); r = c.reps(x);
        txt("Подход " + (k + 1) + " из " + c.need(), .055f, Ui.SOFT, false, .1f, .5f, .08f, 1);
        txt(x.optString("name"), .066f, Ui.INK, true, .225f, .74f, .16f, 2);
        wv = field(.29f, v -> { editReps = false; values(); });
        rv = field(.71f, v -> { editReps = true; values(); });
        round("−", .13f, v -> bump(-1)).setContentDescription("Меньше");
        round("+", .87f, v -> bump(1)).setContentDescription("Больше");
        values();
        main("Готово", .765f, v -> act(z -> z.record(w, r, now())));
        TextView m = Ui.put(root, Ui.text(this, "•••", .07f * d, Ui.SOFT, true), d, .5f, .92f, .3f, .12f);
        m.setContentDescription("Список упражнений и действия");
        m.setOnClickListener(v -> startActivity(new Intent(this, MenuActivity.class)));
    }

    private TextView field(float cx, View.OnClickListener on) {
        TextView t = Ui.text(this, "", .1f * d, Ui.INK, true);
        t.setMaxLines(2);
        t.setOnClickListener(on);
        return Ui.put(root, t, d, .5f + (cx - .5f) * .62f, .47f, .25f, .24f);
    }

    private TextView round(String s, float cx, View.OnClickListener on) {
        return Ui.put(root, Ui.button(this, s, .1f * d, Ui.CARD, Ui.INK, on), d, cx, .47f, .19f, .19f);
    }

    private void values() {
        if (wv == null) return;
        value(wv, Core.kg(w), "кг", !editReps);
        value(rv, String.valueOf(r), "повт", editReps);
    }

    private void value(TextView t, String n, String unit, boolean on) {
        android.text.SpannableString s = new android.text.SpannableString(n + "\n" + unit);
        int from = n.length() + 1;
        s.setSpan(new android.text.style.RelativeSizeSpan(.5f), from, s.length(), 0);
        s.setSpan(new android.text.style.ForegroundColorSpan(on ? Ui.ACC : Ui.SOFT), from, s.length(), 0);
        if (n.length() > 4) s.setSpan(new android.text.style.RelativeSizeSpan(.78f), 0, n.length(), 0);
        t.setText(s);
        t.setTextColor(on ? Ui.ACC : Ui.INK);
        t.setBackground(Ui.round(on ? 0x33E3B341 : 0, .06f * d));
        t.setContentDescription(n + " " + unit + (on ? ", выбрано" : ""));
    }

    private void bump(int dir) {
        if (editReps) r = Math.max(1, r + dir); else w = Core.round(Math.max(0, w + dir * store.core.step()));
        root.performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK);
        values();
    }

    private void full(Core c, JSONObject x) {
        txt("✓ " + (c.group(x).size() > 1 ? "Суперсет сделан" : Core.count(x) > c.need() ? "Подходов: " + Core.count(x) : Core.count(x) + " из " + c.need() + " сделано"), .062f, Ui.GOOD, true, .11f, .58f, .08f, 1);
        rating(c, .24f, .25f);
        JSONObject n = c.next(c.group(x));
        txt(n == null ? "Последнее упражнение готово" : "Дальше: " + n.optString("name"), .066f, Ui.INK, true, .4f, .84f, .17f, 2);
        main(n == null ? "Закончить" : "Продолжить", .59f, v -> act(z -> z.moveOn(null)));
        small("Ещё подход", .5f, .77f, .5f, v -> extra(c, x));
        TextView m = Ui.put(root, Ui.text(this, "•••", .07f * d, Ui.SOFT, true), d, .5f, .92f, .3f, .12f);
        m.setContentDescription("Список упражнений и действия");
        m.setOnClickListener(v -> startActivity(new Intent(this, MenuActivity.class)));
    }

    /** Подход сверх плана: тот же экран ввода поверх «сделано». */
    private void extra(Core c, JSONObject x) {
        root.removeAllViews();
        exercise(c, x);
    }

    private void rest(Core c, JSONObject x) {
        ring = Ui.put(root, new Ring(this), d, .5f, .5f, 1, 1);
        boolean warm = x == null || c.view().optInt("warm", 2) < 2;
        if (warm) txt(c.rest.optString("label", "Отдых"), .062f, Ui.SOFT, false, .17f, .5f, .09f, 1);
        clock = txt("", warm ? .2f : .17f, Ui.INK, true, warm ? .34f : .2f, .6f, .2f, 1);
        clock.setFontFeatureSettings("tnum");
        if (!warm) {
            rating(c, .385f, .275f);
            txt(hint(c, x), .055f, Ui.SOFT, false, .535f, .78f, .13f, 2);
        }
        small("−15", .24f, .68f, .25f, v -> act(z -> z.addRest(-15, now())));
        small("+15", .76f, .68f, .25f, v -> act(z -> z.addRest(15, now())));
        TextView go = Ui.put(root, Ui.button(this, "Продолжить", .06f * d, Ui.ACC, Ui.ACC_INK, v -> act(Core::endRest)), d, .5f, .825f, .46f, .14f);
        go.setContentDescription("Продолжить без отдыха");
    }

    /** «Как подход?» — оценка последнего записанного подхода, как на телефоне. */
    private void rating(Core c, float cy, float step) {
        JSONObject s = c.lastSet();
        if (s == null) return;
        String[] n = {"Легко", "Норм", "Предел"};
        int[] col = {Ui.GOOD, Ui.ACC, Ui.BAD};
        for (int i = 0; i < 3; i++) {
            int e = i + 1;
            boolean on = s.optInt("e") == e;
            TextView t = Ui.put(root, Ui.button(this, n[i], .054f * d, on ? col[i] : Ui.CARD, on ? Ui.ACC_INK : col[i], v -> act(z -> z.rate(e))), d, .5f + (i - 1) * step, cy, step - .015f, .13f);
            t.setSelected(on);
        }
    }

    private void over(Core c, JSONObject x) {
        txt("Разминка".equals(c.rest.optString("label")) ? "Разминка окончена" : "Отдых окончен", .075f, Ui.ACC, true, .22f, .8f, .1f, 1);
        txt(hint(c, x), .066f, Ui.INK, false, .42f, .8f, .22f, 3);
        main("Продолжить", .69f, v -> act(Core::endRest));
    }

    private String hint(Core c, JSONObject x) {
        if (x == null || c.view().optInt("warm", 2) < 2) return "";
        return "Подход " + (Core.count(x) + 1) + " · " + Core.kg(c.weight(x)) + " × " + c.reps(x) + "\n" + x.optString("name");
    }

    private void next(JSONObject n) {
        txt("Следующее", .062f, Ui.SOFT, false, .18f, .6f, .09f, 1);
        txt(n.optString("name"), .08f, Ui.INK, true, .38f, .84f, .28f, 3);
        main("Начать", .65f, v -> act(z -> z.moveOn(n.optString("name"))));
        menuButton(.85f);
    }

    private void allDone(JSONObject v) {
        int n = 0;
        for (JSONObject x : Core.items(v)) n += Core.count(x);
        txt("Всё сделано", .1f, Ui.GOOD, true, .24f, .8f, .14f, 1);
        txt("Подходов: " + n + ". Заверши тренировку на телефоне", .066f, Ui.INK, false, .47f, .78f, .28f, 4);
        menuButton(.77f);
    }

    // ---------- колёсико ----------
    @Override
    public boolean onGenericMotionEvent(MotionEvent e) {
        if (e.getAction() == MotionEvent.ACTION_SCROLL && e.isFromSource(InputDevice.SOURCE_ROTARY_ENCODER) && wv != null) {
            scroll += -e.getAxisValue(MotionEvent.AXIS_SCROLL);
            while (Math.abs(scroll) >= 1) { int dir = scroll > 0 ? 1 : -1; bump(dir); scroll -= dir; }
            return true;
        }
        return super.onGenericMotionEvent(e);
    }

    /** Кольцо обратного отсчёта по краю экрана. */
    static class Ring extends View {
        float part = 1;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);

        Ring(Context c) { super(c); p.setStyle(Paint.Style.STROKE); p.setStrokeCap(Paint.Cap.ROUND); }

        @Override
        protected void onDraw(Canvas g) {
            float s = getWidth() * .028f, m = s;
            p.setStrokeWidth(s);
            p.setColor(Ui.CARD);
            g.drawArc(m, m, getWidth() - m, getHeight() - m, 0, 360, false, p);
            p.setColor(Ui.ACC);
            g.drawArc(m, m, getWidth() - m, getHeight() - m, -90, 360 * part, false, p);
        }
    }
}
