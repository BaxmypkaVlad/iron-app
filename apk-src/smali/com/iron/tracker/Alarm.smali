.class public Lcom/iron/tracker/Alarm;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static channels(Landroid/content/Context;)V
    .registers 6
    const-string v0, "notification"
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;


    new-instance v1, Landroid/app/NotificationChannel;
    const-string v2, "iron_rest2"
    const-string v3, "Конец отдыха"
    const/4 v4, 0x4
    invoke-direct {v1, v2, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->enableVibration(Z)V
    const/4 v2, 0x4
    new-array v2, v2, [J
    fill-array-data v2, :pattern
    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setVibrationPattern([J)V
    new-instance v2, Landroid/media/AudioAttributes$Builder;
    invoke-direct {v2}, Landroid/media/AudioAttributes$Builder;-><init>()V
    const/4 v3, 0x4
    invoke-virtual {v2, v3}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;
    move-result-object v2
    invoke-virtual {v2, v3}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;
    move-result-object v2
    invoke-virtual {v2}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;
    move-result-object v2
    sget-object v3, Landroid/provider/Settings$System;->DEFAULT_NOTIFICATION_URI:Landroid/net/Uri;
    invoke-virtual {v1, v3, v2}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
    const-string v2, "iron_timer"
    invoke-virtual {v0, v2}, Landroid/app/NotificationManager;->deleteNotificationChannel(Ljava/lang/String;)V
    const-string v2, "iron_rest"
    invoke-virtual {v0, v2}, Landroid/app/NotificationManager;->deleteNotificationChannel(Ljava/lang/String;)V

    new-instance v1, Landroid/app/NotificationChannel;
    const-string v2, "iron_remind"
    const-string v3, "Напоминания о тренировке"
    const/4 v4, 0x4
    invoke-direct {v1, v2, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    new-instance v1, Landroid/app/NotificationChannel;
    const-string v2, "iron_live"
    const-string v3, "Идёт отдых (обратный отсчёт)"
    const/4 v4, 0x2
    invoke-direct {v1, v2, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
    return-void

    :pattern
    .array-data 8
        0x0L
        0xc8L
        0x78L
        0xc8L
    .end array-data
.end method

.method public static icon(Landroid/content/Context;)I
    .registers 5
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "ic_stat"
    const-string v2, "drawable"
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public static openPi(Landroid/content/Context;)Landroid/app/PendingIntent;
    .registers 5
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lcom/iron/tracker/MainActivity;
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const/high16 v1, 0x30000000
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    const/4 v1, 0x0
    const/high16 v2, 0xc000000
    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    move-result-object v0
    return-object v0
.end method

.method public static nm(Landroid/content/Context;)Landroid/app/NotificationManager;
    .registers 2
    const-string v0, "notification"
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;
    return-object v0
.end method

# вибрация как у будильника — работает даже в беззвучном режиме
.method public static buzz(Landroid/content/Context;)V
    .registers 5
    :try_start
    const-string v0, "cfg"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "long"
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    const/4 v1, 0x4
    new-array v1, v1, [J
    fill-array-data v1, :short
    if-eqz v3, :go
    const/16 v1, 0x8
    new-array v1, v1, [J
    fill-array-data v1, :long
    :go
    const-string v0, "vibrator"
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Vibrator;
    const/4 v2, -0x1
    invoke-static {v1, v2}, Landroid/os/VibrationEffect;->createWaveform([JI)Landroid/os/VibrationEffect;
    move-result-object v1
    new-instance v2, Landroid/media/AudioAttributes$Builder;
    invoke-direct {v2}, Landroid/media/AudioAttributes$Builder;-><init>()V
    const/4 v3, 0x4
    invoke-virtual {v2, v3}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;
    move-result-object v2
    invoke-virtual {v2}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;
    move-result-object v2
    invoke-virtual {v0, v1, v2}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;Landroid/media/AudioAttributes;)V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :c
    :c
    return-void

    :short
    .array-data 8
        0x0L
        0xc8L
        0x78L
        0xc8L
    .end array-data

    :long
    .array-data 8
        0x0L
        0x258L
        0xfaL
        0x258L
        0xfaL
        0x258L
        0xfaL
        0x384L
    .end array-data
.end method

.method public static post(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    .registers 9
    invoke-static {p0}, Lcom/iron/tracker/Alarm;->channels(Landroid/content/Context;)V
    const-string v0, "iron_remind"
    const/16 v1, 0x64
    if-ge p1, v1, :timer
    goto :build
    :timer
    const-string v0, "iron_rest2"
    :build
    new-instance v1, Landroid/app/Notification$Builder;
    invoke-direct {v1, p0, v0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {p0}, Lcom/iron/tracker/Alarm;->icon(Landroid/content/Context;)I
    move-result v2
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;
    invoke-virtual {v1, p2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
    invoke-virtual {v1, p3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;
    const-string v2, "alarm"
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;
    const v2, -0x1c4cbf
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;
    invoke-static {p0}, Lcom/iron/tracker/Alarm;->openPi(Landroid/content/Context;)Landroid/app/PendingIntent;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;
    # на часах своё приложение и своя вибрация: уведомление таймера туда не дублируем
    const/16 v2, 0x64
    if-ge p1, v2, :bridge
    invoke-static {p0}, Lcom/iron/tracker/WatchLink;->on(Landroid/content/Context;)Z
    move-result v2
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setLocalOnly(Z)Landroid/app/Notification$Builder;
    :bridge
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;
    move-result-object v2
    invoke-static {p0}, Lcom/iron/tracker/Alarm;->nm(Landroid/content/Context;)Landroid/app/NotificationManager;
    move-result-object v3
    invoke-virtual {v3, p1, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    const/16 v1, 0x64
    if-ge p1, v1, :done
    invoke-static {p0}, Lcom/iron/tracker/Alarm;->buzz(Landroid/content/Context;)V
    :done
    return-void
.end method

# тихое уведомление с обратным отсчётом, пока идёт отдых (видно на заблокированном экране)
.method public static live(Landroid/content/Context;J)V
    .registers 8
    invoke-static {p0}, Lcom/iron/tracker/Alarm;->channels(Landroid/content/Context;)V
    new-instance v0, Landroid/app/Notification$Builder;
    const-string v1, "iron_live"
    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {p0}, Lcom/iron/tracker/Alarm;->icon(Landroid/content/Context;)I
    move-result v1
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;
    const-string v1, "Отдых"
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
    const-string v1, "Телефон завибрирует, когда пора на подход"
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
    invoke-virtual {v0, p1, p2}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setUsesChronometer(Z)Landroid/app/Notification$Builder;
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setChronometerCountDown(Z)Landroid/app/Notification$Builder;
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;
    const v1, -0x1c4cbf
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;
    invoke-static {p0}, Lcom/iron/tracker/Alarm;->openPi(Landroid/content/Context;)Landroid/app/PendingIntent;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;
    invoke-static {p0}, Lcom/iron/tracker/WatchLink;->on(Landroid/content/Context;)Z
    move-result v2
    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setLocalOnly(Z)Landroid/app/Notification$Builder;
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;
    move-result-object v1
    invoke-static {p0}, Lcom/iron/tracker/Alarm;->nm(Landroid/content/Context;)Landroid/app/NotificationManager;
    move-result-object v2
    const/4 v3, 0x1
    invoke-virtual {v2, v3, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    return-void
.end method

.method public static pi(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    .registers 7
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lcom/iron/tracker/AlarmReceiver;
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v1, "id"
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    const-string v1, "title"
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const-string v1, "text"
    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const/high16 v1, 0xc000000
    invoke-static {p0, p1, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    move-result-object v0
    return-object v0
.end method

# id < 100 (таймер, проверка) — как будильник (setAlarmClock: точно и даже в режиме сна);
# id >= 100 (напоминания) — точный сигнал; если точные запрещены — неточный.
.method public static schedule(Landroid/content/Context;IJLjava/lang/String;Ljava/lang/String;)V
    .registers 12
    const-string v0, "alarms"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    const-string v3, "\n"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {p0, p1, p4, p5}, Lcom/iron/tracker/Alarm;->pi(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v0
    const-string v1, "alarm"
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/AlarmManager;
    const/4 v2, 0x0

    :try_start
    const/16 v3, 0x64
    if-ge p1, v3, :clock
    invoke-virtual {v1, v2, p2, p3, v0}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V
    goto :ok
    :clock
    new-instance v3, Landroid/app/AlarmManager$AlarmClockInfo;
    invoke-static {p0}, Lcom/iron/tracker/Alarm;->openPi(Landroid/content/Context;)Landroid/app/PendingIntent;
    move-result-object v4
    invoke-direct {v3, p2, p3, v4}, Landroid/app/AlarmManager$AlarmClockInfo;-><init>(JLandroid/app/PendingIntent;)V
    invoke-virtual {v1, v3, v0}, Landroid/app/AlarmManager;->setAlarmClock(Landroid/app/AlarmManager$AlarmClockInfo;Landroid/app/PendingIntent;)V
    :ok
    nop
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :inexact
    return-void

    :inexact
    invoke-virtual {v1, v2, p2, p3, v0}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V
    return-void
.end method

.method public static cancel(Landroid/content/Context;I)V
    .registers 6
    const/4 v0, 0x0
    invoke-static {p0, p1, v0, v0}, Lcom/iron/tracker/Alarm;->pi(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v0
    const-string v1, "alarm"
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/AlarmManager;
    invoke-virtual {v1, v0}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V
    invoke-static {p0}, Lcom/iron/tracker/Alarm;->nm(Landroid/content/Context;)Landroid/app/NotificationManager;
    move-result-object v1
    invoke-virtual {v1, p1}, Landroid/app/NotificationManager;->cancel(I)V
    const-string v1, "alarms"
    const/4 v2, 0x0
    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method
