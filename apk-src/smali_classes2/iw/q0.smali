.class public abstract Liw/q0;
.super Ljava/lang/Object;
.source "r8-map-id-9da5b8f575d5afd6f1f6ea3a4cf2b9a0433c0eebdea90880d5238375d013297a"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:Liw/e;

.field public final d:Liw/c;

.field public final e:Liw/g;

.field public final f:Landroid/os/Looper;

.field public final g:I

.field public final h:Liw/d3;

.field public final i:Liw/a0;

.field public final j:Liw/v0;


# direct methods
.method public constructor <init>(Landroid/content/Context;Liw/e;Liw/c;Liw/p0;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "Null context is not permitted."

    .line 5
    .line 6
    invoke-static {p1, v0}, Liw/z0;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    const-string v0, "Api must not be null."

    .line 10
    .line 11
    invoke-static {p2, v0}, Liw/z0;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    const-string v0, "Settings must not be null; use Settings.DEFAULT_SETTINGS instead."

    .line 15
    .line 16
    invoke-static {p4, v0}, Liw/z0;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    const-string v1, "The provided context did not have an application context."

    .line 24
    .line 25
    invoke-static {v0, v1}, Liw/z0;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    iput-object v0, p0, Liw/q0;->a:Landroid/content/Context;

    .line 29
    .line 30
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 31
    .line 32
    const/16 v2, 0x1e

    .line 33
    .line 34
    if-lt v1, v2, :cond_0

    .line 35
    .line 36
    invoke-static {p1}, Liw/o0;->a(Landroid/content/Context;)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    goto :goto_0

    .line 41
    :cond_0
    const/4 p1, 0x0

    .line 42
    :goto_0
    iput-object p1, p0, Liw/q0;->b:Ljava/lang/String;

    .line 43
    .line 44
    iput-object p2, p0, Liw/q0;->c:Liw/e;

    .line 45
    .line 46
    iput-object p3, p0, Liw/q0;->d:Liw/c;

    .line 47
    .line 48
    iget-object v1, p4, Liw/p0;->b:Landroid/os/Looper;

    .line 49
    .line 50
    iput-object v1, p0, Liw/q0;->f:Landroid/os/Looper;

    .line 51
    .line 52
    new-instance v1, Liw/g;

    .line 53
    .line 54
    invoke-direct {v1, p2, p3, p1}, Liw/g;-><init>(Liw/e;Liw/c;Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    iput-object v1, p0, Liw/q0;->e:Liw/g;

    .line 58
    .line 59
    new-instance p1, Liw/d3;

    .line 60
    .line 61
    invoke-direct {p1, p0}, Liw/d3;-><init>(Liw/q0;)V

    .line 62
    .line 63
    .line 64
    iput-object p1, p0, Liw/q0;->h:Liw/d3;

    .line 65
    .line 66
    invoke-static {v0}, Liw/v0;->d(Landroid/content/Context;)Liw/v0;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    iput-object p1, p0, Liw/q0;->j:Liw/v0;

    .line 71
    .line 72
    iget-object p2, p1, Liw/v0;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 73
    .line 74
    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    .line 75
    .line 76
    .line 77
    move-result p2

    .line 78
    iput p2, p0, Liw/q0;->g:I

    .line 79
    .line 80
    iget-object p2, p4, Liw/p0;->a:Liw/a0;

    .line 81
    .line 82
    iput-object p2, p0, Liw/q0;->i:Liw/a0;

    .line 83
    .line 84
    iget-object p1, p1, Liw/v0;->m:Liw/g4;

    .line 85
    .line 86
    const/4 p2, 0x7

    .line 87
    invoke-virtual {p1, p2, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    invoke-virtual {p1, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 92
    .line 93
    .line 94
    return-void
.end method


# virtual methods
.method public final a()Liw/w;
    .locals 3

    .line 1
    new-instance v0, Liw/w;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Liw/w;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sget-object v1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 8
    .line 9
    iget-object v2, v0, Liw/w;->c:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v2, Liw/n;

    .line 12
    .line 13
    if-nez v2, :cond_0

    .line 14
    .line 15
    new-instance v2, Liw/n;

    .line 16
    .line 17
    invoke-direct {v2}, Liw/n;-><init>()V

    .line 18
    .line 19
    .line 20
    iput-object v2, v0, Liw/w;->c:Ljava/lang/Object;

    .line 21
    .line 22
    :cond_0
    iget-object v2, v0, Liw/w;->c:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast v2, Liw/n;

    .line 25
    .line 26
    invoke-virtual {v2, v1}, Liw/n;->addAll(Ljava/util/Collection;)Z

    .line 27
    .line 28
    .line 29
    iget-object p0, p0, Liw/q0;->a:Landroid/content/Context;

    .line 30
    .line 31
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    iput-object v1, v0, Liw/w;->d:Ljava/lang/Object;

    .line 40
    .line 41
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    iput-object p0, v0, Liw/w;->b:Ljava/lang/String;

    .line 46
    .line 47
    return-object v0
.end method
