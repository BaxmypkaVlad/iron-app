package com.iron.tracker;

import android.app.AlarmManager;
import android.app.Notification;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.PowerManager;
import android.os.VibrationAttributes;
import android.os.VibrationEffect;
import android.os.Vibrator;
import org.json.JSONObject;

/** Конец отдыха: точный будильник, вибрация и уведомление, если экран погашен. */
public class RestReceiver extends BroadcastReceiver {
    static final int ID = 2;

    static void schedule(Context c, JSONObject rest) {
        AlarmManager am = c.getSystemService(AlarmManager.class);
        PendingIntent pi = PendingIntent.getBroadcast(c, 1, new Intent(c, RestReceiver.class), PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
        long end = rest == null ? 0 : rest.optLong("end");
        if (end <= System.currentTimeMillis()) {
            am.cancel(pi);
            if (rest == null) c.getSystemService(NotificationManager.class).cancel(ID);
            return;
        }
        c.getSystemService(NotificationManager.class).cancel(ID);
        am.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, end, pi);
    }

    @Override
    public void onReceive(Context c, Intent i) {
        Store s = Store.get(c);
        long now = System.currentTimeMillis();
        if (s.core.rest == null || s.core.rest.optLong("end") > now + 1000) return;
        if (s.silent(s.core.rest.optLong("end"))) { Ongoing.update(c, s.core); return; } // часы не на руке: сигналит телефон
        long[] p = "long".equals(s.core.state.optString("vibe")) ? new long[]{0, 600, 250, 600, 250, 900} : new long[]{0, 250, 120, 250, 120, 350};
        c.getSystemService(Vibrator.class).vibrate(VibrationEffect.createWaveform(p, -1), VibrationAttributes.createForUsage(VibrationAttributes.USAGE_ALARM));
        Ongoing.update(c, s.core);
        if (MainActivity.visible && c.getSystemService(PowerManager.class).isInteractive()) { if (s.listener != null) s.listener.run(); return; }
        Ongoing.channels(c);
        JSONObject x = s.core.cur();
        Notification n = new Notification.Builder(c, Ongoing.REST_CH).setSmallIcon(R.drawable.ic_stat)
            .setContentTitle("Разминка".equals(s.core.rest.optString("label")) ? "Разминка окончена" : "Отдых окончен")
            .setContentText(x == null ? "Продолжаем" : x.optString("name")).setCategory(Notification.CATEGORY_ALARM).setAutoCancel(true)
            .setLocalOnly(true).setContentIntent(Ongoing.open(c)).build();
        c.getSystemService(NotificationManager.class).notify(ID, n);
    }
}
