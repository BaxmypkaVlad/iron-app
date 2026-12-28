.class public final Liw/m4;
.super Liw/o6;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"


# static fields
.field private static final zzt:Liw/m4;

.field private static volatile zzu:Liw/w7;


# instance fields
.field private zzb:I

.field private zze:Liw/w5;

.field private zzf:Ljava/lang/String;

.field private zzg:D

.field private zzh:F

.field private zzi:J

.field private zzj:I

.field private zzk:I

.field private zzl:Z

.field private zzm:Liw/r6;

.field private zzn:Liw/r6;

.field private zzo:Liw/r6;

.field private zzp:Liw/q6;

.field private zzq:Liw/p6;

.field private zzr:J

.field private zzs:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Liw/m4;

    .line 2
    .line 3
    invoke-direct {v0}, Liw/m4;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Liw/m4;->zzt:Liw/m4;

    .line 7
    .line 8
    const-class v1, Liw/m4;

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
    iput-byte v0, p0, Liw/m4;->zzs:B

    .line 6
    .line 7
    sget-object v0, Liw/w5;->b:Liw/v5;

    .line 8
    .line 9
    iput-object v0, p0, Liw/m4;->zze:Liw/w5;

    .line 10
    .line 11
    const-string v0, ""

    .line 12
    .line 13
    iput-object v0, p0, Liw/m4;->zzf:Ljava/lang/String;

    .line 14
    .line 15
    sget-object v0, Liw/a8;->e:Liw/a8;

    .line 16
    .line 17
    iput-object v0, p0, Liw/m4;->zzm:Liw/r6;

    .line 18
    .line 19
    iput-object v0, p0, Liw/m4;->zzn:Liw/r6;

    .line 20
    .line 21
    iput-object v0, p0, Liw/m4;->zzo:Liw/r6;

    .line 22
    .line 23
    sget-object v0, Liw/e7;->e:Liw/e7;

    .line 24
    .line 25
    iput-object v0, p0, Liw/m4;->zzp:Liw/q6;

    .line 26
    .line 27
    sget-object v0, Liw/i6;->e:Liw/i6;

    .line 28
    .line 29
    iput-object v0, p0, Liw/m4;->zzq:Liw/p6;

    .line 30
    .line 31
    return-void
.end method

.method public static G()Liw/rb;
    .locals 3

    .line 1
    sget-object v0, Liw/m4;->zzt:Liw/m4;

    .line 2
    .line 3
    const/4 v1, 0x5

    .line 4
    const/4 v2, 0x0

    .line 5
    invoke-virtual {v0, v1, v2}, Liw/m4;->c(ILiw/o6;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Liw/l6;

    .line 10
    .line 11
    check-cast v0, Liw/rb;

    .line 12
    .line 13
    return-object v0
.end method

.method public static H()Liw/m4;
    .locals 1

    .line 1
    sget-object v0, Liw/m4;->zzt:Liw/m4;

    .line 2
    .line 3
    return-object v0
.end method


# virtual methods
.method public final A()Liw/r6;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/m4;->zzn:Liw/r6;

    .line 2
    .line 3
    return-object p0
.end method

.method public final B()I
    .locals 0

    .line 1
    iget-object p0, p0, Liw/m4;->zzn:Liw/r6;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final C()Liw/r6;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/m4;->zzo:Liw/r6;

    .line 2
    .line 3
    return-object p0
.end method

.method public final D()Liw/q6;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/m4;->zzp:Liw/q6;

    .line 2
    .line 3
    return-object p0
.end method

.method public final E()Liw/p6;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/m4;->zzq:Liw/p6;

    .line 2
    .line 3
    return-object p0
.end method

.method public final F()J
    .locals 2

    .line 1
    iget-wide v0, p0, Liw/m4;->zzr:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public final synthetic I(Liw/v5;)V
    .locals 1

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget v0, p0, Liw/m4;->zzb:I

    .line 5
    .line 6
    or-int/lit8 v0, v0, 0x1

    .line 7
    .line 8
    iput v0, p0, Liw/m4;->zzb:I

    .line 9
    .line 10
    iput-object p1, p0, Liw/m4;->zze:Liw/w5;

    .line 11
    .line 12
    return-void
.end method

.method public final synthetic J(Ljava/lang/String;)V
    .locals 1

    .line 1
    iget v0, p0, Liw/m4;->zzb:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Liw/m4;->zzb:I

    .line 6
    .line 7
    iput-object p1, p0, Liw/m4;->zzf:Ljava/lang/String;

    .line 8
    .line 9
    return-void
.end method

.method public final synthetic K(D)V
    .locals 1

    .line 1
    iget v0, p0, Liw/m4;->zzb:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    iput v0, p0, Liw/m4;->zzb:I

    .line 6
    .line 7
    iput-wide p1, p0, Liw/m4;->zzg:D

    .line 8
    .line 9
    return-void
.end method

.method public final synthetic L(F)V
    .locals 1

    .line 1
    iget v0, p0, Liw/m4;->zzb:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x8

    .line 4
    .line 5
    iput v0, p0, Liw/m4;->zzb:I

    .line 6
    .line 7
    iput p1, p0, Liw/m4;->zzh:F

    .line 8
    .line 9
    return-void
.end method

.method public final synthetic M(J)V
    .locals 1

    .line 1
    iget v0, p0, Liw/m4;->zzb:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x10

    .line 4
    .line 5
    iput v0, p0, Liw/m4;->zzb:I

    .line 6
    .line 7
    iput-wide p1, p0, Liw/m4;->zzi:J

    .line 8
    .line 9
    return-void
.end method

.method public final synthetic N(I)V
    .locals 1

    .line 1
    iget v0, p0, Liw/m4;->zzb:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x20

    .line 4
    .line 5
    iput v0, p0, Liw/m4;->zzb:I

    .line 6
    .line 7
    iput p1, p0, Liw/m4;->zzj:I

    .line 8
    .line 9
    return-void
.end method

.method public final synthetic O(I)V
    .locals 1

    .line 1
    iget v0, p0, Liw/m4;->zzb:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x40

    .line 4
    .line 5
    iput v0, p0, Liw/m4;->zzb:I

    .line 6
    .line 7
    iput p1, p0, Liw/m4;->zzk:I

    .line 8
    .line 9
    return-void
.end method

.method public final synthetic P(Z)V
    .locals 1

    .line 1
    iget v0, p0, Liw/m4;->zzb:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x80

    .line 4
    .line 5
    iput v0, p0, Liw/m4;->zzb:I

    .line 6
    .line 7
    iput-boolean p1, p0, Liw/m4;->zzl:Z

    .line 8
    .line 9
    return-void
.end method

.method public final Q(Ljava/util/List;)V
    .locals 2

    .line 1
    iget-object v0, p0, Liw/m4;->zzm:Liw/r6;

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
    iput-object v0, p0, Liw/m4;->zzm:Liw/r6;

    .line 20
    .line 21
    :cond_0
    iget-object p0, p0, Liw/m4;->zzm:Liw/r6;

    .line 22
    .line 23
    invoke-static {p1, p0}, Liw/k5;->b(Ljava/lang/Iterable;Ljava/util/List;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public final c(ILiw/o6;)Ljava/lang/Object;
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    add-int/lit8 v1, p1, -0x1

    .line 4
    .line 5
    if-eqz v1, :cond_8

    .line 6
    .line 7
    const/4 v2, 0x2

    .line 8
    if-eq v1, v2, :cond_7

    .line 9
    .line 10
    const/4 v2, 0x3

    .line 11
    if-eq v1, v2, :cond_6

    .line 12
    .line 13
    const/4 v2, 0x4

    .line 14
    if-eq v1, v2, :cond_5

    .line 15
    .line 16
    const/4 v2, 0x5

    .line 17
    if-eq v1, v2, :cond_4

    .line 18
    .line 19
    const/4 v2, 0x6

    .line 20
    if-eq v1, v2, :cond_1

    .line 21
    .line 22
    if-nez p2, :cond_0

    .line 23
    .line 24
    const/4 v1, 0x0

    .line 25
    goto :goto_0

    .line 26
    :cond_0
    const/4 v1, 0x1

    .line 27
    :goto_0
    iput-byte v1, v0, Liw/m4;->zzs:B

    .line 28
    .line 29
    const/4 v0, 0x0

    .line 30
    return-object v0

    .line 31
    :cond_1
    sget-object v0, Liw/m4;->zzu:Liw/w7;

    .line 32
    .line 33
    if-nez v0, :cond_3

    .line 34
    .line 35
    const-class v1, Liw/m4;

    .line 36
    .line 37
    monitor-enter v1

    .line 38
    :try_start_0
    sget-object v0, Liw/m4;->zzu:Liw/w7;

    .line 39
    .line 40
    if-nez v0, :cond_2

    .line 41
    .line 42
    new-instance v0, Liw/m6;

    .line 43
    .line 44
    sget-object v2, Liw/m4;->zzt:Liw/m4;

    .line 45
    .line 46
    invoke-direct {v0, v2}, Liw/m6;-><init>(Liw/o6;)V

    .line 47
    .line 48
    .line 49
    sput-object v0, Liw/m4;->zzu:Liw/w7;

    .line 50
    .line 51
    goto :goto_1

    .line 52
    :catchall_0
    move-exception v0

    .line 53
    goto :goto_2

    .line 54
    :cond_2
    :goto_1
    monitor-exit v1

    .line 55
    return-object v0

    .line 56
    :goto_2
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    throw v0

    .line 58
    :cond_3
    return-object v0

    .line 59
    :cond_4
    sget-object v0, Liw/m4;->zzt:Liw/m4;

    .line 60
    .line 61
    return-object v0

    .line 62
    :cond_5
    new-instance v0, Liw/rb;

    .line 63
    .line 64
    sget-object v1, Liw/m4;->zzt:Liw/m4;

    .line 65
    .line 66
    invoke-direct {v0, v1}, Liw/l6;-><init>(Liw/o6;)V

    .line 67
    .line 68
    .line 69
    return-object v0

    .line 70
    :cond_6
    new-instance v0, Liw/m4;

    .line 71
    .line 72
    invoke-direct {v0}, Liw/m4;-><init>()V

    .line 73
    .line 74
    .line 75
    return-object v0

    .line 76
    :cond_7
    const-string v2, "zzb"

    .line 77
    .line 78
    const-string v3, "zze"

    .line 79
    .line 80
    const-string v4, "zzf"

    .line 81
    .line 82
    const-string v5, "zzg"

    .line 83
    .line 84
    const-string v6, "zzh"

    .line 85
    .line 86
    const-string v7, "zzi"

    .line 87
    .line 88
    const-string v8, "zzj"

    .line 89
    .line 90
    const-string v9, "zzk"

    .line 91
    .line 92
    const-string v10, "zzl"

    .line 93
    .line 94
    const-string v11, "zzm"

    .line 95
    .line 96
    const-class v12, Liw/p4;

    .line 97
    .line 98
    const-string v13, "zzn"

    .line 99
    .line 100
    const-class v14, Liw/o4;

    .line 101
    .line 102
    const-string v15, "zzo"

    .line 103
    .line 104
    const-string v16, "zzp"

    .line 105
    .line 106
    const-string v17, "zzr"

    .line 107
    .line 108
    const-string v18, "zzq"

    .line 109
    .line 110
    filled-new-array/range {v2 .. v18}, [Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object v0

    .line 114
    sget-object v1, Liw/m4;->zzt:Liw/m4;

    .line 115
    .line 116
    const-string v2, "\u0001\u000e\u0000\u0001\u0001\u000e\u000e\u0000\u0005\u0002\u0001\u100a\u0000\u0002\u1008\u0001\u0003\u1000\u0002\u0004\u1001\u0003\u0005\u1002\u0004\u0006\u1004\u0005\u0007\u100f\u0006\u0008\u1007\u0007\t\u041b\n\u041b\u000b\u001a\u000c\u0014\r\u1002\u0008\u000e\u0013"

    .line 117
    .line 118
    new-instance v3, Liw/c8;

    .line 119
    .line 120
    invoke-direct {v3, v1, v2, v0}, Liw/c8;-><init>(Liw/o6;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 121
    .line 122
    .line 123
    return-object v3

    .line 124
    :cond_8
    iget-byte v0, v0, Liw/m4;->zzs:B

    .line 125
    .line 126
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 127
    .line 128
    .line 129
    move-result-object v0

    .line 130
    return-object v0
.end method

.method public final m(Liw/o4;)V
    .locals 2

    .line 1
    iget-object v0, p0, Liw/m4;->zzn:Liw/r6;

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
    iput-object v0, p0, Liw/m4;->zzn:Liw/r6;

    .line 20
    .line 21
    :cond_0
    iget-object p0, p0, Liw/m4;->zzn:Liw/r6;

    .line 22
    .line 23
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public final n(Ljava/util/List;)V
    .locals 2

    .line 1
    iget-object v0, p0, Liw/m4;->zzo:Liw/r6;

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
    iput-object v0, p0, Liw/m4;->zzo:Liw/r6;

    .line 20
    .line 21
    :cond_0
    iget-object p0, p0, Liw/m4;->zzo:Liw/r6;

    .line 22
    .line 23
    invoke-static {p1, p0}, Liw/k5;->b(Ljava/lang/Iterable;Ljava/util/List;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public final o(Ljava/util/ArrayList;)V
    .locals 2

    .line 1
    iget-object v0, p0, Liw/m4;->zzp:Liw/q6;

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
    check-cast v0, Liw/e7;

    .line 11
    .line 12
    iget v1, v0, Liw/e7;->c:I

    .line 13
    .line 14
    add-int/2addr v1, v1

    .line 15
    invoke-virtual {v0, v1}, Liw/e7;->c(I)Liw/e7;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    iput-object v0, p0, Liw/m4;->zzp:Liw/q6;

    .line 20
    .line 21
    :cond_0
    iget-object p0, p0, Liw/m4;->zzp:Liw/q6;

    .line 22
    .line 23
    invoke-static {p1, p0}, Liw/k5;->b(Ljava/lang/Iterable;Ljava/util/List;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public final p(Ljava/util/ArrayList;)V
    .locals 2

    .line 1
    iget-object v0, p0, Liw/m4;->zzq:Liw/p6;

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
    check-cast v0, Liw/i6;

    .line 11
    .line 12
    iget v1, v0, Liw/i6;->c:I

    .line 13
    .line 14
    add-int/2addr v1, v1

    .line 15
    invoke-virtual {v0, v1}, Liw/i6;->c(I)Liw/i6;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    iput-object v0, p0, Liw/m4;->zzq:Liw/p6;

    .line 20
    .line 21
    :cond_0
    iget-object p0, p0, Liw/m4;->zzq:Liw/p6;

    .line 22
    .line 23
    invoke-static {p1, p0}, Liw/k5;->b(Ljava/lang/Iterable;Ljava/util/List;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public final synthetic q(J)V
    .locals 1

    .line 1
    iget v0, p0, Liw/m4;->zzb:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x100

    .line 4
    .line 5
    iput v0, p0, Liw/m4;->zzb:I

    .line 6
    .line 7
    iput-wide p1, p0, Liw/m4;->zzr:J

    .line 8
    .line 9
    return-void
.end method

.method public final r()Liw/w5;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/m4;->zze:Liw/w5;

    .line 2
    .line 3
    return-object p0
.end method

.method public final s()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/m4;->zzf:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final t()D
    .locals 2

    .line 1
    iget-wide v0, p0, Liw/m4;->zzg:D

    .line 2
    .line 3
    return-wide v0
.end method

.method public final u()F
    .locals 0

    .line 1
    iget p0, p0, Liw/m4;->zzh:F

    .line 2
    .line 3
    return p0
.end method

.method public final v()J
    .locals 2

    .line 1
    iget-wide v0, p0, Liw/m4;->zzi:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public final w()I
    .locals 0

    .line 1
    iget p0, p0, Liw/m4;->zzj:I

    .line 2
    .line 3
    return p0
.end method

.method public final x()I
    .locals 0

    .line 1
    iget p0, p0, Liw/m4;->zzk:I

    .line 2
    .line 3
    return p0
.end method

.method public final y()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Liw/m4;->zzl:Z

    .line 2
    .line 3
    return p0
.end method

.method public final z()Liw/r6;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/m4;->zzm:Liw/r6;

    .line 2
    .line 3
    return-object p0
.end method
