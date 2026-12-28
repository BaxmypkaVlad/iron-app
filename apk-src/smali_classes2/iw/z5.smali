.class public final Liw/z5;
.super Liw/z0;
.source "r8-map-id-9da5b8f575d5afd6f1f6ea3a4cf2b9a0433c0eebdea90880d5238375d013297a"


# static fields
.field public static final t:Z


# instance fields
.field public p:Liw/q;

.field public final q:[B

.field public final r:I

.field public s:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    sget-boolean v0, Liw/w8;->d:Z

    .line 2
    .line 3
    sput-boolean v0, Liw/z5;->t:Z

    .line 4
    .line 5
    return-void
.end method

.method public constructor <init>([BI)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    array-length v0, p1

    .line 5
    sub-int v1, v0, p2

    .line 6
    .line 7
    or-int/2addr v1, p2

    .line 8
    if-ltz v1, :cond_0

    .line 9
    .line 10
    iput-object p1, p0, Liw/z5;->q:[B

    .line 11
    .line 12
    const/4 p1, 0x0

    .line 13
    iput p1, p0, Liw/z5;->s:I

    .line 14
    .line 15
    iput p2, p0, Liw/z5;->r:I

    .line 16
    .line 17
    return-void

    .line 18
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 19
    .line 20
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 21
    .line 22
    new-instance p1, Ljava/lang/StringBuilder;

    .line 23
    .line 24
    const-string v1, "Array range is invalid. Buffer.length="

    .line 25
    .line 26
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    const-string v0, ", offset=0, length="

    .line 33
    .line 34
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    throw p0
.end method

.method public static y0(I)I
    .locals 0

    .line 1
    invoke-static {p0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    mul-int/lit8 p0, p0, 0x9

    .line 6
    .line 7
    rsub-int p0, p0, 0x160

    .line 8
    .line 9
    ushr-int/lit8 p0, p0, 0x6

    .line 10
    .line 11
    return p0
.end method

.method public static z0(J)I
    .locals 0

    .line 1
    invoke-static {p0, p1}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    mul-int/lit8 p0, p0, 0x9

    .line 6
    .line 7
    rsub-int p0, p0, 0x280

    .line 8
    .line 9
    ushr-int/lit8 p0, p0, 0x6

    .line 10
    .line 11
    return p0
.end method


# virtual methods
.method public final m0(II)V
    .locals 0

    .line 1
    shl-int/lit8 p1, p1, 0x3

    .line 2
    .line 3
    or-int/2addr p1, p2

    .line 4
    invoke-virtual {p0, p1}, Liw/z5;->t0(I)V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public final n0(II)V
    .locals 0

    .line 1
    shl-int/lit8 p1, p1, 0x3

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Liw/z5;->t0(I)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, p2}, Liw/z5;->t0(I)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public final o0(II)V
    .locals 0

    .line 1
    shl-int/lit8 p1, p1, 0x3

    .line 2
    .line 3
    or-int/lit8 p1, p1, 0x5

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Liw/z5;->t0(I)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0, p2}, Liw/z5;->u0(I)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final p0(IJ)V
    .locals 0

    .line 1
    shl-int/lit8 p1, p1, 0x3

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Liw/z5;->t0(I)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, p2, p3}, Liw/z5;->v0(J)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public final q0(IJ)V
    .locals 0

    .line 1
    shl-int/lit8 p1, p1, 0x3

    .line 2
    .line 3
    or-int/lit8 p1, p1, 0x1

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Liw/z5;->t0(I)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0, p2, p3}, Liw/z5;->w0(J)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final r0(ILjava/lang/String;)V
    .locals 4

    .line 1
    shl-int/lit8 p1, p1, 0x3

    .line 2
    .line 3
    or-int/lit8 p1, p1, 0x2

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Liw/z5;->t0(I)V

    .line 6
    .line 7
    .line 8
    iget p1, p0, Liw/z5;->s:I

    .line 9
    .line 10
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    mul-int/lit8 v0, v0, 0x3

    .line 15
    .line 16
    invoke-static {v0}, Liw/z5;->y0(I)I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    invoke-static {v1}, Liw/z5;->y0(I)I

    .line 25
    .line 26
    .line 27
    move-result v1
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    iget-object v2, p0, Liw/z5;->q:[B

    .line 29
    .line 30
    if-ne v1, v0, :cond_0

    .line 31
    .line 32
    add-int v0, p1, v1

    .line 33
    .line 34
    :try_start_1
    iput v0, p0, Liw/z5;->s:I

    .line 35
    .line 36
    array-length v3, v2

    .line 37
    sub-int/2addr v3, v0

    .line 38
    invoke-static {p2, v2, v0, v3}, Liw/a9;->c(Ljava/lang/String;[BII)I

    .line 39
    .line 40
    .line 41
    move-result p2

    .line 42
    iput p1, p0, Liw/z5;->s:I

    .line 43
    .line 44
    sub-int p1, p2, p1

    .line 45
    .line 46
    sub-int/2addr p1, v1

    .line 47
    invoke-virtual {p0, p1}, Liw/z5;->t0(I)V

    .line 48
    .line 49
    .line 50
    iput p2, p0, Liw/z5;->s:I

    .line 51
    .line 52
    return-void

    .line 53
    :cond_0
    invoke-static {p2}, Liw/a9;->b(Ljava/lang/String;)I

    .line 54
    .line 55
    .line 56
    move-result p1

    .line 57
    invoke-virtual {p0, p1}, Liw/z5;->t0(I)V

    .line 58
    .line 59
    .line 60
    iget p1, p0, Liw/z5;->s:I

    .line 61
    .line 62
    array-length v0, v2

    .line 63
    sub-int/2addr v0, p1

    .line 64
    invoke-static {p2, v2, p1, v0}, Liw/a9;->c(Ljava/lang/String;[BII)I

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    iput p1, p0, Liw/z5;->s:I
    :try_end_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_0

    .line 69
    .line 70
    return-void

    .line 71
    :catch_0
    move-exception p0

    .line 72
    new-instance p1, Liw/a6;

    .line 73
    .line 74
    const-string p2, "CodedOutputStream was writing to a flat byte array and ran out of space."

    .line 75
    .line 76
    invoke-direct {p1, p2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 77
    .line 78
    .line 79
    throw p1
.end method

.method public final s0(ILiw/w5;)V
    .locals 0

    .line 1
    shl-int/lit8 p1, p1, 0x3

    .line 2
    .line 3
    or-int/lit8 p1, p1, 0x2

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Liw/z5;->t0(I)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p2}, Liw/w5;->c()I

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    invoke-virtual {p0, p1}, Liw/z5;->t0(I)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p2, p0}, Liw/w5;->f(Liw/z5;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final t0(I)V
    .locals 9

    .line 1
    iget v0, p0, Liw/z5;->s:I

    .line 2
    .line 3
    :goto_0
    and-int/lit8 v1, p1, -0x80

    .line 4
    .line 5
    iget-object v2, p0, Liw/z5;->q:[B

    .line 6
    .line 7
    if-nez v1, :cond_0

    .line 8
    .line 9
    add-int/lit8 v1, v0, 0x1

    .line 10
    .line 11
    int-to-byte p1, p1

    .line 12
    :try_start_0
    aput-byte p1, v2, v0
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 13
    .line 14
    iput v1, p0, Liw/z5;->s:I

    .line 15
    .line 16
    return-void

    .line 17
    :catch_0
    move-exception v0

    .line 18
    move-object p1, v0

    .line 19
    move-object v8, p1

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    add-int/lit8 v1, v0, 0x1

    .line 22
    .line 23
    or-int/lit16 v3, p1, 0x80

    .line 24
    .line 25
    int-to-byte v3, v3

    .line 26
    :try_start_1
    aput-byte v3, v2, v0
    :try_end_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_0

    .line 27
    .line 28
    ushr-int/lit8 p1, p1, 0x7

    .line 29
    .line 30
    move v0, v1

    .line 31
    goto :goto_0

    .line 32
    :goto_1
    new-instance v2, Liw/a6;

    .line 33
    .line 34
    int-to-long v3, v1

    .line 35
    iget p0, p0, Liw/z5;->r:I

    .line 36
    .line 37
    int-to-long v5, p0

    .line 38
    const/4 v7, 0x1

    .line 39
    invoke-direct/range {v2 .. v8}, Liw/a6;-><init>(JJILjava/lang/IndexOutOfBoundsException;)V

    .line 40
    .line 41
    .line 42
    throw v2
.end method

.method public final u0(I)V
    .locals 9

    .line 1
    iget v1, p0, Liw/z5;->s:I

    .line 2
    .line 3
    :try_start_0
    iget-object v0, p0, Liw/z5;->q:[B

    .line 4
    .line 5
    int-to-byte v2, p1

    .line 6
    aput-byte v2, v0, v1

    .line 7
    .line 8
    add-int/lit8 v2, v1, 0x1

    .line 9
    .line 10
    shr-int/lit8 v3, p1, 0x8

    .line 11
    .line 12
    int-to-byte v3, v3

    .line 13
    aput-byte v3, v0, v2

    .line 14
    .line 15
    add-int/lit8 v2, v1, 0x2

    .line 16
    .line 17
    shr-int/lit8 v3, p1, 0x10

    .line 18
    .line 19
    int-to-byte v3, v3

    .line 20
    aput-byte v3, v0, v2

    .line 21
    .line 22
    add-int/lit8 v2, v1, 0x3

    .line 23
    .line 24
    shr-int/lit8 p1, p1, 0x18

    .line 25
    .line 26
    int-to-byte p1, p1

    .line 27
    aput-byte p1, v0, v2
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    .line 29
    add-int/lit8 v1, v1, 0x4

    .line 30
    .line 31
    iput v1, p0, Liw/z5;->s:I

    .line 32
    .line 33
    return-void

    .line 34
    :catch_0
    move-exception v0

    .line 35
    move-object p1, v0

    .line 36
    move-object v8, p1

    .line 37
    int-to-long v3, v1

    .line 38
    new-instance v2, Liw/a6;

    .line 39
    .line 40
    iget p0, p0, Liw/z5;->r:I

    .line 41
    .line 42
    int-to-long v5, p0

    .line 43
    const/4 v7, 0x4

    .line 44
    invoke-direct/range {v2 .. v8}, Liw/a6;-><init>(JJILjava/lang/IndexOutOfBoundsException;)V

    .line 45
    .line 46
    .line 47
    throw v2
.end method

.method public final v0(J)V
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Liw/z5;->s:I

    .line 4
    .line 5
    const/4 v2, 0x7

    .line 6
    const-wide/16 v3, 0x0

    .line 7
    .line 8
    const-wide/16 v5, -0x80

    .line 9
    .line 10
    iget v7, v0, Liw/z5;->r:I

    .line 11
    .line 12
    iget-object v8, v0, Liw/z5;->q:[B

    .line 13
    .line 14
    sget-boolean v9, Liw/z5;->t:Z

    .line 15
    .line 16
    if-eqz v9, :cond_1

    .line 17
    .line 18
    sub-int v9, v7, v1

    .line 19
    .line 20
    const/16 v10, 0xa

    .line 21
    .line 22
    if-lt v9, v10, :cond_1

    .line 23
    .line 24
    move-wide/from16 v9, p1

    .line 25
    .line 26
    :goto_0
    and-long v11, v9, v5

    .line 27
    .line 28
    cmp-long v7, v11, v3

    .line 29
    .line 30
    if-nez v7, :cond_0

    .line 31
    .line 32
    add-int/lit8 v2, v1, 0x1

    .line 33
    .line 34
    int-to-long v3, v1

    .line 35
    long-to-int v1, v9

    .line 36
    int-to-byte v1, v1

    .line 37
    sget-object v5, Liw/w8;->c:Liw/u8;

    .line 38
    .line 39
    sget-wide v6, Liw/w8;->e:J

    .line 40
    .line 41
    add-long/2addr v6, v3

    .line 42
    invoke-virtual {v5, v8, v6, v7, v1}, Liw/u8;->a(Ljava/lang/Object;JB)V

    .line 43
    .line 44
    .line 45
    goto :goto_2

    .line 46
    :cond_0
    add-int/lit8 v7, v1, 0x1

    .line 47
    .line 48
    int-to-long v11, v1

    .line 49
    long-to-int v1, v9

    .line 50
    or-int/lit16 v1, v1, 0x80

    .line 51
    .line 52
    int-to-byte v1, v1

    .line 53
    sget-object v13, Liw/w8;->c:Liw/u8;

    .line 54
    .line 55
    sget-wide v14, Liw/w8;->e:J

    .line 56
    .line 57
    add-long/2addr v14, v11

    .line 58
    invoke-virtual {v13, v8, v14, v15, v1}, Liw/u8;->a(Ljava/lang/Object;JB)V

    .line 59
    .line 60
    .line 61
    ushr-long/2addr v9, v2

    .line 62
    move v1, v7

    .line 63
    goto :goto_0

    .line 64
    :cond_1
    move-wide/from16 v9, p1

    .line 65
    .line 66
    :goto_1
    and-long v11, v9, v5

    .line 67
    .line 68
    cmp-long v11, v11, v3

    .line 69
    .line 70
    if-nez v11, :cond_2

    .line 71
    .line 72
    add-int/lit8 v2, v1, 0x1

    .line 73
    .line 74
    long-to-int v3, v9

    .line 75
    int-to-byte v3, v3

    .line 76
    :try_start_0
    aput-byte v3, v8, v1
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 77
    .line 78
    :goto_2
    iput v2, v0, Liw/z5;->s:I

    .line 79
    .line 80
    return-void

    .line 81
    :catch_0
    move-exception v0

    .line 82
    :goto_3
    move-object/from16 v18, v0

    .line 83
    .line 84
    goto :goto_4

    .line 85
    :cond_2
    add-int/lit8 v11, v1, 0x1

    .line 86
    .line 87
    long-to-int v12, v9

    .line 88
    or-int/lit16 v12, v12, 0x80

    .line 89
    .line 90
    int-to-byte v12, v12

    .line 91
    :try_start_1
    aput-byte v12, v8, v1
    :try_end_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_1

    .line 92
    .line 93
    ushr-long/2addr v9, v2

    .line 94
    move v1, v11

    .line 95
    goto :goto_1

    .line 96
    :catch_1
    move-exception v0

    .line 97
    move v2, v11

    .line 98
    goto :goto_3

    .line 99
    :goto_4
    new-instance v12, Liw/a6;

    .line 100
    .line 101
    int-to-long v13, v2

    .line 102
    int-to-long v0, v7

    .line 103
    const/16 v17, 0x1

    .line 104
    .line 105
    move-wide v15, v0

    .line 106
    invoke-direct/range {v12 .. v18}, Liw/a6;-><init>(JJILjava/lang/IndexOutOfBoundsException;)V

    .line 107
    .line 108
    .line 109
    throw v12
.end method

.method public final w0(J)V
    .locals 9

    .line 1
    iget v1, p0, Liw/z5;->s:I

    .line 2
    .line 3
    :try_start_0
    iget-object v0, p0, Liw/z5;->q:[B

    .line 4
    .line 5
    long-to-int v2, p1

    .line 6
    int-to-byte v2, v2

    .line 7
    aput-byte v2, v0, v1

    .line 8
    .line 9
    add-int/lit8 v2, v1, 0x1

    .line 10
    .line 11
    const/16 v3, 0x8

    .line 12
    .line 13
    shr-long v4, p1, v3

    .line 14
    .line 15
    long-to-int v4, v4

    .line 16
    int-to-byte v4, v4

    .line 17
    aput-byte v4, v0, v2

    .line 18
    .line 19
    add-int/lit8 v2, v1, 0x2

    .line 20
    .line 21
    const/16 v4, 0x10

    .line 22
    .line 23
    shr-long v4, p1, v4

    .line 24
    .line 25
    long-to-int v4, v4

    .line 26
    int-to-byte v4, v4

    .line 27
    aput-byte v4, v0, v2

    .line 28
    .line 29
    add-int/lit8 v2, v1, 0x3

    .line 30
    .line 31
    const/16 v4, 0x18

    .line 32
    .line 33
    shr-long v4, p1, v4

    .line 34
    .line 35
    long-to-int v4, v4

    .line 36
    int-to-byte v4, v4

    .line 37
    aput-byte v4, v0, v2

    .line 38
    .line 39
    add-int/lit8 v2, v1, 0x4

    .line 40
    .line 41
    const/16 v4, 0x20

    .line 42
    .line 43
    shr-long v4, p1, v4

    .line 44
    .line 45
    long-to-int v4, v4

    .line 46
    int-to-byte v4, v4

    .line 47
    aput-byte v4, v0, v2

    .line 48
    .line 49
    add-int/lit8 v2, v1, 0x5

    .line 50
    .line 51
    const/16 v4, 0x28

    .line 52
    .line 53
    shr-long v4, p1, v4

    .line 54
    .line 55
    long-to-int v4, v4

    .line 56
    int-to-byte v4, v4

    .line 57
    aput-byte v4, v0, v2

    .line 58
    .line 59
    add-int/lit8 v2, v1, 0x6

    .line 60
    .line 61
    const/16 v4, 0x30

    .line 62
    .line 63
    shr-long v4, p1, v4

    .line 64
    .line 65
    long-to-int v4, v4

    .line 66
    int-to-byte v4, v4

    .line 67
    aput-byte v4, v0, v2

    .line 68
    .line 69
    add-int/lit8 v2, v1, 0x7

    .line 70
    .line 71
    const/16 v4, 0x38

    .line 72
    .line 73
    shr-long/2addr p1, v4

    .line 74
    long-to-int p1, p1

    .line 75
    int-to-byte p1, p1

    .line 76
    aput-byte p1, v0, v2
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 77
    .line 78
    add-int/2addr v1, v3

    .line 79
    iput v1, p0, Liw/z5;->s:I

    .line 80
    .line 81
    return-void

    .line 82
    :catch_0
    move-exception v0

    .line 83
    move-object p1, v0

    .line 84
    move-object v8, p1

    .line 85
    int-to-long v3, v1

    .line 86
    new-instance v2, Liw/a6;

    .line 87
    .line 88
    iget p0, p0, Liw/z5;->r:I

    .line 89
    .line 90
    int-to-long v5, p0

    .line 91
    const/16 v7, 0x8

    .line 92
    .line 93
    invoke-direct/range {v2 .. v8}, Liw/a6;-><init>(JJILjava/lang/IndexOutOfBoundsException;)V

    .line 94
    .line 95
    .line 96
    throw v2
.end method

.method public final x0(II[B)V
    .locals 7

    .line 1
    :try_start_0
    iget-object v0, p0, Liw/z5;->q:[B

    .line 2
    .line 3
    iget v1, p0, Liw/z5;->s:I

    .line 4
    .line 5
    invoke-static {p3, p1, v0, v1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 6
    .line 7
    .line 8
    iget p1, p0, Liw/z5;->s:I

    .line 9
    .line 10
    add-int/2addr p1, p2

    .line 11
    iput p1, p0, Liw/z5;->s:I

    .line 12
    .line 13
    return-void

    .line 14
    :catch_0
    move-exception v0

    .line 15
    move-object p1, v0

    .line 16
    move-object v6, p1

    .line 17
    new-instance v0, Liw/a6;

    .line 18
    .line 19
    iget p1, p0, Liw/z5;->s:I

    .line 20
    .line 21
    int-to-long v1, p1

    .line 22
    iget p0, p0, Liw/z5;->r:I

    .line 23
    .line 24
    int-to-long v3, p0

    .line 25
    move v5, p2

    .line 26
    invoke-direct/range {v0 .. v6}, Liw/a6;-><init>(JJILjava/lang/IndexOutOfBoundsException;)V

    .line 27
    .line 28
    .line 29
    throw v0
.end method
