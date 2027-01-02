.class public final Liw/t3;
.super Liw/i3;
.source "r8-map-id-9da5b8f575d5afd6f1f6ea3a4cf2b9a0433c0eebdea90880d5238375d013297a"


# instance fields
.field public final b:Liw/m3;

.field public final c:Liw/c2;

.field public final d:Liw/a0;


# direct methods
.method public constructor <init>(Liw/m3;Liw/c2;Liw/a0;)V
    .locals 1

    .line 1
    const/4 v0, 0x2

    .line 2
    invoke-direct {p0, v0}, Liw/w3;-><init>(I)V

    .line 3
    .line 4
    .line 5
    iput-object p2, p0, Liw/t3;->c:Liw/c2;

    .line 6
    .line 7
    iput-object p1, p0, Liw/t3;->b:Liw/m3;

    .line 8
    .line 9
    iput-object p3, p0, Liw/t3;->d:Liw/a0;

    .line 10
    .line 11
    iget-boolean p0, p1, Liw/m3;->a:Z

    .line 12
    .line 13
    if-nez p0, :cond_0

    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 17
    .line 18
    const-string p1, "Best-effort write calls cannot pass methods that should auto-resolve missing features."

    .line 19
    .line 20
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    throw p0
.end method


# virtual methods
.method public final a(Lcom/google/android/gms/common/api/Status;)V
    .locals 1

    .line 1
    iget-object v0, p0, Liw/t3;->d:Liw/a0;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object v0, p1, Lcom/google/android/gms/common/api/Status;->c:Landroid/app/PendingIntent;

    .line 7
    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    new-instance v0, Liw/s1;

    .line 11
    .line 12
    invoke-direct {v0, p1}, Liw/f;-><init>(Lcom/google/android/gms/common/api/Status;)V

    .line 13
    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    new-instance v0, Liw/f;

    .line 17
    .line 18
    invoke-direct {v0, p1}, Liw/f;-><init>(Lcom/google/android/gms/common/api/Status;)V

    .line 19
    .line 20
    .line 21
    :goto_0
    iget-object p0, p0, Liw/t3;->c:Liw/c2;

    .line 22
    .line 23
    invoke-virtual {p0, v0}, Liw/c2;->b(Ljava/lang/Exception;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public final b(Ljava/lang/Exception;)V
    .locals 0

    .line 1
    iget-object p0, p0, Liw/t3;->c:Liw/c2;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Liw/c2;->b(Ljava/lang/Exception;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final c(Liw/z2;)V
    .locals 2

    .line 1
    iget-object v0, p0, Liw/t3;->c:Liw/c2;

    .line 2
    .line 3
    :try_start_0
    iget-object v1, p0, Liw/t3;->b:Liw/m3;

    .line 4
    .line 5
    iget-object p1, p1, Liw/z2;->b:Liw/d;

    .line 6
    .line 7
    invoke-virtual {v1, p1, v0}, Liw/m3;->a(Liw/d;Liw/c2;)V
    :try_end_0
    .catch Landroid/os/DeadObjectException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :catch_0
    move-exception p0

    .line 12
    goto :goto_0

    .line 13
    :catch_1
    move-exception p1

    .line 14
    goto :goto_1

    .line 15
    :goto_0
    invoke-virtual {v0, p0}, Liw/c2;->b(Ljava/lang/Exception;)V

    .line 16
    .line 17
    .line 18
    return-void

    .line 19
    :goto_1
    invoke-static {p1}, Liw/w3;->e(Landroid/os/RemoteException;)Lcom/google/android/gms/common/api/Status;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-virtual {p0, p1}, Liw/t3;->a(Lcom/google/android/gms/common/api/Status;)V

    .line 24
    .line 25
    .line 26
    return-void

    .line 27
    :catch_2
    move-exception p0

    .line 28
    throw p0
.end method

.method public final d(Liw/e;Z)V
    .locals 2

    .line 1
    iget-object p0, p0, Liw/t3;->c:Liw/c2;

    .line 2
    .line 3
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object p2

    .line 7
    iget-object v0, p1, Liw/e;->c:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v0, Ljava/util/Map;

    .line 10
    .line 11
    invoke-interface {v0, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    iget-object p2, p0, Liw/c2;->a:Liw/mb;

    .line 15
    .line 16
    new-instance v0, Liw/e;

    .line 17
    .line 18
    const/4 v1, 0x4

    .line 19
    invoke-direct {v0, v1, p1, p0}, Liw/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    sget-object p0, Liw/d2;->a:Liw/gb;

    .line 26
    .line 27
    new-instance p1, Liw/ga;

    .line 28
    .line 29
    invoke-direct {p1, p0, v0}, Liw/ga;-><init>(Ljava/util/concurrent/Executor;Liw/n1;)V

    .line 30
    .line 31
    .line 32
    iget-object p0, p2, Liw/mb;->b:Liw/m3;

    .line 33
    .line 34
    invoke-virtual {p0, p1}, Liw/m3;->b(Liw/ga;)V

    .line 35
    .line 36
    .line 37
    iget-object p0, p2, Liw/mb;->a:Ljava/lang/Object;

    .line 38
    .line 39
    monitor-enter p0

    .line 40
    :try_start_0
    iget-boolean p1, p2, Liw/mb;->c:Z

    .line 41
    .line 42
    if-nez p1, :cond_0

    .line 43
    .line 44
    monitor-exit p0

    .line 45
    return-void

    .line 46
    :catchall_0
    move-exception p1

    .line 47
    goto :goto_0

    .line 48
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    iget-object p0, p2, Liw/mb;->b:Liw/m3;

    .line 50
    .line 51
    invoke-virtual {p0, p2}, Liw/m3;->c(Liw/b2;)V

    .line 52
    .line 53
    .line 54
    return-void

    .line 55
    :goto_0
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 56
    throw p1
.end method

.method public final f(Liw/z2;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Liw/t3;->b:Liw/m3;

    .line 2
    .line 3
    iget-boolean p0, p0, Liw/m3;->a:Z

    .line 4
    .line 5
    return p0
.end method

.method public final g(Liw/z2;)[Liw/l0;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/t3;->b:Liw/m3;

    .line 2
    .line 3
    iget-object p0, p0, Liw/m3;->b:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast p0, [Liw/l0;

    .line 6
    .line 7
    return-object p0
.end method
