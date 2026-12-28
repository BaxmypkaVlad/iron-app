.class public Lcom/iron/tracker/AlarmReceiver;
.super Landroid/content/BroadcastReceiver;

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8
    const-string v0, "id"
    const/4 v1, 0x0
    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0

    const-string v1, "alarms"
    const/4 v2, 0x0
    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    # таймер отдыха: если приложение на экране — сигнал подаёт само приложение
    const/4 v1, 0x1
    if-ne v0, v1, :post
    sget-boolean v1, Lcom/iron/tracker/MainActivity;->fg:Z
    if-nez v1, :quiet
    # сигнал подают часы: телефон только убирает обратный отсчёт
    invoke-static {p1}, Lcom/iron/tracker/WatchLink;->buzzes(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :post
    :quiet
    invoke-static {p1}, Lcom/iron/tracker/Alarm;->nm(Landroid/content/Context;)Landroid/app/NotificationManager;
    move-result-object v1
    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->cancel(I)V
    return-void

    :post
    const-string v1, "title"
    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "text"
    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-static {p1, v0, v1, v2}, Lcom/iron/tracker/Alarm;->post(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    return-void
.end method
