.class public abstract Liw/o2;
.super Landroid/app/Service;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"

# interfaces
.implements Liw/u;


# static fields
.field public static final BIND_LISTENER_INTENT_ACTION:Ljava/lang/String; = "com.google.android.gms.wearable.BIND_LISTENER"


# instance fields
.field private zza:Landroid/content/ComponentName;

.field private zzb:Liw/kb;

.field private zzc:Landroid/os/IBinder;

.field private zzd:Landroid/content/Intent;

.field private zze:Landroid/os/HandlerThread;

.field private final zzf:Ljava/lang/Object;

.field private zzg:Z

.field private final zzh:Liw/i5;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/lang/Object;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Liw/o2;->zzf:Ljava/lang/Object;

    .line 10
    .line 11
    new-instance v0, Liw/i5;

    .line 12
    .line 13
    new-instance v1, Liw/q;

    .line 14
    .line 15
    invoke-direct {v1, p0}, Liw/q;-><init>(Ljava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    invoke-direct {v0, v1}, Liw/i5;-><init>(Liw/q;)V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Liw/o2;->zzh:Liw/i5;

    .line 22
    .line 23
    return-void
.end method


# virtual methods
.method public getLooper()Landroid/os/Looper;
    .locals 2

    .line 1
    iget-object v0, p0, Liw/o2;->zze:Landroid/os/HandlerThread;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Landroid/os/HandlerThread;

    .line 6
    .line 7
    const-string v1, "WearableListenerService"

    .line 8
    .line 9
    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 13
    .line 14
    .line 15
    iput-object v0, p0, Liw/o2;->zze:Landroid/os/HandlerThread;

    .line 16
    .line 17
    :cond_0
    iget-object p0, p0, Liw/o2;->zze:Landroid/os/HandlerThread;

    .line 18
    .line 19
    invoke-virtual {p0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0
.end method

.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 2

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    goto/16 :goto_2

    .line 4
    .line 5
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    if-eqz v0, :cond_2

    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    sparse-switch v1, :sswitch_data_0

    .line 16
    .line 17
    .line 18
    goto :goto_1

    .line 19
    :sswitch_0
    const-string v1, "com.google.android.gms.wearable.BIND_LISTENER"

    .line 20
    .line 21
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-eqz v0, :cond_1

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :sswitch_1
    const-string v1, "com.google.android.gms.wearable.CHANNEL_EVENT"

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-eqz v0, :cond_1

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :sswitch_2
    const-string v1, "com.google.android.gms.wearable.DATA_CHANGED"

    .line 38
    .line 39
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    if-eqz v0, :cond_1

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :sswitch_3
    const-string v1, "com.google.android.gms.wearable.NODE_MIGRATED"

    .line 47
    .line 48
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    move-result v0

    .line 52
    if-eqz v0, :cond_1

    .line 53
    .line 54
    goto :goto_0

    .line 55
    :sswitch_4
    const-string v1, "com.google.android.gms.wearable.MESSAGE_RECEIVED"

    .line 56
    .line 57
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result v0

    .line 61
    if-eqz v0, :cond_1

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :sswitch_5
    const-string v1, "com.google.android.gms.wearable.REQUEST_RECEIVED"

    .line 65
    .line 66
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 67
    .line 68
    .line 69
    move-result v0

    .line 70
    if-eqz v0, :cond_1

    .line 71
    .line 72
    goto :goto_0

    .line 73
    :sswitch_6
    const-string v1, "com.google.android.gms.wearable.CAPABILITY_CHANGED"

    .line 74
    .line 75
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 76
    .line 77
    .line 78
    move-result v0

    .line 79
    if-eqz v0, :cond_1

    .line 80
    .line 81
    :goto_0
    iget-object p0, p0, Liw/o2;->zzc:Landroid/os/IBinder;

    .line 82
    .line 83
    return-object p0

    .line 84
    :cond_1
    :goto_1
    const/4 p0, 0x3

    .line 85
    const-string v0, "WearableLS"

    .line 86
    .line 87
    invoke-static {v0, p0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 88
    .line 89
    .line 90
    move-result p0

    .line 91
    if-eqz p0, :cond_2

    .line 92
    .line 93
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 98
    .line 99
    .line 100
    move-result p1

    .line 101
    new-instance v1, Ljava/lang/StringBuilder;

    .line 102
    .line 103
    add-int/lit8 p1, p1, 0x2e

    .line 104
    .line 105
    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 106
    .line 107
    .line 108
    const-string p1, "onBind: Provided bind intent ("

    .line 109
    .line 110
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    .line 112
    .line 113
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    .line 115
    .line 116
    const-string p0, ") is not allowed"

    .line 117
    .line 118
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    .line 127
    .line 128
    :cond_2
    :goto_2
    const/4 p0, 0x0

    .line 129
    return-object p0

    .line 130
    nop

    .line 131
    :sswitch_data_0
    .sparse-switch
        -0x58a77b26 -> :sswitch_6
        -0x43f478a2 -> :sswitch_5
        -0x2ee4df1a -> :sswitch_4
        0x2a067729 -> :sswitch_3
        0x36963f2c -> :sswitch_2
        0x3bd4e991 -> :sswitch_1
        0x5714b7e9 -> :sswitch_0
    .end sparse-switch
.end method

.method public onCapabilityChanged(Liw/s;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onChannelClosed(Liw/t;II)V
    .locals 0

    .line 1
    return-void
.end method

.method public onChannelClosed(Liw/v;II)V
    .locals 0

    .line 2
    return-void
.end method

.method public onChannelOpened(Liw/t;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onChannelOpened(Liw/v;)V
    .locals 0

    .line 2
    return-void
.end method

.method public onConnectedNodes(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Liw/i1;",
            ">;)V"
        }
    .end annotation

    .line 1
    return-void
.end method

.method public onCreate()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    new-instance v1, Landroid/content/ComponentName;

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-direct {v1, p0, v0}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    iput-object v1, p0, Liw/o2;->zza:Landroid/content/ComponentName;

    .line 18
    .line 19
    const/4 v0, 0x3

    .line 20
    const-string v1, "WearableLS"

    .line 21
    .line 22
    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_0

    .line 27
    .line 28
    iget-object v0, p0, Liw/o2;->zza:Landroid/content/ComponentName;

    .line 29
    .line 30
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    const-string v2, "onCreate: "

    .line 35
    .line 36
    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    .line 42
    .line 43
    :cond_0
    new-instance v0, Liw/kb;

    .line 44
    .line 45
    invoke-virtual {p0}, Liw/o2;->getLooper()Landroid/os/Looper;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    invoke-direct {v0, p0, v1}, Liw/kb;-><init>(Liw/o2;Landroid/os/Looper;)V

    .line 50
    .line 51
    .line 52
    iput-object v0, p0, Liw/o2;->zzb:Liw/kb;

    .line 53
    .line 54
    new-instance v0, Landroid/content/Intent;

    .line 55
    .line 56
    const-string v1, "com.google.android.gms.wearable.BIND_LISTENER"

    .line 57
    .line 58
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    iput-object v0, p0, Liw/o2;->zzd:Landroid/content/Intent;

    .line 62
    .line 63
    iget-object v1, p0, Liw/o2;->zza:Landroid/content/ComponentName;

    .line 64
    .line 65
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 66
    .line 67
    .line 68
    new-instance v0, Liw/a5;

    .line 69
    .line 70
    invoke-direct {v0, p0}, Liw/a5;-><init>(Liw/o2;)V

    .line 71
    .line 72
    .line 73
    iput-object v0, p0, Liw/o2;->zzc:Landroid/os/IBinder;

    .line 74
    .line 75
    return-void
.end method

.method public abstract onDataChanged(Liw/d0;)V
.end method

.method public onDestroy()V
    .locals 5

    .line 1
    const-string v0, "WearableLS"

    .line 2
    .line 3
    const-string v1, "onDestroy: mServiceHandler not set, did you override onCreate() but forget to call super.onCreate()? component="

    .line 4
    .line 5
    const/4 v2, 0x3

    .line 6
    invoke-static {v0, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    iget-object v0, p0, Liw/o2;->zza:Landroid/content/ComponentName;

    .line 13
    .line 14
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    const-string v2, "onDestroy: "

    .line 19
    .line 20
    const-string v3, "WearableLS"

    .line 21
    .line 22
    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    .line 28
    .line 29
    :cond_0
    iget-object v0, p0, Liw/o2;->zzf:Ljava/lang/Object;

    .line 30
    .line 31
    monitor-enter v0

    .line 32
    const/4 v2, 0x1

    .line 33
    :try_start_0
    iput-boolean v2, p0, Liw/o2;->zzg:Z

    .line 34
    .line 35
    iget-object v2, p0, Liw/o2;->zzb:Liw/kb;

    .line 36
    .line 37
    if-eqz v2, :cond_1

    .line 38
    .line 39
    invoke-virtual {v2}, Liw/kb;->a()V

    .line 40
    .line 41
    .line 42
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 44
    .line 45
    .line 46
    return-void

    .line 47
    :catchall_0
    move-exception p0

    .line 48
    goto :goto_0

    .line 49
    :cond_1
    :try_start_1
    new-instance v2, Ljava/lang/IllegalStateException;

    .line 50
    .line 51
    iget-object p0, p0, Liw/o2;->zza:Landroid/content/ComponentName;

    .line 52
    .line 53
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 58
    .line 59
    .line 60
    move-result v3

    .line 61
    add-int/lit8 v3, v3, 0x6f

    .line 62
    .line 63
    new-instance v4, Ljava/lang/StringBuilder;

    .line 64
    .line 65
    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    .line 73
    .line 74
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object p0

    .line 78
    invoke-direct {v2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    throw v2

    .line 82
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 83
    throw p0
.end method

.method public onEntityUpdate(Liw/k4;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onInputClosed(Liw/t;II)V
    .locals 0

    .line 1
    return-void
.end method

.method public onInputClosed(Liw/v;II)V
    .locals 0

    .line 2
    return-void
.end method

.method public onMessageReceived(Liw/g1;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onNodeMigrated(Ljava/lang/String;Liw/g0;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onNotificationReceived(Liw/g5;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onOutputClosed(Liw/t;II)V
    .locals 0

    .line 1
    return-void
.end method

.method public onOutputClosed(Liw/v;II)V
    .locals 0

    .line 2
    return-void
.end method

.method public onPeerConnected(Liw/i1;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onPeerDisconnected(Liw/i1;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onRequest(Ljava/lang/String;Ljava/lang/String;[B)Liw/b2;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[B)",
            "Liw/b2;"
        }
    .end annotation

    .line 1
    const/4 p0, 0x0

    .line 2
    return-object p0
.end method

.method public final synthetic zza()Landroid/content/ComponentName;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/o2;->zza:Landroid/content/ComponentName;

    .line 2
    .line 3
    return-object p0
.end method

.method public final synthetic zzb()Liw/kb;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/o2;->zzb:Liw/kb;

    .line 2
    .line 3
    return-object p0
.end method

.method public final synthetic zzc()Landroid/os/IBinder;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/o2;->zzc:Landroid/os/IBinder;

    .line 2
    .line 3
    return-object p0
.end method

.method public final synthetic zzd()Landroid/content/Intent;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/o2;->zzd:Landroid/content/Intent;

    .line 2
    .line 3
    return-object p0
.end method

.method public final synthetic zze()Landroid/os/HandlerThread;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/o2;->zze:Landroid/os/HandlerThread;

    .line 2
    .line 3
    return-object p0
.end method

.method public final synthetic zzf(Landroid/os/HandlerThread;)V
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    iput-object p1, p0, Liw/o2;->zze:Landroid/os/HandlerThread;

    .line 3
    .line 4
    return-void
.end method

.method public final synthetic zzg()Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/o2;->zzf:Ljava/lang/Object;

    .line 2
    .line 3
    return-object p0
.end method

.method public final synthetic zzh()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Liw/o2;->zzg:Z

    .line 2
    .line 3
    return p0
.end method

.method public final synthetic zzi()Liw/i5;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/o2;->zzh:Liw/i5;

    .line 2
    .line 3
    return-object p0
.end method
