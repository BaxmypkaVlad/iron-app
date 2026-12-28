package com.iron.tracker;

import android.content.Context;
import android.content.SharedPreferences;
import android.net.Uri;
import com.google.android.gms.wearable.DataClient;
import com.google.android.gms.wearable.DataItem;
import com.google.android.gms.wearable.DataMapItem;
import com.google.android.gms.wearable.PutDataMapRequest;
import com.google.android.gms.wearable.Wearable;
import java.lang.ref.WeakReference;

/** Связь телефона с часами. Логика тренировки — в www/watch.js, здесь только доставка. */
public class WatchLink {
    static final String STATE = "/iron/state";
    static final String EVENTS = "/iron/watch/events";
    static final String TIMER = "/iron/watch/timer";
    static final String HELLO = "/iron/watch/hello";
    private static WeakReference<MainActivity> host = new WeakReference<>(null);

    public static void attach(MainActivity a) { host = new WeakReference<>(a); }

    private static SharedPreferences prefs(Context c) { return c.getSharedPreferences("watch", 0); }

    /** Приложение на часах хоть раз выходило на связь. */
    public static boolean on(Context c) { return prefs(c).contains("hello"); }

    /**
     * Сигнал конца отдыха прямо сейчас подадут часы, телефону можно молчать. Часы обещают это заранее для каждого таймера;
     * нет обещания (часы сняты, разряжены, не на связи) — сигналит телефон.
     */
    public static boolean buzzes(Context c) {
        try {
            String j = saved(c, "timer");
            if (j == null) return false;
            org.json.JSONObject t = new org.json.JSONObject(j);
            return t.optBoolean("buzz") && Math.abs(System.currentTimeMillis() - t.optLong("end")) < 10_000;
        } catch (Exception e) { return false; }
    }

    public static String saved(Context c, String key) { return prefs(c).getString(key, null); }

    /** Снимок тренировки → часы. Если часы не рядом, система доставит, когда появится связь. */
    public static void put(Context c, String json) {
        try {
            PutDataMapRequest r = PutDataMapRequest.create(STATE);
            r.getDataMap().putString("j", json);
            Wearable.getDataClient(c.getApplicationContext()).putDataItem(r.asPutDataRequest().setUrgent());
        } catch (Exception ignored) { }
    }

    /** Забрать то, что пришло с часов, пока приложение было закрыто. */
    public static void pull(Context c) {
        try {
            final Context app = c.getApplicationContext();
            Wearable.getDataClient(app).getDataItems(Uri.parse("wear://*/iron/watch"), DataClient.FILTER_PREFIX)
                .addOnSuccessListener(items -> {
                    try { for (DataItem i : items) save(app, i); } finally { items.release(); }
                    poke();
                });
        } catch (Exception ignored) { }
    }

    static void save(Context c, DataItem i) {
        String path = i.getUri().getPath();
        String key = EVENTS.equals(path) ? "inbox" : HELLO.equals(path) ? "hello" : TIMER.equals(path) ? "timer" : null;
        if (key == null) return;
        String j = DataMapItem.fromDataItem(i).getDataMap().getString("j");
        if (j != null) prefs(c).edit().putString(key, j).commit();
    }

    /** Сказать странице, что пришло новое. Если приложение закрыто, она прочитает это при запуске. */
    static void poke() {
        final MainActivity a = host.get();
        if (a == null) return;
        a.runOnUiThread(() -> {
            if (!a.isDestroyed() && a.web != null) a.web.evaluateJavascript("window.__watch && __watch()", null);
        });
    }
}
