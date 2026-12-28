.class public final Liw/t7;
.super Ljava/lang/Object;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"

# interfaces
.implements Liw/e8;


# instance fields
.field public final a:Liw/k5;

.field public final b:Liw/a0;


# direct methods
.method public constructor <init>(Liw/a0;Liw/k5;)V
    .locals 1

    .line 1
    sget-object v0, Liw/g6;->a:Liw/a0;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p1, p0, Liw/t7;->b:Liw/a0;

    .line 7
    .line 8
    iput-object p2, p0, Liw/t7;->a:Liw/k5;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final a(Liw/o6;)I
    .locals 0

    .line 1
    iget-object p0, p1, Liw/o6;->zzc:Liw/o8;

    .line 2
    .line 3
    invoke-virtual {p0}, Liw/o8;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final b(Liw/k5;)I
    .locals 5

    .line 1
    check-cast p1, Liw/o6;

    .line 2
    .line 3
    iget-object p0, p1, Liw/o6;->zzc:Liw/o8;

    .line 4
    .line 5
    iget p1, p0, Liw/o8;->d:I

    .line 6
    .line 7
    const/4 v0, -0x1

    .line 8
    if-ne p1, v0, :cond_1

    .line 9
    .line 10
    const/4 p1, 0x0

    .line 11
    move v0, p1

    .line 12
    :goto_0
    iget v1, p0, Liw/o8;->a:I

    .line 13
    .line 14
    if-ge p1, v1, :cond_0

    .line 15
    .line 16
    iget-object v1, p0, Liw/o8;->b:[I

    .line 17
    .line 18
    aget v1, v1, p1

    .line 19
    .line 20
    ushr-int/lit8 v1, v1, 0x3

    .line 21
    .line 22
    iget-object v2, p0, Liw/o8;->c:[Ljava/lang/Object;

    .line 23
    .line 24
    aget-object v2, v2, p1

    .line 25
    .line 26
    check-cast v2, Liw/w5;

    .line 27
    .line 28
    const/16 v3, 0x8

    .line 29
    .line 30
    invoke-static {v3}, Liw/z5;->y0(I)I

    .line 31
    .line 32
    .line 33
    move-result v3

    .line 34
    add-int/2addr v3, v3

    .line 35
    const/16 v4, 0x10

    .line 36
    .line 37
    invoke-static {v4}, Liw/z5;->y0(I)I

    .line 38
    .line 39
    .line 40
    move-result v4

    .line 41
    invoke-static {v1}, Liw/z5;->y0(I)I

    .line 42
    .line 43
    .line 44
    move-result v1

    .line 45
    add-int/2addr v1, v4

    .line 46
    const/16 v4, 0x18

    .line 47
    .line 48
    invoke-static {v4}, Liw/z5;->y0(I)I

    .line 49
    .line 50
    .line 51
    move-result v4

    .line 52
    invoke-virtual {v2}, Liw/w5;->c()I

    .line 53
    .line 54
    .line 55
    move-result v2

    .line 56
    invoke-static {v2, v2, v4}, Liw/y2;->a(III)I

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    add-int/2addr v3, v1

    .line 61
    add-int/2addr v3, v2

    .line 62
    add-int/2addr v0, v3

    .line 63
    add-int/lit8 p1, p1, 0x1

    .line 64
    .line 65
    goto :goto_0

    .line 66
    :cond_0
    iput v0, p0, Liw/o8;->d:I

    .line 67
    .line 68
    return v0

    .line 69
    :cond_1
    return p1
.end method

.method public final c()Liw/o6;
    .locals 2

    .line 1
    iget-object p0, p0, Liw/t7;->a:Liw/k5;

    .line 2
    .line 3
    instance-of v0, p0, Liw/o6;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    check-cast p0, Liw/o6;

    .line 8
    .line 9
    invoke-virtual {p0}, Liw/o6;->f()Liw/o6;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0

    .line 14
    :cond_0
    check-cast p0, Liw/o6;

    .line 15
    .line 16
    const/4 v0, 0x5

    .line 17
    const/4 v1, 0x0

    .line 18
    invoke-virtual {p0, v0, v1}, Liw/o6;->c(ILiw/o6;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    check-cast p0, Liw/l6;

    .line 23
    .line 24
    invoke-virtual {p0}, Liw/l6;->c()Liw/o6;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    return-object p0
.end method

.method public final d(Ljava/lang/Object;)Z
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance p0, Ljava/lang/ClassCastException;

    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 7
    .line 8
    .line 9
    throw p0
.end method

.method public final e(Liw/o6;Liw/o6;)Z
    .locals 0

    .line 1
    iget-object p0, p1, Liw/o6;->zzc:Liw/o8;

    .line 2
    .line 3
    iget-object p1, p2, Liw/o6;->zzc:Liw/o8;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Liw/o8;->equals(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-nez p0, :cond_0

    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    return p0

    .line 13
    :cond_0
    const/4 p0, 0x1

    .line 14
    return p0
.end method

.method public final f(Ljava/lang/Object;[BIILiw/n5;)V
    .locals 0

    .line 1
    move-object p0, p1

    .line 2
    check-cast p0, Liw/o6;

    .line 3
    .line 4
    iget-object p2, p0, Liw/o6;->zzc:Liw/o8;

    .line 5
    .line 6
    sget-object p3, Liw/o8;->f:Liw/o8;

    .line 7
    .line 8
    if-eq p2, p3, :cond_0

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    invoke-static {}, Liw/o8;->a()Liw/o8;

    .line 12
    .line 13
    .line 14
    move-result-object p2

    .line 15
    iput-object p2, p0, Liw/o6;->zzc:Liw/o8;

    .line 16
    .line 17
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    new-instance p0, Ljava/lang/ClassCastException;

    .line 21
    .line 22
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 23
    .line 24
    .line 25
    throw p0
.end method

.method public final g(Ljava/lang/Object;Liw/q;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance p0, Ljava/lang/ClassCastException;

    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 7
    .line 8
    .line 9
    throw p0
.end method

.method public final h(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget-object p0, p0, Liw/t7;->b:Liw/a0;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    move-object p0, p1

    .line 7
    check-cast p0, Liw/o6;

    .line 8
    .line 9
    iget-object p0, p0, Liw/o6;->zzc:Liw/o8;

    .line 10
    .line 11
    iget-boolean v0, p0, Liw/o8;->e:Z

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    const/4 v0, 0x0

    .line 16
    iput-boolean v0, p0, Liw/o8;->e:Z

    .line 17
    .line 18
    :cond_0
    sget-object p0, Liw/g6;->a:Liw/a0;

    .line 19
    .line 20
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    new-instance p0, Ljava/lang/ClassCastException;

    .line 24
    .line 25
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 26
    .line 27
    .line 28
    throw p0
.end method

.method public final i(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    invoke-static {p1, p2}, Liw/f8;->b(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method
