package com.iron.tracker;

import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.os.BatteryManager;
import android.os.Handler;
import android.os.Looper;
import java.util.function.Consumer;

/** Надеты ли часы: датчик снятия с руки. На зарядке или если датчик молчит — считаем, что нет, тогда сигналит телефон. */
class Worn {
    static final long WAIT = 2000;

    static void check(Context c, Consumer<Boolean> done) {
        Intent b = c.registerReceiver(null, new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
        if (b != null && b.getIntExtra(BatteryManager.EXTRA_PLUGGED, 0) != 0) { done.accept(false); return; }
        SensorManager sm = c.getSystemService(SensorManager.class);
        Sensor s = sm.getDefaultSensor(Sensor.TYPE_LOW_LATENCY_OFFBODY_DETECT);
        if (s == null) { done.accept(false); return; }
        Handler h = new Handler(Looper.getMainLooper());
        boolean[] over = {false};
        SensorEventListener l = new SensorEventListener() {
            @Override public void onSensorChanged(SensorEvent e) { finish(e.values[0] > .5f); }
            @Override public void onAccuracyChanged(Sensor x, int a) { }
            void finish(boolean worn) { if (over[0]) return; over[0] = true; sm.unregisterListener(this); done.accept(worn); }
        };
        sm.registerListener(l, s, SensorManager.SENSOR_DELAY_FASTEST, h);
        h.postDelayed(() -> { if (!over[0]) { over[0] = true; sm.unregisterListener(l); done.accept(false); } }, WAIT);
    }
}
