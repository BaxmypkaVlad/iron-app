.class public final Liw/f6;
.super Lcom/google/android/gms/common/api/internal/BasePendingResult;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"


# instance fields
.field public final synthetic A:Landroid/os/Parcelable;

.field public final synthetic z:I


# direct methods
.method public constructor <init>(Liw/a0;Liw/d3;Landroid/net/Uri;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Liw/f6;->z:I

    .line 1
    iput-object p3, p0, Liw/f6;->A:Landroid/os/Parcelable;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0, p2}, Liw/f6;-><init>(Liw/d3;)V

    return-void
.end method

.method public constructor <init>(Liw/a0;Liw/d3;Liw/r1;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Liw/f6;->z:I

    .line 2
    iput-object p3, p0, Liw/f6;->A:Landroid/os/Parcelable;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0, p2}, Liw/f6;-><init>(Liw/d3;)V

    return-void
.end method

.method public constructor <init>(Liw/d3;)V
    .locals 1

    .line 3
    const-string v0, "GoogleApiClient must not be null"

    invoke-static {p1, v0}, Liw/z0;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;-><init>(Liw/d3;)V

    const-string p0, "Api must not be null"

    .line 4
    sget-object p1, Liw/n2;->a:Liw/e;

    invoke-static {p1, p0}, Liw/z0;->f(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final n0(Lcom/google/android/gms/common/api/Status;)Liw/t1;
    .locals 2

    .line 1
    iget p0, p0, Liw/f6;->z:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-instance p0, Liw/g0;

    .line 7
    .line 8
    iget p1, p1, Lcom/google/android/gms/common/api/Status;->a:I

    .line 9
    .line 10
    new-instance v0, Lcom/google/android/gms/common/data/DataHolder;

    .line 11
    .line 12
    sget-object v1, Lcom/google/android/gms/common/data/DataHolder;->k:Liw/e;

    .line 13
    .line 14
    invoke-direct {v0, v1, p1}, Lcom/google/android/gms/common/data/DataHolder;-><init>(Liw/e;I)V

    .line 15
    .line 16
    .line 17
    invoke-direct {p0, v0}, Liw/g0;-><init>(Lcom/google/android/gms/common/data/DataHolder;)V

    .line 18
    .line 19
    .line 20
    return-object p0

    .line 21
    :pswitch_0
    new-instance p0, Liw/n6;

    .line 22
    .line 23
    const/4 v0, 0x0

    .line 24
    invoke-direct {p0, p1, v0}, Liw/n6;-><init>(Lcom/google/android/gms/common/api/Status;Liw/e0;)V

    .line 25
    .line 26
    .line 27
    return-object p0

    .line 28
    nop

    .line 29
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final t0(Liw/d;)V
    .locals 20

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    iget v0, v1, Liw/f6;->z:I

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x1

    .line 7
    iget-object v4, v1, Liw/f6;->A:Landroid/os/Parcelable;

    .line 8
    .line 9
    packed-switch v0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    move-object/from16 v0, p1

    .line 13
    .line 14
    check-cast v0, Liw/qa;

    .line 15
    .line 16
    invoke-virtual {v0}, Lcom/google/android/gms/common/internal/a;->r()Landroid/os/IInterface;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    check-cast v0, Liw/o9;

    .line 21
    .line 22
    new-instance v5, Liw/ka;

    .line 23
    .line 24
    invoke-direct {v5, v1}, Liw/ja;-><init>(Liw/f6;)V

    .line 25
    .line 26
    .line 27
    check-cast v4, Landroid/net/Uri;

    .line 28
    .line 29
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    iget-object v6, v0, Liw/s2;->c:Ljava/lang/String;

    .line 34
    .line 35
    invoke-virtual {v1, v6}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    sget v6, Liw/q5;->a:I

    .line 39
    .line 40
    invoke-virtual {v1, v5}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 44
    .line 45
    .line 46
    invoke-interface {v4, v1, v2}, Landroid/os/Parcelable;->writeToParcel(Landroid/os/Parcel;I)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 50
    .line 51
    .line 52
    const/16 v2, 0x28

    .line 53
    .line 54
    invoke-virtual {v0, v1, v2}, Liw/s2;->b(Landroid/os/Parcel;I)V

    .line 55
    .line 56
    .line 57
    return-void

    .line 58
    :pswitch_0
    check-cast v4, Liw/r1;

    .line 59
    .line 60
    move-object/from16 v0, p1

    .line 61
    .line 62
    check-cast v0, Liw/qa;

    .line 63
    .line 64
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v4}, Liw/r1;->c()Ljava/util/Map;

    .line 68
    .line 69
    .line 70
    move-result-object v5

    .line 71
    iget-object v7, v4, Liw/r1;->a:Landroid/net/Uri;

    .line 72
    .line 73
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 74
    .line 75
    .line 76
    move-result-object v5

    .line 77
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 78
    .line 79
    .line 80
    move-result-object v5

    .line 81
    const-string v12, "Couldn\'t asset from a file descriptor: "

    .line 82
    .line 83
    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 84
    .line 85
    .line 86
    move-result v6

    .line 87
    if-eqz v6, :cond_2

    .line 88
    .line 89
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    move-result-object v6

    .line 93
    check-cast v6, Ljava/util/Map$Entry;

    .line 94
    .line 95
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v6

    .line 99
    check-cast v6, Lcom/google/android/gms/wearable/Asset;

    .line 100
    .line 101
    iget-object v8, v6, Lcom/google/android/gms/wearable/Asset;->a:[B

    .line 102
    .line 103
    if-nez v8, :cond_0

    .line 104
    .line 105
    iget-object v8, v6, Lcom/google/android/gms/wearable/Asset;->b:Ljava/lang/String;

    .line 106
    .line 107
    if-nez v8, :cond_0

    .line 108
    .line 109
    iget-object v8, v6, Lcom/google/android/gms/wearable/Asset;->c:Landroid/os/ParcelFileDescriptor;

    .line 110
    .line 111
    if-nez v8, :cond_0

    .line 112
    .line 113
    iget-object v8, v6, Lcom/google/android/gms/wearable/Asset;->d:Landroid/net/Uri;

    .line 114
    .line 115
    if-eqz v8, :cond_1

    .line 116
    .line 117
    goto :goto_0

    .line 118
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 119
    .line 120
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v1

    .line 124
    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 125
    .line 126
    .line 127
    move-result-object v2

    .line 128
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 129
    .line 130
    .line 131
    move-result v3

    .line 132
    add-int/lit8 v3, v3, 0x21

    .line 133
    .line 134
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 135
    .line 136
    .line 137
    move-result v4

    .line 138
    new-instance v5, Ljava/lang/StringBuilder;

    .line 139
    .line 140
    add-int/2addr v3, v4

    .line 141
    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 142
    .line 143
    .line 144
    const-string v3, "Put for "

    .line 145
    .line 146
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 147
    .line 148
    .line 149
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    .line 151
    .line 152
    const-string v1, " contains invalid asset: "

    .line 153
    .line 154
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    .line 156
    .line 157
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 158
    .line 159
    .line 160
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object v1

    .line 164
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 165
    .line 166
    .line 167
    throw v0

    .line 168
    :cond_2
    if-eqz v7, :cond_c

    .line 169
    .line 170
    new-instance v6, Liw/r1;

    .line 171
    .line 172
    new-instance v8, Landroid/os/Bundle;

    .line 173
    .line 174
    invoke-direct {v8}, Landroid/os/Bundle;-><init>()V

    .line 175
    .line 176
    .line 177
    const/4 v9, 0x0

    .line 178
    sget-wide v10, Liw/r1;->e:J

    .line 179
    .line 180
    invoke-direct/range {v6 .. v11}, Liw/r1;-><init>(Landroid/net/Uri;Landroid/os/Bundle;[BJ)V

    .line 181
    .line 182
    .line 183
    iget-object v5, v4, Liw/r1;->c:[B

    .line 184
    .line 185
    iput-object v5, v6, Liw/r1;->c:[B

    .line 186
    .line 187
    iget-wide v7, v4, Liw/r1;->d:J

    .line 188
    .line 189
    const-wide/16 v9, 0x0

    .line 190
    .line 191
    cmp-long v5, v7, v9

    .line 192
    .line 193
    if-nez v5, :cond_3

    .line 194
    .line 195
    iput-wide v9, v6, Liw/r1;->d:J

    .line 196
    .line 197
    :cond_3
    new-instance v5, Ljava/util/ArrayList;

    .line 198
    .line 199
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 200
    .line 201
    .line 202
    invoke-virtual {v4}, Liw/r1;->c()Ljava/util/Map;

    .line 203
    .line 204
    .line 205
    move-result-object v7

    .line 206
    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 207
    .line 208
    .line 209
    move-result-object v7

    .line 210
    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 211
    .line 212
    .line 213
    move-result-object v7

    .line 214
    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 215
    .line 216
    .line 217
    move-result v8

    .line 218
    if-eqz v8, :cond_a

    .line 219
    .line 220
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 221
    .line 222
    .line 223
    move-result-object v8

    .line 224
    check-cast v8, Ljava/util/Map$Entry;

    .line 225
    .line 226
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 227
    .line 228
    .line 229
    move-result-object v9

    .line 230
    check-cast v9, Lcom/google/android/gms/wearable/Asset;

    .line 231
    .line 232
    iget-object v10, v9, Lcom/google/android/gms/wearable/Asset;->a:[B

    .line 233
    .line 234
    iget-object v11, v9, Lcom/google/android/gms/wearable/Asset;->c:Landroid/os/ParcelFileDescriptor;

    .line 235
    .line 236
    iget-object v13, v9, Lcom/google/android/gms/wearable/Asset;->d:Landroid/net/Uri;

    .line 237
    .line 238
    const-string v15, "WearableClient"

    .line 239
    .line 240
    if-eqz v10, :cond_6

    .line 241
    .line 242
    :try_start_0
    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createPipe()[Landroid/os/ParcelFileDescriptor;

    .line 243
    .line 244
    .line 245
    move-result-object v10
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 246
    const/4 v11, 0x3

    .line 247
    invoke-static {v15, v11}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 248
    .line 249
    .line 250
    move-result v11

    .line 251
    if-eqz v11, :cond_4

    .line 252
    .line 253
    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 254
    .line 255
    .line 256
    move-result-object v11

    .line 257
    aget-object v13, v10, v2

    .line 258
    .line 259
    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 260
    .line 261
    .line 262
    move-result-object v13

    .line 263
    aget-object v16, v10, v3

    .line 264
    .line 265
    move/from16 v17, v2

    .line 266
    .line 267
    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 268
    .line 269
    .line 270
    move-result-object v2

    .line 271
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    .line 272
    .line 273
    .line 274
    move-result v16

    .line 275
    add-int/lit8 v16, v16, 0x36

    .line 276
    .line 277
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    .line 278
    .line 279
    .line 280
    move-result v18

    .line 281
    add-int v18, v18, v16

    .line 282
    .line 283
    add-int/lit8 v18, v18, 0x7

    .line 284
    .line 285
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 286
    .line 287
    .line 288
    move-result v16

    .line 289
    move/from16 v19, v3

    .line 290
    .line 291
    new-instance v3, Ljava/lang/StringBuilder;

    .line 292
    .line 293
    add-int v14, v18, v16

    .line 294
    .line 295
    invoke-direct {v3, v14}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 296
    .line 297
    .line 298
    const-string v14, "processAssets: replacing data with FD in asset: "

    .line 299
    .line 300
    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 301
    .line 302
    .line 303
    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    .line 305
    .line 306
    const-string v11, " read:"

    .line 307
    .line 308
    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 309
    .line 310
    .line 311
    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 312
    .line 313
    .line 314
    const-string v11, " write:"

    .line 315
    .line 316
    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 317
    .line 318
    .line 319
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 320
    .line 321
    .line 322
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 323
    .line 324
    .line 325
    move-result-object v2

    .line 326
    invoke-static {v15, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    .line 328
    .line 329
    goto :goto_2

    .line 330
    :cond_4
    move/from16 v17, v2

    .line 331
    .line 332
    move/from16 v19, v3

    .line 333
    .line 334
    :goto_2
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 335
    .line 336
    .line 337
    move-result-object v2

    .line 338
    check-cast v2, Ljava/lang/String;

    .line 339
    .line 340
    aget-object v3, v10, v17

    .line 341
    .line 342
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 343
    .line 344
    .line 345
    new-instance v8, Lcom/google/android/gms/wearable/Asset;

    .line 346
    .line 347
    const/4 v11, 0x0

    .line 348
    invoke-direct {v8, v11, v11, v3, v11}, Lcom/google/android/gms/wearable/Asset;-><init>([BLjava/lang/String;Landroid/os/ParcelFileDescriptor;Landroid/net/Uri;)V

    .line 349
    .line 350
    .line 351
    invoke-virtual {v6, v2, v8}, Liw/r1;->g(Ljava/lang/String;Lcom/google/android/gms/wearable/Asset;)V

    .line 352
    .line 353
    .line 354
    aget-object v2, v10, v19

    .line 355
    .line 356
    iget-object v3, v9, Lcom/google/android/gms/wearable/Asset;->a:[B

    .line 357
    .line 358
    new-instance v8, Ljava/util/concurrent/FutureTask;

    .line 359
    .line 360
    new-instance v9, Liw/pa;

    .line 361
    .line 362
    invoke-direct {v9, v0, v2, v3}, Liw/pa;-><init>(Liw/qa;Landroid/os/ParcelFileDescriptor;[B)V

    .line 363
    .line 364
    .line 365
    invoke-direct {v8, v9}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 366
    .line 367
    .line 368
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 369
    .line 370
    .line 371
    iget-object v2, v0, Liw/qa;->y:Ljava/util/concurrent/ExecutorService;

    .line 372
    .line 373
    invoke-interface {v2, v8}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 374
    .line 375
    .line 376
    :cond_5
    :goto_3
    move/from16 v2, v17

    .line 377
    .line 378
    move/from16 v3, v19

    .line 379
    .line 380
    goto/16 :goto_1

    .line 381
    .line 382
    :catch_0
    move-exception v0

    .line 383
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 384
    .line 385
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 386
    .line 387
    .line 388
    move-result-object v2

    .line 389
    const-string v3, "Unable to create ParcelFileDescriptor for asset in request: "

    .line 390
    .line 391
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 392
    .line 393
    .line 394
    move-result-object v2

    .line 395
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 396
    .line 397
    .line 398
    throw v1

    .line 399
    :cond_6
    move/from16 v17, v2

    .line 400
    .line 401
    move/from16 v19, v3

    .line 402
    .line 403
    const/16 v2, 0xfa5

    .line 404
    .line 405
    if-eqz v13, :cond_7

    .line 406
    .line 407
    :try_start_1
    iget-object v3, v0, Lcom/google/android/gms/common/internal/a;->c:Landroid/content/Context;

    .line 408
    .line 409
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 410
    .line 411
    .line 412
    move-result-object v3

    .line 413
    const-string v9, "r"

    .line 414
    .line 415
    invoke-virtual {v3, v13, v9}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    .line 416
    .line 417
    .line 418
    move-result-object v3

    .line 419
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 420
    .line 421
    .line 422
    new-instance v9, Lcom/google/android/gms/wearable/Asset;

    .line 423
    .line 424
    const/4 v11, 0x0

    .line 425
    invoke-direct {v9, v11, v11, v3, v11}, Lcom/google/android/gms/wearable/Asset;-><init>([BLjava/lang/String;Landroid/os/ParcelFileDescriptor;Landroid/net/Uri;)V

    .line 426
    .line 427
    .line 428
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 429
    .line 430
    .line 431
    move-result-object v3

    .line 432
    check-cast v3, Ljava/lang/String;

    .line 433
    .line 434
    invoke-virtual {v6, v3, v9}, Liw/r1;->g(Ljava/lang/String;Lcom/google/android/gms/wearable/Asset;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    .line 435
    .line 436
    .line 437
    goto :goto_3

    .line 438
    :catch_1
    new-instance v0, Liw/ma;

    .line 439
    .line 440
    invoke-direct {v0, v1, v5}, Liw/ma;-><init>(Liw/f6;Ljava/util/ArrayList;)V

    .line 441
    .line 442
    .line 443
    new-instance v1, Liw/z9;

    .line 444
    .line 445
    const/4 v11, 0x0

    .line 446
    invoke-direct {v1, v2, v11}, Liw/z9;-><init>(ILiw/d7;)V

    .line 447
    .line 448
    .line 449
    invoke-virtual {v0, v1}, Liw/ma;->f(Liw/z9;)V

    .line 450
    .line 451
    .line 452
    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 453
    .line 454
    .line 455
    move-result-object v0

    .line 456
    const-string v1, "Couldn\'t resolve asset URI: "

    .line 457
    .line 458
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 459
    .line 460
    .line 461
    move-result-object v0

    .line 462
    invoke-static {v15, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 463
    .line 464
    .line 465
    goto/16 :goto_9

    .line 466
    .line 467
    :cond_7
    if-eqz v11, :cond_9

    .line 468
    .line 469
    :try_start_2
    iget-object v3, v0, Liw/qa;->K:Liw/c5;

    .line 470
    .line 471
    invoke-virtual {v3}, Liw/c5;->a()Ljava/lang/Object;

    .line 472
    .line 473
    .line 474
    move-result-object v3

    .line 475
    check-cast v3, Ljava/io/File;

    .line 476
    .line 477
    invoke-static {v11, v3}, Liw/z0;->M(Landroid/os/ParcelFileDescriptor;Ljava/io/File;)Ljava/io/File;

    .line 478
    .line 479
    .line 480
    move-result-object v3
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 481
    const/high16 v9, 0x10000000

    .line 482
    .line 483
    :try_start_3
    invoke-static {v3, v9}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    .line 484
    .line 485
    .line 486
    move-result-object v9

    .line 487
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 488
    .line 489
    .line 490
    new-instance v10, Lcom/google/android/gms/wearable/Asset;

    .line 491
    .line 492
    const/4 v13, 0x0

    .line 493
    invoke-direct {v10, v13, v13, v9, v13}, Lcom/google/android/gms/wearable/Asset;-><init>([BLjava/lang/String;Landroid/os/ParcelFileDescriptor;Landroid/net/Uri;)V

    .line 494
    .line 495
    .line 496
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 497
    .line 498
    .line 499
    move-result-object v8

    .line 500
    check-cast v8, Ljava/lang/String;

    .line 501
    .line 502
    invoke-virtual {v6, v8, v10}, Liw/r1;->g(Ljava/lang/String;Lcom/google/android/gms/wearable/Asset;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 503
    .line 504
    .line 505
    if-eqz v3, :cond_5

    .line 506
    .line 507
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 508
    .line 509
    .line 510
    goto/16 :goto_3

    .line 511
    .line 512
    :catchall_0
    move-exception v0

    .line 513
    goto :goto_4

    .line 514
    :catch_2
    move-exception v0

    .line 515
    goto :goto_7

    .line 516
    :goto_4
    move-object v14, v3

    .line 517
    goto :goto_8

    .line 518
    :catchall_1
    move-exception v0

    .line 519
    goto :goto_5

    .line 520
    :catch_3
    move-exception v0

    .line 521
    goto :goto_6

    .line 522
    :goto_5
    const/4 v14, 0x0

    .line 523
    goto :goto_8

    .line 524
    :goto_6
    const/4 v3, 0x0

    .line 525
    :goto_7
    :try_start_4
    const-string v4, "DataItem asset copy failed"

    .line 526
    .line 527
    invoke-static {v15, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 528
    .line 529
    .line 530
    new-instance v0, Liw/ma;

    .line 531
    .line 532
    invoke-direct {v0, v1, v5}, Liw/ma;-><init>(Liw/f6;Ljava/util/ArrayList;)V

    .line 533
    .line 534
    .line 535
    new-instance v1, Liw/z9;

    .line 536
    .line 537
    const/4 v13, 0x0

    .line 538
    invoke-direct {v1, v2, v13}, Liw/z9;-><init>(ILiw/d7;)V

    .line 539
    .line 540
    .line 541
    invoke-virtual {v0, v1}, Liw/ma;->f(Liw/z9;)V

    .line 542
    .line 543
    .line 544
    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 545
    .line 546
    .line 547
    move-result-object v0

    .line 548
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 549
    .line 550
    .line 551
    move-result v1

    .line 552
    add-int/lit8 v1, v1, 0x27

    .line 553
    .line 554
    new-instance v2, Ljava/lang/StringBuilder;

    .line 555
    .line 556
    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 557
    .line 558
    .line 559
    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 560
    .line 561
    .line 562
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 563
    .line 564
    .line 565
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 566
    .line 567
    .line 568
    move-result-object v0

    .line 569
    invoke-static {v15, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 570
    .line 571
    .line 572
    if-eqz v3, :cond_b

    .line 573
    .line 574
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 575
    .line 576
    .line 577
    goto :goto_9

    .line 578
    :goto_8
    if-eqz v14, :cond_8

    .line 579
    .line 580
    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    .line 581
    .line 582
    .line 583
    :cond_8
    throw v0

    .line 584
    :cond_9
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 585
    .line 586
    .line 587
    move-result-object v2

    .line 588
    check-cast v2, Ljava/lang/String;

    .line 589
    .line 590
    invoke-virtual {v6, v2, v9}, Liw/r1;->g(Ljava/lang/String;Lcom/google/android/gms/wearable/Asset;)V

    .line 591
    .line 592
    .line 593
    goto/16 :goto_3

    .line 594
    .line 595
    :cond_a
    move/from16 v17, v2

    .line 596
    .line 597
    move/from16 v19, v3

    .line 598
    .line 599
    invoke-virtual {v0}, Lcom/google/android/gms/common/internal/a;->r()Landroid/os/IInterface;

    .line 600
    .line 601
    .line 602
    move-result-object v0

    .line 603
    check-cast v0, Liw/o9;

    .line 604
    .line 605
    new-instance v2, Liw/ma;

    .line 606
    .line 607
    invoke-direct {v2, v1, v5}, Liw/ma;-><init>(Liw/f6;Ljava/util/ArrayList;)V

    .line 608
    .line 609
    .line 610
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 611
    .line 612
    .line 613
    move-result-object v1

    .line 614
    iget-object v3, v0, Liw/s2;->c:Ljava/lang/String;

    .line 615
    .line 616
    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 617
    .line 618
    .line 619
    sget v3, Liw/q5;->a:I

    .line 620
    .line 621
    invoke-virtual {v1, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 622
    .line 623
    .line 624
    move/from16 v2, v19

    .line 625
    .line 626
    invoke-virtual {v1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 627
    .line 628
    .line 629
    move/from16 v2, v17

    .line 630
    .line 631
    invoke-virtual {v6, v1, v2}, Liw/r1;->writeToParcel(Landroid/os/Parcel;I)V

    .line 632
    .line 633
    .line 634
    const/4 v2, 0x6

    .line 635
    invoke-virtual {v0, v1, v2}, Liw/s2;->b(Landroid/os/Parcel;I)V

    .line 636
    .line 637
    .line 638
    :cond_b
    :goto_9
    return-void

    .line 639
    :cond_c
    new-instance v0, Ljava/lang/NullPointerException;

    .line 640
    .line 641
    const-string v1, "uri must not be null"

    .line 642
    .line 643
    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 644
    .line 645
    .line 646
    throw v0

    .line 647
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final u0(Lcom/google/android/gms/common/api/Status;)V
    .locals 1

    .line 1
    iget v0, p1, Lcom/google/android/gms/common/api/Status;->a:I

    .line 2
    .line 3
    if-gtz v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const/4 v0, 0x0

    .line 8
    :goto_0
    if-nez v0, :cond_1

    .line 9
    .line 10
    invoke-virtual {p0, p1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->n0(Lcom/google/android/gms/common/api/Status;)Liw/t1;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    invoke-virtual {p0, p1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->q0(Liw/t1;)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 19
    .line 20
    const-string p1, "Failed result must not be success"

    .line 21
    .line 22
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    throw p0
.end method
