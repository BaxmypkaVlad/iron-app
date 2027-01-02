.class public final Liw/a5;
.super Liw/h3;
.source "r8-map-id-9da5b8f575d5afd6f1f6ea3a4cf2b9a0433c0eebdea90880d5238375d013297a"

# interfaces
.implements Liw/n9;


# instance fields
.field public final b:Ljava/lang/ref/WeakReference;

.field public volatile c:I


# direct methods
.method public constructor <init>(Liw/o2;)V
    .locals 2

    .line 1
    const-string v0, "com.google.android.gms.wearable.internal.IWearableListener"

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    invoke-direct {p0, v1, v0}, Liw/h3;-><init>(ILjava/lang/String;)V

    .line 5
    .line 6
    .line 7
    const/4 v0, -0x1

    .line 8
    iput v0, p0, Liw/a5;->c:I

    .line 9
    .line 10
    new-instance v0, Ljava/lang/ref/WeakReference;

    .line 11
    .line 12
    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    iput-object v0, p0, Liw/a5;->b:Ljava/lang/ref/WeakReference;

    .line 16
    .line 17
    return-void
.end method

.method public static final k(Liw/j9;Z[B)V
    .locals 2

    .line 1
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    iget-object v1, p0, Liw/s2;->c:Ljava/lang/String;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    sget v1, Liw/q5;->a:I

    .line 14
    .line 15
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeByteArray([B)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 19
    .line 20
    .line 21
    :try_start_1
    iget-object p0, p0, Liw/s2;->b:Landroid/os/IBinder;

    .line 22
    .line 23
    const/4 p1, 0x0

    .line 24
    const/4 p2, 0x1

    .line 25
    invoke-interface {p0, p2, v0, p1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 26
    .line 27
    .line 28
    :try_start_2
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :catchall_0
    move-exception p0

    .line 33
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 34
    .line 35
    .line 36
    throw p0
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0

    .line 37
    :catch_0
    move-exception p0

    .line 38
    const-string p1, "WearableLS"

    .line 39
    .line 40
    const-string p2, "Failed to send a response back"

    .line 41
    .line 42
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 43
    .line 44
    .line 45
    return-void
.end method


# virtual methods
.method public final g(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .locals 7

    .line 1
    const/4 v0, 0x1

    .line 2
    const/4 v1, 0x0

    .line 3
    const/4 v2, 0x0

    .line 4
    packed-switch p1, :pswitch_data_0

    .line 5
    .line 6
    .line 7
    :pswitch_0
    return v1

    .line 8
    :pswitch_1
    sget-object p1, Liw/y8;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 9
    .line 10
    invoke-static {p2, p1}, Liw/q5;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    check-cast p1, Liw/y8;

    .line 15
    .line 16
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    if-nez p1, :cond_0

    .line 21
    .line 22
    move-object v4, v2

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const-string v3, "com.google.android.gms.wearable.internal.IServiceResponseCallback"

    .line 25
    .line 26
    invoke-interface {p1, v3}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    instance-of v5, v4, Liw/k9;

    .line 31
    .line 32
    if-eqz v5, :cond_1

    .line 33
    .line 34
    check-cast v4, Liw/k9;

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_1
    new-instance v4, Liw/k9;

    .line 38
    .line 39
    const/4 v5, 0x1

    .line 40
    invoke-direct {v4, p1, v3, v5}, Liw/s2;-><init>(Landroid/os/IBinder;Ljava/lang/String;I)V

    .line 41
    .line 42
    .line 43
    :goto_0
    invoke-static {p2}, Liw/q5;->b(Landroid/os/Parcel;)V

    .line 44
    .line 45
    .line 46
    const-string p1, "onGetService"

    .line 47
    .line 48
    invoke-virtual {p0, p1}, Liw/a5;->h(Ljava/lang/String;)Liw/o2;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    if-nez p1, :cond_2

    .line 53
    .line 54
    goto/16 :goto_3

    .line 55
    .line 56
    :cond_2
    const/4 p2, 0x3

    .line 57
    const-string v3, "WearableLS"

    .line 58
    .line 59
    invoke-static {v3, p2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 60
    .line 61
    .line 62
    move-result p2

    .line 63
    if-eqz p2, :cond_3

    .line 64
    .line 65
    invoke-virtual {p1}, Liw/o2;->zza()Landroid/content/ComponentName;

    .line 66
    .line 67
    .line 68
    move-result-object p2

    .line 69
    new-instance v5, Ljava/lang/StringBuilder;

    .line 70
    .line 71
    const-string v6, "onGetService: "

    .line 72
    .line 73
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object p2

    .line 83
    invoke-static {v3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    .line 85
    .line 86
    :cond_3
    invoke-virtual {p0, p1}, Liw/a5;->j(Liw/o2;)Z

    .line 87
    .line 88
    .line 89
    move-result p0

    .line 90
    if-nez p0, :cond_4

    .line 91
    .line 92
    goto :goto_3

    .line 93
    :cond_4
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    invoke-virtual {p1}, Liw/o2;->zzc()Landroid/os/IBinder;

    .line 98
    .line 99
    .line 100
    move-result-object p1

    .line 101
    if-nez p1, :cond_5

    .line 102
    .line 103
    move-object p2, v2

    .line 104
    goto :goto_1

    .line 105
    :cond_5
    const-string p2, "com.google.android.gms.wearable.internal.IWearableListener"

    .line 106
    .line 107
    invoke-interface {p1, p2}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 108
    .line 109
    .line 110
    move-result-object p2

    .line 111
    instance-of v5, p2, Liw/n9;

    .line 112
    .line 113
    if-eqz v5, :cond_6

    .line 114
    .line 115
    check-cast p2, Liw/n9;

    .line 116
    .line 117
    goto :goto_1

    .line 118
    :cond_6
    new-instance p2, Liw/m9;

    .line 119
    .line 120
    const-string v5, "com.google.android.gms.wearable.internal.IWearableListener"

    .line 121
    .line 122
    const/4 v6, 0x1

    .line 123
    invoke-direct {p2, p1, v5, v6}, Liw/s2;-><init>(Landroid/os/IBinder;Ljava/lang/String;I)V

    .line 124
    .line 125
    .line 126
    :goto_1
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 127
    .line 128
    .line 129
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 130
    .line 131
    .line 132
    move-result-object p1

    .line 133
    iget-object v5, v4, Liw/s2;->c:Ljava/lang/String;

    .line 134
    .line 135
    invoke-virtual {p1, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 136
    .line 137
    .line 138
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 139
    .line 140
    .line 141
    const/16 v5, 0x4f45

    .line 142
    .line 143
    invoke-static {p1, v5}, Liw/z0;->T(Landroid/os/Parcel;I)I

    .line 144
    .line 145
    .line 146
    move-result v5

    .line 147
    invoke-static {p1, v0, p0}, Liw/z0;->F(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 148
    .line 149
    .line 150
    invoke-static {p1, v5}, Liw/z0;->a0(Landroid/os/Parcel;I)V

    .line 151
    .line 152
    .line 153
    if-nez p2, :cond_7

    .line 154
    .line 155
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 156
    .line 157
    .line 158
    goto :goto_2

    .line 159
    :cond_7
    invoke-interface {p2}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    .line 160
    .line 161
    .line 162
    move-result-object p0

    .line 163
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 164
    .line 165
    .line 166
    :goto_2
    invoke-virtual {v4, p1, v0}, Liw/s2;->b(Landroid/os/Parcel;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 167
    .line 168
    .line 169
    move v1, v0

    .line 170
    goto :goto_3

    .line 171
    :catch_0
    move-exception p0

    .line 172
    const-string p1, "Failed to respond to onGetService"

    .line 173
    .line 174
    invoke-static {v3, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 175
    .line 176
    .line 177
    :goto_3
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 178
    .line 179
    .line 180
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 181
    .line 182
    .line 183
    return v0

    .line 184
    :pswitch_2
    sget-object p0, Liw/ba;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 185
    .line 186
    invoke-static {p2, p0}, Liw/q5;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 187
    .line 188
    .line 189
    move-result-object p0

    .line 190
    check-cast p0, Liw/ba;

    .line 191
    .line 192
    invoke-static {p2}, Liw/q5;->b(Landroid/os/Parcel;)V

    .line 193
    .line 194
    .line 195
    return v0

    .line 196
    :pswitch_3
    sget-object p1, Liw/t9;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 197
    .line 198
    invoke-static {p2, p1}, Liw/q5;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 199
    .line 200
    .line 201
    move-result-object p1

    .line 202
    check-cast p1, Liw/t9;

    .line 203
    .line 204
    invoke-static {p2}, Liw/q5;->b(Landroid/os/Parcel;)V

    .line 205
    .line 206
    .line 207
    new-instance p2, Liw/b3;

    .line 208
    .line 209
    invoke-direct {p2, p0, p1}, Liw/b3;-><init>(Liw/a5;Liw/t9;)V

    .line 210
    .line 211
    .line 212
    iget-object p1, p1, Liw/t9;->b:Lcom/google/android/gms/common/data/DataHolder;

    .line 213
    .line 214
    iget p3, p1, Lcom/google/android/gms/common/data/DataHolder;->h:I

    .line 215
    .line 216
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 217
    .line 218
    .line 219
    move-result-object v1

    .line 220
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 221
    .line 222
    .line 223
    move-result v1

    .line 224
    new-instance v2, Ljava/lang/StringBuilder;

    .line 225
    .line 226
    add-int/lit8 v1, v1, 0x11

    .line 227
    .line 228
    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 229
    .line 230
    .line 231
    const-string v1, "DataHolder[rows="

    .line 232
    .line 233
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 234
    .line 235
    .line 236
    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 237
    .line 238
    .line 239
    const-string p3, "]"

    .line 240
    .line 241
    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 242
    .line 243
    .line 244
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 245
    .line 246
    .line 247
    move-result-object p3

    .line 248
    const-string v1, "onNodeMigrated"

    .line 249
    .line 250
    invoke-virtual {p0, p2, v1, p3}, Liw/a5;->i(Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 251
    .line 252
    .line 253
    move-result p0

    .line 254
    if-nez p0, :cond_a

    .line 255
    .line 256
    invoke-virtual {p1}, Lcom/google/android/gms/common/data/DataHolder;->close()V

    .line 257
    .line 258
    .line 259
    return v0

    .line 260
    :pswitch_4
    sget-object p0, Liw/c6;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 261
    .line 262
    invoke-static {p2, p0}, Liw/q5;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 263
    .line 264
    .line 265
    move-result-object p0

    .line 266
    check-cast p0, Liw/c6;

    .line 267
    .line 268
    invoke-static {p2}, Liw/q5;->b(Landroid/os/Parcel;)V

    .line 269
    .line 270
    .line 271
    return v0

    .line 272
    :pswitch_5
    sget-object p0, Liw/d6;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 273
    .line 274
    invoke-static {p2, p0}, Liw/q5;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 275
    .line 276
    .line 277
    move-result-object p0

    .line 278
    check-cast p0, Liw/d6;

    .line 279
    .line 280
    invoke-static {p2}, Liw/q5;->b(Landroid/os/Parcel;)V

    .line 281
    .line 282
    .line 283
    return v0

    .line 284
    :pswitch_6
    sget-object p1, Liw/q9;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 285
    .line 286
    invoke-static {p2, p1}, Liw/q5;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 287
    .line 288
    .line 289
    move-result-object p1

    .line 290
    check-cast p1, Liw/q9;

    .line 291
    .line 292
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 293
    .line 294
    .line 295
    move-result-object p3

    .line 296
    if-nez p3, :cond_8

    .line 297
    .line 298
    move-object v4, v2

    .line 299
    goto :goto_4

    .line 300
    :cond_8
    const-string v3, "com.google.android.gms.wearable.internal.IRpcResponseCallback"

    .line 301
    .line 302
    invoke-interface {p3, v3}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 303
    .line 304
    .line 305
    move-result-object v4

    .line 306
    instance-of v5, v4, Liw/j9;

    .line 307
    .line 308
    if-eqz v5, :cond_9

    .line 309
    .line 310
    check-cast v4, Liw/j9;

    .line 311
    .line 312
    goto :goto_4

    .line 313
    :cond_9
    new-instance v4, Liw/j9;

    .line 314
    .line 315
    const/4 v5, 0x1

    .line 316
    invoke-direct {v4, p3, v3, v5}, Liw/s2;-><init>(Landroid/os/IBinder;Ljava/lang/String;I)V

    .line 317
    .line 318
    .line 319
    :goto_4
    invoke-static {p2}, Liw/q5;->b(Landroid/os/Parcel;)V

    .line 320
    .line 321
    .line 322
    new-instance p2, Liw/y4;

    .line 323
    .line 324
    invoke-direct {p2, p0, v4, p1}, Liw/y4;-><init>(Liw/a5;Liw/j9;Liw/q9;)V

    .line 325
    .line 326
    .line 327
    const-string p3, "onRequestReceived"

    .line 328
    .line 329
    invoke-virtual {p0, p2, p3, p1}, Liw/a5;->i(Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 330
    .line 331
    .line 332
    move-result p0

    .line 333
    if-nez p0, :cond_a

    .line 334
    .line 335
    invoke-static {v4, v1, v2}, Liw/a5;->k(Liw/j9;Z[B)V

    .line 336
    .line 337
    .line 338
    return v0

    .line 339
    :pswitch_7
    sget-object p1, Liw/ha;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 340
    .line 341
    invoke-static {p2, p1}, Liw/q5;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 342
    .line 343
    .line 344
    move-result-object p1

    .line 345
    check-cast p1, Liw/ha;

    .line 346
    .line 347
    invoke-static {p2}, Liw/q5;->b(Landroid/os/Parcel;)V

    .line 348
    .line 349
    .line 350
    new-instance p2, Liw/b3;

    .line 351
    .line 352
    invoke-direct {p2, p0, p1}, Liw/b3;-><init>(Liw/a5;Liw/ha;)V

    .line 353
    .line 354
    .line 355
    const-string p3, "onEntityUpdate"

    .line 356
    .line 357
    invoke-virtual {p0, p2, p3, p1}, Liw/a5;->i(Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 358
    .line 359
    .line 360
    return v0

    .line 361
    :pswitch_8
    sget-object p1, Liw/e5;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 362
    .line 363
    invoke-static {p2, p1}, Liw/q5;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 364
    .line 365
    .line 366
    move-result-object p1

    .line 367
    check-cast p1, Liw/e5;

    .line 368
    .line 369
    invoke-static {p2}, Liw/q5;->b(Landroid/os/Parcel;)V

    .line 370
    .line 371
    .line 372
    new-instance p2, Liw/b3;

    .line 373
    .line 374
    invoke-direct {p2, p0, p1}, Liw/b3;-><init>(Liw/a5;Liw/e5;)V

    .line 375
    .line 376
    .line 377
    const-string p3, "onConnectedCapabilityChanged"

    .line 378
    .line 379
    invoke-virtual {p0, p2, p3, p1}, Liw/a5;->i(Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 380
    .line 381
    .line 382
    return v0

    .line 383
    :pswitch_9
    sget-object p1, Liw/j5;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 384
    .line 385
    invoke-static {p2, p1}, Liw/q5;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 386
    .line 387
    .line 388
    move-result-object p1

    .line 389
    check-cast p1, Liw/j5;

    .line 390
    .line 391
    invoke-static {p2}, Liw/q5;->b(Landroid/os/Parcel;)V

    .line 392
    .line 393
    .line 394
    new-instance p2, Liw/b3;

    .line 395
    .line 396
    invoke-direct {p2, p0, p1}, Liw/b3;-><init>(Liw/a5;Liw/j5;)V

    .line 397
    .line 398
    .line 399
    const-string p3, "onChannelEvent"

    .line 400
    .line 401
    invoke-virtual {p0, p2, p3, p1}, Liw/a5;->i(Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 402
    .line 403
    .line 404
    return v0

    .line 405
    :pswitch_a
    sget-object p1, Liw/ua;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 406
    .line 407
    invoke-static {p2, p1}, Liw/q5;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 408
    .line 409
    .line 410
    move-result-object p1

    .line 411
    check-cast p1, Liw/ua;

    .line 412
    .line 413
    invoke-static {p2}, Liw/q5;->b(Landroid/os/Parcel;)V

    .line 414
    .line 415
    .line 416
    new-instance p2, Liw/b3;

    .line 417
    .line 418
    invoke-direct {p2, p0, p1}, Liw/b3;-><init>(Liw/a5;Liw/ua;)V

    .line 419
    .line 420
    .line 421
    const-string p3, "onNotificationReceived"

    .line 422
    .line 423
    invoke-virtual {p0, p2, p3, p1}, Liw/a5;->i(Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 424
    .line 425
    .line 426
    return v0

    .line 427
    :pswitch_b
    sget-object p1, Liw/u9;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 428
    .line 429
    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 430
    .line 431
    .line 432
    move-result-object p1

    .line 433
    invoke-static {p2}, Liw/q5;->b(Landroid/os/Parcel;)V

    .line 434
    .line 435
    .line 436
    new-instance p2, Liw/b3;

    .line 437
    .line 438
    invoke-direct {p2, p0, p1}, Liw/b3;-><init>(Liw/a5;Ljava/util/ArrayList;)V

    .line 439
    .line 440
    .line 441
    const-string p3, "onConnectedNodes"

    .line 442
    .line 443
    invoke-virtual {p0, p2, p3, p1}, Liw/a5;->i(Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 444
    .line 445
    .line 446
    return v0

    .line 447
    :pswitch_c
    sget-object p1, Liw/u9;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 448
    .line 449
    invoke-static {p2, p1}, Liw/q5;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 450
    .line 451
    .line 452
    move-result-object p1

    .line 453
    check-cast p1, Liw/u9;

    .line 454
    .line 455
    invoke-static {p2}, Liw/q5;->b(Landroid/os/Parcel;)V

    .line 456
    .line 457
    .line 458
    new-instance p2, Liw/qb;

    .line 459
    .line 460
    const/4 p3, 0x1

    .line 461
    invoke-direct {p2, p0, p1, p3}, Liw/qb;-><init>(Liw/a5;Liw/u9;I)V

    .line 462
    .line 463
    .line 464
    const-string p3, "onPeerDisconnected"

    .line 465
    .line 466
    invoke-virtual {p0, p2, p3, p1}, Liw/a5;->i(Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 467
    .line 468
    .line 469
    return v0

    .line 470
    :pswitch_d
    sget-object p1, Liw/u9;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 471
    .line 472
    invoke-static {p2, p1}, Liw/q5;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 473
    .line 474
    .line 475
    move-result-object p1

    .line 476
    check-cast p1, Liw/u9;

    .line 477
    .line 478
    invoke-static {p2}, Liw/q5;->b(Landroid/os/Parcel;)V

    .line 479
    .line 480
    .line 481
    new-instance p2, Liw/qb;

    .line 482
    .line 483
    const/4 p3, 0x0

    .line 484
    invoke-direct {p2, p0, p1, p3}, Liw/qb;-><init>(Liw/a5;Liw/u9;I)V

    .line 485
    .line 486
    .line 487
    const-string p3, "onPeerConnected"

    .line 488
    .line 489
    invoke-virtual {p0, p2, p3, p1}, Liw/a5;->i(Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 490
    .line 491
    .line 492
    return v0

    .line 493
    :pswitch_e
    sget-object p1, Liw/q9;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 494
    .line 495
    invoke-static {p2, p1}, Liw/q5;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 496
    .line 497
    .line 498
    move-result-object p1

    .line 499
    check-cast p1, Liw/q9;

    .line 500
    .line 501
    invoke-static {p2}, Liw/q5;->b(Landroid/os/Parcel;)V

    .line 502
    .line 503
    .line 504
    new-instance p2, Liw/b3;

    .line 505
    .line 506
    invoke-direct {p2, p0, p1}, Liw/b3;-><init>(Liw/a5;Liw/q9;)V

    .line 507
    .line 508
    .line 509
    const-string p3, "onMessageReceived"

    .line 510
    .line 511
    invoke-virtual {p0, p2, p3, p1}, Liw/a5;->i(Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 512
    .line 513
    .line 514
    return v0

    .line 515
    :pswitch_f
    sget-object p1, Lcom/google/android/gms/common/data/DataHolder;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 516
    .line 517
    invoke-static {p2, p1}, Liw/q5;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 518
    .line 519
    .line 520
    move-result-object p1

    .line 521
    check-cast p1, Lcom/google/android/gms/common/data/DataHolder;

    .line 522
    .line 523
    invoke-static {p2}, Liw/q5;->b(Landroid/os/Parcel;)V

    .line 524
    .line 525
    .line 526
    new-instance p2, Liw/b3;

    .line 527
    .line 528
    invoke-direct {p2, p0, p1}, Liw/b3;-><init>(Liw/a5;Lcom/google/android/gms/common/data/DataHolder;)V

    .line 529
    .line 530
    .line 531
    const-string p3, ", rows="

    .line 532
    .line 533
    :try_start_1
    const-string v1, "onDataItemChanged"

    .line 534
    .line 535
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 536
    .line 537
    .line 538
    move-result-object v2

    .line 539
    iget v3, p1, Lcom/google/android/gms/common/data/DataHolder;->h:I

    .line 540
    .line 541
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 542
    .line 543
    .line 544
    move-result v4

    .line 545
    add-int/lit8 v4, v4, 0x7

    .line 546
    .line 547
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 548
    .line 549
    .line 550
    move-result-object v5

    .line 551
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 552
    .line 553
    .line 554
    move-result v5

    .line 555
    add-int/2addr v4, v5

    .line 556
    new-instance v5, Ljava/lang/StringBuilder;

    .line 557
    .line 558
    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 559
    .line 560
    .line 561
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 562
    .line 563
    .line 564
    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 565
    .line 566
    .line 567
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 568
    .line 569
    .line 570
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 571
    .line 572
    .line 573
    move-result-object p3

    .line 574
    invoke-virtual {p0, p2, v1, p3}, Liw/a5;->i(Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 575
    .line 576
    .line 577
    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 578
    if-nez p0, :cond_a

    .line 579
    .line 580
    invoke-virtual {p1}, Lcom/google/android/gms/common/data/DataHolder;->close()V

    .line 581
    .line 582
    .line 583
    :cond_a
    return v0

    .line 584
    :catchall_0
    move-exception p0

    .line 585
    invoke-virtual {p1}, Lcom/google/android/gms/common/data/DataHolder;->close()V

    .line 586
    .line 587
    .line 588
    throw p0

    .line 589
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public final h(Ljava/lang/String;)Liw/o2;
    .locals 2

    .line 1
    iget-object p0, p0, Liw/a5;->b:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Liw/o2;

    .line 8
    .line 9
    if-nez p0, :cond_0

    .line 10
    .line 11
    const/4 v0, 0x3

    .line 12
    const-string v1, "WearableLS"

    .line 13
    .line 14
    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    const-string p0, ": service reference no longer valid"

    .line 21
    .line 22
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    .line 28
    .line 29
    const/4 p0, 0x0

    .line 30
    :cond_0
    return-object p0
.end method

.method public final i(Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Object;)Z
    .locals 4

    .line 1
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    new-instance v1, Ljava/lang/StringBuilder;

    .line 6
    .line 7
    add-int/lit8 v0, v0, 0xc

    .line 8
    .line 9
    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const-string v0, "postEvent ("

    .line 13
    .line 14
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    const-string v0, ")"

    .line 21
    .line 22
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    invoke-virtual {p0, v0}, Liw/a5;->h(Ljava/lang/String;)Liw/o2;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    const/4 v1, 0x0

    .line 34
    if-nez v0, :cond_0

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_0
    const-string v2, "WearableLS"

    .line 38
    .line 39
    const/4 v3, 0x3

    .line 40
    invoke-static {v2, v3}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 41
    .line 42
    .line 43
    move-result v2

    .line 44
    if-eqz v2, :cond_1

    .line 45
    .line 46
    invoke-virtual {v0}, Liw/o2;->zza()Landroid/content/ComponentName;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    filled-new-array {p2, v2, p3}, [Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object p2

    .line 54
    const-string p3, "%s: %s %s"

    .line 55
    .line 56
    invoke-static {p3, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p2

    .line 60
    const-string p3, "WearableLS"

    .line 61
    .line 62
    invoke-static {p3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    .line 64
    .line 65
    :cond_1
    invoke-virtual {p0, v0}, Liw/a5;->j(Liw/o2;)Z

    .line 66
    .line 67
    .line 68
    move-result p0

    .line 69
    if-nez p0, :cond_2

    .line 70
    .line 71
    :goto_0
    return v1

    .line 72
    :cond_2
    invoke-virtual {v0}, Liw/o2;->zzg()Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    monitor-enter p0

    .line 77
    :try_start_0
    invoke-virtual {v0}, Liw/o2;->zzh()Z

    .line 78
    .line 79
    .line 80
    move-result p2

    .line 81
    if-eqz p2, :cond_3

    .line 82
    .line 83
    monitor-exit p0

    .line 84
    return v1

    .line 85
    :catchall_0
    move-exception p1

    .line 86
    goto :goto_1

    .line 87
    :cond_3
    invoke-virtual {v0}, Liw/o2;->zzb()Liw/kb;

    .line 88
    .line 89
    .line 90
    move-result-object p2

    .line 91
    invoke-virtual {p2, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 92
    .line 93
    .line 94
    monitor-exit p0

    .line 95
    const/4 p0, 0x1

    .line 96
    return p0

    .line 97
    :goto_1
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    throw p1
.end method

.method public final j(Liw/o2;)Z
    .locals 6

    .line 1
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget v1, p0, Liw/a5;->c:I

    .line 6
    .line 7
    const/4 v2, 0x1

    .line 8
    if-ne v0, v1, :cond_0

    .line 9
    .line 10
    return v2

    .line 11
    :cond_0
    invoke-static {p1}, Liw/ra;->a(Landroid/content/Context;)Liw/ra;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-virtual {v1}, Liw/ra;->b()Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-eqz v1, :cond_1

    .line 20
    .line 21
    const-string v1, "com.google.android.wearable.app.cn"

    .line 22
    .line 23
    invoke-static {p1, v0, v1}, Liw/z0;->z(Liw/o2;ILjava/lang/String;)Z

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    if-eqz v1, :cond_1

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_1
    const-string v1, "com.google.android.gms"

    .line 31
    .line 32
    invoke-static {p1, v0, v1}, Liw/z0;->z(Liw/o2;ILjava/lang/String;)Z

    .line 33
    .line 34
    .line 35
    move-result v3

    .line 36
    const/4 v4, 0x0

    .line 37
    if-nez v3, :cond_2

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_2
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 41
    .line 42
    .line 43
    move-result-object v3

    .line 44
    const/16 v5, 0x40

    .line 45
    .line 46
    :try_start_0
    invoke-virtual {v3, v1, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 47
    .line 48
    .line 49
    move-result-object v1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 50
    invoke-static {p1}, Liw/x0;->a(Landroid/content/Context;)Liw/x0;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 55
    .line 56
    .line 57
    if-nez v1, :cond_3

    .line 58
    .line 59
    goto :goto_1

    .line 60
    :cond_3
    invoke-static {v1, v4}, Liw/x0;->b(Landroid/content/pm/PackageInfo;Z)Z

    .line 61
    .line 62
    .line 63
    move-result v3

    .line 64
    if-eqz v3, :cond_4

    .line 65
    .line 66
    goto :goto_0

    .line 67
    :cond_4
    invoke-static {v1, v2}, Liw/x0;->b(Landroid/content/pm/PackageInfo;Z)Z

    .line 68
    .line 69
    .line 70
    move-result v1

    .line 71
    if-eqz v1, :cond_6

    .line 72
    .line 73
    iget-object p1, p1, Liw/x0;->a:Landroid/content/Context;

    .line 74
    .line 75
    invoke-static {p1}, Liw/w0;->a(Landroid/content/Context;)Z

    .line 76
    .line 77
    .line 78
    move-result p1

    .line 79
    if-eqz p1, :cond_5

    .line 80
    .line 81
    :goto_0
    iput v0, p0, Liw/a5;->c:I

    .line 82
    .line 83
    return v2

    .line 84
    :cond_5
    const-string p0, "GoogleSignatureVerifier"

    .line 85
    .line 86
    const-string p1, "Test-keys aren\'t accepted on this build."

    .line 87
    .line 88
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    .line 90
    .line 91
    goto :goto_1

    .line 92
    :catch_0
    const/4 p0, 0x3

    .line 93
    const-string p1, "UidVerifier"

    .line 94
    .line 95
    invoke-static {p1, p0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 96
    .line 97
    .line 98
    move-result p0

    .line 99
    if-eqz p0, :cond_6

    .line 100
    .line 101
    const-string p0, "Package manager can\'t find google play services package, defaulting to false"

    .line 102
    .line 103
    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    .line 105
    .line 106
    :cond_6
    :goto_1
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object p0

    .line 110
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 111
    .line 112
    .line 113
    move-result p0

    .line 114
    new-instance p1, Ljava/lang/StringBuilder;

    .line 115
    .line 116
    add-int/lit8 p0, p0, 0x2e

    .line 117
    .line 118
    invoke-direct {p1, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 119
    .line 120
    .line 121
    const-string p0, "Caller is not GooglePlayServices; caller UID: "

    .line 122
    .line 123
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    .line 125
    .line 126
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 127
    .line 128
    .line 129
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object p0

    .line 133
    const-string p1, "WearableLS"

    .line 134
    .line 135
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    .line 137
    .line 138
    return v4
.end method
