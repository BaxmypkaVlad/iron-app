.class public final Liw/c4;
.super Ljava/lang/Object;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"

# interfaces
.implements Liw/p1;


# instance fields
.field public final synthetic a:Liw/f6;

.field public final synthetic b:Liw/c2;

.field public final synthetic c:Liw/q1;


# direct methods
.method public constructor <init>(Liw/f6;Liw/c2;Liw/q1;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Liw/c4;->a:Liw/f6;

    .line 5
    .line 6
    iput-object p2, p0, Liw/c4;->b:Liw/c2;

    .line 7
    .line 8
    iput-object p3, p0, Liw/c4;->c:Liw/q1;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final a(Lcom/google/android/gms/common/api/Status;)V
    .locals 5

    .line 1
    iget v0, p1, Lcom/google/android/gms/common/api/Status;->a:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-gtz v0, :cond_2

    .line 5
    .line 6
    iget-object p1, p0, Liw/c4;->a:Liw/f6;

    .line 7
    .line 8
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 9
    .line 10
    iget-boolean v2, p1, Lcom/google/android/gms/common/api/internal/BasePendingResult;->v:Z

    .line 11
    .line 12
    xor-int/2addr v2, v1

    .line 13
    const-string v3, "Result has already been consumed."

    .line 14
    .line 15
    invoke-static {v3, v2}, Liw/z0;->g(Ljava/lang/String;Z)V

    .line 16
    .line 17
    .line 18
    :try_start_0
    iget-object v2, p1, Lcom/google/android/gms/common/api/internal/BasePendingResult;->q:Ljava/util/concurrent/CountDownLatch;

    .line 19
    .line 20
    const-wide/16 v3, 0x0

    .line 21
    .line 22
    invoke-virtual {v2, v3, v4, v0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-nez v0, :cond_0

    .line 27
    .line 28
    sget-object v0, Lcom/google/android/gms/common/api/Status;->g:Lcom/google/android/gms/common/api/Status;

    .line 29
    .line 30
    invoke-virtual {p1, v0}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->o0(Lcom/google/android/gms/common/api/Status;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :catch_0
    sget-object v0, Lcom/google/android/gms/common/api/Status;->f:Lcom/google/android/gms/common/api/Status;

    .line 35
    .line 36
    invoke-virtual {p1, v0}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->o0(Lcom/google/android/gms/common/api/Status;)V

    .line 37
    .line 38
    .line 39
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->p0()Z

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    const-string v2, "Result is not ready."

    .line 44
    .line 45
    invoke-static {v2, v0}, Liw/z0;->g(Ljava/lang/String;Z)V

    .line 46
    .line 47
    .line 48
    iget-object v0, p1, Lcom/google/android/gms/common/api/internal/BasePendingResult;->p:Ljava/lang/Object;

    .line 49
    .line 50
    monitor-enter v0

    .line 51
    :try_start_1
    iget-boolean v2, p1, Lcom/google/android/gms/common/api/internal/BasePendingResult;->v:Z

    .line 52
    .line 53
    xor-int/2addr v2, v1

    .line 54
    const-string v3, "Result has already been consumed."

    .line 55
    .line 56
    invoke-static {v3, v2}, Liw/z0;->g(Ljava/lang/String;Z)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {p1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->p0()Z

    .line 60
    .line 61
    .line 62
    move-result v2

    .line 63
    const-string v3, "Result is not ready."

    .line 64
    .line 65
    invoke-static {v3, v2}, Liw/z0;->g(Ljava/lang/String;Z)V

    .line 66
    .line 67
    .line 68
    iget-object v2, p1, Lcom/google/android/gms/common/api/internal/BasePendingResult;->t:Liw/t1;

    .line 69
    .line 70
    const/4 v3, 0x0

    .line 71
    iput-object v3, p1, Lcom/google/android/gms/common/api/internal/BasePendingResult;->t:Liw/t1;

    .line 72
    .line 73
    iput-boolean v1, p1, Lcom/google/android/gms/common/api/internal/BasePendingResult;->v:Z

    .line 74
    .line 75
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 76
    iget-object p1, p1, Lcom/google/android/gms/common/api/internal/BasePendingResult;->s:Ljava/util/concurrent/atomic/AtomicReference;

    .line 77
    .line 78
    invoke-virtual {p1, v3}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    if-nez p1, :cond_1

    .line 83
    .line 84
    invoke-static {v2}, Liw/z0;->e(Ljava/lang/Object;)V

    .line 85
    .line 86
    .line 87
    iget-object p1, p0, Liw/c4;->b:Liw/c2;

    .line 88
    .line 89
    iget-object p0, p0, Liw/c4;->c:Liw/q1;

    .line 90
    .line 91
    invoke-interface {p0, v2}, Liw/q1;->b(Liw/t1;)Ljava/lang/Object;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    invoke-virtual {p1, p0}, Liw/c2;->a(Ljava/lang/Object;)V

    .line 96
    .line 97
    .line 98
    return-void

    .line 99
    :cond_1
    new-instance p0, Ljava/lang/ClassCastException;

    .line 100
    .line 101
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 102
    .line 103
    .line 104
    throw p0

    .line 105
    :catchall_0
    move-exception p0

    .line 106
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 107
    throw p0

    .line 108
    :cond_2
    iget-object p0, p0, Liw/c4;->b:Liw/c2;

    .line 109
    .line 110
    iget-object v0, p1, Lcom/google/android/gms/common/api/Status;->c:Landroid/app/PendingIntent;

    .line 111
    .line 112
    if-eqz v0, :cond_3

    .line 113
    .line 114
    new-instance v0, Liw/s1;

    .line 115
    .line 116
    invoke-direct {v0, p1}, Liw/f;-><init>(Lcom/google/android/gms/common/api/Status;)V

    .line 117
    .line 118
    .line 119
    goto :goto_1

    .line 120
    :cond_3
    new-instance v0, Liw/f;

    .line 121
    .line 122
    invoke-direct {v0, p1}, Liw/f;-><init>(Lcom/google/android/gms/common/api/Status;)V

    .line 123
    .line 124
    .line 125
    :goto_1
    iget-object p0, p0, Liw/c2;->a:Liw/mb;

    .line 126
    .line 127
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 128
    .line 129
    .line 130
    iget-object p1, p0, Liw/mb;->a:Ljava/lang/Object;

    .line 131
    .line 132
    monitor-enter p1

    .line 133
    :try_start_3
    invoke-virtual {p0}, Liw/mb;->c()V

    .line 134
    .line 135
    .line 136
    iput-boolean v1, p0, Liw/mb;->c:Z

    .line 137
    .line 138
    iput-object v0, p0, Liw/mb;->e:Ljava/lang/Exception;

    .line 139
    .line 140
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 141
    iget-object p1, p0, Liw/mb;->b:Liw/m3;

    .line 142
    .line 143
    invoke-virtual {p1, p0}, Liw/m3;->c(Liw/b2;)V

    .line 144
    .line 145
    .line 146
    return-void

    .line 147
    :catchall_1
    move-exception p0

    .line 148
    :try_start_4
    monitor-exit p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 149
    throw p0
.end method
