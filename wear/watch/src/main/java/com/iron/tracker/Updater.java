package com.iron.tracker;

import android.app.Activity;
import android.app.PendingIntent;
import android.content.Intent;
import android.content.pm.PackageInstaller;
import android.widget.TextView;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import org.json.JSONObject;

/** Обновление с той же ветки dist, что и у телефона. Чужую подпись система не установит. */
class Updater {
    static final String BASE = "https://raw.githubusercontent.com/BaxmypkaVlad/iron-app/dist/";

    static void check(Activity a, TextView out) {
        out.setEnabled(false);
        out.setText("Проверяю…");
        new Thread(() -> {
            String msg;
            try {
                JSONObject v = new JSONObject(new String(get(BASE + "watch.json?t=" + System.currentTimeMillis()), "UTF-8"));
                if (v.getInt("code") <= BuildConfig.VERSION_CODE) msg = "Стоит последняя версия";
                else { say(a, out, "Скачиваю " + v.getString("ver") + "…"); install(a, get(BASE + "IRON-watch.apk")); msg = "Подтверди установку"; }
            } catch (Exception e) {
                msg = e instanceof IOException ? "Нет связи, попробуй позже" : "Не вышло: обнови через компьютер";
            }
            say(a, out, msg);
        }).start();
    }

    private static void say(Activity a, TextView out, String s) { a.runOnUiThread(() -> { out.setText(s); out.setEnabled(true); }); }

    private static byte[] get(String url) throws IOException {
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        c.setConnectTimeout(15000); c.setReadTimeout(30000);
        try (InputStream in = c.getInputStream()) {
            ByteArrayOutputStream b = new ByteArrayOutputStream();
            byte[] buf = new byte[16384];
            for (int n; (n = in.read(buf)) > 0; ) b.write(buf, 0, n);
            return b.toByteArray();
        } finally { c.disconnect(); }
    }

    private static void install(Activity a, byte[] apk) throws IOException {
        PackageInstaller pi = a.getPackageManager().getPackageInstaller();
        PackageInstaller.SessionParams p = new PackageInstaller.SessionParams(PackageInstaller.SessionParams.MODE_FULL_INSTALL);
        p.setAppPackageName(a.getPackageName());
        p.setRequireUserAction(PackageInstaller.SessionParams.USER_ACTION_NOT_REQUIRED);
        try (PackageInstaller.Session s = pi.openSession(pi.createSession(p))) {
            try (OutputStream o = s.openWrite("base", 0, apk.length)) { o.write(apk); s.fsync(o); }
            Intent i = new Intent(a, InstallReceiver.class);
            s.commit(PendingIntent.getBroadcast(a, 3, i, PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_MUTABLE).getIntentSender());
        }
    }
}
