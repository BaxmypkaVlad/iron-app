.class public final Liw/ma;
.super Liw/ja;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"


# instance fields
.field public final c:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Liw/f6;Ljava/util/ArrayList;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Liw/ja;-><init>(Liw/f6;)V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Liw/ma;->c:Ljava/util/ArrayList;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final f(Liw/z9;)V
    .locals 5

    .line 1
    new-instance v0, Liw/n6;

    .line 2
    .line 3
    iget v1, p1, Liw/z9;->a:I

    .line 4
    .line 5
    new-instance v2, Lcom/google/android/gms/common/api/Status;

    .line 6
    .line 7
    packed-switch v1, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    :pswitch_0
    invoke-static {v1}, Liw/z0;->q(I)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v3

    .line 14
    goto :goto_0

    .line 15
    :pswitch_1
    const-string v3, "WIFI_CONNECTION_FAILED"

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :pswitch_2
    const-string v3, "FEATURE_DISABLED"

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :pswitch_3
    const-string v3, "NO_MIGRATION_FOUND_TO_CANCEL"

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :pswitch_4
    const-string v3, "MIGRATION_NOT_CANCELLABLE"

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :pswitch_5
    const-string v3, "ACCOUNT_KEY_CREATION_FAILED"

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :pswitch_6
    const-string v3, "UNSUPPORTED_BY_TARGET"

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :pswitch_7
    const-string v3, "WIFI_CREDENTIAL_SYNC_NO_CREDENTIAL_FETCHED"

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :pswitch_8
    const-string v3, "UNKNOWN_CAPABILITY"

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :pswitch_9
    const-string v3, "DUPLICATE_CAPABILITY"

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :pswitch_a
    const-string v3, "ASSET_UNAVAILABLE"

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :pswitch_b
    const-string v3, "INVALID_TARGET_NODE"

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :pswitch_c
    const-string v3, "DATA_ITEM_TOO_LARGE"

    .line 49
    .line 50
    goto :goto_0

    .line 51
    :pswitch_d
    const-string v3, "UNKNOWN_LISTENER"

    .line 52
    .line 53
    goto :goto_0

    .line 54
    :pswitch_e
    const-string v3, "DUPLICATE_LISTENER"

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :pswitch_f
    const-string v3, "TARGET_NODE_NOT_CONNECTED"

    .line 58
    .line 59
    :goto_0
    const/4 v4, 0x0

    .line 60
    invoke-direct {v2, v1, v3, v4, v4}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Liw/y;)V

    .line 61
    .line 62
    .line 63
    iget-object p1, p1, Liw/z9;->b:Liw/d7;

    .line 64
    .line 65
    invoke-direct {v0, v2, p1}, Liw/n6;-><init>(Lcom/google/android/gms/common/api/Status;Liw/e0;)V

    .line 66
    .line 67
    .line 68
    iget-object p1, p0, Liw/ja;->b:Liw/f6;

    .line 69
    .line 70
    if-eqz p1, :cond_0

    .line 71
    .line 72
    invoke-virtual {p1, v0}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->q0(Liw/t1;)V

    .line 73
    .line 74
    .line 75
    iput-object v4, p0, Liw/ja;->b:Liw/f6;

    .line 76
    .line 77
    :cond_0
    if-eqz v1, :cond_1

    .line 78
    .line 79
    iget-object p0, p0, Liw/ma;->c:Ljava/util/ArrayList;

    .line 80
    .line 81
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 82
    .line 83
    .line 84
    move-result p1

    .line 85
    const/4 v0, 0x0

    .line 86
    :goto_1
    if-ge v0, p1, :cond_1

    .line 87
    .line 88
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object v1

    .line 92
    add-int/lit8 v0, v0, 0x1

    .line 93
    .line 94
    check-cast v1, Ljava/util/concurrent/FutureTask;

    .line 95
    .line 96
    const/4 v2, 0x1

    .line 97
    invoke-virtual {v1, v2}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    .line 98
    .line 99
    .line 100
    goto :goto_1

    .line 101
    :cond_1
    return-void

    .line 102
    nop

    .line 103
    :pswitch_data_0
    .packed-switch 0xfa0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
