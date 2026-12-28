.class public final Liw/q2;
.super Liw/z0;
.source "r8-map-id-9da5b8f575d5afd6f1f6ea3a4cf2b9a0433c0eebdea90880d5238375d013297a"


# instance fields
.field public final synthetic p:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Liw/q2;->p:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public b(Landroid/content/Context;Landroid/os/Looper;Liw/x;Ljava/lang/Object;Liw/t0;Liw/u0;)Liw/d;
    .locals 7

    .line 1
    iget v0, p0, Liw/q2;->p:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    :pswitch_0
    invoke-super/range {p0 .. p6}, Liw/z0;->b(Landroid/content/Context;Landroid/os/Looper;Liw/x;Ljava/lang/Object;Liw/t0;Liw/u0;)Liw/d;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0

    .line 11
    :pswitch_1
    check-cast p4, Liw/m2;

    .line 12
    .line 13
    move-object v1, p1

    .line 14
    new-instance p1, Liw/qa;

    .line 15
    .line 16
    move-object p4, p5

    .line 17
    check-cast p4, Liw/z2;

    .line 18
    .line 19
    move-object p5, p6

    .line 20
    check-cast p5, Liw/z2;

    .line 21
    .line 22
    move-object p6, p3

    .line 23
    move-object p3, p2

    .line 24
    move-object p2, v1

    .line 25
    invoke-direct/range {p1 .. p6}, Liw/qa;-><init>(Landroid/content/Context;Landroid/os/Looper;Liw/z2;Liw/z2;Liw/x;)V

    .line 26
    .line 27
    .line 28
    return-object p1

    .line 29
    :pswitch_2
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 30
    .line 31
    .line 32
    new-instance p0, Ljava/lang/ClassCastException;

    .line 33
    .line 34
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 35
    .line 36
    .line 37
    throw p0

    .line 38
    :pswitch_3
    check-cast p4, Liw/y1;

    .line 39
    .line 40
    new-instance v0, Liw/x1;

    .line 41
    .line 42
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    .line 44
    .line 45
    iget-object p0, p3, Liw/x;->f:Ljava/lang/Integer;

    .line 46
    .line 47
    new-instance v4, Landroid/os/Bundle;

    .line 48
    .line 49
    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    .line 50
    .line 51
    .line 52
    const-string p4, "com.google.android.gms.signin.internal.clientRequestedAccount"

    .line 53
    .line 54
    const/4 v1, 0x0

    .line 55
    invoke-virtual {v4, p4, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 56
    .line 57
    .line 58
    if-eqz p0, :cond_0

    .line 59
    .line 60
    const-string p4, "com.google.android.gms.common.internal.ClientSettings.sessionId"

    .line 61
    .line 62
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 63
    .line 64
    .line 65
    move-result p0

    .line 66
    invoke-virtual {v4, p4, p0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 67
    .line 68
    .line 69
    :cond_0
    const-string p0, "com.google.android.gms.signin.internal.offlineAccessRequested"

    .line 70
    .line 71
    const/4 p4, 0x0

    .line 72
    invoke-virtual {v4, p0, p4}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 73
    .line 74
    .line 75
    const-string p0, "com.google.android.gms.signin.internal.idTokenRequested"

    .line 76
    .line 77
    invoke-virtual {v4, p0, p4}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 78
    .line 79
    .line 80
    const-string p0, "com.google.android.gms.signin.internal.serverClientId"

    .line 81
    .line 82
    invoke-virtual {v4, p0, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    const-string p0, "com.google.android.gms.signin.internal.usePromptModeForAuthCode"

    .line 86
    .line 87
    const/4 v2, 0x1

    .line 88
    invoke-virtual {v4, p0, v2}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 89
    .line 90
    .line 91
    const-string p0, "com.google.android.gms.signin.internal.forceCodeForRefreshToken"

    .line 92
    .line 93
    invoke-virtual {v4, p0, p4}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 94
    .line 95
    .line 96
    const-string p0, "com.google.android.gms.signin.internal.hostedDomain"

    .line 97
    .line 98
    invoke-virtual {v4, p0, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    const-string p0, "com.google.android.gms.signin.internal.logSessionId"

    .line 102
    .line 103
    invoke-virtual {v4, p0, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    const-string p0, "com.google.android.gms.signin.internal.waitForAccessTokenRefresh"

    .line 107
    .line 108
    invoke-virtual {v4, p0, p4}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 109
    .line 110
    .line 111
    move-object v1, p1

    .line 112
    move-object v2, p2

    .line 113
    move-object v3, p3

    .line 114
    move-object v5, p5

    .line 115
    move-object v6, p6

    .line 116
    invoke-direct/range {v0 .. v6}, Liw/x1;-><init>(Landroid/content/Context;Landroid/os/Looper;Liw/x;Landroid/os/Bundle;Liw/t0;Liw/u0;)V

    .line 117
    .line 118
    .line 119
    return-object v0

    .line 120
    nop

    .line 121
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public synthetic c(Landroid/content/Context;Landroid/os/Looper;Liw/x;Ljava/lang/Object;Liw/z2;Liw/z2;)Liw/d;
    .locals 7

    .line 1
    iget v0, p0, Liw/q2;->p:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super/range {p0 .. p6}, Liw/z0;->c(Landroid/content/Context;Landroid/os/Looper;Liw/x;Ljava/lang/Object;Liw/z2;Liw/z2;)Liw/d;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0

    .line 11
    :pswitch_0
    move-object v4, p4

    .line 12
    check-cast v4, Liw/f2;

    .line 13
    .line 14
    new-instance v0, Liw/a4;

    .line 15
    .line 16
    move-object v1, p1

    .line 17
    move-object v2, p2

    .line 18
    move-object v3, p3

    .line 19
    move-object v5, p5

    .line 20
    move-object v6, p6

    .line 21
    invoke-direct/range {v0 .. v6}, Liw/a4;-><init>(Landroid/content/Context;Landroid/os/Looper;Liw/x;Liw/f2;Liw/z2;Liw/z2;)V

    .line 22
    .line 23
    .line 24
    return-object v0

    .line 25
    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method
