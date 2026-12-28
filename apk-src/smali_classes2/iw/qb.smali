.class public final Liw/qb;
.super Ljava/lang/Object;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Liw/u9;

.field public final synthetic c:Liw/a5;


# direct methods
.method public constructor <init>(Liw/a5;Liw/u9;I)V
    .locals 0

    .line 1
    iput p3, p0, Liw/qb;->a:I

    .line 2
    .line 3
    packed-switch p3, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object p2, p0, Liw/qb;->b:Liw/u9;

    .line 10
    .line 11
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    iput-object p1, p0, Liw/qb;->c:Liw/a5;

    .line 15
    .line 16
    return-void

    .line 17
    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    .line 19
    .line 20
    iput-object p2, p0, Liw/qb;->b:Liw/u9;

    .line 21
    .line 22
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    iput-object p1, p0, Liw/qb;->c:Liw/a5;

    .line 26
    .line 27
    return-void

    .line 28
    nop

    .line 29
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 1
    iget v0, p0, Liw/qb;->a:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Liw/qb;->c:Liw/a5;

    .line 7
    .line 8
    const-string v1, "onPeerDisconnected"

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Liw/a5;->h(Ljava/lang/String;)Liw/o2;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    if-nez v0, :cond_0

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    iget-object p0, p0, Liw/qb;->b:Liw/u9;

    .line 18
    .line 19
    invoke-virtual {v0, p0}, Liw/o2;->onPeerDisconnected(Liw/i1;)V

    .line 20
    .line 21
    .line 22
    :goto_0
    return-void

    .line 23
    :pswitch_0
    iget-object v0, p0, Liw/qb;->c:Liw/a5;

    .line 24
    .line 25
    const-string v1, "onPeerConnected"

    .line 26
    .line 27
    invoke-virtual {v0, v1}, Liw/a5;->h(Ljava/lang/String;)Liw/o2;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    if-nez v0, :cond_1

    .line 32
    .line 33
    goto :goto_1

    .line 34
    :cond_1
    iget-object p0, p0, Liw/qb;->b:Liw/u9;

    .line 35
    .line 36
    invoke-virtual {v0, p0}, Liw/o2;->onPeerConnected(Liw/i1;)V

    .line 37
    .line 38
    .line 39
    :goto_1
    return-void

    .line 40
    nop

    .line 41
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
