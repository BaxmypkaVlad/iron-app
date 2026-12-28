package com.iron.tracker;

import android.content.Context;
import android.net.Uri;
import com.google.android.gms.wearable.DataClient;
import com.google.android.gms.wearable.DataItem;
import com.google.android.gms.wearable.DataMapItem;
import com.google.android.gms.wearable.PutDataMapRequest;
import com.google.android.gms.wearable.Wearable;
import java.util.UUID;
import java.util.function.Consumer;
import org.json.JSONException;
import org.json.JSONObject;

/** Единственный экземпляр тренировки: хранит её на диске, отдаёт события телефону, держит будильник отдыха и значок. */
class Store {
    static final String STATE = "/iron/state", EVENTS = "/iron/watch/events", HELLO = "/iron/watch/hello", TIMER = "/iron/watch/timer";
    private static Store one;

    final Core core;
    /** Открытый экран перерисовывается при любом изменении. */
    Runnable listener;
    private final Context c;
    /** Последний таймер, о котором решено, кто сигналит, и время последнего нажатия на часах. */
    private long decidedEnd, lastAct;

    static synchronized Store get(Context c) {
        if (one == null) one = new Store(c.getApplicationContext());
        return one;
    }

    private Store(Context app) {
        c = app;
        core = Core.load(app.getSharedPreferences("core", 0).getString("j", null), UUID.randomUUID().toString().substring(0, 8));
    }

    /** Действие пользователя: применить, сохранить, отправить. Вызывать с UI-потока. */
    void act(Consumer<Core> what) {
        lastAct = System.currentTimeMillis();
        what.accept(core);
        changed();
        send();
    }

    void onState(String json) {
        try { core.onState(new JSONObject(json), System.currentTimeMillis()); } catch (JSONException e) { return; }
        changed();
    }

    private void changed() {
        c.getSharedPreferences("core", 0).edit().putString("j", core.save()).commit();
        RestReceiver.schedule(c, core.rest);
        decideBuzz();
        Ongoing.update(c, core);
        if (listener != null) listener.run();
    }

    /**
     * Сигнал конца отдыха подаёт одно устройство. Часы на руке — берём его на себя и говорим об этом телефону;
     * не на руке — молчим, телефон сигналит сам. Пока решения нет или телефон его не получил, сигналят оба: лучше два, чем ни одного.
     */
    private void decideBuzz() {
        long now = System.currentTimeMillis(), end = core.rest == null ? 0 : core.rest.optLong("end");
        if (end <= now || end == decidedEnd) return;
        decidedEnd = end;
        boolean inUse = MainActivity.visible || now - lastAct < 60_000;
        if (inUse) buzz(end, true); else Worn.check(c, worn -> { if (decidedEnd == end) buzz(end, worn); });
    }

    private void buzz(long end, boolean on) {
        c.getSharedPreferences("buzz", 0).edit().putLong("end", end).putBoolean("on", on).commit();
        try { put(TIMER, new JSONObject().put("end", end).put("buzz", on).toString()); } catch (JSONException e) { throw new IllegalStateException(e); }
    }

    /** Молчим, только если точно решили, что этот отдых сигналит телефон. */
    boolean silent(long end) {
        android.content.SharedPreferences p = c.getSharedPreferences("buzz", 0);
        return p.getLong("end", 0) == end && !p.getBoolean("on", true);
    }

    /** Все неподтверждённые события одним элементом: система сама доставит последнюю версию, когда будет связь. */
    void send() { put(EVENTS, core.events()); }

    void hello() {
        try { put(HELLO, new JSONObject().put("ver", BuildConfig.VERSION_NAME).put("code", BuildConfig.VERSION_CODE).put("t", System.currentTimeMillis()).toString()); }
        catch (JSONException e) { throw new IllegalStateException(e); }
    }

    private void put(String path, String json) {
        try {
            PutDataMapRequest r = PutDataMapRequest.create(path);
            r.getDataMap().putString("j", json);
            Wearable.getDataClient(c).putDataItem(r.asPutDataRequest().setUrgent());
        } catch (Exception ignored) { }
    }

    /** Перечитать снимок с телефона (при открытии приложения). */
    void pull() {
        try {
            Wearable.getDataClient(c).getDataItems(Uri.parse("wear://*" + STATE), DataClient.FILTER_LITERAL).addOnSuccessListener(items -> {
                String best = null;
                long rev = -1;
                try {
                    for (DataItem i : items) {
                        String j = DataMapItem.fromDataItem(i).getDataMap().getString("j");
                        long v = j == null ? -1 : new JSONObject(j).optLong("rev");
                        if (v > rev) { rev = v; best = j; }
                    }
                } catch (JSONException ignored) { } finally { items.release(); }
                if (best != null && rev != core.state.optLong("rev")) onState(best);
            });
        } catch (Exception ignored) { }
    }
}
