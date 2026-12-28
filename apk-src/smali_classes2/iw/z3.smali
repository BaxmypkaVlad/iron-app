.class public final Liw/z3;
.super Liw/q0;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"


# static fields
.field public static final k:Liw/e;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Liw/a0;

    .line 2
    .line 3
    const/4 v1, 0x3

    .line 4
    invoke-direct {v0, v1}, Liw/a0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    new-instance v1, Liw/q2;

    .line 8
    .line 9
    const/4 v2, 0x2

    .line 10
    invoke-direct {v1, v2}, Liw/q2;-><init>(I)V

    .line 11
    .line 12
    .line 13
    new-instance v2, Liw/e;

    .line 14
    .line 15
    const-string v3, "ClientTelemetry.API"

    .line 16
    .line 17
    invoke-direct {v2, v3, v1, v0}, Liw/e;-><init>(Ljava/lang/String;Liw/z0;Liw/a0;)V

    .line 18
    .line 19
    .line 20
    sput-object v2, Liw/z3;->k:Liw/e;

    .line 21
    .line 22
    return-void
.end method


# virtual methods
.method public final b(Liw/e2;)Liw/mb;
    .locals 4

    .line 1
    new-instance v0, Liw/u1;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sget-object v1, Liw/z0;->e:Liw/l0;

    .line 7
    .line 8
    filled-new-array {v1}, [Liw/l0;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    new-instance v2, Liw/u1;

    .line 13
    .line 14
    invoke-direct {v2, p1}, Liw/u1;-><init>(Ljava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    iput-object v2, v0, Liw/u1;->a:Ljava/lang/Object;

    .line 18
    .line 19
    new-instance p1, Liw/m3;

    .line 20
    .line 21
    const/4 v2, 0x0

    .line 22
    invoke-direct {p1, v0, v1, v2}, Liw/m3;-><init>(Liw/u1;[Liw/l0;Z)V

    .line 23
    .line 24
    .line 25
    new-instance v0, Liw/c2;

    .line 26
    .line 27
    invoke-direct {v0}, Liw/c2;-><init>()V

    .line 28
    .line 29
    .line 30
    iget-object v1, p0, Liw/q0;->j:Liw/v0;

    .line 31
    .line 32
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    .line 34
    .line 35
    new-instance v2, Liw/t3;

    .line 36
    .line 37
    iget-object v3, p0, Liw/q0;->i:Liw/a0;

    .line 38
    .line 39
    invoke-direct {v2, p1, v0, v3}, Liw/t3;-><init>(Liw/m3;Liw/c2;Liw/a0;)V

    .line 40
    .line 41
    .line 42
    iget-object p1, v1, Liw/v0;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 43
    .line 44
    new-instance v3, Liw/k3;

    .line 45
    .line 46
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    .line 47
    .line 48
    .line 49
    move-result p1

    .line 50
    invoke-direct {v3, v2, p1, p0}, Liw/k3;-><init>(Liw/w3;ILiw/q0;)V

    .line 51
    .line 52
    .line 53
    iget-object p0, v1, Liw/v0;->m:Liw/g4;

    .line 54
    .line 55
    const/4 p1, 0x4

    .line 56
    invoke-virtual {p0, p1, v3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 61
    .line 62
    .line 63
    iget-object p0, v0, Liw/c2;->a:Liw/mb;

    .line 64
    .line 65
    return-object p0
.end method
