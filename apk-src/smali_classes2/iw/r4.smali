.class public final Liw/r4;
.super Liw/o6;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"


# static fields
.field private static final zzf:Liw/r4;

.field private static volatile zzg:Liw/w7;


# instance fields
.field private zzb:Liw/r6;

.field private zze:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Liw/r4;

    .line 2
    .line 3
    invoke-direct {v0}, Liw/r4;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Liw/r4;->zzf:Liw/r4;

    .line 7
    .line 8
    const-class v1, Liw/r4;

    .line 9
    .line 10
    invoke-static {v1, v0}, Liw/o6;->j(Ljava/lang/Class;Liw/o6;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Liw/o6;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x2

    .line 5
    iput-byte v0, p0, Liw/r4;->zze:B

    .line 6
    .line 7
    sget-object v0, Liw/a8;->e:Liw/a8;

    .line 8
    .line 9
    iput-object v0, p0, Liw/r4;->zzb:Liw/r6;

    .line 10
    .line 11
    return-void
.end method

.method public static n([BLiw/e6;)Liw/r4;
    .locals 7

    .line 1
    sget-object v0, Liw/r4;->zzf:Liw/r4;

    .line 2
    .line 3
    array-length v5, p0

    .line 4
    if-nez v5, :cond_0

    .line 5
    .line 6
    goto :goto_0

    .line 7
    :cond_0
    invoke-virtual {v0}, Liw/o6;->f()Liw/o6;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    :try_start_0
    sget-object v0, Liw/z7;->c:Liw/z7;

    .line 12
    .line 13
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-virtual {v0, v1}, Liw/z7;->a(Ljava/lang/Class;)Liw/e8;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    new-instance v6, Liw/n5;

    .line 22
    .line 23
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    const/4 v4, 0x0

    .line 30
    move-object v3, p0

    .line 31
    invoke-interface/range {v1 .. v6}, Liw/e8;->f(Ljava/lang/Object;[BIILiw/n5;)V

    .line 32
    .line 33
    .line 34
    invoke-interface {v1, v2}, Liw/e8;->h(Ljava/lang/Object;)V
    :try_end_0
    .catch Liw/w6; {:try_start_0 .. :try_end_0} :catch_3
    .catch Liw/m8; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 35
    .line 36
    .line 37
    move-object v0, v2

    .line 38
    :goto_0
    if-eqz v0, :cond_2

    .line 39
    .line 40
    const/4 p0, 0x1

    .line 41
    invoke-static {v0, p0}, Liw/o6;->l(Liw/o6;Z)Z

    .line 42
    .line 43
    .line 44
    move-result p0

    .line 45
    if-eqz p0, :cond_1

    .line 46
    .line 47
    goto :goto_1

    .line 48
    :cond_1
    new-instance p0, Liw/m8;

    .line 49
    .line 50
    invoke-direct {p0}, Liw/m8;-><init>()V

    .line 51
    .line 52
    .line 53
    new-instance p1, Liw/w6;

    .line 54
    .line 55
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    throw p1

    .line 63
    :cond_2
    :goto_1
    check-cast v0, Liw/r4;

    .line 64
    .line 65
    return-object v0

    .line 66
    :catch_0
    new-instance p0, Liw/w6;

    .line 67
    .line 68
    const-string p1, "While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length."

    .line 69
    .line 70
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    throw p0

    .line 74
    :catch_1
    move-exception v0

    .line 75
    move-object p0, v0

    .line 76
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    instance-of p1, p1, Liw/w6;

    .line 81
    .line 82
    if-eqz p1, :cond_3

    .line 83
    .line 84
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    check-cast p0, Liw/w6;

    .line 89
    .line 90
    throw p0

    .line 91
    :cond_3
    new-instance p1, Liw/w6;

    .line 92
    .line 93
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v0

    .line 97
    invoke-direct {p1, v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 98
    .line 99
    .line 100
    throw p1

    .line 101
    :catch_2
    move-exception v0

    .line 102
    move-object p0, v0

    .line 103
    new-instance p1, Liw/w6;

    .line 104
    .line 105
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object p0

    .line 109
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    throw p1

    .line 113
    :catch_3
    move-exception v0

    .line 114
    move-object p0, v0

    .line 115
    throw p0
.end method

.method public static o()Liw/jb;
    .locals 3

    .line 1
    sget-object v0, Liw/r4;->zzf:Liw/r4;

    .line 2
    .line 3
    const/4 v1, 0x5

    .line 4
    const/4 v2, 0x0

    .line 5
    invoke-virtual {v0, v1, v2}, Liw/r4;->c(ILiw/o6;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Liw/l6;

    .line 10
    .line 11
    check-cast v0, Liw/jb;

    .line 12
    .line 13
    return-object v0
.end method


# virtual methods
.method public final c(ILiw/o6;)Ljava/lang/Object;
    .locals 1

    .line 1
    add-int/lit8 p1, p1, -0x1

    .line 2
    .line 3
    if-eqz p1, :cond_8

    .line 4
    .line 5
    const/4 v0, 0x2

    .line 6
    if-eq p1, v0, :cond_7

    .line 7
    .line 8
    const/4 v0, 0x3

    .line 9
    if-eq p1, v0, :cond_6

    .line 10
    .line 11
    const/4 v0, 0x4

    .line 12
    if-eq p1, v0, :cond_5

    .line 13
    .line 14
    const/4 v0, 0x5

    .line 15
    if-eq p1, v0, :cond_4

    .line 16
    .line 17
    const/4 v0, 0x6

    .line 18
    if-eq p1, v0, :cond_1

    .line 19
    .line 20
    if-nez p2, :cond_0

    .line 21
    .line 22
    const/4 p1, 0x0

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const/4 p1, 0x1

    .line 25
    :goto_0
    iput-byte p1, p0, Liw/r4;->zze:B

    .line 26
    .line 27
    const/4 p0, 0x0

    .line 28
    return-object p0

    .line 29
    :cond_1
    sget-object p0, Liw/r4;->zzg:Liw/w7;

    .line 30
    .line 31
    if-nez p0, :cond_3

    .line 32
    .line 33
    const-class p1, Liw/r4;

    .line 34
    .line 35
    monitor-enter p1

    .line 36
    :try_start_0
    sget-object p0, Liw/r4;->zzg:Liw/w7;

    .line 37
    .line 38
    if-nez p0, :cond_2

    .line 39
    .line 40
    new-instance p0, Liw/m6;

    .line 41
    .line 42
    sget-object p2, Liw/r4;->zzf:Liw/r4;

    .line 43
    .line 44
    invoke-direct {p0, p2}, Liw/m6;-><init>(Liw/o6;)V

    .line 45
    .line 46
    .line 47
    sput-object p0, Liw/r4;->zzg:Liw/w7;

    .line 48
    .line 49
    goto :goto_1

    .line 50
    :catchall_0
    move-exception p0

    .line 51
    goto :goto_2

    .line 52
    :cond_2
    :goto_1
    monitor-exit p1

    .line 53
    return-object p0

    .line 54
    :goto_2
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 55
    throw p0

    .line 56
    :cond_3
    return-object p0

    .line 57
    :cond_4
    sget-object p0, Liw/r4;->zzf:Liw/r4;

    .line 58
    .line 59
    return-object p0

    .line 60
    :cond_5
    new-instance p0, Liw/jb;

    .line 61
    .line 62
    sget-object p1, Liw/r4;->zzf:Liw/r4;

    .line 63
    .line 64
    invoke-direct {p0, p1}, Liw/l6;-><init>(Liw/o6;)V

    .line 65
    .line 66
    .line 67
    return-object p0

    .line 68
    :cond_6
    new-instance p0, Liw/r4;

    .line 69
    .line 70
    invoke-direct {p0}, Liw/r4;-><init>()V

    .line 71
    .line 72
    .line 73
    return-object p0

    .line 74
    :cond_7
    const-string p0, "zzb"

    .line 75
    .line 76
    const-class p1, Liw/p4;

    .line 77
    .line 78
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    sget-object p1, Liw/r4;->zzf:Liw/r4;

    .line 83
    .line 84
    const-string p2, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0001\u0001\u041b"

    .line 85
    .line 86
    new-instance v0, Liw/c8;

    .line 87
    .line 88
    invoke-direct {v0, p1, p2, p0}, Liw/c8;-><init>(Liw/o6;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 89
    .line 90
    .line 91
    return-object v0

    .line 92
    :cond_8
    iget-byte p0, p0, Liw/r4;->zze:B

    .line 93
    .line 94
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    return-object p0
.end method

.method public final m()Liw/r6;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/r4;->zzb:Liw/r6;

    .line 2
    .line 3
    return-object p0
.end method

.method public final p(Ljava/util/ArrayList;)V
    .locals 2

    .line 1
    iget-object v0, p0, Liw/r4;->zzb:Liw/r6;

    .line 2
    .line 3
    move-object v1, v0

    .line 4
    check-cast v1, Liw/l5;

    .line 5
    .line 6
    iget-boolean v1, v1, Liw/l5;->a:Z

    .line 7
    .line 8
    if-nez v1, :cond_0

    .line 9
    .line 10
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    add-int/2addr v1, v1

    .line 15
    invoke-interface {v0, v1}, Liw/r6;->a(I)Liw/r6;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    iput-object v0, p0, Liw/r4;->zzb:Liw/r6;

    .line 20
    .line 21
    :cond_0
    iget-object p0, p0, Liw/r4;->zzb:Liw/r6;

    .line 22
    .line 23
    invoke-static {p1, p0}, Liw/k5;->b(Ljava/lang/Iterable;Ljava/util/List;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method
