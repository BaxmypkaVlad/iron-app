.class public final Liw/z7;
.super Ljava/lang/Object;
.source "r8-map-id-9da5b8f575d5afd6f1f6ea3a4cf2b9a0433c0eebdea90880d5238375d013297a"


# static fields
.field public static final c:Liw/z7;


# instance fields
.field public final a:Liw/u1;

.field public final b:Ljava/util/concurrent/ConcurrentHashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Liw/z7;

    .line 2
    .line 3
    invoke-direct {v0}, Liw/z7;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Liw/z7;->c:Liw/z7;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Liw/z7;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 10
    .line 11
    new-instance v0, Liw/u1;

    .line 12
    .line 13
    const/4 v1, 0x1

    .line 14
    invoke-direct {v0, v1}, Liw/u1;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object v0, p0, Liw/z7;->a:Liw/u1;

    .line 18
    .line 19
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Class;)Liw/e8;
    .locals 4

    .line 1
    iget-object v0, p0, Liw/z7;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    if-nez v1, :cond_4

    .line 8
    .line 9
    iget-object p0, p0, Liw/z7;->a:Liw/u1;

    .line 10
    .line 11
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    sget-object v1, Liw/f8;->a:Liw/a0;

    .line 15
    .line 16
    const-class v1, Liw/o6;

    .line 17
    .line 18
    invoke-virtual {v1, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    if-nez v1, :cond_0

    .line 23
    .line 24
    sget v1, Liw/m5;->a:I

    .line 25
    .line 26
    :cond_0
    iget-object p0, p0, Liw/u1;->a:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast p0, Liw/u1;

    .line 29
    .line 30
    invoke-virtual {p0, p1}, Liw/u1;->c(Ljava/lang/Class;)Liw/c8;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    iget v1, p0, Liw/c8;->d:I

    .line 35
    .line 36
    const/4 v2, 0x2

    .line 37
    and-int/2addr v1, v2

    .line 38
    if-ne v1, v2, :cond_1

    .line 39
    .line 40
    sget v1, Liw/m5;->a:I

    .line 41
    .line 42
    sget-object v1, Liw/f8;->a:Liw/a0;

    .line 43
    .line 44
    sget-object v2, Liw/g6;->a:Liw/a0;

    .line 45
    .line 46
    iget-object p0, p0, Liw/c8;->a:Liw/k5;

    .line 47
    .line 48
    new-instance v2, Liw/t7;

    .line 49
    .line 50
    invoke-direct {v2, v1, p0}, Liw/t7;-><init>(Liw/a0;Liw/k5;)V

    .line 51
    .line 52
    .line 53
    goto :goto_1

    .line 54
    :cond_1
    sget v1, Liw/m5;->a:I

    .line 55
    .line 56
    sget v1, Liw/v7;->a:I

    .line 57
    .line 58
    sget v1, Liw/b7;->a:I

    .line 59
    .line 60
    sget-object v1, Liw/f8;->a:Liw/a0;

    .line 61
    .line 62
    invoke-virtual {p0}, Liw/c8;->a()I

    .line 63
    .line 64
    .line 65
    move-result v2

    .line 66
    add-int/lit8 v2, v2, -0x1

    .line 67
    .line 68
    const/4 v3, 0x1

    .line 69
    if-eq v2, v3, :cond_2

    .line 70
    .line 71
    sget-object v2, Liw/g6;->a:Liw/a0;

    .line 72
    .line 73
    goto :goto_0

    .line 74
    :cond_2
    const/4 v2, 0x0

    .line 75
    :goto_0
    sget v3, Liw/l7;->a:I

    .line 76
    .line 77
    invoke-static {p0, v1, v2}, Liw/r7;->x(Liw/c8;Liw/a0;Liw/a0;)Liw/r7;

    .line 78
    .line 79
    .line 80
    move-result-object v2

    .line 81
    :goto_1
    invoke-virtual {v0, p1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    check-cast p0, Liw/e8;

    .line 86
    .line 87
    if-eqz p0, :cond_3

    .line 88
    .line 89
    return-object p0

    .line 90
    :cond_3
    return-object v2

    .line 91
    :cond_4
    check-cast v1, Liw/e8;

    .line 92
    .line 93
    return-object v1
.end method
