package com.iron.tracker;

import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.os.SystemClock;
import androidx.core.app.NotificationCompat;
import androidx.wear.ongoing.OngoingActivity;
import androidx.wear.ongoing.Status;
import org.json.JSONObject;

/** Значок идущей тренировки на циферблате: одно касание возвращает в приложение. */
class Ongoing {
    static final int ID = 1;
    static final String CH = "workout", REST_CH = "rest";

    static void channels(Context c) {
        NotificationManager nm = c.getSystemService(NotificationManager.class);
        nm.createNotificationChannel(new NotificationChannel(CH, "Идёт тренировка", NotificationManager.IMPORTANCE_LOW));
        NotificationChannel r = new NotificationChannel(REST_CH, "Конец отдыха", NotificationManager.IMPORTANCE_HIGH);
        r.enableVibration(false); // вибрируем сами, как будильник
        r.setSound(null, null);
        nm.createNotificationChannel(r);
    }

    static PendingIntent open(Context c) {
        return PendingIntent.getActivity(c, 0, new Intent(c, MainActivity.class).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK), PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
    }

    static void update(Context c, Core core) {
        NotificationManager nm = c.getSystemService(NotificationManager.class);
        if (core.view() == null) { nm.cancel(ID); return; }
        channels(c);
        JSONObject x = core.cur();
        String text = x == null ? core.view().optString("type") : "Подход " + Math.min(Core.count(x) + 1, core.need()) + " из " + core.need();
        long left = core.rest == null ? 0 : core.rest.optLong("end") - System.currentTimeMillis();
        Status st = left > 0
            ? new Status.Builder().addTemplate("#t#").addPart("t", new Status.TimerPart(SystemClock.elapsedRealtime() + left)).build()
            : new Status.Builder().addTemplate(text).build();
        NotificationCompat.Builder b = new NotificationCompat.Builder(c, CH).setSmallIcon(R.drawable.ic_stat).setContentTitle("IRON").setContentText(text)
            .setOngoing(true).setOnlyAlertOnce(true).setLocalOnly(true).setCategory(NotificationCompat.CATEGORY_WORKOUT).setContentIntent(open(c));
        new OngoingActivity.Builder(c, ID, b).setStaticIcon(R.drawable.ic_stat).setTouchIntent(open(c)).setStatus(st).build().apply(c);
        nm.notify(ID, b.build());
    }
}
