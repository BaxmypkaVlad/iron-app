.class public final Liw/j6;
.super Liw/h3;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"


# instance fields
.field public b:Lcom/google/android/gms/common/internal/a;

.field public final c:I


# direct methods
.method public constructor <init>(Lcom/google/android/gms/common/internal/a;I)V
    .locals 2

    .line 1
    const-string v0, "com.google.android.gms.common.internal.IGmsCallbacks"

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {p0, v1, v0}, Liw/h3;-><init>(ILjava/lang/String;)V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Liw/j6;->b:Lcom/google/android/gms/common/internal/a;

    .line 8
    .line 9
    iput p2, p0, Liw/j6;->c:I

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final g(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .locals 7

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    if-eq p1, v1, :cond_7

    .line 4
    .line 5
    const/4 v2, 0x2

    .line 6
    if-eq p1, v2, :cond_6

    .line 7
    .line 8
    const/4 v2, 0x3

    .line 9
    if-eq p1, v2, :cond_0

    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    return p0

    .line 13
    :cond_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    sget-object v3, Liw/fa;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 22
    .line 23
    invoke-static {p2, v3}, Liw/p5;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    check-cast v3, Liw/fa;

    .line 28
    .line 29
    invoke-static {p2}, Liw/p5;->b(Landroid/os/Parcel;)V

    .line 30
    .line 31
    .line 32
    iget-object p2, p0, Liw/j6;->b:Lcom/google/android/gms/common/internal/a;

    .line 33
    .line 34
    const-string v4, "onPostInitCompleteWithConnectionInfo can be called only once per call togetRemoteService"

    .line 35
    .line 36
    invoke-static {p2, v4}, Liw/z0;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    invoke-static {v3}, Liw/z0;->e(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    iput-object v3, p2, Lcom/google/android/gms/common/internal/a;->u:Liw/fa;

    .line 43
    .line 44
    instance-of p2, p2, Liw/qa;

    .line 45
    .line 46
    if-eqz p2, :cond_5

    .line 47
    .line 48
    iget-object p2, v3, Liw/fa;->d:Liw/z;

    .line 49
    .line 50
    invoke-static {}, Liw/u1;->b()Liw/u1;

    .line 51
    .line 52
    .line 53
    move-result-object v4

    .line 54
    if-nez p2, :cond_1

    .line 55
    .line 56
    move-object p2, v0

    .line 57
    goto :goto_0

    .line 58
    :cond_1
    iget-object p2, p2, Liw/z;->a:Liw/v1;

    .line 59
    .line 60
    :goto_0
    monitor-enter v4

    .line 61
    if-nez p2, :cond_4

    .line 62
    .line 63
    :try_start_0
    sget-object p2, Liw/u1;->c:Liw/v1;

    .line 64
    .line 65
    :cond_2
    :goto_1
    iput-object p2, v4, Liw/u1;->a:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    .line 67
    :cond_3
    monitor-exit v4

    .line 68
    goto :goto_3

    .line 69
    :catchall_0
    move-exception p0

    .line 70
    goto :goto_2

    .line 71
    :cond_4
    :try_start_1
    iget-object v5, v4, Liw/u1;->a:Ljava/lang/Object;

    .line 72
    .line 73
    check-cast v5, Liw/v1;

    .line 74
    .line 75
    if-eqz v5, :cond_2

    .line 76
    .line 77
    iget v5, v5, Liw/v1;->a:I

    .line 78
    .line 79
    iget v6, p2, Liw/v1;->a:I

    .line 80
    .line 81
    if-ge v5, v6, :cond_3

    .line 82
    .line 83
    goto :goto_1

    .line 84
    :goto_2
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 85
    throw p0

    .line 86
    :cond_5
    :goto_3
    iget-object p2, v3, Liw/fa;->a:Landroid/os/Bundle;

    .line 87
    .line 88
    iget-object v3, p0, Liw/j6;->b:Lcom/google/android/gms/common/internal/a;

    .line 89
    .line 90
    const-string v4, "onPostInitComplete can be called only once per call to getRemoteService"

    .line 91
    .line 92
    invoke-static {v3, v4}, Liw/z0;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    iget-object v3, p0, Liw/j6;->b:Lcom/google/android/gms/common/internal/a;

    .line 96
    .line 97
    iget v4, p0, Liw/j6;->c:I

    .line 98
    .line 99
    invoke-virtual {v3, p1, v2, p2, v4}, Lcom/google/android/gms/common/internal/a;->w(ILandroid/os/IBinder;Landroid/os/Bundle;I)V

    .line 100
    .line 101
    .line 102
    iput-object v0, p0, Liw/j6;->b:Lcom/google/android/gms/common/internal/a;

    .line 103
    .line 104
    goto :goto_4

    .line 105
    :cond_6
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 106
    .line 107
    .line 108
    sget-object p0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 109
    .line 110
    invoke-static {p2, p0}, Liw/p5;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    check-cast p0, Landroid/os/Bundle;

    .line 115
    .line 116
    invoke-static {p2}, Liw/p5;->b(Landroid/os/Parcel;)V

    .line 117
    .line 118
    .line 119
    new-instance p0, Ljava/lang/Exception;

    .line 120
    .line 121
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 122
    .line 123
    .line 124
    const-string p1, "GmsClient"

    .line 125
    .line 126
    const-string p2, "received deprecated onAccountValidationComplete callback, ignoring"

    .line 127
    .line 128
    invoke-static {p1, p2, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 129
    .line 130
    .line 131
    goto :goto_4

    .line 132
    :cond_7
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 133
    .line 134
    .line 135
    move-result p1

    .line 136
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 137
    .line 138
    .line 139
    move-result-object v2

    .line 140
    sget-object v3, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 141
    .line 142
    invoke-static {p2, v3}, Liw/p5;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 143
    .line 144
    .line 145
    move-result-object v3

    .line 146
    check-cast v3, Landroid/os/Bundle;

    .line 147
    .line 148
    invoke-static {p2}, Liw/p5;->b(Landroid/os/Parcel;)V

    .line 149
    .line 150
    .line 151
    iget-object p2, p0, Liw/j6;->b:Lcom/google/android/gms/common/internal/a;

    .line 152
    .line 153
    const-string v4, "onPostInitComplete can be called only once per call to getRemoteService"

    .line 154
    .line 155
    invoke-static {p2, v4}, Liw/z0;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 156
    .line 157
    .line 158
    iget-object p2, p0, Liw/j6;->b:Lcom/google/android/gms/common/internal/a;

    .line 159
    .line 160
    iget v4, p0, Liw/j6;->c:I

    .line 161
    .line 162
    invoke-virtual {p2, p1, v2, v3, v4}, Lcom/google/android/gms/common/internal/a;->w(ILandroid/os/IBinder;Landroid/os/Bundle;I)V

    .line 163
    .line 164
    .line 165
    iput-object v0, p0, Liw/j6;->b:Lcom/google/android/gms/common/internal/a;

    .line 166
    .line 167
    :goto_4
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 168
    .line 169
    .line 170
    return v1
.end method
