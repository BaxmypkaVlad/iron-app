.class public final synthetic Liw/y4;
.super Ljava/lang/Object;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Liw/a5;

.field public final synthetic b:Liw/q9;

.field public final synthetic c:Liw/j9;


# direct methods
.method public synthetic constructor <init>(Liw/a5;Liw/j9;Liw/q9;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Liw/y4;->a:Liw/a5;

    .line 5
    .line 6
    iput-object p2, p0, Liw/y4;->c:Liw/j9;

    .line 7
    .line 8
    iput-object p3, p0, Liw/y4;->b:Liw/q9;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 1
    iget-object v0, p0, Liw/y4;->a:Liw/a5;

    .line 2
    .line 3
    iget-object v1, p0, Liw/y4;->c:Liw/j9;

    .line 4
    .line 5
    iget-object p0, p0, Liw/y4;->b:Liw/q9;

    .line 6
    .line 7
    const-string v2, "onRequestReceived"

    .line 8
    .line 9
    invoke-virtual {v0, v2}, Liw/a5;->h(Ljava/lang/String;)Liw/o2;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    const/4 v2, 0x0

    .line 14
    const/4 v3, 0x0

    .line 15
    if-nez v0, :cond_0

    .line 16
    .line 17
    invoke-static {v1, v3, v2}, Liw/a5;->k(Liw/j9;Z[B)V

    .line 18
    .line 19
    .line 20
    return-void

    .line 21
    :cond_0
    iget-object v4, p0, Liw/q9;->d:Ljava/lang/String;

    .line 22
    .line 23
    iget-object v5, p0, Liw/q9;->b:Ljava/lang/String;

    .line 24
    .line 25
    iget-object p0, p0, Liw/q9;->c:[B

    .line 26
    .line 27
    invoke-virtual {v0, v4, v5, p0}, Liw/o2;->onRequest(Ljava/lang/String;Ljava/lang/String;[B)Liw/b2;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    if-nez p0, :cond_1

    .line 32
    .line 33
    invoke-static {v1, v3, v2}, Liw/a5;->k(Liw/j9;Z[B)V

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :cond_1
    new-instance v0, Liw/q;

    .line 38
    .line 39
    invoke-direct {v0, v1}, Liw/q;-><init>(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    check-cast p0, Liw/mb;

    .line 43
    .line 44
    sget-object v1, Liw/d2;->a:Liw/gb;

    .line 45
    .line 46
    new-instance v2, Liw/ga;

    .line 47
    .line 48
    invoke-direct {v2, v1, v0}, Liw/ga;-><init>(Ljava/util/concurrent/Executor;Liw/n1;)V

    .line 49
    .line 50
    .line 51
    iget-object v0, p0, Liw/mb;->b:Liw/m3;

    .line 52
    .line 53
    invoke-virtual {v0, v2}, Liw/m3;->b(Liw/ga;)V

    .line 54
    .line 55
    .line 56
    iget-object v0, p0, Liw/mb;->a:Ljava/lang/Object;

    .line 57
    .line 58
    monitor-enter v0

    .line 59
    :try_start_0
    iget-boolean v1, p0, Liw/mb;->c:Z

    .line 60
    .line 61
    if-nez v1, :cond_2

    .line 62
    .line 63
    monitor-exit v0

    .line 64
    return-void

    .line 65
    :catchall_0
    move-exception p0

    .line 66
    goto :goto_0

    .line 67
    :cond_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 68
    iget-object v0, p0, Liw/mb;->b:Liw/m3;

    .line 69
    .line 70
    invoke-virtual {v0, p0}, Liw/m3;->c(Liw/b2;)V

    .line 71
    .line 72
    .line 73
    return-void

    .line 74
    :goto_0
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 75
    throw p0
.end method
