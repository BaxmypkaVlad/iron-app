.class public Lcom/iron/tracker/WatchLink;
.super Ljava/lang/Object;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"


# static fields
.field static final EVENTS:Ljava/lang/String; = "/iron/watch/events"

.field static final HELLO:Ljava/lang/String; = "/iron/watch/hello"

.field static final STATE:Ljava/lang/String; = "/iron/state"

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
    move-result v0

    .line 27
    if-eqz v0, :cond_1

    .line 28
    .line 29
    const-string v0, "hello"

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_1
    move-object v0, v2

    .line 33
    :goto_0
    if-nez v0, :cond_2

    .line 34
    .line 35
    goto/16 :goto_6

    .line 36
    .line 37
    :cond_2
    new-instance v1, Liw/u1;

    .line 38
    .line 39
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 40
    .line 41
    .line 42
    invoke-interface {p1}, Liw/e0;->d()Landroid/net/Uri;

    .line 43
    .line 44
    .line 45
    invoke-interface {p1}, Liw/m0;->b()Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    check-cast p1, Liw/e0;

    .line 50
    .line 51
    invoke-interface {p1}, Liw/e0;->e()[B

    .line 52
    .line 53
    .line 54
    move-result-object v3

    .line 55
    const-string v4, " for "

    .line 56
    .line 57
    const-string v5, "Cannot find DataItemAsset referenced in data at "

    .line 58
    .line 59
    if-nez v3, :cond_4

    .line 60
    .line 61
    invoke-interface {p1}, Liw/e0;->c()Ljava/util/Map;

    .line 62
    .line 63
    .line 64
    move-result-object v6

    .line 65
    invoke-interface {v6}, Ljava/util/Map;->isEmpty()Z

    .line 66
    .line 67
    .line 68
    move-result v6

    .line 69
    if-eqz v6, :cond_3

    .line 70
    .line 71
    goto :goto_1

    .line 72
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 73
    .line 74
    const-string p1, "Cannot create DataMapItem from a DataItem  that wasn\'t made with DataMapItem."

    .line 75
    .line 76
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    throw p0

    .line 80
    :cond_4
    :goto_1
    if-nez v3, :cond_5

    .line 81
    .line 82
    new-instance p1, Liw/h0;

    .line 83
    .line 84
    invoke-direct {p1}, Liw/h0;-><init>()V

    .line 85
    .line 86
    .line 87
    goto/16 :goto_4

    .line 88
    .line 89
    :cond_5
    const/4 v6, 0x0

    .line 90
    :try_start_0
    new-instance v7, Ljava/util/ArrayList;

    .line 91
    .line 92
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 93
    .line 94
    .line 95
    invoke-interface {p1}, Liw/e0;->c()Ljava/util/Map;

    .line 96
    .line 97
    .line 98
    move-result-object v8

    .line 99
    invoke-interface {v8}, Ljava/util/Map;->size()I

    .line 100
    .line 101
    .line 102
    move-result v8

    .line 103
    move v9, v6

    .line 104
    :goto_2
    if-ge v9, v8, :cond_7

    .line 105
    .line 106
    invoke-interface {p1}, Liw/e0;->c()Ljava/util/Map;

    .line 107
    .line 108
    .line 109
    move-result-object v10

    .line 110
    invoke-static {v9}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object v11

    .line 114
    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object v10

    .line 118
    check-cast v10, Liw/f0;

    .line 119
    .line 120
    if-eqz v10, :cond_6

    .line 121
    .line 122
    invoke-interface {v10}, Liw/f0;->getId()Ljava/lang/String;

    .line 123
    .line 124
    .line 125
    move-result-object v10

    .line 126
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 127
    .line 128
    .line 129
    new-instance v11, Lcom/google/android/gms/wearable/Asset;

    .line 130
    .line 131
    invoke-direct {v11, v2, v10, v2, v2}, Lcom/google/android/gms/wearable/Asset;-><init>([BLjava/lang/String;Landroid/os/ParcelFileDescriptor;Landroid/net/Uri;)V

    .line 132
    .line 133
    .line 134
    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 135
    .line 136
    .line 137
    add-int/lit8 v9, v9, 0x1

    .line 138
    .line 139
    goto :goto_2

    .line 140
    :catch_0
    move-exception p0

    .line 141
    goto/16 :goto_7

    .line 142
    .line 143
    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 144
    .line 145
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object v0

    .line 149
    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object v1

    .line 153
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 154
    .line 155
    .line 156
    move-result v1

    .line 157
    add-int/lit8 v1, v1, 0x35

    .line 158
    .line 159
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 160
    .line 161
    .line 162
    move-result v2

    .line 163
    add-int/2addr v1, v2

    .line 164
    new-instance v2, Ljava/lang/StringBuilder;

    .line 165
    .line 166
    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 167
    .line 168
    .line 169
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    .line 171
    .line 172
    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 173
    .line 174
    .line 175
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    .line 177
    .line 178
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 179
    .line 180
    .line 181
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object v0

    .line 185
    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 186
    .line 187
    .line 188
    throw p0

    .line 189
    :cond_7
    sget-object v4, Liw/e6;->a:Liw/e6;

    .line 190
    .line 191
    sget v4, Liw/m5;->a:I

    .line 192
    .line 193
    sget-object v4, Liw/e6;->a:Liw/e6;

    .line 194
    .line 195
    invoke-static {v3, v4}, Liw/r4;->n([BLiw/e6;)Liw/r4;

    .line 196
    .line 197
    .line 198
    move-result-object v4

    .line 199
    new-instance v5, Liw/h0;

    .line 200
    .line 201
    invoke-direct {v5}, Liw/h0;-><init>()V

    .line 202
    .line 203
    .line 204
    invoke-virtual {v4}, Liw/r4;->m()Liw/r6;

    .line 205
    .line 206
    .line 207
    move-result-object v4

    .line 208
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 209
    .line 210
    .line 211
    move-result-object v4

    .line 212
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 213
    .line 214
    .line 215
    move-result v8

    .line 216
    if-eqz v8, :cond_8

    .line 217
    .line 218
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 219
    .line 220
    .line 221
    move-result-object v8

    .line 222
    check-cast v8, Liw/p4;

    .line 223
    .line 224
    invoke-virtual {v8}, Liw/p4;->m()Ljava/lang/String;

    .line 225
    .line 226
    .line 227
    move-result-object v9

    .line 228
    invoke-virtual {v8}, Liw/p4;->n()Liw/o4;

    .line 229
    .line 230
    .line 231
    move-result-object v8

    .line 232
    invoke-static {v7, v5, v9, v8}, Liw/z0;->d0(Ljava/util/ArrayList;Liw/h0;Ljava/lang/String;Liw/o4;)V
    :try_end_0
    .catch Liw/w6; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 233
    .line 234
    .line 235
    goto :goto_3

    .line 236
    :cond_8
    move-object p1, v5

    .line 237
    :goto_4
    iput-object p1, v1, Liw/u1;->a:Ljava/lang/Object;

    .line 238
    .line 239
    iget-object p1, v1, Liw/u1;->a:Ljava/lang/Object;

    .line 240
    .line 241
    check-cast p1, Liw/h0;

    .line 242
    .line 243
    const-string v1, "j"

    .line 244
    .line 245
    iget-object p1, p1, Liw/h0;->a:Ljava/util/HashMap;

    .line 246
    .line 247
    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    .line 249
    .line 250
    move-result-object p1

    .line 251
    if-nez p1, :cond_9

    .line 252
    .line 253
    goto :goto_5

    .line 254
    :cond_9
    :try_start_1
    check-cast p1, Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/ClassCastException; {:try_start_1 .. :try_end_1} :catch_1

    .line 255
    .line 256
    move-object v2, p1

    .line 257
    goto :goto_5

    .line 258
    :catch_1
    move-exception v1

    .line 259
    new-instance v3, Ljava/lang/StringBuilder;

    .line 260
    .line 261
    const-string v4, "Key j expected String but value was a "

    .line 262
    .line 263
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 264
    .line 265
    .line 266
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 267
    .line 268
    .line 269
    move-result-object p1

    .line 270
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 271
    .line 272
    .line 273
    move-result-object p1

    .line 274
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 275
    .line 276
    .line 277
    const-string p1, ".  The default value <null> was returned."

    .line 278
    .line 279
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 280
    .line 281
    .line 282
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 283
    .line 284
    .line 285
    move-result-object p1

    .line 286
    const-string v3, "DataMap"

    .line 287
    .line 288
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    .line 290
    .line 291
    const-string p1, "Attempt to cast generated internal exception:"

    .line 292
    .line 293
    invoke-static {v3, p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 294
    .line 295
    .line 296
    :goto_5
    if-eqz v2, :cond_a

    .line 297
    .line 298
    invoke-static {p0}, Lcom/iron/tracker/WatchLink;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    .line 299
    .line 300
    .line 301
    move-result-object p0

    .line 302
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 303
    .line 304
    .line 305
    move-result-object p0

    .line 306
    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 307
    .line 308
    .line 309
    move-result-object p0

    .line 310
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 311
    .line 312
    .line 313
    :cond_a
    :goto_6
    return-void

    .line 314
    :goto_7
    invoke-interface {p1}, Liw/e0;->d()Landroid/net/Uri;

    .line 315
    .line 316
    .line 317
    move-result-object v0

    .line 318
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 319
    .line 320
    .line 321
    move-result-object v0

    .line 322
    invoke-static {v3, v6}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 323
    .line 324
    .line 325
    move-result-object v1

    .line 326
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 327
    .line 328
    .line 329
    move-result v2

    .line 330
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 331
    .line 332
    .line 333
    move-result-object v3

    .line 334
    add-int/lit8 v2, v2, 0x32

    .line 335
    .line 336
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 337
    .line 338
    .line 339
    move-result v3

    .line 340
    new-instance v4, Ljava/lang/StringBuilder;

    .line 341
    .line 342
    add-int/2addr v2, v3

    .line 343
    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 344
    .line 345
    .line 346
    const-string v2, "Unable to parse datamap from dataItem. uri="

    .line 347
    .line 348
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 349
    .line 350
    .line 351
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 352
    .line 353
    .line 354
    const-string v0, ", data="

    .line 355
    .line 356
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 357
    .line 358
    .line 359
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 360
    .line 361
    .line 362
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 363
    .line 364
    .line 365
    move-result-object v0

    .line 366
    const-string v1, "DataItem"

    .line 367
    .line 368
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    .line 370
    .line 371
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 372
    .line 373
    invoke-interface {p1}, Liw/e0;->d()Landroid/net/Uri;

    .line 374
    .line 375
    .line 376
    move-result-object p1

    .line 377
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 378
    .line 379
    .line 380
    move-result-object p1

    .line 381
    const-string v1, "Unable to parse datamap from dataItem.  uri="

    .line 382
    .line 383
    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 384
    .line 385
    .line 386
    move-result-object p1

    .line 387
    invoke-direct {v0, p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 388
    .line 389
    .line 390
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
