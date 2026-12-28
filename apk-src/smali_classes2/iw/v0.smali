.class public final Liw/v0;
.super Ljava/lang/Object;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"

# interfaces
.implements Landroid/os/Handler$Callback;


# static fields
.field public static final o:Lcom/google/android/gms/common/api/Status;

.field public static final p:Lcom/google/android/gms/common/api/Status;

.field public static final q:Ljava/lang/Object;

.field public static r:Liw/v0;


# instance fields
.field public a:J

.field public b:Z

.field public c:Liw/e2;

.field public d:Liw/z3;

.field public final e:Landroid/content/Context;

.field public final f:Liw/r0;

.field public final g:Liw/e;

.field public final h:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final i:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final j:Ljava/util/concurrent/ConcurrentHashMap;

.field public final k:Liw/n;

.field public final l:Liw/n;

.field public final m:Liw/g4;

.field public volatile n:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    const-string v2, "Sign-out occurred while this API call was in progress."

    .line 5
    .line 6
    const/4 v3, 0x0

    .line 7
    invoke-direct {v0, v1, v2, v3, v3}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Liw/y;)V

    .line 8
    .line 9
    .line 10
    sput-object v0, Liw/v0;->o:Lcom/google/android/gms/common/api/Status;

    .line 11
    .line 12
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    .line 13
    .line 14
    const-string v2, "The user must be signed in to make this API call."

    .line 15
    .line 16
    invoke-direct {v0, v1, v2, v3, v3}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Liw/y;)V

    .line 17
    .line 18
    .line 19
    sput-object v0, Liw/v0;->p:Lcom/google/android/gms/common/api/Status;

    .line 20
    .line 21
    new-instance v0, Ljava/lang/Object;

    .line 22
    .line 23
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 24
    .line 25
    .line 26
    sput-object v0, Liw/v0;->q:Ljava/lang/Object;

    .line 27
    .line 28
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;)V
    .locals 6

    .line 1
    sget-object v0, Liw/r0;->c:Liw/r0;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const-wide/16 v1, 0x2710

    .line 7
    .line 8
    iput-wide v1, p0, Liw/v0;->a:J

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    iput-boolean v1, p0, Liw/v0;->b:Z

    .line 12
    .line 13
    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    invoke-direct {v2, v3}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 17
    .line 18
    .line 19
    iput-object v2, p0, Liw/v0;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 20
    .line 21
    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 22
    .line 23
    invoke-direct {v2, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 24
    .line 25
    .line 26
    iput-object v2, p0, Liw/v0;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 27
    .line 28
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    .line 29
    .line 30
    const/4 v4, 0x5

    .line 31
    const/high16 v5, 0x3f400000    # 0.75f

    .line 32
    .line 33
    invoke-direct {v2, v4, v5, v3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(IFI)V

    .line 34
    .line 35
    .line 36
    iput-object v2, p0, Liw/v0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 37
    .line 38
    new-instance v2, Liw/n;

    .line 39
    .line 40
    invoke-direct {v2}, Liw/n;-><init>()V

    .line 41
    .line 42
    .line 43
    iput-object v2, p0, Liw/v0;->k:Liw/n;

    .line 44
    .line 45
    new-instance v2, Liw/n;

    .line 46
    .line 47
    invoke-direct {v2}, Liw/n;-><init>()V

    .line 48
    .line 49
    .line 50
    iput-object v2, p0, Liw/v0;->l:Liw/n;

    .line 51
    .line 52
    iput-boolean v3, p0, Liw/v0;->n:Z

    .line 53
    .line 54
    iput-object p1, p0, Liw/v0;->e:Landroid/content/Context;

    .line 55
    .line 56
    new-instance v2, Liw/g4;

    .line 57
    .line 58
    invoke-direct {v2, p2, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    .line 59
    .line 60
    .line 61
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 62
    .line 63
    .line 64
    iput-object v2, p0, Liw/v0;->m:Liw/g4;

    .line 65
    .line 66
    iput-object v0, p0, Liw/v0;->f:Liw/r0;

    .line 67
    .line 68
    new-instance p2, Liw/e;

    .line 69
    .line 70
    const/4 v0, 0x7

    .line 71
    invoke-direct {p2, v0}, Liw/e;-><init>(I)V

    .line 72
    .line 73
    .line 74
    iput-object p2, p0, Liw/v0;->g:Liw/e;

    .line 75
    .line 76
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    sget-object p2, Liw/z0;->n:Ljava/lang/Boolean;

    .line 81
    .line 82
    if-nez p2, :cond_0

    .line 83
    .line 84
    const-string p2, "android.hardware.type.automotive"

    .line 85
    .line 86
    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 87
    .line 88
    .line 89
    move-result p1

    .line 90
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 91
    .line 92
    .line 93
    move-result-object p1

    .line 94
    sput-object p1, Liw/z0;->n:Ljava/lang/Boolean;

    .line 95
    .line 96
    :cond_0
    sget-object p1, Liw/z0;->n:Ljava/lang/Boolean;

    .line 97
    .line 98
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 99
    .line 100
    .line 101
    move-result p1

    .line 102
    if-eqz p1, :cond_1

    .line 103
    .line 104
    iput-boolean v1, p0, Liw/v0;->n:Z

    .line 105
    .line 106
    :cond_1
    const/4 p0, 0x6

    .line 107
    invoke-virtual {v2, p0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    invoke-virtual {v2, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 112
    .line 113
    .line 114
    return-void
.end method

.method public static b(Liw/g;Liw/y;)Lcom/google/android/gms/common/api/Status;
    .locals 4

    .line 1
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    .line 2
    .line 3
    iget-object p0, p0, Liw/g;->b:Liw/e;

    .line 4
    .line 5
    iget-object p0, p0, Liw/e;->c:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Ljava/lang/String;

    .line 8
    .line 9
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    new-instance v2, Ljava/lang/StringBuilder;

    .line 14
    .line 15
    const-string v3, "API: "

    .line 16
    .line 17
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string p0, " is not available on this device. Connection failed with: "

    .line 24
    .line 25
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    const/16 v1, 0x11

    .line 36
    .line 37
    iget-object v2, p1, Liw/y;->c:Landroid/app/PendingIntent;

    .line 38
    .line 39
    invoke-direct {v0, v1, p0, v2, p1}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Liw/y;)V

    .line 40
    .line 41
    .line 42
    return-object v0
.end method

.method public static d(Landroid/content/Context;)Liw/v0;
    .locals 5

    .line 1
    sget-object v0, Liw/v0;->q:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Liw/v0;->r:Liw/v0;

    .line 5
    .line 6
    if-nez v1, :cond_1

    .line 7
    .line 8
    sget-object v1, Liw/db;->g:Ljava/lang/Object;

    .line 9
    .line 10
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 11
    :try_start_1
    sget-object v2, Liw/db;->i:Landroid/os/HandlerThread;

    .line 12
    .line 13
    if-eqz v2, :cond_0

    .line 14
    .line 15
    monitor-exit v1

    .line 16
    goto :goto_0

    .line 17
    :catchall_0
    move-exception p0

    .line 18
    goto :goto_1

    .line 19
    :cond_0
    new-instance v2, Landroid/os/HandlerThread;

    .line 20
    .line 21
    const-string v3, "GoogleApiHandler"

    .line 22
    .line 23
    const/16 v4, 0x9

    .line 24
    .line 25
    invoke-direct {v2, v3, v4}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 26
    .line 27
    .line 28
    sput-object v2, Liw/db;->i:Landroid/os/HandlerThread;

    .line 29
    .line 30
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 31
    .line 32
    .line 33
    sget-object v2, Liw/db;->i:Landroid/os/HandlerThread;

    .line 34
    .line 35
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 36
    :goto_0
    :try_start_2
    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    new-instance v2, Liw/v0;

    .line 41
    .line 42
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    sget-object v3, Liw/r0;->b:Ljava/lang/Object;

    .line 47
    .line 48
    invoke-direct {v2, p0, v1}, Liw/v0;-><init>(Landroid/content/Context;Landroid/os/Looper;)V

    .line 49
    .line 50
    .line 51
    sput-object v2, Liw/v0;->r:Liw/v0;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 52
    .line 53
    goto :goto_2

    .line 54
    :catchall_1
    move-exception p0

    .line 55
    goto :goto_3

    .line 56
    :goto_1
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 57
    :try_start_4
    throw p0

    .line 58
    :cond_1
    :goto_2
    sget-object p0, Liw/v0;->r:Liw/v0;

    .line 59
    .line 60
    monitor-exit v0

    .line 61
    return-object p0

    .line 62
    :goto_3
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 63
    throw p0
.end method


# virtual methods
.method public final a(Liw/y;I)Z
    .locals 6

    .line 1
    iget-object v0, p0, Liw/v0;->f:Liw/r0;

    .line 2
    .line 3
    iget-object p0, p0, Liw/v0;->e:Landroid/content/Context;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    const-class v1, Liw/z0;

    .line 9
    .line 10
    monitor-enter v1

    .line 11
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    sget-object v3, Liw/z0;->a:Landroid/content/Context;

    .line 16
    .line 17
    const/4 v4, 0x0

    .line 18
    if-eqz v3, :cond_1

    .line 19
    .line 20
    sget-object v5, Liw/z0;->b:Ljava/lang/Boolean;

    .line 21
    .line 22
    if-eqz v5, :cond_1

    .line 23
    .line 24
    if-eq v3, v2, :cond_0

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    .line 28
    .line 29
    .line 30
    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    monitor-exit v1

    .line 32
    goto :goto_1

    .line 33
    :catchall_0
    move-exception p0

    .line 34
    goto :goto_5

    .line 35
    :cond_1
    :goto_0
    :try_start_1
    sput-object v4, Liw/z0;->b:Ljava/lang/Boolean;

    .line 36
    .line 37
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    invoke-virtual {v3}, Landroid/content/pm/PackageManager;->isInstantApp()Z

    .line 42
    .line 43
    .line 44
    move-result v3

    .line 45
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 46
    .line 47
    .line 48
    move-result-object v5

    .line 49
    sput-object v5, Liw/z0;->b:Ljava/lang/Boolean;

    .line 50
    .line 51
    sput-object v2, Liw/z0;->a:Landroid/content/Context;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 52
    .line 53
    monitor-exit v1

    .line 54
    move v2, v3

    .line 55
    :goto_1
    const/4 v1, 0x0

    .line 56
    if-eqz v2, :cond_2

    .line 57
    .line 58
    goto :goto_4

    .line 59
    :cond_2
    iget v2, p1, Liw/y;->b:I

    .line 60
    .line 61
    const/4 v3, 0x1

    .line 62
    if-eqz v2, :cond_3

    .line 63
    .line 64
    iget-object v5, p1, Liw/y;->c:Landroid/app/PendingIntent;

    .line 65
    .line 66
    if-eqz v5, :cond_3

    .line 67
    .line 68
    move v5, v3

    .line 69
    goto :goto_2

    .line 70
    :cond_3
    move v5, v1

    .line 71
    :goto_2
    if-eqz v5, :cond_4

    .line 72
    .line 73
    iget-object v2, p1, Liw/y;->c:Landroid/app/PendingIntent;

    .line 74
    .line 75
    goto :goto_3

    .line 76
    :cond_4
    invoke-virtual {v0, p0, v2, v4}, Liw/s0;->b(Landroid/content/Context;ILjava/lang/String;)Landroid/app/PendingIntent;

    .line 77
    .line 78
    .line 79
    move-result-object v2

    .line 80
    :goto_3
    if-eqz v2, :cond_5

    .line 81
    .line 82
    iget p1, p1, Liw/y;->b:I

    .line 83
    .line 84
    sget v4, Lcom/google/android/gms/common/api/GoogleApiActivity;->b:I

    .line 85
    .line 86
    const-class v4, Lcom/google/android/gms/common/api/GoogleApiActivity;

    .line 87
    .line 88
    new-instance v5, Landroid/content/Intent;

    .line 89
    .line 90
    invoke-direct {v5, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 91
    .line 92
    .line 93
    const-string v4, "pending_intent"

    .line 94
    .line 95
    invoke-virtual {v5, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 96
    .line 97
    .line 98
    const-string v2, "failing_client_id"

    .line 99
    .line 100
    invoke-virtual {v5, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 101
    .line 102
    .line 103
    const-string p2, "notify_manager"

    .line 104
    .line 105
    invoke-virtual {v5, p2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 106
    .line 107
    .line 108
    sget p2, Liw/b4;->a:I

    .line 109
    .line 110
    const/high16 v2, 0x8000000

    .line 111
    .line 112
    or-int/2addr p2, v2

    .line 113
    invoke-static {p0, v1, v5, p2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 114
    .line 115
    .line 116
    move-result-object p2

    .line 117
    invoke-virtual {v0, p0, p1, p2}, Liw/r0;->g(Landroid/content/Context;ILandroid/app/PendingIntent;)V

    .line 118
    .line 119
    .line 120
    return v3

    .line 121
    :cond_5
    :goto_4
    return v1

    .line 122
    :goto_5
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 123
    throw p0
.end method

.method public final c(Liw/q0;)Liw/z2;
    .locals 3

    .line 1
    iget-object v0, p1, Liw/q0;->e:Liw/g;

    .line 2
    .line 3
    iget-object v1, p0, Liw/v0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 4
    .line 5
    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    check-cast v2, Liw/z2;

    .line 10
    .line 11
    if-nez v2, :cond_0

    .line 12
    .line 13
    new-instance v2, Liw/z2;

    .line 14
    .line 15
    invoke-direct {v2, p0, p1}, Liw/z2;-><init>(Liw/v0;Liw/q0;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v1, v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    :cond_0
    iget-object p1, v2, Liw/z2;->b:Liw/d;

    .line 22
    .line 23
    invoke-interface {p1}, Liw/d;->k()Z

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    if-eqz p1, :cond_1

    .line 28
    .line 29
    iget-object p0, p0, Liw/v0;->l:Liw/n;

    .line 30
    .line 31
    invoke-virtual {p0, v0}, Liw/n;->add(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    :cond_1
    invoke-virtual {v2}, Liw/z2;->m()V

    .line 35
    .line 36
    .line 37
    return-object v2
.end method

.method public final e(Liw/y;I)V
    .locals 2

    .line 1
    invoke-virtual {p0, p1, p2}, Liw/v0;->a(Liw/y;I)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    const/4 v0, 0x5

    .line 8
    const/4 v1, 0x0

    .line 9
    iget-object p0, p0, Liw/v0;->m:Liw/g4;

    .line 10
    .line 11
    invoke-virtual {p0, v0, p2, v1, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 16
    .line 17
    .line 18
    :cond_0
    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .locals 11

    .line 1
    iget v0, p1, Landroid/os/Message;->what:I

    .line 2
    .line 3
    const v1, 0xc1fa340

    .line 4
    .line 5
    .line 6
    const/4 v2, -0x1

    .line 7
    const-wide/32 v3, 0x493e0

    .line 8
    .line 9
    .line 10
    const/16 v5, 0x11

    .line 11
    .line 12
    const/4 v6, 0x0

    .line 13
    const/4 v7, 0x0

    .line 14
    const/4 v8, 0x1

    .line 15
    packed-switch v0, :pswitch_data_0

    .line 16
    .line 17
    .line 18
    new-instance p0, Ljava/lang/StringBuilder;

    .line 19
    .line 20
    const-string p1, "Unknown message id: "

    .line 21
    .line 22
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    const-string p1, "GoogleApiManager"

    .line 33
    .line 34
    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    .line 36
    .line 37
    return v6

    .line 38
    :pswitch_0
    iput-boolean v6, p0, Liw/v0;->b:Z

    .line 39
    .line 40
    return v8

    .line 41
    :pswitch_1
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 42
    .line 43
    check-cast p1, Liw/j3;

    .line 44
    .line 45
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 46
    .line 47
    .line 48
    const-wide/16 v3, 0x0

    .line 49
    .line 50
    cmp-long p1, v3, v3

    .line 51
    .line 52
    if-nez p1, :cond_1

    .line 53
    .line 54
    new-instance p1, Liw/e2;

    .line 55
    .line 56
    filled-new-array {v7}, [Liw/h1;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    invoke-direct {p1, v6, v0}, Liw/e2;-><init>(ILjava/util/List;)V

    .line 65
    .line 66
    .line 67
    iget-object v0, p0, Liw/v0;->d:Liw/z3;

    .line 68
    .line 69
    if-nez v0, :cond_0

    .line 70
    .line 71
    iget-object v0, p0, Liw/v0;->e:Landroid/content/Context;

    .line 72
    .line 73
    sget-object v1, Liw/f2;->a:Liw/f2;

    .line 74
    .line 75
    new-instance v2, Liw/z3;

    .line 76
    .line 77
    sget-object v3, Liw/z3;->k:Liw/e;

    .line 78
    .line 79
    sget-object v4, Liw/p0;->c:Liw/p0;

    .line 80
    .line 81
    invoke-direct {v2, v0, v3, v1, v4}, Liw/q0;-><init>(Landroid/content/Context;Liw/e;Liw/c;Liw/p0;)V

    .line 82
    .line 83
    .line 84
    iput-object v2, p0, Liw/v0;->d:Liw/z3;

    .line 85
    .line 86
    :cond_0
    iget-object p0, p0, Liw/v0;->d:Liw/z3;

    .line 87
    .line 88
    invoke-virtual {p0, p1}, Liw/z3;->b(Liw/e2;)Liw/mb;

    .line 89
    .line 90
    .line 91
    return v8

    .line 92
    :cond_1
    iget-object p1, p0, Liw/v0;->c:Liw/e2;

    .line 93
    .line 94
    if-eqz p1, :cond_a

    .line 95
    .line 96
    iget-object v0, p1, Liw/e2;->b:Ljava/util/List;

    .line 97
    .line 98
    iget p1, p1, Liw/e2;->a:I

    .line 99
    .line 100
    if-nez p1, :cond_4

    .line 101
    .line 102
    if-eqz v0, :cond_2

    .line 103
    .line 104
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 105
    .line 106
    .line 107
    move-result p1

    .line 108
    if-ltz p1, :cond_2

    .line 109
    .line 110
    goto :goto_0

    .line 111
    :cond_2
    iget-object p1, p0, Liw/v0;->c:Liw/e2;

    .line 112
    .line 113
    iget-object v0, p1, Liw/e2;->b:Ljava/util/List;

    .line 114
    .line 115
    if-nez v0, :cond_3

    .line 116
    .line 117
    new-instance v0, Ljava/util/ArrayList;

    .line 118
    .line 119
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 120
    .line 121
    .line 122
    iput-object v0, p1, Liw/e2;->b:Ljava/util/List;

    .line 123
    .line 124
    :cond_3
    iget-object p1, p1, Liw/e2;->b:Ljava/util/List;

    .line 125
    .line 126
    invoke-interface {p1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    goto :goto_2

    .line 130
    :cond_4
    :goto_0
    iget-object p1, p0, Liw/v0;->m:Liw/g4;

    .line 131
    .line 132
    invoke-virtual {p1, v5}, Landroid/os/Handler;->removeMessages(I)V

    .line 133
    .line 134
    .line 135
    iget-object p1, p0, Liw/v0;->c:Liw/e2;

    .line 136
    .line 137
    if-eqz p1, :cond_a

    .line 138
    .line 139
    iget v0, p1, Liw/e2;->a:I

    .line 140
    .line 141
    if-gtz v0, :cond_7

    .line 142
    .line 143
    iget-boolean v0, p0, Liw/v0;->b:Z

    .line 144
    .line 145
    if-eqz v0, :cond_5

    .line 146
    .line 147
    goto :goto_1

    .line 148
    :cond_5
    invoke-static {}, Liw/u1;->b()Liw/u1;

    .line 149
    .line 150
    .line 151
    move-result-object v0

    .line 152
    iget-object v0, v0, Liw/u1;->a:Ljava/lang/Object;

    .line 153
    .line 154
    check-cast v0, Liw/v1;

    .line 155
    .line 156
    if-eqz v0, :cond_6

    .line 157
    .line 158
    iget-boolean v0, v0, Liw/v1;->b:Z

    .line 159
    .line 160
    if-eqz v0, :cond_9

    .line 161
    .line 162
    :cond_6
    iget-object v0, p0, Liw/v0;->g:Liw/e;

    .line 163
    .line 164
    iget-object v0, v0, Liw/e;->b:Ljava/lang/Object;

    .line 165
    .line 166
    check-cast v0, Landroid/util/SparseIntArray;

    .line 167
    .line 168
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->get(II)I

    .line 169
    .line 170
    .line 171
    move-result v0

    .line 172
    if-eq v0, v2, :cond_7

    .line 173
    .line 174
    if-nez v0, :cond_9

    .line 175
    .line 176
    :cond_7
    iget-object v0, p0, Liw/v0;->d:Liw/z3;

    .line 177
    .line 178
    if-nez v0, :cond_8

    .line 179
    .line 180
    iget-object v0, p0, Liw/v0;->e:Landroid/content/Context;

    .line 181
    .line 182
    sget-object v1, Liw/f2;->a:Liw/f2;

    .line 183
    .line 184
    new-instance v2, Liw/z3;

    .line 185
    .line 186
    sget-object v9, Liw/z3;->k:Liw/e;

    .line 187
    .line 188
    sget-object v10, Liw/p0;->c:Liw/p0;

    .line 189
    .line 190
    invoke-direct {v2, v0, v9, v1, v10}, Liw/q0;-><init>(Landroid/content/Context;Liw/e;Liw/c;Liw/p0;)V

    .line 191
    .line 192
    .line 193
    iput-object v2, p0, Liw/v0;->d:Liw/z3;

    .line 194
    .line 195
    :cond_8
    iget-object v0, p0, Liw/v0;->d:Liw/z3;

    .line 196
    .line 197
    invoke-virtual {v0, p1}, Liw/z3;->b(Liw/e2;)Liw/mb;

    .line 198
    .line 199
    .line 200
    :cond_9
    :goto_1
    iput-object v7, p0, Liw/v0;->c:Liw/e2;

    .line 201
    .line 202
    :cond_a
    :goto_2
    iget-object p1, p0, Liw/v0;->c:Liw/e2;

    .line 203
    .line 204
    if-nez p1, :cond_27

    .line 205
    .line 206
    new-instance p1, Ljava/util/ArrayList;

    .line 207
    .line 208
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 209
    .line 210
    .line 211
    invoke-virtual {p1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 212
    .line 213
    .line 214
    new-instance v0, Liw/e2;

    .line 215
    .line 216
    invoke-direct {v0, v6, p1}, Liw/e2;-><init>(ILjava/util/List;)V

    .line 217
    .line 218
    .line 219
    iput-object v0, p0, Liw/v0;->c:Liw/e2;

    .line 220
    .line 221
    iget-object p0, p0, Liw/v0;->m:Liw/g4;

    .line 222
    .line 223
    invoke-virtual {p0, v5}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 224
    .line 225
    .line 226
    move-result-object p1

    .line 227
    invoke-virtual {p0, p1, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 228
    .line 229
    .line 230
    return v8

    .line 231
    :pswitch_2
    iget-object p1, p0, Liw/v0;->c:Liw/e2;

    .line 232
    .line 233
    if-eqz p1, :cond_27

    .line 234
    .line 235
    iget v0, p1, Liw/e2;->a:I

    .line 236
    .line 237
    if-gtz v0, :cond_d

    .line 238
    .line 239
    iget-boolean v0, p0, Liw/v0;->b:Z

    .line 240
    .line 241
    if-eqz v0, :cond_b

    .line 242
    .line 243
    goto :goto_3

    .line 244
    :cond_b
    invoke-static {}, Liw/u1;->b()Liw/u1;

    .line 245
    .line 246
    .line 247
    move-result-object v0

    .line 248
    iget-object v0, v0, Liw/u1;->a:Ljava/lang/Object;

    .line 249
    .line 250
    check-cast v0, Liw/v1;

    .line 251
    .line 252
    if-eqz v0, :cond_c

    .line 253
    .line 254
    iget-boolean v0, v0, Liw/v1;->b:Z

    .line 255
    .line 256
    if-eqz v0, :cond_f

    .line 257
    .line 258
    :cond_c
    iget-object v0, p0, Liw/v0;->g:Liw/e;

    .line 259
    .line 260
    iget-object v0, v0, Liw/e;->b:Ljava/lang/Object;

    .line 261
    .line 262
    check-cast v0, Landroid/util/SparseIntArray;

    .line 263
    .line 264
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->get(II)I

    .line 265
    .line 266
    .line 267
    move-result v0

    .line 268
    if-eq v0, v2, :cond_d

    .line 269
    .line 270
    if-nez v0, :cond_f

    .line 271
    .line 272
    :cond_d
    iget-object v0, p0, Liw/v0;->d:Liw/z3;

    .line 273
    .line 274
    if-nez v0, :cond_e

    .line 275
    .line 276
    iget-object v0, p0, Liw/v0;->e:Landroid/content/Context;

    .line 277
    .line 278
    sget-object v1, Liw/f2;->a:Liw/f2;

    .line 279
    .line 280
    new-instance v2, Liw/z3;

    .line 281
    .line 282
    sget-object v3, Liw/z3;->k:Liw/e;

    .line 283
    .line 284
    sget-object v4, Liw/p0;->c:Liw/p0;

    .line 285
    .line 286
    invoke-direct {v2, v0, v3, v1, v4}, Liw/q0;-><init>(Landroid/content/Context;Liw/e;Liw/c;Liw/p0;)V

    .line 287
    .line 288
    .line 289
    iput-object v2, p0, Liw/v0;->d:Liw/z3;

    .line 290
    .line 291
    :cond_e
    iget-object v0, p0, Liw/v0;->d:Liw/z3;

    .line 292
    .line 293
    invoke-virtual {v0, p1}, Liw/z3;->b(Liw/e2;)Liw/mb;

    .line 294
    .line 295
    .line 296
    :cond_f
    :goto_3
    iput-object v7, p0, Liw/v0;->c:Liw/e2;

    .line 297
    .line 298
    return v8

    .line 299
    :pswitch_3
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 300
    .line 301
    check-cast p1, Liw/a3;

    .line 302
    .line 303
    iget-object v0, p0, Liw/v0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 304
    .line 305
    iget-object v1, p1, Liw/a3;->a:Liw/g;

    .line 306
    .line 307
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 308
    .line 309
    .line 310
    move-result v0

    .line 311
    if-eqz v0, :cond_27

    .line 312
    .line 313
    iget-object p0, p0, Liw/v0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 314
    .line 315
    iget-object v0, p1, Liw/a3;->a:Liw/g;

    .line 316
    .line 317
    invoke-virtual {p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 318
    .line 319
    .line 320
    move-result-object p0

    .line 321
    check-cast p0, Liw/z2;

    .line 322
    .line 323
    iget-object v0, p0, Liw/z2;->j:Ljava/util/ArrayList;

    .line 324
    .line 325
    iget-object v1, p0, Liw/z2;->l:Liw/v0;

    .line 326
    .line 327
    iget-object v2, p0, Liw/z2;->a:Ljava/util/LinkedList;

    .line 328
    .line 329
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 330
    .line 331
    .line 332
    move-result v0

    .line 333
    if-eqz v0, :cond_27

    .line 334
    .line 335
    iget-object v0, v1, Liw/v0;->m:Liw/g4;

    .line 336
    .line 337
    const/16 v3, 0xf

    .line 338
    .line 339
    invoke-virtual {v0, v3, p1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 340
    .line 341
    .line 342
    iget-object v0, v1, Liw/v0;->m:Liw/g4;

    .line 343
    .line 344
    const/16 v1, 0x10

    .line 345
    .line 346
    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 347
    .line 348
    .line 349
    iget-object p1, p1, Liw/a3;->b:Liw/l0;

    .line 350
    .line 351
    new-instance v0, Ljava/util/ArrayList;

    .line 352
    .line 353
    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    .line 354
    .line 355
    .line 356
    move-result v1

    .line 357
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 358
    .line 359
    .line 360
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 361
    .line 362
    .line 363
    move-result-object v1

    .line 364
    :cond_10
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 365
    .line 366
    .line 367
    move-result v3

    .line 368
    if-eqz v3, :cond_12

    .line 369
    .line 370
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 371
    .line 372
    .line 373
    move-result-object v3

    .line 374
    check-cast v3, Liw/w3;

    .line 375
    .line 376
    instance-of v4, v3, Liw/i3;

    .line 377
    .line 378
    if-eqz v4, :cond_10

    .line 379
    .line 380
    move-object v4, v3

    .line 381
    check-cast v4, Liw/i3;

    .line 382
    .line 383
    invoke-virtual {v4, p0}, Liw/i3;->g(Liw/z2;)[Liw/l0;

    .line 384
    .line 385
    .line 386
    move-result-object v4

    .line 387
    if-eqz v4, :cond_10

    .line 388
    .line 389
    array-length v5, v4

    .line 390
    move v7, v6

    .line 391
    :goto_5
    if-ge v7, v5, :cond_10

    .line 392
    .line 393
    aget-object v9, v4, v7

    .line 394
    .line 395
    invoke-static {v9, p1}, Liw/z0;->p(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 396
    .line 397
    .line 398
    move-result v9

    .line 399
    if-eqz v9, :cond_11

    .line 400
    .line 401
    if-ltz v7, :cond_10

    .line 402
    .line 403
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 404
    .line 405
    .line 406
    goto :goto_4

    .line 407
    :cond_11
    add-int/lit8 v7, v7, 0x1

    .line 408
    .line 409
    goto :goto_5

    .line 410
    :cond_12
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 411
    .line 412
    .line 413
    move-result p0

    .line 414
    :goto_6
    if-ge v6, p0, :cond_27

    .line 415
    .line 416
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 417
    .line 418
    .line 419
    move-result-object v1

    .line 420
    check-cast v1, Liw/w3;

    .line 421
    .line 422
    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    .line 423
    .line 424
    .line 425
    new-instance v3, Liw/g2;

    .line 426
    .line 427
    invoke-direct {v3, p1}, Liw/g2;-><init>(Liw/l0;)V

    .line 428
    .line 429
    .line 430
    invoke-virtual {v1, v3}, Liw/w3;->b(Ljava/lang/Exception;)V

    .line 431
    .line 432
    .line 433
    add-int/lit8 v6, v6, 0x1

    .line 434
    .line 435
    goto :goto_6

    .line 436
    :pswitch_4
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 437
    .line 438
    check-cast p1, Liw/a3;

    .line 439
    .line 440
    iget-object v0, p0, Liw/v0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 441
    .line 442
    iget-object v1, p1, Liw/a3;->a:Liw/g;

    .line 443
    .line 444
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 445
    .line 446
    .line 447
    move-result v0

    .line 448
    if-eqz v0, :cond_27

    .line 449
    .line 450
    iget-object p0, p0, Liw/v0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 451
    .line 452
    iget-object v0, p1, Liw/a3;->a:Liw/g;

    .line 453
    .line 454
    invoke-virtual {p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 455
    .line 456
    .line 457
    move-result-object p0

    .line 458
    check-cast p0, Liw/z2;

    .line 459
    .line 460
    iget-object v0, p0, Liw/z2;->j:Ljava/util/ArrayList;

    .line 461
    .line 462
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 463
    .line 464
    .line 465
    move-result p1

    .line 466
    if-nez p1, :cond_13

    .line 467
    .line 468
    goto/16 :goto_12

    .line 469
    .line 470
    :cond_13
    iget-boolean p1, p0, Liw/z2;->i:Z

    .line 471
    .line 472
    if-nez p1, :cond_27

    .line 473
    .line 474
    iget-object p1, p0, Liw/z2;->b:Liw/d;

    .line 475
    .line 476
    invoke-interface {p1}, Liw/d;->c()Z

    .line 477
    .line 478
    .line 479
    move-result p1

    .line 480
    if-nez p1, :cond_14

    .line 481
    .line 482
    invoke-virtual {p0}, Liw/z2;->m()V

    .line 483
    .line 484
    .line 485
    return v8

    .line 486
    :cond_14
    invoke-virtual {p0}, Liw/z2;->g()V

    .line 487
    .line 488
    .line 489
    return v8

    .line 490
    :pswitch_5
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 491
    .line 492
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 493
    .line 494
    .line 495
    new-instance p0, Ljava/lang/ClassCastException;

    .line 496
    .line 497
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 498
    .line 499
    .line 500
    throw p0

    .line 501
    :pswitch_6
    iget-object v0, p0, Liw/v0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 502
    .line 503
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 504
    .line 505
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 506
    .line 507
    .line 508
    move-result v0

    .line 509
    if-eqz v0, :cond_27

    .line 510
    .line 511
    iget-object p0, p0, Liw/v0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 512
    .line 513
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 514
    .line 515
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 516
    .line 517
    .line 518
    move-result-object p0

    .line 519
    check-cast p0, Liw/z2;

    .line 520
    .line 521
    iget-object p1, p0, Liw/z2;->l:Liw/v0;

    .line 522
    .line 523
    iget-object p1, p1, Liw/v0;->m:Liw/g4;

    .line 524
    .line 525
    invoke-static {p1}, Liw/z0;->d(Landroid/os/Handler;)V

    .line 526
    .line 527
    .line 528
    iget-object p1, p0, Liw/z2;->b:Liw/d;

    .line 529
    .line 530
    invoke-interface {p1}, Liw/d;->c()Z

    .line 531
    .line 532
    .line 533
    move-result v0

    .line 534
    if-eqz v0, :cond_17

    .line 535
    .line 536
    iget-object v0, p0, Liw/z2;->f:Ljava/util/HashMap;

    .line 537
    .line 538
    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    .line 539
    .line 540
    .line 541
    move-result v0

    .line 542
    if-eqz v0, :cond_17

    .line 543
    .line 544
    iget-object v0, p0, Liw/z2;->d:Liw/e;

    .line 545
    .line 546
    iget-object v1, v0, Liw/e;->b:Ljava/lang/Object;

    .line 547
    .line 548
    check-cast v1, Ljava/util/Map;

    .line 549
    .line 550
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    .line 551
    .line 552
    .line 553
    move-result v1

    .line 554
    if-eqz v1, :cond_16

    .line 555
    .line 556
    iget-object v0, v0, Liw/e;->c:Ljava/lang/Object;

    .line 557
    .line 558
    check-cast v0, Ljava/util/Map;

    .line 559
    .line 560
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    .line 561
    .line 562
    .line 563
    move-result v0

    .line 564
    if-nez v0, :cond_15

    .line 565
    .line 566
    goto :goto_7

    .line 567
    :cond_15
    const-string p0, "Timing out service connection."

    .line 568
    .line 569
    invoke-interface {p1, p0}, Liw/d;->j(Ljava/lang/String;)V

    .line 570
    .line 571
    .line 572
    return v8

    .line 573
    :cond_16
    :goto_7
    invoke-virtual {p0}, Liw/z2;->j()V

    .line 574
    .line 575
    .line 576
    :cond_17
    return v8

    .line 577
    :pswitch_7
    iget-object v0, p0, Liw/v0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 578
    .line 579
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 580
    .line 581
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 582
    .line 583
    .line 584
    move-result v0

    .line 585
    if-eqz v0, :cond_27

    .line 586
    .line 587
    iget-object p0, p0, Liw/v0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 588
    .line 589
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 590
    .line 591
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 592
    .line 593
    .line 594
    move-result-object p0

    .line 595
    check-cast p0, Liw/z2;

    .line 596
    .line 597
    iget-object p1, p0, Liw/z2;->l:Liw/v0;

    .line 598
    .line 599
    iget-object v0, p1, Liw/v0;->m:Liw/g4;

    .line 600
    .line 601
    invoke-static {v0}, Liw/z0;->d(Landroid/os/Handler;)V

    .line 602
    .line 603
    .line 604
    iget-boolean v0, p0, Liw/z2;->i:Z

    .line 605
    .line 606
    if-eqz v0, :cond_27

    .line 607
    .line 608
    iget-object v1, p0, Liw/z2;->c:Liw/g;

    .line 609
    .line 610
    iget-object v2, p0, Liw/z2;->l:Liw/v0;

    .line 611
    .line 612
    iget-object v2, v2, Liw/v0;->m:Liw/g4;

    .line 613
    .line 614
    if-eqz v0, :cond_18

    .line 615
    .line 616
    const/16 v0, 0xb

    .line 617
    .line 618
    invoke-virtual {v2, v0, v1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 619
    .line 620
    .line 621
    const/16 v0, 0x9

    .line 622
    .line 623
    invoke-virtual {v2, v0, v1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 624
    .line 625
    .line 626
    iput-boolean v6, p0, Liw/z2;->i:Z

    .line 627
    .line 628
    :cond_18
    iget-object v0, p1, Liw/v0;->f:Liw/r0;

    .line 629
    .line 630
    iget-object p1, p1, Liw/v0;->e:Landroid/content/Context;

    .line 631
    .line 632
    sget v1, Liw/s0;->a:I

    .line 633
    .line 634
    invoke-virtual {v0, p1, v1}, Liw/s0;->c(Landroid/content/Context;I)I

    .line 635
    .line 636
    .line 637
    move-result p1

    .line 638
    const/16 v0, 0x12

    .line 639
    .line 640
    if-ne p1, v0, :cond_19

    .line 641
    .line 642
    const-string p1, "Connection timed out waiting for Google Play services update to complete."

    .line 643
    .line 644
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    .line 645
    .line 646
    const/16 v1, 0x15

    .line 647
    .line 648
    invoke-direct {v0, v1, p1, v7, v7}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Liw/y;)V

    .line 649
    .line 650
    .line 651
    goto :goto_8

    .line 652
    :cond_19
    const-string p1, "API failed to connect while resuming due to an unknown error."

    .line 653
    .line 654
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    .line 655
    .line 656
    const/16 v1, 0x16

    .line 657
    .line 658
    invoke-direct {v0, v1, p1, v7, v7}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Liw/y;)V

    .line 659
    .line 660
    .line 661
    :goto_8
    invoke-virtual {p0, v0}, Liw/z2;->c(Lcom/google/android/gms/common/api/Status;)V

    .line 662
    .line 663
    .line 664
    iget-object p0, p0, Liw/z2;->b:Liw/d;

    .line 665
    .line 666
    const-string p1, "Timing out connection while resuming."

    .line 667
    .line 668
    invoke-interface {p0, p1}, Liw/d;->j(Ljava/lang/String;)V

    .line 669
    .line 670
    .line 671
    return v8

    .line 672
    :pswitch_8
    iget-object p1, p0, Liw/v0;->l:Liw/n;

    .line 673
    .line 674
    invoke-virtual {p1}, Liw/n;->iterator()Ljava/util/Iterator;

    .line 675
    .line 676
    .line 677
    move-result-object p1

    .line 678
    :cond_1a
    :goto_9
    move-object v0, p1

    .line 679
    check-cast v0, Liw/c1;

    .line 680
    .line 681
    invoke-virtual {v0}, Liw/c1;->hasNext()Z

    .line 682
    .line 683
    .line 684
    move-result v1

    .line 685
    if-eqz v1, :cond_1b

    .line 686
    .line 687
    invoke-virtual {v0}, Liw/c1;->next()Ljava/lang/Object;

    .line 688
    .line 689
    .line 690
    move-result-object v0

    .line 691
    check-cast v0, Liw/g;

    .line 692
    .line 693
    iget-object v1, p0, Liw/v0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 694
    .line 695
    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 696
    .line 697
    .line 698
    move-result-object v0

    .line 699
    check-cast v0, Liw/z2;

    .line 700
    .line 701
    if-eqz v0, :cond_1a

    .line 702
    .line 703
    invoke-virtual {v0}, Liw/z2;->q()V

    .line 704
    .line 705
    .line 706
    goto :goto_9

    .line 707
    :cond_1b
    iget-object p0, p0, Liw/v0;->l:Liw/n;

    .line 708
    .line 709
    invoke-virtual {p0}, Liw/n;->clear()V

    .line 710
    .line 711
    .line 712
    return v8

    .line 713
    :pswitch_9
    iget-object v0, p0, Liw/v0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 714
    .line 715
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 716
    .line 717
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 718
    .line 719
    .line 720
    move-result v0

    .line 721
    if-eqz v0, :cond_27

    .line 722
    .line 723
    iget-object p0, p0, Liw/v0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 724
    .line 725
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 726
    .line 727
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 728
    .line 729
    .line 730
    move-result-object p0

    .line 731
    check-cast p0, Liw/z2;

    .line 732
    .line 733
    iget-object p1, p0, Liw/z2;->l:Liw/v0;

    .line 734
    .line 735
    iget-object p1, p1, Liw/v0;->m:Liw/g4;

    .line 736
    .line 737
    invoke-static {p1}, Liw/z0;->d(Landroid/os/Handler;)V

    .line 738
    .line 739
    .line 740
    iget-boolean p1, p0, Liw/z2;->i:Z

    .line 741
    .line 742
    if-eqz p1, :cond_27

    .line 743
    .line 744
    invoke-virtual {p0}, Liw/z2;->m()V

    .line 745
    .line 746
    .line 747
    return v8

    .line 748
    :pswitch_a
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 749
    .line 750
    check-cast p1, Liw/q0;

    .line 751
    .line 752
    invoke-virtual {p0, p1}, Liw/v0;->c(Liw/q0;)Liw/z2;

    .line 753
    .line 754
    .line 755
    return v8

    .line 756
    :pswitch_b
    iget-object p1, p0, Liw/v0;->e:Landroid/content/Context;

    .line 757
    .line 758
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 759
    .line 760
    .line 761
    move-result-object p1

    .line 762
    instance-of p1, p1, Landroid/app/Application;

    .line 763
    .line 764
    if-eqz p1, :cond_27

    .line 765
    .line 766
    iget-object p1, p0, Liw/v0;->e:Landroid/content/Context;

    .line 767
    .line 768
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 769
    .line 770
    .line 771
    move-result-object p1

    .line 772
    check-cast p1, Landroid/app/Application;

    .line 773
    .line 774
    sget-object v0, Liw/o;->e:Liw/o;

    .line 775
    .line 776
    monitor-enter v0

    .line 777
    :try_start_0
    iget-boolean v1, v0, Liw/o;->d:Z

    .line 778
    .line 779
    if-nez v1, :cond_1c

    .line 780
    .line 781
    invoke-virtual {p1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 782
    .line 783
    .line 784
    invoke-virtual {p1, v0}, Landroid/app/Application;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 785
    .line 786
    .line 787
    iput-boolean v8, v0, Liw/o;->d:Z

    .line 788
    .line 789
    goto :goto_a

    .line 790
    :catchall_0
    move-exception p0

    .line 791
    goto :goto_d

    .line 792
    :cond_1c
    :goto_a
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 793
    new-instance p1, Liw/v2;

    .line 794
    .line 795
    invoke-direct {p1, p0}, Liw/v2;-><init>(Liw/v0;)V

    .line 796
    .line 797
    .line 798
    monitor-enter v0

    .line 799
    :try_start_1
    iget-object v1, v0, Liw/o;->c:Ljava/util/ArrayList;

    .line 800
    .line 801
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 802
    .line 803
    .line 804
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 805
    iget-object p1, v0, Liw/o;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 806
    .line 807
    iget-object v0, v0, Liw/o;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 808
    .line 809
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 810
    .line 811
    .line 812
    move-result v1

    .line 813
    if-nez v1, :cond_1f

    .line 814
    .line 815
    sget-object v1, Liw/z0;->o:Ljava/lang/Boolean;

    .line 816
    .line 817
    if-nez v1, :cond_1d

    .line 818
    .line 819
    invoke-static {}, Landroid/os/Process;->isIsolated()Z

    .line 820
    .line 821
    .line 822
    move-result v1

    .line 823
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 824
    .line 825
    .line 826
    move-result-object v1

    .line 827
    sput-object v1, Liw/z0;->o:Ljava/lang/Boolean;

    .line 828
    .line 829
    :cond_1d
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 830
    .line 831
    .line 832
    move-result v1

    .line 833
    if-nez v1, :cond_1e

    .line 834
    .line 835
    new-instance v1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 836
    .line 837
    invoke-direct {v1}, Landroid/app/ActivityManager$RunningAppProcessInfo;-><init>()V

    .line 838
    .line 839
    .line 840
    invoke-static {v1}, Landroid/app/ActivityManager;->getMyMemoryState(Landroid/app/ActivityManager$RunningAppProcessInfo;)V

    .line 841
    .line 842
    .line 843
    invoke-virtual {v0, v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    .line 844
    .line 845
    .line 846
    move-result v0

    .line 847
    if-nez v0, :cond_1f

    .line 848
    .line 849
    iget v0, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I

    .line 850
    .line 851
    const/16 v1, 0x64

    .line 852
    .line 853
    if-le v0, v1, :cond_1f

    .line 854
    .line 855
    invoke-virtual {p1, v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 856
    .line 857
    .line 858
    goto :goto_b

    .line 859
    :cond_1e
    move p1, v8

    .line 860
    goto :goto_c

    .line 861
    :cond_1f
    :goto_b
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 862
    .line 863
    .line 864
    move-result p1

    .line 865
    :goto_c
    if-nez p1, :cond_27

    .line 866
    .line 867
    iput-wide v3, p0, Liw/v0;->a:J

    .line 868
    .line 869
    return v8

    .line 870
    :catchall_1
    move-exception p0

    .line 871
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 872
    throw p0

    .line 873
    :goto_d
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 874
    throw p0

    .line 875
    :pswitch_c
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 876
    .line 877
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 878
    .line 879
    check-cast p1, Liw/y;

    .line 880
    .line 881
    iget-object v1, p0, Liw/v0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 882
    .line 883
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    .line 884
    .line 885
    .line 886
    move-result-object v1

    .line 887
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 888
    .line 889
    .line 890
    move-result-object v1

    .line 891
    :cond_20
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 892
    .line 893
    .line 894
    move-result v2

    .line 895
    if-eqz v2, :cond_21

    .line 896
    .line 897
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 898
    .line 899
    .line 900
    move-result-object v2

    .line 901
    check-cast v2, Liw/z2;

    .line 902
    .line 903
    iget v3, v2, Liw/z2;->g:I

    .line 904
    .line 905
    if-ne v3, v0, :cond_20

    .line 906
    .line 907
    goto :goto_e

    .line 908
    :cond_21
    move-object v2, v7

    .line 909
    :goto_e
    if-eqz v2, :cond_23

    .line 910
    .line 911
    iget v0, p1, Liw/y;->b:I

    .line 912
    .line 913
    const/16 v1, 0xd

    .line 914
    .line 915
    if-ne v0, v1, :cond_22

    .line 916
    .line 917
    iget-object p0, p0, Liw/v0;->f:Liw/r0;

    .line 918
    .line 919
    new-instance v1, Lcom/google/android/gms/common/api/Status;

    .line 920
    .line 921
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 922
    .line 923
    .line 924
    sget p0, Liw/w0;->e:I

    .line 925
    .line 926
    invoke-static {v0}, Liw/y;->g(I)Ljava/lang/String;

    .line 927
    .line 928
    .line 929
    move-result-object p0

    .line 930
    iget-object p1, p1, Liw/y;->d:Ljava/lang/String;

    .line 931
    .line 932
    new-instance v0, Ljava/lang/StringBuilder;

    .line 933
    .line 934
    const-string v3, "Error resolution was canceled by the user, original error message: "

    .line 935
    .line 936
    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 937
    .line 938
    .line 939
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 940
    .line 941
    .line 942
    const-string p0, ": "

    .line 943
    .line 944
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 945
    .line 946
    .line 947
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 948
    .line 949
    .line 950
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 951
    .line 952
    .line 953
    move-result-object p0

    .line 954
    invoke-direct {v1, v5, p0, v7, v7}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Liw/y;)V

    .line 955
    .line 956
    .line 957
    invoke-virtual {v2, v1}, Liw/z2;->c(Lcom/google/android/gms/common/api/Status;)V

    .line 958
    .line 959
    .line 960
    return v8

    .line 961
    :cond_22
    iget-object p0, v2, Liw/z2;->c:Liw/g;

    .line 962
    .line 963
    invoke-static {p0, p1}, Liw/v0;->b(Liw/g;Liw/y;)Lcom/google/android/gms/common/api/Status;

    .line 964
    .line 965
    .line 966
    move-result-object p0

    .line 967
    invoke-virtual {v2, p0}, Liw/z2;->c(Lcom/google/android/gms/common/api/Status;)V

    .line 968
    .line 969
    .line 970
    return v8

    .line 971
    :cond_23
    new-instance p0, Ljava/lang/StringBuilder;

    .line 972
    .line 973
    const-string p1, "Could not find API instance "

    .line 974
    .line 975
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 976
    .line 977
    .line 978
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 979
    .line 980
    .line 981
    const-string p1, " while trying to fail enqueued calls."

    .line 982
    .line 983
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 984
    .line 985
    .line 986
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 987
    .line 988
    .line 989
    move-result-object p0

    .line 990
    new-instance p1, Ljava/lang/Exception;

    .line 991
    .line 992
    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V

    .line 993
    .line 994
    .line 995
    const-string v0, "GoogleApiManager"

    .line 996
    .line 997
    invoke-static {v0, p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 998
    .line 999
    .line 1000
    return v8

    .line 1001
    :pswitch_d
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1002
    .line 1003
    check-cast p1, Liw/k3;

    .line 1004
    .line 1005
    iget-object v0, p0, Liw/v0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1006
    .line 1007
    iget-object v1, p1, Liw/k3;->c:Liw/q0;

    .line 1008
    .line 1009
    iget-object v1, v1, Liw/q0;->e:Liw/g;

    .line 1010
    .line 1011
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1012
    .line 1013
    .line 1014
    move-result-object v0

    .line 1015
    check-cast v0, Liw/z2;

    .line 1016
    .line 1017
    if-nez v0, :cond_24

    .line 1018
    .line 1019
    iget-object v0, p1, Liw/k3;->c:Liw/q0;

    .line 1020
    .line 1021
    invoke-virtual {p0, v0}, Liw/v0;->c(Liw/q0;)Liw/z2;

    .line 1022
    .line 1023
    .line 1024
    move-result-object v0

    .line 1025
    :cond_24
    iget-object v1, v0, Liw/z2;->b:Liw/d;

    .line 1026
    .line 1027
    invoke-interface {v1}, Liw/d;->k()Z

    .line 1028
    .line 1029
    .line 1030
    move-result v1

    .line 1031
    if-eqz v1, :cond_25

    .line 1032
    .line 1033
    iget-object p0, p0, Liw/v0;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 1034
    .line 1035
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    .line 1036
    .line 1037
    .line 1038
    move-result p0

    .line 1039
    iget v1, p1, Liw/k3;->b:I

    .line 1040
    .line 1041
    if-eq p0, v1, :cond_25

    .line 1042
    .line 1043
    iget-object p0, p1, Liw/k3;->a:Liw/w3;

    .line 1044
    .line 1045
    sget-object p1, Liw/v0;->o:Lcom/google/android/gms/common/api/Status;

    .line 1046
    .line 1047
    invoke-virtual {p0, p1}, Liw/w3;->a(Lcom/google/android/gms/common/api/Status;)V

    .line 1048
    .line 1049
    .line 1050
    invoke-virtual {v0}, Liw/z2;->q()V

    .line 1051
    .line 1052
    .line 1053
    return v8

    .line 1054
    :cond_25
    iget-object p0, p1, Liw/k3;->a:Liw/w3;

    .line 1055
    .line 1056
    invoke-virtual {v0, p0}, Liw/z2;->n(Liw/w3;)V

    .line 1057
    .line 1058
    .line 1059
    return v8

    .line 1060
    :pswitch_e
    iget-object p0, p0, Liw/v0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1061
    .line 1062
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    .line 1063
    .line 1064
    .line 1065
    move-result-object p0

    .line 1066
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 1067
    .line 1068
    .line 1069
    move-result-object p0

    .line 1070
    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 1071
    .line 1072
    .line 1073
    move-result p1

    .line 1074
    if-eqz p1, :cond_27

    .line 1075
    .line 1076
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1077
    .line 1078
    .line 1079
    move-result-object p1

    .line 1080
    check-cast p1, Liw/z2;

    .line 1081
    .line 1082
    iget-object v0, p1, Liw/z2;->l:Liw/v0;

    .line 1083
    .line 1084
    iget-object v0, v0, Liw/v0;->m:Liw/g4;

    .line 1085
    .line 1086
    invoke-static {v0}, Liw/z0;->d(Landroid/os/Handler;)V

    .line 1087
    .line 1088
    .line 1089
    iput-object v7, p1, Liw/z2;->k:Liw/y;

    .line 1090
    .line 1091
    invoke-virtual {p1}, Liw/z2;->m()V

    .line 1092
    .line 1093
    .line 1094
    goto :goto_f

    .line 1095
    :pswitch_f
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1096
    .line 1097
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1098
    .line 1099
    .line 1100
    new-instance p0, Ljava/lang/ClassCastException;

    .line 1101
    .line 1102
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 1103
    .line 1104
    .line 1105
    throw p0

    .line 1106
    :pswitch_10
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1107
    .line 1108
    check-cast p1, Ljava/lang/Boolean;

    .line 1109
    .line 1110
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 1111
    .line 1112
    .line 1113
    move-result p1

    .line 1114
    if-eq v8, p1, :cond_26

    .line 1115
    .line 1116
    goto :goto_10

    .line 1117
    :cond_26
    const-wide/16 v3, 0x2710

    .line 1118
    .line 1119
    :goto_10
    iput-wide v3, p0, Liw/v0;->a:J

    .line 1120
    .line 1121
    iget-object p1, p0, Liw/v0;->m:Liw/g4;

    .line 1122
    .line 1123
    const/16 v0, 0xc

    .line 1124
    .line 1125
    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 1126
    .line 1127
    .line 1128
    iget-object p1, p0, Liw/v0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1129
    .line 1130
    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    .line 1131
    .line 1132
    .line 1133
    move-result-object p1

    .line 1134
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 1135
    .line 1136
    .line 1137
    move-result-object p1

    .line 1138
    :goto_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 1139
    .line 1140
    .line 1141
    move-result v1

    .line 1142
    if-eqz v1, :cond_27

    .line 1143
    .line 1144
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1145
    .line 1146
    .line 1147
    move-result-object v1

    .line 1148
    check-cast v1, Liw/g;

    .line 1149
    .line 1150
    iget-object v2, p0, Liw/v0;->m:Liw/g4;

    .line 1151
    .line 1152
    invoke-virtual {v2, v0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    .line 1153
    .line 1154
    .line 1155
    move-result-object v1

    .line 1156
    iget-wide v3, p0, Liw/v0;->a:J

    .line 1157
    .line 1158
    invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1159
    .line 1160
    .line 1161
    goto :goto_11

    .line 1162
    :cond_27
    :goto_12
    return v8

    .line 1163
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_d
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_d
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
