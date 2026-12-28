.class public final Liw/i5;
.super Ljava/lang/Object;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"

# interfaces
.implements Liw/u;


# instance fields
.field public final a:Liw/q;


# direct methods
.method public constructor <init>(Liw/q;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Liw/i5;->a:Liw/q;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    .line 1
    if-ne p0, p1, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x1

    .line 4
    return p0

    .line 5
    :cond_0
    if-eqz p1, :cond_2

    .line 6
    .line 7
    const-class v0, Liw/i5;

    .line 8
    .line 9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    if-eq v0, v1, :cond_1

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_1
    check-cast p1, Liw/i5;

    .line 17
    .line 18
    iget-object p0, p0, Liw/i5;->a:Liw/q;

    .line 19
    .line 20
    iget-object p1, p1, Liw/i5;->a:Liw/q;

    .line 21
    .line 22
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    return p0

    .line 27
    :cond_2
    :goto_0
    const/4 p0, 0x0

    .line 28
    return p0
.end method

.method public final hashCode()I
    .locals 0

    .line 1
    iget-object p0, p0, Liw/i5;->a:Liw/q;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final onChannelClosed(Liw/t;II)V
    .locals 0

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    check-cast p1, Liw/s5;

    .line 4
    .line 5
    iget-object p0, p0, Liw/i5;->a:Liw/q;

    .line 6
    .line 7
    iget-object p0, p0, Liw/q;->a:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Liw/o2;

    .line 10
    .line 11
    invoke-virtual {p0, p1, p2, p3}, Liw/o2;->onChannelClosed(Liw/v;II)V

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    .line 16
    .line 17
    const-string p1, "channel must not be null"

    .line 18
    .line 19
    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    throw p0
.end method

.method public final onChannelOpened(Liw/t;)V
    .locals 0

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    check-cast p1, Liw/s5;

    .line 4
    .line 5
    iget-object p0, p0, Liw/i5;->a:Liw/q;

    .line 6
    .line 7
    iget-object p0, p0, Liw/q;->a:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Liw/o2;

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Liw/o2;->onChannelOpened(Liw/v;)V

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    .line 16
    .line 17
    const-string p1, "channel must not be null"

    .line 18
    .line 19
    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    throw p0
.end method

.method public final onInputClosed(Liw/t;II)V
    .locals 0

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    check-cast p1, Liw/s5;

    .line 4
    .line 5
    iget-object p0, p0, Liw/i5;->a:Liw/q;

    .line 6
    .line 7
    iget-object p0, p0, Liw/q;->a:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Liw/o2;

    .line 10
    .line 11
    invoke-virtual {p0, p1, p2, p3}, Liw/o2;->onInputClosed(Liw/v;II)V

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    .line 16
    .line 17
    const-string p1, "channel must not be null"

    .line 18
    .line 19
    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    throw p0
.end method

.method public final onOutputClosed(Liw/t;II)V
    .locals 0

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    check-cast p1, Liw/s5;

    .line 4
    .line 5
    iget-object p0, p0, Liw/i5;->a:Liw/q;

    .line 6
    .line 7
    iget-object p0, p0, Liw/q;->a:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Liw/o2;

    .line 10
    .line 11
    invoke-virtual {p0, p1, p2, p3}, Liw/o2;->onOutputClosed(Liw/v;II)V

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    .line 16
    .line 17
    const-string p1, "channel must not be null"

    .line 18
    .line 19
    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    throw p0
.end method
