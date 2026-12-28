.class public final Liw/w2;
.super Ljava/lang/Object;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Liw/w2;->a:I

    iput-object p2, p0, Liw/w2;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Liw/u2;Liw/y3;)V
    .locals 0

    const/4 p1, 0x3

    iput p1, p0, Liw/w2;->a:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Liw/w2;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 1
    iget v0, p0, Liw/w2;->a:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    const/4 p0, 0x0

    .line 7
    throw p0

    .line 8
    :pswitch_0
    iget-object p0, p0, Liw/w2;->b:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Liw/l3;

    .line 11
    .line 12
    iget-object p0, p0, Liw/l3;->h:Liw/c3;

    .line 13
    .line 14
    new-instance v0, Liw/y;

    .line 15
    .line 16
    const/4 v1, 0x4

    .line 17
    const/4 v2, 0x0

    .line 18
    invoke-direct {v0, v1, v2, v2}, Liw/y;-><init>(ILandroid/app/PendingIntent;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0, v0}, Liw/c3;->a(Liw/y;)V

    .line 22
    .line 23
    .line 24
    return-void

    .line 25
    :pswitch_1
    iget-object p0, p0, Liw/w2;->b:Ljava/lang/Object;

    .line 26
    .line 27
    check-cast p0, Liw/q;

    .line 28
    .line 29
    iget-object p0, p0, Liw/q;->a:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast p0, Liw/z2;

    .line 32
    .line 33
    iget-object p0, p0, Liw/z2;->b:Liw/d;

    .line 34
    .line 35
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    const-string v1, " disconnecting because it was signed out."

    .line 44
    .line 45
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    invoke-interface {p0, v0}, Liw/d;->j(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    return-void

    .line 53
    :pswitch_2
    iget-object p0, p0, Liw/w2;->b:Ljava/lang/Object;

    .line 54
    .line 55
    check-cast p0, Liw/z2;

    .line 56
    .line 57
    invoke-virtual {p0}, Liw/z2;->h()V

    .line 58
    .line 59
    .line 60
    return-void

    .line 61
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
