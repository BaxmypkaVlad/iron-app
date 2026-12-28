.class public Lcom/iron/tracker/WatchLink;
.super Ljava/lang/Object;
.source "r8-map-id-9da5b8f575d5afd6f1f6ea3a4cf2b9a0433c0eebdea90880d5238375d013297a"


# static fields
.field static final EVENTS:Ljava/lang/String; = "/iron/watch/events"

.field static final HELLO:Ljava/lang/String; = "/iron/watch/hello"

.field static final STATE:Ljava/lang/String; = "/iron/state"

.field static final TIMER:Ljava/lang/String; = "/iron/watch/timer"

.field private static host:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/iron/tracker/MainActivity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lcom/iron/tracker/WatchLink;->host:Ljava/lang/ref/WeakReference;

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic a(Lcom/iron/tracker/MainActivity;)V
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/iron/tracker/WatchLink;->lambda$poke$1(Lcom/iron/tracker/MainActivity;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static attach(Lcom/iron/tracker/MainActivity;)V
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/iron/tracker/WatchLink;->host:Ljava/lang/ref/WeakReference;

    .line 7
    .line 8
    return-void
.end method

.method public static synthetic b(Landroid/content/Context;Liw/g0;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/iron/tracker/WatchLink;->lambda$pull$0(Landroid/content/Context;Liw/g0;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static buzzes(Landroid/content/Context;)Z
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    const-string v1, "timer"

    .line 3
    .line 4
    invoke-static {p0, v1}, Lcom/iron/tracker/WatchLink;->saved(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    if-nez p0, :cond_0

    .line 9
    .line 10
    return v0

    .line 11
    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    .line 12
    .line 13
    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    const-string p0, "buzz"

    .line 17
    .line 18
    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    if-eqz p0, :cond_1

    .line 23
    .line 24
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 25
    .line 26
    .line 27
    move-result-wide v2

    .line 28
    const-string p0, "end"

    .line 29
    .line 30
    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    .line 31
    .line 32
    .line 33
    move-result-wide v4

    .line 34
    sub-long/2addr v2, v4

    .line 35
    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    .line 36
    .line 37
    .line 38
    move-result-wide v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    const-wide/16 v3, 0x2710

    .line 40
    .line 41
    cmp-long p0, v1, v3

    .line 42
    .line 43
    if-gez p0, :cond_1

    .line 44
    .line 45
    const/4 p0, 0x1

    .line 46
    return p0

    .line 47
    :catch_0
    :cond_1
    return v0
.end method

.method private static synthetic lambda$poke$1(Lcom/iron/tracker/MainActivity;)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    iget-object p0, p0, Lcom/iron/tracker/MainActivity;->web:Landroid/webkit/WebView;

    .line 8
    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    const-string v0, "window.__watch && __watch()"

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    invoke-virtual {p0, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method

.method private static lambda$pull$0(Landroid/content/Context;Liw/g0;)V
    .locals 2

    .line 1
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance v0, Liw/b0;

    .line 5
    .line 6
    invoke-direct {v0, p1}, Liw/b0;-><init>(Liw/j0;)V

    .line 7
    .line 8
    .line 9
    :goto_0
    invoke-virtual {v0}, Liw/b0;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-eqz v1, :cond_0

    .line 14
    .line 15
    invoke-virtual {v0}, Liw/b0;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    check-cast v1, Liw/e0;

    .line 20
    .line 21
    invoke-static {p0, v1}, Lcom/iron/tracker/WatchLink;->save(Landroid/content/Context;Liw/e0;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :catchall_0
    move-exception p0

    .line 26
    goto :goto_1

    .line 27
    :cond_0
    invoke-virtual {p1}, Liw/j0;->c()V

    .line 28
    .line 29
    .line 30
    invoke-static {}, Lcom/iron/tracker/WatchLink;->poke()V

    .line 31
    .line 32
    .line 33
    return-void

    .line 34
    :goto_1
    invoke-virtual {p1}, Liw/j0;->c()V

    .line 35
    .line 36
    .line 37
    throw p0
.end method

.method public static on(Landroid/content/Context;)Z
    .locals 1

    .line 1
    invoke-static {p0}, Lcom/iron/tracker/WatchLink;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const-string v0, "hello"

    .line 6
    .line 7
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method

.method public static poke()V
    .locals 2

    .line 1
    sget-object v0, Lcom/iron/tracker/WatchLink;->host:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/iron/tracker/MainActivity;

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    new-instance v1, Liw/k2;

    .line 13
    .line 14
    invoke-direct {v1, v0}, Liw/k2;-><init>(Lcom/iron/tracker/MainActivity;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 1
    const-string v0, "watch"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public static pull(Landroid/content/Context;)V
    .locals 4

    .line 1
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    new-instance v0, Liw/t6;

    .line 6
    .line 7
    sget-object v1, Liw/p0;->c:Liw/p0;

    .line 8
    .line 9
    invoke-direct {v0, p0, v1}, Liw/t6;-><init>(Landroid/content/Context;Liw/p0;)V

    .line 10
    .line 11
    .line 12
    const-string v1, "wear://*/iron/watch"

    .line 13
    .line 14
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    iget-object v2, v0, Liw/t6;->k:Liw/a0;

    .line 19
    .line 20
    iget-object v0, v0, Liw/q0;->h:Liw/d3;

    .line 21
    .line 22
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    const-string v3, "uri must not be null"

    .line 26
    .line 27
    if-eqz v1, :cond_1

    .line 28
    .line 29
    new-instance v3, Liw/f6;

    .line 30
    .line 31
    invoke-direct {v3, v2, v0, v1}, Liw/f6;-><init>(Liw/a0;Liw/d3;Landroid/net/Uri;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {v0, v3}, Liw/d3;->a(Liw/f6;)Liw/f6;

    .line 35
    .line 36
    .line 37
    sget-object v0, Liw/a0;->f:Liw/a0;

    .line 38
    .line 39
    new-instance v1, Liw/c2;

    .line 40
    .line 41
    invoke-direct {v1}, Liw/c2;-><init>()V

    .line 42
    .line 43
    .line 44
    new-instance v2, Liw/c4;

    .line 45
    .line 46
    invoke-direct {v2, v3, v1, v0}, Liw/c4;-><init>(Liw/f6;Liw/c2;Liw/q1;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v3, v2}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->m0(Liw/p1;)V

    .line 50
    .line 51
    .line 52
    iget-object v0, v1, Liw/c2;->a:Liw/mb;

    .line 53
    .line 54
    new-instance v1, Liw/l2;

    .line 55
    .line 56
    invoke-direct {v1, p0}, Liw/l2;-><init>(Landroid/content/Context;)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    .line 61
    .line 62
    sget-object p0, Liw/d2;->a:Liw/gb;

    .line 63
    .line 64
    new-instance v2, Liw/ga;

    .line 65
    .line 66
    invoke-direct {v2, p0, v1}, Liw/ga;-><init>(Ljava/util/concurrent/Executor;Liw/l2;)V

    .line 67
    .line 68
    .line 69
    iget-object p0, v0, Liw/mb;->b:Liw/m3;

    .line 70
    .line 71
    invoke-virtual {p0, v2}, Liw/m3;->b(Liw/ga;)V

    .line 72
    .line 73
    .line 74
    iget-object p0, v0, Liw/mb;->a:Ljava/lang/Object;

    .line 75
    .line 76
    monitor-enter p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 77
    :try_start_1
    iget-boolean v1, v0, Liw/mb;->c:Z

    .line 78
    .line 79
    if-nez v1, :cond_0

    .line 80
    .line 81
    monitor-exit p0

    .line 82
    return-void

    .line 83
    :catchall_0
    move-exception v0

    .line 84
    goto :goto_0

    .line 85
    :cond_0
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 86
    :try_start_2
    iget-object p0, v0, Liw/mb;->b:Liw/m3;

    .line 87
    .line 88
    invoke-virtual {p0, v0}, Liw/m3;->c(Liw/b2;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 89
    .line 90
    .line 91
    return-void

    .line 92
    :goto_0
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 93
    :try_start_4
    throw v0

    .line 94
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 95
    .line 96
    invoke-direct {p0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    throw p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 100
    :catch_0
    return-void
.end method

.method public static put(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .line 1
    :try_start_0
    invoke-static {}, Liw/e;->d()Liw/e;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, v0, Liw/e;->c:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Liw/h0;

    .line 8
    .line 9
    const-string v2, "j"

    .line 10
    .line 11
    iget-object v1, v1, Liw/h0;->a:Ljava/util/HashMap;

    .line 12
    .line 13
    invoke-virtual {v1, v2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    new-instance p1, Liw/t6;

    .line 21
    .line 22
    sget-object v1, Liw/p0;->c:Liw/p0;

    .line 23
    .line 24
    invoke-direct {p1, p0, v1}, Liw/t6;-><init>(Landroid/content/Context;Liw/p0;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0}, Liw/e;->c()Liw/r1;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    const-wide/16 v0, 0x0

    .line 32
    .line 33
    iput-wide v0, p0, Liw/r1;->d:J

    .line 34
    .line 35
    iget-object v0, p1, Liw/q0;->h:Liw/d3;

    .line 36
    .line 37
    new-instance v1, Liw/f6;

    .line 38
    .line 39
    iget-object p1, p1, Liw/t6;->k:Liw/a0;

    .line 40
    .line 41
    invoke-direct {v1, p1, v0, p0}, Liw/f6;-><init>(Liw/a0;Liw/d3;Liw/r1;)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0, v1}, Liw/d3;->a(Liw/f6;)Liw/f6;

    .line 45
    .line 46
    .line 47
    sget-object p0, Liw/a0;->e:Liw/a0;

    .line 48
    .line 49
    new-instance p1, Liw/c2;

    .line 50
    .line 51
    invoke-direct {p1}, Liw/c2;-><init>()V

    .line 52
    .line 53
    .line 54
    new-instance v0, Liw/c4;

    .line 55
    .line 56
    invoke-direct {v0, v1, p1, p0}, Liw/c4;-><init>(Liw/f6;Liw/c2;Liw/q1;)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {v1, v0}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->m0(Liw/p1;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 60
    .line 61
    .line 62
    :catch_0
    return-void
.end method

.method public static save(Landroid/content/Context;Liw/e0;)V
    .locals 12

    .line 1
    invoke-interface {p1}, Liw/e0;->d()Landroid/net/Uri;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const-string v1, "/iron/watch/events"

    .line 10
    .line 11
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    const/4 v2, 0x0

    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    const-string v0, "inbox"

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    const-string v1, "/iron/watch/hello"

    .line 22
    .line 23
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    if-eqz v1, :cond_1

    .line 28
    .line 29
    const-string v0, "hello"

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_1
    const-string v1, "/iron/watch/timer"

    .line 33
    .line 34
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    if-eqz v0, :cond_2

    .line 39
    .line 40
    const-string v0, "timer"

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_2
    move-object v0, v2

    .line 44
    :goto_0
    if-nez v0, :cond_3

    .line 45
    .line 46
    goto/16 :goto_6

    .line 47
    .line 48
    :cond_3
    new-instance v1, Liw/u1;

    .line 49
    .line 50
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 51
    .line 52
    .line 53
    invoke-interface {p1}, Liw/e0;->d()Landroid/net/Uri;

    .line 54
    .line 55
    .line 56
    invoke-interface {p1}, Liw/m0;->b()Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    check-cast p1, Liw/e0;

    .line 61
    .line 62
    invoke-interface {p1}, Liw/e0;->e()[B

    .line 63
    .line 64
    .line 65
    move-result-object v3

    .line 66
    const-string v4, " for "

    .line 67
    .line 68
    const-string v5, "Cannot find DataItemAsset referenced in data at "

    .line 69
    .line 70
    if-nez v3, :cond_5

    .line 71
    .line 72
    invoke-interface {p1}, Liw/e0;->c()Ljava/util/Map;

    .line 73
    .line 74
    .line 75
    move-result-object v6

    .line 76
    invoke-interface {v6}, Ljava/util/Map;->isEmpty()Z

    .line 77
    .line 78
    .line 79
    move-result v6

    .line 80
    if-eqz v6, :cond_4

    .line 81
    .line 82
    goto :goto_1

    .line 83
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 84
    .line 85
    const-string p1, "Cannot create DataMapItem from a DataItem  that wasn\'t made with DataMapItem."

    .line 86
    .line 87
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    throw p0

    .line 91
    :cond_5
    :goto_1
    if-nez v3, :cond_6

    .line 92
    .line 93
    new-instance p1, Liw/h0;

    .line 94
    .line 95
    invoke-direct {p1}, Liw/h0;-><init>()V

    .line 96
    .line 97
    .line 98
    goto/16 :goto_4

    .line 99
    .line 100
    :cond_6
    const/4 v6, 0x0

    .line 101
    :try_start_0
    new-instance v7, Ljava/util/ArrayList;

    .line 102
    .line 103
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 104
    .line 105
    .line 106
    invoke-interface {p1}, Liw/e0;->c()Ljava/util/Map;

    .line 107
    .line 108
    .line 109
    move-result-object v8

    .line 110
    invoke-interface {v8}, Ljava/util/Map;->size()I

    .line 111
    .line 112
    .line 113
    move-result v8

    .line 114
    move v9, v6

    .line 115
    :goto_2
    if-ge v9, v8, :cond_8

    .line 116
    .line 117
    invoke-interface {p1}, Liw/e0;->c()Ljava/util/Map;

    .line 118
    .line 119
    .line 120
    move-result-object v10

    .line 121
    invoke-static {v9}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v11

    .line 125
    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object v10

    .line 129
    check-cast v10, Liw/f0;

    .line 130
    .line 131
    if-eqz v10, :cond_7

    .line 132
    .line 133
    invoke-interface {v10}, Liw/f0;->getId()Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object v10

    .line 137
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 138
    .line 139
    .line 140
    new-instance v11, Lcom/google/android/gms/wearable/Asset;

    .line 141
    .line 142
    invoke-direct {v11, v2, v10, v2, v2}, Lcom/google/android/gms/wearable/Asset;-><init>([BLjava/lang/String;Landroid/os/ParcelFileDescriptor;Landroid/net/Uri;)V

    .line 143
    .line 144
    .line 145
    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 146
    .line 147
    .line 148
    add-int/lit8 v9, v9, 0x1

    .line 149
    .line 150
    goto :goto_2

    .line 151
    :catch_0
    move-exception p0

    .line 152
    goto/16 :goto_7

    .line 153
    .line 154
    :cond_7
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 155
    .line 156
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object v0

    .line 160
    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object v1

    .line 164
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 165
    .line 166
    .line 167
    move-result v1

    .line 168
    add-int/lit8 v1, v1, 0x35

    .line 169
    .line 170
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 171
    .line 172
    .line 173
    move-result v2

    .line 174
    add-int/2addr v1, v2

    .line 175
    new-instance v2, Ljava/lang/StringBuilder;

    .line 176
    .line 177
    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 178
    .line 179
    .line 180
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 181
    .line 182
    .line 183
    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 184
    .line 185
    .line 186
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 187
    .line 188
    .line 189
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 190
    .line 191
    .line 192
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 193
    .line 194
    .line 195
    move-result-object v0

    .line 196
    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 197
    .line 198
    .line 199
    throw p0

    .line 200
    :cond_8
    sget-object v4, Liw/e6;->a:Liw/e6;

    .line 201
    .line 202
    sget v4, Liw/m5;->a:I

    .line 203
    .line 204
    sget-object v4, Liw/e6;->a:Liw/e6;

    .line 205
    .line 206
    invoke-static {v3, v4}, Liw/r4;->n([BLiw/e6;)Liw/r4;

    .line 207
    .line 208
    .line 209
    move-result-object v4

    .line 210
    new-instance v5, Liw/h0;

    .line 211
    .line 212
    invoke-direct {v5}, Liw/h0;-><init>()V

    .line 213
    .line 214
    .line 215
    invoke-virtual {v4}, Liw/r4;->m()Liw/r6;

    .line 216
    .line 217
    .line 218
    move-result-object v4

    .line 219
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 220
    .line 221
    .line 222
    move-result-object v4

    .line 223
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 224
    .line 225
    .line 226
    move-result v8

    .line 227
    if-eqz v8, :cond_9

    .line 228
    .line 229
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 230
    .line 231
    .line 232
    move-result-object v8

    .line 233
    check-cast v8, Liw/p4;

    .line 234
    .line 235
    invoke-virtual {v8}, Liw/p4;->m()Ljava/lang/String;

    .line 236
    .line 237
    .line 238
    move-result-object v9

    .line 239
    invoke-virtual {v8}, Liw/p4;->n()Liw/o4;

    .line 240
    .line 241
    .line 242
    move-result-object v8

    .line 243
    invoke-static {v7, v5, v9, v8}, Liw/z0;->d0(Ljava/util/ArrayList;Liw/h0;Ljava/lang/String;Liw/o4;)V
    :try_end_0
    .catch Liw/w6; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 244
    .line 245
    .line 246
    goto :goto_3

    .line 247
    :cond_9
    move-object p1, v5

    .line 248
    :goto_4
    iput-object p1, v1, Liw/u1;->a:Ljava/lang/Object;

    .line 249
    .line 250
    iget-object p1, v1, Liw/u1;->a:Ljava/lang/Object;

    .line 251
    .line 252
    check-cast p1, Liw/h0;

    .line 253
    .line 254
    const-string v1, "j"

    .line 255
    .line 256
    iget-object p1, p1, Liw/h0;->a:Ljava/util/HashMap;

    .line 257
    .line 258
    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 259
    .line 260
    .line 261
    move-result-object p1

    .line 262
    if-nez p1, :cond_a

    .line 263
    .line 264
    goto :goto_5

    .line 265
    :cond_a
    :try_start_1
    check-cast p1, Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/ClassCastException; {:try_start_1 .. :try_end_1} :catch_1

    .line 266
    .line 267
    move-object v2, p1

    .line 268
    goto :goto_5

    .line 269
    :catch_1
    move-exception v1

    .line 270
    new-instance v3, Ljava/lang/StringBuilder;

    .line 271
    .line 272
    const-string v4, "Key j expected String but value was a "

    .line 273
    .line 274
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 275
    .line 276
    .line 277
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 278
    .line 279
    .line 280
    move-result-object p1

    .line 281
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 282
    .line 283
    .line 284
    move-result-object p1

    .line 285
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 286
    .line 287
    .line 288
    const-string p1, ".  The default value <null> was returned."

    .line 289
    .line 290
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 291
    .line 292
    .line 293
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 294
    .line 295
    .line 296
    move-result-object p1

    .line 297
    const-string v3, "DataMap"

    .line 298
    .line 299
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    .line 301
    .line 302
    const-string p1, "Attempt to cast generated internal exception:"

    .line 303
    .line 304
    invoke-static {v3, p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 305
    .line 306
    .line 307
    :goto_5
    if-eqz v2, :cond_b

    .line 308
    .line 309
    invoke-static {p0}, Lcom/iron/tracker/WatchLink;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    .line 310
    .line 311
    .line 312
    move-result-object p0

    .line 313
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 314
    .line 315
    .line 316
    move-result-object p0

    .line 317
    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 318
    .line 319
    .line 320
    move-result-object p0

    .line 321
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 322
    .line 323
    .line 324
    :cond_b
    :goto_6
    return-void

    .line 325
    :goto_7
    invoke-interface {p1}, Liw/e0;->d()Landroid/net/Uri;

    .line 326
    .line 327
    .line 328
    move-result-object v0

    .line 329
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 330
    .line 331
    .line 332
    move-result-object v0

    .line 333
    invoke-static {v3, v6}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 334
    .line 335
    .line 336
    move-result-object v1

    .line 337
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 338
    .line 339
    .line 340
    move-result v2

    .line 341
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 342
    .line 343
    .line 344
    move-result-object v3

    .line 345
    add-int/lit8 v2, v2, 0x32

    .line 346
    .line 347
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 348
    .line 349
    .line 350
    move-result v3

    .line 351
    new-instance v4, Ljava/lang/StringBuilder;

    .line 352
    .line 353
    add-int/2addr v2, v3

    .line 354
    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 355
    .line 356
    .line 357
    const-string v2, "Unable to parse datamap from dataItem. uri="

    .line 358
    .line 359
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 360
    .line 361
    .line 362
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 363
    .line 364
    .line 365
    const-string v0, ", data="

    .line 366
    .line 367
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 368
    .line 369
    .line 370
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 371
    .line 372
    .line 373
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 374
    .line 375
    .line 376
    move-result-object v0

    .line 377
    const-string v1, "DataItem"

    .line 378
    .line 379
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    .line 381
    .line 382
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 383
    .line 384
    invoke-interface {p1}, Liw/e0;->d()Landroid/net/Uri;

    .line 385
    .line 386
    .line 387
    move-result-object p1

    .line 388
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 389
    .line 390
    .line 391
    move-result-object p1

    .line 392
    const-string v1, "Unable to parse datamap from dataItem.  uri="

    .line 393
    .line 394
    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 395
    .line 396
    .line 397
    move-result-object p1

    .line 398
    invoke-direct {v0, p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 399
    .line 400
    .line 401
    throw v0
.end method

.method public static saved(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1
    invoke-static {p0}, Lcom/iron/tracker/WatchLink;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const/4 v0, 0x0

    .line 6
    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0
.end method
