.class public final Liw/r0;
.super Liw/s0;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"


# static fields
.field public static final b:Ljava/lang/Object;

.field public static final c:Liw/r0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/Object;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Liw/r0;->b:Ljava/lang/Object;

    .line 7
    .line 8
    new-instance v0, Liw/r0;

    .line 9
    .line 10
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v0, Liw/r0;->c:Liw/r0;

    .line 14
    .line 15
    return-void
.end method

.method public static e(Landroid/app/Activity;ILiw/n3;Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog;
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p1, :cond_0

    .line 3
    .line 4
    return-object v0

    .line 5
    :cond_0
    new-instance v1, Landroid/util/TypedValue;

    .line 6
    .line 7
    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    const v3, 0x1010309

    .line 15
    .line 16
    .line 17
    const/4 v4, 0x1

    .line 18
    invoke-virtual {v2, v3, v1, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    iget v1, v1, Landroid/util/TypedValue;->resourceId:I

    .line 26
    .line 27
    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    const-string v2, "Theme.Dialog.Alert"

    .line 32
    .line 33
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result v1

    .line 37
    if-eqz v1, :cond_1

    .line 38
    .line 39
    new-instance v0, Landroid/app/AlertDialog$Builder;

    .line 40
    .line 41
    const/4 v1, 0x5

    .line 42
    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 43
    .line 44
    .line 45
    :cond_1
    if-nez v0, :cond_2

    .line 46
    .line 47
    new-instance v0, Landroid/app/AlertDialog$Builder;

    .line 48
    .line 49
    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 50
    .line 51
    .line 52
    :cond_2
    invoke-static {p0, p1}, Liw/f3;->b(Landroid/content/Context;I)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v1

    .line 56
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 57
    .line 58
    .line 59
    if-eqz p3, :cond_3

    .line 60
    .line 61
    invoke-virtual {v0, p3}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    .line 62
    .line 63
    .line 64
    :cond_3
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 65
    .line 66
    .line 67
    move-result-object p3

    .line 68
    if-eq p1, v4, :cond_6

    .line 69
    .line 70
    const/4 v1, 0x2

    .line 71
    if-eq p1, v1, :cond_5

    .line 72
    .line 73
    const/4 v1, 0x3

    .line 74
    if-eq p1, v1, :cond_4

    .line 75
    .line 76
    const v1, 0x104000a

    .line 77
    .line 78
    .line 79
    invoke-virtual {p3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object p3

    .line 83
    goto :goto_0

    .line 84
    :cond_4
    const/high16 v1, 0x7f080000

    .line 85
    .line 86
    invoke-virtual {p3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p3

    .line 90
    goto :goto_0

    .line 91
    :cond_5
    const v1, 0x7f08000a

    .line 92
    .line 93
    .line 94
    invoke-virtual {p3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object p3

    .line 98
    goto :goto_0

    .line 99
    :cond_6
    const v1, 0x7f080003

    .line 100
    .line 101
    .line 102
    invoke-virtual {p3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object p3

    .line 106
    :goto_0
    if-eqz p3, :cond_7

    .line 107
    .line 108
    invoke-virtual {v0, p3, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 109
    .line 110
    .line 111
    :cond_7
    invoke-static {p0, p1}, Liw/f3;->c(Landroid/content/Context;I)Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object p0

    .line 115
    if-eqz p0, :cond_8

    .line 116
    .line 117
    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 118
    .line 119
    .line 120
    :cond_8
    new-instance p0, Ljava/lang/StringBuilder;

    .line 121
    .line 122
    const-string p2, "Creating dialog for Google Play services availability issue. ConnectionResult="

    .line 123
    .line 124
    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 125
    .line 126
    .line 127
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 128
    .line 129
    .line 130
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object p0

    .line 134
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 135
    .line 136
    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    .line 137
    .line 138
    .line 139
    const-string p2, "GoogleApiAvailability"

    .line 140
    .line 141
    invoke-static {p2, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 142
    .line 143
    .line 144
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    .line 145
    .line 146
    .line 147
    move-result-object p0

    .line 148
    return-object p0
.end method

.method public static f(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;Landroid/content/DialogInterface$OnCancelListener;)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    new-instance v0, Liw/k0;

    .line 6
    .line 7
    invoke-direct {v0}, Landroid/app/DialogFragment;-><init>()V

    .line 8
    .line 9
    .line 10
    const-string v1, "Cannot display null dialog"

    .line 11
    .line 12
    invoke-static {p1, v1}, Liw/z0;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const/4 v1, 0x0

    .line 16
    invoke-virtual {p1, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p1, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 20
    .line 21
    .line 22
    iput-object p1, v0, Liw/k0;->a:Landroid/app/Dialog;

    .line 23
    .line 24
    if-eqz p3, :cond_0

    .line 25
    .line 26
    iput-object p3, v0, Liw/k0;->b:Landroid/content/DialogInterface$OnCancelListener;

    .line 27
    .line 28
    :cond_0
    invoke-virtual {v0, p0, p2}, Landroid/app/DialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method


# virtual methods
.method public final d(Lcom/google/android/gms/common/api/GoogleApiActivity;ILcom/google/android/gms/common/api/GoogleApiActivity;)V
    .locals 2

    .line 1
    const-string v0, "d"

    .line 2
    .line 3
    invoke-super {p0, p1, p2, v0}, Liw/s0;->a(Landroid/content/Context;ILjava/lang/String;)Landroid/content/Intent;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    new-instance v0, Liw/n3;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-direct {v0, p0, p1, v1}, Liw/n3;-><init>(Landroid/content/Intent;Ljava/lang/Object;I)V

    .line 11
    .line 12
    .line 13
    invoke-static {p1, p2, v0, p3}, Liw/r0;->e(Landroid/app/Activity;ILiw/n3;Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    if-nez p0, :cond_0

    .line 18
    .line 19
    return-void

    .line 20
    :cond_0
    const-string p2, "GooglePlayServicesErrorDialog"

    .line 21
    .line 22
    invoke-static {p1, p0, p2, p3}, Liw/r0;->f(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;Landroid/content/DialogInterface$OnCancelListener;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public final g(Landroid/content/Context;ILandroid/app/PendingIntent;)V
    .locals 19

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move/from16 v1, p2

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    new-instance v3, Ljava/lang/StringBuilder;

    .line 8
    .line 9
    const-string v4, "GMS core API Availability. ConnectionResult="

    .line 10
    .line 11
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const-string v4, ", tag=null"

    .line 18
    .line 19
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v3

    .line 26
    new-instance v4, Ljava/lang/IllegalArgumentException;

    .line 27
    .line 28
    invoke-direct {v4}, Ljava/lang/IllegalArgumentException;-><init>()V

    .line 29
    .line 30
    .line 31
    const-string v5, "GoogleApiAvailability"

    .line 32
    .line 33
    invoke-static {v5, v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 34
    .line 35
    .line 36
    const/16 v3, 0x12

    .line 37
    .line 38
    const/4 v4, 0x1

    .line 39
    if-ne v1, v3, :cond_0

    .line 40
    .line 41
    new-instance v1, Liw/p3;

    .line 42
    .line 43
    move-object/from16 v2, p0

    .line 44
    .line 45
    invoke-direct {v1, v2, v0}, Liw/p3;-><init>(Liw/r0;Landroid/content/Context;)V

    .line 46
    .line 47
    .line 48
    const-wide/32 v2, 0x1d4c0

    .line 49
    .line 50
    .line 51
    invoke-virtual {v1, v4, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 52
    .line 53
    .line 54
    return-void

    .line 55
    :cond_0
    const/4 v3, 0x6

    .line 56
    if-nez v2, :cond_2

    .line 57
    .line 58
    if-ne v1, v3, :cond_1

    .line 59
    .line 60
    const-string v0, "GoogleApiAvailability"

    .line 61
    .line 62
    const-string v1, "Missing resolution for ConnectionResult.RESOLUTION_REQUIRED. Call GoogleApiAvailability#showErrorNotification(Context, ConnectionResult) instead."

    .line 63
    .line 64
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    .line 66
    .line 67
    :cond_1
    return-void

    .line 68
    :cond_2
    if-ne v1, v3, :cond_3

    .line 69
    .line 70
    const-string v5, "common_google_play_services_resolution_required_title"

    .line 71
    .line 72
    invoke-static {v0, v5}, Liw/f3;->e(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v5

    .line 76
    goto :goto_0

    .line 77
    :cond_3
    invoke-static/range {p1 .. p2}, Liw/f3;->c(Landroid/content/Context;I)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v5

    .line 81
    :goto_0
    const v6, 0x7f080007

    .line 82
    .line 83
    .line 84
    if-nez v5, :cond_4

    .line 85
    .line 86
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 87
    .line 88
    .line 89
    move-result-object v5

    .line 90
    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v5

    .line 94
    :cond_4
    if-eq v1, v3, :cond_6

    .line 95
    .line 96
    const/16 v3, 0x13

    .line 97
    .line 98
    if-ne v1, v3, :cond_5

    .line 99
    .line 100
    goto :goto_1

    .line 101
    :cond_5
    invoke-static/range {p1 .. p2}, Liw/f3;->b(Landroid/content/Context;I)Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object v3

    .line 105
    goto :goto_2

    .line 106
    :cond_6
    :goto_1
    invoke-static {v0}, Liw/f3;->a(Landroid/content/Context;)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v3

    .line 110
    const-string v7, "common_google_play_services_resolution_required_text"

    .line 111
    .line 112
    invoke-static {v0, v7, v3}, Liw/f3;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object v3

    .line 116
    :goto_2
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 117
    .line 118
    .line 119
    move-result-object v7

    .line 120
    const-string v8, "notification"

    .line 121
    .line 122
    invoke-virtual {v0, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 123
    .line 124
    .line 125
    move-result-object v8

    .line 126
    invoke-static {v8}, Liw/z0;->e(Ljava/lang/Object;)V

    .line 127
    .line 128
    .line 129
    check-cast v8, Landroid/app/NotificationManager;

    .line 130
    .line 131
    new-instance v9, Liw/l1;

    .line 132
    .line 133
    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    .line 134
    .line 135
    .line 136
    new-instance v10, Ljava/util/ArrayList;

    .line 137
    .line 138
    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 139
    .line 140
    .line 141
    new-instance v11, Ljava/util/ArrayList;

    .line 142
    .line 143
    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 144
    .line 145
    .line 146
    iput-boolean v4, v9, Liw/l1;->e:Z

    .line 147
    .line 148
    const/4 v12, 0x0

    .line 149
    iput-boolean v12, v9, Liw/l1;->g:Z

    .line 150
    .line 151
    new-instance v13, Landroid/app/Notification;

    .line 152
    .line 153
    invoke-direct {v13}, Landroid/app/Notification;-><init>()V

    .line 154
    .line 155
    .line 156
    const/4 v14, 0x0

    .line 157
    iput-object v14, v9, Liw/l1;->i:Ljava/lang/String;

    .line 158
    .line 159
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 160
    .line 161
    .line 162
    move-result-wide v14

    .line 163
    iput-wide v14, v13, Landroid/app/Notification;->when:J

    .line 164
    .line 165
    const/4 v14, -0x1

    .line 166
    iput v14, v13, Landroid/app/Notification;->audioStreamType:I

    .line 167
    .line 168
    iput v12, v9, Liw/l1;->d:I

    .line 169
    .line 170
    new-instance v15, Ljava/util/ArrayList;

    .line 171
    .line 172
    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 173
    .line 174
    .line 175
    iput-object v15, v9, Liw/l1;->k:Ljava/util/ArrayList;

    .line 176
    .line 177
    iput-boolean v4, v9, Liw/l1;->j:Z

    .line 178
    .line 179
    iput-boolean v4, v9, Liw/l1;->g:Z

    .line 180
    .line 181
    iget v15, v13, Landroid/app/Notification;->flags:I

    .line 182
    .line 183
    or-int/lit8 v15, v15, 0x10

    .line 184
    .line 185
    iput v15, v13, Landroid/app/Notification;->flags:I

    .line 186
    .line 187
    invoke-static {v5}, Liw/l1;->a(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 188
    .line 189
    .line 190
    move-result-object v5

    .line 191
    iput-object v5, v9, Liw/l1;->a:Ljava/lang/CharSequence;

    .line 192
    .line 193
    new-instance v5, Liw/e;

    .line 194
    .line 195
    const/4 v15, 0x1

    .line 196
    invoke-direct {v5, v15}, Liw/e;-><init>(I)V

    .line 197
    .line 198
    .line 199
    invoke-static {v3}, Liw/l1;->a(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 200
    .line 201
    .line 202
    move-result-object v15

    .line 203
    iput-object v15, v5, Liw/e;->c:Ljava/lang/Object;

    .line 204
    .line 205
    iget-object v15, v9, Liw/l1;->f:Liw/e;

    .line 206
    .line 207
    if-eq v15, v5, :cond_7

    .line 208
    .line 209
    iput-object v5, v9, Liw/l1;->f:Liw/e;

    .line 210
    .line 211
    invoke-virtual {v5, v9}, Liw/e;->e(Liw/l1;)V

    .line 212
    .line 213
    .line 214
    :cond_7
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 215
    .line 216
    .line 217
    move-result-object v5

    .line 218
    sget-object v15, Liw/z0;->k:Ljava/lang/Boolean;

    .line 219
    .line 220
    if-nez v15, :cond_8

    .line 221
    .line 222
    const-string v15, "android.hardware.type.watch"

    .line 223
    .line 224
    invoke-virtual {v5, v15}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 225
    .line 226
    .line 227
    move-result v5

    .line 228
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 229
    .line 230
    .line 231
    move-result-object v5

    .line 232
    sput-object v5, Liw/z0;->k:Ljava/lang/Boolean;

    .line 233
    .line 234
    :cond_8
    sget-object v5, Liw/z0;->k:Ljava/lang/Boolean;

    .line 235
    .line 236
    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    .line 237
    .line 238
    .line 239
    move-result v5

    .line 240
    const/4 v15, 0x2

    .line 241
    if-eqz v5, :cond_a

    .line 242
    .line 243
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    .line 244
    .line 245
    .line 246
    move-result-object v3

    .line 247
    iget v3, v3, Landroid/content/pm/ApplicationInfo;->icon:I

    .line 248
    .line 249
    iput v3, v13, Landroid/app/Notification;->icon:I

    .line 250
    .line 251
    iput v15, v9, Liw/l1;->d:I

    .line 252
    .line 253
    invoke-static {v0}, Liw/z0;->r(Landroid/content/Context;)Z

    .line 254
    .line 255
    .line 256
    move-result v3

    .line 257
    if-eqz v3, :cond_9

    .line 258
    .line 259
    const v3, 0x7f08000f

    .line 260
    .line 261
    .line 262
    invoke-virtual {v7, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 263
    .line 264
    .line 265
    move-result-object v3

    .line 266
    new-instance v5, Liw/k1;

    .line 267
    .line 268
    invoke-direct {v5, v3, v2}, Liw/k1;-><init>(Ljava/lang/String;Landroid/app/PendingIntent;)V

    .line 269
    .line 270
    .line 271
    invoke-virtual {v10, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 272
    .line 273
    .line 274
    goto :goto_3

    .line 275
    :cond_9
    iput-object v2, v9, Liw/l1;->c:Landroid/app/PendingIntent;

    .line 276
    .line 277
    goto :goto_3

    .line 278
    :cond_a
    const v5, 0x108008a

    .line 279
    .line 280
    .line 281
    iput v5, v13, Landroid/app/Notification;->icon:I

    .line 282
    .line 283
    invoke-virtual {v7, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 284
    .line 285
    .line 286
    move-result-object v5

    .line 287
    invoke-static {v5}, Liw/l1;->a(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 288
    .line 289
    .line 290
    move-result-object v5

    .line 291
    iput-object v5, v13, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    .line 292
    .line 293
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 294
    .line 295
    .line 296
    move-result-wide v5

    .line 297
    iput-wide v5, v13, Landroid/app/Notification;->when:J

    .line 298
    .line 299
    iput-object v2, v9, Liw/l1;->c:Landroid/app/PendingIntent;

    .line 300
    .line 301
    invoke-static {v3}, Liw/l1;->a(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 302
    .line 303
    .line 304
    move-result-object v2

    .line 305
    iput-object v2, v9, Liw/l1;->b:Ljava/lang/CharSequence;

    .line 306
    .line 307
    :goto_3
    sget-object v2, Liw/r0;->b:Ljava/lang/Object;

    .line 308
    .line 309
    monitor-enter v2

    .line 310
    :try_start_0
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 311
    const-string v2, "com.google.android.gms.availability"

    .line 312
    .line 313
    invoke-virtual {v8, v2}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    .line 314
    .line 315
    .line 316
    move-result-object v3

    .line 317
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 318
    .line 319
    .line 320
    move-result-object v5

    .line 321
    const v6, 0x7f080006

    .line 322
    .line 323
    .line 324
    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 325
    .line 326
    .line 327
    move-result-object v5

    .line 328
    const/4 v6, 0x4

    .line 329
    if-nez v3, :cond_b

    .line 330
    .line 331
    new-instance v3, Landroid/app/NotificationChannel;

    .line 332
    .line 333
    invoke-direct {v3, v2, v5, v6}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 334
    .line 335
    .line 336
    invoke-virtual {v8, v3}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 337
    .line 338
    .line 339
    goto :goto_4

    .line 340
    :cond_b
    invoke-virtual {v3}, Landroid/app/NotificationChannel;->getName()Ljava/lang/CharSequence;

    .line 341
    .line 342
    .line 343
    move-result-object v7

    .line 344
    invoke-virtual {v5, v7}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    .line 345
    .line 346
    .line 347
    move-result v7

    .line 348
    if-nez v7, :cond_c

    .line 349
    .line 350
    invoke-virtual {v3, v5}, Landroid/app/NotificationChannel;->setName(Ljava/lang/CharSequence;)V

    .line 351
    .line 352
    .line 353
    invoke-virtual {v8, v3}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 354
    .line 355
    .line 356
    :cond_c
    :goto_4
    iput-object v2, v9, Liw/l1;->i:Ljava/lang/String;

    .line 357
    .line 358
    const-string v2, "android.support.allowGeneratedReplies"

    .line 359
    .line 360
    const-string v3, "android.car.EXTENSIONS"

    .line 361
    .line 362
    new-instance v5, Ljava/util/ArrayList;

    .line 363
    .line 364
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 365
    .line 366
    .line 367
    new-instance v5, Landroid/os/Bundle;

    .line 368
    .line 369
    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 370
    .line 371
    .line 372
    new-instance v7, Landroid/app/Notification$Builder;

    .line 373
    .line 374
    iget-object v6, v9, Liw/l1;->i:Ljava/lang/String;

    .line 375
    .line 376
    invoke-direct {v7, v0, v6}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 377
    .line 378
    .line 379
    move-object v6, v5

    .line 380
    iget-wide v4, v13, Landroid/app/Notification;->when:J

    .line 381
    .line 382
    invoke-virtual {v7, v4, v5}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    .line 383
    .line 384
    .line 385
    move-result-object v4

    .line 386
    iget v5, v13, Landroid/app/Notification;->icon:I

    .line 387
    .line 388
    iget v0, v13, Landroid/app/Notification;->iconLevel:I

    .line 389
    .line 390
    invoke-virtual {v4, v5, v0}, Landroid/app/Notification$Builder;->setSmallIcon(II)Landroid/app/Notification$Builder;

    .line 391
    .line 392
    .line 393
    move-result-object v0

    .line 394
    iget-object v4, v13, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    .line 395
    .line 396
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setContent(Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;

    .line 397
    .line 398
    .line 399
    move-result-object v0

    .line 400
    iget-object v4, v13, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    .line 401
    .line 402
    const/4 v5, 0x0

    .line 403
    invoke-virtual {v0, v4, v5}, Landroid/app/Notification$Builder;->setTicker(Ljava/lang/CharSequence;Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;

    .line 404
    .line 405
    .line 406
    move-result-object v0

    .line 407
    iget-object v4, v13, Landroid/app/Notification;->vibrate:[J

    .line 408
    .line 409
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setVibrate([J)Landroid/app/Notification$Builder;

    .line 410
    .line 411
    .line 412
    move-result-object v0

    .line 413
    iget v4, v13, Landroid/app/Notification;->ledARGB:I

    .line 414
    .line 415
    iget v5, v13, Landroid/app/Notification;->ledOnMS:I

    .line 416
    .line 417
    move/from16 v16, v15

    .line 418
    .line 419
    iget v15, v13, Landroid/app/Notification;->ledOffMS:I

    .line 420
    .line 421
    invoke-virtual {v0, v4, v5, v15}, Landroid/app/Notification$Builder;->setLights(III)Landroid/app/Notification$Builder;

    .line 422
    .line 423
    .line 424
    move-result-object v0

    .line 425
    iget v4, v13, Landroid/app/Notification;->flags:I

    .line 426
    .line 427
    and-int/lit8 v4, v4, 0x2

    .line 428
    .line 429
    if-eqz v4, :cond_d

    .line 430
    .line 431
    const/4 v4, 0x1

    .line 432
    goto :goto_5

    .line 433
    :cond_d
    move v4, v12

    .line 434
    :goto_5
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    .line 435
    .line 436
    .line 437
    move-result-object v0

    .line 438
    iget v4, v13, Landroid/app/Notification;->flags:I

    .line 439
    .line 440
    and-int/lit8 v4, v4, 0x8

    .line 441
    .line 442
    if-eqz v4, :cond_e

    .line 443
    .line 444
    const/4 v4, 0x1

    .line 445
    goto :goto_6

    .line 446
    :cond_e
    move v4, v12

    .line 447
    :goto_6
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    .line 448
    .line 449
    .line 450
    move-result-object v0

    .line 451
    iget v4, v13, Landroid/app/Notification;->flags:I

    .line 452
    .line 453
    and-int/lit8 v4, v4, 0x10

    .line 454
    .line 455
    if-eqz v4, :cond_f

    .line 456
    .line 457
    const/4 v4, 0x1

    .line 458
    goto :goto_7

    .line 459
    :cond_f
    move v4, v12

    .line 460
    :goto_7
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 461
    .line 462
    .line 463
    move-result-object v0

    .line 464
    iget v4, v13, Landroid/app/Notification;->defaults:I

    .line 465
    .line 466
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setDefaults(I)Landroid/app/Notification$Builder;

    .line 467
    .line 468
    .line 469
    move-result-object v0

    .line 470
    iget-object v4, v9, Liw/l1;->a:Ljava/lang/CharSequence;

    .line 471
    .line 472
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 473
    .line 474
    .line 475
    move-result-object v0

    .line 476
    iget-object v4, v9, Liw/l1;->b:Ljava/lang/CharSequence;

    .line 477
    .line 478
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 479
    .line 480
    .line 481
    move-result-object v0

    .line 482
    const/4 v5, 0x0

    .line 483
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setContentInfo(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 484
    .line 485
    .line 486
    move-result-object v0

    .line 487
    iget-object v4, v9, Liw/l1;->c:Landroid/app/PendingIntent;

    .line 488
    .line 489
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 490
    .line 491
    .line 492
    move-result-object v0

    .line 493
    iget-object v4, v13, Landroid/app/Notification;->deleteIntent:Landroid/app/PendingIntent;

    .line 494
    .line 495
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 496
    .line 497
    .line 498
    move-result-object v0

    .line 499
    iget v4, v13, Landroid/app/Notification;->flags:I

    .line 500
    .line 501
    and-int/lit16 v4, v4, 0x80

    .line 502
    .line 503
    if-eqz v4, :cond_10

    .line 504
    .line 505
    const/4 v4, 0x1

    .line 506
    goto :goto_8

    .line 507
    :cond_10
    move v4, v12

    .line 508
    :goto_8
    invoke-virtual {v0, v5, v4}, Landroid/app/Notification$Builder;->setFullScreenIntent(Landroid/app/PendingIntent;Z)Landroid/app/Notification$Builder;

    .line 509
    .line 510
    .line 511
    move-result-object v0

    .line 512
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroid/app/Notification$Builder;

    .line 513
    .line 514
    .line 515
    move-result-object v0

    .line 516
    invoke-virtual {v0, v12}, Landroid/app/Notification$Builder;->setNumber(I)Landroid/app/Notification$Builder;

    .line 517
    .line 518
    .line 519
    move-result-object v0

    .line 520
    invoke-virtual {v0, v12, v12, v12}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    .line 521
    .line 522
    .line 523
    invoke-virtual {v7, v5}, Landroid/app/Notification$Builder;->setSubText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 524
    .line 525
    .line 526
    move-result-object v0

    .line 527
    invoke-virtual {v0, v12}, Landroid/app/Notification$Builder;->setUsesChronometer(Z)Landroid/app/Notification$Builder;

    .line 528
    .line 529
    .line 530
    move-result-object v0

    .line 531
    iget v4, v9, Liw/l1;->d:I

    .line 532
    .line 533
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    .line 534
    .line 535
    .line 536
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    .line 537
    .line 538
    .line 539
    move-result v4

    .line 540
    move v0, v12

    .line 541
    :goto_9
    if-ge v0, v4, :cond_1c

    .line 542
    .line 543
    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 544
    .line 545
    .line 546
    move-result-object v15

    .line 547
    add-int/lit8 v17, v0, 0x1

    .line 548
    .line 549
    check-cast v15, Liw/k1;

    .line 550
    .line 551
    iget-object v0, v15, Liw/k1;->b:Landroidx/core/graphics/drawable/IconCompat;

    .line 552
    .line 553
    if-nez v0, :cond_11

    .line 554
    .line 555
    iget v0, v15, Liw/k1;->e:I

    .line 556
    .line 557
    if-eqz v0, :cond_11

    .line 558
    .line 559
    invoke-static {v0}, Landroidx/core/graphics/drawable/IconCompat;->a(I)Landroidx/core/graphics/drawable/IconCompat;

    .line 560
    .line 561
    .line 562
    move-result-object v0

    .line 563
    iput-object v0, v15, Liw/k1;->b:Landroidx/core/graphics/drawable/IconCompat;

    .line 564
    .line 565
    :cond_11
    iget-object v0, v15, Liw/k1;->b:Landroidx/core/graphics/drawable/IconCompat;

    .line 566
    .line 567
    new-instance v12, Landroid/app/Notification$Action$Builder;

    .line 568
    .line 569
    if-nez v0, :cond_12

    .line 570
    .line 571
    move/from16 v18, v4

    .line 572
    .line 573
    const/4 v0, 0x0

    .line 574
    goto/16 :goto_c

    .line 575
    .line 576
    :cond_12
    iget v5, v0, Landroidx/core/graphics/drawable/IconCompat;->a:I

    .line 577
    .line 578
    if-eq v5, v14, :cond_19

    .line 579
    .line 580
    const/4 v14, 0x1

    .line 581
    if-eq v5, v14, :cond_17

    .line 582
    .line 583
    move-object v14, v0

    .line 584
    move/from16 v0, v16

    .line 585
    .line 586
    if-eq v5, v0, :cond_16

    .line 587
    .line 588
    const/4 v0, 0x3

    .line 589
    if-eq v5, v0, :cond_15

    .line 590
    .line 591
    const/4 v0, 0x4

    .line 592
    if-eq v5, v0, :cond_14

    .line 593
    .line 594
    const/4 v0, 0x5

    .line 595
    if-ne v5, v0, :cond_13

    .line 596
    .line 597
    iget-object v0, v14, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    .line 598
    .line 599
    check-cast v0, Landroid/graphics/Bitmap;

    .line 600
    .line 601
    invoke-static {v0}, Landroid/graphics/drawable/Icon;->createWithAdaptiveBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;

    .line 602
    .line 603
    .line 604
    move-result-object v0

    .line 605
    :goto_a
    move/from16 v18, v4

    .line 606
    .line 607
    goto :goto_b

    .line 608
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 609
    .line 610
    const-string v1, "Unknown type"

    .line 611
    .line 612
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 613
    .line 614
    .line 615
    throw v0

    .line 616
    :cond_14
    iget-object v0, v14, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    .line 617
    .line 618
    check-cast v0, Ljava/lang/String;

    .line 619
    .line 620
    invoke-static {v0}, Landroid/graphics/drawable/Icon;->createWithContentUri(Ljava/lang/String;)Landroid/graphics/drawable/Icon;

    .line 621
    .line 622
    .line 623
    move-result-object v0

    .line 624
    goto :goto_a

    .line 625
    :cond_15
    iget-object v0, v14, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    .line 626
    .line 627
    check-cast v0, [B

    .line 628
    .line 629
    iget v5, v14, Landroidx/core/graphics/drawable/IconCompat;->e:I

    .line 630
    .line 631
    move/from16 v18, v4

    .line 632
    .line 633
    iget v4, v14, Landroidx/core/graphics/drawable/IconCompat;->f:I

    .line 634
    .line 635
    invoke-static {v0, v5, v4}, Landroid/graphics/drawable/Icon;->createWithData([BII)Landroid/graphics/drawable/Icon;

    .line 636
    .line 637
    .line 638
    move-result-object v0

    .line 639
    goto :goto_b

    .line 640
    :cond_16
    move/from16 v18, v4

    .line 641
    .line 642
    invoke-virtual {v14}, Landroidx/core/graphics/drawable/IconCompat;->c()Ljava/lang/String;

    .line 643
    .line 644
    .line 645
    move-result-object v0

    .line 646
    iget v4, v14, Landroidx/core/graphics/drawable/IconCompat;->e:I

    .line 647
    .line 648
    invoke-static {v0, v4}, Landroid/graphics/drawable/Icon;->createWithResource(Ljava/lang/String;I)Landroid/graphics/drawable/Icon;

    .line 649
    .line 650
    .line 651
    move-result-object v0

    .line 652
    goto :goto_b

    .line 653
    :cond_17
    move-object v14, v0

    .line 654
    move/from16 v18, v4

    .line 655
    .line 656
    iget-object v0, v14, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    .line 657
    .line 658
    check-cast v0, Landroid/graphics/Bitmap;

    .line 659
    .line 660
    invoke-static {v0}, Landroid/graphics/drawable/Icon;->createWithBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;

    .line 661
    .line 662
    .line 663
    move-result-object v0

    .line 664
    :goto_b
    iget-object v4, v14, Landroidx/core/graphics/drawable/IconCompat;->g:Landroid/content/res/ColorStateList;

    .line 665
    .line 666
    if-eqz v4, :cond_18

    .line 667
    .line 668
    invoke-virtual {v0, v4}, Landroid/graphics/drawable/Icon;->setTintList(Landroid/content/res/ColorStateList;)Landroid/graphics/drawable/Icon;

    .line 669
    .line 670
    .line 671
    :cond_18
    iget-object v4, v14, Landroidx/core/graphics/drawable/IconCompat;->h:Landroid/graphics/PorterDuff$Mode;

    .line 672
    .line 673
    sget-object v5, Landroidx/core/graphics/drawable/IconCompat;->j:Landroid/graphics/PorterDuff$Mode;

    .line 674
    .line 675
    if-eq v4, v5, :cond_1a

    .line 676
    .line 677
    invoke-virtual {v0, v4}, Landroid/graphics/drawable/Icon;->setTintMode(Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/drawable/Icon;

    .line 678
    .line 679
    .line 680
    goto :goto_c

    .line 681
    :cond_19
    move-object v14, v0

    .line 682
    move/from16 v18, v4

    .line 683
    .line 684
    iget-object v0, v14, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    .line 685
    .line 686
    check-cast v0, Landroid/graphics/drawable/Icon;

    .line 687
    .line 688
    :cond_1a
    :goto_c
    iget-object v4, v15, Liw/k1;->f:Ljava/lang/CharSequence;

    .line 689
    .line 690
    iget-object v5, v15, Liw/k1;->g:Landroid/app/PendingIntent;

    .line 691
    .line 692
    invoke-direct {v12, v0, v4, v5}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 693
    .line 694
    .line 695
    iget-boolean v0, v15, Liw/k1;->c:Z

    .line 696
    .line 697
    iget-object v4, v15, Liw/k1;->a:Landroid/os/Bundle;

    .line 698
    .line 699
    if-eqz v4, :cond_1b

    .line 700
    .line 701
    new-instance v5, Landroid/os/Bundle;

    .line 702
    .line 703
    invoke-direct {v5, v4}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 704
    .line 705
    .line 706
    goto :goto_d

    .line 707
    :cond_1b
    new-instance v5, Landroid/os/Bundle;

    .line 708
    .line 709
    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 710
    .line 711
    .line 712
    :goto_d
    invoke-virtual {v5, v2, v0}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 713
    .line 714
    .line 715
    invoke-virtual {v12, v0}, Landroid/app/Notification$Action$Builder;->setAllowGeneratedReplies(Z)Landroid/app/Notification$Action$Builder;

    .line 716
    .line 717
    .line 718
    const-string v0, "android.support.action.semanticAction"

    .line 719
    .line 720
    const/4 v4, 0x0

    .line 721
    invoke-virtual {v5, v0, v4}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 722
    .line 723
    .line 724
    invoke-virtual {v12, v4}, Landroid/app/Notification$Action$Builder;->setSemanticAction(I)Landroid/app/Notification$Action$Builder;

    .line 725
    .line 726
    .line 727
    invoke-virtual {v12, v4}, Landroid/app/Notification$Action$Builder;->setContextual(Z)Landroid/app/Notification$Action$Builder;

    .line 728
    .line 729
    .line 730
    const-string v0, "android.support.action.showsUserInterface"

    .line 731
    .line 732
    iget-boolean v4, v15, Liw/k1;->d:Z

    .line 733
    .line 734
    invoke-virtual {v5, v0, v4}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 735
    .line 736
    .line 737
    invoke-virtual {v12, v5}, Landroid/app/Notification$Action$Builder;->addExtras(Landroid/os/Bundle;)Landroid/app/Notification$Action$Builder;

    .line 738
    .line 739
    .line 740
    invoke-virtual {v12}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    .line 741
    .line 742
    .line 743
    move-result-object v0

    .line 744
    invoke-virtual {v7, v0}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 745
    .line 746
    .line 747
    move/from16 v0, v17

    .line 748
    .line 749
    move/from16 v4, v18

    .line 750
    .line 751
    const/4 v12, 0x0

    .line 752
    const/4 v14, -0x1

    .line 753
    const/16 v16, 0x2

    .line 754
    .line 755
    goto/16 :goto_9

    .line 756
    .line 757
    :cond_1c
    iget-object v0, v9, Liw/l1;->h:Landroid/os/Bundle;

    .line 758
    .line 759
    if-eqz v0, :cond_1d

    .line 760
    .line 761
    invoke-virtual {v6, v0}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 762
    .line 763
    .line 764
    :cond_1d
    iget-boolean v0, v9, Liw/l1;->e:Z

    .line 765
    .line 766
    invoke-virtual {v7, v0}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    .line 767
    .line 768
    .line 769
    iget-boolean v0, v9, Liw/l1;->g:Z

    .line 770
    .line 771
    invoke-virtual {v7, v0}, Landroid/app/Notification$Builder;->setLocalOnly(Z)Landroid/app/Notification$Builder;

    .line 772
    .line 773
    .line 774
    move-result-object v0

    .line 775
    const/4 v5, 0x0

    .line 776
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setGroup(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 777
    .line 778
    .line 779
    move-result-object v0

    .line 780
    const/4 v4, 0x0

    .line 781
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setGroupSummary(Z)Landroid/app/Notification$Builder;

    .line 782
    .line 783
    .line 784
    move-result-object v0

    .line 785
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setSortKey(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 786
    .line 787
    .line 788
    invoke-virtual {v7, v5}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 789
    .line 790
    .line 791
    move-result-object v0

    .line 792
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    .line 793
    .line 794
    .line 795
    move-result-object v0

    .line 796
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    .line 797
    .line 798
    .line 799
    move-result-object v0

    .line 800
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setPublicVersion(Landroid/app/Notification;)Landroid/app/Notification$Builder;

    .line 801
    .line 802
    .line 803
    move-result-object v0

    .line 804
    iget-object v4, v13, Landroid/app/Notification;->sound:Landroid/net/Uri;

    .line 805
    .line 806
    iget-object v5, v13, Landroid/app/Notification;->audioAttributes:Landroid/media/AudioAttributes;

    .line 807
    .line 808
    invoke-virtual {v0, v4, v5}, Landroid/app/Notification$Builder;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)Landroid/app/Notification$Builder;

    .line 809
    .line 810
    .line 811
    iget-object v0, v9, Liw/l1;->k:Ljava/util/ArrayList;

    .line 812
    .line 813
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 814
    .line 815
    .line 816
    move-result v4

    .line 817
    const/4 v5, 0x0

    .line 818
    :goto_e
    if-ge v5, v4, :cond_1e

    .line 819
    .line 820
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 821
    .line 822
    .line 823
    move-result-object v10

    .line 824
    add-int/lit8 v5, v5, 0x1

    .line 825
    .line 826
    check-cast v10, Ljava/lang/String;

    .line 827
    .line 828
    invoke-virtual {v7, v10}, Landroid/app/Notification$Builder;->addPerson(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 829
    .line 830
    .line 831
    goto :goto_e

    .line 832
    :cond_1e
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 833
    .line 834
    .line 835
    move-result v0

    .line 836
    if-lez v0, :cond_24

    .line 837
    .line 838
    iget-object v0, v9, Liw/l1;->h:Landroid/os/Bundle;

    .line 839
    .line 840
    if-nez v0, :cond_1f

    .line 841
    .line 842
    new-instance v0, Landroid/os/Bundle;

    .line 843
    .line 844
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 845
    .line 846
    .line 847
    iput-object v0, v9, Liw/l1;->h:Landroid/os/Bundle;

    .line 848
    .line 849
    :cond_1f
    iget-object v0, v9, Liw/l1;->h:Landroid/os/Bundle;

    .line 850
    .line 851
    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    .line 852
    .line 853
    .line 854
    move-result-object v0

    .line 855
    if-nez v0, :cond_20

    .line 856
    .line 857
    new-instance v0, Landroid/os/Bundle;

    .line 858
    .line 859
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 860
    .line 861
    .line 862
    :cond_20
    new-instance v4, Landroid/os/Bundle;

    .line 863
    .line 864
    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    .line 865
    .line 866
    .line 867
    const/4 v5, 0x0

    .line 868
    :goto_f
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 869
    .line 870
    .line 871
    move-result v10

    .line 872
    if-ge v5, v10, :cond_22

    .line 873
    .line 874
    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    .line 875
    .line 876
    .line 877
    move-result-object v10

    .line 878
    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 879
    .line 880
    .line 881
    move-result-object v12

    .line 882
    check-cast v12, Liw/k1;

    .line 883
    .line 884
    new-instance v13, Landroid/os/Bundle;

    .line 885
    .line 886
    invoke-direct {v13}, Landroid/os/Bundle;-><init>()V

    .line 887
    .line 888
    .line 889
    const-string v14, "icon"

    .line 890
    .line 891
    iget v15, v12, Liw/k1;->e:I

    .line 892
    .line 893
    invoke-virtual {v13, v14, v15}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 894
    .line 895
    .line 896
    const-string v14, "title"

    .line 897
    .line 898
    iget-object v15, v12, Liw/k1;->f:Ljava/lang/CharSequence;

    .line 899
    .line 900
    invoke-virtual {v13, v14, v15}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 901
    .line 902
    .line 903
    const-string v14, "actionIntent"

    .line 904
    .line 905
    iget-object v15, v12, Liw/k1;->g:Landroid/app/PendingIntent;

    .line 906
    .line 907
    invoke-virtual {v13, v14, v15}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 908
    .line 909
    .line 910
    iget-object v14, v12, Liw/k1;->a:Landroid/os/Bundle;

    .line 911
    .line 912
    if-eqz v14, :cond_21

    .line 913
    .line 914
    new-instance v15, Landroid/os/Bundle;

    .line 915
    .line 916
    invoke-direct {v15, v14}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 917
    .line 918
    .line 919
    goto :goto_10

    .line 920
    :cond_21
    new-instance v15, Landroid/os/Bundle;

    .line 921
    .line 922
    invoke-direct {v15}, Landroid/os/Bundle;-><init>()V

    .line 923
    .line 924
    .line 925
    :goto_10
    iget-boolean v14, v12, Liw/k1;->c:Z

    .line 926
    .line 927
    invoke-virtual {v15, v2, v14}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 928
    .line 929
    .line 930
    const-string v14, "extras"

    .line 931
    .line 932
    invoke-virtual {v13, v14, v15}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 933
    .line 934
    .line 935
    const-string v14, "remoteInputs"

    .line 936
    .line 937
    const/4 v15, 0x0

    .line 938
    invoke-virtual {v13, v14, v15}, Landroid/os/Bundle;->putParcelableArray(Ljava/lang/String;[Landroid/os/Parcelable;)V

    .line 939
    .line 940
    .line 941
    const-string v14, "showsUserInterface"

    .line 942
    .line 943
    iget-boolean v12, v12, Liw/k1;->d:Z

    .line 944
    .line 945
    invoke-virtual {v13, v14, v12}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 946
    .line 947
    .line 948
    const-string v12, "semanticAction"

    .line 949
    .line 950
    const/4 v14, 0x0

    .line 951
    invoke-virtual {v13, v12, v14}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 952
    .line 953
    .line 954
    invoke-virtual {v4, v10, v13}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 955
    .line 956
    .line 957
    add-int/lit8 v5, v5, 0x1

    .line 958
    .line 959
    goto :goto_f

    .line 960
    :cond_22
    const-string v2, "invisible_actions"

    .line 961
    .line 962
    invoke-virtual {v0, v2, v4}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 963
    .line 964
    .line 965
    iget-object v2, v9, Liw/l1;->h:Landroid/os/Bundle;

    .line 966
    .line 967
    if-nez v2, :cond_23

    .line 968
    .line 969
    new-instance v2, Landroid/os/Bundle;

    .line 970
    .line 971
    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 972
    .line 973
    .line 974
    iput-object v2, v9, Liw/l1;->h:Landroid/os/Bundle;

    .line 975
    .line 976
    :cond_23
    iget-object v2, v9, Liw/l1;->h:Landroid/os/Bundle;

    .line 977
    .line 978
    invoke-virtual {v2, v3, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 979
    .line 980
    .line 981
    invoke-virtual {v6, v3, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 982
    .line 983
    .line 984
    :cond_24
    iget-object v0, v9, Liw/l1;->h:Landroid/os/Bundle;

    .line 985
    .line 986
    invoke-virtual {v7, v0}, Landroid/app/Notification$Builder;->setExtras(Landroid/os/Bundle;)Landroid/app/Notification$Builder;

    .line 987
    .line 988
    .line 989
    move-result-object v0

    .line 990
    const/4 v5, 0x0

    .line 991
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setRemoteInputHistory([Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 992
    .line 993
    .line 994
    const/4 v4, 0x0

    .line 995
    invoke-virtual {v7, v4}, Landroid/app/Notification$Builder;->setBadgeIconType(I)Landroid/app/Notification$Builder;

    .line 996
    .line 997
    .line 998
    move-result-object v0

    .line 999
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setShortcutId(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 1000
    .line 1001
    .line 1002
    move-result-object v0

    .line 1003
    const-wide/16 v2, 0x0

    .line 1004
    .line 1005
    invoke-virtual {v0, v2, v3}, Landroid/app/Notification$Builder;->setTimeoutAfter(J)Landroid/app/Notification$Builder;

    .line 1006
    .line 1007
    .line 1008
    move-result-object v0

    .line 1009
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setGroupAlertBehavior(I)Landroid/app/Notification$Builder;

    .line 1010
    .line 1011
    .line 1012
    iget-object v0, v9, Liw/l1;->i:Ljava/lang/String;

    .line 1013
    .line 1014
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 1015
    .line 1016
    .line 1017
    move-result v0

    .line 1018
    if-nez v0, :cond_25

    .line 1019
    .line 1020
    invoke-virtual {v7, v5}, Landroid/app/Notification$Builder;->setSound(Landroid/net/Uri;)Landroid/app/Notification$Builder;

    .line 1021
    .line 1022
    .line 1023
    move-result-object v0

    .line 1024
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setDefaults(I)Landroid/app/Notification$Builder;

    .line 1025
    .line 1026
    .line 1027
    move-result-object v0

    .line 1028
    invoke-virtual {v0, v4, v4, v4}, Landroid/app/Notification$Builder;->setLights(III)Landroid/app/Notification$Builder;

    .line 1029
    .line 1030
    .line 1031
    move-result-object v0

    .line 1032
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setVibrate([J)Landroid/app/Notification$Builder;

    .line 1033
    .line 1034
    .line 1035
    :cond_25
    iget-boolean v0, v9, Liw/l1;->j:Z

    .line 1036
    .line 1037
    invoke-virtual {v7, v0}, Landroid/app/Notification$Builder;->setAllowSystemGeneratedContextualActions(Z)Landroid/app/Notification$Builder;

    .line 1038
    .line 1039
    .line 1040
    invoke-virtual {v7, v5}, Landroid/app/Notification$Builder;->setBubbleMetadata(Landroid/app/Notification$BubbleMetadata;)Landroid/app/Notification$Builder;

    .line 1041
    .line 1042
    .line 1043
    iget-object v0, v9, Liw/l1;->f:Liw/e;

    .line 1044
    .line 1045
    if-eqz v0, :cond_26

    .line 1046
    .line 1047
    new-instance v2, Landroid/app/Notification$BigTextStyle;

    .line 1048
    .line 1049
    invoke-direct {v2, v7}, Landroid/app/Notification$BigTextStyle;-><init>(Landroid/app/Notification$Builder;)V

    .line 1050
    .line 1051
    .line 1052
    invoke-virtual {v2, v5}, Landroid/app/Notification$BigTextStyle;->setBigContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    .line 1053
    .line 1054
    .line 1055
    move-result-object v2

    .line 1056
    iget-object v3, v0, Liw/e;->c:Ljava/lang/Object;

    .line 1057
    .line 1058
    check-cast v3, Ljava/lang/CharSequence;

    .line 1059
    .line 1060
    invoke-virtual {v2, v3}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    .line 1061
    .line 1062
    .line 1063
    :cond_26
    invoke-virtual {v7}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    .line 1064
    .line 1065
    .line 1066
    move-result-object v2

    .line 1067
    if-eqz v0, :cond_27

    .line 1068
    .line 1069
    iget-object v3, v9, Liw/l1;->f:Liw/e;

    .line 1070
    .line 1071
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1072
    .line 1073
    .line 1074
    :cond_27
    if-eqz v0, :cond_28

    .line 1075
    .line 1076
    iget-object v0, v2, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 1077
    .line 1078
    :cond_28
    const/4 v14, 0x1

    .line 1079
    if-eq v1, v14, :cond_29

    .line 1080
    .line 1081
    const/4 v0, 0x2

    .line 1082
    if-eq v1, v0, :cond_29

    .line 1083
    .line 1084
    const/4 v0, 0x3

    .line 1085
    if-eq v1, v0, :cond_29

    .line 1086
    .line 1087
    const v0, 0x9b6d

    .line 1088
    .line 1089
    .line 1090
    goto :goto_11

    .line 1091
    :cond_29
    sget-object v0, Liw/w0;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1092
    .line 1093
    const/4 v4, 0x0

    .line 1094
    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1095
    .line 1096
    .line 1097
    const/16 v0, 0x28c4

    .line 1098
    .line 1099
    :goto_11
    invoke-virtual {v8, v0, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 1100
    .line 1101
    .line 1102
    return-void

    .line 1103
    :catchall_0
    move-exception v0

    .line 1104
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1105
    throw v0
.end method

.method public final h(Landroid/app/Activity;Liw/i4;ILandroid/content/DialogInterface$OnCancelListener;)V
    .locals 2

    .line 1
    const-string v0, "d"

    .line 2
    .line 3
    invoke-super {p0, p1, p3, v0}, Liw/s0;->a(Landroid/content/Context;ILjava/lang/String;)Landroid/content/Intent;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    new-instance v0, Liw/n3;

    .line 8
    .line 9
    const/4 v1, 0x1

    .line 10
    invoke-direct {v0, p0, p2, v1}, Liw/n3;-><init>(Landroid/content/Intent;Ljava/lang/Object;I)V

    .line 11
    .line 12
    .line 13
    invoke-static {p1, p3, v0, p4}, Liw/r0;->e(Landroid/app/Activity;ILiw/n3;Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    if-nez p0, :cond_0

    .line 18
    .line 19
    return-void

    .line 20
    :cond_0
    const-string p2, "GooglePlayServicesErrorDialog"

    .line 21
    .line 22
    invoke-static {p1, p0, p2, p4}, Liw/r0;->f(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;Landroid/content/DialogInterface$OnCancelListener;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method
