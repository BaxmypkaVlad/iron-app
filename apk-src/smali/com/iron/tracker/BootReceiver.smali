.class public Lcom/iron/tracker/BootReceiver;
.super Landroid/content/BroadcastReceiver;

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

# после перезагрузки телефона восстанавливаем запланированные напоминания
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 14
    const-string v0, "alarms"
    const/4 v1, 0x0
    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object v0
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v1

    :loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :done
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/Map$Entry;

    :try_start
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v5
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v10
    check-cast v10, Ljava/lang/String;
    const-string v11, "\n"
    const/4 v4, 0x3
    invoke-virtual {v10, v11, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;
    move-result-object v10
    const/4 v4, 0x0
    aget-object v11, v10, v4
    invoke-static {v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v6
    cmp-long v4, v6, v1
    if-gtz v4, :sched
    goto :next
    :sched
    const/4 v4, 0x1
    aget-object v8, v10, v4
    const/4 v4, 0x2
    aget-object v9, v10, v4
    move-object v4, p1
    invoke-static/range {v4 .. v9}, Lcom/iron/tracker/Alarm;->schedule(Landroid/content/Context;IJLjava/lang/String;Ljava/lang/String;)V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :next

    :next
    goto :loop

    :done
    return-void
.end method
