package com.iron.tracker;

import static org.junit.Assert.*;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Path;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import java.io.File;
import java.io.FileOutputStream;
import org.json.JSONArray;
import org.json.JSONObject;
import org.junit.Before;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.Shadows;
import org.robolectric.android.controller.ActivityController;
import org.robolectric.annotation.Config;

/** Проходит тренировку нажатиями и снимает каждый экран (-Dshots=папка). */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 35, qualifiers = "w228dp-h228dp-round-watch-xhdpi")
public class ScreensTest {
    private ActivityController<MainActivity> ac;
    private MainActivity a;
    private Store store;

    @Before public void clean() throws Exception {
        java.lang.reflect.Field f = Store.class.getDeclaredField("one"); f.setAccessible(true); f.set(null, null);
    }

    static JSONObject ex(String n, Object sg) throws Exception {
        return new JSONObject().put("name", n).put("st", "todo").put("sg", sg).put("goal", 10).put("rest", 90).put("w0", 82.5).put("r0", 10)
            .put("target", JSONObject.NULL).put("sets", new JSONArray())
            .put("prev", new JSONArray().put(new JSONObject().put("w", 80).put("r", 12)).put(new JSONObject().put("w", 80).put("r", 11)));
    }

    static String state(int warm) throws Exception {
        return new JSONObject().put("rev", 1).put("id", "w1").put("type", "Руки + грудь").put("warm", warm).put("mode", JSONObject.NULL).put("need", 3).put("step", 2.5)
            .put("vibe", "short").put("cur", JSONObject.NULL).put("timer", JSONObject.NULL).put("ack", new JSONObject())
            .put("list", new JSONArray().put(ex("Жим штанги лёжа на наклонной скамье", JSONObject.NULL)).put(ex("Подъём гантелей на бицепс", JSONObject.NULL))).toString();
    }

    private void open() {
        ac = Robolectric.buildActivity(MainActivity.class).setup();
        a = ac.get(); store = Store.get(a);
        idle();
    }

    private void idle() { Shadows.shadowOf(android.os.Looper.getMainLooper()).idle(); }

    private View find(View v, String s) {
        if (v instanceof TextView && ((TextView) v).getText().toString().startsWith(s)) return v;
        if (v instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) { View f = find(((ViewGroup) v).getChildAt(i), s); if (f != null) return f; }
        return null;
    }

    private View see(String s) { View v = find(a.getWindow().getDecorView(), s); assertNotNull("нет на экране: " + s, v); return v; }
    private void tap(String s) { see(s).performClick(); idle(); }

    static void shot(View v, String name) throws Exception {
        String dir = System.getProperty("shots", "");
        if (dir.isEmpty()) return;
        Bitmap b = Bitmap.createBitmap(v.getWidth(), v.getHeight(), Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(b);
        Path p = new Path(); p.addCircle(v.getWidth() / 2f, v.getWidth() / 2f, v.getWidth() / 2f, Path.Direction.CW);
        c.clipPath(p); c.drawColor(0xFF000000); v.draw(c);
        try (FileOutputStream o = new FileOutputStream(new File(dir, name + ".png"))) { b.compress(Bitmap.CompressFormat.PNG, 90, o); }
    }

    private void shot(String name) throws Exception { shot(a.getWindow().getDecorView(), name); }

    @Test public void wholeWorkout() throws Exception {
        open();
        see("Начни тренировку"); shot("0-idle");
        store.onState(state(0)); idle();
        see("Разминка 1"); shot("1-warm");
        tap("Готов"); see("Разминка 2"); tap("Готов");
        see("Подход 1 из 3"); see("82,5"); see("12"); shot("2-set");
        tap("+"); see("85");
        tap("12"); tap("−"); see("11"); shot("3-reps");
        tap("Готово");
        see("Предел"); shot("4-rest");
        assertEquals(90, store.core.rest.getInt("dur"));
        tap("Легко"); assertEquals(1, store.core.lastSet().getInt("e")); see("Подход 2 · 87,5"); shot("4-rated");
        tap("Легко"); assertEquals(0, store.core.lastSet().optInt("e")); see("Подход 2 · 85");
        tap("+15"); assertEquals(105, store.core.rest.getInt("dur"));
        assertNotNull(Shadows.shadowOf(a.getSystemService(android.app.AlarmManager.class)).peekNextScheduledAlarm());
        // время вышло
        store.core.rest.put("end", System.currentTimeMillis() - 1000); a.render(false);
        new RestReceiver().onReceive(a, null); idle();
        see("Отдых окончен"); shot("5-over");
        tap("Продолжить"); see("Подход 2 из 3"); see("85");
        tap("Готово"); tap("Продолжить"); tap("Готово");
        see("✓ 3 из 3"); shot("6-full");
        tap("Ещё подход"); idle(); see("Подход 4"); tap("Готово"); see("✓ Подходов: 4");
        tap("Продолжить"); see("Подъём гантелей"); see("Подход 1 из 3");
        store.act(Core::undo); idle(); see("✓ 3 из 3");
        tap("Продолжить");
        for (int i = 0; i < 3; i++) { tap("Готово"); if (i < 2) tap("Продолжить"); }
        tap("Закончить"); see("Всё сделано"); shot("8-done");
        JSONArray ev = new JSONObject(store.core.events()).getJSONArray("ev");
        store.onState(new JSONObject(state(2)).put("ack", new JSONObject().put(store.core.src, ev.getJSONObject(ev.length() - 1).getLong("n"))).put("id", JSONObject.NULL).toString()); idle();
        see("Начни тренировку"); assertEquals(0, store.core.queue.length());
    }

    @Test public void menu() throws Exception {
        open(); store.onState(state(2)); idle();
        see("Следующее"); shot("7-next"); tap("Начать"); tap("Готово");
        MenuActivity m = Robolectric.buildActivity(MenuActivity.class).setup().get(); idle();
        View root = m.getWindow().getDecorView();
        assertNotNull(find(root, "Отменить последний")); shot(root, "9-menu");
        find(root, "Подъём гантелей").performClick(); idle(); assertTrue(m.isFinishing());
        assertEquals("Подъём гантелей на бицепс", store.core.cur().getString("name"));
        assertEquals("done", Core.items(store.core.view()).get(0).getString("st"));
    }

    @Test @Config(sdk = 35, qualifiers = "w204dp-h204dp-round-watch-xhdpi") public void small41mm() throws Exception {
        open(); store.onState(state(2)); idle(); tap("Начать"); shot("s41-set"); tap("Готово"); shot("s41-rest");
    }

    @Test public void alarmWhenScreenOffPostsNotification() throws Exception {
        open(); store.onState(state(2)); idle(); tap("Начать"); tap("Готово");
        ac.pause(); store.core.rest.put("end", System.currentTimeMillis() - 1);
        new RestReceiver().onReceive(a, null);
        assertNotNull(Shadows.shadowOf(a.getSystemService(android.app.NotificationManager.class)).getNotification(RestReceiver.ID));
        assertTrue(Shadows.shadowOf(a.getSystemService(android.os.Vibrator.class)).isVibrating());
    }

    /** Отдых начали на телефоне, часы сами никто не трогал: решает датчик. */
    private boolean vibratesFromPhone(Float sensor, boolean charging) throws Exception {
        android.app.Application c = org.robolectric.RuntimeEnvironment.getApplication();
        android.hardware.SensorManager sm = c.getSystemService(android.hardware.SensorManager.class);
        android.hardware.Sensor off = org.robolectric.shadows.ShadowSensor.newInstance(android.hardware.Sensor.TYPE_LOW_LATENCY_OFFBODY_DETECT);
        Shadows.shadowOf(sm).addSensor(off);
        c.sendStickyBroadcast(new android.content.Intent(android.content.Intent.ACTION_BATTERY_CHANGED).putExtra(android.os.BatteryManager.EXTRA_PLUGGED, charging ? 4 : 0));
        MainActivity.visible = false;
        store = Store.get(c);
        long end = System.currentTimeMillis() + 60_000;
        store.onState(new JSONObject(state(2)).put("timer", new JSONObject().put("end", end).put("dur", 60).put("label", "Отдых")).toString());
        if (sensor != null) Shadows.shadowOf(sm).sendSensorEventToListeners(org.robolectric.shadows.SensorEventBuilder.newBuilder().setSensor(off).setTimestamp(1).setValues(new float[]{sensor}).build());
        Shadows.shadowOf(android.os.Looper.getMainLooper()).idleFor(java.time.Duration.ofMillis(Worn.WAIT + 100));
        store.core.rest.put("end", end); // тот же таймер
        boolean silent = store.silent(end);
        assertFalse("чужой таймер не глушим", store.silent(end + 1));
        return !silent;
    }

    @Test public void wornWatchVibrates() throws Exception { assertTrue(vibratesFromPhone(1f, false)); }
    @Test public void takenOffWatchIsSilent() throws Exception { assertFalse(vibratesFromPhone(0f, false)); }
    @Test public void silentSensorMeansPhone() throws Exception { assertFalse(vibratesFromPhone(null, false)); }
    @Test public void chargingWatchIsSilent() throws Exception { assertFalse(vibratesFromPhone(1f, true)); }
}
