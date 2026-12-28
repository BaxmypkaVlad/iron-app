.class public final Liw/o4;
.super Liw/o6;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"


# static fields
.field private static final zzh:Liw/o4;

.field private static volatile zzi:Liw/w7;


# instance fields
.field private zzb:I

.field private zze:I

.field private zzf:Liw/m4;

.field private zzg:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Liw/o4;

    .line 2
    .line 3
    invoke-direct {v0}, Liw/o4;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Liw/o4;->zzh:Liw/o4;

    .line 7
    .line 8
    const-class v1, Liw/o4;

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
    iput-byte v0, p0, Liw/o4;->zzg:B

    .line 6
    .line 7
    const/4 v0, 0x1

    .line 8
    iput v0, p0, Liw/o4;->zze:I

    .line 9
    .line 10
    return-void
.end method

.method public static n()Liw/nb;
    .locals 3

    .line 1
    sget-object v0, Liw/o4;->zzh:Liw/o4;

    .line 2
    .line 3
    const/4 v1, 0x5

    .line 4
    const/4 v2, 0x0

    .line 5
    invoke-virtual {v0, v1, v2}, Liw/o4;->c(ILiw/o6;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Liw/l6;

    .line 10
    .line 11
    check-cast v0, Liw/nb;

    .line 12
    .line 13
    return-object v0
.end method

.method public static o()Liw/o4;
    .locals 1

    .line 1
    sget-object v0, Liw/o4;->zzh:Liw/o4;

    .line 2
    .line 3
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
    iput-byte p1, p0, Liw/o4;->zzg:B

    .line 26
    .line 27
    const/4 p0, 0x0

    .line 28
    return-object p0

    .line 29
    :cond_1
    sget-object p0, Liw/o4;->zzi:Liw/w7;

    .line 30
    .line 31
    if-nez p0, :cond_3

    .line 32
    .line 33
    const-class p1, Liw/o4;

    .line 34
    .line 35
    monitor-enter p1

    .line 36
    :try_start_0
    sget-object p0, Liw/o4;->zzi:Liw/w7;

    .line 37
    .line 38
    if-nez p0, :cond_2

    .line 39
    .line 40
    new-instance p0, Liw/m6;

    .line 41
    .line 42
    sget-object p2, Liw/o4;->zzh:Liw/o4;

    .line 43
    .line 44
    invoke-direct {p0, p2}, Liw/m6;-><init>(Liw/o6;)V

    .line 45
    .line 46
    .line 47
    sput-object p0, Liw/o4;->zzi:Liw/w7;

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
    sget-object p0, Liw/o4;->zzh:Liw/o4;

    .line 58
    .line 59
    return-object p0

    .line 60
    :cond_5
    new-instance p0, Liw/nb;

    .line 61
    .line 62
    sget-object p1, Liw/o4;->zzh:Liw/o4;

    .line 63
    .line 64
    invoke-direct {p0, p1}, Liw/l6;-><init>(Liw/o6;)V

    .line 65
    .line 66
    .line 67
    return-object p0

    .line 68
    :cond_6
    new-instance p0, Liw/o4;

    .line 69
    .line 70
    invoke-direct {p0}, Liw/o4;-><init>()V

    .line 71
    .line 72
    .line 73
    return-object p0

    .line 74
    :cond_7
    const-string p0, "zzb"

    .line 75
    .line 76
    const-string p1, "zze"

    .line 77
    .line 78
    sget-object p2, Liw/ob;->a:Liw/ob;

    .line 79
    .line 80
    const-string v0, "zzf"

    .line 81
    .line 82
    filled-new-array {p0, p1, p2, v0}, [Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    sget-object p1, Liw/o4;->zzh:Liw/o4;

    .line 87
    .line 88
    const-string p2, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0002\u0001\u1d0c\u0000\u0002\u1409\u0001"

    .line 89
    .line 90
    new-instance v0, Liw/c8;

    .line 91
    .line 92
    invoke-direct {v0, p1, p2, p0}, Liw/c8;-><init>(Liw/o6;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 93
    .line 94
    .line 95
    return-object v0

    .line 96
    :cond_8
    iget-byte p0, p0, Liw/o4;->zzg:B

    .line 97
    .line 98
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    return-object p0
.end method

.method public final m()Liw/m4;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/o4;->zzf:Liw/m4;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    invoke-static {}, Liw/m4;->H()Liw/m4;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_0
    return-object p0
.end method

.method public final synthetic p(Liw/m4;)V
    .locals 0

    .line 1
    iput-object p1, p0, Liw/o4;->zzf:Liw/m4;

    .line 2
    .line 3
    iget p1, p0, Liw/o4;->zzb:I

    .line 4
    .line 5
    or-int/lit8 p1, p1, 0x2

    .line 6
    .line 7
    iput p1, p0, Liw/o4;->zzb:I

    .line 8
    .line 9
    return-void
.end method

.method public final q()I
    .locals 0

    .line 1
    iget p0, p0, Liw/o4;->zze:I

    .line 2
    .line 3
    invoke-static {p0}, Liw/z0;->K(I)I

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
    :cond_0
    return p0
.end method

.method public final synthetic r(I)V
    .locals 0

    .line 1
    iput p1, p0, Liw/o4;->zze:I

    .line 2
    .line 3
    iget p1, p0, Liw/o4;->zzb:I

    .line 4
    .line 5
    or-int/lit8 p1, p1, 0x1

    .line 6
    .line 7
    iput p1, p0, Liw/o4;->zzb:I

    .line 8
    .line 9
    return-void
.end method
