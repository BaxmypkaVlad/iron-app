.class public final Liw/o1;
.super Ljava/lang/Object;
.source "r8-map-id-9da5b8f575d5afd6f1f6ea3a4cf2b9a0433c0eebdea90880d5238375d013297a"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Liw/o1;->a:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget v0, v0, Liw/o1;->a:I

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    const/4 v2, 0x0

    .line 15
    move v3, v2

    .line 16
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 17
    .line 18
    .line 19
    move-result v4

    .line 20
    if-ge v4, v0, :cond_2

    .line 21
    .line 22
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 23
    .line 24
    .line 25
    move-result v4

    .line 26
    int-to-char v5, v4

    .line 27
    const/4 v6, 0x2

    .line 28
    if-eq v5, v6, :cond_1

    .line 29
    .line 30
    const/4 v6, 0x3

    .line 31
    if-eq v5, v6, :cond_0

    .line 32
    .line 33
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 34
    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_0
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    goto :goto_0

    .line 42
    :cond_1
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 43
    .line 44
    .line 45
    move-result v2

    .line 46
    goto :goto_0

    .line 47
    :cond_2
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 48
    .line 49
    .line 50
    new-instance v0, Liw/g7;

    .line 51
    .line 52
    invoke-direct {v0, v2, v3}, Liw/g7;-><init>(II)V

    .line 53
    .line 54
    .line 55
    return-object v0

    .line 56
    :pswitch_0
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 57
    .line 58
    .line 59
    move-result v0

    .line 60
    const/4 v2, 0x0

    .line 61
    move-object v3, v2

    .line 62
    move-object v4, v3

    .line 63
    :goto_1
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 64
    .line 65
    .line 66
    move-result v5

    .line 67
    if-ge v5, v0, :cond_6

    .line 68
    .line 69
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 70
    .line 71
    .line 72
    move-result v5

    .line 73
    int-to-char v6, v5

    .line 74
    const/4 v7, 0x2

    .line 75
    if-eq v6, v7, :cond_5

    .line 76
    .line 77
    const/4 v7, 0x4

    .line 78
    if-eq v6, v7, :cond_4

    .line 79
    .line 80
    const/4 v7, 0x5

    .line 81
    if-eq v6, v7, :cond_3

    .line 82
    .line 83
    invoke-static {v1, v5}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 84
    .line 85
    .line 86
    goto :goto_1

    .line 87
    :cond_3
    invoke-static {v1, v5}, Liw/z0;->i(Landroid/os/Parcel;I)[B

    .line 88
    .line 89
    .line 90
    move-result-object v4

    .line 91
    goto :goto_1

    .line 92
    :cond_4
    invoke-static {v1, v5}, Liw/z0;->h(Landroid/os/Parcel;I)Landroid/os/Bundle;

    .line 93
    .line 94
    .line 95
    move-result-object v3

    .line 96
    goto :goto_1

    .line 97
    :cond_5
    sget-object v2, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 98
    .line 99
    invoke-static {v1, v5, v2}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 100
    .line 101
    .line 102
    move-result-object v2

    .line 103
    check-cast v2, Landroid/net/Uri;

    .line 104
    .line 105
    goto :goto_1

    .line 106
    :cond_6
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 107
    .line 108
    .line 109
    new-instance v0, Liw/d7;

    .line 110
    .line 111
    invoke-direct {v0, v2, v3, v4}, Liw/d7;-><init>(Landroid/net/Uri;Landroid/os/Bundle;[B)V

    .line 112
    .line 113
    .line 114
    return-object v0

    .line 115
    :pswitch_1
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 116
    .line 117
    .line 118
    move-result v0

    .line 119
    const/4 v2, 0x0

    .line 120
    move v3, v2

    .line 121
    move v4, v3

    .line 122
    :goto_2
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 123
    .line 124
    .line 125
    move-result v5

    .line 126
    if-ge v5, v0, :cond_a

    .line 127
    .line 128
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 129
    .line 130
    .line 131
    move-result v5

    .line 132
    int-to-char v6, v5

    .line 133
    const/4 v7, 0x1

    .line 134
    if-eq v6, v7, :cond_9

    .line 135
    .line 136
    const/4 v7, 0x2

    .line 137
    if-eq v6, v7, :cond_8

    .line 138
    .line 139
    const/4 v7, 0x3

    .line 140
    if-eq v6, v7, :cond_7

    .line 141
    .line 142
    invoke-static {v1, v5}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 143
    .line 144
    .line 145
    goto :goto_2

    .line 146
    :cond_7
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 147
    .line 148
    .line 149
    move-result v4

    .line 150
    goto :goto_2

    .line 151
    :cond_8
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 152
    .line 153
    .line 154
    move-result v3

    .line 155
    goto :goto_2

    .line 156
    :cond_9
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 157
    .line 158
    .line 159
    move-result v2

    .line 160
    goto :goto_2

    .line 161
    :cond_a
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 162
    .line 163
    .line 164
    new-instance v0, Liw/h;

    .line 165
    .line 166
    invoke-direct {v0, v2, v3, v4}, Liw/h;-><init>(III)V

    .line 167
    .line 168
    .line 169
    return-object v0

    .line 170
    :pswitch_2
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 171
    .line 172
    .line 173
    move-result v0

    .line 174
    const/4 v2, 0x0

    .line 175
    const/4 v3, 0x0

    .line 176
    move-object v4, v2

    .line 177
    move v5, v3

    .line 178
    move-object v3, v4

    .line 179
    :goto_3
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 180
    .line 181
    .line 182
    move-result v6

    .line 183
    if-ge v6, v0, :cond_f

    .line 184
    .line 185
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 186
    .line 187
    .line 188
    move-result v6

    .line 189
    int-to-char v7, v6

    .line 190
    const/4 v8, 0x1

    .line 191
    if-eq v7, v8, :cond_e

    .line 192
    .line 193
    const/4 v8, 0x2

    .line 194
    if-eq v7, v8, :cond_d

    .line 195
    .line 196
    const/4 v8, 0x3

    .line 197
    if-eq v7, v8, :cond_c

    .line 198
    .line 199
    const/4 v8, 0x4

    .line 200
    if-eq v7, v8, :cond_b

    .line 201
    .line 202
    invoke-static {v1, v6}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 203
    .line 204
    .line 205
    goto :goto_3

    .line 206
    :cond_b
    sget-object v4, Liw/y;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 207
    .line 208
    invoke-static {v1, v6, v4}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 209
    .line 210
    .line 211
    move-result-object v4

    .line 212
    check-cast v4, Liw/y;

    .line 213
    .line 214
    goto :goto_3

    .line 215
    :cond_c
    sget-object v3, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 216
    .line 217
    invoke-static {v1, v6, v3}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 218
    .line 219
    .line 220
    move-result-object v3

    .line 221
    check-cast v3, Landroid/app/PendingIntent;

    .line 222
    .line 223
    goto :goto_3

    .line 224
    :cond_d
    invoke-static {v1, v6}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 225
    .line 226
    .line 227
    move-result-object v2

    .line 228
    goto :goto_3

    .line 229
    :cond_e
    invoke-static {v1, v6}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 230
    .line 231
    .line 232
    move-result v5

    .line 233
    goto :goto_3

    .line 234
    :cond_f
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 235
    .line 236
    .line 237
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    .line 238
    .line 239
    invoke-direct {v0, v5, v2, v3, v4}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Liw/y;)V

    .line 240
    .line 241
    .line 242
    return-object v0

    .line 243
    :pswitch_3
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 244
    .line 245
    .line 246
    move-result v0

    .line 247
    const/4 v2, 0x0

    .line 248
    move-object v3, v2

    .line 249
    :goto_4
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 250
    .line 251
    .line 252
    move-result v4

    .line 253
    if-ge v4, v0, :cond_12

    .line 254
    .line 255
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 256
    .line 257
    .line 258
    move-result v4

    .line 259
    int-to-char v5, v4

    .line 260
    const/4 v6, 0x2

    .line 261
    if-eq v5, v6, :cond_11

    .line 262
    .line 263
    const/4 v6, 0x3

    .line 264
    if-eq v5, v6, :cond_10

    .line 265
    .line 266
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 267
    .line 268
    .line 269
    goto :goto_4

    .line 270
    :cond_10
    invoke-static {v1, v4}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 271
    .line 272
    .line 273
    move-result-object v3

    .line 274
    goto :goto_4

    .line 275
    :cond_11
    invoke-static {v1, v4}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 276
    .line 277
    .line 278
    move-result-object v2

    .line 279
    goto :goto_4

    .line 280
    :cond_12
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 281
    .line 282
    .line 283
    new-instance v0, Lcom/google/android/gms/wearable/internal/DataItemAssetParcelable;

    .line 284
    .line 285
    invoke-direct {v0, v2, v3}, Lcom/google/android/gms/wearable/internal/DataItemAssetParcelable;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 286
    .line 287
    .line 288
    return-object v0

    .line 289
    :pswitch_4
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 290
    .line 291
    .line 292
    move-result v0

    .line 293
    const/4 v2, 0x0

    .line 294
    move-object v3, v2

    .line 295
    move-object v4, v3

    .line 296
    move-object v5, v4

    .line 297
    :goto_5
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 298
    .line 299
    .line 300
    move-result v6

    .line 301
    if-ge v6, v0, :cond_17

    .line 302
    .line 303
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 304
    .line 305
    .line 306
    move-result v6

    .line 307
    int-to-char v7, v6

    .line 308
    const/4 v8, 0x2

    .line 309
    if-eq v7, v8, :cond_16

    .line 310
    .line 311
    const/4 v8, 0x3

    .line 312
    if-eq v7, v8, :cond_15

    .line 313
    .line 314
    const/4 v8, 0x4

    .line 315
    if-eq v7, v8, :cond_14

    .line 316
    .line 317
    const/4 v8, 0x5

    .line 318
    if-eq v7, v8, :cond_13

    .line 319
    .line 320
    invoke-static {v1, v6}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 321
    .line 322
    .line 323
    goto :goto_5

    .line 324
    :cond_13
    sget-object v5, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 325
    .line 326
    invoke-static {v1, v6, v5}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 327
    .line 328
    .line 329
    move-result-object v5

    .line 330
    check-cast v5, Landroid/net/Uri;

    .line 331
    .line 332
    goto :goto_5

    .line 333
    :cond_14
    sget-object v4, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 334
    .line 335
    invoke-static {v1, v6, v4}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 336
    .line 337
    .line 338
    move-result-object v4

    .line 339
    check-cast v4, Landroid/os/ParcelFileDescriptor;

    .line 340
    .line 341
    goto :goto_5

    .line 342
    :cond_15
    invoke-static {v1, v6}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 343
    .line 344
    .line 345
    move-result-object v3

    .line 346
    goto :goto_5

    .line 347
    :cond_16
    invoke-static {v1, v6}, Liw/z0;->i(Landroid/os/Parcel;I)[B

    .line 348
    .line 349
    .line 350
    move-result-object v2

    .line 351
    goto :goto_5

    .line 352
    :cond_17
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 353
    .line 354
    .line 355
    new-instance v0, Lcom/google/android/gms/wearable/Asset;

    .line 356
    .line 357
    invoke-direct {v0, v2, v3, v4, v5}, Lcom/google/android/gms/wearable/Asset;-><init>([BLjava/lang/String;Landroid/os/ParcelFileDescriptor;Landroid/net/Uri;)V

    .line 358
    .line 359
    .line 360
    return-object v0

    .line 361
    :pswitch_5
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 362
    .line 363
    .line 364
    move-result v0

    .line 365
    const/4 v2, 0x0

    .line 366
    const/4 v3, 0x0

    .line 367
    :goto_6
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 368
    .line 369
    .line 370
    move-result v4

    .line 371
    if-ge v4, v0, :cond_1a

    .line 372
    .line 373
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 374
    .line 375
    .line 376
    move-result v4

    .line 377
    int-to-char v5, v4

    .line 378
    const/4 v6, 0x1

    .line 379
    if-eq v5, v6, :cond_19

    .line 380
    .line 381
    const/4 v6, 0x2

    .line 382
    if-eq v5, v6, :cond_18

    .line 383
    .line 384
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 385
    .line 386
    .line 387
    goto :goto_6

    .line 388
    :cond_18
    invoke-static {v1, v4}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 389
    .line 390
    .line 391
    move-result-object v2

    .line 392
    goto :goto_6

    .line 393
    :cond_19
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 394
    .line 395
    .line 396
    move-result v3

    .line 397
    goto :goto_6

    .line 398
    :cond_1a
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 399
    .line 400
    .line 401
    new-instance v0, Lcom/google/android/gms/common/api/Scope;

    .line 402
    .line 403
    invoke-direct {v0, v3, v2}, Lcom/google/android/gms/common/api/Scope;-><init>(ILjava/lang/String;)V

    .line 404
    .line 405
    .line 406
    return-object v0

    .line 407
    :pswitch_6
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 408
    .line 409
    .line 410
    move-result v0

    .line 411
    const/4 v2, 0x0

    .line 412
    const/4 v3, 0x0

    .line 413
    move-object v10, v2

    .line 414
    move-object v11, v10

    .line 415
    move-object v12, v11

    .line 416
    move v5, v3

    .line 417
    move v6, v5

    .line 418
    move v7, v6

    .line 419
    move v8, v7

    .line 420
    move v9, v8

    .line 421
    :goto_7
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 422
    .line 423
    .line 424
    move-result v3

    .line 425
    if-ge v3, v0, :cond_1c

    .line 426
    .line 427
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 428
    .line 429
    .line 430
    move-result v3

    .line 431
    int-to-char v4, v3

    .line 432
    packed-switch v4, :pswitch_data_1

    .line 433
    .line 434
    .line 435
    invoke-static {v1, v3}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 436
    .line 437
    .line 438
    goto :goto_7

    .line 439
    :pswitch_7
    invoke-static {v1, v3}, Liw/z0;->x(Landroid/os/Parcel;I)I

    .line 440
    .line 441
    .line 442
    move-result v3

    .line 443
    if-nez v3, :cond_1b

    .line 444
    .line 445
    move-object v12, v2

    .line 446
    goto :goto_7

    .line 447
    :cond_1b
    const/16 v4, 0x8

    .line 448
    .line 449
    invoke-static {v1, v3, v4}, Liw/z0;->W(Landroid/os/Parcel;II)V

    .line 450
    .line 451
    .line 452
    invoke-virtual {v1}, Landroid/os/Parcel;->readLong()J

    .line 453
    .line 454
    .line 455
    move-result-wide v3

    .line 456
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 457
    .line 458
    .line 459
    move-result-object v3

    .line 460
    move-object v12, v3

    .line 461
    goto :goto_7

    .line 462
    :pswitch_8
    invoke-static {v1, v3}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 463
    .line 464
    .line 465
    move-result-object v11

    .line 466
    goto :goto_7

    .line 467
    :pswitch_9
    sget-object v4, Liw/h5;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 468
    .line 469
    invoke-static {v1, v3, v4}, Liw/z0;->n(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 470
    .line 471
    .line 472
    move-result-object v10

    .line 473
    goto :goto_7

    .line 474
    :pswitch_a
    invoke-static {v1, v3}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 475
    .line 476
    .line 477
    move-result v9

    .line 478
    goto :goto_7

    .line 479
    :pswitch_b
    invoke-static {v1, v3}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 480
    .line 481
    .line 482
    move-result v8

    .line 483
    goto :goto_7

    .line 484
    :pswitch_c
    invoke-static {v1, v3}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 485
    .line 486
    .line 487
    move-result v7

    .line 488
    goto :goto_7

    .line 489
    :pswitch_d
    invoke-static {v1, v3}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 490
    .line 491
    .line 492
    move-result v6

    .line 493
    goto :goto_7

    .line 494
    :pswitch_e
    invoke-static {v1, v3}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 495
    .line 496
    .line 497
    move-result v5

    .line 498
    goto :goto_7

    .line 499
    :cond_1c
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 500
    .line 501
    .line 502
    new-instance v4, Liw/d6;

    .line 503
    .line 504
    invoke-direct/range {v4 .. v12}, Liw/d6;-><init>(IZZZZLjava/util/ArrayList;Ljava/lang/String;Ljava/lang/Long;)V

    .line 505
    .line 506
    .line 507
    return-object v4

    .line 508
    :pswitch_f
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 509
    .line 510
    .line 511
    move-result v0

    .line 512
    const/4 v2, 0x0

    .line 513
    const/4 v3, 0x0

    .line 514
    :goto_8
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 515
    .line 516
    .line 517
    move-result v4

    .line 518
    if-ge v4, v0, :cond_1f

    .line 519
    .line 520
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 521
    .line 522
    .line 523
    move-result v4

    .line 524
    int-to-char v5, v4

    .line 525
    const/4 v6, 0x1

    .line 526
    if-eq v5, v6, :cond_1e

    .line 527
    .line 528
    const/4 v6, 0x2

    .line 529
    if-eq v5, v6, :cond_1d

    .line 530
    .line 531
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 532
    .line 533
    .line 534
    goto :goto_8

    .line 535
    :cond_1d
    invoke-static {v1, v4}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 536
    .line 537
    .line 538
    move-result-object v2

    .line 539
    goto :goto_8

    .line 540
    :cond_1e
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 541
    .line 542
    .line 543
    move-result v3

    .line 544
    goto :goto_8

    .line 545
    :cond_1f
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 546
    .line 547
    .line 548
    new-instance v0, Liw/c6;

    .line 549
    .line 550
    invoke-direct {v0, v3, v2}, Liw/c6;-><init>(ILjava/lang/String;)V

    .line 551
    .line 552
    .line 553
    return-object v0

    .line 554
    :pswitch_10
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 555
    .line 556
    .line 557
    move-result v0

    .line 558
    const/4 v2, 0x0

    .line 559
    :goto_9
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 560
    .line 561
    .line 562
    move-result v3

    .line 563
    if-ge v3, v0, :cond_21

    .line 564
    .line 565
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 566
    .line 567
    .line 568
    move-result v3

    .line 569
    int-to-char v4, v3

    .line 570
    const/4 v5, 0x2

    .line 571
    if-eq v4, v5, :cond_20

    .line 572
    .line 573
    invoke-static {v1, v3}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 574
    .line 575
    .line 576
    goto :goto_9

    .line 577
    :cond_20
    invoke-static {v1, v3}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 578
    .line 579
    .line 580
    move-result v2

    .line 581
    goto :goto_9

    .line 582
    :cond_21
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 583
    .line 584
    .line 585
    new-instance v0, Liw/b6;

    .line 586
    .line 587
    invoke-direct {v0, v2}, Liw/b6;-><init>(I)V

    .line 588
    .line 589
    .line 590
    return-object v0

    .line 591
    :pswitch_11
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 592
    .line 593
    .line 594
    move-result v0

    .line 595
    const/4 v2, 0x0

    .line 596
    :goto_a
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 597
    .line 598
    .line 599
    move-result v3

    .line 600
    if-ge v3, v0, :cond_23

    .line 601
    .line 602
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 603
    .line 604
    .line 605
    move-result v3

    .line 606
    int-to-char v4, v3

    .line 607
    const/4 v5, 0x2

    .line 608
    if-eq v4, v5, :cond_22

    .line 609
    .line 610
    invoke-static {v1, v3}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 611
    .line 612
    .line 613
    goto :goto_a

    .line 614
    :cond_22
    invoke-static {v1, v3}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 615
    .line 616
    .line 617
    move-result v2

    .line 618
    goto :goto_a

    .line 619
    :cond_23
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 620
    .line 621
    .line 622
    new-instance v0, Liw/y5;

    .line 623
    .line 624
    invoke-direct {v0, v2}, Liw/y5;-><init>(I)V

    .line 625
    .line 626
    .line 627
    return-object v0

    .line 628
    :pswitch_12
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 629
    .line 630
    .line 631
    move-result v0

    .line 632
    const/4 v2, 0x0

    .line 633
    :goto_b
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 634
    .line 635
    .line 636
    move-result v3

    .line 637
    if-ge v3, v0, :cond_25

    .line 638
    .line 639
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 640
    .line 641
    .line 642
    move-result v3

    .line 643
    int-to-char v4, v3

    .line 644
    const/4 v5, 0x2

    .line 645
    if-eq v4, v5, :cond_24

    .line 646
    .line 647
    invoke-static {v1, v3}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 648
    .line 649
    .line 650
    goto :goto_b

    .line 651
    :cond_24
    invoke-static {v1, v3}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 652
    .line 653
    .line 654
    move-result v2

    .line 655
    goto :goto_b

    .line 656
    :cond_25
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 657
    .line 658
    .line 659
    new-instance v0, Liw/x5;

    .line 660
    .line 661
    invoke-direct {v0, v2}, Liw/x5;-><init>(I)V

    .line 662
    .line 663
    .line 664
    return-object v0

    .line 665
    :pswitch_13
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 666
    .line 667
    .line 668
    move-result v0

    .line 669
    const/4 v2, 0x0

    .line 670
    move-object v3, v2

    .line 671
    move-object v4, v3

    .line 672
    :goto_c
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 673
    .line 674
    .line 675
    move-result v5

    .line 676
    if-ge v5, v0, :cond_29

    .line 677
    .line 678
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 679
    .line 680
    .line 681
    move-result v5

    .line 682
    int-to-char v6, v5

    .line 683
    const/4 v7, 0x2

    .line 684
    if-eq v6, v7, :cond_28

    .line 685
    .line 686
    const/4 v7, 0x3

    .line 687
    if-eq v6, v7, :cond_27

    .line 688
    .line 689
    const/4 v7, 0x4

    .line 690
    if-eq v6, v7, :cond_26

    .line 691
    .line 692
    invoke-static {v1, v5}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 693
    .line 694
    .line 695
    goto :goto_c

    .line 696
    :cond_26
    invoke-static {v1, v5}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 697
    .line 698
    .line 699
    move-result-object v4

    .line 700
    goto :goto_c

    .line 701
    :cond_27
    invoke-static {v1, v5}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 702
    .line 703
    .line 704
    move-result-object v3

    .line 705
    goto :goto_c

    .line 706
    :cond_28
    invoke-static {v1, v5}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 707
    .line 708
    .line 709
    move-result-object v2

    .line 710
    goto :goto_c

    .line 711
    :cond_29
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 712
    .line 713
    .line 714
    new-instance v0, Liw/s5;

    .line 715
    .line 716
    invoke-direct {v0, v2, v3, v4}, Liw/s5;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 717
    .line 718
    .line 719
    return-object v0

    .line 720
    :pswitch_14
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 721
    .line 722
    .line 723
    move-result v0

    .line 724
    const/4 v2, 0x0

    .line 725
    const/4 v3, 0x0

    .line 726
    :goto_d
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 727
    .line 728
    .line 729
    move-result v4

    .line 730
    if-ge v4, v0, :cond_2c

    .line 731
    .line 732
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 733
    .line 734
    .line 735
    move-result v4

    .line 736
    int-to-char v5, v4

    .line 737
    const/4 v6, 0x1

    .line 738
    if-eq v5, v6, :cond_2b

    .line 739
    .line 740
    const/4 v6, 0x2

    .line 741
    if-eq v5, v6, :cond_2a

    .line 742
    .line 743
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 744
    .line 745
    .line 746
    goto :goto_d

    .line 747
    :cond_2a
    invoke-static {v1, v4}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 748
    .line 749
    .line 750
    move-result v2

    .line 751
    goto :goto_d

    .line 752
    :cond_2b
    invoke-static {v1, v4}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 753
    .line 754
    .line 755
    move-result-object v3

    .line 756
    goto :goto_d

    .line 757
    :cond_2c
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 758
    .line 759
    .line 760
    new-instance v0, Liw/h5;

    .line 761
    .line 762
    invoke-direct {v0, v3, v2}, Liw/h5;-><init>(Ljava/lang/String;Z)V

    .line 763
    .line 764
    .line 765
    return-object v0

    .line 766
    :pswitch_15
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 767
    .line 768
    .line 769
    move-result v0

    .line 770
    const/4 v2, 0x0

    .line 771
    const/4 v3, 0x0

    .line 772
    move-object v4, v2

    .line 773
    move-object v5, v4

    .line 774
    move v6, v3

    .line 775
    move v7, v6

    .line 776
    move v8, v7

    .line 777
    move v9, v8

    .line 778
    move v10, v9

    .line 779
    move-object v3, v5

    .line 780
    :goto_e
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 781
    .line 782
    .line 783
    move-result v11

    .line 784
    if-ge v11, v0, :cond_2d

    .line 785
    .line 786
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 787
    .line 788
    .line 789
    move-result v11

    .line 790
    int-to-char v12, v11

    .line 791
    packed-switch v12, :pswitch_data_2

    .line 792
    .line 793
    .line 794
    invoke-static {v1, v11}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 795
    .line 796
    .line 797
    goto :goto_e

    .line 798
    :pswitch_16
    sget-object v5, Liw/h;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 799
    .line 800
    invoke-static {v1, v11, v5}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 801
    .line 802
    .line 803
    move-result-object v5

    .line 804
    check-cast v5, Liw/h;

    .line 805
    .line 806
    goto :goto_e

    .line 807
    :pswitch_17
    sget-object v4, Liw/i;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 808
    .line 809
    invoke-static {v1, v11, v4}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 810
    .line 811
    .line 812
    move-result-object v4

    .line 813
    check-cast v4, Liw/i;

    .line 814
    .line 815
    goto :goto_e

    .line 816
    :pswitch_18
    sget-object v3, Liw/j;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 817
    .line 818
    invoke-static {v1, v11, v3}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 819
    .line 820
    .line 821
    move-result-object v3

    .line 822
    check-cast v3, Liw/j;

    .line 823
    .line 824
    goto :goto_e

    .line 825
    :pswitch_19
    sget-object v2, Liw/k;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 826
    .line 827
    invoke-static {v1, v11, v2}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 828
    .line 829
    .line 830
    move-result-object v2

    .line 831
    check-cast v2, Liw/k;

    .line 832
    .line 833
    goto :goto_e

    .line 834
    :pswitch_1a
    invoke-static {v1, v11}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 835
    .line 836
    .line 837
    move-result v10

    .line 838
    goto :goto_e

    .line 839
    :pswitch_1b
    invoke-static {v1, v11}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 840
    .line 841
    .line 842
    move-result v9

    .line 843
    goto :goto_e

    .line 844
    :pswitch_1c
    invoke-static {v1, v11}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 845
    .line 846
    .line 847
    move-result v8

    .line 848
    goto :goto_e

    .line 849
    :pswitch_1d
    invoke-static {v1, v11}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 850
    .line 851
    .line 852
    move-result v7

    .line 853
    goto :goto_e

    .line 854
    :pswitch_1e
    invoke-static {v1, v11}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 855
    .line 856
    .line 857
    move-result v6

    .line 858
    goto :goto_e

    .line 859
    :cond_2d
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 860
    .line 861
    .line 862
    new-instance v0, Lcom/google/android/gms/wearable/AppTheme;

    .line 863
    .line 864
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 865
    .line 866
    .line 867
    new-instance v1, Liw/k;

    .line 868
    .line 869
    invoke-direct {v1}, Liw/k;-><init>()V

    .line 870
    .line 871
    .line 872
    iput-object v1, v0, Lcom/google/android/gms/wearable/AppTheme;->f:Liw/k;

    .line 873
    .line 874
    new-instance v1, Liw/j;

    .line 875
    .line 876
    invoke-direct {v1}, Liw/j;-><init>()V

    .line 877
    .line 878
    .line 879
    iput-object v1, v0, Lcom/google/android/gms/wearable/AppTheme;->g:Liw/j;

    .line 880
    .line 881
    new-instance v1, Liw/i;

    .line 882
    .line 883
    invoke-direct {v1}, Liw/i;-><init>()V

    .line 884
    .line 885
    .line 886
    iput-object v1, v0, Lcom/google/android/gms/wearable/AppTheme;->h:Liw/i;

    .line 887
    .line 888
    new-instance v1, Liw/h;

    .line 889
    .line 890
    invoke-direct {v1}, Liw/h;-><init>()V

    .line 891
    .line 892
    .line 893
    iput-object v1, v0, Lcom/google/android/gms/wearable/AppTheme;->i:Liw/h;

    .line 894
    .line 895
    iput v6, v0, Lcom/google/android/gms/wearable/AppTheme;->a:I

    .line 896
    .line 897
    iput v7, v0, Lcom/google/android/gms/wearable/AppTheme;->b:I

    .line 898
    .line 899
    iput v8, v0, Lcom/google/android/gms/wearable/AppTheme;->c:I

    .line 900
    .line 901
    iput v9, v0, Lcom/google/android/gms/wearable/AppTheme;->d:I

    .line 902
    .line 903
    iput v10, v0, Lcom/google/android/gms/wearable/AppTheme;->e:I

    .line 904
    .line 905
    if-nez v2, :cond_2e

    .line 906
    .line 907
    new-instance v2, Liw/k;

    .line 908
    .line 909
    invoke-direct {v2}, Liw/k;-><init>()V

    .line 910
    .line 911
    .line 912
    :cond_2e
    iput-object v2, v0, Lcom/google/android/gms/wearable/AppTheme;->f:Liw/k;

    .line 913
    .line 914
    if-nez v3, :cond_2f

    .line 915
    .line 916
    new-instance v3, Liw/j;

    .line 917
    .line 918
    invoke-direct {v3}, Liw/j;-><init>()V

    .line 919
    .line 920
    .line 921
    :cond_2f
    iput-object v3, v0, Lcom/google/android/gms/wearable/AppTheme;->g:Liw/j;

    .line 922
    .line 923
    if-nez v4, :cond_30

    .line 924
    .line 925
    new-instance v4, Liw/i;

    .line 926
    .line 927
    invoke-direct {v4}, Liw/i;-><init>()V

    .line 928
    .line 929
    .line 930
    :cond_30
    iput-object v4, v0, Lcom/google/android/gms/wearable/AppTheme;->h:Liw/i;

    .line 931
    .line 932
    if-nez v5, :cond_31

    .line 933
    .line 934
    new-instance v5, Liw/h;

    .line 935
    .line 936
    invoke-direct {v5}, Liw/h;-><init>()V

    .line 937
    .line 938
    .line 939
    :cond_31
    iput-object v5, v0, Lcom/google/android/gms/wearable/AppTheme;->i:Liw/h;

    .line 940
    .line 941
    return-object v0

    .line 942
    :pswitch_1f
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 943
    .line 944
    .line 945
    move-result v0

    .line 946
    const/4 v2, 0x0

    .line 947
    const/4 v3, 0x0

    .line 948
    move v4, v2

    .line 949
    move-object v5, v3

    .line 950
    move v3, v4

    .line 951
    :goto_f
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 952
    .line 953
    .line 954
    move-result v6

    .line 955
    if-ge v6, v0, :cond_36

    .line 956
    .line 957
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 958
    .line 959
    .line 960
    move-result v6

    .line 961
    int-to-char v7, v6

    .line 962
    const/4 v8, 0x2

    .line 963
    if-eq v7, v8, :cond_35

    .line 964
    .line 965
    const/4 v8, 0x3

    .line 966
    if-eq v7, v8, :cond_34

    .line 967
    .line 968
    const/4 v8, 0x4

    .line 969
    if-eq v7, v8, :cond_33

    .line 970
    .line 971
    const/4 v8, 0x5

    .line 972
    if-eq v7, v8, :cond_32

    .line 973
    .line 974
    invoke-static {v1, v6}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 975
    .line 976
    .line 977
    goto :goto_f

    .line 978
    :cond_32
    invoke-static {v1, v6}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 979
    .line 980
    .line 981
    move-result v4

    .line 982
    goto :goto_f

    .line 983
    :cond_33
    invoke-static {v1, v6}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 984
    .line 985
    .line 986
    move-result v3

    .line 987
    goto :goto_f

    .line 988
    :cond_34
    invoke-static {v1, v6}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 989
    .line 990
    .line 991
    move-result v2

    .line 992
    goto :goto_f

    .line 993
    :cond_35
    sget-object v5, Liw/s5;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 994
    .line 995
    invoke-static {v1, v6, v5}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 996
    .line 997
    .line 998
    move-result-object v5

    .line 999
    check-cast v5, Liw/s5;

    .line 1000
    .line 1001
    goto :goto_f

    .line 1002
    :cond_36
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1003
    .line 1004
    .line 1005
    new-instance v0, Liw/j5;

    .line 1006
    .line 1007
    invoke-direct {v0, v5, v2, v3, v4}, Liw/j5;-><init>(Liw/s5;III)V

    .line 1008
    .line 1009
    .line 1010
    return-object v0

    .line 1011
    :pswitch_20
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1012
    .line 1013
    .line 1014
    move-result v0

    .line 1015
    const/4 v2, 0x0

    .line 1016
    const-wide/16 v3, -0x1

    .line 1017
    .line 1018
    const/4 v5, 0x0

    .line 1019
    move v8, v2

    .line 1020
    move v11, v8

    .line 1021
    move-wide v9, v3

    .line 1022
    move-object v7, v5

    .line 1023
    :goto_10
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1024
    .line 1025
    .line 1026
    move-result v2

    .line 1027
    if-ge v2, v0, :cond_3b

    .line 1028
    .line 1029
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1030
    .line 1031
    .line 1032
    move-result v2

    .line 1033
    int-to-char v3, v2

    .line 1034
    const/4 v4, 0x1

    .line 1035
    if-eq v3, v4, :cond_3a

    .line 1036
    .line 1037
    const/4 v4, 0x2

    .line 1038
    if-eq v3, v4, :cond_39

    .line 1039
    .line 1040
    const/4 v4, 0x3

    .line 1041
    if-eq v3, v4, :cond_38

    .line 1042
    .line 1043
    const/4 v4, 0x4

    .line 1044
    if-eq v3, v4, :cond_37

    .line 1045
    .line 1046
    invoke-static {v1, v2}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1047
    .line 1048
    .line 1049
    goto :goto_10

    .line 1050
    :cond_37
    invoke-static {v1, v2}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 1051
    .line 1052
    .line 1053
    move-result v2

    .line 1054
    move v11, v2

    .line 1055
    goto :goto_10

    .line 1056
    :cond_38
    invoke-static {v1, v2}, Liw/z0;->w(Landroid/os/Parcel;I)J

    .line 1057
    .line 1058
    .line 1059
    move-result-wide v2

    .line 1060
    move-wide v9, v2

    .line 1061
    goto :goto_10

    .line 1062
    :cond_39
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1063
    .line 1064
    .line 1065
    move-result v2

    .line 1066
    move v8, v2

    .line 1067
    goto :goto_10

    .line 1068
    :cond_3a
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1069
    .line 1070
    .line 1071
    move-result-object v2

    .line 1072
    move-object v7, v2

    .line 1073
    goto :goto_10

    .line 1074
    :cond_3b
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1075
    .line 1076
    .line 1077
    new-instance v6, Liw/l0;

    .line 1078
    .line 1079
    invoke-direct/range {v6 .. v11}, Liw/l0;-><init>(Ljava/lang/String;IJZ)V

    .line 1080
    .line 1081
    .line 1082
    return-object v6

    .line 1083
    :pswitch_21
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1084
    .line 1085
    .line 1086
    move-result v0

    .line 1087
    const/4 v2, 0x0

    .line 1088
    move-object v3, v2

    .line 1089
    :goto_11
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1090
    .line 1091
    .line 1092
    move-result v4

    .line 1093
    if-ge v4, v0, :cond_3e

    .line 1094
    .line 1095
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1096
    .line 1097
    .line 1098
    move-result v4

    .line 1099
    int-to-char v5, v4

    .line 1100
    const/4 v6, 0x2

    .line 1101
    if-eq v5, v6, :cond_3d

    .line 1102
    .line 1103
    const/4 v6, 0x3

    .line 1104
    if-eq v5, v6, :cond_3c

    .line 1105
    .line 1106
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1107
    .line 1108
    .line 1109
    goto :goto_11

    .line 1110
    :cond_3c
    sget-object v3, Liw/u9;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1111
    .line 1112
    invoke-static {v1, v4, v3}, Liw/z0;->n(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 1113
    .line 1114
    .line 1115
    move-result-object v3

    .line 1116
    goto :goto_11

    .line 1117
    :cond_3d
    invoke-static {v1, v4}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1118
    .line 1119
    .line 1120
    move-result-object v2

    .line 1121
    goto :goto_11

    .line 1122
    :cond_3e
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1123
    .line 1124
    .line 1125
    new-instance v0, Liw/e5;

    .line 1126
    .line 1127
    invoke-direct {v0, v2, v3}, Liw/e5;-><init>(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 1128
    .line 1129
    .line 1130
    return-object v0

    .line 1131
    :pswitch_22
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1132
    .line 1133
    .line 1134
    move-result v0

    .line 1135
    const/4 v2, 0x0

    .line 1136
    move v4, v2

    .line 1137
    move v5, v4

    .line 1138
    move v6, v5

    .line 1139
    move v7, v6

    .line 1140
    move v8, v7

    .line 1141
    :goto_12
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1142
    .line 1143
    .line 1144
    move-result v2

    .line 1145
    if-ge v2, v0, :cond_44

    .line 1146
    .line 1147
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1148
    .line 1149
    .line 1150
    move-result v2

    .line 1151
    int-to-char v3, v2

    .line 1152
    const/4 v9, 0x1

    .line 1153
    if-eq v3, v9, :cond_43

    .line 1154
    .line 1155
    const/4 v9, 0x2

    .line 1156
    if-eq v3, v9, :cond_42

    .line 1157
    .line 1158
    const/4 v9, 0x3

    .line 1159
    if-eq v3, v9, :cond_41

    .line 1160
    .line 1161
    const/4 v9, 0x4

    .line 1162
    if-eq v3, v9, :cond_40

    .line 1163
    .line 1164
    const/4 v9, 0x5

    .line 1165
    if-eq v3, v9, :cond_3f

    .line 1166
    .line 1167
    invoke-static {v1, v2}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1168
    .line 1169
    .line 1170
    goto :goto_12

    .line 1171
    :cond_3f
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1172
    .line 1173
    .line 1174
    move-result v8

    .line 1175
    goto :goto_12

    .line 1176
    :cond_40
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1177
    .line 1178
    .line 1179
    move-result v7

    .line 1180
    goto :goto_12

    .line 1181
    :cond_41
    invoke-static {v1, v2}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 1182
    .line 1183
    .line 1184
    move-result v6

    .line 1185
    goto :goto_12

    .line 1186
    :cond_42
    invoke-static {v1, v2}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 1187
    .line 1188
    .line 1189
    move-result v5

    .line 1190
    goto :goto_12

    .line 1191
    :cond_43
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1192
    .line 1193
    .line 1194
    move-result v4

    .line 1195
    goto :goto_12

    .line 1196
    :cond_44
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1197
    .line 1198
    .line 1199
    new-instance v3, Liw/v1;

    .line 1200
    .line 1201
    invoke-direct/range {v3 .. v8}, Liw/v1;-><init>(IZZII)V

    .line 1202
    .line 1203
    .line 1204
    return-object v3

    .line 1205
    :pswitch_23
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1206
    .line 1207
    .line 1208
    move-result v0

    .line 1209
    const/4 v2, 0x0

    .line 1210
    const/4 v3, 0x0

    .line 1211
    move-object v7, v2

    .line 1212
    move-object v8, v7

    .line 1213
    move-object v9, v8

    .line 1214
    move v5, v3

    .line 1215
    move v6, v5

    .line 1216
    :goto_13
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1217
    .line 1218
    .line 1219
    move-result v3

    .line 1220
    if-ge v3, v0, :cond_4b

    .line 1221
    .line 1222
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1223
    .line 1224
    .line 1225
    move-result v3

    .line 1226
    int-to-char v4, v3

    .line 1227
    const/4 v10, 0x1

    .line 1228
    if-eq v4, v10, :cond_4a

    .line 1229
    .line 1230
    const/4 v10, 0x2

    .line 1231
    if-eq v4, v10, :cond_49

    .line 1232
    .line 1233
    const/4 v10, 0x3

    .line 1234
    if-eq v4, v10, :cond_48

    .line 1235
    .line 1236
    const/4 v10, 0x4

    .line 1237
    if-eq v4, v10, :cond_47

    .line 1238
    .line 1239
    const/4 v11, 0x5

    .line 1240
    if-eq v4, v11, :cond_45

    .line 1241
    .line 1242
    invoke-static {v1, v3}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1243
    .line 1244
    .line 1245
    goto :goto_13

    .line 1246
    :cond_45
    invoke-static {v1, v3}, Liw/z0;->x(Landroid/os/Parcel;I)I

    .line 1247
    .line 1248
    .line 1249
    move-result v3

    .line 1250
    if-nez v3, :cond_46

    .line 1251
    .line 1252
    move-object v9, v2

    .line 1253
    goto :goto_13

    .line 1254
    :cond_46
    invoke-static {v1, v3, v10}, Liw/z0;->W(Landroid/os/Parcel;II)V

    .line 1255
    .line 1256
    .line 1257
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1258
    .line 1259
    .line 1260
    move-result v3

    .line 1261
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1262
    .line 1263
    .line 1264
    move-result-object v3

    .line 1265
    move-object v9, v3

    .line 1266
    goto :goto_13

    .line 1267
    :cond_47
    invoke-static {v1, v3}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1268
    .line 1269
    .line 1270
    move-result-object v8

    .line 1271
    goto :goto_13

    .line 1272
    :cond_48
    sget-object v4, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1273
    .line 1274
    invoke-static {v1, v3, v4}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1275
    .line 1276
    .line 1277
    move-result-object v3

    .line 1278
    move-object v7, v3

    .line 1279
    check-cast v7, Landroid/app/PendingIntent;

    .line 1280
    .line 1281
    goto :goto_13

    .line 1282
    :cond_49
    invoke-static {v1, v3}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1283
    .line 1284
    .line 1285
    move-result v6

    .line 1286
    goto :goto_13

    .line 1287
    :cond_4a
    invoke-static {v1, v3}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1288
    .line 1289
    .line 1290
    move-result v5

    .line 1291
    goto :goto_13

    .line 1292
    :cond_4b
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1293
    .line 1294
    .line 1295
    new-instance v4, Liw/y;

    .line 1296
    .line 1297
    invoke-direct/range {v4 .. v9}, Liw/y;-><init>(IILandroid/app/PendingIntent;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1298
    .line 1299
    .line 1300
    return-object v4

    .line 1301
    :pswitch_24
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1302
    .line 1303
    .line 1304
    move-result v0

    .line 1305
    const/4 v2, 0x0

    .line 1306
    const/4 v3, 0x0

    .line 1307
    move v5, v2

    .line 1308
    move v8, v5

    .line 1309
    move v9, v8

    .line 1310
    move-object v6, v3

    .line 1311
    move-object v7, v6

    .line 1312
    :goto_14
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1313
    .line 1314
    .line 1315
    move-result v2

    .line 1316
    if-ge v2, v0, :cond_51

    .line 1317
    .line 1318
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1319
    .line 1320
    .line 1321
    move-result v2

    .line 1322
    int-to-char v3, v2

    .line 1323
    const/4 v4, 0x1

    .line 1324
    if-eq v3, v4, :cond_50

    .line 1325
    .line 1326
    const/4 v4, 0x2

    .line 1327
    if-eq v3, v4, :cond_4f

    .line 1328
    .line 1329
    const/4 v4, 0x3

    .line 1330
    if-eq v3, v4, :cond_4e

    .line 1331
    .line 1332
    const/4 v4, 0x4

    .line 1333
    if-eq v3, v4, :cond_4d

    .line 1334
    .line 1335
    const/4 v4, 0x5

    .line 1336
    if-eq v3, v4, :cond_4c

    .line 1337
    .line 1338
    invoke-static {v1, v2}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1339
    .line 1340
    .line 1341
    goto :goto_14

    .line 1342
    :cond_4c
    invoke-static {v1, v2}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 1343
    .line 1344
    .line 1345
    move-result v9

    .line 1346
    goto :goto_14

    .line 1347
    :cond_4d
    invoke-static {v1, v2}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 1348
    .line 1349
    .line 1350
    move-result v8

    .line 1351
    goto :goto_14

    .line 1352
    :cond_4e
    sget-object v3, Liw/y;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1353
    .line 1354
    invoke-static {v1, v2, v3}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1355
    .line 1356
    .line 1357
    move-result-object v2

    .line 1358
    move-object v7, v2

    .line 1359
    check-cast v7, Liw/y;

    .line 1360
    .line 1361
    goto :goto_14

    .line 1362
    :cond_4f
    invoke-static {v1, v2}, Liw/z0;->u(Landroid/os/Parcel;I)Landroid/os/IBinder;

    .line 1363
    .line 1364
    .line 1365
    move-result-object v6

    .line 1366
    goto :goto_14

    .line 1367
    :cond_50
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1368
    .line 1369
    .line 1370
    move-result v5

    .line 1371
    goto :goto_14

    .line 1372
    :cond_51
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1373
    .line 1374
    .line 1375
    new-instance v4, Liw/h4;

    .line 1376
    .line 1377
    invoke-direct/range {v4 .. v9}, Liw/h4;-><init>(ILandroid/os/IBinder;Liw/y;ZZ)V

    .line 1378
    .line 1379
    .line 1380
    return-object v4

    .line 1381
    :pswitch_25
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1382
    .line 1383
    .line 1384
    move-result v0

    .line 1385
    const/4 v2, 0x0

    .line 1386
    const/4 v3, 0x0

    .line 1387
    move v4, v3

    .line 1388
    move v5, v4

    .line 1389
    move-object v3, v2

    .line 1390
    :goto_15
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1391
    .line 1392
    .line 1393
    move-result v6

    .line 1394
    if-ge v6, v0, :cond_56

    .line 1395
    .line 1396
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1397
    .line 1398
    .line 1399
    move-result v6

    .line 1400
    int-to-char v7, v6

    .line 1401
    const/4 v8, 0x1

    .line 1402
    if-eq v7, v8, :cond_55

    .line 1403
    .line 1404
    const/4 v8, 0x2

    .line 1405
    if-eq v7, v8, :cond_54

    .line 1406
    .line 1407
    const/4 v8, 0x3

    .line 1408
    if-eq v7, v8, :cond_53

    .line 1409
    .line 1410
    const/4 v8, 0x4

    .line 1411
    if-eq v7, v8, :cond_52

    .line 1412
    .line 1413
    invoke-static {v1, v6}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1414
    .line 1415
    .line 1416
    goto :goto_15

    .line 1417
    :cond_52
    sget-object v3, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1418
    .line 1419
    invoke-static {v1, v6, v3}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1420
    .line 1421
    .line 1422
    move-result-object v3

    .line 1423
    check-cast v3, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 1424
    .line 1425
    goto :goto_15

    .line 1426
    :cond_53
    invoke-static {v1, v6}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1427
    .line 1428
    .line 1429
    move-result v5

    .line 1430
    goto :goto_15

    .line 1431
    :cond_54
    sget-object v2, Landroid/accounts/Account;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1432
    .line 1433
    invoke-static {v1, v6, v2}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1434
    .line 1435
    .line 1436
    move-result-object v2

    .line 1437
    check-cast v2, Landroid/accounts/Account;

    .line 1438
    .line 1439
    goto :goto_15

    .line 1440
    :cond_55
    invoke-static {v1, v6}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1441
    .line 1442
    .line 1443
    move-result v4

    .line 1444
    goto :goto_15

    .line 1445
    :cond_56
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1446
    .line 1447
    .line 1448
    new-instance v0, Liw/f4;

    .line 1449
    .line 1450
    invoke-direct {v0, v4, v2, v5, v3}, Liw/f4;-><init>(ILandroid/accounts/Account;ILcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)V

    .line 1451
    .line 1452
    .line 1453
    return-object v0

    .line 1454
    :pswitch_26
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1455
    .line 1456
    .line 1457
    move-result v0

    .line 1458
    const/4 v2, -0x1

    .line 1459
    const/4 v3, 0x0

    .line 1460
    const/4 v4, 0x0

    .line 1461
    const-wide/16 v5, 0x0

    .line 1462
    .line 1463
    move/from16 v18, v2

    .line 1464
    .line 1465
    move v8, v3

    .line 1466
    move v9, v8

    .line 1467
    move v10, v9

    .line 1468
    move/from16 v17, v10

    .line 1469
    .line 1470
    move-object v15, v4

    .line 1471
    move-object/from16 v16, v15

    .line 1472
    .line 1473
    move-wide v11, v5

    .line 1474
    move-wide v13, v11

    .line 1475
    :goto_16
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1476
    .line 1477
    .line 1478
    move-result v2

    .line 1479
    if-ge v2, v0, :cond_57

    .line 1480
    .line 1481
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1482
    .line 1483
    .line 1484
    move-result v2

    .line 1485
    int-to-char v3, v2

    .line 1486
    packed-switch v3, :pswitch_data_3

    .line 1487
    .line 1488
    .line 1489
    invoke-static {v1, v2}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1490
    .line 1491
    .line 1492
    goto :goto_16

    .line 1493
    :pswitch_27
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1494
    .line 1495
    .line 1496
    move-result v2

    .line 1497
    move/from16 v18, v2

    .line 1498
    .line 1499
    goto :goto_16

    .line 1500
    :pswitch_28
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1501
    .line 1502
    .line 1503
    move-result v2

    .line 1504
    move/from16 v17, v2

    .line 1505
    .line 1506
    goto :goto_16

    .line 1507
    :pswitch_29
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1508
    .line 1509
    .line 1510
    move-result-object v2

    .line 1511
    move-object/from16 v16, v2

    .line 1512
    .line 1513
    goto :goto_16

    .line 1514
    :pswitch_2a
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1515
    .line 1516
    .line 1517
    move-result-object v2

    .line 1518
    move-object v15, v2

    .line 1519
    goto :goto_16

    .line 1520
    :pswitch_2b
    invoke-static {v1, v2}, Liw/z0;->w(Landroid/os/Parcel;I)J

    .line 1521
    .line 1522
    .line 1523
    move-result-wide v2

    .line 1524
    move-wide v13, v2

    .line 1525
    goto :goto_16

    .line 1526
    :pswitch_2c
    invoke-static {v1, v2}, Liw/z0;->w(Landroid/os/Parcel;I)J

    .line 1527
    .line 1528
    .line 1529
    move-result-wide v2

    .line 1530
    move-wide v11, v2

    .line 1531
    goto :goto_16

    .line 1532
    :pswitch_2d
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1533
    .line 1534
    .line 1535
    move-result v2

    .line 1536
    move v10, v2

    .line 1537
    goto :goto_16

    .line 1538
    :pswitch_2e
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1539
    .line 1540
    .line 1541
    move-result v2

    .line 1542
    move v9, v2

    .line 1543
    goto :goto_16

    .line 1544
    :pswitch_2f
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1545
    .line 1546
    .line 1547
    move-result v2

    .line 1548
    move v8, v2

    .line 1549
    goto :goto_16

    .line 1550
    :cond_57
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1551
    .line 1552
    .line 1553
    new-instance v7, Liw/h1;

    .line 1554
    .line 1555
    invoke-direct/range {v7 .. v18}, Liw/h1;-><init>(IIIJJLjava/lang/String;Ljava/lang/String;II)V

    .line 1556
    .line 1557
    .line 1558
    return-object v7

    .line 1559
    :pswitch_30
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1560
    .line 1561
    .line 1562
    move-result v0

    .line 1563
    const/4 v2, 0x0

    .line 1564
    const/4 v3, 0x0

    .line 1565
    move v4, v3

    .line 1566
    move-object v3, v2

    .line 1567
    :goto_17
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1568
    .line 1569
    .line 1570
    move-result v5

    .line 1571
    if-ge v5, v0, :cond_5b

    .line 1572
    .line 1573
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1574
    .line 1575
    .line 1576
    move-result v5

    .line 1577
    int-to-char v6, v5

    .line 1578
    const/4 v7, 0x1

    .line 1579
    if-eq v6, v7, :cond_5a

    .line 1580
    .line 1581
    const/4 v7, 0x2

    .line 1582
    if-eq v6, v7, :cond_59

    .line 1583
    .line 1584
    const/4 v7, 0x3

    .line 1585
    if-eq v6, v7, :cond_58

    .line 1586
    .line 1587
    invoke-static {v1, v5}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1588
    .line 1589
    .line 1590
    goto :goto_17

    .line 1591
    :cond_58
    sget-object v3, Liw/h4;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1592
    .line 1593
    invoke-static {v1, v5, v3}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1594
    .line 1595
    .line 1596
    move-result-object v3

    .line 1597
    check-cast v3, Liw/h4;

    .line 1598
    .line 1599
    goto :goto_17

    .line 1600
    :cond_59
    sget-object v2, Liw/y;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1601
    .line 1602
    invoke-static {v1, v5, v2}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1603
    .line 1604
    .line 1605
    move-result-object v2

    .line 1606
    check-cast v2, Liw/y;

    .line 1607
    .line 1608
    goto :goto_17

    .line 1609
    :cond_5a
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1610
    .line 1611
    .line 1612
    move-result v4

    .line 1613
    goto :goto_17

    .line 1614
    :cond_5b
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1615
    .line 1616
    .line 1617
    new-instance v0, Liw/x3;

    .line 1618
    .line 1619
    invoke-direct {v0, v4, v2, v3}, Liw/x3;-><init>(ILiw/y;Liw/h4;)V

    .line 1620
    .line 1621
    .line 1622
    return-object v0

    .line 1623
    :pswitch_31
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1624
    .line 1625
    .line 1626
    move-result v0

    .line 1627
    const/4 v2, 0x0

    .line 1628
    move-object v3, v2

    .line 1629
    :goto_18
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1630
    .line 1631
    .line 1632
    move-result v4

    .line 1633
    if-ge v4, v0, :cond_5e

    .line 1634
    .line 1635
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1636
    .line 1637
    .line 1638
    move-result v4

    .line 1639
    int-to-char v5, v4

    .line 1640
    const/4 v6, 0x1

    .line 1641
    if-eq v5, v6, :cond_5d

    .line 1642
    .line 1643
    const/4 v6, 0x2

    .line 1644
    if-eq v5, v6, :cond_5c

    .line 1645
    .line 1646
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1647
    .line 1648
    .line 1649
    goto :goto_18

    .line 1650
    :cond_5c
    invoke-static {v1, v4}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1651
    .line 1652
    .line 1653
    move-result-object v3

    .line 1654
    goto :goto_18

    .line 1655
    :cond_5d
    invoke-static {v1, v4}, Liw/z0;->l(Landroid/os/Parcel;I)Ljava/util/ArrayList;

    .line 1656
    .line 1657
    .line 1658
    move-result-object v2

    .line 1659
    goto :goto_18

    .line 1660
    :cond_5e
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1661
    .line 1662
    .line 1663
    new-instance v0, Liw/s3;

    .line 1664
    .line 1665
    invoke-direct {v0, v3, v2}, Liw/s3;-><init>(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 1666
    .line 1667
    .line 1668
    return-object v0

    .line 1669
    :pswitch_32
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1670
    .line 1671
    .line 1672
    move-result v0

    .line 1673
    const/4 v2, 0x0

    .line 1674
    const/4 v3, 0x0

    .line 1675
    move-object v6, v2

    .line 1676
    move-object v7, v6

    .line 1677
    move-object v9, v7

    .line 1678
    move v5, v3

    .line 1679
    move v8, v5

    .line 1680
    :goto_19
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1681
    .line 1682
    .line 1683
    move-result v3

    .line 1684
    if-ge v3, v0, :cond_65

    .line 1685
    .line 1686
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1687
    .line 1688
    .line 1689
    move-result v3

    .line 1690
    int-to-char v4, v3

    .line 1691
    const/4 v10, 0x1

    .line 1692
    if-eq v4, v10, :cond_63

    .line 1693
    .line 1694
    const/4 v10, 0x2

    .line 1695
    if-eq v4, v10, :cond_62

    .line 1696
    .line 1697
    const/4 v10, 0x3

    .line 1698
    if-eq v4, v10, :cond_61

    .line 1699
    .line 1700
    const/4 v10, 0x4

    .line 1701
    if-eq v4, v10, :cond_60

    .line 1702
    .line 1703
    const/16 v10, 0x3e8

    .line 1704
    .line 1705
    if-eq v4, v10, :cond_5f

    .line 1706
    .line 1707
    invoke-static {v1, v3}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1708
    .line 1709
    .line 1710
    goto :goto_19

    .line 1711
    :cond_5f
    invoke-static {v1, v3}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1712
    .line 1713
    .line 1714
    move-result v5

    .line 1715
    goto :goto_19

    .line 1716
    :cond_60
    invoke-static {v1, v3}, Liw/z0;->h(Landroid/os/Parcel;I)Landroid/os/Bundle;

    .line 1717
    .line 1718
    .line 1719
    move-result-object v9

    .line 1720
    goto :goto_19

    .line 1721
    :cond_61
    invoke-static {v1, v3}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1722
    .line 1723
    .line 1724
    move-result v8

    .line 1725
    goto :goto_19

    .line 1726
    :cond_62
    sget-object v4, Landroid/database/CursorWindow;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1727
    .line 1728
    invoke-static {v1, v3, v4}, Liw/z0;->m(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    .line 1729
    .line 1730
    .line 1731
    move-result-object v3

    .line 1732
    move-object v7, v3

    .line 1733
    check-cast v7, [Landroid/database/CursorWindow;

    .line 1734
    .line 1735
    goto :goto_19

    .line 1736
    :cond_63
    invoke-static {v1, v3}, Liw/z0;->x(Landroid/os/Parcel;I)I

    .line 1737
    .line 1738
    .line 1739
    move-result v3

    .line 1740
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1741
    .line 1742
    .line 1743
    move-result v4

    .line 1744
    if-nez v3, :cond_64

    .line 1745
    .line 1746
    move-object v6, v2

    .line 1747
    goto :goto_19

    .line 1748
    :cond_64
    invoke-virtual {v1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    .line 1749
    .line 1750
    .line 1751
    move-result-object v6

    .line 1752
    add-int/2addr v4, v3

    .line 1753
    invoke-virtual {v1, v4}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 1754
    .line 1755
    .line 1756
    goto :goto_19

    .line 1757
    :cond_65
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1758
    .line 1759
    .line 1760
    new-instance v4, Lcom/google/android/gms/common/data/DataHolder;

    .line 1761
    .line 1762
    invoke-direct/range {v4 .. v9}, Lcom/google/android/gms/common/data/DataHolder;-><init>(I[Ljava/lang/String;[Landroid/database/CursorWindow;ILandroid/os/Bundle;)V

    .line 1763
    .line 1764
    .line 1765
    invoke-virtual {v4}, Lcom/google/android/gms/common/data/DataHolder;->h()V

    .line 1766
    .line 1767
    .line 1768
    return-object v4

    .line 1769
    :pswitch_33
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1770
    .line 1771
    .line 1772
    move-result v0

    .line 1773
    const/4 v2, 0x0

    .line 1774
    const-wide/16 v3, 0x0

    .line 1775
    .line 1776
    const/4 v5, 0x0

    .line 1777
    move-object v8, v2

    .line 1778
    move-object v9, v8

    .line 1779
    move-object v10, v9

    .line 1780
    move-object v11, v10

    .line 1781
    move-object v12, v11

    .line 1782
    move-object v13, v12

    .line 1783
    move-object/from16 v16, v13

    .line 1784
    .line 1785
    move-object/from16 v17, v16

    .line 1786
    .line 1787
    move-object/from16 v18, v17

    .line 1788
    .line 1789
    move-object/from16 v19, v18

    .line 1790
    .line 1791
    move-wide v14, v3

    .line 1792
    move v7, v5

    .line 1793
    :goto_1a
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1794
    .line 1795
    .line 1796
    move-result v2

    .line 1797
    if-ge v2, v0, :cond_66

    .line 1798
    .line 1799
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1800
    .line 1801
    .line 1802
    move-result v2

    .line 1803
    int-to-char v3, v2

    .line 1804
    packed-switch v3, :pswitch_data_4

    .line 1805
    .line 1806
    .line 1807
    invoke-static {v1, v2}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1808
    .line 1809
    .line 1810
    goto :goto_1a

    .line 1811
    :pswitch_34
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1812
    .line 1813
    .line 1814
    move-result-object v2

    .line 1815
    move-object/from16 v19, v2

    .line 1816
    .line 1817
    goto :goto_1a

    .line 1818
    :pswitch_35
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1819
    .line 1820
    .line 1821
    move-result-object v2

    .line 1822
    move-object/from16 v18, v2

    .line 1823
    .line 1824
    goto :goto_1a

    .line 1825
    :pswitch_36
    sget-object v3, Lcom/google/android/gms/common/api/Scope;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1826
    .line 1827
    invoke-static {v1, v2, v3}, Liw/z0;->n(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 1828
    .line 1829
    .line 1830
    move-result-object v2

    .line 1831
    move-object/from16 v17, v2

    .line 1832
    .line 1833
    goto :goto_1a

    .line 1834
    :pswitch_37
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1835
    .line 1836
    .line 1837
    move-result-object v2

    .line 1838
    move-object/from16 v16, v2

    .line 1839
    .line 1840
    goto :goto_1a

    .line 1841
    :pswitch_38
    invoke-static {v1, v2}, Liw/z0;->w(Landroid/os/Parcel;I)J

    .line 1842
    .line 1843
    .line 1844
    move-result-wide v2

    .line 1845
    move-wide v14, v2

    .line 1846
    goto :goto_1a

    .line 1847
    :pswitch_39
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1848
    .line 1849
    .line 1850
    move-result-object v2

    .line 1851
    move-object v13, v2

    .line 1852
    goto :goto_1a

    .line 1853
    :pswitch_3a
    sget-object v3, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1854
    .line 1855
    invoke-static {v1, v2, v3}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1856
    .line 1857
    .line 1858
    move-result-object v2

    .line 1859
    check-cast v2, Landroid/net/Uri;

    .line 1860
    .line 1861
    move-object v12, v2

    .line 1862
    goto :goto_1a

    .line 1863
    :pswitch_3b
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1864
    .line 1865
    .line 1866
    move-result-object v2

    .line 1867
    move-object v11, v2

    .line 1868
    goto :goto_1a

    .line 1869
    :pswitch_3c
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1870
    .line 1871
    .line 1872
    move-result-object v2

    .line 1873
    move-object v10, v2

    .line 1874
    goto :goto_1a

    .line 1875
    :pswitch_3d
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1876
    .line 1877
    .line 1878
    move-result-object v2

    .line 1879
    move-object v9, v2

    .line 1880
    goto :goto_1a

    .line 1881
    :pswitch_3e
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1882
    .line 1883
    .line 1884
    move-result-object v2

    .line 1885
    move-object v8, v2

    .line 1886
    goto :goto_1a

    .line 1887
    :pswitch_3f
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1888
    .line 1889
    .line 1890
    move-result v2

    .line 1891
    move v7, v2

    .line 1892
    goto :goto_1a

    .line 1893
    :cond_66
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1894
    .line 1895
    .line 1896
    new-instance v6, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 1897
    .line 1898
    invoke-direct/range {v6 .. v19}, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;JLjava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;)V

    .line 1899
    .line 1900
    .line 1901
    return-object v6

    .line 1902
    :pswitch_40
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1903
    .line 1904
    .line 1905
    move-result v0

    .line 1906
    const/4 v2, 0x0

    .line 1907
    const/4 v3, 0x0

    .line 1908
    move v4, v3

    .line 1909
    :goto_1b
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1910
    .line 1911
    .line 1912
    move-result v5

    .line 1913
    if-ge v5, v0, :cond_6a

    .line 1914
    .line 1915
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1916
    .line 1917
    .line 1918
    move-result v5

    .line 1919
    int-to-char v6, v5

    .line 1920
    const/4 v7, 0x1

    .line 1921
    if-eq v6, v7, :cond_69

    .line 1922
    .line 1923
    const/4 v7, 0x2

    .line 1924
    if-eq v6, v7, :cond_68

    .line 1925
    .line 1926
    const/4 v7, 0x3

    .line 1927
    if-eq v6, v7, :cond_67

    .line 1928
    .line 1929
    invoke-static {v1, v5}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1930
    .line 1931
    .line 1932
    goto :goto_1b

    .line 1933
    :cond_67
    sget-object v2, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1934
    .line 1935
    invoke-static {v1, v5, v2}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1936
    .line 1937
    .line 1938
    move-result-object v2

    .line 1939
    check-cast v2, Landroid/content/Intent;

    .line 1940
    .line 1941
    goto :goto_1b

    .line 1942
    :cond_68
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1943
    .line 1944
    .line 1945
    move-result v4

    .line 1946
    goto :goto_1b

    .line 1947
    :cond_69
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1948
    .line 1949
    .line 1950
    move-result v3

    .line 1951
    goto :goto_1b

    .line 1952
    :cond_6a
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1953
    .line 1954
    .line 1955
    new-instance v0, Liw/r2;

    .line 1956
    .line 1957
    invoke-direct {v0, v3, v4, v2}, Liw/r2;-><init>(IILandroid/content/Intent;)V

    .line 1958
    .line 1959
    .line 1960
    return-object v0

    .line 1961
    :pswitch_41
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1962
    .line 1963
    .line 1964
    move-result v0

    .line 1965
    const/4 v2, 0x0

    .line 1966
    const/4 v3, 0x0

    .line 1967
    :goto_1c
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1968
    .line 1969
    .line 1970
    move-result v4

    .line 1971
    if-ge v4, v0, :cond_6d

    .line 1972
    .line 1973
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1974
    .line 1975
    .line 1976
    move-result v4

    .line 1977
    int-to-char v5, v4

    .line 1978
    const/4 v6, 0x1

    .line 1979
    if-eq v5, v6, :cond_6c

    .line 1980
    .line 1981
    const/4 v6, 0x2

    .line 1982
    if-eq v5, v6, :cond_6b

    .line 1983
    .line 1984
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1985
    .line 1986
    .line 1987
    goto :goto_1c

    .line 1988
    :cond_6b
    sget-object v2, Liw/h1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1989
    .line 1990
    invoke-static {v1, v4, v2}, Liw/z0;->n(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 1991
    .line 1992
    .line 1993
    move-result-object v2

    .line 1994
    goto :goto_1c

    .line 1995
    :cond_6c
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1996
    .line 1997
    .line 1998
    move-result v3

    .line 1999
    goto :goto_1c

    .line 2000
    :cond_6d
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 2001
    .line 2002
    .line 2003
    new-instance v0, Liw/e2;

    .line 2004
    .line 2005
    invoke-direct {v0, v3, v2}, Liw/e2;-><init>(ILjava/util/List;)V

    .line 2006
    .line 2007
    .line 2008
    return-object v0

    .line 2009
    :pswitch_42
    new-instance v0, Landroidx/versionedparcelable/ParcelImpl;

    .line 2010
    .line 2011
    invoke-direct {v0, v1}, Landroidx/versionedparcelable/ParcelImpl;-><init>(Landroid/os/Parcel;)V

    .line 2012
    .line 2013
    .line 2014
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x1
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x1
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
    .end packed-switch
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 1
    iget p0, p0, Liw/o1;->a:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-array p0, p1, [Liw/g7;

    .line 7
    .line 8
    return-object p0

    .line 9
    :pswitch_0
    new-array p0, p1, [Liw/d7;

    .line 10
    .line 11
    return-object p0

    .line 12
    :pswitch_1
    new-array p0, p1, [Liw/h;

    .line 13
    .line 14
    return-object p0

    .line 15
    :pswitch_2
    new-array p0, p1, [Lcom/google/android/gms/common/api/Status;

    .line 16
    .line 17
    return-object p0

    .line 18
    :pswitch_3
    new-array p0, p1, [Lcom/google/android/gms/wearable/internal/DataItemAssetParcelable;

    .line 19
    .line 20
    return-object p0

    .line 21
    :pswitch_4
    new-array p0, p1, [Lcom/google/android/gms/wearable/Asset;

    .line 22
    .line 23
    return-object p0

    .line 24
    :pswitch_5
    new-array p0, p1, [Lcom/google/android/gms/common/api/Scope;

    .line 25
    .line 26
    return-object p0

    .line 27
    :pswitch_6
    new-array p0, p1, [Liw/d6;

    .line 28
    .line 29
    return-object p0

    .line 30
    :pswitch_7
    new-array p0, p1, [Liw/c6;

    .line 31
    .line 32
    return-object p0

    .line 33
    :pswitch_8
    new-array p0, p1, [Liw/b6;

    .line 34
    .line 35
    return-object p0

    .line 36
    :pswitch_9
    new-array p0, p1, [Liw/y5;

    .line 37
    .line 38
    return-object p0

    .line 39
    :pswitch_a
    new-array p0, p1, [Liw/x5;

    .line 40
    .line 41
    return-object p0

    .line 42
    :pswitch_b
    new-array p0, p1, [Liw/s5;

    .line 43
    .line 44
    return-object p0

    .line 45
    :pswitch_c
    new-array p0, p1, [Liw/h5;

    .line 46
    .line 47
    return-object p0

    .line 48
    :pswitch_d
    new-array p0, p1, [Lcom/google/android/gms/wearable/AppTheme;

    .line 49
    .line 50
    return-object p0

    .line 51
    :pswitch_e
    new-array p0, p1, [Liw/j5;

    .line 52
    .line 53
    return-object p0

    .line 54
    :pswitch_f
    new-array p0, p1, [Liw/l0;

    .line 55
    .line 56
    return-object p0

    .line 57
    :pswitch_10
    new-array p0, p1, [Liw/e5;

    .line 58
    .line 59
    return-object p0

    .line 60
    :pswitch_11
    new-array p0, p1, [Liw/v1;

    .line 61
    .line 62
    return-object p0

    .line 63
    :pswitch_12
    new-array p0, p1, [Liw/y;

    .line 64
    .line 65
    return-object p0

    .line 66
    :pswitch_13
    new-array p0, p1, [Liw/h4;

    .line 67
    .line 68
    return-object p0

    .line 69
    :pswitch_14
    new-array p0, p1, [Liw/f4;

    .line 70
    .line 71
    return-object p0

    .line 72
    :pswitch_15
    new-array p0, p1, [Liw/h1;

    .line 73
    .line 74
    return-object p0

    .line 75
    :pswitch_16
    new-array p0, p1, [Liw/x3;

    .line 76
    .line 77
    return-object p0

    .line 78
    :pswitch_17
    new-array p0, p1, [Liw/s3;

    .line 79
    .line 80
    return-object p0

    .line 81
    :pswitch_18
    new-array p0, p1, [Lcom/google/android/gms/common/data/DataHolder;

    .line 82
    .line 83
    return-object p0

    .line 84
    :pswitch_19
    new-array p0, p1, [Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 85
    .line 86
    return-object p0

    .line 87
    :pswitch_1a
    new-array p0, p1, [Liw/r2;

    .line 88
    .line 89
    return-object p0

    .line 90
    :pswitch_1b
    new-array p0, p1, [Liw/e2;

    .line 91
    .line 92
    return-object p0

    .line 93
    :pswitch_1c
    new-array p0, p1, [Landroidx/versionedparcelable/ParcelImpl;

    .line 94
    .line 95
    return-object p0

    .line 96
    nop

    .line 97
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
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
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
