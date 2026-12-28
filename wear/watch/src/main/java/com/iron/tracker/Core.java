package com.iron.tracker;

import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/**
 * Тренировка на часах без Android-кода: снимок с телефона + очередь своих событий.
 * На экране всегда «снимок, к которому применены неподтверждённые события», поэтому часы работают и без связи,
 * а правки с телефона не конфликтуют с подходами, записанными здесь. То же самое событие телефон применяет в www/watch.js.
 */
class Core {
    enum Screen { IDLE, WARM, EXERCISE, FULL, REST, REST_OVER, NEXT, ALL_DONE }

    /** Сколько после конца отдыха ждать «Продолжить», прежде чем просто показать упражнение. */
    static final long OVER_TTL = 10 * 60_000;

    JSONObject state = new JSONObject();
    JSONArray queue = new JSONArray();
    String src;
    long seq;
    /** Отдых, который видят часы: {end, dur, label}; остаётся после конца, пока не нажато «Продолжить». */
    JSONObject rest;
    /** Последний таймер, присланный телефоном: чтобы повторный снимок не вернул закрытый отдых. */
    private long seenTimer;

    private JSONObject cached;

    // ---------- хранение ----------
    String save() {
        try {
            return new JSONObject().put("state", state).put("queue", queue).put("src", src).put("seq", seq)
                .put("rest", rest).put("seen", seenTimer).toString();
        } catch (JSONException e) { throw new IllegalStateException(e); }
    }

    static Core load(String json, String newSrc) {
        Core c = new Core();
        c.src = newSrc;
        if (json == null) return c;
        try {
            JSONObject o = new JSONObject(json);
            c.state = o.getJSONObject("state"); c.queue = o.getJSONArray("queue");
            c.src = o.getString("src"); c.seq = o.getLong("seq");
            c.rest = o.optJSONObject("rest"); c.seenTimer = o.optLong("seen");
        } catch (JSONException e) { Core d = new Core(); d.src = newSrc; return d; }
        return c;
    }

    // ---------- снимок с телефона ----------
    void onState(JSONObject s, long now) {
        int before = view() == null ? 0 : totalSets(view());
        String oldId = id();
        state = s;
        cached = null;
        JSONObject ack = s.optJSONObject("ack");
        long upTo = ack == null ? 0 : ack.optLong(src, 0);
        JSONArray left = new JSONArray();
        for (int i = 0; i < queue.length(); i++) if (queue.optJSONObject(i).optLong("n") > upTo) left.put(queue.opt(i));
        queue = left;
        if (id() == null || !id().equals(oldId)) { rest = null; seenTimer = 0; }
        if (id() == null) return;
        // свои неподтверждённые события новее, чем таймер в снимке
        for (int i = 0; i < queue.length(); i++) if (queue.optJSONObject(i).has("timer")) return;
        JSONObject t = s.optJSONObject("timer");
        if (t != null) {
            if (t.optLong("end") != seenTimer) { seenTimer = t.optLong("end"); rest = t; }
        } else if (rest != null && (rest.optLong("end") > now + 1500 || totalSets(view()) != before)) {
            rest = null; // отдых остановили или подход записали на телефоне
        }
    }

    String id() { return state.isNull("id") ? null : state.optString("id"); }

    /** Тренировка с учётом своих событий; null — тренировки нет. */
    JSONObject view() {
        if (id() == null) return null;
        if (cached == null) {
            try {
                JSONObject v = new JSONObject(state.toString());
                for (int i = 0; i < queue.length(); i++) {
                    JSONObject e = queue.getJSONObject(i);
                    if (id().equals(e.optString("wid"))) apply(v, e);
                }
                cached = v;
            } catch (JSONException e) { throw new IllegalStateException(e); }
        }
        return cached;
    }

    // ---------- применение события (зеркало watchApply в www/watch.js) ----------
    static void apply(JSONObject v, JSONObject ev) throws JSONException {
        JSONArray list = v.getJSONArray("list");
        JSONObject set = ev.optJSONObject("set");
        if (set != null) {
            JSONObject x = byName(list, set.getString("ex"));
            if (x == null) {
                x = new JSONObject().put("name", set.getString("ex")).put("st", "todo").put("sets", new JSONArray());
                list.put(x);
            }
            JSONArray sets = x.getJSONArray("sets");
            if (indexOfSet(sets, set.getLong("t")) < 0)
                sets.put(new JSONObject().put("w", set.getDouble("w")).put("r", set.getInt("r")).put("t", set.getLong("t")));
            if ("skip".equals(x.optString("st"))) x.put("st", "todo");
        }
        JSONObject del = ev.optJSONObject("del");
        if (del != null) {
            JSONObject x = byName(list, del.getString("ex"));
            int j = x == null ? -1 : indexOfSet(x.getJSONArray("sets"), del.getLong("t"));
            if (j >= 0) x.getJSONArray("sets").remove(j);
        }
        JSONObject rate = ev.optJSONObject("rate");
        if (rate != null) {
            JSONObject x = byName(list, rate.getString("ex"));
            int j = x == null ? -1 : indexOfSet(x.getJSONArray("sets"), rate.getLong("t"));
            if (j >= 0) {
                JSONObject s = x.getJSONArray("sets").getJSONObject(j);
                if (rate.getInt("e") > 0) s.put("e", rate.getInt("e")); else s.remove("e");
            }
        }
        JSONObject st = ev.optJSONObject("st");
        if (st != null) for (java.util.Iterator<String> it = st.keys(); it.hasNext(); ) {
            String n = it.next();
            JSONObject x = byName(list, n);
            if (x != null) x.put("st", "skip".equals(st.getString(n)) && x.getJSONArray("sets").length() > 0 ? "done" : st.getString(n));
        }
        if (ev.has("warm") && ev.getInt("warm") > v.optInt("warm")) v.put("warm", ev.getInt("warm"));
        if (ev.has("cur")) v.put("cur", ev.isNull("cur") || byName(list, ev.getString("cur")) == null ? JSONObject.NULL : ev.getString("cur"));
    }

    static JSONObject byName(JSONArray list, String name) {
        for (int i = 0; i < list.length(); i++) if (list.optJSONObject(i).optString("name").equals(name)) return list.optJSONObject(i);
        return null;
    }

    private static int indexOfSet(JSONArray sets, long t) {
        for (int i = 0; i < sets.length(); i++) if (sets.optJSONObject(i).optLong("t") == t) return i;
        return -1;
    }

    private static int totalSets(JSONObject v) {
        int n = 0;
        for (JSONObject x : items(v)) n += count(x);
        return n;
    }

    // ---------- чтение ----------
    static List<JSONObject> items(JSONObject v) {
        List<JSONObject> l = new ArrayList<>();
        JSONArray a = v.optJSONArray("list");
        for (int i = 0; a != null && i < a.length(); i++) l.add(a.optJSONObject(i));
        return l;
    }

    static int count(JSONObject x) { return x.optJSONArray("sets").length(); }

    int need() { return state.optInt("need", 3); }

    private static boolean todo(JSONObject x) { return "todo".equals(x.optString("st")); }

    JSONObject cur() {
        JSONObject v = view();
        return v == null || v.isNull("cur") ? null : byName(v.optJSONArray("list"), v.optString("cur"));
    }

    /** Упражнения одной связки (суперсета) с x, включая его самого. */
    List<JSONObject> group(JSONObject x) {
        List<JSONObject> g = new ArrayList<>();
        if (x.isNull("sg") || !x.has("sg")) { g.add(x); return g; }
        for (JSONObject y : items(view())) if (!y.isNull("sg") && y.optInt("sg", -1) == x.optInt("sg", -2)) g.add(y);
        return g;
    }

    private boolean open(JSONObject x) { return todo(x) && count(x) > 0 && count(x) < need(); }

    /** Следующее упражнение: сначала начатое, потом первое несделанное. Связку skip не предлагаем. */
    JSONObject next(List<JSONObject> skip) {
        JSONObject first = null;
        for (JSONObject x : items(view())) {
            if (!todo(x) || (skip != null && skip.contains(x))) continue;
            if (open(x)) return x;
            if (first == null) first = x;
        }
        return first;
    }

    private boolean groupFull(JSONObject x) {
        for (JSONObject y : group(x)) if (todo(y) && count(y) < need()) return false;
        return true;
    }

    Screen screen(long now) {
        JSONObject v = view();
        if (v == null) return Screen.IDLE;
        if (rest != null) {
            long left = rest.optLong("end") - now;
            if (left > 0) return Screen.REST;
            if (left > -OVER_TTL) return Screen.REST_OVER;
        }
        if (v.optInt("warm", 2) < 2) return Screen.WARM;
        JSONObject x = cur();
        if (x == null || !todo(x)) return next(null) == null ? Screen.ALL_DONE : Screen.NEXT;
        return groupFull(x) ? Screen.FULL : Screen.EXERCISE;
    }

    /** Вес для следующего подхода; те же правила, что prefillOf в www/app.js. */
    double weight(JSONObject x) {
        JSONArray sets = x.optJSONArray("sets");
        if (sets.length() == 0) return x.optDouble("w0", 0);
        JSONObject l = sets.optJSONObject(sets.length() - 1);
        double w = l.optDouble("w", 0);
        if (l.optInt("e") == 1 && l.optInt("r") >= x.optInt("goal", 10) && state.isNull("mode")) w += step();
        return round(w);
    }

    int reps(JSONObject x) {
        JSONArray sets = x.optJSONArray("sets"), prev = x.optJSONArray("prev");
        int k = sets.length();
        if (prev != null && prev.length() > 0) return prev.optJSONObject(Math.min(k, prev.length() - 1)).optInt("r");
        if (k > 0) return sets.optJSONObject(k - 1).optInt("r");
        return x.isNull("r0") ? x.optInt("goal", 10) : x.optInt("r0", x.optInt("goal", 10));
    }

    double step() { return state.optDouble("step", 2.5); }

    static double round(double w) { return Math.round(w * 100) / 100.0; }

    static String kg(double w) {
        w = round(w);
        return (w == Math.rint(w) ? String.valueOf((long) w) : String.valueOf(w)).replace('.', ',');
    }

    // ---------- действия ----------
    private JSONObject event() throws JSONException { return new JSONObject().put("n", ++seq).put("wid", id()); }

    private void push(JSONObject e) { queue.put(e); cached = null; }

    private JSONObject timer(int sec, String label, long now) throws JSONException {
        return new JSONObject().put("end", now + sec * 1000L).put("dur", sec).put("label", label);
    }

    private void setRest(JSONObject e, JSONObject t) throws JSONException {
        rest = t;
        if (t != null) seenTimer = t.getLong("end");
        e.put("timer", t == null ? JSONObject.NULL : new JSONObject(t.toString()));
    }

    /** Записать подход. Отдых и переходы внутри суперсета — как recordSet в www/app.js. */
    void record(double w, int r, long now) {
        JSONObject x = cur();
        if (x == null || r <= 0 || w < 0) return;
        try {
            String name = x.getString("name");
            int sec = x.optInt("rest", 90);
            JSONObject e = event().put("set", new JSONObject().put("ex", name).put("w", round(w)).put("r", r).put("t", now)).put("cur", name);
            push(e);
            x = cur();
            List<JSONObject> g = group(x);
            boolean restNow;
            if (g.size() > 1) {
                int pos = g.indexOf(x), to = -1;
                for (int s = 1; s <= g.size() && to < 0; s++) { int k = (pos + s) % g.size(); if (todo(g.get(k)) && count(g.get(k)) < need()) to = k; }
                if (to >= 0) e.put("cur", g.get(to).getString("name"));
                restNow = to >= 0 && to <= pos; // отдых после полного круга
            } else restNow = count(x) < need();
            setRest(e, restNow ? timer(sec, "Отдых", now) : null);
            cached = null;
        } catch (JSONException ex) { throw new IllegalStateException(ex); }
    }

    /** «Продолжить»: закончить отдых раньше или после сигнала. */
    void endRest() {
        if (rest == null) return;
        try { JSONObject e = event(); setRest(e, null); push(e); } catch (JSONException ex) { throw new IllegalStateException(ex); }
    }

    void addRest(int sec, long now) {
        if (rest == null) return;
        try {
            long end = rest.getLong("end") + sec * 1000L;
            if (end <= now) { endRest(); return; }
            JSONObject e = event();
            setRest(e, new JSONObject(rest.toString()).put("end", end).put("dur", Math.max(1, rest.optInt("dur") + sec)));
            push(e);
        } catch (JSONException ex) { throw new IllegalStateException(ex); }
    }

    /** Разминка: таймер этапа и переход к следующему этапу. */
    void warmTimer(int min, long now) {
        try { JSONObject e = event(); setRest(e, timer(min * 60, "Разминка", now)); push(e); } catch (JSONException ex) { throw new IllegalStateException(ex); }
    }

    void warmDone() {
        try {
            JSONObject e = event().put("warm", Math.min(2, view().optInt("warm") + 1));
            setRest(e, null);
            push(e);
            if (view().optInt("warm") >= 2 && cur() == null && next(null) != null) { e.put("cur", next(null).getString("name")); cached = null; }
        } catch (JSONException ex) { throw new IllegalStateException(ex); }
    }

    /** Закончить (или пропустить) текущее упражнение вместе со связкой и перейти к упражнению to; null — к следующему. */
    void moveOn(String to) {
        try {
            JSONObject x = cur(), e = event();
            List<JSONObject> g = x == null ? new ArrayList<>() : group(x);
            JSONObject target = to == null ? next(g) : byName(view().getJSONArray("list"), to);
            if (target != null && g.contains(target)) g.clear(); // переход внутри связки ничего не закрывает
            JSONObject st = new JSONObject();
            for (JSONObject y : g) {
                // выбрал другое упражнение, не начав это — оно остаётся в плане
                if (todo(y) && (to == null || count(y) > 0)) st.put(y.getString("name"), count(y) > 0 ? "done" : "skip");
            }
            if (target != null && !todo(target)) st.put(target.getString("name"), "todo");
            if (st.length() > 0) e.put("st", st);
            e.put("cur", target == null ? JSONObject.NULL : target.getString("name"));
            setRest(e, null);
            push(e);
        } catch (JSONException ex) { throw new IllegalStateException(ex); }
    }

    /** Последний подход текущего упражнения; null — отменять нечего. */
    JSONObject lastSet() {
        JSONObject best = null;
        if (view() == null) return null;
        for (JSONObject x : items(view())) for (int i = 0; i < count(x); i++) {
            JSONObject s = x.optJSONArray("sets").optJSONObject(i);
            if (s.optLong("t") > 0 && (best == null || s.optLong("t") > best.optLong("t"))) {
                try { best = new JSONObject(s.toString()).put("ex", x.optString("name")); } catch (JSONException e) { throw new IllegalStateException(e); }
            }
        }
        return best;
    }

    /** Оценить последний подход: 1 легко, 2 норм, 3 на пределе; повторное нажатие снимает оценку. */
    void rate(int e) {
        JSONObject s = lastSet();
        if (s == null) return;
        try {
            push(event().put("rate", new JSONObject().put("ex", s.getString("ex")).put("t", s.getLong("t")).put("e", s.optInt("e") == e ? 0 : e)));
        } catch (JSONException ex) { throw new IllegalStateException(ex); }
    }

    void undo() {
        JSONObject s = lastSet();
        if (s == null) return;
        try {
            JSONObject e = event().put("del", new JSONObject().put("ex", s.getString("ex")).put("t", s.getLong("t")))
                .put("st", new JSONObject().put(s.getString("ex"), "todo")).put("cur", s.getString("ex"));
            setRest(e, null);
            push(e);
        } catch (JSONException ex) { throw new IllegalStateException(ex); }
    }

    String events() {
        try { return new JSONObject().put("src", src).put("ev", queue).toString(); } catch (JSONException e) { throw new IllegalStateException(e); }
    }
}
