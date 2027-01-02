.class public final Liw/qa;
.super Lcom/google/android/gms/common/internal/a;
.source "r8-map-id-9da5b8f575d5afd6f1f6ea3a4cf2b9a0433c0eebdea90880d5238375d013297a"


# instance fields
.field public final A:Liw/q;

.field public final B:Liw/q;

.field public final C:Liw/q;

.field public final D:Liw/q;

.field public final E:Liw/q;

.field public final F:Liw/q;

.field public final G:Liw/q;

.field public final H:Liw/q;

.field public final I:Liw/q;

.field public final J:Liw/ra;

.field public final K:Liw/c5;

.field public final y:Ljava/util/concurrent/ExecutorService;

.field public final z:Liw/q;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Liw/z2;Liw/z2;Liw/x;)V
    .locals 10

    .line 1
    new-instance v0, Liw/za;

    .line 2
    .line 3
    invoke-direct {v0}, Liw/za;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newCachedThreadPool(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-static {v0}, Ljava/util/concurrent/Executors;->unconfigurableExecutorService(Ljava/util/concurrent/ExecutorService;)Ljava/util/concurrent/ExecutorService;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-static {p1}, Liw/ra;->a(Landroid/content/Context;)Liw/ra;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    const/16 v5, 0xe

    .line 19
    .line 20
    const/4 v9, 0x0

    .line 21
    move-object v2, p0

    .line 22
    move-object v3, p1

    .line 23
    move-object v4, p2

    .line 24
    move-object v7, p3

    .line 25
    move-object v8, p4

    .line 26
    move-object v6, p5

    .line 27
    invoke-direct/range {v2 .. v9}, Lcom/google/android/gms/common/internal/a;-><init>(Landroid/content/Context;Landroid/os/Looper;ILiw/x;Liw/t0;Liw/u0;I)V

    .line 28
    .line 29
    .line 30
    new-instance p0, Liw/q;

    .line 31
    .line 32
    invoke-direct {p0}, Liw/q;-><init>()V

    .line 33
    .line 34
    .line 35
    iput-object p0, v2, Liw/qa;->z:Liw/q;

    .line 36
    .line 37
    new-instance p0, Liw/q;

    .line 38
    .line 39
    invoke-direct {p0}, Liw/q;-><init>()V

    .line 40
    .line 41
    .line 42
    iput-object p0, v2, Liw/qa;->A:Liw/q;

    .line 43
    .line 44
    new-instance p0, Liw/q;

    .line 45
    .line 46
    invoke-direct {p0}, Liw/q;-><init>()V

    .line 47
    .line 48
    .line 49
    iput-object p0, v2, Liw/qa;->B:Liw/q;

    .line 50
    .line 51
    new-instance p0, Liw/q;

    .line 52
    .line 53
    invoke-direct {p0}, Liw/q;-><init>()V

    .line 54
    .line 55
    .line 56
    iput-object p0, v2, Liw/qa;->C:Liw/q;

    .line 57
    .line 58
    new-instance p0, Liw/q;

    .line 59
    .line 60
    invoke-direct {p0}, Liw/q;-><init>()V

    .line 61
    .line 62
    .line 63
    iput-object p0, v2, Liw/qa;->D:Liw/q;

    .line 64
    .line 65
    new-instance p0, Liw/q;

    .line 66
    .line 67
    invoke-direct {p0}, Liw/q;-><init>()V

    .line 68
    .line 69
    .line 70
    iput-object p0, v2, Liw/qa;->E:Liw/q;

    .line 71
    .line 72
    new-instance p0, Liw/q;

    .line 73
    .line 74
    invoke-direct {p0}, Liw/q;-><init>()V

    .line 75
    .line 76
    .line 77
    iput-object p0, v2, Liw/qa;->F:Liw/q;

    .line 78
    .line 79
    new-instance p0, Liw/q;

    .line 80
    .line 81
    invoke-direct {p0}, Liw/q;-><init>()V

    .line 82
    .line 83
    .line 84
    iput-object p0, v2, Liw/qa;->G:Liw/q;

    .line 85
    .line 86
    new-instance p0, Liw/q;

    .line 87
    .line 88
    invoke-direct {p0}, Liw/q;-><init>()V

    .line 89
    .line 90
    .line 91
    iput-object p0, v2, Liw/qa;->H:Liw/q;

    .line 92
    .line 93
    new-instance p0, Liw/q;

    .line 94
    .line 95
    invoke-direct {p0}, Liw/q;-><init>()V

    .line 96
    .line 97
    .line 98
    iput-object p0, v2, Liw/qa;->I:Liw/q;

    .line 99
    .line 100
    new-instance p0, Ljava/util/HashMap;

    .line 101
    .line 102
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 103
    .line 104
    .line 105
    new-instance p0, Ljava/util/HashMap;

    .line 106
    .line 107
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 108
    .line 109
    .line 110
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 111
    .line 112
    .line 113
    iput-object v0, v2, Liw/qa;->y:Ljava/util/concurrent/ExecutorService;

    .line 114
    .line 115
    iput-object v1, v2, Liw/qa;->J:Liw/ra;

    .line 116
    .line 117
    new-instance p0, Liw/u1;

    .line 118
    .line 119
    invoke-direct {p0, v3}, Liw/u1;-><init>(Ljava/lang/Object;)V

    .line 120
    .line 121
    .line 122
    new-instance p1, Liw/c5;

    .line 123
    .line 124
    invoke-direct {p1, p0}, Liw/c5;-><init>(Liw/u1;)V

    .line 125
    .line 126
    .line 127
    iput-object p1, v2, Liw/qa;->K:Liw/c5;

    .line 128
    .line 129
    return-void
.end method


# virtual methods
.method public final e(Liw/p;)V
    .locals 11

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/common/internal/a;->e:Liw/f5;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/google/android/gms/common/internal/a;->v:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/google/android/gms/common/internal/a;->c:Landroid/content/Context;

    .line 6
    .line 7
    const-string v3, "com.google.android.wearable.app.cn"

    .line 8
    .line 9
    const-string v4, "The Wear OS app is out of date. Requires API version 8600000 but found "

    .line 10
    .line 11
    invoke-virtual {p0}, Liw/qa;->m()Z

    .line 12
    .line 13
    .line 14
    move-result v5

    .line 15
    if-nez v5, :cond_2

    .line 16
    .line 17
    const/4 v5, 0x3

    .line 18
    :try_start_0
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 19
    .line 20
    .line 21
    move-result-object v6

    .line 22
    const/16 v7, 0x80

    .line 23
    .line 24
    invoke-virtual {v6, v3, v7}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    .line 25
    .line 26
    .line 27
    move-result-object v6

    .line 28
    iget-object v6, v6, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    .line 29
    .line 30
    const/4 v7, 0x0

    .line 31
    if-eqz v6, :cond_0

    .line 32
    .line 33
    const-string v8, "com.google.android.wearable.api.version"

    .line 34
    .line 35
    invoke-virtual {v6, v8, v7}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    .line 36
    .line 37
    .line 38
    move-result v6

    .line 39
    goto :goto_0

    .line 40
    :cond_0
    move v6, v7

    .line 41
    :goto_0
    const v8, 0x8339c0

    .line 42
    .line 43
    .line 44
    if-ge v6, v8, :cond_2

    .line 45
    .line 46
    const-string v8, "WearableClient"

    .line 47
    .line 48
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v9

    .line 52
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    .line 53
    .line 54
    .line 55
    move-result v9

    .line 56
    add-int/lit8 v9, v9, 0x47

    .line 57
    .line 58
    new-instance v10, Ljava/lang/StringBuilder;

    .line 59
    .line 60
    invoke-direct {v10, v9}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v4

    .line 73
    invoke-static {v8, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    .line 75
    .line 76
    new-instance v4, Landroid/content/Intent;

    .line 77
    .line 78
    const-string v6, "com.google.android.wearable.app.cn.UPDATE_ANDROID_WEAR"

    .line 79
    .line 80
    invoke-direct {v4, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v4, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 84
    .line 85
    .line 86
    move-result-object v4

    .line 87
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 88
    .line 89
    .line 90
    move-result-object v6

    .line 91
    const/high16 v8, 0x10000

    .line 92
    .line 93
    invoke-virtual {v6, v4, v8}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    .line 94
    .line 95
    .line 96
    move-result-object v6

    .line 97
    if-eqz v6, :cond_1

    .line 98
    .line 99
    goto :goto_1

    .line 100
    :cond_1
    const-string v4, "market://details"

    .line 101
    .line 102
    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 103
    .line 104
    .line 105
    move-result-object v4

    .line 106
    invoke-virtual {v4}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    .line 107
    .line 108
    .line 109
    move-result-object v4

    .line 110
    const-string v6, "id"

    .line 111
    .line 112
    invoke-virtual {v4, v6, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 113
    .line 114
    .line 115
    move-result-object v3

    .line 116
    invoke-virtual {v3}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 117
    .line 118
    .line 119
    move-result-object v3

    .line 120
    new-instance v4, Landroid/content/Intent;

    .line 121
    .line 122
    const-string v6, "android.intent.action.VIEW"

    .line 123
    .line 124
    invoke-direct {v4, v6, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 125
    .line 126
    .line 127
    :goto_1
    sget v3, Liw/ta;->a:I

    .line 128
    .line 129
    invoke-static {v2, v7, v4, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 130
    .line 131
    .line 132
    move-result-object v2

    .line 133
    move-object v3, p1

    .line 134
    check-cast v3, Liw/c3;

    .line 135
    .line 136
    iput-object v3, p0, Lcom/google/android/gms/common/internal/a;->i:Liw/p;

    .line 137
    .line 138
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    .line 139
    .line 140
    .line 141
    move-result v3

    .line 142
    const/4 v4, 0x6

    .line 143
    invoke-virtual {v0, v5, v3, v4, v2}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    .line 144
    .line 145
    .line 146
    move-result-object v2

    .line 147
    invoke-virtual {v0, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 148
    .line 149
    .line 150
    return-void

    .line 151
    :catch_0
    check-cast p1, Liw/c3;

    .line 152
    .line 153
    iput-object p1, p0, Lcom/google/android/gms/common/internal/a;->i:Liw/p;

    .line 154
    .line 155
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    .line 156
    .line 157
    .line 158
    move-result p0

    .line 159
    const/16 p1, 0x10

    .line 160
    .line 161
    const/4 v1, 0x0

    .line 162
    invoke-virtual {v0, v5, p0, p1, v1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    .line 163
    .line 164
    .line 165
    move-result-object p0

    .line 166
    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 167
    .line 168
    .line 169
    return-void

    .line 170
    :cond_2
    invoke-super {p0, p1}, Lcom/google/android/gms/common/internal/a;->e(Liw/p;)V

    .line 171
    .line 172
    .line 173
    return-void
.end method

.method public final m()Z
    .locals 0

    .line 1
    iget-object p0, p0, Liw/qa;->J:Liw/ra;

    .line 2
    .line 3
    invoke-virtual {p0}, Liw/ra;->b()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    return p0

    .line 11
    :cond_0
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public final n()I
    .locals 0

    .line 1
    const p0, 0x8339c0

    .line 2
    .line 3
    .line 4
    return p0
.end method

.method public final o(Landroid/os/IBinder;)Landroid/os/IInterface;
    .locals 2

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    return-object p0

    .line 5
    :cond_0
    const-string p0, "com.google.android.gms.wearable.internal.IWearableService"

    .line 6
    .line 7
    invoke-interface {p1, p0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    instance-of v1, v0, Liw/o9;

    .line 12
    .line 13
    if-eqz v1, :cond_1

    .line 14
    .line 15
    check-cast v0, Liw/o9;

    .line 16
    .line 17
    return-object v0

    .line 18
    :cond_1
    new-instance v0, Liw/o9;

    .line 19
    .line 20
    const/4 v1, 0x1

    .line 21
    invoke-direct {v0, p1, p0, v1}, Liw/s2;-><init>(Landroid/os/IBinder;Ljava/lang/String;I)V

    .line 22
    .line 23
    .line 24
    return-object v0
.end method

.method public final p()[Liw/l0;
    .locals 0

    .line 1
    sget-object p0, Liw/z0;->j:[Liw/l0;

    .line 2
    .line 3
    return-object p0
.end method

.method public final s()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "com.google.android.gms.wearable.internal.IWearableService"

    .line 2
    .line 3
    return-object p0
.end method

.method public final t()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "com.google.android.gms.wearable.BIND"

    .line 2
    .line 3
    return-object p0
.end method

.method public final u()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/qa;->J:Liw/ra;

    .line 2
    .line 3
    invoke-virtual {p0}, Liw/ra;->b()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    const-string p0, "com.google.android.wearable.app.cn"

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_0
    const-string p0, "com.google.android.gms"

    .line 13
    .line 14
    return-object p0
.end method

.method public final w(ILandroid/os/IBinder;Landroid/os/Bundle;I)V
    .locals 3

    .line 1
    const/4 v0, 0x2

    .line 2
    const-string v1, "WearableClient"

    .line 3
    .line 4
    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    new-instance v2, Ljava/lang/StringBuilder;

    .line 19
    .line 20
    add-int/lit8 v0, v0, 0x1e

    .line 21
    .line 22
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 23
    .line 24
    .line 25
    const-string v0, "onPostInitHandler: statusCode "

    .line 26
    .line 27
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    .line 39
    .line 40
    :cond_0
    if-nez p1, :cond_1

    .line 41
    .line 42
    iget-object p1, p0, Liw/qa;->z:Liw/q;

    .line 43
    .line 44
    invoke-virtual {p1, p2}, Liw/q;->c(Landroid/os/IBinder;)V

    .line 45
    .line 46
    .line 47
    iget-object p1, p0, Liw/qa;->A:Liw/q;

    .line 48
    .line 49
    invoke-virtual {p1, p2}, Liw/q;->c(Landroid/os/IBinder;)V

    .line 50
    .line 51
    .line 52
    iget-object p1, p0, Liw/qa;->B:Liw/q;

    .line 53
    .line 54
    invoke-virtual {p1, p2}, Liw/q;->c(Landroid/os/IBinder;)V

    .line 55
    .line 56
    .line 57
    iget-object p1, p0, Liw/qa;->D:Liw/q;

    .line 58
    .line 59
    invoke-virtual {p1, p2}, Liw/q;->c(Landroid/os/IBinder;)V

    .line 60
    .line 61
    .line 62
    iget-object p1, p0, Liw/qa;->E:Liw/q;

    .line 63
    .line 64
    invoke-virtual {p1, p2}, Liw/q;->c(Landroid/os/IBinder;)V

    .line 65
    .line 66
    .line 67
    iget-object p1, p0, Liw/qa;->F:Liw/q;

    .line 68
    .line 69
    invoke-virtual {p1, p2}, Liw/q;->c(Landroid/os/IBinder;)V

    .line 70
    .line 71
    .line 72
    iget-object p1, p0, Liw/qa;->G:Liw/q;

    .line 73
    .line 74
    invoke-virtual {p1, p2}, Liw/q;->c(Landroid/os/IBinder;)V

    .line 75
    .line 76
    .line 77
    iget-object p1, p0, Liw/qa;->H:Liw/q;

    .line 78
    .line 79
    invoke-virtual {p1, p2}, Liw/q;->c(Landroid/os/IBinder;)V

    .line 80
    .line 81
    .line 82
    iget-object p1, p0, Liw/qa;->I:Liw/q;

    .line 83
    .line 84
    invoke-virtual {p1, p2}, Liw/q;->c(Landroid/os/IBinder;)V

    .line 85
    .line 86
    .line 87
    iget-object p1, p0, Liw/qa;->C:Liw/q;

    .line 88
    .line 89
    invoke-virtual {p1, p2}, Liw/q;->c(Landroid/os/IBinder;)V

    .line 90
    .line 91
    .line 92
    const/4 p1, 0x0

    .line 93
    :cond_1
    invoke-super {p0, p1, p2, p3, p4}, Lcom/google/android/gms/common/internal/a;->w(ILandroid/os/IBinder;Landroid/os/Bundle;I)V

    .line 94
    .line 95
    .line 96
    return-void
.end method
