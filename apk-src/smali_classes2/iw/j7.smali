.class public final Liw/j7;
.super Ljava/lang/Object;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Liw/j7;->a:I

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
    .locals 26

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget v0, v0, Liw/j7;->a:I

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
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 16
    .line 17
    .line 18
    move-result v3

    .line 19
    if-ge v3, v0, :cond_1

    .line 20
    .line 21
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 22
    .line 23
    .line 24
    move-result v3

    .line 25
    int-to-char v4, v3

    .line 26
    const/4 v5, 0x1

    .line 27
    if-eq v4, v5, :cond_0

    .line 28
    .line 29
    invoke-static {v1, v3}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    sget-object v2, Liw/na;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 34
    .line 35
    invoke-static {v1, v3, v2}, Liw/z0;->n(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 36
    .line 37
    .line 38
    move-result-object v2

    .line 39
    goto :goto_0

    .line 40
    :cond_1
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 41
    .line 42
    .line 43
    new-instance v0, Liw/f9;

    .line 44
    .line 45
    invoke-direct {v0, v2}, Liw/f9;-><init>(Ljava/util/ArrayList;)V

    .line 46
    .line 47
    .line 48
    return-object v0

    .line 49
    :pswitch_0
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    const/4 v2, 0x0

    .line 54
    const/4 v3, 0x0

    .line 55
    move-object v4, v3

    .line 56
    move v3, v2

    .line 57
    :goto_1
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 58
    .line 59
    .line 60
    move-result v5

    .line 61
    if-ge v5, v0, :cond_5

    .line 62
    .line 63
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 64
    .line 65
    .line 66
    move-result v5

    .line 67
    int-to-char v6, v5

    .line 68
    const/4 v7, 0x1

    .line 69
    if-eq v6, v7, :cond_4

    .line 70
    .line 71
    const/4 v7, 0x2

    .line 72
    if-eq v6, v7, :cond_3

    .line 73
    .line 74
    const/4 v7, 0x3

    .line 75
    if-eq v6, v7, :cond_2

    .line 76
    .line 77
    invoke-static {v1, v5}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 78
    .line 79
    .line 80
    goto :goto_1

    .line 81
    :cond_2
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 82
    .line 83
    .line 84
    move-result v3

    .line 85
    goto :goto_1

    .line 86
    :cond_3
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 87
    .line 88
    .line 89
    move-result v2

    .line 90
    goto :goto_1

    .line 91
    :cond_4
    invoke-static {v1, v5}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object v4

    .line 95
    goto :goto_1

    .line 96
    :cond_5
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 97
    .line 98
    .line 99
    new-instance v0, Liw/sa;

    .line 100
    .line 101
    invoke-direct {v0, v2, v3, v4}, Liw/sa;-><init>(IILjava/lang/String;)V

    .line 102
    .line 103
    .line 104
    return-object v0

    .line 105
    :pswitch_1
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 106
    .line 107
    .line 108
    move-result v0

    .line 109
    const/4 v2, 0x0

    .line 110
    const/4 v3, 0x0

    .line 111
    :goto_2
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 112
    .line 113
    .line 114
    move-result v4

    .line 115
    if-ge v4, v0, :cond_8

    .line 116
    .line 117
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 118
    .line 119
    .line 120
    move-result v4

    .line 121
    int-to-char v5, v4

    .line 122
    const/4 v6, 0x1

    .line 123
    if-eq v5, v6, :cond_7

    .line 124
    .line 125
    const/4 v6, 0x2

    .line 126
    if-eq v5, v6, :cond_6

    .line 127
    .line 128
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 129
    .line 130
    .line 131
    goto :goto_2

    .line 132
    :cond_6
    sget-object v2, Lcom/google/android/gms/wearable/Term;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 133
    .line 134
    invoke-static {v1, v4, v2}, Liw/z0;->n(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 135
    .line 136
    .line 137
    move-result-object v2

    .line 138
    goto :goto_2

    .line 139
    :cond_7
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 140
    .line 141
    .line 142
    move-result v3

    .line 143
    goto :goto_2

    .line 144
    :cond_8
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 145
    .line 146
    .line 147
    new-instance v0, Liw/i9;

    .line 148
    .line 149
    invoke-direct {v0, v3, v2}, Liw/i9;-><init>(ILjava/util/ArrayList;)V

    .line 150
    .line 151
    .line 152
    return-object v0

    .line 153
    :pswitch_2
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 154
    .line 155
    .line 156
    move-result v0

    .line 157
    const/4 v2, 0x0

    .line 158
    move v3, v2

    .line 159
    :goto_3
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 160
    .line 161
    .line 162
    move-result v4

    .line 163
    if-ge v4, v0, :cond_b

    .line 164
    .line 165
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 166
    .line 167
    .line 168
    move-result v4

    .line 169
    int-to-char v5, v4

    .line 170
    const/4 v6, 0x1

    .line 171
    if-eq v5, v6, :cond_a

    .line 172
    .line 173
    const/4 v6, 0x2

    .line 174
    if-eq v5, v6, :cond_9

    .line 175
    .line 176
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 177
    .line 178
    .line 179
    goto :goto_3

    .line 180
    :cond_9
    invoke-static {v1, v4}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 181
    .line 182
    .line 183
    move-result v3

    .line 184
    goto :goto_3

    .line 185
    :cond_a
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 186
    .line 187
    .line 188
    move-result v2

    .line 189
    goto :goto_3

    .line 190
    :cond_b
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 191
    .line 192
    .line 193
    new-instance v0, Liw/h9;

    .line 194
    .line 195
    invoke-direct {v0, v2, v3}, Liw/h9;-><init>(IZ)V

    .line 196
    .line 197
    .line 198
    return-object v0

    .line 199
    :pswitch_3
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 200
    .line 201
    .line 202
    move-result v0

    .line 203
    const/4 v2, 0x0

    .line 204
    const/4 v3, 0x0

    .line 205
    move v4, v3

    .line 206
    :goto_4
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 207
    .line 208
    .line 209
    move-result v5

    .line 210
    if-ge v5, v0, :cond_f

    .line 211
    .line 212
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 213
    .line 214
    .line 215
    move-result v5

    .line 216
    int-to-char v6, v5

    .line 217
    const/4 v7, 0x1

    .line 218
    if-eq v6, v7, :cond_e

    .line 219
    .line 220
    const/4 v7, 0x2

    .line 221
    if-eq v6, v7, :cond_d

    .line 222
    .line 223
    const/4 v7, 0x3

    .line 224
    if-eq v6, v7, :cond_c

    .line 225
    .line 226
    invoke-static {v1, v5}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 227
    .line 228
    .line 229
    goto :goto_4

    .line 230
    :cond_c
    invoke-static {v1, v5}, Liw/z0;->i(Landroid/os/Parcel;I)[B

    .line 231
    .line 232
    .line 233
    move-result-object v2

    .line 234
    goto :goto_4

    .line 235
    :cond_d
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 236
    .line 237
    .line 238
    move-result v4

    .line 239
    goto :goto_4

    .line 240
    :cond_e
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 241
    .line 242
    .line 243
    move-result v3

    .line 244
    goto :goto_4

    .line 245
    :cond_f
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 246
    .line 247
    .line 248
    new-instance v0, Liw/g9;

    .line 249
    .line 250
    invoke-direct {v0, v3, v4, v2}, Liw/g9;-><init>(II[B)V

    .line 251
    .line 252
    .line 253
    return-object v0

    .line 254
    :pswitch_4
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 255
    .line 256
    .line 257
    move-result v0

    .line 258
    const/4 v2, 0x0

    .line 259
    const/4 v3, 0x0

    .line 260
    :goto_5
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 261
    .line 262
    .line 263
    move-result v4

    .line 264
    if-ge v4, v0, :cond_12

    .line 265
    .line 266
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 267
    .line 268
    .line 269
    move-result v4

    .line 270
    int-to-char v5, v4

    .line 271
    const/4 v6, 0x2

    .line 272
    if-eq v5, v6, :cond_11

    .line 273
    .line 274
    const/4 v6, 0x3

    .line 275
    if-eq v5, v6, :cond_10

    .line 276
    .line 277
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 278
    .line 279
    .line 280
    goto :goto_5

    .line 281
    :cond_10
    invoke-static {v1, v4}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 282
    .line 283
    .line 284
    move-result-object v2

    .line 285
    goto :goto_5

    .line 286
    :cond_11
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 287
    .line 288
    .line 289
    move-result v3

    .line 290
    goto :goto_5

    .line 291
    :cond_12
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 292
    .line 293
    .line 294
    new-instance v0, Liw/d9;

    .line 295
    .line 296
    invoke-direct {v0, v3, v2}, Liw/d9;-><init>(ILjava/lang/String;)V

    .line 297
    .line 298
    .line 299
    return-object v0

    .line 300
    :pswitch_5
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 301
    .line 302
    .line 303
    move-result v0

    .line 304
    const/4 v2, 0x0

    .line 305
    const/4 v3, 0x0

    .line 306
    :goto_6
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 307
    .line 308
    .line 309
    move-result v4

    .line 310
    if-ge v4, v0, :cond_15

    .line 311
    .line 312
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 313
    .line 314
    .line 315
    move-result v4

    .line 316
    int-to-char v5, v4

    .line 317
    const/4 v6, 0x2

    .line 318
    if-eq v5, v6, :cond_14

    .line 319
    .line 320
    const/4 v6, 0x3

    .line 321
    if-eq v5, v6, :cond_13

    .line 322
    .line 323
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 324
    .line 325
    .line 326
    goto :goto_6

    .line 327
    :cond_13
    sget-object v2, Liw/u9;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 328
    .line 329
    invoke-static {v1, v4, v2}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 330
    .line 331
    .line 332
    move-result-object v2

    .line 333
    check-cast v2, Liw/u9;

    .line 334
    .line 335
    goto :goto_6

    .line 336
    :cond_14
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 337
    .line 338
    .line 339
    move-result v3

    .line 340
    goto :goto_6

    .line 341
    :cond_15
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 342
    .line 343
    .line 344
    new-instance v0, Liw/c9;

    .line 345
    .line 346
    invoke-direct {v0, v3, v2}, Liw/c9;-><init>(ILiw/u9;)V

    .line 347
    .line 348
    .line 349
    return-object v0

    .line 350
    :pswitch_6
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 351
    .line 352
    .line 353
    move-result v0

    .line 354
    const/4 v2, 0x0

    .line 355
    const/4 v3, 0x0

    .line 356
    move v4, v3

    .line 357
    move-object v3, v2

    .line 358
    :goto_7
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 359
    .line 360
    .line 361
    move-result v5

    .line 362
    if-ge v5, v0, :cond_19

    .line 363
    .line 364
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 365
    .line 366
    .line 367
    move-result v5

    .line 368
    int-to-char v6, v5

    .line 369
    const/4 v7, 0x1

    .line 370
    if-eq v6, v7, :cond_18

    .line 371
    .line 372
    const/4 v7, 0x2

    .line 373
    if-eq v6, v7, :cond_17

    .line 374
    .line 375
    const/4 v7, 0x3

    .line 376
    if-eq v6, v7, :cond_16

    .line 377
    .line 378
    invoke-static {v1, v5}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 379
    .line 380
    .line 381
    goto :goto_7

    .line 382
    :cond_16
    invoke-static {v1, v5}, Liw/z0;->l(Landroid/os/Parcel;I)Ljava/util/ArrayList;

    .line 383
    .line 384
    .line 385
    move-result-object v3

    .line 386
    goto :goto_7

    .line 387
    :cond_17
    invoke-static {v1, v5}, Liw/z0;->l(Landroid/os/Parcel;I)Ljava/util/ArrayList;

    .line 388
    .line 389
    .line 390
    move-result-object v2

    .line 391
    goto :goto_7

    .line 392
    :cond_18
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 393
    .line 394
    .line 395
    move-result v4

    .line 396
    goto :goto_7

    .line 397
    :cond_19
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 398
    .line 399
    .line 400
    new-instance v0, Liw/b9;

    .line 401
    .line 402
    invoke-direct {v0, v4, v2, v3}, Liw/b9;-><init>(ILjava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 403
    .line 404
    .line 405
    return-object v0

    .line 406
    :pswitch_7
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 407
    .line 408
    .line 409
    move-result v0

    .line 410
    :goto_8
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 411
    .line 412
    .line 413
    move-result v2

    .line 414
    if-ge v2, v0, :cond_1a

    .line 415
    .line 416
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 417
    .line 418
    .line 419
    move-result v2

    .line 420
    invoke-static {v1, v2}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 421
    .line 422
    .line 423
    goto :goto_8

    .line 424
    :cond_1a
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 425
    .line 426
    .line 427
    new-instance v0, Liw/y8;

    .line 428
    .line 429
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 430
    .line 431
    .line 432
    return-object v0

    .line 433
    :pswitch_8
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 434
    .line 435
    .line 436
    move-result v0

    .line 437
    const/4 v2, 0x0

    .line 438
    const/4 v3, 0x0

    .line 439
    :goto_9
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 440
    .line 441
    .line 442
    move-result v4

    .line 443
    if-ge v4, v0, :cond_1d

    .line 444
    .line 445
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 446
    .line 447
    .line 448
    move-result v4

    .line 449
    int-to-char v5, v4

    .line 450
    const/4 v6, 0x2

    .line 451
    if-eq v5, v6, :cond_1c

    .line 452
    .line 453
    const/4 v6, 0x3

    .line 454
    if-eq v5, v6, :cond_1b

    .line 455
    .line 456
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 457
    .line 458
    .line 459
    goto :goto_9

    .line 460
    :cond_1b
    sget-object v2, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 461
    .line 462
    invoke-static {v1, v4, v2}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 463
    .line 464
    .line 465
    move-result-object v2

    .line 466
    check-cast v2, Landroid/os/ParcelFileDescriptor;

    .line 467
    .line 468
    goto :goto_9

    .line 469
    :cond_1c
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 470
    .line 471
    .line 472
    move-result v3

    .line 473
    goto :goto_9

    .line 474
    :cond_1d
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 475
    .line 476
    .line 477
    new-instance v0, Liw/x8;

    .line 478
    .line 479
    invoke-direct {v0, v3, v2}, Liw/x8;-><init>(ILandroid/os/ParcelFileDescriptor;)V

    .line 480
    .line 481
    .line 482
    return-object v0

    .line 483
    :pswitch_9
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 484
    .line 485
    .line 486
    move-result v0

    .line 487
    const/4 v2, 0x0

    .line 488
    const/4 v3, 0x0

    .line 489
    :goto_a
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 490
    .line 491
    .line 492
    move-result v4

    .line 493
    if-ge v4, v0, :cond_20

    .line 494
    .line 495
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 496
    .line 497
    .line 498
    move-result v4

    .line 499
    int-to-char v5, v4

    .line 500
    const/4 v6, 0x1

    .line 501
    if-eq v5, v6, :cond_1f

    .line 502
    .line 503
    const/4 v6, 0x2

    .line 504
    if-eq v5, v6, :cond_1e

    .line 505
    .line 506
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 507
    .line 508
    .line 509
    goto :goto_a

    .line 510
    :cond_1e
    sget-object v2, Liw/h7;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 511
    .line 512
    invoke-static {v1, v4, v2}, Liw/z0;->n(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 513
    .line 514
    .line 515
    move-result-object v2

    .line 516
    goto :goto_a

    .line 517
    :cond_1f
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 518
    .line 519
    .line 520
    move-result v3

    .line 521
    goto :goto_a

    .line 522
    :cond_20
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 523
    .line 524
    .line 525
    new-instance v0, Liw/v8;

    .line 526
    .line 527
    invoke-direct {v0, v3, v2}, Liw/v8;-><init>(ILjava/util/ArrayList;)V

    .line 528
    .line 529
    .line 530
    return-object v0

    .line 531
    :pswitch_a
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 532
    .line 533
    .line 534
    move-result v0

    .line 535
    const/4 v2, 0x0

    .line 536
    const/4 v3, 0x0

    .line 537
    :goto_b
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 538
    .line 539
    .line 540
    move-result v4

    .line 541
    if-ge v4, v0, :cond_23

    .line 542
    .line 543
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 544
    .line 545
    .line 546
    move-result v4

    .line 547
    int-to-char v5, v4

    .line 548
    const/4 v6, 0x1

    .line 549
    if-eq v5, v6, :cond_22

    .line 550
    .line 551
    const/4 v6, 0x2

    .line 552
    if-eq v5, v6, :cond_21

    .line 553
    .line 554
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 555
    .line 556
    .line 557
    goto :goto_b

    .line 558
    :cond_21
    sget-object v2, Liw/h7;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 559
    .line 560
    invoke-static {v1, v4, v2}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 561
    .line 562
    .line 563
    move-result-object v2

    .line 564
    check-cast v2, Liw/h7;

    .line 565
    .line 566
    goto :goto_b

    .line 567
    :cond_22
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 568
    .line 569
    .line 570
    move-result v3

    .line 571
    goto :goto_b

    .line 572
    :cond_23
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 573
    .line 574
    .line 575
    new-instance v0, Liw/s8;

    .line 576
    .line 577
    invoke-direct {v0, v3, v2}, Liw/s8;-><init>(ILiw/h7;)V

    .line 578
    .line 579
    .line 580
    return-object v0

    .line 581
    :pswitch_b
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 582
    .line 583
    .line 584
    move-result v0

    .line 585
    const/4 v2, 0x0

    .line 586
    const/4 v3, 0x0

    .line 587
    :goto_c
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 588
    .line 589
    .line 590
    move-result v4

    .line 591
    if-ge v4, v0, :cond_26

    .line 592
    .line 593
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 594
    .line 595
    .line 596
    move-result v4

    .line 597
    int-to-char v5, v4

    .line 598
    const/4 v6, 0x2

    .line 599
    if-eq v5, v6, :cond_25

    .line 600
    .line 601
    const/4 v6, 0x3

    .line 602
    if-eq v5, v6, :cond_24

    .line 603
    .line 604
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 605
    .line 606
    .line 607
    goto :goto_c

    .line 608
    :cond_24
    invoke-static {v1, v4}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 609
    .line 610
    .line 611
    move-result-object v2

    .line 612
    goto :goto_c

    .line 613
    :cond_25
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 614
    .line 615
    .line 616
    move-result v3

    .line 617
    goto :goto_c

    .line 618
    :cond_26
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 619
    .line 620
    .line 621
    new-instance v0, Liw/p8;

    .line 622
    .line 623
    invoke-direct {v0, v3, v2}, Liw/p8;-><init>(ILjava/lang/String;)V

    .line 624
    .line 625
    .line 626
    return-object v0

    .line 627
    :pswitch_c
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 628
    .line 629
    .line 630
    move-result v0

    .line 631
    const/4 v2, 0x0

    .line 632
    const/4 v3, 0x0

    .line 633
    :goto_d
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 634
    .line 635
    .line 636
    move-result v4

    .line 637
    if-ge v4, v0, :cond_29

    .line 638
    .line 639
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 640
    .line 641
    .line 642
    move-result v4

    .line 643
    int-to-char v5, v4

    .line 644
    const/4 v6, 0x2

    .line 645
    if-eq v5, v6, :cond_28

    .line 646
    .line 647
    const/4 v6, 0x3

    .line 648
    if-eq v5, v6, :cond_27

    .line 649
    .line 650
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 651
    .line 652
    .line 653
    goto :goto_d

    .line 654
    :cond_27
    sget-object v2, Liw/d7;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 655
    .line 656
    invoke-static {v1, v4, v2}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 657
    .line 658
    .line 659
    move-result-object v2

    .line 660
    check-cast v2, Liw/d7;

    .line 661
    .line 662
    goto :goto_d

    .line 663
    :cond_28
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 664
    .line 665
    .line 666
    move-result v3

    .line 667
    goto :goto_d

    .line 668
    :cond_29
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 669
    .line 670
    .line 671
    new-instance v0, Liw/n8;

    .line 672
    .line 673
    invoke-direct {v0, v3, v2}, Liw/n8;-><init>(ILiw/d7;)V

    .line 674
    .line 675
    .line 676
    return-object v0

    .line 677
    :pswitch_d
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 678
    .line 679
    .line 680
    move-result v0

    .line 681
    const/4 v2, 0x0

    .line 682
    const/4 v3, 0x0

    .line 683
    :goto_e
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 684
    .line 685
    .line 686
    move-result v4

    .line 687
    if-ge v4, v0, :cond_2c

    .line 688
    .line 689
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 690
    .line 691
    .line 692
    move-result v4

    .line 693
    int-to-char v5, v4

    .line 694
    const/4 v6, 0x2

    .line 695
    if-eq v5, v6, :cond_2b

    .line 696
    .line 697
    const/4 v6, 0x3

    .line 698
    if-eq v5, v6, :cond_2a

    .line 699
    .line 700
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 701
    .line 702
    .line 703
    goto :goto_e

    .line 704
    :cond_2a
    sget-object v2, Liw/u9;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 705
    .line 706
    invoke-static {v1, v4, v2}, Liw/z0;->n(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 707
    .line 708
    .line 709
    move-result-object v2

    .line 710
    goto :goto_e

    .line 711
    :cond_2b
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 712
    .line 713
    .line 714
    move-result v3

    .line 715
    goto :goto_e

    .line 716
    :cond_2c
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 717
    .line 718
    .line 719
    new-instance v0, Liw/l8;

    .line 720
    .line 721
    invoke-direct {v0, v3, v2}, Liw/l8;-><init>(ILjava/util/ArrayList;)V

    .line 722
    .line 723
    .line 724
    return-object v0

    .line 725
    :pswitch_e
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 726
    .line 727
    .line 728
    move-result v0

    .line 729
    const/4 v2, 0x0

    .line 730
    const/4 v3, 0x0

    .line 731
    :goto_f
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 732
    .line 733
    .line 734
    move-result v4

    .line 735
    if-ge v4, v0, :cond_2f

    .line 736
    .line 737
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 738
    .line 739
    .line 740
    move-result v4

    .line 741
    int-to-char v5, v4

    .line 742
    const/4 v6, 0x2

    .line 743
    if-eq v5, v6, :cond_2e

    .line 744
    .line 745
    const/4 v6, 0x3

    .line 746
    if-eq v5, v6, :cond_2d

    .line 747
    .line 748
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 749
    .line 750
    .line 751
    goto :goto_f

    .line 752
    :cond_2d
    sget-object v2, Lcom/google/android/gms/wearable/ConnectionConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 753
    .line 754
    invoke-static {v1, v4, v2}, Liw/z0;->m(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    .line 755
    .line 756
    .line 757
    move-result-object v2

    .line 758
    check-cast v2, [Lcom/google/android/gms/wearable/ConnectionConfiguration;

    .line 759
    .line 760
    goto :goto_f

    .line 761
    :cond_2e
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 762
    .line 763
    .line 764
    move-result v3

    .line 765
    goto :goto_f

    .line 766
    :cond_2f
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 767
    .line 768
    .line 769
    new-instance v0, Liw/k8;

    .line 770
    .line 771
    invoke-direct {v0, v3, v2}, Liw/k8;-><init>(I[Lcom/google/android/gms/wearable/ConnectionConfiguration;)V

    .line 772
    .line 773
    .line 774
    return-object v0

    .line 775
    :pswitch_f
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 776
    .line 777
    .line 778
    move-result v0

    .line 779
    const/4 v2, 0x0

    .line 780
    const/4 v3, 0x0

    .line 781
    :goto_10
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 782
    .line 783
    .line 784
    move-result v4

    .line 785
    if-ge v4, v0, :cond_32

    .line 786
    .line 787
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 788
    .line 789
    .line 790
    move-result v4

    .line 791
    int-to-char v5, v4

    .line 792
    const/4 v6, 0x2

    .line 793
    if-eq v5, v6, :cond_31

    .line 794
    .line 795
    const/4 v6, 0x3

    .line 796
    if-eq v5, v6, :cond_30

    .line 797
    .line 798
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 799
    .line 800
    .line 801
    goto :goto_10

    .line 802
    :cond_30
    sget-object v2, Lcom/google/android/gms/wearable/ConnectionConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 803
    .line 804
    invoke-static {v1, v4, v2}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 805
    .line 806
    .line 807
    move-result-object v2

    .line 808
    check-cast v2, Lcom/google/android/gms/wearable/ConnectionConfiguration;

    .line 809
    .line 810
    goto :goto_10

    .line 811
    :cond_31
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 812
    .line 813
    .line 814
    move-result v3

    .line 815
    goto :goto_10

    .line 816
    :cond_32
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 817
    .line 818
    .line 819
    new-instance v0, Liw/j8;

    .line 820
    .line 821
    invoke-direct {v0, v3, v2}, Liw/j8;-><init>(ILcom/google/android/gms/wearable/ConnectionConfiguration;)V

    .line 822
    .line 823
    .line 824
    return-object v0

    .line 825
    :pswitch_10
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 826
    .line 827
    .line 828
    move-result v0

    .line 829
    const/4 v2, 0x0

    .line 830
    const/4 v3, 0x0

    .line 831
    :goto_11
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 832
    .line 833
    .line 834
    move-result v4

    .line 835
    if-ge v4, v0, :cond_35

    .line 836
    .line 837
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 838
    .line 839
    .line 840
    move-result v4

    .line 841
    int-to-char v5, v4

    .line 842
    const/4 v6, 0x2

    .line 843
    if-eq v5, v6, :cond_34

    .line 844
    .line 845
    const/4 v6, 0x3

    .line 846
    if-eq v5, v6, :cond_33

    .line 847
    .line 848
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 849
    .line 850
    .line 851
    goto :goto_11

    .line 852
    :cond_33
    invoke-static {v1, v4}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 853
    .line 854
    .line 855
    move-result-object v2

    .line 856
    goto :goto_11

    .line 857
    :cond_34
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 858
    .line 859
    .line 860
    move-result v3

    .line 861
    goto :goto_11

    .line 862
    :cond_35
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 863
    .line 864
    .line 865
    new-instance v0, Liw/i8;

    .line 866
    .line 867
    invoke-direct {v0, v3, v2}, Liw/i8;-><init>(ILjava/lang/String;)V

    .line 868
    .line 869
    .line 870
    return-object v0

    .line 871
    :pswitch_11
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 872
    .line 873
    .line 874
    move-result v0

    .line 875
    const/4 v2, 0x0

    .line 876
    const/4 v3, 0x0

    .line 877
    const/4 v4, 0x1

    .line 878
    move v8, v2

    .line 879
    move v9, v8

    .line 880
    move v10, v9

    .line 881
    move v11, v10

    .line 882
    move v13, v11

    .line 883
    move/from16 v16, v13

    .line 884
    .line 885
    move/from16 v18, v16

    .line 886
    .line 887
    move/from16 v23, v18

    .line 888
    .line 889
    move/from16 v24, v23

    .line 890
    .line 891
    move/from16 v25, v24

    .line 892
    .line 893
    move-object v6, v3

    .line 894
    move-object v7, v6

    .line 895
    move-object v12, v7

    .line 896
    move-object v14, v12

    .line 897
    move-object v15, v14

    .line 898
    move-object/from16 v17, v15

    .line 899
    .line 900
    move-object/from16 v20, v17

    .line 901
    .line 902
    move-object/from16 v22, v20

    .line 903
    .line 904
    move/from16 v19, v4

    .line 905
    .line 906
    move/from16 v21, v19

    .line 907
    .line 908
    :goto_12
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 909
    .line 910
    .line 911
    move-result v2

    .line 912
    if-ge v2, v0, :cond_36

    .line 913
    .line 914
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 915
    .line 916
    .line 917
    move-result v2

    .line 918
    int-to-char v3, v2

    .line 919
    packed-switch v3, :pswitch_data_1

    .line 920
    .line 921
    .line 922
    invoke-static {v1, v2}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 923
    .line 924
    .line 925
    goto :goto_12

    .line 926
    :pswitch_12
    invoke-static {v1, v2}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 927
    .line 928
    .line 929
    move-result v25

    .line 930
    goto :goto_12

    .line 931
    :pswitch_13
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 932
    .line 933
    .line 934
    move-result v24

    .line 935
    goto :goto_12

    .line 936
    :pswitch_14
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 937
    .line 938
    .line 939
    move-result v23

    .line 940
    goto :goto_12

    .line 941
    :pswitch_15
    sget-object v3, Liw/f9;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 942
    .line 943
    invoke-static {v1, v2, v3}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 944
    .line 945
    .line 946
    move-result-object v2

    .line 947
    move-object/from16 v22, v2

    .line 948
    .line 949
    check-cast v22, Liw/f9;

    .line 950
    .line 951
    goto :goto_12

    .line 952
    :pswitch_16
    invoke-static {v1, v2}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 953
    .line 954
    .line 955
    move-result v21

    .line 956
    goto :goto_12

    .line 957
    :pswitch_17
    sget-object v3, Liw/s9;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 958
    .line 959
    invoke-static {v1, v2, v3}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 960
    .line 961
    .line 962
    move-result-object v2

    .line 963
    move-object/from16 v20, v2

    .line 964
    .line 965
    check-cast v20, Liw/s9;

    .line 966
    .line 967
    goto :goto_12

    .line 968
    :pswitch_18
    invoke-static {v1, v2}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 969
    .line 970
    .line 971
    move-result v19

    .line 972
    goto :goto_12

    .line 973
    :pswitch_19
    invoke-static {v1, v2}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 974
    .line 975
    .line 976
    move-result v18

    .line 977
    goto :goto_12

    .line 978
    :pswitch_1a
    invoke-static {v1, v2}, Liw/z0;->l(Landroid/os/Parcel;I)Ljava/util/ArrayList;

    .line 979
    .line 980
    .line 981
    move-result-object v17

    .line 982
    goto :goto_12

    .line 983
    :pswitch_1b
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 984
    .line 985
    .line 986
    move-result v16

    .line 987
    goto :goto_12

    .line 988
    :pswitch_1c
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 989
    .line 990
    .line 991
    move-result-object v15

    .line 992
    goto :goto_12

    .line 993
    :pswitch_1d
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 994
    .line 995
    .line 996
    move-result-object v14

    .line 997
    goto :goto_12

    .line 998
    :pswitch_1e
    invoke-static {v1, v2}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 999
    .line 1000
    .line 1001
    move-result v13

    .line 1002
    goto :goto_12

    .line 1003
    :pswitch_1f
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1004
    .line 1005
    .line 1006
    move-result-object v12

    .line 1007
    goto :goto_12

    .line 1008
    :pswitch_20
    invoke-static {v1, v2}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 1009
    .line 1010
    .line 1011
    move-result v11

    .line 1012
    goto :goto_12

    .line 1013
    :pswitch_21
    invoke-static {v1, v2}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 1014
    .line 1015
    .line 1016
    move-result v10

    .line 1017
    goto :goto_12

    .line 1018
    :pswitch_22
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1019
    .line 1020
    .line 1021
    move-result v9

    .line 1022
    goto :goto_12

    .line 1023
    :pswitch_23
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1024
    .line 1025
    .line 1026
    move-result v8

    .line 1027
    goto :goto_12

    .line 1028
    :pswitch_24
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1029
    .line 1030
    .line 1031
    move-result-object v7

    .line 1032
    goto :goto_12

    .line 1033
    :pswitch_25
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1034
    .line 1035
    .line 1036
    move-result-object v6

    .line 1037
    goto/16 :goto_12

    .line 1038
    .line 1039
    :cond_36
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1040
    .line 1041
    .line 1042
    new-instance v5, Lcom/google/android/gms/wearable/ConnectionConfiguration;

    .line 1043
    .line 1044
    invoke-direct/range {v5 .. v25}, Lcom/google/android/gms/wearable/ConnectionConfiguration;-><init>(Ljava/lang/String;Ljava/lang/String;IIZZLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;ILjava/util/ArrayList;ZZLiw/s9;ZLiw/f9;IIZ)V

    .line 1045
    .line 1046
    .line 1047
    return-object v5

    .line 1048
    :pswitch_26
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1049
    .line 1050
    .line 1051
    move-result v0

    .line 1052
    const/4 v2, 0x0

    .line 1053
    move v3, v2

    .line 1054
    :goto_13
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1055
    .line 1056
    .line 1057
    move-result v4

    .line 1058
    if-ge v4, v0, :cond_39

    .line 1059
    .line 1060
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1061
    .line 1062
    .line 1063
    move-result v4

    .line 1064
    int-to-char v5, v4

    .line 1065
    const/4 v6, 0x2

    .line 1066
    if-eq v5, v6, :cond_38

    .line 1067
    .line 1068
    const/4 v6, 0x3

    .line 1069
    if-eq v5, v6, :cond_37

    .line 1070
    .line 1071
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1072
    .line 1073
    .line 1074
    goto :goto_13

    .line 1075
    :cond_37
    invoke-static {v1, v4}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 1076
    .line 1077
    .line 1078
    move-result v3

    .line 1079
    goto :goto_13

    .line 1080
    :cond_38
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1081
    .line 1082
    .line 1083
    move-result v2

    .line 1084
    goto :goto_13

    .line 1085
    :cond_39
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1086
    .line 1087
    .line 1088
    new-instance v0, Liw/h8;

    .line 1089
    .line 1090
    invoke-direct {v0, v2, v3}, Liw/h8;-><init>(IZ)V

    .line 1091
    .line 1092
    .line 1093
    return-object v0

    .line 1094
    :pswitch_27
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1095
    .line 1096
    .line 1097
    move-result v0

    .line 1098
    const/4 v2, 0x0

    .line 1099
    move v3, v2

    .line 1100
    move v4, v3

    .line 1101
    :goto_14
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1102
    .line 1103
    .line 1104
    move-result v5

    .line 1105
    if-ge v5, v0, :cond_3d

    .line 1106
    .line 1107
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1108
    .line 1109
    .line 1110
    move-result v5

    .line 1111
    int-to-char v6, v5

    .line 1112
    const/4 v7, 0x2

    .line 1113
    if-eq v6, v7, :cond_3c

    .line 1114
    .line 1115
    const/4 v7, 0x3

    .line 1116
    if-eq v6, v7, :cond_3b

    .line 1117
    .line 1118
    const/4 v7, 0x4

    .line 1119
    if-eq v6, v7, :cond_3a

    .line 1120
    .line 1121
    invoke-static {v1, v5}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1122
    .line 1123
    .line 1124
    goto :goto_14

    .line 1125
    :cond_3a
    invoke-static {v1, v5}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 1126
    .line 1127
    .line 1128
    move-result v4

    .line 1129
    goto :goto_14

    .line 1130
    :cond_3b
    invoke-static {v1, v5}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 1131
    .line 1132
    .line 1133
    move-result v3

    .line 1134
    goto :goto_14

    .line 1135
    :cond_3c
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1136
    .line 1137
    .line 1138
    move-result v2

    .line 1139
    goto :goto_14

    .line 1140
    :cond_3d
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1141
    .line 1142
    .line 1143
    new-instance v0, Liw/d8;

    .line 1144
    .line 1145
    invoke-direct {v0, v2, v3, v4}, Liw/d8;-><init>(IZZ)V

    .line 1146
    .line 1147
    .line 1148
    return-object v0

    .line 1149
    :pswitch_28
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1150
    .line 1151
    .line 1152
    move-result v0

    .line 1153
    const/4 v2, 0x0

    .line 1154
    move v3, v2

    .line 1155
    :goto_15
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1156
    .line 1157
    .line 1158
    move-result v4

    .line 1159
    if-ge v4, v0, :cond_40

    .line 1160
    .line 1161
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1162
    .line 1163
    .line 1164
    move-result v4

    .line 1165
    int-to-char v5, v4

    .line 1166
    const/4 v6, 0x2

    .line 1167
    if-eq v5, v6, :cond_3f

    .line 1168
    .line 1169
    const/4 v6, 0x3

    .line 1170
    if-eq v5, v6, :cond_3e

    .line 1171
    .line 1172
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1173
    .line 1174
    .line 1175
    goto :goto_15

    .line 1176
    :cond_3e
    invoke-static {v1, v4}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 1177
    .line 1178
    .line 1179
    move-result v3

    .line 1180
    goto :goto_15

    .line 1181
    :cond_3f
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1182
    .line 1183
    .line 1184
    move-result v2

    .line 1185
    goto :goto_15

    .line 1186
    :cond_40
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1187
    .line 1188
    .line 1189
    new-instance v0, Liw/b8;

    .line 1190
    .line 1191
    invoke-direct {v0, v2, v3}, Liw/b8;-><init>(IZ)V

    .line 1192
    .line 1193
    .line 1194
    return-object v0

    .line 1195
    :pswitch_29
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1196
    .line 1197
    .line 1198
    move-result v0

    .line 1199
    const/4 v2, 0x0

    .line 1200
    const/4 v3, 0x0

    .line 1201
    move-object v4, v3

    .line 1202
    move v3, v2

    .line 1203
    :goto_16
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1204
    .line 1205
    .line 1206
    move-result v5

    .line 1207
    if-ge v5, v0, :cond_44

    .line 1208
    .line 1209
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1210
    .line 1211
    .line 1212
    move-result v5

    .line 1213
    int-to-char v6, v5

    .line 1214
    const/4 v7, 0x2

    .line 1215
    if-eq v6, v7, :cond_43

    .line 1216
    .line 1217
    const/4 v7, 0x3

    .line 1218
    if-eq v6, v7, :cond_42

    .line 1219
    .line 1220
    const/4 v7, 0x4

    .line 1221
    if-eq v6, v7, :cond_41

    .line 1222
    .line 1223
    invoke-static {v1, v5}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1224
    .line 1225
    .line 1226
    goto :goto_16

    .line 1227
    :cond_41
    invoke-static {v1, v5}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 1228
    .line 1229
    .line 1230
    move-result v3

    .line 1231
    goto :goto_16

    .line 1232
    :cond_42
    sget-object v4, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1233
    .line 1234
    invoke-static {v1, v5, v4}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1235
    .line 1236
    .line 1237
    move-result-object v4

    .line 1238
    check-cast v4, Landroid/os/ParcelFileDescriptor;

    .line 1239
    .line 1240
    goto :goto_16

    .line 1241
    :cond_43
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1242
    .line 1243
    .line 1244
    move-result v2

    .line 1245
    goto :goto_16

    .line 1246
    :cond_44
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1247
    .line 1248
    .line 1249
    new-instance v0, Liw/x7;

    .line 1250
    .line 1251
    invoke-direct {v0, v2, v4, v3}, Liw/x7;-><init>(ILandroid/os/ParcelFileDescriptor;Z)V

    .line 1252
    .line 1253
    .line 1254
    return-object v0

    .line 1255
    :pswitch_2a
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1256
    .line 1257
    .line 1258
    move-result v0

    .line 1259
    const/4 v2, 0x0

    .line 1260
    const/4 v3, 0x0

    .line 1261
    :goto_17
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1262
    .line 1263
    .line 1264
    move-result v4

    .line 1265
    if-ge v4, v0, :cond_47

    .line 1266
    .line 1267
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1268
    .line 1269
    .line 1270
    move-result v4

    .line 1271
    int-to-char v5, v4

    .line 1272
    const/4 v6, 0x2

    .line 1273
    if-eq v5, v6, :cond_46

    .line 1274
    .line 1275
    const/4 v6, 0x3

    .line 1276
    if-eq v5, v6, :cond_45

    .line 1277
    .line 1278
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1279
    .line 1280
    .line 1281
    goto :goto_17

    .line 1282
    :cond_45
    sget-object v2, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1283
    .line 1284
    invoke-static {v1, v4, v2}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1285
    .line 1286
    .line 1287
    move-result-object v2

    .line 1288
    check-cast v2, Landroid/os/ParcelFileDescriptor;

    .line 1289
    .line 1290
    goto :goto_17

    .line 1291
    :cond_46
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1292
    .line 1293
    .line 1294
    move-result v3

    .line 1295
    goto :goto_17

    .line 1296
    :cond_47
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1297
    .line 1298
    .line 1299
    new-instance v0, Liw/u7;

    .line 1300
    .line 1301
    invoke-direct {v0, v3, v2}, Liw/u7;-><init>(ILandroid/os/ParcelFileDescriptor;)V

    .line 1302
    .line 1303
    .line 1304
    return-object v0

    .line 1305
    :pswitch_2b
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1306
    .line 1307
    .line 1308
    move-result v0

    .line 1309
    const/4 v2, 0x0

    .line 1310
    const/4 v3, 0x0

    .line 1311
    :goto_18
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1312
    .line 1313
    .line 1314
    move-result v4

    .line 1315
    if-ge v4, v0, :cond_4a

    .line 1316
    .line 1317
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1318
    .line 1319
    .line 1320
    move-result v4

    .line 1321
    int-to-char v5, v4

    .line 1322
    const/4 v6, 0x2

    .line 1323
    if-eq v5, v6, :cond_49

    .line 1324
    .line 1325
    const/4 v6, 0x3

    .line 1326
    if-eq v5, v6, :cond_48

    .line 1327
    .line 1328
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1329
    .line 1330
    .line 1331
    goto :goto_18

    .line 1332
    :cond_48
    sget-object v2, Liw/e5;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1333
    .line 1334
    invoke-static {v1, v4, v2}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1335
    .line 1336
    .line 1337
    move-result-object v2

    .line 1338
    check-cast v2, Liw/e5;

    .line 1339
    .line 1340
    goto :goto_18

    .line 1341
    :cond_49
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1342
    .line 1343
    .line 1344
    move-result v3

    .line 1345
    goto :goto_18

    .line 1346
    :cond_4a
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1347
    .line 1348
    .line 1349
    new-instance v0, Liw/s7;

    .line 1350
    .line 1351
    invoke-direct {v0, v3, v2}, Liw/s7;-><init>(ILiw/e5;)V

    .line 1352
    .line 1353
    .line 1354
    return-object v0

    .line 1355
    :pswitch_2c
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1356
    .line 1357
    .line 1358
    move-result v0

    .line 1359
    const/4 v2, 0x0

    .line 1360
    const/4 v3, 0x0

    .line 1361
    move v4, v3

    .line 1362
    :goto_19
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1363
    .line 1364
    .line 1365
    move-result v5

    .line 1366
    if-ge v5, v0, :cond_4e

    .line 1367
    .line 1368
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1369
    .line 1370
    .line 1371
    move-result v5

    .line 1372
    int-to-char v6, v5

    .line 1373
    const/4 v7, 0x2

    .line 1374
    if-eq v6, v7, :cond_4d

    .line 1375
    .line 1376
    const/4 v7, 0x3

    .line 1377
    if-eq v6, v7, :cond_4c

    .line 1378
    .line 1379
    const/4 v7, 0x4

    .line 1380
    if-eq v6, v7, :cond_4b

    .line 1381
    .line 1382
    invoke-static {v1, v5}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1383
    .line 1384
    .line 1385
    goto :goto_19

    .line 1386
    :cond_4b
    sget-object v2, Liw/x9;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1387
    .line 1388
    invoke-static {v1, v5, v2}, Liw/z0;->m(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    .line 1389
    .line 1390
    .line 1391
    move-result-object v2

    .line 1392
    check-cast v2, [Liw/x9;

    .line 1393
    .line 1394
    goto :goto_19

    .line 1395
    :cond_4c
    invoke-static {v1, v5}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 1396
    .line 1397
    .line 1398
    move-result v4

    .line 1399
    goto :goto_19

    .line 1400
    :cond_4d
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1401
    .line 1402
    .line 1403
    move-result v3

    .line 1404
    goto :goto_19

    .line 1405
    :cond_4e
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1406
    .line 1407
    .line 1408
    new-instance v0, Liw/p7;

    .line 1409
    .line 1410
    invoke-direct {v0, v3, v4, v2}, Liw/p7;-><init>(IZ[Liw/x9;)V

    .line 1411
    .line 1412
    .line 1413
    return-object v0

    .line 1414
    :pswitch_2d
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1415
    .line 1416
    .line 1417
    move-result v0

    .line 1418
    const/4 v2, 0x0

    .line 1419
    move v3, v2

    .line 1420
    :goto_1a
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1421
    .line 1422
    .line 1423
    move-result v4

    .line 1424
    if-ge v4, v0, :cond_51

    .line 1425
    .line 1426
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1427
    .line 1428
    .line 1429
    move-result v4

    .line 1430
    int-to-char v5, v4

    .line 1431
    const/4 v6, 0x1

    .line 1432
    if-eq v5, v6, :cond_50

    .line 1433
    .line 1434
    const/4 v6, 0x2

    .line 1435
    if-eq v5, v6, :cond_4f

    .line 1436
    .line 1437
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1438
    .line 1439
    .line 1440
    goto :goto_1a

    .line 1441
    :cond_4f
    invoke-static {v1, v4}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 1442
    .line 1443
    .line 1444
    move-result v3

    .line 1445
    goto :goto_1a

    .line 1446
    :cond_50
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1447
    .line 1448
    .line 1449
    move-result v2

    .line 1450
    goto :goto_1a

    .line 1451
    :cond_51
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1452
    .line 1453
    .line 1454
    new-instance v0, Liw/o7;

    .line 1455
    .line 1456
    invoke-direct {v0, v2, v3}, Liw/o7;-><init>(IZ)V

    .line 1457
    .line 1458
    .line 1459
    return-object v0

    .line 1460
    :pswitch_2e
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1461
    .line 1462
    .line 1463
    move-result v0

    .line 1464
    const/4 v2, 0x0

    .line 1465
    const/4 v3, 0x0

    .line 1466
    :goto_1b
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1467
    .line 1468
    .line 1469
    move-result v4

    .line 1470
    if-ge v4, v0, :cond_54

    .line 1471
    .line 1472
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1473
    .line 1474
    .line 1475
    move-result v4

    .line 1476
    int-to-char v5, v4

    .line 1477
    const/4 v6, 0x2

    .line 1478
    if-eq v5, v6, :cond_53

    .line 1479
    .line 1480
    const/4 v6, 0x3

    .line 1481
    if-eq v5, v6, :cond_52

    .line 1482
    .line 1483
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1484
    .line 1485
    .line 1486
    goto :goto_1b

    .line 1487
    :cond_52
    sget-object v2, Lcom/google/android/gms/wearable/AppTheme;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1488
    .line 1489
    invoke-static {v1, v4, v2}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1490
    .line 1491
    .line 1492
    move-result-object v2

    .line 1493
    check-cast v2, Lcom/google/android/gms/wearable/AppTheme;

    .line 1494
    .line 1495
    goto :goto_1b

    .line 1496
    :cond_53
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1497
    .line 1498
    .line 1499
    move-result v3

    .line 1500
    goto :goto_1b

    .line 1501
    :cond_54
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1502
    .line 1503
    .line 1504
    new-instance v0, Liw/m7;

    .line 1505
    .line 1506
    invoke-direct {v0, v3, v2}, Liw/m7;-><init>(ILcom/google/android/gms/wearable/AppTheme;)V

    .line 1507
    .line 1508
    .line 1509
    return-object v0

    .line 1510
    :pswitch_2f
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1511
    .line 1512
    .line 1513
    move-result v0

    .line 1514
    const/4 v2, 0x0

    .line 1515
    const/4 v3, 0x0

    .line 1516
    :goto_1c
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1517
    .line 1518
    .line 1519
    move-result v4

    .line 1520
    if-ge v4, v0, :cond_57

    .line 1521
    .line 1522
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1523
    .line 1524
    .line 1525
    move-result v4

    .line 1526
    int-to-char v5, v4

    .line 1527
    const/4 v6, 0x2

    .line 1528
    if-eq v5, v6, :cond_56

    .line 1529
    .line 1530
    const/4 v6, 0x3

    .line 1531
    if-eq v5, v6, :cond_55

    .line 1532
    .line 1533
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1534
    .line 1535
    .line 1536
    goto :goto_1c

    .line 1537
    :cond_55
    sget-object v2, Liw/e5;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1538
    .line 1539
    invoke-static {v1, v4, v2}, Liw/z0;->n(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 1540
    .line 1541
    .line 1542
    move-result-object v2

    .line 1543
    goto :goto_1c

    .line 1544
    :cond_56
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1545
    .line 1546
    .line 1547
    move-result v3

    .line 1548
    goto :goto_1c

    .line 1549
    :cond_57
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1550
    .line 1551
    .line 1552
    new-instance v0, Liw/k7;

    .line 1553
    .line 1554
    invoke-direct {v0, v3, v2}, Liw/k7;-><init>(ILjava/util/ArrayList;)V

    .line 1555
    .line 1556
    .line 1557
    return-object v0

    .line 1558
    :pswitch_30
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1559
    .line 1560
    .line 1561
    move-result v0

    .line 1562
    const/4 v2, 0x0

    .line 1563
    :goto_1d
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1564
    .line 1565
    .line 1566
    move-result v3

    .line 1567
    if-ge v3, v0, :cond_59

    .line 1568
    .line 1569
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1570
    .line 1571
    .line 1572
    move-result v3

    .line 1573
    int-to-char v4, v3

    .line 1574
    const/4 v5, 0x1

    .line 1575
    if-eq v4, v5, :cond_58

    .line 1576
    .line 1577
    invoke-static {v1, v3}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1578
    .line 1579
    .line 1580
    goto :goto_1d

    .line 1581
    :cond_58
    invoke-static {v1, v3}, Liw/z0;->i(Landroid/os/Parcel;I)[B

    .line 1582
    .line 1583
    .line 1584
    move-result-object v2

    .line 1585
    goto :goto_1d

    .line 1586
    :cond_59
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1587
    .line 1588
    .line 1589
    new-instance v0, Liw/h7;

    .line 1590
    .line 1591
    invoke-direct {v0, v2}, Liw/h7;-><init>([B)V

    .line 1592
    .line 1593
    .line 1594
    return-object v0

    .line 1595
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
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

    .line 1596
    .line 1597
    .line 1598
    .line 1599
    .line 1600
    .line 1601
    .line 1602
    .line 1603
    .line 1604
    .line 1605
    .line 1606
    .line 1607
    .line 1608
    .line 1609
    .line 1610
    .line 1611
    .line 1612
    .line 1613
    .line 1614
    .line 1615
    .line 1616
    .line 1617
    .line 1618
    .line 1619
    .line 1620
    .line 1621
    .line 1622
    .line 1623
    .line 1624
    .line 1625
    .line 1626
    .line 1627
    .line 1628
    .line 1629
    .line 1630
    .line 1631
    .line 1632
    .line 1633
    .line 1634
    .line 1635
    .line 1636
    .line 1637
    .line 1638
    .line 1639
    .line 1640
    .line 1641
    .line 1642
    .line 1643
    .line 1644
    .line 1645
    .line 1646
    .line 1647
    .line 1648
    .line 1649
    .line 1650
    .line 1651
    .line 1652
    .line 1653
    .line 1654
    .line 1655
    .line 1656
    .line 1657
    :pswitch_data_1
    .packed-switch 0x2
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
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
    .end packed-switch
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 1
    iget p0, p0, Liw/j7;->a:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-array p0, p1, [Liw/f9;

    .line 7
    .line 8
    return-object p0

    .line 9
    :pswitch_0
    new-array p0, p1, [Liw/sa;

    .line 10
    .line 11
    return-object p0

    .line 12
    :pswitch_1
    new-array p0, p1, [Liw/i9;

    .line 13
    .line 14
    return-object p0

    .line 15
    :pswitch_2
    new-array p0, p1, [Liw/h9;

    .line 16
    .line 17
    return-object p0

    .line 18
    :pswitch_3
    new-array p0, p1, [Liw/g9;

    .line 19
    .line 20
    return-object p0

    .line 21
    :pswitch_4
    new-array p0, p1, [Liw/d9;

    .line 22
    .line 23
    return-object p0

    .line 24
    :pswitch_5
    new-array p0, p1, [Liw/c9;

    .line 25
    .line 26
    return-object p0

    .line 27
    :pswitch_6
    new-array p0, p1, [Liw/b9;

    .line 28
    .line 29
    return-object p0

    .line 30
    :pswitch_7
    new-array p0, p1, [Liw/y8;

    .line 31
    .line 32
    return-object p0

    .line 33
    :pswitch_8
    new-array p0, p1, [Liw/x8;

    .line 34
    .line 35
    return-object p0

    .line 36
    :pswitch_9
    new-array p0, p1, [Liw/v8;

    .line 37
    .line 38
    return-object p0

    .line 39
    :pswitch_a
    new-array p0, p1, [Liw/s8;

    .line 40
    .line 41
    return-object p0

    .line 42
    :pswitch_b
    new-array p0, p1, [Liw/p8;

    .line 43
    .line 44
    return-object p0

    .line 45
    :pswitch_c
    new-array p0, p1, [Liw/n8;

    .line 46
    .line 47
    return-object p0

    .line 48
    :pswitch_d
    new-array p0, p1, [Liw/l8;

    .line 49
    .line 50
    return-object p0

    .line 51
    :pswitch_e
    new-array p0, p1, [Liw/k8;

    .line 52
    .line 53
    return-object p0

    .line 54
    :pswitch_f
    new-array p0, p1, [Liw/j8;

    .line 55
    .line 56
    return-object p0

    .line 57
    :pswitch_10
    new-array p0, p1, [Liw/i8;

    .line 58
    .line 59
    return-object p0

    .line 60
    :pswitch_11
    new-array p0, p1, [Lcom/google/android/gms/wearable/ConnectionConfiguration;

    .line 61
    .line 62
    return-object p0

    .line 63
    :pswitch_12
    new-array p0, p1, [Liw/h8;

    .line 64
    .line 65
    return-object p0

    .line 66
    :pswitch_13
    new-array p0, p1, [Liw/d8;

    .line 67
    .line 68
    return-object p0

    .line 69
    :pswitch_14
    new-array p0, p1, [Liw/b8;

    .line 70
    .line 71
    return-object p0

    .line 72
    :pswitch_15
    new-array p0, p1, [Liw/x7;

    .line 73
    .line 74
    return-object p0

    .line 75
    :pswitch_16
    new-array p0, p1, [Liw/u7;

    .line 76
    .line 77
    return-object p0

    .line 78
    :pswitch_17
    new-array p0, p1, [Liw/s7;

    .line 79
    .line 80
    return-object p0

    .line 81
    :pswitch_18
    new-array p0, p1, [Liw/p7;

    .line 82
    .line 83
    return-object p0

    .line 84
    :pswitch_19
    new-array p0, p1, [Liw/o7;

    .line 85
    .line 86
    return-object p0

    .line 87
    :pswitch_1a
    new-array p0, p1, [Liw/m7;

    .line 88
    .line 89
    return-object p0

    .line 90
    :pswitch_1b
    new-array p0, p1, [Liw/k7;

    .line 91
    .line 92
    return-object p0

    .line 93
    :pswitch_1c
    new-array p0, p1, [Liw/h7;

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
