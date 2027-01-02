.class public final Liw/b3;
.super Ljava/lang/Object;
.source "r8-map-id-9da5b8f575d5afd6f1f6ea3a4cf2b9a0433c0eebdea90880d5238375d013297a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Liw/b3;->a:I

    iput-object p2, p0, Liw/b3;->c:Ljava/lang/Object;

    iput-object p3, p0, Liw/b3;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Liw/a5;Lcom/google/android/gms/common/data/DataHolder;)V
    .locals 1

    const/16 v0, 0xa

    iput v0, p0, Liw/b3;->a:I

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Liw/b3;->b:Ljava/lang/Object;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Liw/b3;->c:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Liw/a5;Liw/e5;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Liw/b3;->a:I

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Liw/b3;->b:Ljava/lang/Object;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Liw/b3;->c:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Liw/a5;Liw/ha;)V
    .locals 1

    const/4 v0, 0x5

    iput v0, p0, Liw/b3;->a:I

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Liw/b3;->b:Ljava/lang/Object;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Liw/b3;->c:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Liw/a5;Liw/j5;)V
    .locals 1

    const/4 v0, 0x6

    iput v0, p0, Liw/b3;->a:I

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Liw/b3;->b:Ljava/lang/Object;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Liw/b3;->c:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Liw/a5;Liw/q9;)V
    .locals 1

    const/16 v0, 0xb

    iput v0, p0, Liw/b3;->a:I

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Liw/b3;->b:Ljava/lang/Object;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Liw/b3;->c:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Liw/a5;Liw/t9;)V
    .locals 1

    const/4 v0, 0x7

    iput v0, p0, Liw/b3;->a:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Liw/b3;->b:Ljava/lang/Object;

    iput-object p2, p0, Liw/b3;->c:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Liw/a5;Liw/ua;)V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, Liw/b3;->a:I

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Liw/b3;->b:Ljava/lang/Object;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Liw/b3;->c:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Liw/a5;Ljava/util/ArrayList;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Liw/b3;->a:I

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Liw/b3;->b:Ljava/lang/Object;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Liw/b3;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget v0, p0, Liw/b3;->a:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    .line 1
    iget-object v0, p0, Liw/b3;->c:Ljava/lang/Object;

    check-cast v0, Liw/a5;

    const-string v1, "onMessageReceived"

    .line 2
    invoke-virtual {v0, v1}, Liw/a5;->h(Ljava/lang/String;)Liw/o2;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 3
    :cond_0
    iget-object p0, p0, Liw/b3;->b:Ljava/lang/Object;

    check-cast p0, Liw/q9;

    .line 4
    invoke-virtual {v0, p0}, Liw/o2;->onMessageReceived(Liw/g1;)V

    :goto_0
    return-void

    .line 5
    :pswitch_0
    new-instance v0, Liw/d0;

    iget-object v1, p0, Liw/b3;->b:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/gms/common/data/DataHolder;

    invoke-direct {v0, v1}, Liw/d0;-><init>(Lcom/google/android/gms/common/data/DataHolder;)V

    :try_start_0
    iget-object p0, p0, Liw/b3;->c:Ljava/lang/Object;

    check-cast p0, Liw/a5;

    const-string v1, "onDataChanged"

    .line 6
    invoke-virtual {p0, v1}, Liw/a5;->h(Ljava/lang/String;)Liw/o2;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 7
    invoke-virtual {p0, v0}, Liw/o2;->onDataChanged(Liw/d0;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_2

    .line 8
    :cond_1
    :goto_1
    invoke-virtual {v0}, Liw/j0;->c()V

    return-void

    :goto_2
    invoke-virtual {v0}, Liw/j0;->c()V

    .line 9
    throw p0

    .line 10
    :pswitch_1
    iget-object v0, p0, Liw/b3;->c:Ljava/lang/Object;

    check-cast v0, Liw/ga;

    .line 11
    iget-object v0, v0, Liw/ga;->c:Ljava/lang/Object;

    .line 12
    monitor-enter v0

    :try_start_1
    iget-object v1, p0, Liw/b3;->c:Ljava/lang/Object;

    check-cast v1, Liw/ga;

    .line 13
    iget-object v1, v1, Liw/ga;->d:Ljava/lang/Object;

    check-cast v1, Liw/l2;

    .line 14
    iget-object p0, p0, Liw/b3;->b:Ljava/lang/Object;

    check-cast p0, Liw/b2;

    invoke-virtual {p0}, Liw/b2;->a()Ljava/lang/Object;

    move-result-object p0

    iget-object v1, v1, Liw/l2;->a:Landroid/content/Context;

    check-cast p0, Liw/g0;

    invoke-static {v1, p0}, Lcom/iron/tracker/WatchLink;->b(Landroid/content/Context;Liw/g0;)V

    .line 15
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p0

    .line 16
    :pswitch_2
    iget-object v0, p0, Liw/b3;->c:Ljava/lang/Object;

    check-cast v0, Liw/ga;

    .line 17
    iget-object v0, v0, Liw/ga;->c:Ljava/lang/Object;

    .line 18
    monitor-enter v0

    :try_start_2
    iget-object v1, p0, Liw/b3;->c:Ljava/lang/Object;

    check-cast v1, Liw/ga;

    .line 19
    iget-object v1, v1, Liw/ga;->d:Ljava/lang/Object;

    check-cast v1, Liw/n1;

    .line 20
    iget-object p0, p0, Liw/b3;->b:Ljava/lang/Object;

    check-cast p0, Liw/b2;

    invoke-interface {v1, p0}, Liw/n1;->a(Liw/b2;)V

    .line 21
    monitor-exit v0

    return-void

    :catchall_2
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    throw p0

    .line 22
    :pswitch_3
    iget-object v0, p0, Liw/b3;->b:Ljava/lang/Object;

    check-cast v0, Liw/a5;

    iget-object p0, p0, Liw/b3;->c:Ljava/lang/Object;

    check-cast p0, Liw/t9;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    new-instance v1, Liw/g0;

    iget-object v2, p0, Liw/t9;->b:Lcom/google/android/gms/common/data/DataHolder;

    invoke-direct {v1, v2}, Liw/g0;-><init>(Lcom/google/android/gms/common/data/DataHolder;)V

    :try_start_3
    const-string v2, "onNodeMigrated"

    .line 24
    invoke-virtual {v0, v2}, Liw/a5;->h(Ljava/lang/String;)Liw/o2;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 25
    iget-object p0, p0, Liw/t9;->a:Ljava/lang/String;

    invoke-virtual {v0, p0, v1}, Liw/o2;->onNodeMigrated(Ljava/lang/String;Liw/g0;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p0

    goto :goto_4

    .line 26
    :cond_2
    :goto_3
    invoke-virtual {v1}, Liw/j0;->c()V

    return-void

    .line 27
    :goto_4
    :try_start_4
    invoke-virtual {v1}, Liw/j0;->c()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception v0

    .line 28
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p0

    .line 29
    :pswitch_4
    iget-object v0, p0, Liw/b3;->c:Ljava/lang/Object;

    check-cast v0, Liw/a5;

    const-string v1, "onChannelEvent"

    .line 30
    invoke-virtual {v0, v1}, Liw/a5;->h(Ljava/lang/String;)Liw/o2;

    move-result-object v0

    if-nez v0, :cond_3

    goto :goto_6

    .line 31
    :cond_3
    iget-object p0, p0, Liw/b3;->b:Ljava/lang/Object;

    check-cast p0, Liw/j5;

    .line 32
    invoke-virtual {p0, v0}, Liw/j5;->g(Liw/u;)V

    invoke-virtual {v0}, Liw/o2;->zzi()Liw/i5;

    move-result-object v0

    .line 33
    invoke-virtual {p0, v0}, Liw/j5;->g(Liw/u;)V

    :goto_6
    return-void

    .line 34
    :pswitch_5
    iget-object v0, p0, Liw/b3;->c:Ljava/lang/Object;

    check-cast v0, Liw/a5;

    const-string v1, "onEntityUpdate"

    .line 35
    invoke-virtual {v0, v1}, Liw/a5;->h(Ljava/lang/String;)Liw/o2;

    move-result-object v0

    if-nez v0, :cond_4

    goto :goto_7

    .line 36
    :cond_4
    iget-object p0, p0, Liw/b3;->b:Ljava/lang/Object;

    check-cast p0, Liw/ha;

    .line 37
    invoke-virtual {v0, p0}, Liw/o2;->onEntityUpdate(Liw/k4;)V

    :goto_7
    return-void

    .line 38
    :pswitch_6
    iget-object v0, p0, Liw/b3;->c:Ljava/lang/Object;

    check-cast v0, Liw/a5;

    const-string v1, "onNotificationReceived"

    .line 39
    invoke-virtual {v0, v1}, Liw/a5;->h(Ljava/lang/String;)Liw/o2;

    move-result-object v0

    if-nez v0, :cond_5

    goto :goto_8

    .line 40
    :cond_5
    iget-object p0, p0, Liw/b3;->b:Ljava/lang/Object;

    check-cast p0, Liw/ua;

    .line 41
    invoke-virtual {v0, p0}, Liw/o2;->onNotificationReceived(Liw/g5;)V

    :goto_8
    return-void

    .line 42
    :pswitch_7
    iget-object v0, p0, Liw/b3;->c:Ljava/lang/Object;

    check-cast v0, Liw/a5;

    const-string v1, "onConnectedCapabilityChanged"

    .line 43
    invoke-virtual {v0, v1}, Liw/a5;->h(Ljava/lang/String;)Liw/o2;

    move-result-object v0

    if-nez v0, :cond_6

    goto :goto_9

    .line 44
    :cond_6
    iget-object p0, p0, Liw/b3;->b:Ljava/lang/Object;

    check-cast p0, Liw/e5;

    .line 45
    invoke-virtual {v0, p0}, Liw/o2;->onCapabilityChanged(Liw/s;)V

    :goto_9
    return-void

    .line 46
    :pswitch_8
    iget-object v0, p0, Liw/b3;->c:Ljava/lang/Object;

    check-cast v0, Liw/a5;

    const-string v1, "onConnectedNodes"

    .line 47
    invoke-virtual {v0, v1}, Liw/a5;->h(Ljava/lang/String;)Liw/o2;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_a

    .line 48
    :cond_7
    iget-object p0, p0, Liw/b3;->b:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    .line 49
    invoke-virtual {v0, p0}, Liw/o2;->onConnectedNodes(Ljava/util/List;)V

    :goto_a
    return-void

    .line 50
    :pswitch_9
    iget-object v0, p0, Liw/b3;->c:Ljava/lang/Object;

    check-cast v0, Liw/l3;

    iget-object p0, p0, Liw/b3;->b:Ljava/lang/Object;

    check-cast p0, Liw/x3;

    .line 51
    iget-object v2, p0, Liw/x3;->b:Liw/y;

    .line 52
    iget v3, v2, Liw/y;->b:I

    if-nez v3, :cond_d

    .line 53
    iget-object p0, p0, Liw/x3;->c:Liw/h4;

    .line 54
    invoke-static {p0}, Liw/z0;->e(Ljava/lang/Object;)V

    .line 55
    iget-object v2, p0, Liw/h4;->c:Liw/y;

    .line 56
    iget v3, v2, Liw/y;->b:I

    if-nez v3, :cond_c

    .line 57
    iget-object v2, v0, Liw/l3;->h:Liw/c3;

    .line 58
    iget-object p0, p0, Liw/h4;->b:Landroid/os/IBinder;

    if-nez p0, :cond_8

    move-object v3, v1

    goto :goto_b

    :cond_8
    sget v3, Liw/b;->b:I

    .line 59
    const-string v3, "com.google.android.gms.common.internal.IAccountAccessor"

    invoke-interface {p0, v3}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v3

    instance-of v4, v3, Liw/y0;

    if-eqz v4, :cond_9

    .line 60
    check-cast v3, Liw/y0;

    goto :goto_b

    :cond_9
    new-instance v3, Liw/fb;

    invoke-direct {v3, p0}, Liw/fb;-><init>(Landroid/os/IBinder;)V

    .line 61
    :goto_b
    iget-object p0, v0, Liw/l3;->e:Ljava/util/Set;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v3, :cond_b

    if-nez p0, :cond_a

    goto :goto_c

    .line 62
    :cond_a
    iput-object v3, v2, Liw/c3;->c:Liw/y0;

    iput-object p0, v2, Liw/c3;->d:Ljava/util/Set;

    .line 63
    iget-boolean v1, v2, Liw/c3;->e:Z

    if-eqz v1, :cond_e

    iget-object v1, v2, Liw/c3;->a:Liw/d;

    invoke-interface {v1, v3, p0}, Liw/d;->l(Liw/y0;Ljava/util/Set;)V

    goto :goto_d

    .line 64
    :cond_b
    :goto_c
    new-instance p0, Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    const-string v3, "GoogleApiManager"

    const-string v4, "Received null response from onSignInSuccess"

    invoke-static {v3, v4, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 65
    new-instance p0, Liw/y;

    const/4 v3, 0x4

    .line 66
    invoke-direct {p0, v3, v1, v1}, Liw/y;-><init>(ILandroid/app/PendingIntent;Ljava/lang/String;)V

    .line 67
    invoke-virtual {v2, p0}, Liw/c3;->a(Liw/y;)V

    goto :goto_d

    .line 68
    :cond_c
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/Exception;

    invoke-direct {v1}, Ljava/lang/Exception;-><init>()V

    const-string v3, "Sign-in succeeded with resolve account failure: "

    const-string v4, "SignInCoordinator"

    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object p0, v0, Liw/l3;->h:Liw/c3;

    .line 69
    invoke-virtual {p0, v2}, Liw/c3;->a(Liw/y;)V

    iget-object p0, v0, Liw/l3;->g:Liw/x1;

    .line 70
    invoke-interface {p0}, Liw/d;->i()V

    goto :goto_e

    .line 71
    :cond_d
    iget-object p0, v0, Liw/l3;->h:Liw/c3;

    .line 72
    invoke-virtual {p0, v2}, Liw/c3;->a(Liw/y;)V

    .line 73
    :cond_e
    :goto_d
    iget-object p0, v0, Liw/l3;->g:Liw/x1;

    .line 74
    invoke-interface {p0}, Liw/d;->i()V

    :goto_e
    return-void

    .line 75
    :pswitch_a
    iget-object v0, p0, Liw/b3;->b:Ljava/lang/Object;

    check-cast v0, Liw/y;

    iget-object p0, p0, Liw/b3;->c:Ljava/lang/Object;

    check-cast p0, Liw/c3;

    iget-object v2, p0, Liw/c3;->a:Liw/d;

    iget-object v3, p0, Liw/c3;->f:Liw/v0;

    .line 76
    iget-object v3, v3, Liw/v0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 77
    iget-object v4, p0, Liw/c3;->b:Liw/g;

    .line 78
    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Liw/z2;

    if-nez v3, :cond_f

    goto :goto_f

    .line 79
    :cond_f
    iget v4, v0, Liw/y;->b:I

    if-nez v4, :cond_11

    const/4 v0, 0x1

    .line 80
    iput-boolean v0, p0, Liw/c3;->e:Z

    .line 81
    invoke-interface {v2}, Liw/d;->k()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 82
    iget-boolean v0, p0, Liw/c3;->e:Z

    if-eqz v0, :cond_12

    iget-object v0, p0, Liw/c3;->c:Liw/y0;

    if-eqz v0, :cond_12

    iget-object p0, p0, Liw/c3;->d:Ljava/util/Set;

    invoke-interface {v2, v0, p0}, Liw/d;->l(Liw/y0;Ljava/util/Set;)V

    goto :goto_f

    .line 83
    :cond_10
    :try_start_5
    invoke-interface {v2}, Liw/d;->g()Ljava/util/Set;

    move-result-object p0

    .line 84
    invoke-interface {v2, v1, p0}, Liw/d;->l(Liw/y0;Ljava/util/Set;)V
    :try_end_5
    .catch Ljava/lang/SecurityException; {:try_start_5 .. :try_end_5} :catch_0

    goto :goto_f

    :catch_0
    move-exception p0

    .line 85
    const-string v0, "GoogleApiManager"

    const-string v4, "Failed to get service from broker. "

    .line 86
    invoke-static {v0, v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string p0, "Failed to get service from broker."

    .line 87
    invoke-interface {v2, p0}, Liw/d;->j(Ljava/lang/String;)V

    new-instance p0, Liw/y;

    const/16 v0, 0xa

    .line 88
    invoke-direct {p0, v0, v1, v1}, Liw/y;-><init>(ILandroid/app/PendingIntent;Ljava/lang/String;)V

    .line 89
    invoke-virtual {v3, p0, v1}, Liw/z2;->o(Liw/y;Ljava/lang/RuntimeException;)V

    goto :goto_f

    .line 90
    :cond_11
    invoke-virtual {v3, v0, v1}, Liw/z2;->o(Liw/y;Ljava/lang/RuntimeException;)V

    :cond_12
    :goto_f
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
