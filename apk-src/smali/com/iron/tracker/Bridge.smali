.class public Lcom/iron/tracker/Bridge;
.super Ljava/lang/Object;

.field public a:Lcom/iron/tracker/MainActivity;

.method public constructor <init>(Lcom/iron/tracker/MainActivity;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/iron/tracker/Bridge;->a:Lcom/iron/tracker/MainActivity;
    return-void
.end method

# Сохраняет файл (base64) в «Загрузки/ACH-ACH» через MediaStore. Возвращает "ok" или текст ошибки.
.method public saveFileB64(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    :try_start
    new-instance v0, Landroid/content/ContentValues;
    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V
    const-string v1, "_display_name"
    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "mime_type"
    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "relative_path"
    const-string v2, "Download/IRON"
    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/iron/tracker/Bridge;->a:Lcom/iron/tracker/MainActivity;
    invoke-virtual {v1}, Lcom/iron/tracker/MainActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    sget-object v2, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    invoke-virtual {v1, v2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    move-result-object v2
    if-nez v2, :have
    const-string v0, "MediaStore insert failed"
    return-object v0
    :have
    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;
    move-result-object v3
    const/4 v4, 0x0
    invoke-static {p3, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B
    move-result-object v4
    invoke-virtual {v3, v4}, Ljava/io/OutputStream;->write([B)V
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch

    const-string v0, "ok"
    return-object v0

    :catch
    move-exception v0
    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public exit()V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    iget-object v0, p0, Lcom/iron/tracker/Bridge;->a:Lcom/iron/tracker/MainActivity;
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Lcom/iron/tracker/MainActivity;->moveTaskToBack(Z)Z
    return-void
.end method

.method public openUrl(Ljava/lang/String;)V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    :try_start
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.VIEW"
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    const/high16 v1, 0x10000000
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    iget-object v1, p0, Lcom/iron/tracker/Bridge;->a:Lcom/iron/tracker/MainActivity;
    invoke-virtual {v1, v0}, Lcom/iron/tracker/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch
    :catch
    return-void
.end method

.method public notifyAt(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 13
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    :try_start
    invoke-static {p2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v0
    iget-object v2, p0, Lcom/iron/tracker/Bridge;->a:Lcom/iron/tracker/MainActivity;
    move v3, p1
    move-wide v4, v0
    move-object v6, p3
    move-object v7, p4
    invoke-static/range {v2 .. v7}, Lcom/iron/tracker/Alarm;->schedule(Landroid/content/Context;IJLjava/lang/String;Ljava/lang/String;)V
    const/4 v3, 0x1
    if-ne p1, v3, :nolive
    invoke-static {v2, v0, v1}, Lcom/iron/tracker/Alarm;->live(Landroid/content/Context;J)V
    :nolive
    nop
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :c
    :c
    return-void
.end method

.method public cancelAlarm(I)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    :try_start
    iget-object v0, p0, Lcom/iron/tracker/Bridge;->a:Lcom/iron/tracker/MainActivity;
    invoke-static {v0, p1}, Lcom/iron/tracker/Alarm;->cancel(Landroid/content/Context;I)V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :c
    :c
    return-void
.end method

.method public askNotifications()V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    :try_start
    iget-object v0, p0, Lcom/iron/tracker/Bridge;->a:Lcom/iron/tracker/MainActivity;
    const-string v1, "notification"
    invoke-virtual {v0, v1}, Lcom/iron/tracker/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/NotificationManager;
    invoke-virtual {v1}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z
    move-result v1
    if-nez v1, :ok
    new-instance v1, Landroid/content/Intent;
    const-string v2, "android.settings.APP_NOTIFICATION_SETTINGS"
    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v2, "android.provider.extra.APP_PACKAGE"
    invoke-virtual {v0}, Lcom/iron/tracker/MainActivity;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const/high16 v2, 0x10000000
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    invoke-virtual {v0, v1}, Lcom/iron/tracker/MainActivity;->startActivity(Landroid/content/Intent;)V
    :ok
    nop
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :c
    :c
    return-void
.end method

.method public notifStatus()Ljava/lang/String;
    .registers 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    iget-object v0, p0, Lcom/iron/tracker/Bridge;->a:Lcom/iron/tracker/MainActivity;
    invoke-static {v0}, Lcom/iron/tracker/Alarm;->nm(Landroid/content/Context;)Landroid/app/NotificationManager;
    move-result-object v1
    invoke-virtual {v1}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z
    move-result v1
    const/4 v2, 0x1
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v4, 0x1f
    if-lt v3, v4, :skip
    const-string v3, "alarm"
    invoke-virtual {v0, v3}, Lcom/iron/tracker/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroid/app/AlarmManager;
    invoke-virtual {v3}, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z
    move-result v2
    :skip
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "n="
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    const-string v4, ";e="
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    return-object v3
.end method

.method public openAppSettings(Ljava/lang/String;)V
    .registers 6
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    :try_start
    iget-object v0, p0, Lcom/iron/tracker/Bridge;->a:Lcom/iron/tracker/MainActivity;
    new-instance v1, Landroid/content/Intent;
    invoke-direct {v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "package:"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Lcom/iron/tracker/MainActivity;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;
    const/high16 v2, 0x10000000
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    invoke-virtual {v0, v1}, Lcom/iron/tracker/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :c
    :c
    return-void
.end method

.method public buzz()V
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    iget-object v0, p0, Lcom/iron/tracker/Bridge;->a:Lcom/iron/tracker/MainActivity;
    invoke-static {v0}, Lcom/iron/tracker/Alarm;->buzz(Landroid/content/Context;)V
    return-void
.end method

.method public setVibeLong(Z)V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    iget-object v0, p0, Lcom/iron/tracker/Bridge;->a:Lcom/iron/tracker/MainActivity;
    const-string v1, "cfg"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Lcom/iron/tracker/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "long"
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method

# ---------- Обновление в одно касание ----------
# dlStart(url, fileName) -> id загрузки (строкой) или "err:..."
.method public dlStart(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 12
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    :try_start
    iget-object v0, p0, Lcom/iron/tracker/Bridge;->a:Lcom/iron/tracker/MainActivity;
    sget-object v1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    # удалить старые скачанные APK
    invoke-virtual {v0, v1}, Lcom/iron/tracker/MainActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object v2
    if-eqz v2, :clean_done
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v2
    if-eqz v2, :clean_done
    array-length v3, v2
    const/4 v4, 0x0
    :clean_loop
    if-ge v4, v3, :clean_done
    aget-object v5, v2, v4
    invoke-virtual {v5}, Ljava/io/File;->delete()Z
    add-int/lit8 v4, v4, 0x1
    goto :clean_loop
    :clean_done

    const-string v2, "download"
    invoke-virtual {v0, v2}, Lcom/iron/tracker/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/app/DownloadManager;

    new-instance v3, Landroid/app/DownloadManager$Request;
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v4
    invoke-direct {v3, v4}, Landroid/app/DownloadManager$Request;-><init>(Landroid/net/Uri;)V
    invoke-virtual {v3, p2}, Landroid/app/DownloadManager$Request;->setTitle(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;
    const-string v4, "application/vnd.android.package-archive"
    invoke-virtual {v3, v4}, Landroid/app/DownloadManager$Request;->setMimeType(Ljava/lang/String;)Landroid/app/DownloadManager$Request;
    const/4 v4, 0x0
    invoke-virtual {v3, v4}, Landroid/app/DownloadManager$Request;->setNotificationVisibility(I)Landroid/app/DownloadManager$Request;
    invoke-virtual {v3, v0, v1, p2}, Landroid/app/DownloadManager$Request;->setDestinationInExternalFilesDir(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    invoke-virtual {v2, v3}, Landroid/app/DownloadManager;->enqueue(Landroid/app/DownloadManager$Request;)J
    move-result-wide v4
    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v0
    return-object v0
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch
    :catch
    move-exception v0
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "err:"
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

# dlStatus(id) -> "status|скачано|всего|reason" ; status: 1 ждёт, 2 идёт, 4 пауза, 8 готово, 16 ошибка ; "none" если нет
.method public dlStatus(Ljava/lang/String;)Ljava/lang/String;
    .registers 10
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    :try_start
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v0
    iget-object v2, p0, Lcom/iron/tracker/Bridge;->a:Lcom/iron/tracker/MainActivity;
    const-string v3, "download"
    invoke-virtual {v2, v3}, Lcom/iron/tracker/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/app/DownloadManager;
    new-instance v3, Landroid/app/DownloadManager$Query;
    invoke-direct {v3}, Landroid/app/DownloadManager$Query;-><init>()V
    const/4 v4, 0x1
    new-array v4, v4, [J
    const/4 v5, 0x0
    aput-wide v0, v4, v5
    invoke-virtual {v3, v4}, Landroid/app/DownloadManager$Query;->setFilterById([J)Landroid/app/DownloadManager$Query;
    invoke-virtual {v2, v3}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;
    move-result-object v3
    if-eqz v3, :none
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z
    move-result v4
    if-nez v4, :have
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :none
    const-string v0, "none"
    return-object v0
    :have
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "status"
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v5
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getInt(I)I
    move-result v5
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v5, "|"
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v5, "bytes_so_far"
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v5
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v5
    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    const-string v5, "|"
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v5, "total_size"
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v5
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v5
    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    const-string v5, "|"
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v5, "reason"
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v5
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getInt(I)I
    move-result v5
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch
    :catch
    move-exception v0
    const-string v0, "none"
    return-object v0
.end method

# dlInstall(id) -> "ok" | "perm" (открыли настройки «Установка неизвестных приложений») | "nofile" | "err:..."
.method public dlInstall(Ljava/lang/String;)Ljava/lang/String;
    .registers 8
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    :try_start
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 0x1a
    if-lt v0, v1, :go
    iget-object v0, p0, Lcom/iron/tracker/Bridge;->a:Lcom/iron/tracker/MainActivity;
    invoke-virtual {v0}, Lcom/iron/tracker/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z
    move-result v0
    if-nez v0, :go
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"
    const-string v2, "package:com.iron.tracker"
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    iget-object v1, p0, Lcom/iron/tracker/Bridge;->a:Lcom/iron/tracker/MainActivity;
    invoke-virtual {v1, v0}, Lcom/iron/tracker/MainActivity;->startActivity(Landroid/content/Intent;)V
    const-string v0, "perm"
    return-object v0
    :go
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v0
    iget-object v2, p0, Lcom/iron/tracker/Bridge;->a:Lcom/iron/tracker/MainActivity;
    const-string v3, "download"
    invoke-virtual {v2, v3}, Lcom/iron/tracker/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/app/DownloadManager;
    invoke-virtual {v2, v0, v1}, Landroid/app/DownloadManager;->getUriForDownloadedFile(J)Landroid/net/Uri;
    move-result-object v2
    if-nez v2, :have
    const-string v0, "nofile"
    return-object v0
    :have
    new-instance v3, Landroid/content/Intent;
    const-string v4, "android.intent.action.VIEW"
    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v4, "application/vnd.android.package-archive"
    invoke-virtual {v3, v2, v4}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;
    const v4, 0x10000001
    invoke-virtual {v3, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    iget-object v4, p0, Lcom/iron/tracker/Bridge;->a:Lcom/iron/tracker/MainActivity;
    invoke-virtual {v4, v3}, Lcom/iron/tracker/MainActivity;->startActivity(Landroid/content/Intent;)V
    const-string v0, "ok"
    return-object v0
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch
    :catch
    move-exception v0
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "err:"
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
