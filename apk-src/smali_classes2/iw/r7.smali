.class public final Liw/r7;
.super Ljava/lang/Object;
.source "r8-map-id-9da5b8f575d5afd6f1f6ea3a4cf2b9a0433c0eebdea90880d5238375d013297a"

# interfaces
.implements Liw/e8;


# static fields
.field public static final j:[I

.field public static final k:Lsun/misc/Unsafe;


# instance fields
.field public final a:[I

.field public final b:[Ljava/lang/Object;

.field public final c:I

.field public final d:I

.field public final e:Liw/k5;

.field public final f:[I

.field public final g:I

.field public final h:I

.field public final i:Liw/a0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    new-array v0, v0, [I

    .line 3
    .line 4
    sput-object v0, Liw/r7;->j:[I

    .line 5
    .line 6
    invoke-static {}, Liw/w8;->k()Lsun/misc/Unsafe;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    sput-object v0, Liw/r7;->k:Lsun/misc/Unsafe;

    .line 11
    .line 12
    return-void
.end method

.method public constructor <init>([I[Ljava/lang/Object;IILiw/k5;[IIILiw/a0;Liw/a0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Liw/r7;->a:[I

    iput-object p2, p0, Liw/r7;->b:[Ljava/lang/Object;

    iput p3, p0, Liw/r7;->c:I

    iput p4, p0, Liw/r7;->d:I

    iput-object p6, p0, Liw/r7;->f:[I

    iput p7, p0, Liw/r7;->g:I

    iput p8, p0, Liw/r7;->h:I

    iput-object p9, p0, Liw/r7;->i:Liw/a0;

    iput-object p5, p0, Liw/r7;->e:Liw/k5;

    return-void
.end method

.method public static k(I)I
    .locals 0

    .line 1
    ushr-int/lit8 p0, p0, 0x14

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0xff

    .line 4
    .line 5
    return p0
.end method

.method public static l(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    return p0

    .line 5
    :cond_0
    instance-of v0, p0, Liw/o6;

    .line 6
    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    check-cast p0, Liw/o6;

    .line 10
    .line 11
    invoke-virtual {p0}, Liw/o6;->d()Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    return p0

    .line 16
    :cond_1
    const/4 p0, 0x1

    .line 17
    return p0
.end method

.method public static m(Ljava/lang/Object;)V
    .locals 2

    .line 1
    invoke-static {p0}, Liw/r7;->l(Ljava/lang/Object;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 9
    .line 10
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    const-string v1, "Mutating immutable message: "

    .line 15
    .line 16
    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    throw v0
.end method

.method public static n(Ljava/lang/Object;J)I
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    check-cast p0, Ljava/lang/Integer;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method

.method public static o(Ljava/lang/Object;J)J
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    check-cast p0, Ljava/lang/Long;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 8
    .line 9
    .line 10
    move-result-wide p0

    .line 11
    return-wide p0
.end method

.method public static x(Liw/c8;Liw/a0;Liw/a0;)Liw/r7;
    .locals 35

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    instance-of v1, v0, Liw/c8;

    .line 4
    .line 5
    if-eqz v1, :cond_36

    .line 6
    .line 7
    iget-object v1, v0, Liw/c8;->b:Ljava/lang/String;

    .line 8
    .line 9
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    const/4 v3, 0x0

    .line 14
    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    .line 15
    .line 16
    .line 17
    move-result v4

    .line 18
    const v5, 0xd800

    .line 19
    .line 20
    .line 21
    if-lt v4, v5, :cond_0

    .line 22
    .line 23
    const/4 v4, 0x1

    .line 24
    :goto_0
    add-int/lit8 v7, v4, 0x1

    .line 25
    .line 26
    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    .line 27
    .line 28
    .line 29
    move-result v4

    .line 30
    if-lt v4, v5, :cond_1

    .line 31
    .line 32
    move v4, v7

    .line 33
    goto :goto_0

    .line 34
    :cond_0
    const/4 v7, 0x1

    .line 35
    :cond_1
    add-int/lit8 v4, v7, 0x1

    .line 36
    .line 37
    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    .line 38
    .line 39
    .line 40
    move-result v7

    .line 41
    if-lt v7, v5, :cond_3

    .line 42
    .line 43
    and-int/lit16 v7, v7, 0x1fff

    .line 44
    .line 45
    const/16 v9, 0xd

    .line 46
    .line 47
    :goto_1
    add-int/lit8 v10, v4, 0x1

    .line 48
    .line 49
    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    .line 50
    .line 51
    .line 52
    move-result v4

    .line 53
    if-lt v4, v5, :cond_2

    .line 54
    .line 55
    and-int/lit16 v4, v4, 0x1fff

    .line 56
    .line 57
    shl-int/2addr v4, v9

    .line 58
    or-int/2addr v7, v4

    .line 59
    add-int/lit8 v9, v9, 0xd

    .line 60
    .line 61
    move v4, v10

    .line 62
    goto :goto_1

    .line 63
    :cond_2
    shl-int/2addr v4, v9

    .line 64
    or-int/2addr v7, v4

    .line 65
    move v4, v10

    .line 66
    :cond_3
    if-nez v7, :cond_4

    .line 67
    .line 68
    sget-object v7, Liw/r7;->j:[I

    .line 69
    .line 70
    move v9, v3

    .line 71
    move v10, v9

    .line 72
    move v11, v10

    .line 73
    move v12, v11

    .line 74
    move v13, v12

    .line 75
    move/from16 v16, v13

    .line 76
    .line 77
    move-object v15, v7

    .line 78
    move/from16 v7, v16

    .line 79
    .line 80
    goto/16 :goto_a

    .line 81
    .line 82
    :cond_4
    add-int/lit8 v7, v4, 0x1

    .line 83
    .line 84
    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    .line 85
    .line 86
    .line 87
    move-result v4

    .line 88
    if-lt v4, v5, :cond_6

    .line 89
    .line 90
    and-int/lit16 v4, v4, 0x1fff

    .line 91
    .line 92
    const/16 v9, 0xd

    .line 93
    .line 94
    :goto_2
    add-int/lit8 v10, v7, 0x1

    .line 95
    .line 96
    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    .line 97
    .line 98
    .line 99
    move-result v7

    .line 100
    if-lt v7, v5, :cond_5

    .line 101
    .line 102
    and-int/lit16 v7, v7, 0x1fff

    .line 103
    .line 104
    shl-int/2addr v7, v9

    .line 105
    or-int/2addr v4, v7

    .line 106
    add-int/lit8 v9, v9, 0xd

    .line 107
    .line 108
    move v7, v10

    .line 109
    goto :goto_2

    .line 110
    :cond_5
    shl-int/2addr v7, v9

    .line 111
    or-int/2addr v4, v7

    .line 112
    move v7, v10

    .line 113
    :cond_6
    add-int/lit8 v9, v7, 0x1

    .line 114
    .line 115
    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    .line 116
    .line 117
    .line 118
    move-result v7

    .line 119
    if-lt v7, v5, :cond_8

    .line 120
    .line 121
    and-int/lit16 v7, v7, 0x1fff

    .line 122
    .line 123
    const/16 v10, 0xd

    .line 124
    .line 125
    :goto_3
    add-int/lit8 v11, v9, 0x1

    .line 126
    .line 127
    invoke-virtual {v1, v9}, Ljava/lang/String;->charAt(I)C

    .line 128
    .line 129
    .line 130
    move-result v9

    .line 131
    if-lt v9, v5, :cond_7

    .line 132
    .line 133
    and-int/lit16 v9, v9, 0x1fff

    .line 134
    .line 135
    shl-int/2addr v9, v10

    .line 136
    or-int/2addr v7, v9

    .line 137
    add-int/lit8 v10, v10, 0xd

    .line 138
    .line 139
    move v9, v11

    .line 140
    goto :goto_3

    .line 141
    :cond_7
    shl-int/2addr v9, v10

    .line 142
    or-int/2addr v7, v9

    .line 143
    move v9, v11

    .line 144
    :cond_8
    add-int/lit8 v10, v9, 0x1

    .line 145
    .line 146
    invoke-virtual {v1, v9}, Ljava/lang/String;->charAt(I)C

    .line 147
    .line 148
    .line 149
    move-result v9

    .line 150
    if-lt v9, v5, :cond_a

    .line 151
    .line 152
    and-int/lit16 v9, v9, 0x1fff

    .line 153
    .line 154
    const/16 v11, 0xd

    .line 155
    .line 156
    :goto_4
    add-int/lit8 v12, v10, 0x1

    .line 157
    .line 158
    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    .line 159
    .line 160
    .line 161
    move-result v10

    .line 162
    if-lt v10, v5, :cond_9

    .line 163
    .line 164
    and-int/lit16 v10, v10, 0x1fff

    .line 165
    .line 166
    shl-int/2addr v10, v11

    .line 167
    or-int/2addr v9, v10

    .line 168
    add-int/lit8 v11, v11, 0xd

    .line 169
    .line 170
    move v10, v12

    .line 171
    goto :goto_4

    .line 172
    :cond_9
    shl-int/2addr v10, v11

    .line 173
    or-int/2addr v9, v10

    .line 174
    move v10, v12

    .line 175
    :cond_a
    add-int/lit8 v11, v10, 0x1

    .line 176
    .line 177
    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    .line 178
    .line 179
    .line 180
    move-result v10

    .line 181
    if-lt v10, v5, :cond_c

    .line 182
    .line 183
    and-int/lit16 v10, v10, 0x1fff

    .line 184
    .line 185
    const/16 v12, 0xd

    .line 186
    .line 187
    :goto_5
    add-int/lit8 v13, v11, 0x1

    .line 188
    .line 189
    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    .line 190
    .line 191
    .line 192
    move-result v11

    .line 193
    if-lt v11, v5, :cond_b

    .line 194
    .line 195
    and-int/lit16 v11, v11, 0x1fff

    .line 196
    .line 197
    shl-int/2addr v11, v12

    .line 198
    or-int/2addr v10, v11

    .line 199
    add-int/lit8 v12, v12, 0xd

    .line 200
    .line 201
    move v11, v13

    .line 202
    goto :goto_5

    .line 203
    :cond_b
    shl-int/2addr v11, v12

    .line 204
    or-int/2addr v10, v11

    .line 205
    move v11, v13

    .line 206
    :cond_c
    add-int/lit8 v12, v11, 0x1

    .line 207
    .line 208
    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    .line 209
    .line 210
    .line 211
    move-result v11

    .line 212
    if-lt v11, v5, :cond_e

    .line 213
    .line 214
    and-int/lit16 v11, v11, 0x1fff

    .line 215
    .line 216
    const/16 v13, 0xd

    .line 217
    .line 218
    :goto_6
    add-int/lit8 v14, v12, 0x1

    .line 219
    .line 220
    invoke-virtual {v1, v12}, Ljava/lang/String;->charAt(I)C

    .line 221
    .line 222
    .line 223
    move-result v12

    .line 224
    if-lt v12, v5, :cond_d

    .line 225
    .line 226
    and-int/lit16 v12, v12, 0x1fff

    .line 227
    .line 228
    shl-int/2addr v12, v13

    .line 229
    or-int/2addr v11, v12

    .line 230
    add-int/lit8 v13, v13, 0xd

    .line 231
    .line 232
    move v12, v14

    .line 233
    goto :goto_6

    .line 234
    :cond_d
    shl-int/2addr v12, v13

    .line 235
    or-int/2addr v11, v12

    .line 236
    move v12, v14

    .line 237
    :cond_e
    add-int/lit8 v13, v12, 0x1

    .line 238
    .line 239
    invoke-virtual {v1, v12}, Ljava/lang/String;->charAt(I)C

    .line 240
    .line 241
    .line 242
    move-result v12

    .line 243
    if-lt v12, v5, :cond_10

    .line 244
    .line 245
    and-int/lit16 v12, v12, 0x1fff

    .line 246
    .line 247
    const/16 v14, 0xd

    .line 248
    .line 249
    :goto_7
    add-int/lit8 v15, v13, 0x1

    .line 250
    .line 251
    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    .line 252
    .line 253
    .line 254
    move-result v13

    .line 255
    if-lt v13, v5, :cond_f

    .line 256
    .line 257
    and-int/lit16 v13, v13, 0x1fff

    .line 258
    .line 259
    shl-int/2addr v13, v14

    .line 260
    or-int/2addr v12, v13

    .line 261
    add-int/lit8 v14, v14, 0xd

    .line 262
    .line 263
    move v13, v15

    .line 264
    goto :goto_7

    .line 265
    :cond_f
    shl-int/2addr v13, v14

    .line 266
    or-int/2addr v12, v13

    .line 267
    move v13, v15

    .line 268
    :cond_10
    add-int/lit8 v14, v13, 0x1

    .line 269
    .line 270
    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    .line 271
    .line 272
    .line 273
    move-result v13

    .line 274
    if-lt v13, v5, :cond_12

    .line 275
    .line 276
    :goto_8
    add-int/lit8 v13, v14, 0x1

    .line 277
    .line 278
    invoke-virtual {v1, v14}, Ljava/lang/String;->charAt(I)C

    .line 279
    .line 280
    .line 281
    move-result v14

    .line 282
    if-lt v14, v5, :cond_11

    .line 283
    .line 284
    move v14, v13

    .line 285
    goto :goto_8

    .line 286
    :cond_11
    move v14, v13

    .line 287
    :cond_12
    add-int/lit8 v13, v14, 0x1

    .line 288
    .line 289
    invoke-virtual {v1, v14}, Ljava/lang/String;->charAt(I)C

    .line 290
    .line 291
    .line 292
    move-result v14

    .line 293
    if-lt v14, v5, :cond_14

    .line 294
    .line 295
    and-int/lit16 v14, v14, 0x1fff

    .line 296
    .line 297
    const/16 v15, 0xd

    .line 298
    .line 299
    :goto_9
    add-int/lit8 v16, v13, 0x1

    .line 300
    .line 301
    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    .line 302
    .line 303
    .line 304
    move-result v13

    .line 305
    if-lt v13, v5, :cond_13

    .line 306
    .line 307
    and-int/lit16 v13, v13, 0x1fff

    .line 308
    .line 309
    shl-int/2addr v13, v15

    .line 310
    or-int/2addr v14, v13

    .line 311
    add-int/lit8 v15, v15, 0xd

    .line 312
    .line 313
    move/from16 v13, v16

    .line 314
    .line 315
    goto :goto_9

    .line 316
    :cond_13
    shl-int/2addr v13, v15

    .line 317
    or-int/2addr v14, v13

    .line 318
    move/from16 v13, v16

    .line 319
    .line 320
    :cond_14
    add-int v15, v14, v12

    .line 321
    .line 322
    add-int/2addr v15, v4

    .line 323
    add-int v16, v4, v4

    .line 324
    .line 325
    add-int v16, v16, v7

    .line 326
    .line 327
    new-array v7, v15, [I

    .line 328
    .line 329
    move v15, v12

    .line 330
    move v12, v9

    .line 331
    move v9, v15

    .line 332
    move-object v15, v7

    .line 333
    move v7, v4

    .line 334
    move v4, v13

    .line 335
    move v13, v10

    .line 336
    move/from16 v10, v16

    .line 337
    .line 338
    move/from16 v16, v14

    .line 339
    .line 340
    :goto_a
    sget-object v14, Liw/r7;->k:Lsun/misc/Unsafe;

    .line 341
    .line 342
    iget-object v3, v0, Liw/c8;->c:[Ljava/lang/Object;

    .line 343
    .line 344
    iget-object v8, v0, Liw/c8;->a:Liw/k5;

    .line 345
    .line 346
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 347
    .line 348
    .line 349
    move-result-object v8

    .line 350
    add-int v9, v16, v9

    .line 351
    .line 352
    add-int v6, v11, v11

    .line 353
    .line 354
    mul-int/lit8 v11, v11, 0x3

    .line 355
    .line 356
    new-array v11, v11, [I

    .line 357
    .line 358
    new-array v6, v6, [Ljava/lang/Object;

    .line 359
    .line 360
    move/from16 v22, v9

    .line 361
    .line 362
    move/from16 v23, v16

    .line 363
    .line 364
    const/16 v20, 0x0

    .line 365
    .line 366
    const/16 v21, 0x0

    .line 367
    .line 368
    :goto_b
    if-ge v4, v2, :cond_35

    .line 369
    .line 370
    add-int/lit8 v24, v4, 0x1

    .line 371
    .line 372
    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    .line 373
    .line 374
    .line 375
    move-result v4

    .line 376
    if-lt v4, v5, :cond_16

    .line 377
    .line 378
    and-int/lit16 v4, v4, 0x1fff

    .line 379
    .line 380
    move/from16 v5, v24

    .line 381
    .line 382
    const/16 v24, 0xd

    .line 383
    .line 384
    :goto_c
    add-int/lit8 v26, v5, 0x1

    .line 385
    .line 386
    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    .line 387
    .line 388
    .line 389
    move-result v5

    .line 390
    move/from16 v27, v2

    .line 391
    .line 392
    const v2, 0xd800

    .line 393
    .line 394
    .line 395
    if-lt v5, v2, :cond_15

    .line 396
    .line 397
    and-int/lit16 v2, v5, 0x1fff

    .line 398
    .line 399
    shl-int v2, v2, v24

    .line 400
    .line 401
    or-int/2addr v4, v2

    .line 402
    add-int/lit8 v24, v24, 0xd

    .line 403
    .line 404
    move/from16 v5, v26

    .line 405
    .line 406
    move/from16 v2, v27

    .line 407
    .line 408
    goto :goto_c

    .line 409
    :cond_15
    shl-int v2, v5, v24

    .line 410
    .line 411
    or-int/2addr v4, v2

    .line 412
    move/from16 v2, v26

    .line 413
    .line 414
    goto :goto_d

    .line 415
    :cond_16
    move/from16 v27, v2

    .line 416
    .line 417
    move/from16 v2, v24

    .line 418
    .line 419
    :goto_d
    add-int/lit8 v5, v2, 0x1

    .line 420
    .line 421
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    .line 422
    .line 423
    .line 424
    move-result v2

    .line 425
    move-object/from16 v24, v3

    .line 426
    .line 427
    const v3, 0xd800

    .line 428
    .line 429
    .line 430
    if-lt v2, v3, :cond_18

    .line 431
    .line 432
    and-int/lit16 v2, v2, 0x1fff

    .line 433
    .line 434
    const/16 v26, 0xd

    .line 435
    .line 436
    :goto_e
    add-int/lit8 v28, v5, 0x1

    .line 437
    .line 438
    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    .line 439
    .line 440
    .line 441
    move-result v5

    .line 442
    if-lt v5, v3, :cond_17

    .line 443
    .line 444
    and-int/lit16 v3, v5, 0x1fff

    .line 445
    .line 446
    shl-int v3, v3, v26

    .line 447
    .line 448
    or-int/2addr v2, v3

    .line 449
    add-int/lit8 v26, v26, 0xd

    .line 450
    .line 451
    move/from16 v5, v28

    .line 452
    .line 453
    const v3, 0xd800

    .line 454
    .line 455
    .line 456
    goto :goto_e

    .line 457
    :cond_17
    shl-int v3, v5, v26

    .line 458
    .line 459
    or-int/2addr v2, v3

    .line 460
    move/from16 v5, v28

    .line 461
    .line 462
    :cond_18
    and-int/lit16 v3, v2, 0x400

    .line 463
    .line 464
    if-eqz v3, :cond_19

    .line 465
    .line 466
    add-int/lit8 v3, v20, 0x1

    .line 467
    .line 468
    aput v21, v15, v20

    .line 469
    .line 470
    move/from16 v20, v3

    .line 471
    .line 472
    :cond_19
    and-int/lit16 v3, v2, 0xff

    .line 473
    .line 474
    move/from16 v26, v4

    .line 475
    .line 476
    and-int/lit16 v4, v2, 0x800

    .line 477
    .line 478
    move/from16 v28, v4

    .line 479
    .line 480
    const/16 v4, 0x33

    .line 481
    .line 482
    if-lt v3, v4, :cond_23

    .line 483
    .line 484
    add-int/lit8 v4, v5, 0x1

    .line 485
    .line 486
    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    .line 487
    .line 488
    .line 489
    move-result v5

    .line 490
    move/from16 v29, v4

    .line 491
    .line 492
    const v4, 0xd800

    .line 493
    .line 494
    .line 495
    if-lt v5, v4, :cond_1b

    .line 496
    .line 497
    and-int/lit16 v5, v5, 0x1fff

    .line 498
    .line 499
    move/from16 v33, v29

    .line 500
    .line 501
    move/from16 v29, v5

    .line 502
    .line 503
    move/from16 v5, v33

    .line 504
    .line 505
    const/16 v33, 0xd

    .line 506
    .line 507
    :goto_f
    add-int/lit8 v34, v5, 0x1

    .line 508
    .line 509
    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    .line 510
    .line 511
    .line 512
    move-result v5

    .line 513
    if-lt v5, v4, :cond_1a

    .line 514
    .line 515
    and-int/lit16 v4, v5, 0x1fff

    .line 516
    .line 517
    shl-int v4, v4, v33

    .line 518
    .line 519
    or-int v29, v29, v4

    .line 520
    .line 521
    add-int/lit8 v33, v33, 0xd

    .line 522
    .line 523
    move/from16 v5, v34

    .line 524
    .line 525
    const v4, 0xd800

    .line 526
    .line 527
    .line 528
    goto :goto_f

    .line 529
    :cond_1a
    shl-int v4, v5, v33

    .line 530
    .line 531
    or-int v5, v29, v4

    .line 532
    .line 533
    move/from16 v4, v34

    .line 534
    .line 535
    goto :goto_10

    .line 536
    :cond_1b
    move/from16 v4, v29

    .line 537
    .line 538
    :goto_10
    move/from16 v29, v4

    .line 539
    .line 540
    add-int/lit8 v4, v3, -0x33

    .line 541
    .line 542
    move/from16 v33, v5

    .line 543
    .line 544
    const/16 v5, 0x9

    .line 545
    .line 546
    if-eq v4, v5, :cond_1c

    .line 547
    .line 548
    const/16 v5, 0x11

    .line 549
    .line 550
    if-ne v4, v5, :cond_1d

    .line 551
    .line 552
    :cond_1c
    const/4 v5, 0x1

    .line 553
    goto :goto_13

    .line 554
    :cond_1d
    const/16 v5, 0xc

    .line 555
    .line 556
    if-ne v4, v5, :cond_20

    .line 557
    .line 558
    invoke-virtual {v0}, Liw/c8;->a()I

    .line 559
    .line 560
    .line 561
    move-result v4

    .line 562
    const/4 v5, 0x1

    .line 563
    if-eq v4, v5, :cond_1f

    .line 564
    .line 565
    if-eqz v28, :cond_1e

    .line 566
    .line 567
    goto :goto_11

    .line 568
    :cond_1e
    const/4 v4, 0x0

    .line 569
    goto :goto_14

    .line 570
    :cond_1f
    :goto_11
    add-int/lit8 v4, v10, 0x1

    .line 571
    .line 572
    div-int/lit8 v19, v21, 0x3

    .line 573
    .line 574
    add-int v19, v19, v19

    .line 575
    .line 576
    add-int/lit8 v19, v19, 0x1

    .line 577
    .line 578
    aget-object v10, v24, v10

    .line 579
    .line 580
    aput-object v10, v6, v19

    .line 581
    .line 582
    :goto_12
    move v10, v4

    .line 583
    :cond_20
    move/from16 v4, v28

    .line 584
    .line 585
    goto :goto_14

    .line 586
    :goto_13
    add-int/lit8 v4, v10, 0x1

    .line 587
    .line 588
    div-int/lit8 v19, v21, 0x3

    .line 589
    .line 590
    add-int v19, v19, v19

    .line 591
    .line 592
    add-int/lit8 v30, v19, 0x1

    .line 593
    .line 594
    aget-object v5, v24, v10

    .line 595
    .line 596
    aput-object v5, v6, v30

    .line 597
    .line 598
    goto :goto_12

    .line 599
    :goto_14
    add-int v5, v33, v33

    .line 600
    .line 601
    move/from16 v28, v4

    .line 602
    .line 603
    aget-object v4, v24, v5

    .line 604
    .line 605
    move/from16 v30, v5

    .line 606
    .line 607
    instance-of v5, v4, Ljava/lang/reflect/Field;

    .line 608
    .line 609
    if-eqz v5, :cond_21

    .line 610
    .line 611
    check-cast v4, Ljava/lang/reflect/Field;

    .line 612
    .line 613
    goto :goto_15

    .line 614
    :cond_21
    check-cast v4, Ljava/lang/String;

    .line 615
    .line 616
    invoke-static {v8, v4}, Liw/r7;->y(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 617
    .line 618
    .line 619
    move-result-object v4

    .line 620
    aput-object v4, v24, v30

    .line 621
    .line 622
    add-int/lit8 v5, v22, 0x1

    .line 623
    .line 624
    aput v21, v15, v22

    .line 625
    .line 626
    move/from16 v22, v5

    .line 627
    .line 628
    :goto_15
    invoke-virtual {v14, v4}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    .line 629
    .line 630
    .line 631
    move-result-wide v4

    .line 632
    long-to-int v4, v4

    .line 633
    add-int/lit8 v5, v30, 0x1

    .line 634
    .line 635
    move/from16 v30, v4

    .line 636
    .line 637
    aget-object v4, v24, v5

    .line 638
    .line 639
    move/from16 v31, v5

    .line 640
    .line 641
    instance-of v5, v4, Ljava/lang/reflect/Field;

    .line 642
    .line 643
    if-eqz v5, :cond_22

    .line 644
    .line 645
    check-cast v4, Ljava/lang/reflect/Field;

    .line 646
    .line 647
    goto :goto_16

    .line 648
    :cond_22
    check-cast v4, Ljava/lang/String;

    .line 649
    .line 650
    invoke-static {v8, v4}, Liw/r7;->y(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 651
    .line 652
    .line 653
    move-result-object v4

    .line 654
    aput-object v4, v24, v31

    .line 655
    .line 656
    :goto_16
    invoke-virtual {v14, v4}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    .line 657
    .line 658
    .line 659
    move-result-wide v4

    .line 660
    long-to-int v4, v4

    .line 661
    move-object/from16 v32, v1

    .line 662
    .line 663
    move v1, v3

    .line 664
    move/from16 v5, v29

    .line 665
    .line 666
    move/from16 v31, v30

    .line 667
    .line 668
    const/4 v3, 0x0

    .line 669
    const v25, 0xd800

    .line 670
    .line 671
    .line 672
    move-object/from16 v29, v6

    .line 673
    .line 674
    move/from16 v30, v7

    .line 675
    .line 676
    move-object v6, v8

    .line 677
    move v8, v4

    .line 678
    move/from16 v4, v28

    .line 679
    .line 680
    goto/16 :goto_22

    .line 681
    .line 682
    :cond_23
    add-int/lit8 v4, v10, 0x1

    .line 683
    .line 684
    aget-object v29, v24, v10

    .line 685
    .line 686
    move/from16 v33, v4

    .line 687
    .line 688
    move-object/from16 v4, v29

    .line 689
    .line 690
    check-cast v4, Ljava/lang/String;

    .line 691
    .line 692
    invoke-static {v8, v4}, Liw/r7;->y(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 693
    .line 694
    .line 695
    move-result-object v4

    .line 696
    move-object/from16 v29, v6

    .line 697
    .line 698
    const/16 v6, 0x9

    .line 699
    .line 700
    if-eq v3, v6, :cond_24

    .line 701
    .line 702
    const/16 v6, 0x11

    .line 703
    .line 704
    if-ne v3, v6, :cond_25

    .line 705
    .line 706
    :cond_24
    move/from16 v30, v7

    .line 707
    .line 708
    const/4 v7, 0x1

    .line 709
    goto/16 :goto_1c

    .line 710
    .line 711
    :cond_25
    const/16 v6, 0x1b

    .line 712
    .line 713
    if-eq v3, v6, :cond_2d

    .line 714
    .line 715
    const/16 v6, 0x31

    .line 716
    .line 717
    if-ne v3, v6, :cond_26

    .line 718
    .line 719
    add-int/lit8 v10, v10, 0x2

    .line 720
    .line 721
    move/from16 v30, v7

    .line 722
    .line 723
    const/4 v7, 0x1

    .line 724
    goto/16 :goto_1b

    .line 725
    .line 726
    :cond_26
    const/16 v6, 0xc

    .line 727
    .line 728
    if-eq v3, v6, :cond_2a

    .line 729
    .line 730
    const/16 v6, 0x1e

    .line 731
    .line 732
    if-eq v3, v6, :cond_2a

    .line 733
    .line 734
    const/16 v6, 0x2c

    .line 735
    .line 736
    if-ne v3, v6, :cond_27

    .line 737
    .line 738
    goto :goto_18

    .line 739
    :cond_27
    const/16 v6, 0x32

    .line 740
    .line 741
    if-ne v3, v6, :cond_29

    .line 742
    .line 743
    add-int/lit8 v6, v10, 0x2

    .line 744
    .line 745
    add-int/lit8 v30, v23, 0x1

    .line 746
    .line 747
    aput v21, v15, v23

    .line 748
    .line 749
    div-int/lit8 v23, v21, 0x3

    .line 750
    .line 751
    aget-object v31, v24, v33

    .line 752
    .line 753
    add-int v23, v23, v23

    .line 754
    .line 755
    aput-object v31, v29, v23

    .line 756
    .line 757
    if-eqz v28, :cond_28

    .line 758
    .line 759
    add-int/lit8 v23, v23, 0x1

    .line 760
    .line 761
    add-int/lit8 v10, v10, 0x3

    .line 762
    .line 763
    aget-object v6, v24, v6

    .line 764
    .line 765
    aput-object v6, v29, v23

    .line 766
    .line 767
    move-object v6, v8

    .line 768
    move/from16 v23, v30

    .line 769
    .line 770
    :goto_17
    move/from16 v30, v7

    .line 771
    .line 772
    goto :goto_1e

    .line 773
    :cond_28
    move v10, v6

    .line 774
    move-object v6, v8

    .line 775
    move/from16 v23, v30

    .line 776
    .line 777
    const/16 v28, 0x0

    .line 778
    .line 779
    goto :goto_17

    .line 780
    :cond_29
    move/from16 v30, v7

    .line 781
    .line 782
    const/4 v7, 0x1

    .line 783
    goto :goto_1d

    .line 784
    :cond_2a
    :goto_18
    invoke-virtual {v0}, Liw/c8;->a()I

    .line 785
    .line 786
    .line 787
    move-result v6

    .line 788
    move/from16 v30, v7

    .line 789
    .line 790
    const/4 v7, 0x1

    .line 791
    if-eq v6, v7, :cond_2c

    .line 792
    .line 793
    if-eqz v28, :cond_2b

    .line 794
    .line 795
    goto :goto_19

    .line 796
    :cond_2b
    move-object v6, v8

    .line 797
    move/from16 v10, v33

    .line 798
    .line 799
    const/16 v28, 0x0

    .line 800
    .line 801
    goto :goto_1e

    .line 802
    :cond_2c
    :goto_19
    add-int/lit8 v10, v10, 0x2

    .line 803
    .line 804
    div-int/lit8 v6, v21, 0x3

    .line 805
    .line 806
    add-int/2addr v6, v6

    .line 807
    add-int/2addr v6, v7

    .line 808
    aget-object v19, v24, v33

    .line 809
    .line 810
    aput-object v19, v29, v6

    .line 811
    .line 812
    :goto_1a
    move-object v6, v8

    .line 813
    goto :goto_1e

    .line 814
    :cond_2d
    move/from16 v30, v7

    .line 815
    .line 816
    const/4 v7, 0x1

    .line 817
    add-int/lit8 v10, v10, 0x2

    .line 818
    .line 819
    :goto_1b
    div-int/lit8 v6, v21, 0x3

    .line 820
    .line 821
    add-int/2addr v6, v6

    .line 822
    add-int/2addr v6, v7

    .line 823
    aget-object v19, v24, v33

    .line 824
    .line 825
    aput-object v19, v29, v6

    .line 826
    .line 827
    goto :goto_1a

    .line 828
    :goto_1c
    div-int/lit8 v6, v21, 0x3

    .line 829
    .line 830
    add-int/2addr v6, v6

    .line 831
    add-int/2addr v6, v7

    .line 832
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    .line 833
    .line 834
    .line 835
    move-result-object v10

    .line 836
    aput-object v10, v29, v6

    .line 837
    .line 838
    :goto_1d
    move-object v6, v8

    .line 839
    move/from16 v10, v33

    .line 840
    .line 841
    :goto_1e
    invoke-virtual {v14, v4}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    .line 842
    .line 843
    .line 844
    move-result-wide v7

    .line 845
    long-to-int v4, v7

    .line 846
    and-int/lit16 v7, v2, 0x1000

    .line 847
    .line 848
    const v8, 0xfffff

    .line 849
    .line 850
    .line 851
    if-eqz v7, :cond_31

    .line 852
    .line 853
    const/16 v7, 0x11

    .line 854
    .line 855
    if-gt v3, v7, :cond_31

    .line 856
    .line 857
    add-int/lit8 v7, v5, 0x1

    .line 858
    .line 859
    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    .line 860
    .line 861
    .line 862
    move-result v5

    .line 863
    const v8, 0xd800

    .line 864
    .line 865
    .line 866
    if-lt v5, v8, :cond_2f

    .line 867
    .line 868
    and-int/lit16 v5, v5, 0x1fff

    .line 869
    .line 870
    const/16 v25, 0xd

    .line 871
    .line 872
    :goto_1f
    add-int/lit8 v31, v7, 0x1

    .line 873
    .line 874
    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    .line 875
    .line 876
    .line 877
    move-result v7

    .line 878
    if-lt v7, v8, :cond_2e

    .line 879
    .line 880
    and-int/lit16 v7, v7, 0x1fff

    .line 881
    .line 882
    shl-int v7, v7, v25

    .line 883
    .line 884
    or-int/2addr v5, v7

    .line 885
    add-int/lit8 v25, v25, 0xd

    .line 886
    .line 887
    move/from16 v7, v31

    .line 888
    .line 889
    goto :goto_1f

    .line 890
    :cond_2e
    shl-int v7, v7, v25

    .line 891
    .line 892
    or-int/2addr v5, v7

    .line 893
    move/from16 v7, v31

    .line 894
    .line 895
    :cond_2f
    add-int v25, v30, v30

    .line 896
    .line 897
    div-int/lit8 v31, v5, 0x20

    .line 898
    .line 899
    add-int v31, v31, v25

    .line 900
    .line 901
    aget-object v8, v24, v31

    .line 902
    .line 903
    move-object/from16 v32, v1

    .line 904
    .line 905
    instance-of v1, v8, Ljava/lang/reflect/Field;

    .line 906
    .line 907
    if-eqz v1, :cond_30

    .line 908
    .line 909
    check-cast v8, Ljava/lang/reflect/Field;

    .line 910
    .line 911
    :goto_20
    move v1, v3

    .line 912
    move/from16 v31, v4

    .line 913
    .line 914
    goto :goto_21

    .line 915
    :cond_30
    check-cast v8, Ljava/lang/String;

    .line 916
    .line 917
    invoke-static {v6, v8}, Liw/r7;->y(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 918
    .line 919
    .line 920
    move-result-object v8

    .line 921
    aput-object v8, v24, v31

    .line 922
    .line 923
    goto :goto_20

    .line 924
    :goto_21
    invoke-virtual {v14, v8}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    .line 925
    .line 926
    .line 927
    move-result-wide v3

    .line 928
    long-to-int v4, v3

    .line 929
    rem-int/lit8 v5, v5, 0x20

    .line 930
    .line 931
    move v8, v4

    .line 932
    move v3, v5

    .line 933
    move v5, v7

    .line 934
    move/from16 v4, v28

    .line 935
    .line 936
    const v25, 0xd800

    .line 937
    .line 938
    .line 939
    goto :goto_22

    .line 940
    :cond_31
    move-object/from16 v32, v1

    .line 941
    .line 942
    move v1, v3

    .line 943
    move/from16 v31, v4

    .line 944
    .line 945
    const v25, 0xd800

    .line 946
    .line 947
    .line 948
    move/from16 v4, v28

    .line 949
    .line 950
    const/4 v3, 0x0

    .line 951
    :goto_22
    add-int/lit8 v7, v21, 0x1

    .line 952
    .line 953
    aput v26, v11, v21

    .line 954
    .line 955
    add-int/lit8 v26, v21, 0x2

    .line 956
    .line 957
    move/from16 v28, v1

    .line 958
    .line 959
    and-int/lit16 v1, v2, 0x200

    .line 960
    .line 961
    if-eqz v1, :cond_32

    .line 962
    .line 963
    const/high16 v1, 0x20000000

    .line 964
    .line 965
    goto :goto_23

    .line 966
    :cond_32
    const/4 v1, 0x0

    .line 967
    :goto_23
    and-int/lit16 v2, v2, 0x100

    .line 968
    .line 969
    if-eqz v2, :cond_33

    .line 970
    .line 971
    const/high16 v2, 0x10000000

    .line 972
    .line 973
    goto :goto_24

    .line 974
    :cond_33
    const/4 v2, 0x0

    .line 975
    :goto_24
    if-eqz v4, :cond_34

    .line 976
    .line 977
    const/high16 v4, -0x80000000

    .line 978
    .line 979
    goto :goto_25

    .line 980
    :cond_34
    const/4 v4, 0x0

    .line 981
    :goto_25
    shl-int/lit8 v28, v28, 0x14

    .line 982
    .line 983
    or-int/2addr v1, v2

    .line 984
    or-int/2addr v1, v4

    .line 985
    or-int v1, v1, v28

    .line 986
    .line 987
    or-int v1, v1, v31

    .line 988
    .line 989
    aput v1, v11, v7

    .line 990
    .line 991
    add-int/lit8 v21, v21, 0x3

    .line 992
    .line 993
    shl-int/lit8 v1, v3, 0x14

    .line 994
    .line 995
    or-int/2addr v1, v8

    .line 996
    aput v1, v11, v26

    .line 997
    .line 998
    move v4, v5

    .line 999
    move-object v8, v6

    .line 1000
    move-object/from16 v3, v24

    .line 1001
    .line 1002
    move/from16 v5, v25

    .line 1003
    .line 1004
    move/from16 v2, v27

    .line 1005
    .line 1006
    move-object/from16 v6, v29

    .line 1007
    .line 1008
    move/from16 v7, v30

    .line 1009
    .line 1010
    move-object/from16 v1, v32

    .line 1011
    .line 1012
    goto/16 :goto_b

    .line 1013
    .line 1014
    :cond_35
    move-object/from16 v29, v6

    .line 1015
    .line 1016
    new-instance v1, Liw/r7;

    .line 1017
    .line 1018
    iget-object v14, v0, Liw/c8;->a:Liw/k5;

    .line 1019
    .line 1020
    move-object/from16 v18, p1

    .line 1021
    .line 1022
    move-object/from16 v19, p2

    .line 1023
    .line 1024
    move/from16 v17, v9

    .line 1025
    .line 1026
    move-object v10, v11

    .line 1027
    move-object/from16 v11, v29

    .line 1028
    .line 1029
    move-object v9, v1

    .line 1030
    invoke-direct/range {v9 .. v19}, Liw/r7;-><init>([I[Ljava/lang/Object;IILiw/k5;[IIILiw/a0;Liw/a0;)V

    .line 1031
    .line 1032
    .line 1033
    return-object v9

    .line 1034
    :cond_36
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1035
    .line 1036
    .line 1037
    new-instance v0, Ljava/lang/ClassCastException;

    .line 1038
    .line 1039
    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    .line 1040
    .line 1041
    .line 1042
    throw v0
.end method

.method public static y(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 6

    .line 1
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 2
    .line 3
    .line 4
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5
    return-object p0

    .line 6
    :catch_0
    move-exception v0

    .line 7
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    array-length v2, v1

    .line 12
    const/4 v3, 0x0

    .line 13
    :goto_0
    if-ge v3, v2, :cond_1

    .line 14
    .line 15
    aget-object v4, v1, v3

    .line 16
    .line 17
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v5

    .line 21
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v5

    .line 25
    if-eqz v5, :cond_0

    .line 26
    .line 27
    return-object v4

    .line 28
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_1
    new-instance v2, Ljava/lang/RuntimeException;

    .line 32
    .line 33
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v3

    .line 45
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    add-int/lit8 v3, v3, 0xb

    .line 50
    .line 51
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 52
    .line 53
    .line 54
    move-result v4

    .line 55
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v5

    .line 59
    add-int/2addr v3, v4

    .line 60
    add-int/lit8 v3, v3, 0x1d

    .line 61
    .line 62
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 63
    .line 64
    .line 65
    move-result v4

    .line 66
    new-instance v5, Ljava/lang/StringBuilder;

    .line 67
    .line 68
    add-int/2addr v3, v4

    .line 69
    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 70
    .line 71
    .line 72
    const-string v3, "Field "

    .line 73
    .line 74
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    const-string p1, " for "

    .line 81
    .line 82
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    .line 87
    .line 88
    const-string p0, " not found. Known fields are "

    .line 89
    .line 90
    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    .line 92
    .line 93
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    invoke-direct {v2, p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 101
    .line 102
    .line 103
    throw v2
.end method


# virtual methods
.method public final A(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 6

    .line 1
    iget-object v0, p0, Liw/r7;->a:[I

    .line 2
    .line 3
    aget v1, v0, p1

    .line 4
    .line 5
    invoke-virtual {p0, p3, v1, p1}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 6
    .line 7
    .line 8
    move-result v2

    .line 9
    if-nez v2, :cond_0

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    invoke-virtual {p0, p1}, Liw/r7;->j(I)I

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    const v3, 0xfffff

    .line 17
    .line 18
    .line 19
    and-int/2addr v2, v3

    .line 20
    sget-object v3, Liw/r7;->k:Lsun/misc/Unsafe;

    .line 21
    .line 22
    int-to-long v4, v2

    .line 23
    invoke-virtual {v3, p3, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    if-eqz v2, :cond_4

    .line 28
    .line 29
    invoke-virtual {p0, p1}, Liw/r7;->B(I)Liw/e8;

    .line 30
    .line 31
    .line 32
    move-result-object p3

    .line 33
    invoke-virtual {p0, p2, v1, p1}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    if-nez v0, :cond_2

    .line 38
    .line 39
    invoke-static {v2}, Liw/r7;->l(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    if-nez v0, :cond_1

    .line 44
    .line 45
    invoke-virtual {v3, p2, v4, v5, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_1
    invoke-interface {p3}, Liw/e8;->c()Liw/o6;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-interface {p3, v0, v2}, Liw/e8;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v3, p2, v4, v5, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    :goto_0
    invoke-virtual {p0, p2, v1, p1}, Liw/r7;->u(Ljava/lang/Object;II)V

    .line 60
    .line 61
    .line 62
    return-void

    .line 63
    :cond_2
    invoke-virtual {v3, p2, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-static {p0}, Liw/r7;->l(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    move-result p1

    .line 71
    if-nez p1, :cond_3

    .line 72
    .line 73
    invoke-interface {p3}, Liw/e8;->c()Liw/o6;

    .line 74
    .line 75
    .line 76
    move-result-object p1

    .line 77
    invoke-interface {p3, p1, p0}, Liw/e8;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v3, p2, v4, v5, p1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 81
    .line 82
    .line 83
    move-object p0, p1

    .line 84
    :cond_3
    invoke-interface {p3, p0, v2}, Liw/e8;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 85
    .line 86
    .line 87
    return-void

    .line 88
    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 89
    .line 90
    aget p1, v0, p1

    .line 91
    .line 92
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object p2

    .line 96
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object p3

    .line 100
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    .line 101
    .line 102
    .line 103
    move-result p3

    .line 104
    add-int/lit8 p3, p3, 0x26

    .line 105
    .line 106
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    .line 107
    .line 108
    .line 109
    move-result v0

    .line 110
    new-instance v1, Ljava/lang/StringBuilder;

    .line 111
    .line 112
    add-int/2addr p3, v0

    .line 113
    invoke-direct {v1, p3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 114
    .line 115
    .line 116
    const-string p3, "Source subfield "

    .line 117
    .line 118
    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 122
    .line 123
    .line 124
    const-string p1, " is present but null: "

    .line 125
    .line 126
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    .line 128
    .line 129
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 130
    .line 131
    .line 132
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object p1

    .line 136
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 137
    .line 138
    .line 139
    throw p0
.end method

.method public final B(I)Liw/e8;
    .locals 2

    .line 1
    div-int/lit8 p1, p1, 0x3

    .line 2
    .line 3
    add-int/2addr p1, p1

    .line 4
    iget-object p0, p0, Liw/r7;->b:[Ljava/lang/Object;

    .line 5
    .line 6
    aget-object v0, p0, p1

    .line 7
    .line 8
    check-cast v0, Liw/e8;

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    return-object v0

    .line 13
    :cond_0
    add-int/lit8 v0, p1, 0x1

    .line 14
    .line 15
    sget-object v1, Liw/z7;->c:Liw/z7;

    .line 16
    .line 17
    aget-object v0, p0, v0

    .line 18
    .line 19
    check-cast v0, Ljava/lang/Class;

    .line 20
    .line 21
    invoke-virtual {v1, v0}, Liw/z7;->a(Ljava/lang/Class;)Liw/e8;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    aput-object v0, p0, p1

    .line 26
    .line 27
    return-object v0
.end method

.method public final C(I)Ljava/lang/Object;
    .locals 0

    .line 1
    div-int/lit8 p1, p1, 0x3

    .line 2
    .line 3
    iget-object p0, p0, Liw/r7;->b:[Ljava/lang/Object;

    .line 4
    .line 5
    add-int/2addr p1, p1

    .line 6
    aget-object p0, p0, p1

    .line 7
    .line 8
    return-object p0
.end method

.method public final D(I)Liw/ob;
    .locals 0

    .line 1
    div-int/lit8 p1, p1, 0x3

    .line 2
    .line 3
    add-int/2addr p1, p1

    .line 4
    add-int/lit8 p1, p1, 0x1

    .line 5
    .line 6
    iget-object p0, p0, Liw/r7;->b:[Ljava/lang/Object;

    .line 7
    .line 8
    aget-object p0, p0, p1

    .line 9
    .line 10
    check-cast p0, Liw/ob;

    .line 11
    .line 12
    return-object p0
.end method

.method public final E(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 1
    invoke-virtual {p0, p1}, Liw/r7;->B(I)Liw/e8;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0, p1}, Liw/r7;->j(I)I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const v2, 0xfffff

    .line 10
    .line 11
    .line 12
    and-int/2addr v1, v2

    .line 13
    invoke-virtual {p0, p1, p2}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    if-nez p0, :cond_0

    .line 18
    .line 19
    invoke-interface {v0}, Liw/e8;->c()Liw/o6;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0

    .line 24
    :cond_0
    int-to-long p0, v1

    .line 25
    sget-object v1, Liw/r7;->k:Lsun/misc/Unsafe;

    .line 26
    .line 27
    invoke-virtual {v1, p2, p0, p1}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-static {p0}, Liw/r7;->l(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    if-eqz p1, :cond_1

    .line 36
    .line 37
    return-object p0

    .line 38
    :cond_1
    invoke-interface {v0}, Liw/e8;->c()Liw/o6;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    if-eqz p0, :cond_2

    .line 43
    .line 44
    invoke-interface {v0, p1, p0}, Liw/e8;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    :cond_2
    return-object p1
.end method

.method public final F(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    .line 1
    sget-object v0, Liw/r7;->k:Lsun/misc/Unsafe;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Liw/r7;->j(I)I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const v2, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr v1, v2

    .line 11
    int-to-long v1, v1

    .line 12
    invoke-virtual {v0, p2, v1, v2, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1, p2}, Liw/r7;->s(ILjava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final G(Ljava/lang/Object;II)Ljava/lang/Object;
    .locals 3

    .line 1
    invoke-virtual {p0, p3}, Liw/r7;->B(I)Liw/e8;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0, p1, p2, p3}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 6
    .line 7
    .line 8
    move-result p2

    .line 9
    if-nez p2, :cond_0

    .line 10
    .line 11
    invoke-interface {v0}, Liw/e8;->c()Liw/o6;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0

    .line 16
    :cond_0
    sget-object p2, Liw/r7;->k:Lsun/misc/Unsafe;

    .line 17
    .line 18
    invoke-virtual {p0, p3}, Liw/r7;->j(I)I

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    const p3, 0xfffff

    .line 23
    .line 24
    .line 25
    and-int/2addr p0, p3

    .line 26
    int-to-long v1, p0

    .line 27
    invoke-virtual {p2, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-static {p0}, Liw/r7;->l(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    if-eqz p1, :cond_1

    .line 36
    .line 37
    return-object p0

    .line 38
    :cond_1
    invoke-interface {v0}, Liw/e8;->c()Liw/o6;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    if-eqz p0, :cond_2

    .line 43
    .line 44
    invoke-interface {v0, p1, p0}, Liw/e8;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    :cond_2
    return-object p1
.end method

.method public final H(Ljava/lang/Object;IILjava/lang/Object;)V
    .locals 3

    .line 1
    sget-object v0, Liw/r7;->k:Lsun/misc/Unsafe;

    .line 2
    .line 3
    invoke-virtual {p0, p3}, Liw/r7;->j(I)I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const v2, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr v1, v2

    .line 11
    int-to-long v1, v1

    .line 12
    invoke-virtual {v0, p1, v1, v2, p4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1, p2, p3}, Liw/r7;->u(Ljava/lang/Object;II)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final a(Liw/o6;)I
    .locals 8

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    move v2, v1

    .line 4
    :goto_0
    iget-object v3, p0, Liw/r7;->a:[I

    .line 5
    .line 6
    array-length v3, v3

    .line 7
    const v4, 0xfffff

    .line 8
    .line 9
    .line 10
    if-ge v1, v3, :cond_4

    .line 11
    .line 12
    invoke-virtual {p0, v1}, Liw/r7;->j(I)I

    .line 13
    .line 14
    .line 15
    move-result v3

    .line 16
    invoke-static {v3}, Liw/r7;->k(I)I

    .line 17
    .line 18
    .line 19
    move-result v5

    .line 20
    const/16 v6, 0x32

    .line 21
    .line 22
    if-le v5, v6, :cond_0

    .line 23
    .line 24
    const/16 v6, 0x45

    .line 25
    .line 26
    if-lt v5, v6, :cond_3

    .line 27
    .line 28
    :cond_0
    and-int/2addr v3, v4

    .line 29
    int-to-long v3, v3

    .line 30
    const/16 v6, 0x25

    .line 31
    .line 32
    const/16 v7, 0x20

    .line 33
    .line 34
    packed-switch v5, :pswitch_data_0

    .line 35
    .line 36
    .line 37
    goto/16 :goto_5

    .line 38
    .line 39
    :pswitch_0
    mul-int/lit8 v2, v2, 0x35

    .line 40
    .line 41
    invoke-static {p1, v3, v4}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object v3

    .line 45
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    :goto_1
    add-int/2addr v2, v3

    .line 50
    goto/16 :goto_5

    .line 51
    .line 52
    :pswitch_1
    mul-int/lit8 v2, v2, 0x35

    .line 53
    .line 54
    invoke-static {p1, v3, v4}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v3

    .line 58
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    .line 59
    .line 60
    .line 61
    move-result v3

    .line 62
    goto :goto_1

    .line 63
    :pswitch_2
    mul-int/lit8 v2, v2, 0x35

    .line 64
    .line 65
    invoke-static {p1, v3, v4}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v3

    .line 69
    if-eqz v3, :cond_1

    .line 70
    .line 71
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    .line 72
    .line 73
    .line 74
    move-result v6

    .line 75
    :cond_1
    :goto_2
    add-int/2addr v2, v6

    .line 76
    goto/16 :goto_5

    .line 77
    .line 78
    :pswitch_3
    mul-int/lit8 v2, v2, 0x35

    .line 79
    .line 80
    invoke-static {p1, v3, v4}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 81
    .line 82
    .line 83
    move-result-wide v3

    .line 84
    sget-object v5, Liw/s6;->a:[B

    .line 85
    .line 86
    :goto_3
    ushr-long v5, v3, v7

    .line 87
    .line 88
    xor-long/2addr v3, v5

    .line 89
    long-to-int v3, v3

    .line 90
    :goto_4
    add-int/2addr v2, v3

    .line 91
    goto/16 :goto_5

    .line 92
    .line 93
    :pswitch_4
    mul-int/lit8 v2, v2, 0x35

    .line 94
    .line 95
    invoke-static {p1, v3, v4}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 96
    .line 97
    .line 98
    move-result v3

    .line 99
    goto :goto_1

    .line 100
    :pswitch_5
    mul-int/lit8 v2, v2, 0x35

    .line 101
    .line 102
    invoke-static {p1, v3, v4}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 103
    .line 104
    .line 105
    move-result-wide v3

    .line 106
    sget-object v5, Liw/s6;->a:[B

    .line 107
    .line 108
    goto :goto_3

    .line 109
    :pswitch_6
    mul-int/lit8 v2, v2, 0x35

    .line 110
    .line 111
    invoke-static {p1, v3, v4}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 112
    .line 113
    .line 114
    move-result v3

    .line 115
    goto :goto_1

    .line 116
    :pswitch_7
    mul-int/lit8 v2, v2, 0x35

    .line 117
    .line 118
    invoke-static {p1, v3, v4}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 119
    .line 120
    .line 121
    move-result v3

    .line 122
    goto :goto_1

    .line 123
    :pswitch_8
    mul-int/lit8 v2, v2, 0x35

    .line 124
    .line 125
    invoke-static {p1, v3, v4}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 126
    .line 127
    .line 128
    move-result v3

    .line 129
    goto :goto_1

    .line 130
    :pswitch_9
    mul-int/lit8 v2, v2, 0x35

    .line 131
    .line 132
    invoke-static {p1, v3, v4}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    move-result-object v3

    .line 136
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    .line 137
    .line 138
    .line 139
    move-result v3

    .line 140
    goto :goto_1

    .line 141
    :pswitch_a
    mul-int/lit8 v2, v2, 0x35

    .line 142
    .line 143
    invoke-static {p1, v3, v4}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 144
    .line 145
    .line 146
    move-result-object v3

    .line 147
    if-eqz v3, :cond_1

    .line 148
    .line 149
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    .line 150
    .line 151
    .line 152
    move-result v6

    .line 153
    goto :goto_2

    .line 154
    :pswitch_b
    mul-int/lit8 v2, v2, 0x35

    .line 155
    .line 156
    invoke-static {p1, v3, v4}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 157
    .line 158
    .line 159
    move-result-object v3

    .line 160
    check-cast v3, Ljava/lang/String;

    .line 161
    .line 162
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    .line 163
    .line 164
    .line 165
    move-result v3

    .line 166
    goto :goto_1

    .line 167
    :pswitch_c
    mul-int/lit8 v2, v2, 0x35

    .line 168
    .line 169
    sget-object v5, Liw/w8;->c:Liw/u8;

    .line 170
    .line 171
    invoke-virtual {v5, p1, v3, v4}, Liw/u8;->b(Ljava/lang/Object;J)Z

    .line 172
    .line 173
    .line 174
    move-result v3

    .line 175
    sget-object v4, Liw/s6;->a:[B

    .line 176
    .line 177
    if-eqz v3, :cond_2

    .line 178
    .line 179
    const/16 v3, 0x4cf

    .line 180
    .line 181
    goto :goto_4

    .line 182
    :cond_2
    const/16 v3, 0x4d5

    .line 183
    .line 184
    goto :goto_4

    .line 185
    :pswitch_d
    mul-int/lit8 v2, v2, 0x35

    .line 186
    .line 187
    invoke-static {p1, v3, v4}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 188
    .line 189
    .line 190
    move-result v3

    .line 191
    goto/16 :goto_1

    .line 192
    .line 193
    :pswitch_e
    mul-int/lit8 v2, v2, 0x35

    .line 194
    .line 195
    invoke-static {p1, v3, v4}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 196
    .line 197
    .line 198
    move-result-wide v3

    .line 199
    sget-object v5, Liw/s6;->a:[B

    .line 200
    .line 201
    goto :goto_3

    .line 202
    :pswitch_f
    mul-int/lit8 v2, v2, 0x35

    .line 203
    .line 204
    invoke-static {p1, v3, v4}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 205
    .line 206
    .line 207
    move-result v3

    .line 208
    goto/16 :goto_1

    .line 209
    .line 210
    :pswitch_10
    mul-int/lit8 v2, v2, 0x35

    .line 211
    .line 212
    invoke-static {p1, v3, v4}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 213
    .line 214
    .line 215
    move-result-wide v3

    .line 216
    sget-object v5, Liw/s6;->a:[B

    .line 217
    .line 218
    goto/16 :goto_3

    .line 219
    .line 220
    :pswitch_11
    mul-int/lit8 v2, v2, 0x35

    .line 221
    .line 222
    invoke-static {p1, v3, v4}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 223
    .line 224
    .line 225
    move-result-wide v3

    .line 226
    sget-object v5, Liw/s6;->a:[B

    .line 227
    .line 228
    goto/16 :goto_3

    .line 229
    .line 230
    :pswitch_12
    mul-int/lit8 v2, v2, 0x35

    .line 231
    .line 232
    sget-object v5, Liw/w8;->c:Liw/u8;

    .line 233
    .line 234
    invoke-virtual {v5, p1, v3, v4}, Liw/u8;->d(Ljava/lang/Object;J)F

    .line 235
    .line 236
    .line 237
    move-result v3

    .line 238
    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 239
    .line 240
    .line 241
    move-result v3

    .line 242
    goto/16 :goto_1

    .line 243
    .line 244
    :pswitch_13
    mul-int/lit8 v2, v2, 0x35

    .line 245
    .line 246
    sget-object v5, Liw/w8;->c:Liw/u8;

    .line 247
    .line 248
    invoke-virtual {v5, p1, v3, v4}, Liw/u8;->f(Ljava/lang/Object;J)D

    .line 249
    .line 250
    .line 251
    move-result-wide v3

    .line 252
    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    .line 253
    .line 254
    .line 255
    move-result-wide v3

    .line 256
    sget-object v5, Liw/s6;->a:[B

    .line 257
    .line 258
    goto/16 :goto_3

    .line 259
    .line 260
    :cond_3
    :goto_5
    add-int/lit8 v1, v1, 0x3

    .line 261
    .line 262
    goto/16 :goto_0

    .line 263
    .line 264
    :cond_4
    iget v1, p0, Liw/r7;->h:I

    .line 265
    .line 266
    :goto_6
    iget-object v3, p0, Liw/r7;->f:[I

    .line 267
    .line 268
    array-length v5, v3

    .line 269
    if-ge v1, v5, :cond_6

    .line 270
    .line 271
    aget v3, v3, v1

    .line 272
    .line 273
    invoke-virtual {p0, p1, v0, v3}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 274
    .line 275
    .line 276
    move-result v5

    .line 277
    if-nez v5, :cond_5

    .line 278
    .line 279
    mul-int/lit8 v2, v2, 0x35

    .line 280
    .line 281
    invoke-virtual {p0, v3}, Liw/r7;->j(I)I

    .line 282
    .line 283
    .line 284
    move-result v3

    .line 285
    and-int/2addr v3, v4

    .line 286
    int-to-long v5, v3

    .line 287
    invoke-static {p1, v5, v6}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 288
    .line 289
    .line 290
    move-result-object v3

    .line 291
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    .line 292
    .line 293
    .line 294
    move-result v3

    .line 295
    add-int/2addr v3, v2

    .line 296
    move v2, v3

    .line 297
    :cond_5
    add-int/lit8 v1, v1, 0x1

    .line 298
    .line 299
    goto :goto_6

    .line 300
    :cond_6
    mul-int/lit8 v2, v2, 0x35

    .line 301
    .line 302
    iget-object p0, p1, Liw/o6;->zzc:Liw/o8;

    .line 303
    .line 304
    invoke-virtual {p0}, Liw/o8;->hashCode()I

    .line 305
    .line 306
    .line 307
    move-result p0

    .line 308
    add-int/2addr p0, v2

    .line 309
    return p0

    .line 310
    nop

    .line 311
    :pswitch_data_0
    .packed-switch 0x0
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
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final b(Liw/k5;)I
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    sget-object v6, Liw/r7;->k:Lsun/misc/Unsafe;

    .line 6
    .line 7
    const v8, 0xfffff

    .line 8
    .line 9
    .line 10
    move v3, v8

    .line 11
    const/4 v2, 0x0

    .line 12
    const/4 v4, 0x0

    .line 13
    const/4 v9, 0x0

    .line 14
    :goto_0
    iget-object v5, v0, Liw/r7;->a:[I

    .line 15
    .line 16
    array-length v10, v5

    .line 17
    if-ge v2, v10, :cond_19

    .line 18
    .line 19
    invoke-virtual {v0, v2}, Liw/r7;->j(I)I

    .line 20
    .line 21
    .line 22
    move-result v10

    .line 23
    invoke-static {v10}, Liw/r7;->k(I)I

    .line 24
    .line 25
    .line 26
    move-result v11

    .line 27
    aget v12, v5, v2

    .line 28
    .line 29
    add-int/lit8 v13, v2, 0x2

    .line 30
    .line 31
    aget v5, v5, v13

    .line 32
    .line 33
    and-int v13, v5, v8

    .line 34
    .line 35
    const/16 v14, 0x11

    .line 36
    .line 37
    const/4 v15, 0x1

    .line 38
    if-gt v11, v14, :cond_2

    .line 39
    .line 40
    if-eq v13, v3, :cond_1

    .line 41
    .line 42
    if-ne v13, v8, :cond_0

    .line 43
    .line 44
    const/4 v4, 0x0

    .line 45
    goto :goto_1

    .line 46
    :cond_0
    int-to-long v3, v13

    .line 47
    invoke-virtual {v6, v1, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 48
    .line 49
    .line 50
    move-result v3

    .line 51
    move v4, v3

    .line 52
    :goto_1
    move v3, v13

    .line 53
    :cond_1
    ushr-int/lit8 v5, v5, 0x14

    .line 54
    .line 55
    shl-int v5, v15, v5

    .line 56
    .line 57
    goto :goto_2

    .line 58
    :cond_2
    const/4 v5, 0x0

    .line 59
    :goto_2
    and-int/2addr v10, v8

    .line 60
    sget-object v13, Liw/h6;->b:Liw/h6;

    .line 61
    .line 62
    iget v13, v13, Liw/h6;->a:I

    .line 63
    .line 64
    if-lt v11, v13, :cond_3

    .line 65
    .line 66
    sget-object v13, Liw/h6;->c:Liw/h6;

    .line 67
    .line 68
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 69
    .line 70
    .line 71
    :cond_3
    int-to-long v13, v10

    .line 72
    const/16 v10, 0x3f

    .line 73
    .line 74
    const/4 v7, 0x4

    .line 75
    const/16 v8, 0x8

    .line 76
    .line 77
    packed-switch v11, :pswitch_data_0

    .line 78
    .line 79
    .line 80
    goto/16 :goto_1d

    .line 81
    .line 82
    :pswitch_0
    invoke-virtual {v0, v1, v12, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 83
    .line 84
    .line 85
    move-result v5

    .line 86
    if-eqz v5, :cond_18

    .line 87
    .line 88
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object v5

    .line 92
    check-cast v5, Liw/k5;

    .line 93
    .line 94
    invoke-virtual {v0, v2}, Liw/r7;->B(I)Liw/e8;

    .line 95
    .line 96
    .line 97
    move-result-object v7

    .line 98
    sget-object v8, Liw/f8;->a:Liw/a0;

    .line 99
    .line 100
    shl-int/lit8 v8, v12, 0x3

    .line 101
    .line 102
    invoke-static {v8}, Liw/z5;->y0(I)I

    .line 103
    .line 104
    .line 105
    move-result v8

    .line 106
    add-int/2addr v8, v8

    .line 107
    invoke-virtual {v5, v7}, Liw/k5;->a(Liw/e8;)I

    .line 108
    .line 109
    .line 110
    move-result v5

    .line 111
    :goto_3
    add-int/2addr v5, v8

    .line 112
    :goto_4
    add-int/2addr v9, v5

    .line 113
    goto/16 :goto_1d

    .line 114
    .line 115
    :pswitch_1
    invoke-virtual {v0, v1, v12, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 116
    .line 117
    .line 118
    move-result v5

    .line 119
    if-eqz v5, :cond_18

    .line 120
    .line 121
    shl-int/lit8 v5, v12, 0x3

    .line 122
    .line 123
    invoke-static {v1, v13, v14}, Liw/r7;->o(Ljava/lang/Object;J)J

    .line 124
    .line 125
    .line 126
    move-result-wide v7

    .line 127
    add-long v11, v7, v7

    .line 128
    .line 129
    shr-long/2addr v7, v10

    .line 130
    invoke-static {v5}, Liw/z5;->y0(I)I

    .line 131
    .line 132
    .line 133
    move-result v5

    .line 134
    xor-long/2addr v7, v11

    .line 135
    invoke-static {v7, v8}, Liw/z5;->z0(J)I

    .line 136
    .line 137
    .line 138
    move-result v7

    .line 139
    :goto_5
    add-int/2addr v7, v5

    .line 140
    add-int/2addr v9, v7

    .line 141
    goto/16 :goto_1d

    .line 142
    .line 143
    :pswitch_2
    invoke-virtual {v0, v1, v12, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 144
    .line 145
    .line 146
    move-result v5

    .line 147
    if-eqz v5, :cond_18

    .line 148
    .line 149
    shl-int/lit8 v5, v12, 0x3

    .line 150
    .line 151
    invoke-static {v1, v13, v14}, Liw/r7;->n(Ljava/lang/Object;J)I

    .line 152
    .line 153
    .line 154
    move-result v7

    .line 155
    add-int v8, v7, v7

    .line 156
    .line 157
    shr-int/lit8 v7, v7, 0x1f

    .line 158
    .line 159
    invoke-static {v5}, Liw/z5;->y0(I)I

    .line 160
    .line 161
    .line 162
    move-result v5

    .line 163
    xor-int/2addr v7, v8

    .line 164
    :goto_6
    invoke-static {v7, v5, v9}, Liw/y2;->a(III)I

    .line 165
    .line 166
    .line 167
    move-result v9

    .line 168
    goto/16 :goto_1d

    .line 169
    .line 170
    :pswitch_3
    invoke-virtual {v0, v1, v12, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 171
    .line 172
    .line 173
    move-result v5

    .line 174
    if-eqz v5, :cond_18

    .line 175
    .line 176
    :goto_7
    shl-int/lit8 v5, v12, 0x3

    .line 177
    .line 178
    invoke-static {v5, v8, v9}, Liw/y2;->a(III)I

    .line 179
    .line 180
    .line 181
    move-result v9

    .line 182
    goto/16 :goto_1d

    .line 183
    .line 184
    :pswitch_4
    invoke-virtual {v0, v1, v12, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 185
    .line 186
    .line 187
    move-result v5

    .line 188
    if-eqz v5, :cond_18

    .line 189
    .line 190
    :goto_8
    shl-int/lit8 v5, v12, 0x3

    .line 191
    .line 192
    invoke-static {v5, v7, v9}, Liw/y2;->a(III)I

    .line 193
    .line 194
    .line 195
    move-result v9

    .line 196
    goto/16 :goto_1d

    .line 197
    .line 198
    :pswitch_5
    invoke-virtual {v0, v1, v12, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 199
    .line 200
    .line 201
    move-result v5

    .line 202
    if-eqz v5, :cond_18

    .line 203
    .line 204
    shl-int/lit8 v5, v12, 0x3

    .line 205
    .line 206
    invoke-static {v1, v13, v14}, Liw/r7;->n(Ljava/lang/Object;J)I

    .line 207
    .line 208
    .line 209
    move-result v7

    .line 210
    int-to-long v7, v7

    .line 211
    invoke-static {v5}, Liw/z5;->y0(I)I

    .line 212
    .line 213
    .line 214
    move-result v5

    .line 215
    invoke-static {v7, v8}, Liw/z5;->z0(J)I

    .line 216
    .line 217
    .line 218
    move-result v7

    .line 219
    goto :goto_5

    .line 220
    :pswitch_6
    invoke-virtual {v0, v1, v12, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 221
    .line 222
    .line 223
    move-result v5

    .line 224
    if-eqz v5, :cond_18

    .line 225
    .line 226
    shl-int/lit8 v5, v12, 0x3

    .line 227
    .line 228
    invoke-static {v1, v13, v14}, Liw/r7;->n(Ljava/lang/Object;J)I

    .line 229
    .line 230
    .line 231
    move-result v7

    .line 232
    invoke-static {v5}, Liw/z5;->y0(I)I

    .line 233
    .line 234
    .line 235
    move-result v5

    .line 236
    goto :goto_6

    .line 237
    :pswitch_7
    invoke-virtual {v0, v1, v12, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 238
    .line 239
    .line 240
    move-result v5

    .line 241
    if-eqz v5, :cond_18

    .line 242
    .line 243
    shl-int/lit8 v5, v12, 0x3

    .line 244
    .line 245
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 246
    .line 247
    .line 248
    move-result-object v7

    .line 249
    check-cast v7, Liw/w5;

    .line 250
    .line 251
    invoke-static {v5}, Liw/z5;->y0(I)I

    .line 252
    .line 253
    .line 254
    move-result v5

    .line 255
    invoke-virtual {v7}, Liw/w5;->c()I

    .line 256
    .line 257
    .line 258
    move-result v7

    .line 259
    :goto_9
    invoke-static {v7, v7, v5, v9}, Liw/y2;->b(IIII)I

    .line 260
    .line 261
    .line 262
    move-result v9

    .line 263
    goto/16 :goto_1d

    .line 264
    .line 265
    :pswitch_8
    invoke-virtual {v0, v1, v12, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 266
    .line 267
    .line 268
    move-result v5

    .line 269
    if-eqz v5, :cond_18

    .line 270
    .line 271
    shl-int/lit8 v5, v12, 0x3

    .line 272
    .line 273
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 274
    .line 275
    .line 276
    move-result-object v7

    .line 277
    invoke-virtual {v0, v2}, Liw/r7;->B(I)Liw/e8;

    .line 278
    .line 279
    .line 280
    move-result-object v8

    .line 281
    sget-object v10, Liw/f8;->a:Liw/a0;

    .line 282
    .line 283
    check-cast v7, Liw/k5;

    .line 284
    .line 285
    invoke-static {v5}, Liw/z5;->y0(I)I

    .line 286
    .line 287
    .line 288
    move-result v5

    .line 289
    invoke-virtual {v7, v8}, Liw/k5;->a(Liw/e8;)I

    .line 290
    .line 291
    .line 292
    move-result v7

    .line 293
    goto :goto_9

    .line 294
    :pswitch_9
    invoke-virtual {v0, v1, v12, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 295
    .line 296
    .line 297
    move-result v5

    .line 298
    if-eqz v5, :cond_18

    .line 299
    .line 300
    shl-int/lit8 v5, v12, 0x3

    .line 301
    .line 302
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 303
    .line 304
    .line 305
    move-result-object v7

    .line 306
    instance-of v8, v7, Liw/w5;

    .line 307
    .line 308
    if-eqz v8, :cond_4

    .line 309
    .line 310
    check-cast v7, Liw/w5;

    .line 311
    .line 312
    invoke-static {v5}, Liw/z5;->y0(I)I

    .line 313
    .line 314
    .line 315
    move-result v5

    .line 316
    invoke-virtual {v7}, Liw/w5;->c()I

    .line 317
    .line 318
    .line 319
    move-result v7

    .line 320
    goto :goto_9

    .line 321
    :cond_4
    check-cast v7, Ljava/lang/String;

    .line 322
    .line 323
    invoke-static {v5}, Liw/z5;->y0(I)I

    .line 324
    .line 325
    .line 326
    move-result v5

    .line 327
    invoke-static {v7}, Liw/a9;->b(Ljava/lang/String;)I

    .line 328
    .line 329
    .line 330
    move-result v7

    .line 331
    goto :goto_9

    .line 332
    :pswitch_a
    invoke-virtual {v0, v1, v12, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 333
    .line 334
    .line 335
    move-result v5

    .line 336
    if-eqz v5, :cond_18

    .line 337
    .line 338
    shl-int/lit8 v5, v12, 0x3

    .line 339
    .line 340
    invoke-static {v5, v15, v9}, Liw/y2;->a(III)I

    .line 341
    .line 342
    .line 343
    move-result v9

    .line 344
    goto/16 :goto_1d

    .line 345
    .line 346
    :pswitch_b
    invoke-virtual {v0, v1, v12, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 347
    .line 348
    .line 349
    move-result v5

    .line 350
    if-eqz v5, :cond_18

    .line 351
    .line 352
    goto/16 :goto_8

    .line 353
    .line 354
    :pswitch_c
    invoke-virtual {v0, v1, v12, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 355
    .line 356
    .line 357
    move-result v5

    .line 358
    if-eqz v5, :cond_18

    .line 359
    .line 360
    goto/16 :goto_7

    .line 361
    .line 362
    :pswitch_d
    invoke-virtual {v0, v1, v12, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 363
    .line 364
    .line 365
    move-result v5

    .line 366
    if-eqz v5, :cond_18

    .line 367
    .line 368
    shl-int/lit8 v5, v12, 0x3

    .line 369
    .line 370
    invoke-static {v1, v13, v14}, Liw/r7;->n(Ljava/lang/Object;J)I

    .line 371
    .line 372
    .line 373
    move-result v7

    .line 374
    int-to-long v7, v7

    .line 375
    invoke-static {v5}, Liw/z5;->y0(I)I

    .line 376
    .line 377
    .line 378
    move-result v5

    .line 379
    invoke-static {v7, v8}, Liw/z5;->z0(J)I

    .line 380
    .line 381
    .line 382
    move-result v7

    .line 383
    goto/16 :goto_5

    .line 384
    .line 385
    :pswitch_e
    invoke-virtual {v0, v1, v12, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 386
    .line 387
    .line 388
    move-result v5

    .line 389
    if-eqz v5, :cond_18

    .line 390
    .line 391
    shl-int/lit8 v5, v12, 0x3

    .line 392
    .line 393
    invoke-static {v1, v13, v14}, Liw/r7;->o(Ljava/lang/Object;J)J

    .line 394
    .line 395
    .line 396
    move-result-wide v7

    .line 397
    invoke-static {v5}, Liw/z5;->y0(I)I

    .line 398
    .line 399
    .line 400
    move-result v5

    .line 401
    invoke-static {v7, v8}, Liw/z5;->z0(J)I

    .line 402
    .line 403
    .line 404
    move-result v7

    .line 405
    goto/16 :goto_5

    .line 406
    .line 407
    :pswitch_f
    invoke-virtual {v0, v1, v12, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 408
    .line 409
    .line 410
    move-result v5

    .line 411
    if-eqz v5, :cond_18

    .line 412
    .line 413
    shl-int/lit8 v5, v12, 0x3

    .line 414
    .line 415
    invoke-static {v1, v13, v14}, Liw/r7;->o(Ljava/lang/Object;J)J

    .line 416
    .line 417
    .line 418
    move-result-wide v7

    .line 419
    invoke-static {v5}, Liw/z5;->y0(I)I

    .line 420
    .line 421
    .line 422
    move-result v5

    .line 423
    invoke-static {v7, v8}, Liw/z5;->z0(J)I

    .line 424
    .line 425
    .line 426
    move-result v7

    .line 427
    goto/16 :goto_5

    .line 428
    .line 429
    :pswitch_10
    invoke-virtual {v0, v1, v12, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 430
    .line 431
    .line 432
    move-result v5

    .line 433
    if-eqz v5, :cond_18

    .line 434
    .line 435
    goto/16 :goto_8

    .line 436
    .line 437
    :pswitch_11
    invoke-virtual {v0, v1, v12, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 438
    .line 439
    .line 440
    move-result v5

    .line 441
    if-eqz v5, :cond_18

    .line 442
    .line 443
    goto/16 :goto_7

    .line 444
    .line 445
    :pswitch_12
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 446
    .line 447
    .line 448
    move-result-object v5

    .line 449
    invoke-virtual {v0, v2}, Liw/r7;->C(I)Ljava/lang/Object;

    .line 450
    .line 451
    .line 452
    move-result-object v7

    .line 453
    check-cast v5, Liw/i7;

    .line 454
    .line 455
    if-nez v7, :cond_6

    .line 456
    .line 457
    invoke-virtual {v5}, Ljava/util/AbstractMap;->isEmpty()Z

    .line 458
    .line 459
    .line 460
    move-result v7

    .line 461
    if-nez v7, :cond_18

    .line 462
    .line 463
    invoke-virtual {v5}, Liw/i7;->entrySet()Ljava/util/Set;

    .line 464
    .line 465
    .line 466
    move-result-object v5

    .line 467
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 468
    .line 469
    .line 470
    move-result-object v5

    .line 471
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 472
    .line 473
    .line 474
    move-result v7

    .line 475
    if-nez v7, :cond_5

    .line 476
    .line 477
    goto/16 :goto_1d

    .line 478
    .line 479
    :cond_5
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 480
    .line 481
    .line 482
    move-result-object v0

    .line 483
    check-cast v0, Ljava/util/Map$Entry;

    .line 484
    .line 485
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 486
    .line 487
    .line 488
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 489
    .line 490
    .line 491
    const/4 v0, 0x0

    .line 492
    throw v0

    .line 493
    :cond_6
    new-instance v0, Ljava/lang/ClassCastException;

    .line 494
    .line 495
    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    .line 496
    .line 497
    .line 498
    throw v0

    .line 499
    :pswitch_13
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 500
    .line 501
    .line 502
    move-result-object v5

    .line 503
    check-cast v5, Ljava/util/List;

    .line 504
    .line 505
    invoke-virtual {v0, v2}, Liw/r7;->B(I)Liw/e8;

    .line 506
    .line 507
    .line 508
    move-result-object v7

    .line 509
    sget-object v8, Liw/f8;->a:Liw/a0;

    .line 510
    .line 511
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 512
    .line 513
    .line 514
    move-result v8

    .line 515
    if-nez v8, :cond_7

    .line 516
    .line 517
    const/4 v11, 0x0

    .line 518
    goto :goto_b

    .line 519
    :cond_7
    const/4 v10, 0x0

    .line 520
    const/4 v11, 0x0

    .line 521
    :goto_a
    if-ge v10, v8, :cond_8

    .line 522
    .line 523
    invoke-interface {v5, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 524
    .line 525
    .line 526
    move-result-object v13

    .line 527
    check-cast v13, Liw/k5;

    .line 528
    .line 529
    shl-int/lit8 v14, v12, 0x3

    .line 530
    .line 531
    invoke-static {v14}, Liw/z5;->y0(I)I

    .line 532
    .line 533
    .line 534
    move-result v14

    .line 535
    add-int/2addr v14, v14

    .line 536
    invoke-virtual {v13, v7}, Liw/k5;->a(Liw/e8;)I

    .line 537
    .line 538
    .line 539
    move-result v13

    .line 540
    add-int/2addr v13, v14

    .line 541
    add-int/2addr v11, v13

    .line 542
    add-int/lit8 v10, v10, 0x1

    .line 543
    .line 544
    goto :goto_a

    .line 545
    :cond_8
    :goto_b
    add-int/2addr v9, v11

    .line 546
    goto/16 :goto_1d

    .line 547
    .line 548
    :pswitch_14
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 549
    .line 550
    .line 551
    move-result-object v5

    .line 552
    check-cast v5, Ljava/util/List;

    .line 553
    .line 554
    invoke-static {v5}, Liw/f8;->t(Ljava/util/List;)I

    .line 555
    .line 556
    .line 557
    move-result v5

    .line 558
    if-lez v5, :cond_18

    .line 559
    .line 560
    shl-int/lit8 v7, v12, 0x3

    .line 561
    .line 562
    invoke-static {v7}, Liw/z5;->y0(I)I

    .line 563
    .line 564
    .line 565
    move-result v7

    .line 566
    :goto_c
    invoke-static {v5, v7, v5, v9}, Liw/y2;->b(IIII)I

    .line 567
    .line 568
    .line 569
    move-result v9

    .line 570
    goto/16 :goto_1d

    .line 571
    .line 572
    :pswitch_15
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 573
    .line 574
    .line 575
    move-result-object v5

    .line 576
    check-cast v5, Ljava/util/List;

    .line 577
    .line 578
    invoke-static {v5}, Liw/f8;->x(Ljava/util/List;)I

    .line 579
    .line 580
    .line 581
    move-result v5

    .line 582
    if-lez v5, :cond_18

    .line 583
    .line 584
    shl-int/lit8 v7, v12, 0x3

    .line 585
    .line 586
    invoke-static {v7}, Liw/z5;->y0(I)I

    .line 587
    .line 588
    .line 589
    move-result v7

    .line 590
    goto :goto_c

    .line 591
    :pswitch_16
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 592
    .line 593
    .line 594
    move-result-object v5

    .line 595
    check-cast v5, Ljava/util/List;

    .line 596
    .line 597
    sget-object v7, Liw/f8;->a:Liw/a0;

    .line 598
    .line 599
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 600
    .line 601
    .line 602
    move-result v5

    .line 603
    mul-int/2addr v5, v8

    .line 604
    if-lez v5, :cond_18

    .line 605
    .line 606
    shl-int/lit8 v7, v12, 0x3

    .line 607
    .line 608
    invoke-static {v7}, Liw/z5;->y0(I)I

    .line 609
    .line 610
    .line 611
    move-result v7

    .line 612
    goto :goto_c

    .line 613
    :pswitch_17
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 614
    .line 615
    .line 616
    move-result-object v5

    .line 617
    check-cast v5, Ljava/util/List;

    .line 618
    .line 619
    sget-object v8, Liw/f8;->a:Liw/a0;

    .line 620
    .line 621
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 622
    .line 623
    .line 624
    move-result v5

    .line 625
    mul-int/2addr v5, v7

    .line 626
    if-lez v5, :cond_18

    .line 627
    .line 628
    shl-int/lit8 v7, v12, 0x3

    .line 629
    .line 630
    invoke-static {v7}, Liw/z5;->y0(I)I

    .line 631
    .line 632
    .line 633
    move-result v7

    .line 634
    goto :goto_c

    .line 635
    :pswitch_18
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 636
    .line 637
    .line 638
    move-result-object v5

    .line 639
    check-cast v5, Ljava/util/List;

    .line 640
    .line 641
    invoke-static {v5}, Liw/f8;->u(Ljava/util/List;)I

    .line 642
    .line 643
    .line 644
    move-result v5

    .line 645
    if-lez v5, :cond_18

    .line 646
    .line 647
    shl-int/lit8 v7, v12, 0x3

    .line 648
    .line 649
    invoke-static {v7}, Liw/z5;->y0(I)I

    .line 650
    .line 651
    .line 652
    move-result v7

    .line 653
    goto :goto_c

    .line 654
    :pswitch_19
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 655
    .line 656
    .line 657
    move-result-object v5

    .line 658
    check-cast v5, Ljava/util/List;

    .line 659
    .line 660
    invoke-static {v5}, Liw/f8;->w(Ljava/util/List;)I

    .line 661
    .line 662
    .line 663
    move-result v5

    .line 664
    if-lez v5, :cond_18

    .line 665
    .line 666
    shl-int/lit8 v7, v12, 0x3

    .line 667
    .line 668
    invoke-static {v7}, Liw/z5;->y0(I)I

    .line 669
    .line 670
    .line 671
    move-result v7

    .line 672
    goto :goto_c

    .line 673
    :pswitch_1a
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 674
    .line 675
    .line 676
    move-result-object v5

    .line 677
    check-cast v5, Ljava/util/List;

    .line 678
    .line 679
    sget-object v7, Liw/f8;->a:Liw/a0;

    .line 680
    .line 681
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 682
    .line 683
    .line 684
    move-result v5

    .line 685
    if-lez v5, :cond_18

    .line 686
    .line 687
    shl-int/lit8 v7, v12, 0x3

    .line 688
    .line 689
    invoke-static {v7}, Liw/z5;->y0(I)I

    .line 690
    .line 691
    .line 692
    move-result v7

    .line 693
    goto :goto_c

    .line 694
    :pswitch_1b
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 695
    .line 696
    .line 697
    move-result-object v5

    .line 698
    check-cast v5, Ljava/util/List;

    .line 699
    .line 700
    sget-object v8, Liw/f8;->a:Liw/a0;

    .line 701
    .line 702
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 703
    .line 704
    .line 705
    move-result v5

    .line 706
    mul-int/2addr v5, v7

    .line 707
    if-lez v5, :cond_18

    .line 708
    .line 709
    shl-int/lit8 v7, v12, 0x3

    .line 710
    .line 711
    invoke-static {v7}, Liw/z5;->y0(I)I

    .line 712
    .line 713
    .line 714
    move-result v7

    .line 715
    goto/16 :goto_c

    .line 716
    .line 717
    :pswitch_1c
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 718
    .line 719
    .line 720
    move-result-object v5

    .line 721
    check-cast v5, Ljava/util/List;

    .line 722
    .line 723
    sget-object v7, Liw/f8;->a:Liw/a0;

    .line 724
    .line 725
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 726
    .line 727
    .line 728
    move-result v5

    .line 729
    mul-int/2addr v5, v8

    .line 730
    if-lez v5, :cond_18

    .line 731
    .line 732
    shl-int/lit8 v7, v12, 0x3

    .line 733
    .line 734
    invoke-static {v7}, Liw/z5;->y0(I)I

    .line 735
    .line 736
    .line 737
    move-result v7

    .line 738
    goto/16 :goto_c

    .line 739
    .line 740
    :pswitch_1d
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 741
    .line 742
    .line 743
    move-result-object v5

    .line 744
    check-cast v5, Ljava/util/List;

    .line 745
    .line 746
    invoke-static {v5}, Liw/f8;->v(Ljava/util/List;)I

    .line 747
    .line 748
    .line 749
    move-result v5

    .line 750
    if-lez v5, :cond_18

    .line 751
    .line 752
    shl-int/lit8 v7, v12, 0x3

    .line 753
    .line 754
    invoke-static {v7}, Liw/z5;->y0(I)I

    .line 755
    .line 756
    .line 757
    move-result v7

    .line 758
    goto/16 :goto_c

    .line 759
    .line 760
    :pswitch_1e
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 761
    .line 762
    .line 763
    move-result-object v5

    .line 764
    check-cast v5, Ljava/util/List;

    .line 765
    .line 766
    invoke-static {v5}, Liw/f8;->s(Ljava/util/List;)I

    .line 767
    .line 768
    .line 769
    move-result v5

    .line 770
    if-lez v5, :cond_18

    .line 771
    .line 772
    shl-int/lit8 v7, v12, 0x3

    .line 773
    .line 774
    invoke-static {v7}, Liw/z5;->y0(I)I

    .line 775
    .line 776
    .line 777
    move-result v7

    .line 778
    goto/16 :goto_c

    .line 779
    .line 780
    :pswitch_1f
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 781
    .line 782
    .line 783
    move-result-object v5

    .line 784
    check-cast v5, Ljava/util/List;

    .line 785
    .line 786
    invoke-static {v5}, Liw/f8;->r(Ljava/util/List;)I

    .line 787
    .line 788
    .line 789
    move-result v5

    .line 790
    if-lez v5, :cond_18

    .line 791
    .line 792
    shl-int/lit8 v7, v12, 0x3

    .line 793
    .line 794
    invoke-static {v7}, Liw/z5;->y0(I)I

    .line 795
    .line 796
    .line 797
    move-result v7

    .line 798
    goto/16 :goto_c

    .line 799
    .line 800
    :pswitch_20
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 801
    .line 802
    .line 803
    move-result-object v5

    .line 804
    check-cast v5, Ljava/util/List;

    .line 805
    .line 806
    sget-object v8, Liw/f8;->a:Liw/a0;

    .line 807
    .line 808
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 809
    .line 810
    .line 811
    move-result v5

    .line 812
    mul-int/2addr v5, v7

    .line 813
    if-lez v5, :cond_18

    .line 814
    .line 815
    shl-int/lit8 v7, v12, 0x3

    .line 816
    .line 817
    invoke-static {v7}, Liw/z5;->y0(I)I

    .line 818
    .line 819
    .line 820
    move-result v7

    .line 821
    goto/16 :goto_c

    .line 822
    .line 823
    :pswitch_21
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 824
    .line 825
    .line 826
    move-result-object v5

    .line 827
    check-cast v5, Ljava/util/List;

    .line 828
    .line 829
    sget-object v7, Liw/f8;->a:Liw/a0;

    .line 830
    .line 831
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 832
    .line 833
    .line 834
    move-result v5

    .line 835
    mul-int/2addr v5, v8

    .line 836
    if-lez v5, :cond_18

    .line 837
    .line 838
    shl-int/lit8 v7, v12, 0x3

    .line 839
    .line 840
    invoke-static {v7}, Liw/z5;->y0(I)I

    .line 841
    .line 842
    .line 843
    move-result v7

    .line 844
    goto/16 :goto_c

    .line 845
    .line 846
    :pswitch_22
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 847
    .line 848
    .line 849
    move-result-object v5

    .line 850
    check-cast v5, Ljava/util/List;

    .line 851
    .line 852
    sget-object v7, Liw/f8;->a:Liw/a0;

    .line 853
    .line 854
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 855
    .line 856
    .line 857
    move-result v7

    .line 858
    if-nez v7, :cond_9

    .line 859
    .line 860
    :goto_d
    const/4 v8, 0x0

    .line 861
    goto :goto_f

    .line 862
    :cond_9
    shl-int/lit8 v8, v12, 0x3

    .line 863
    .line 864
    invoke-static {v5}, Liw/f8;->t(Ljava/util/List;)I

    .line 865
    .line 866
    .line 867
    move-result v5

    .line 868
    invoke-static {v8}, Liw/z5;->y0(I)I

    .line 869
    .line 870
    .line 871
    move-result v8

    .line 872
    :goto_e
    mul-int/2addr v8, v7

    .line 873
    add-int/2addr v8, v5

    .line 874
    :cond_a
    :goto_f
    add-int/2addr v9, v8

    .line 875
    goto/16 :goto_1d

    .line 876
    .line 877
    :pswitch_23
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 878
    .line 879
    .line 880
    move-result-object v5

    .line 881
    check-cast v5, Ljava/util/List;

    .line 882
    .line 883
    sget-object v7, Liw/f8;->a:Liw/a0;

    .line 884
    .line 885
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 886
    .line 887
    .line 888
    move-result v7

    .line 889
    if-nez v7, :cond_b

    .line 890
    .line 891
    goto :goto_d

    .line 892
    :cond_b
    shl-int/lit8 v8, v12, 0x3

    .line 893
    .line 894
    invoke-static {v5}, Liw/f8;->x(Ljava/util/List;)I

    .line 895
    .line 896
    .line 897
    move-result v5

    .line 898
    invoke-static {v8}, Liw/z5;->y0(I)I

    .line 899
    .line 900
    .line 901
    move-result v8

    .line 902
    goto :goto_e

    .line 903
    :pswitch_24
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 904
    .line 905
    .line 906
    move-result-object v5

    .line 907
    check-cast v5, Ljava/util/List;

    .line 908
    .line 909
    invoke-static {v12, v5}, Liw/f8;->z(ILjava/util/List;)I

    .line 910
    .line 911
    .line 912
    move-result v5

    .line 913
    goto/16 :goto_4

    .line 914
    .line 915
    :pswitch_25
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 916
    .line 917
    .line 918
    move-result-object v5

    .line 919
    check-cast v5, Ljava/util/List;

    .line 920
    .line 921
    invoke-static {v12, v5}, Liw/f8;->y(ILjava/util/List;)I

    .line 922
    .line 923
    .line 924
    move-result v5

    .line 925
    goto/16 :goto_4

    .line 926
    .line 927
    :pswitch_26
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 928
    .line 929
    .line 930
    move-result-object v5

    .line 931
    check-cast v5, Ljava/util/List;

    .line 932
    .line 933
    sget-object v7, Liw/f8;->a:Liw/a0;

    .line 934
    .line 935
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 936
    .line 937
    .line 938
    move-result v7

    .line 939
    if-nez v7, :cond_c

    .line 940
    .line 941
    goto :goto_d

    .line 942
    :cond_c
    shl-int/lit8 v8, v12, 0x3

    .line 943
    .line 944
    invoke-static {v5}, Liw/f8;->u(Ljava/util/List;)I

    .line 945
    .line 946
    .line 947
    move-result v5

    .line 948
    invoke-static {v8}, Liw/z5;->y0(I)I

    .line 949
    .line 950
    .line 951
    move-result v8

    .line 952
    goto :goto_e

    .line 953
    :pswitch_27
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 954
    .line 955
    .line 956
    move-result-object v5

    .line 957
    check-cast v5, Ljava/util/List;

    .line 958
    .line 959
    sget-object v7, Liw/f8;->a:Liw/a0;

    .line 960
    .line 961
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 962
    .line 963
    .line 964
    move-result v7

    .line 965
    if-nez v7, :cond_d

    .line 966
    .line 967
    goto :goto_d

    .line 968
    :cond_d
    shl-int/lit8 v8, v12, 0x3

    .line 969
    .line 970
    invoke-static {v5}, Liw/f8;->w(Ljava/util/List;)I

    .line 971
    .line 972
    .line 973
    move-result v5

    .line 974
    invoke-static {v8}, Liw/z5;->y0(I)I

    .line 975
    .line 976
    .line 977
    move-result v8

    .line 978
    goto :goto_e

    .line 979
    :pswitch_28
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 980
    .line 981
    .line 982
    move-result-object v5

    .line 983
    check-cast v5, Ljava/util/List;

    .line 984
    .line 985
    sget-object v7, Liw/f8;->a:Liw/a0;

    .line 986
    .line 987
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 988
    .line 989
    .line 990
    move-result v7

    .line 991
    if-nez v7, :cond_e

    .line 992
    .line 993
    goto/16 :goto_d

    .line 994
    .line 995
    :cond_e
    shl-int/lit8 v8, v12, 0x3

    .line 996
    .line 997
    invoke-static {v8}, Liw/z5;->y0(I)I

    .line 998
    .line 999
    .line 1000
    move-result v8

    .line 1001
    mul-int/2addr v8, v7

    .line 1002
    const/4 v7, 0x0

    .line 1003
    :goto_10
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1004
    .line 1005
    .line 1006
    move-result v10

    .line 1007
    if-ge v7, v10, :cond_a

    .line 1008
    .line 1009
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1010
    .line 1011
    .line 1012
    move-result-object v10

    .line 1013
    check-cast v10, Liw/w5;

    .line 1014
    .line 1015
    invoke-virtual {v10}, Liw/w5;->c()I

    .line 1016
    .line 1017
    .line 1018
    move-result v10

    .line 1019
    invoke-static {v10, v10, v8}, Liw/y2;->a(III)I

    .line 1020
    .line 1021
    .line 1022
    move-result v8

    .line 1023
    add-int/lit8 v7, v7, 0x1

    .line 1024
    .line 1025
    goto :goto_10

    .line 1026
    :pswitch_29
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1027
    .line 1028
    .line 1029
    move-result-object v5

    .line 1030
    check-cast v5, Ljava/util/List;

    .line 1031
    .line 1032
    invoke-virtual {v0, v2}, Liw/r7;->B(I)Liw/e8;

    .line 1033
    .line 1034
    .line 1035
    move-result-object v7

    .line 1036
    sget-object v8, Liw/f8;->a:Liw/a0;

    .line 1037
    .line 1038
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1039
    .line 1040
    .line 1041
    move-result v8

    .line 1042
    if-nez v8, :cond_f

    .line 1043
    .line 1044
    const/4 v10, 0x0

    .line 1045
    goto :goto_12

    .line 1046
    :cond_f
    shl-int/lit8 v10, v12, 0x3

    .line 1047
    .line 1048
    invoke-static {v10}, Liw/z5;->y0(I)I

    .line 1049
    .line 1050
    .line 1051
    move-result v10

    .line 1052
    mul-int/2addr v10, v8

    .line 1053
    const/4 v11, 0x0

    .line 1054
    :goto_11
    if-ge v11, v8, :cond_10

    .line 1055
    .line 1056
    invoke-interface {v5, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1057
    .line 1058
    .line 1059
    move-result-object v12

    .line 1060
    check-cast v12, Liw/k5;

    .line 1061
    .line 1062
    invoke-virtual {v12, v7}, Liw/k5;->a(Liw/e8;)I

    .line 1063
    .line 1064
    .line 1065
    move-result v12

    .line 1066
    invoke-static {v12, v12, v10}, Liw/y2;->a(III)I

    .line 1067
    .line 1068
    .line 1069
    move-result v10

    .line 1070
    add-int/lit8 v11, v11, 0x1

    .line 1071
    .line 1072
    goto :goto_11

    .line 1073
    :cond_10
    :goto_12
    add-int/2addr v9, v10

    .line 1074
    goto/16 :goto_1d

    .line 1075
    .line 1076
    :pswitch_2a
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1077
    .line 1078
    .line 1079
    move-result-object v5

    .line 1080
    check-cast v5, Ljava/util/List;

    .line 1081
    .line 1082
    sget-object v7, Liw/f8;->a:Liw/a0;

    .line 1083
    .line 1084
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1085
    .line 1086
    .line 1087
    move-result v7

    .line 1088
    if-nez v7, :cond_11

    .line 1089
    .line 1090
    goto/16 :goto_d

    .line 1091
    .line 1092
    :cond_11
    shl-int/lit8 v8, v12, 0x3

    .line 1093
    .line 1094
    invoke-static {v8}, Liw/z5;->y0(I)I

    .line 1095
    .line 1096
    .line 1097
    move-result v8

    .line 1098
    mul-int/2addr v8, v7

    .line 1099
    const/4 v10, 0x0

    .line 1100
    :goto_13
    if-ge v10, v7, :cond_a

    .line 1101
    .line 1102
    invoke-interface {v5, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1103
    .line 1104
    .line 1105
    move-result-object v11

    .line 1106
    instance-of v12, v11, Liw/w5;

    .line 1107
    .line 1108
    if-eqz v12, :cond_12

    .line 1109
    .line 1110
    check-cast v11, Liw/w5;

    .line 1111
    .line 1112
    invoke-virtual {v11}, Liw/w5;->c()I

    .line 1113
    .line 1114
    .line 1115
    move-result v11

    .line 1116
    :goto_14
    invoke-static {v11, v11, v8}, Liw/y2;->a(III)I

    .line 1117
    .line 1118
    .line 1119
    move-result v8

    .line 1120
    goto :goto_15

    .line 1121
    :cond_12
    check-cast v11, Ljava/lang/String;

    .line 1122
    .line 1123
    invoke-static {v11}, Liw/a9;->b(Ljava/lang/String;)I

    .line 1124
    .line 1125
    .line 1126
    move-result v11

    .line 1127
    goto :goto_14

    .line 1128
    :goto_15
    add-int/lit8 v10, v10, 0x1

    .line 1129
    .line 1130
    goto :goto_13

    .line 1131
    :pswitch_2b
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1132
    .line 1133
    .line 1134
    move-result-object v5

    .line 1135
    check-cast v5, Ljava/util/List;

    .line 1136
    .line 1137
    sget-object v7, Liw/f8;->a:Liw/a0;

    .line 1138
    .line 1139
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1140
    .line 1141
    .line 1142
    move-result v5

    .line 1143
    if-nez v5, :cond_13

    .line 1144
    .line 1145
    :goto_16
    const/4 v7, 0x0

    .line 1146
    goto :goto_17

    .line 1147
    :cond_13
    shl-int/lit8 v7, v12, 0x3

    .line 1148
    .line 1149
    invoke-static {v7}, Liw/z5;->y0(I)I

    .line 1150
    .line 1151
    .line 1152
    move-result v7

    .line 1153
    add-int/2addr v7, v15

    .line 1154
    mul-int/2addr v7, v5

    .line 1155
    :goto_17
    add-int/2addr v9, v7

    .line 1156
    goto/16 :goto_1d

    .line 1157
    .line 1158
    :pswitch_2c
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1159
    .line 1160
    .line 1161
    move-result-object v5

    .line 1162
    check-cast v5, Ljava/util/List;

    .line 1163
    .line 1164
    invoke-static {v12, v5}, Liw/f8;->y(ILjava/util/List;)I

    .line 1165
    .line 1166
    .line 1167
    move-result v5

    .line 1168
    goto/16 :goto_4

    .line 1169
    .line 1170
    :pswitch_2d
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1171
    .line 1172
    .line 1173
    move-result-object v5

    .line 1174
    check-cast v5, Ljava/util/List;

    .line 1175
    .line 1176
    invoke-static {v12, v5}, Liw/f8;->z(ILjava/util/List;)I

    .line 1177
    .line 1178
    .line 1179
    move-result v5

    .line 1180
    goto/16 :goto_4

    .line 1181
    .line 1182
    :pswitch_2e
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1183
    .line 1184
    .line 1185
    move-result-object v5

    .line 1186
    check-cast v5, Ljava/util/List;

    .line 1187
    .line 1188
    sget-object v7, Liw/f8;->a:Liw/a0;

    .line 1189
    .line 1190
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1191
    .line 1192
    .line 1193
    move-result v7

    .line 1194
    if-nez v7, :cond_14

    .line 1195
    .line 1196
    goto/16 :goto_d

    .line 1197
    .line 1198
    :cond_14
    shl-int/lit8 v8, v12, 0x3

    .line 1199
    .line 1200
    invoke-static {v5}, Liw/f8;->v(Ljava/util/List;)I

    .line 1201
    .line 1202
    .line 1203
    move-result v5

    .line 1204
    invoke-static {v8}, Liw/z5;->y0(I)I

    .line 1205
    .line 1206
    .line 1207
    move-result v8

    .line 1208
    goto/16 :goto_e

    .line 1209
    .line 1210
    :pswitch_2f
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1211
    .line 1212
    .line 1213
    move-result-object v5

    .line 1214
    check-cast v5, Ljava/util/List;

    .line 1215
    .line 1216
    sget-object v7, Liw/f8;->a:Liw/a0;

    .line 1217
    .line 1218
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1219
    .line 1220
    .line 1221
    move-result v7

    .line 1222
    if-nez v7, :cond_15

    .line 1223
    .line 1224
    goto/16 :goto_d

    .line 1225
    .line 1226
    :cond_15
    shl-int/lit8 v8, v12, 0x3

    .line 1227
    .line 1228
    invoke-static {v5}, Liw/f8;->s(Ljava/util/List;)I

    .line 1229
    .line 1230
    .line 1231
    move-result v5

    .line 1232
    invoke-static {v8}, Liw/z5;->y0(I)I

    .line 1233
    .line 1234
    .line 1235
    move-result v8

    .line 1236
    goto/16 :goto_e

    .line 1237
    .line 1238
    :pswitch_30
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1239
    .line 1240
    .line 1241
    move-result-object v5

    .line 1242
    check-cast v5, Ljava/util/List;

    .line 1243
    .line 1244
    sget-object v7, Liw/f8;->a:Liw/a0;

    .line 1245
    .line 1246
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1247
    .line 1248
    .line 1249
    move-result v7

    .line 1250
    if-nez v7, :cond_16

    .line 1251
    .line 1252
    goto :goto_16

    .line 1253
    :cond_16
    shl-int/lit8 v7, v12, 0x3

    .line 1254
    .line 1255
    invoke-static {v5}, Liw/f8;->r(Ljava/util/List;)I

    .line 1256
    .line 1257
    .line 1258
    move-result v8

    .line 1259
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1260
    .line 1261
    .line 1262
    move-result v5

    .line 1263
    invoke-static {v7}, Liw/z5;->y0(I)I

    .line 1264
    .line 1265
    .line 1266
    move-result v7

    .line 1267
    mul-int/2addr v7, v5

    .line 1268
    add-int/2addr v7, v8

    .line 1269
    goto :goto_17

    .line 1270
    :pswitch_31
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1271
    .line 1272
    .line 1273
    move-result-object v5

    .line 1274
    check-cast v5, Ljava/util/List;

    .line 1275
    .line 1276
    invoke-static {v12, v5}, Liw/f8;->y(ILjava/util/List;)I

    .line 1277
    .line 1278
    .line 1279
    move-result v5

    .line 1280
    goto/16 :goto_4

    .line 1281
    .line 1282
    :pswitch_32
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1283
    .line 1284
    .line 1285
    move-result-object v5

    .line 1286
    check-cast v5, Ljava/util/List;

    .line 1287
    .line 1288
    invoke-static {v12, v5}, Liw/f8;->z(ILjava/util/List;)I

    .line 1289
    .line 1290
    .line 1291
    move-result v5

    .line 1292
    goto/16 :goto_4

    .line 1293
    .line 1294
    :pswitch_33
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 1295
    .line 1296
    .line 1297
    move-result v5

    .line 1298
    if-eqz v5, :cond_18

    .line 1299
    .line 1300
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1301
    .line 1302
    .line 1303
    move-result-object v5

    .line 1304
    check-cast v5, Liw/k5;

    .line 1305
    .line 1306
    invoke-virtual {v0, v2}, Liw/r7;->B(I)Liw/e8;

    .line 1307
    .line 1308
    .line 1309
    move-result-object v7

    .line 1310
    sget-object v8, Liw/f8;->a:Liw/a0;

    .line 1311
    .line 1312
    shl-int/lit8 v8, v12, 0x3

    .line 1313
    .line 1314
    invoke-static {v8}, Liw/z5;->y0(I)I

    .line 1315
    .line 1316
    .line 1317
    move-result v8

    .line 1318
    add-int/2addr v8, v8

    .line 1319
    invoke-virtual {v5, v7}, Liw/k5;->a(Liw/e8;)I

    .line 1320
    .line 1321
    .line 1322
    move-result v5

    .line 1323
    goto/16 :goto_3

    .line 1324
    .line 1325
    :pswitch_34
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 1326
    .line 1327
    .line 1328
    move-result v5

    .line 1329
    if-eqz v5, :cond_18

    .line 1330
    .line 1331
    shl-int/lit8 v0, v12, 0x3

    .line 1332
    .line 1333
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 1334
    .line 1335
    .line 1336
    move-result-wide v7

    .line 1337
    add-long v11, v7, v7

    .line 1338
    .line 1339
    shr-long/2addr v7, v10

    .line 1340
    invoke-static {v0}, Liw/z5;->y0(I)I

    .line 1341
    .line 1342
    .line 1343
    move-result v0

    .line 1344
    xor-long/2addr v7, v11

    .line 1345
    invoke-static {v7, v8}, Liw/z5;->z0(J)I

    .line 1346
    .line 1347
    .line 1348
    move-result v5

    .line 1349
    :goto_18
    add-int/2addr v5, v0

    .line 1350
    goto/16 :goto_4

    .line 1351
    .line 1352
    :pswitch_35
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 1353
    .line 1354
    .line 1355
    move-result v5

    .line 1356
    if-eqz v5, :cond_18

    .line 1357
    .line 1358
    shl-int/lit8 v0, v12, 0x3

    .line 1359
    .line 1360
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1361
    .line 1362
    .line 1363
    move-result v5

    .line 1364
    add-int v7, v5, v5

    .line 1365
    .line 1366
    shr-int/lit8 v5, v5, 0x1f

    .line 1367
    .line 1368
    invoke-static {v0}, Liw/z5;->y0(I)I

    .line 1369
    .line 1370
    .line 1371
    move-result v0

    .line 1372
    xor-int/2addr v5, v7

    .line 1373
    :goto_19
    invoke-static {v5, v0, v9}, Liw/y2;->a(III)I

    .line 1374
    .line 1375
    .line 1376
    move-result v9

    .line 1377
    goto/16 :goto_1d

    .line 1378
    .line 1379
    :pswitch_36
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 1380
    .line 1381
    .line 1382
    move-result v5

    .line 1383
    if-eqz v5, :cond_18

    .line 1384
    .line 1385
    :goto_1a
    shl-int/lit8 v0, v12, 0x3

    .line 1386
    .line 1387
    invoke-static {v0, v8, v9}, Liw/y2;->a(III)I

    .line 1388
    .line 1389
    .line 1390
    move-result v9

    .line 1391
    goto/16 :goto_1d

    .line 1392
    .line 1393
    :pswitch_37
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 1394
    .line 1395
    .line 1396
    move-result v5

    .line 1397
    if-eqz v5, :cond_18

    .line 1398
    .line 1399
    :goto_1b
    shl-int/lit8 v0, v12, 0x3

    .line 1400
    .line 1401
    invoke-static {v0, v7, v9}, Liw/y2;->a(III)I

    .line 1402
    .line 1403
    .line 1404
    move-result v9

    .line 1405
    goto/16 :goto_1d

    .line 1406
    .line 1407
    :pswitch_38
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 1408
    .line 1409
    .line 1410
    move-result v5

    .line 1411
    if-eqz v5, :cond_18

    .line 1412
    .line 1413
    shl-int/lit8 v0, v12, 0x3

    .line 1414
    .line 1415
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1416
    .line 1417
    .line 1418
    move-result v5

    .line 1419
    int-to-long v7, v5

    .line 1420
    invoke-static {v0}, Liw/z5;->y0(I)I

    .line 1421
    .line 1422
    .line 1423
    move-result v0

    .line 1424
    invoke-static {v7, v8}, Liw/z5;->z0(J)I

    .line 1425
    .line 1426
    .line 1427
    move-result v5

    .line 1428
    goto :goto_18

    .line 1429
    :pswitch_39
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 1430
    .line 1431
    .line 1432
    move-result v5

    .line 1433
    if-eqz v5, :cond_18

    .line 1434
    .line 1435
    shl-int/lit8 v0, v12, 0x3

    .line 1436
    .line 1437
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1438
    .line 1439
    .line 1440
    move-result v5

    .line 1441
    invoke-static {v0}, Liw/z5;->y0(I)I

    .line 1442
    .line 1443
    .line 1444
    move-result v0

    .line 1445
    goto :goto_19

    .line 1446
    :pswitch_3a
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 1447
    .line 1448
    .line 1449
    move-result v5

    .line 1450
    if-eqz v5, :cond_18

    .line 1451
    .line 1452
    shl-int/lit8 v0, v12, 0x3

    .line 1453
    .line 1454
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1455
    .line 1456
    .line 1457
    move-result-object v5

    .line 1458
    check-cast v5, Liw/w5;

    .line 1459
    .line 1460
    invoke-static {v0}, Liw/z5;->y0(I)I

    .line 1461
    .line 1462
    .line 1463
    move-result v0

    .line 1464
    invoke-virtual {v5}, Liw/w5;->c()I

    .line 1465
    .line 1466
    .line 1467
    move-result v5

    .line 1468
    :goto_1c
    invoke-static {v5, v5, v0, v9}, Liw/y2;->b(IIII)I

    .line 1469
    .line 1470
    .line 1471
    move-result v9

    .line 1472
    goto/16 :goto_1d

    .line 1473
    .line 1474
    :pswitch_3b
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 1475
    .line 1476
    .line 1477
    move-result v5

    .line 1478
    if-eqz v5, :cond_18

    .line 1479
    .line 1480
    shl-int/lit8 v5, v12, 0x3

    .line 1481
    .line 1482
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1483
    .line 1484
    .line 1485
    move-result-object v7

    .line 1486
    invoke-virtual {v0, v2}, Liw/r7;->B(I)Liw/e8;

    .line 1487
    .line 1488
    .line 1489
    move-result-object v8

    .line 1490
    sget-object v10, Liw/f8;->a:Liw/a0;

    .line 1491
    .line 1492
    check-cast v7, Liw/k5;

    .line 1493
    .line 1494
    invoke-static {v5}, Liw/z5;->y0(I)I

    .line 1495
    .line 1496
    .line 1497
    move-result v5

    .line 1498
    invoke-virtual {v7, v8}, Liw/k5;->a(Liw/e8;)I

    .line 1499
    .line 1500
    .line 1501
    move-result v7

    .line 1502
    goto/16 :goto_9

    .line 1503
    .line 1504
    :pswitch_3c
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 1505
    .line 1506
    .line 1507
    move-result v5

    .line 1508
    if-eqz v5, :cond_18

    .line 1509
    .line 1510
    shl-int/lit8 v0, v12, 0x3

    .line 1511
    .line 1512
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1513
    .line 1514
    .line 1515
    move-result-object v5

    .line 1516
    instance-of v7, v5, Liw/w5;

    .line 1517
    .line 1518
    if-eqz v7, :cond_17

    .line 1519
    .line 1520
    check-cast v5, Liw/w5;

    .line 1521
    .line 1522
    invoke-static {v0}, Liw/z5;->y0(I)I

    .line 1523
    .line 1524
    .line 1525
    move-result v0

    .line 1526
    invoke-virtual {v5}, Liw/w5;->c()I

    .line 1527
    .line 1528
    .line 1529
    move-result v5

    .line 1530
    goto :goto_1c

    .line 1531
    :cond_17
    check-cast v5, Ljava/lang/String;

    .line 1532
    .line 1533
    invoke-static {v0}, Liw/z5;->y0(I)I

    .line 1534
    .line 1535
    .line 1536
    move-result v0

    .line 1537
    invoke-static {v5}, Liw/a9;->b(Ljava/lang/String;)I

    .line 1538
    .line 1539
    .line 1540
    move-result v5

    .line 1541
    goto :goto_1c

    .line 1542
    :pswitch_3d
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 1543
    .line 1544
    .line 1545
    move-result v5

    .line 1546
    if-eqz v5, :cond_18

    .line 1547
    .line 1548
    shl-int/lit8 v0, v12, 0x3

    .line 1549
    .line 1550
    invoke-static {v0, v15, v9}, Liw/y2;->a(III)I

    .line 1551
    .line 1552
    .line 1553
    move-result v9

    .line 1554
    goto :goto_1d

    .line 1555
    :pswitch_3e
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 1556
    .line 1557
    .line 1558
    move-result v5

    .line 1559
    if-eqz v5, :cond_18

    .line 1560
    .line 1561
    goto/16 :goto_1b

    .line 1562
    .line 1563
    :pswitch_3f
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 1564
    .line 1565
    .line 1566
    move-result v5

    .line 1567
    if-eqz v5, :cond_18

    .line 1568
    .line 1569
    goto/16 :goto_1a

    .line 1570
    .line 1571
    :pswitch_40
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 1572
    .line 1573
    .line 1574
    move-result v5

    .line 1575
    if-eqz v5, :cond_18

    .line 1576
    .line 1577
    shl-int/lit8 v0, v12, 0x3

    .line 1578
    .line 1579
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1580
    .line 1581
    .line 1582
    move-result v5

    .line 1583
    int-to-long v7, v5

    .line 1584
    invoke-static {v0}, Liw/z5;->y0(I)I

    .line 1585
    .line 1586
    .line 1587
    move-result v0

    .line 1588
    invoke-static {v7, v8}, Liw/z5;->z0(J)I

    .line 1589
    .line 1590
    .line 1591
    move-result v5

    .line 1592
    goto/16 :goto_18

    .line 1593
    .line 1594
    :pswitch_41
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 1595
    .line 1596
    .line 1597
    move-result v5

    .line 1598
    if-eqz v5, :cond_18

    .line 1599
    .line 1600
    shl-int/lit8 v0, v12, 0x3

    .line 1601
    .line 1602
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 1603
    .line 1604
    .line 1605
    move-result-wide v7

    .line 1606
    invoke-static {v0}, Liw/z5;->y0(I)I

    .line 1607
    .line 1608
    .line 1609
    move-result v0

    .line 1610
    invoke-static {v7, v8}, Liw/z5;->z0(J)I

    .line 1611
    .line 1612
    .line 1613
    move-result v5

    .line 1614
    goto/16 :goto_18

    .line 1615
    .line 1616
    :pswitch_42
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 1617
    .line 1618
    .line 1619
    move-result v5

    .line 1620
    if-eqz v5, :cond_18

    .line 1621
    .line 1622
    shl-int/lit8 v0, v12, 0x3

    .line 1623
    .line 1624
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 1625
    .line 1626
    .line 1627
    move-result-wide v7

    .line 1628
    invoke-static {v0}, Liw/z5;->y0(I)I

    .line 1629
    .line 1630
    .line 1631
    move-result v0

    .line 1632
    invoke-static {v7, v8}, Liw/z5;->z0(J)I

    .line 1633
    .line 1634
    .line 1635
    move-result v5

    .line 1636
    goto/16 :goto_18

    .line 1637
    .line 1638
    :pswitch_43
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 1639
    .line 1640
    .line 1641
    move-result v5

    .line 1642
    if-eqz v5, :cond_18

    .line 1643
    .line 1644
    goto/16 :goto_1b

    .line 1645
    .line 1646
    :pswitch_44
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 1647
    .line 1648
    .line 1649
    move-result v5

    .line 1650
    if-eqz v5, :cond_18

    .line 1651
    .line 1652
    goto/16 :goto_1a

    .line 1653
    .line 1654
    :cond_18
    :goto_1d
    add-int/lit8 v2, v2, 0x3

    .line 1655
    .line 1656
    move-object/from16 v0, p0

    .line 1657
    .line 1658
    move-object/from16 v1, p1

    .line 1659
    .line 1660
    const v8, 0xfffff

    .line 1661
    .line 1662
    .line 1663
    goto/16 :goto_0

    .line 1664
    .line 1665
    :cond_19
    move-object/from16 v0, p1

    .line 1666
    .line 1667
    check-cast v0, Liw/o6;

    .line 1668
    .line 1669
    iget-object v0, v0, Liw/o6;->zzc:Liw/o8;

    .line 1670
    .line 1671
    invoke-virtual {v0}, Liw/o8;->c()I

    .line 1672
    .line 1673
    .line 1674
    move-result v0

    .line 1675
    add-int/2addr v0, v9

    .line 1676
    return v0

    .line 1677
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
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
        :pswitch_33
        :pswitch_32
        :pswitch_31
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

.method public final c()Liw/o6;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/r7;->e:Liw/k5;

    .line 2
    .line 3
    check-cast p0, Liw/o6;

    .line 4
    .line 5
    invoke-virtual {p0}, Liw/o6;->f()Liw/o6;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public final d(Ljava/lang/Object;)Z
    .locals 14

    .line 1
    const/4 v0, 0x0

    .line 2
    const v1, 0xfffff

    .line 3
    .line 4
    .line 5
    move v2, v0

    .line 6
    move v4, v2

    .line 7
    move v3, v1

    .line 8
    :goto_0
    iget v5, p0, Liw/r7;->g:I

    .line 9
    .line 10
    const/4 v6, 0x1

    .line 11
    if-ge v2, v5, :cond_a

    .line 12
    .line 13
    iget-object v5, p0, Liw/r7;->f:[I

    .line 14
    .line 15
    aget v9, v5, v2

    .line 16
    .line 17
    invoke-virtual {p0, v9}, Liw/r7;->j(I)I

    .line 18
    .line 19
    .line 20
    move-result v5

    .line 21
    add-int/lit8 v7, v9, 0x2

    .line 22
    .line 23
    iget-object v13, p0, Liw/r7;->a:[I

    .line 24
    .line 25
    aget v7, v13, v7

    .line 26
    .line 27
    and-int v8, v7, v1

    .line 28
    .line 29
    ushr-int/lit8 v7, v7, 0x14

    .line 30
    .line 31
    shl-int v12, v6, v7

    .line 32
    .line 33
    if-eq v8, v3, :cond_1

    .line 34
    .line 35
    if-eq v8, v1, :cond_0

    .line 36
    .line 37
    int-to-long v3, v8

    .line 38
    sget-object v6, Liw/r7;->k:Lsun/misc/Unsafe;

    .line 39
    .line 40
    invoke-virtual {v6, p1, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 41
    .line 42
    .line 43
    move-result v4

    .line 44
    :cond_0
    move v11, v4

    .line 45
    move v10, v8

    .line 46
    goto :goto_1

    .line 47
    :cond_1
    move v10, v3

    .line 48
    move v11, v4

    .line 49
    :goto_1
    const/high16 v3, 0x10000000

    .line 50
    .line 51
    and-int/2addr v3, v5

    .line 52
    move-object v7, p0

    .line 53
    move-object v8, p1

    .line 54
    if-eqz v3, :cond_2

    .line 55
    .line 56
    invoke-virtual/range {v7 .. v12}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 57
    .line 58
    .line 59
    move-result p0

    .line 60
    if-nez p0, :cond_2

    .line 61
    .line 62
    goto/16 :goto_3

    .line 63
    .line 64
    :cond_2
    invoke-static {v5}, Liw/r7;->k(I)I

    .line 65
    .line 66
    .line 67
    move-result p0

    .line 68
    const/16 p1, 0x9

    .line 69
    .line 70
    if-eq p0, p1, :cond_8

    .line 71
    .line 72
    const/16 p1, 0x11

    .line 73
    .line 74
    if-eq p0, p1, :cond_8

    .line 75
    .line 76
    const/16 p1, 0x1b

    .line 77
    .line 78
    if-eq p0, p1, :cond_6

    .line 79
    .line 80
    const/16 p1, 0x3c

    .line 81
    .line 82
    if-eq p0, p1, :cond_5

    .line 83
    .line 84
    const/16 p1, 0x44

    .line 85
    .line 86
    if-eq p0, p1, :cond_5

    .line 87
    .line 88
    const/16 p1, 0x31

    .line 89
    .line 90
    if-eq p0, p1, :cond_6

    .line 91
    .line 92
    const/16 p1, 0x32

    .line 93
    .line 94
    if-eq p0, p1, :cond_3

    .line 95
    .line 96
    goto/16 :goto_4

    .line 97
    .line 98
    :cond_3
    and-int p0, v5, v1

    .line 99
    .line 100
    int-to-long p0, p0

    .line 101
    invoke-static {v8, p0, p1}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object p0

    .line 105
    check-cast p0, Liw/i7;

    .line 106
    .line 107
    invoke-virtual {p0}, Ljava/util/HashMap;->isEmpty()Z

    .line 108
    .line 109
    .line 110
    move-result p0

    .line 111
    if-eqz p0, :cond_4

    .line 112
    .line 113
    goto :goto_4

    .line 114
    :cond_4
    invoke-virtual {v7, v9}, Liw/r7;->C(I)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object p0

    .line 118
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 119
    .line 120
    .line 121
    new-instance p0, Ljava/lang/ClassCastException;

    .line 122
    .line 123
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 124
    .line 125
    .line 126
    throw p0

    .line 127
    :cond_5
    aget p0, v13, v9

    .line 128
    .line 129
    invoke-virtual {v7, v8, p0, v9}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 130
    .line 131
    .line 132
    move-result p0

    .line 133
    if-eqz p0, :cond_9

    .line 134
    .line 135
    invoke-virtual {v7, v9}, Liw/r7;->B(I)Liw/e8;

    .line 136
    .line 137
    .line 138
    move-result-object p0

    .line 139
    and-int p1, v5, v1

    .line 140
    .line 141
    int-to-long v3, p1

    .line 142
    invoke-static {v8, v3, v4}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 143
    .line 144
    .line 145
    move-result-object p1

    .line 146
    invoke-interface {p0, p1}, Liw/e8;->d(Ljava/lang/Object;)Z

    .line 147
    .line 148
    .line 149
    move-result p0

    .line 150
    if-nez p0, :cond_9

    .line 151
    .line 152
    goto :goto_3

    .line 153
    :cond_6
    and-int p0, v5, v1

    .line 154
    .line 155
    int-to-long p0, p0

    .line 156
    invoke-static {v8, p0, p1}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 157
    .line 158
    .line 159
    move-result-object p0

    .line 160
    check-cast p0, Ljava/util/List;

    .line 161
    .line 162
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    .line 163
    .line 164
    .line 165
    move-result p1

    .line 166
    if-nez p1, :cond_9

    .line 167
    .line 168
    invoke-virtual {v7, v9}, Liw/r7;->B(I)Liw/e8;

    .line 169
    .line 170
    .line 171
    move-result-object p1

    .line 172
    move v3, v0

    .line 173
    :goto_2
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 174
    .line 175
    .line 176
    move-result v4

    .line 177
    if-ge v3, v4, :cond_9

    .line 178
    .line 179
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 180
    .line 181
    .line 182
    move-result-object v4

    .line 183
    invoke-interface {p1, v4}, Liw/e8;->d(Ljava/lang/Object;)Z

    .line 184
    .line 185
    .line 186
    move-result v4

    .line 187
    if-nez v4, :cond_7

    .line 188
    .line 189
    goto :goto_3

    .line 190
    :cond_7
    add-int/lit8 v3, v3, 0x1

    .line 191
    .line 192
    goto :goto_2

    .line 193
    :cond_8
    invoke-virtual/range {v7 .. v12}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    .line 194
    .line 195
    .line 196
    move-result p0

    .line 197
    if-eqz p0, :cond_9

    .line 198
    .line 199
    invoke-virtual {v7, v9}, Liw/r7;->B(I)Liw/e8;

    .line 200
    .line 201
    .line 202
    move-result-object p0

    .line 203
    and-int p1, v5, v1

    .line 204
    .line 205
    int-to-long v3, p1

    .line 206
    invoke-static {v8, v3, v4}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 207
    .line 208
    .line 209
    move-result-object p1

    .line 210
    invoke-interface {p0, p1}, Liw/e8;->d(Ljava/lang/Object;)Z

    .line 211
    .line 212
    .line 213
    move-result p0

    .line 214
    if-nez p0, :cond_9

    .line 215
    .line 216
    :goto_3
    return v0

    .line 217
    :cond_9
    :goto_4
    add-int/lit8 v2, v2, 0x1

    .line 218
    .line 219
    move-object p0, v7

    .line 220
    move-object p1, v8

    .line 221
    move v3, v10

    .line 222
    move v4, v11

    .line 223
    goto/16 :goto_0

    .line 224
    .line 225
    :cond_a
    return v6
.end method

.method public final e(Liw/o6;Liw/o6;)Z
    .locals 9

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_0
    iget-object v2, p0, Liw/r7;->a:[I

    .line 4
    .line 5
    array-length v3, v2

    .line 6
    const v4, 0xfffff

    .line 7
    .line 8
    .line 9
    if-ge v1, v3, :cond_3

    .line 10
    .line 11
    invoke-virtual {p0, v1}, Liw/r7;->j(I)I

    .line 12
    .line 13
    .line 14
    move-result v3

    .line 15
    invoke-static {v3}, Liw/r7;->k(I)I

    .line 16
    .line 17
    .line 18
    move-result v5

    .line 19
    const/16 v6, 0x32

    .line 20
    .line 21
    if-le v5, v6, :cond_0

    .line 22
    .line 23
    const/16 v6, 0x45

    .line 24
    .line 25
    if-ge v5, v6, :cond_0

    .line 26
    .line 27
    goto/16 :goto_2

    .line 28
    .line 29
    :cond_0
    and-int/2addr v3, v4

    .line 30
    int-to-long v6, v3

    .line 31
    packed-switch v5, :pswitch_data_0

    .line 32
    .line 33
    .line 34
    goto/16 :goto_2

    .line 35
    .line 36
    :pswitch_0
    add-int/lit8 v3, v1, 0x2

    .line 37
    .line 38
    aget v2, v2, v3

    .line 39
    .line 40
    and-int/2addr v2, v4

    .line 41
    int-to-long v2, v2

    .line 42
    invoke-static {p1, v2, v3}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 43
    .line 44
    .line 45
    move-result v4

    .line 46
    invoke-static {p2, v2, v3}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 47
    .line 48
    .line 49
    move-result v2

    .line 50
    if-ne v4, v2, :cond_1

    .line 51
    .line 52
    invoke-static {p1, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    invoke-static {p2, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v3

    .line 60
    invoke-static {v2, v3}, Liw/f8;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    move-result v2

    .line 64
    if-eqz v2, :cond_9

    .line 65
    .line 66
    goto/16 :goto_2

    .line 67
    .line 68
    :cond_1
    return v0

    .line 69
    :pswitch_1
    invoke-static {p1, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v2

    .line 73
    invoke-static {p2, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v3

    .line 77
    invoke-static {v2, v3}, Liw/f8;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result v2

    .line 81
    goto :goto_1

    .line 82
    :pswitch_2
    invoke-static {p1, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v2

    .line 86
    invoke-static {p2, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v3

    .line 90
    invoke-static {v2, v3}, Liw/f8;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 91
    .line 92
    .line 93
    move-result v2

    .line 94
    :goto_1
    if-nez v2, :cond_2

    .line 95
    .line 96
    goto/16 :goto_6

    .line 97
    .line 98
    :pswitch_3
    invoke-virtual {p0, p1, p2, v1}, Liw/r7;->p(Liw/o6;Liw/o6;I)Z

    .line 99
    .line 100
    .line 101
    move-result v2

    .line 102
    if-eqz v2, :cond_9

    .line 103
    .line 104
    invoke-static {p1, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v2

    .line 108
    invoke-static {p2, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    move-result-object v3

    .line 112
    invoke-static {v2, v3}, Liw/f8;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 113
    .line 114
    .line 115
    move-result v2

    .line 116
    if-eqz v2, :cond_9

    .line 117
    .line 118
    goto/16 :goto_2

    .line 119
    .line 120
    :pswitch_4
    invoke-virtual {p0, p1, p2, v1}, Liw/r7;->p(Liw/o6;Liw/o6;I)Z

    .line 121
    .line 122
    .line 123
    move-result v2

    .line 124
    if-eqz v2, :cond_9

    .line 125
    .line 126
    invoke-static {p1, v6, v7}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 127
    .line 128
    .line 129
    move-result-wide v2

    .line 130
    invoke-static {p2, v6, v7}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 131
    .line 132
    .line 133
    move-result-wide v4

    .line 134
    cmp-long v2, v2, v4

    .line 135
    .line 136
    if-nez v2, :cond_9

    .line 137
    .line 138
    goto/16 :goto_2

    .line 139
    .line 140
    :pswitch_5
    invoke-virtual {p0, p1, p2, v1}, Liw/r7;->p(Liw/o6;Liw/o6;I)Z

    .line 141
    .line 142
    .line 143
    move-result v2

    .line 144
    if-eqz v2, :cond_9

    .line 145
    .line 146
    invoke-static {p1, v6, v7}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 147
    .line 148
    .line 149
    move-result v2

    .line 150
    invoke-static {p2, v6, v7}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 151
    .line 152
    .line 153
    move-result v3

    .line 154
    if-ne v2, v3, :cond_9

    .line 155
    .line 156
    goto/16 :goto_2

    .line 157
    .line 158
    :pswitch_6
    invoke-virtual {p0, p1, p2, v1}, Liw/r7;->p(Liw/o6;Liw/o6;I)Z

    .line 159
    .line 160
    .line 161
    move-result v2

    .line 162
    if-eqz v2, :cond_9

    .line 163
    .line 164
    invoke-static {p1, v6, v7}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 165
    .line 166
    .line 167
    move-result-wide v2

    .line 168
    invoke-static {p2, v6, v7}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 169
    .line 170
    .line 171
    move-result-wide v4

    .line 172
    cmp-long v2, v2, v4

    .line 173
    .line 174
    if-nez v2, :cond_9

    .line 175
    .line 176
    goto/16 :goto_2

    .line 177
    .line 178
    :pswitch_7
    invoke-virtual {p0, p1, p2, v1}, Liw/r7;->p(Liw/o6;Liw/o6;I)Z

    .line 179
    .line 180
    .line 181
    move-result v2

    .line 182
    if-eqz v2, :cond_9

    .line 183
    .line 184
    invoke-static {p1, v6, v7}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 185
    .line 186
    .line 187
    move-result v2

    .line 188
    invoke-static {p2, v6, v7}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 189
    .line 190
    .line 191
    move-result v3

    .line 192
    if-ne v2, v3, :cond_9

    .line 193
    .line 194
    goto/16 :goto_2

    .line 195
    .line 196
    :pswitch_8
    invoke-virtual {p0, p1, p2, v1}, Liw/r7;->p(Liw/o6;Liw/o6;I)Z

    .line 197
    .line 198
    .line 199
    move-result v2

    .line 200
    if-eqz v2, :cond_9

    .line 201
    .line 202
    invoke-static {p1, v6, v7}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 203
    .line 204
    .line 205
    move-result v2

    .line 206
    invoke-static {p2, v6, v7}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 207
    .line 208
    .line 209
    move-result v3

    .line 210
    if-ne v2, v3, :cond_9

    .line 211
    .line 212
    goto/16 :goto_2

    .line 213
    .line 214
    :pswitch_9
    invoke-virtual {p0, p1, p2, v1}, Liw/r7;->p(Liw/o6;Liw/o6;I)Z

    .line 215
    .line 216
    .line 217
    move-result v2

    .line 218
    if-eqz v2, :cond_9

    .line 219
    .line 220
    invoke-static {p1, v6, v7}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 221
    .line 222
    .line 223
    move-result v2

    .line 224
    invoke-static {p2, v6, v7}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 225
    .line 226
    .line 227
    move-result v3

    .line 228
    if-ne v2, v3, :cond_9

    .line 229
    .line 230
    goto/16 :goto_2

    .line 231
    .line 232
    :pswitch_a
    invoke-virtual {p0, p1, p2, v1}, Liw/r7;->p(Liw/o6;Liw/o6;I)Z

    .line 233
    .line 234
    .line 235
    move-result v2

    .line 236
    if-eqz v2, :cond_9

    .line 237
    .line 238
    invoke-static {p1, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 239
    .line 240
    .line 241
    move-result-object v2

    .line 242
    invoke-static {p2, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 243
    .line 244
    .line 245
    move-result-object v3

    .line 246
    invoke-static {v2, v3}, Liw/f8;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 247
    .line 248
    .line 249
    move-result v2

    .line 250
    if-eqz v2, :cond_9

    .line 251
    .line 252
    goto/16 :goto_2

    .line 253
    .line 254
    :pswitch_b
    invoke-virtual {p0, p1, p2, v1}, Liw/r7;->p(Liw/o6;Liw/o6;I)Z

    .line 255
    .line 256
    .line 257
    move-result v2

    .line 258
    if-eqz v2, :cond_9

    .line 259
    .line 260
    invoke-static {p1, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 261
    .line 262
    .line 263
    move-result-object v2

    .line 264
    invoke-static {p2, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 265
    .line 266
    .line 267
    move-result-object v3

    .line 268
    invoke-static {v2, v3}, Liw/f8;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 269
    .line 270
    .line 271
    move-result v2

    .line 272
    if-eqz v2, :cond_9

    .line 273
    .line 274
    goto/16 :goto_2

    .line 275
    .line 276
    :pswitch_c
    invoke-virtual {p0, p1, p2, v1}, Liw/r7;->p(Liw/o6;Liw/o6;I)Z

    .line 277
    .line 278
    .line 279
    move-result v2

    .line 280
    if-eqz v2, :cond_9

    .line 281
    .line 282
    invoke-static {p1, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 283
    .line 284
    .line 285
    move-result-object v2

    .line 286
    invoke-static {p2, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 287
    .line 288
    .line 289
    move-result-object v3

    .line 290
    invoke-static {v2, v3}, Liw/f8;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 291
    .line 292
    .line 293
    move-result v2

    .line 294
    if-eqz v2, :cond_9

    .line 295
    .line 296
    goto/16 :goto_2

    .line 297
    .line 298
    :pswitch_d
    invoke-virtual {p0, p1, p2, v1}, Liw/r7;->p(Liw/o6;Liw/o6;I)Z

    .line 299
    .line 300
    .line 301
    move-result v2

    .line 302
    if-eqz v2, :cond_9

    .line 303
    .line 304
    sget-object v2, Liw/w8;->c:Liw/u8;

    .line 305
    .line 306
    invoke-virtual {v2, p1, v6, v7}, Liw/u8;->b(Ljava/lang/Object;J)Z

    .line 307
    .line 308
    .line 309
    move-result v3

    .line 310
    invoke-virtual {v2, p2, v6, v7}, Liw/u8;->b(Ljava/lang/Object;J)Z

    .line 311
    .line 312
    .line 313
    move-result v2

    .line 314
    if-ne v3, v2, :cond_9

    .line 315
    .line 316
    goto/16 :goto_2

    .line 317
    .line 318
    :pswitch_e
    invoke-virtual {p0, p1, p2, v1}, Liw/r7;->p(Liw/o6;Liw/o6;I)Z

    .line 319
    .line 320
    .line 321
    move-result v2

    .line 322
    if-eqz v2, :cond_9

    .line 323
    .line 324
    invoke-static {p1, v6, v7}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 325
    .line 326
    .line 327
    move-result v2

    .line 328
    invoke-static {p2, v6, v7}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 329
    .line 330
    .line 331
    move-result v3

    .line 332
    if-ne v2, v3, :cond_9

    .line 333
    .line 334
    goto/16 :goto_2

    .line 335
    .line 336
    :pswitch_f
    invoke-virtual {p0, p1, p2, v1}, Liw/r7;->p(Liw/o6;Liw/o6;I)Z

    .line 337
    .line 338
    .line 339
    move-result v2

    .line 340
    if-eqz v2, :cond_9

    .line 341
    .line 342
    invoke-static {p1, v6, v7}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 343
    .line 344
    .line 345
    move-result-wide v2

    .line 346
    invoke-static {p2, v6, v7}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 347
    .line 348
    .line 349
    move-result-wide v4

    .line 350
    cmp-long v2, v2, v4

    .line 351
    .line 352
    if-nez v2, :cond_9

    .line 353
    .line 354
    goto/16 :goto_2

    .line 355
    .line 356
    :pswitch_10
    invoke-virtual {p0, p1, p2, v1}, Liw/r7;->p(Liw/o6;Liw/o6;I)Z

    .line 357
    .line 358
    .line 359
    move-result v2

    .line 360
    if-eqz v2, :cond_9

    .line 361
    .line 362
    invoke-static {p1, v6, v7}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 363
    .line 364
    .line 365
    move-result v2

    .line 366
    invoke-static {p2, v6, v7}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 367
    .line 368
    .line 369
    move-result v3

    .line 370
    if-ne v2, v3, :cond_9

    .line 371
    .line 372
    goto :goto_2

    .line 373
    :pswitch_11
    invoke-virtual {p0, p1, p2, v1}, Liw/r7;->p(Liw/o6;Liw/o6;I)Z

    .line 374
    .line 375
    .line 376
    move-result v2

    .line 377
    if-eqz v2, :cond_9

    .line 378
    .line 379
    invoke-static {p1, v6, v7}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 380
    .line 381
    .line 382
    move-result-wide v2

    .line 383
    invoke-static {p2, v6, v7}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 384
    .line 385
    .line 386
    move-result-wide v4

    .line 387
    cmp-long v2, v2, v4

    .line 388
    .line 389
    if-nez v2, :cond_9

    .line 390
    .line 391
    goto :goto_2

    .line 392
    :pswitch_12
    invoke-virtual {p0, p1, p2, v1}, Liw/r7;->p(Liw/o6;Liw/o6;I)Z

    .line 393
    .line 394
    .line 395
    move-result v2

    .line 396
    if-eqz v2, :cond_9

    .line 397
    .line 398
    invoke-static {p1, v6, v7}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 399
    .line 400
    .line 401
    move-result-wide v2

    .line 402
    invoke-static {p2, v6, v7}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 403
    .line 404
    .line 405
    move-result-wide v4

    .line 406
    cmp-long v2, v2, v4

    .line 407
    .line 408
    if-nez v2, :cond_9

    .line 409
    .line 410
    goto :goto_2

    .line 411
    :pswitch_13
    invoke-virtual {p0, p1, p2, v1}, Liw/r7;->p(Liw/o6;Liw/o6;I)Z

    .line 412
    .line 413
    .line 414
    move-result v2

    .line 415
    if-eqz v2, :cond_9

    .line 416
    .line 417
    sget-object v2, Liw/w8;->c:Liw/u8;

    .line 418
    .line 419
    invoke-virtual {v2, p1, v6, v7}, Liw/u8;->d(Ljava/lang/Object;J)F

    .line 420
    .line 421
    .line 422
    move-result v3

    .line 423
    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 424
    .line 425
    .line 426
    move-result v3

    .line 427
    invoke-virtual {v2, p2, v6, v7}, Liw/u8;->d(Ljava/lang/Object;J)F

    .line 428
    .line 429
    .line 430
    move-result v2

    .line 431
    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 432
    .line 433
    .line 434
    move-result v2

    .line 435
    if-ne v3, v2, :cond_9

    .line 436
    .line 437
    goto :goto_2

    .line 438
    :pswitch_14
    invoke-virtual {p0, p1, p2, v1}, Liw/r7;->p(Liw/o6;Liw/o6;I)Z

    .line 439
    .line 440
    .line 441
    move-result v2

    .line 442
    if-eqz v2, :cond_9

    .line 443
    .line 444
    sget-object v2, Liw/w8;->c:Liw/u8;

    .line 445
    .line 446
    invoke-virtual {v2, p1, v6, v7}, Liw/u8;->f(Ljava/lang/Object;J)D

    .line 447
    .line 448
    .line 449
    move-result-wide v3

    .line 450
    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    .line 451
    .line 452
    .line 453
    move-result-wide v3

    .line 454
    invoke-virtual {v2, p2, v6, v7}, Liw/u8;->f(Ljava/lang/Object;J)D

    .line 455
    .line 456
    .line 457
    move-result-wide v5

    .line 458
    invoke-static {v5, v6}, Ljava/lang/Double;->doubleToLongBits(D)J

    .line 459
    .line 460
    .line 461
    move-result-wide v5

    .line 462
    cmp-long v2, v3, v5

    .line 463
    .line 464
    if-nez v2, :cond_9

    .line 465
    .line 466
    :cond_2
    :goto_2
    add-int/lit8 v1, v1, 0x3

    .line 467
    .line 468
    goto/16 :goto_0

    .line 469
    .line 470
    :cond_3
    iget v1, p0, Liw/r7;->h:I

    .line 471
    .line 472
    :goto_3
    iget-object v3, p0, Liw/r7;->f:[I

    .line 473
    .line 474
    array-length v5, v3

    .line 475
    const/4 v6, 0x1

    .line 476
    if-ge v1, v5, :cond_8

    .line 477
    .line 478
    aget v3, v3, v1

    .line 479
    .line 480
    add-int/lit8 v5, v3, 0x2

    .line 481
    .line 482
    aget v5, v2, v5

    .line 483
    .line 484
    and-int/2addr v5, v4

    .line 485
    int-to-long v7, v5

    .line 486
    invoke-static {p1, v7, v8}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 487
    .line 488
    .line 489
    move-result v5

    .line 490
    invoke-static {p2, v7, v8}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 491
    .line 492
    .line 493
    move-result v7

    .line 494
    if-ne v5, v7, :cond_4

    .line 495
    .line 496
    goto :goto_4

    .line 497
    :cond_4
    move v6, v0

    .line 498
    :goto_4
    if-nez v6, :cond_5

    .line 499
    .line 500
    goto :goto_6

    .line 501
    :cond_5
    invoke-virtual {p0, p1, v0, v3}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 502
    .line 503
    .line 504
    move-result v5

    .line 505
    if-eqz v5, :cond_6

    .line 506
    .line 507
    goto :goto_5

    .line 508
    :cond_6
    invoke-virtual {p0, v3}, Liw/r7;->j(I)I

    .line 509
    .line 510
    .line 511
    move-result v3

    .line 512
    and-int/2addr v3, v4

    .line 513
    int-to-long v5, v3

    .line 514
    invoke-static {p1, v5, v6}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 515
    .line 516
    .line 517
    move-result-object v3

    .line 518
    invoke-static {p2, v5, v6}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 519
    .line 520
    .line 521
    move-result-object v5

    .line 522
    invoke-static {v3, v5}, Liw/f8;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 523
    .line 524
    .line 525
    move-result v3

    .line 526
    if-nez v3, :cond_7

    .line 527
    .line 528
    goto :goto_6

    .line 529
    :cond_7
    :goto_5
    add-int/lit8 v1, v1, 0x1

    .line 530
    .line 531
    goto :goto_3

    .line 532
    :cond_8
    iget-object p0, p1, Liw/o6;->zzc:Liw/o8;

    .line 533
    .line 534
    iget-object p1, p2, Liw/o6;->zzc:Liw/o8;

    .line 535
    .line 536
    invoke-virtual {p0, p1}, Liw/o8;->equals(Ljava/lang/Object;)Z

    .line 537
    .line 538
    .line 539
    move-result p0

    .line 540
    if-nez p0, :cond_a

    .line 541
    .line 542
    :cond_9
    :goto_6
    return v0

    .line 543
    :cond_a
    return v6

    .line 544
    nop

    .line 545
    :pswitch_data_0
    .packed-switch 0x0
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
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final f(Ljava/lang/Object;[BIILiw/n5;)V
    .locals 7

    .line 1
    const/4 v5, 0x0

    .line 2
    move-object v0, p0

    .line 3
    move-object v1, p1

    .line 4
    move-object v2, p2

    .line 5
    move v3, p3

    .line 6
    move v4, p4

    .line 7
    move-object v6, p5

    .line 8
    invoke-virtual/range {v0 .. v6}, Liw/r7;->w(Ljava/lang/Object;[BIIILiw/n5;)I

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final g(Ljava/lang/Object;Liw/q;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v6, p2

    .line 1
    iget-object v2, v6, Liw/q;->a:Ljava/lang/Object;

    move-object v7, v2

    check-cast v7, Liw/z5;

    .line 2
    sget-object v8, Liw/r7;->k:Lsun/misc/Unsafe;

    const v10, 0xfffff

    move v3, v10

    const/4 v2, 0x0

    const/4 v4, 0x0

    :goto_0
    iget-object v5, v0, Liw/r7;->a:[I

    array-length v11, v5

    if-ge v2, v11, :cond_c

    .line 3
    invoke-virtual {v0, v2}, Liw/r7;->j(I)I

    move-result v11

    invoke-static {v11}, Liw/r7;->k(I)I

    move-result v12

    .line 4
    aget v13, v5, v2

    const/16 v14, 0x11

    const/4 v15, 0x1

    if-gt v12, v14, :cond_2

    add-int/lit8 v14, v2, 0x2

    .line 5
    aget v14, v5, v14

    and-int v9, v14, v10

    if-eq v9, v3, :cond_1

    if-ne v9, v10, :cond_0

    const/4 v4, 0x0

    goto :goto_1

    :cond_0
    int-to-long v3, v9

    .line 6
    invoke-virtual {v8, v1, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v3

    move v4, v3

    :goto_1
    move v3, v9

    :cond_1
    ushr-int/lit8 v9, v14, 0x14

    shl-int v9, v15, v9

    move/from16 v18, v9

    move-object v9, v5

    move/from16 v5, v18

    goto :goto_2

    :cond_2
    move-object v9, v5

    const/4 v5, 0x0

    :goto_2
    and-int/2addr v11, v10

    int-to-long v10, v11

    const/16 v17, 0x3f

    const/4 v14, 0x4

    const/4 v15, 0x3

    packed-switch v12, :pswitch_data_0

    :cond_3
    :goto_3
    const/4 v12, 0x0

    goto/16 :goto_c

    .line 7
    :pswitch_0
    invoke-virtual {v0, v1, v13, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 8
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v2}, Liw/r7;->B(I)Liw/e8;

    move-result-object v9

    .line 9
    check-cast v5, Liw/k5;

    .line 10
    invoke-virtual {v7, v13, v15}, Liw/z5;->m0(II)V

    .line 11
    invoke-interface {v9, v5, v6}, Liw/e8;->g(Ljava/lang/Object;Liw/q;)V

    .line 12
    invoke-virtual {v7, v13, v14}, Liw/z5;->m0(II)V

    goto :goto_3

    .line 13
    :pswitch_1
    invoke-virtual {v0, v1, v13, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 14
    invoke-static {v1, v10, v11}, Liw/r7;->o(Ljava/lang/Object;J)J

    move-result-wide v9

    add-long v11, v9, v9

    shr-long v9, v9, v17

    xor-long/2addr v9, v11

    .line 15
    invoke-virtual {v7, v13, v9, v10}, Liw/z5;->p0(IJ)V

    goto :goto_3

    .line 16
    :pswitch_2
    invoke-virtual {v0, v1, v13, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 17
    invoke-static {v1, v10, v11}, Liw/r7;->n(Ljava/lang/Object;J)I

    move-result v5

    add-int v9, v5, v5

    shr-int/lit8 v5, v5, 0x1f

    xor-int/2addr v5, v9

    .line 18
    invoke-virtual {v7, v13, v5}, Liw/z5;->n0(II)V

    goto :goto_3

    .line 19
    :pswitch_3
    invoke-virtual {v0, v1, v13, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 20
    invoke-static {v1, v10, v11}, Liw/r7;->o(Ljava/lang/Object;J)J

    move-result-wide v9

    .line 21
    invoke-virtual {v7, v13, v9, v10}, Liw/z5;->q0(IJ)V

    goto :goto_3

    .line 22
    :pswitch_4
    invoke-virtual {v0, v1, v13, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 23
    invoke-static {v1, v10, v11}, Liw/r7;->n(Ljava/lang/Object;J)I

    move-result v5

    .line 24
    invoke-virtual {v7, v13, v5}, Liw/z5;->o0(II)V

    goto :goto_3

    .line 25
    :pswitch_5
    invoke-virtual {v0, v1, v13, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 26
    invoke-static {v1, v10, v11}, Liw/r7;->n(Ljava/lang/Object;J)I

    move-result v5

    shl-int/lit8 v9, v13, 0x3

    .line 27
    invoke-virtual {v7, v9}, Liw/z5;->t0(I)V

    if-ltz v5, :cond_4

    .line 28
    invoke-virtual {v7, v5}, Liw/z5;->t0(I)V

    goto :goto_3

    :cond_4
    int-to-long v9, v5

    .line 29
    invoke-virtual {v7, v9, v10}, Liw/z5;->v0(J)V

    goto :goto_3

    .line 30
    :pswitch_6
    invoke-virtual {v0, v1, v13, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 31
    invoke-static {v1, v10, v11}, Liw/r7;->n(Ljava/lang/Object;J)I

    move-result v5

    .line 32
    invoke-virtual {v7, v13, v5}, Liw/z5;->n0(II)V

    goto/16 :goto_3

    .line 33
    :pswitch_7
    invoke-virtual {v0, v1, v13, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 34
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Liw/w5;

    .line 35
    invoke-virtual {v7, v13, v5}, Liw/z5;->s0(ILiw/w5;)V

    goto/16 :goto_3

    .line 36
    :pswitch_8
    invoke-virtual {v0, v1, v13, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 37
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 38
    invoke-virtual {v0, v2}, Liw/r7;->B(I)Liw/e8;

    move-result-object v9

    invoke-virtual {v6, v13, v5, v9}, Liw/q;->d(ILjava/lang/Object;Liw/e8;)V

    goto/16 :goto_3

    .line 39
    :pswitch_9
    invoke-virtual {v0, v1, v13, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 40
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 41
    instance-of v9, v5, Ljava/lang/String;

    if-eqz v9, :cond_5

    .line 42
    check-cast v5, Ljava/lang/String;

    .line 43
    invoke-virtual {v7, v13, v5}, Liw/z5;->r0(ILjava/lang/String;)V

    goto/16 :goto_3

    .line 44
    :cond_5
    check-cast v5, Liw/w5;

    .line 45
    invoke-virtual {v7, v13, v5}, Liw/z5;->s0(ILiw/w5;)V

    goto/16 :goto_3

    .line 46
    :pswitch_a
    invoke-virtual {v0, v1, v13, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 47
    invoke-static {v1, v10, v11}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    shl-int/lit8 v9, v13, 0x3

    .line 48
    invoke-virtual {v7, v9}, Liw/z5;->t0(I)V

    .line 49
    iget v9, v7, Liw/z5;->s:I

    :try_start_0
    iget-object v10, v7, Liw/z5;->q:[B
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1

    add-int/lit8 v11, v9, 0x1

    :try_start_1
    aput-byte v5, v10, v9
    :try_end_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_0

    iput v11, v7, Liw/z5;->s:I

    goto/16 :goto_3

    :catch_0
    move-exception v0

    move v9, v11

    :goto_4
    move-object/from16 v16, v0

    goto :goto_5

    :catch_1
    move-exception v0

    goto :goto_4

    :goto_5
    iget v0, v7, Liw/z5;->r:I

    new-instance v10, Liw/a6;

    int-to-long v11, v9

    int-to-long v13, v0

    const/4 v15, 0x1

    .line 50
    invoke-direct/range {v10 .. v16}, Liw/a6;-><init>(JJILjava/lang/IndexOutOfBoundsException;)V

    .line 51
    throw v10

    .line 52
    :pswitch_b
    invoke-virtual {v0, v1, v13, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 53
    invoke-static {v1, v10, v11}, Liw/r7;->n(Ljava/lang/Object;J)I

    move-result v5

    .line 54
    invoke-virtual {v7, v13, v5}, Liw/z5;->o0(II)V

    goto/16 :goto_3

    .line 55
    :pswitch_c
    invoke-virtual {v0, v1, v13, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 56
    invoke-static {v1, v10, v11}, Liw/r7;->o(Ljava/lang/Object;J)J

    move-result-wide v9

    .line 57
    invoke-virtual {v7, v13, v9, v10}, Liw/z5;->q0(IJ)V

    goto/16 :goto_3

    .line 58
    :pswitch_d
    invoke-virtual {v0, v1, v13, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 59
    invoke-static {v1, v10, v11}, Liw/r7;->n(Ljava/lang/Object;J)I

    move-result v5

    shl-int/lit8 v9, v13, 0x3

    .line 60
    invoke-virtual {v7, v9}, Liw/z5;->t0(I)V

    if-ltz v5, :cond_6

    .line 61
    invoke-virtual {v7, v5}, Liw/z5;->t0(I)V

    goto/16 :goto_3

    :cond_6
    int-to-long v9, v5

    .line 62
    invoke-virtual {v7, v9, v10}, Liw/z5;->v0(J)V

    goto/16 :goto_3

    .line 63
    :pswitch_e
    invoke-virtual {v0, v1, v13, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 64
    invoke-static {v1, v10, v11}, Liw/r7;->o(Ljava/lang/Object;J)J

    move-result-wide v9

    .line 65
    invoke-virtual {v7, v13, v9, v10}, Liw/z5;->p0(IJ)V

    goto/16 :goto_3

    .line 66
    :pswitch_f
    invoke-virtual {v0, v1, v13, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 67
    invoke-static {v1, v10, v11}, Liw/r7;->o(Ljava/lang/Object;J)J

    move-result-wide v9

    .line 68
    invoke-virtual {v7, v13, v9, v10}, Liw/z5;->p0(IJ)V

    goto/16 :goto_3

    .line 69
    :pswitch_10
    invoke-virtual {v0, v1, v13, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 70
    invoke-static {v1, v10, v11}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    .line 71
    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    invoke-virtual {v7, v13, v5}, Liw/z5;->o0(II)V

    goto/16 :goto_3

    .line 72
    :pswitch_11
    invoke-virtual {v0, v1, v13, v2}, Liw/r7;->t(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 73
    invoke-static {v1, v10, v11}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Double;

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    .line 74
    invoke-static {v9, v10}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v9

    invoke-virtual {v7, v13, v9, v10}, Liw/z5;->q0(IJ)V

    goto/16 :goto_3

    .line 75
    :pswitch_12
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_7

    goto/16 :goto_3

    .line 76
    :cond_7
    invoke-virtual {v0, v2}, Liw/r7;->C(I)Ljava/lang/Object;

    move-result-object v0

    .line 77
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 78
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    .line 79
    :pswitch_13
    aget v5, v9, v2

    .line 80
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 81
    invoke-virtual {v0, v2}, Liw/r7;->B(I)Liw/e8;

    move-result-object v10

    .line 82
    sget-object v11, Liw/f8;->a:Liw/a0;

    if-eqz v9, :cond_3

    .line 83
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_3

    const/4 v11, 0x0

    .line 84
    :goto_6
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v12

    if-ge v11, v12, :cond_3

    .line 85
    invoke-interface {v9, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    .line 86
    check-cast v12, Liw/k5;

    .line 87
    invoke-virtual {v7, v5, v15}, Liw/z5;->m0(II)V

    .line 88
    invoke-interface {v10, v12, v6}, Liw/e8;->g(Ljava/lang/Object;Liw/q;)V

    .line 89
    invoke-virtual {v7, v5, v14}, Liw/z5;->m0(II)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_6

    .line 90
    :pswitch_14
    aget v5, v9, v2

    .line 91
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    const/4 v12, 0x1

    .line 92
    invoke-static {v5, v9, v6, v12}, Liw/f8;->h(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_3

    :pswitch_15
    const/4 v12, 0x1

    .line 93
    aget v5, v9, v2

    .line 94
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 95
    invoke-static {v5, v9, v6, v12}, Liw/f8;->m(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_3

    :pswitch_16
    const/4 v12, 0x1

    .line 96
    aget v5, v9, v2

    .line 97
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 98
    invoke-static {v5, v9, v6, v12}, Liw/f8;->j(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_3

    :pswitch_17
    const/4 v12, 0x1

    .line 99
    aget v5, v9, v2

    .line 100
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 101
    invoke-static {v5, v9, v6, v12}, Liw/f8;->o(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_3

    :pswitch_18
    const/4 v12, 0x1

    .line 102
    aget v5, v9, v2

    .line 103
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 104
    invoke-static {v5, v9, v6, v12}, Liw/f8;->p(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_3

    :pswitch_19
    const/4 v12, 0x1

    .line 105
    aget v5, v9, v2

    .line 106
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 107
    invoke-static {v5, v9, v6, v12}, Liw/f8;->l(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_3

    :pswitch_1a
    const/4 v12, 0x1

    .line 108
    aget v5, v9, v2

    .line 109
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 110
    invoke-static {v5, v9, v6, v12}, Liw/f8;->q(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_3

    :pswitch_1b
    const/4 v12, 0x1

    .line 111
    aget v5, v9, v2

    .line 112
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 113
    invoke-static {v5, v9, v6, v12}, Liw/f8;->n(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_3

    :pswitch_1c
    const/4 v12, 0x1

    .line 114
    aget v5, v9, v2

    .line 115
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 116
    invoke-static {v5, v9, v6, v12}, Liw/f8;->i(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_3

    :pswitch_1d
    const/4 v12, 0x1

    .line 117
    aget v5, v9, v2

    .line 118
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 119
    invoke-static {v5, v9, v6, v12}, Liw/f8;->k(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_3

    :pswitch_1e
    const/4 v12, 0x1

    .line 120
    aget v5, v9, v2

    .line 121
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 122
    invoke-static {v5, v9, v6, v12}, Liw/f8;->g(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_3

    :pswitch_1f
    const/4 v12, 0x1

    .line 123
    aget v5, v9, v2

    .line 124
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 125
    invoke-static {v5, v9, v6, v12}, Liw/f8;->f(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_3

    :pswitch_20
    const/4 v12, 0x1

    .line 126
    aget v5, v9, v2

    .line 127
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 128
    invoke-static {v5, v9, v6, v12}, Liw/f8;->e(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_3

    :pswitch_21
    const/4 v12, 0x1

    .line 129
    aget v5, v9, v2

    .line 130
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 131
    invoke-static {v5, v9, v6, v12}, Liw/f8;->d(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_3

    .line 132
    :pswitch_22
    aget v5, v9, v2

    .line 133
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    const/4 v12, 0x0

    .line 134
    invoke-static {v5, v9, v6, v12}, Liw/f8;->h(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_c

    :pswitch_23
    const/4 v12, 0x0

    .line 135
    aget v5, v9, v2

    .line 136
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 137
    invoke-static {v5, v9, v6, v12}, Liw/f8;->m(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_c

    :pswitch_24
    const/4 v12, 0x0

    .line 138
    aget v5, v9, v2

    .line 139
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 140
    invoke-static {v5, v9, v6, v12}, Liw/f8;->j(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_c

    :pswitch_25
    const/4 v12, 0x0

    .line 141
    aget v5, v9, v2

    .line 142
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 143
    invoke-static {v5, v9, v6, v12}, Liw/f8;->o(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_c

    :pswitch_26
    const/4 v12, 0x0

    .line 144
    aget v5, v9, v2

    .line 145
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 146
    invoke-static {v5, v9, v6, v12}, Liw/f8;->p(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_c

    :pswitch_27
    const/4 v12, 0x0

    .line 147
    aget v5, v9, v2

    .line 148
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 149
    invoke-static {v5, v9, v6, v12}, Liw/f8;->l(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_c

    .line 150
    :pswitch_28
    aget v5, v9, v2

    .line 151
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 152
    sget-object v10, Liw/f8;->a:Liw/a0;

    if-eqz v9, :cond_3

    .line 153
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_3

    const/4 v12, 0x0

    .line 154
    :goto_7
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v10

    if-ge v12, v10, :cond_3

    .line 155
    invoke-interface {v9, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Liw/w5;

    invoke-virtual {v7, v5, v10}, Liw/z5;->s0(ILiw/w5;)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_7

    .line 156
    :pswitch_29
    aget v5, v9, v2

    .line 157
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 158
    invoke-virtual {v0, v2}, Liw/r7;->B(I)Liw/e8;

    move-result-object v10

    .line 159
    sget-object v11, Liw/f8;->a:Liw/a0;

    if-eqz v9, :cond_3

    .line 160
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_3

    const/4 v12, 0x0

    .line 161
    :goto_8
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v11

    if-ge v12, v11, :cond_3

    .line 162
    invoke-interface {v9, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v6, v5, v11, v10}, Liw/q;->d(ILjava/lang/Object;Liw/e8;)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_8

    .line 163
    :pswitch_2a
    aget v5, v9, v2

    .line 164
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 165
    sget-object v10, Liw/f8;->a:Liw/a0;

    if-eqz v9, :cond_3

    .line 166
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_3

    const/4 v12, 0x0

    .line 167
    :goto_9
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v10

    if-ge v12, v10, :cond_3

    .line 168
    invoke-interface {v9, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v7, v5, v10}, Liw/z5;->r0(ILjava/lang/String;)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_9

    .line 169
    :pswitch_2b
    aget v5, v9, v2

    .line 170
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    const/4 v12, 0x0

    .line 171
    invoke-static {v5, v9, v6, v12}, Liw/f8;->q(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_c

    :pswitch_2c
    const/4 v12, 0x0

    .line 172
    aget v5, v9, v2

    .line 173
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 174
    invoke-static {v5, v9, v6, v12}, Liw/f8;->n(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_c

    :pswitch_2d
    const/4 v12, 0x0

    .line 175
    aget v5, v9, v2

    .line 176
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 177
    invoke-static {v5, v9, v6, v12}, Liw/f8;->i(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_c

    :pswitch_2e
    const/4 v12, 0x0

    .line 178
    aget v5, v9, v2

    .line 179
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 180
    invoke-static {v5, v9, v6, v12}, Liw/f8;->k(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_c

    :pswitch_2f
    const/4 v12, 0x0

    .line 181
    aget v5, v9, v2

    .line 182
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 183
    invoke-static {v5, v9, v6, v12}, Liw/f8;->g(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_c

    :pswitch_30
    const/4 v12, 0x0

    .line 184
    aget v5, v9, v2

    .line 185
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 186
    invoke-static {v5, v9, v6, v12}, Liw/f8;->f(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_c

    :pswitch_31
    const/4 v12, 0x0

    .line 187
    aget v5, v9, v2

    .line 188
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 189
    invoke-static {v5, v9, v6, v12}, Liw/f8;->e(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_c

    :pswitch_32
    const/4 v12, 0x0

    .line 190
    aget v5, v9, v2

    .line 191
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 192
    invoke-static {v5, v9, v6, v12}, Liw/f8;->d(ILjava/util/List;Liw/q;Z)V

    goto/16 :goto_c

    :pswitch_33
    const/4 v12, 0x0

    .line 193
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 194
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v2}, Liw/r7;->B(I)Liw/e8;

    move-result-object v9

    .line 195
    check-cast v5, Liw/k5;

    .line 196
    invoke-virtual {v7, v13, v15}, Liw/z5;->m0(II)V

    .line 197
    invoke-interface {v9, v5, v6}, Liw/e8;->g(Ljava/lang/Object;Liw/q;)V

    .line 198
    invoke-virtual {v7, v13, v14}, Liw/z5;->m0(II)V

    goto/16 :goto_c

    :pswitch_34
    const/4 v12, 0x0

    .line 199
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 200
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v9

    add-long v14, v9, v9

    shr-long v9, v9, v17

    xor-long/2addr v9, v14

    .line 201
    invoke-virtual {v7, v13, v9, v10}, Liw/z5;->p0(IJ)V

    goto/16 :goto_c

    :pswitch_35
    const/4 v12, 0x0

    .line 202
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 203
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    add-int v5, v0, v0

    shr-int/lit8 v0, v0, 0x1f

    xor-int/2addr v0, v5

    .line 204
    invoke-virtual {v7, v13, v0}, Liw/z5;->n0(II)V

    goto/16 :goto_c

    :pswitch_36
    const/4 v12, 0x0

    .line 205
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 206
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v9

    .line 207
    invoke-virtual {v7, v13, v9, v10}, Liw/z5;->q0(IJ)V

    goto/16 :goto_c

    :pswitch_37
    const/4 v12, 0x0

    .line 208
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 209
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    .line 210
    invoke-virtual {v7, v13, v0}, Liw/z5;->o0(II)V

    goto/16 :goto_c

    :pswitch_38
    const/4 v12, 0x0

    .line 211
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 212
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    shl-int/lit8 v5, v13, 0x3

    .line 213
    invoke-virtual {v7, v5}, Liw/z5;->t0(I)V

    if-ltz v0, :cond_8

    .line 214
    invoke-virtual {v7, v0}, Liw/z5;->t0(I)V

    goto/16 :goto_c

    :cond_8
    int-to-long v9, v0

    .line 215
    invoke-virtual {v7, v9, v10}, Liw/z5;->v0(J)V

    goto/16 :goto_c

    :pswitch_39
    const/4 v12, 0x0

    .line 216
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 217
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    .line 218
    invoke-virtual {v7, v13, v0}, Liw/z5;->n0(II)V

    goto/16 :goto_c

    :pswitch_3a
    const/4 v12, 0x0

    .line 219
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 220
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Liw/w5;

    .line 221
    invoke-virtual {v7, v13, v0}, Liw/z5;->s0(ILiw/w5;)V

    goto/16 :goto_c

    :pswitch_3b
    const/4 v12, 0x0

    .line 222
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 223
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 224
    invoke-virtual {v0, v2}, Liw/r7;->B(I)Liw/e8;

    move-result-object v9

    invoke-virtual {v6, v13, v5, v9}, Liw/q;->d(ILjava/lang/Object;Liw/e8;)V

    goto/16 :goto_c

    :pswitch_3c
    const/4 v12, 0x0

    .line 225
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 226
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    .line 227
    instance-of v5, v0, Ljava/lang/String;

    if-eqz v5, :cond_9

    .line 228
    check-cast v0, Ljava/lang/String;

    .line 229
    invoke-virtual {v7, v13, v0}, Liw/z5;->r0(ILjava/lang/String;)V

    goto/16 :goto_c

    .line 230
    :cond_9
    check-cast v0, Liw/w5;

    .line 231
    invoke-virtual {v7, v13, v0}, Liw/z5;->s0(ILiw/w5;)V

    goto/16 :goto_c

    :pswitch_3d
    const/4 v12, 0x0

    .line 232
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 233
    sget-object v0, Liw/w8;->c:Liw/u8;

    invoke-virtual {v0, v1, v10, v11}, Liw/u8;->b(Ljava/lang/Object;J)Z

    move-result v0

    shl-int/lit8 v5, v13, 0x3

    .line 234
    invoke-virtual {v7, v5}, Liw/z5;->t0(I)V

    .line 235
    iget v5, v7, Liw/z5;->s:I

    :try_start_2
    iget-object v9, v7, Liw/z5;->q:[B
    :try_end_2
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2 .. :try_end_2} :catch_3

    add-int/lit8 v10, v5, 0x1

    :try_start_3
    aput-byte v0, v9, v5
    :try_end_3
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_3 .. :try_end_3} :catch_2

    iput v10, v7, Liw/z5;->s:I

    goto/16 :goto_c

    :catch_2
    move-exception v0

    move v5, v10

    :goto_a
    move-object v14, v0

    goto :goto_b

    :catch_3
    move-exception v0

    goto :goto_a

    :goto_b
    iget v0, v7, Liw/z5;->r:I

    new-instance v8, Liw/a6;

    int-to-long v9, v5

    int-to-long v11, v0

    const/4 v13, 0x1

    .line 236
    invoke-direct/range {v8 .. v14}, Liw/a6;-><init>(JJILjava/lang/IndexOutOfBoundsException;)V

    .line 237
    throw v8

    :pswitch_3e
    const/4 v12, 0x0

    .line 238
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 239
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    .line 240
    invoke-virtual {v7, v13, v0}, Liw/z5;->o0(II)V

    goto/16 :goto_c

    :pswitch_3f
    const/4 v12, 0x0

    .line 241
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 242
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v9

    .line 243
    invoke-virtual {v7, v13, v9, v10}, Liw/z5;->q0(IJ)V

    goto :goto_c

    :pswitch_40
    const/4 v12, 0x0

    .line 244
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 245
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    shl-int/lit8 v5, v13, 0x3

    .line 246
    invoke-virtual {v7, v5}, Liw/z5;->t0(I)V

    if-ltz v0, :cond_a

    .line 247
    invoke-virtual {v7, v0}, Liw/z5;->t0(I)V

    goto :goto_c

    :cond_a
    int-to-long v9, v0

    .line 248
    invoke-virtual {v7, v9, v10}, Liw/z5;->v0(J)V

    goto :goto_c

    :pswitch_41
    const/4 v12, 0x0

    .line 249
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 250
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v9

    .line 251
    invoke-virtual {v7, v13, v9, v10}, Liw/z5;->p0(IJ)V

    goto :goto_c

    :pswitch_42
    const/4 v12, 0x0

    .line 252
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 253
    invoke-virtual {v8, v1, v10, v11}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v9

    .line 254
    invoke-virtual {v7, v13, v9, v10}, Liw/z5;->p0(IJ)V

    goto :goto_c

    :pswitch_43
    const/4 v12, 0x0

    .line 255
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 256
    sget-object v0, Liw/w8;->c:Liw/u8;

    invoke-virtual {v0, v1, v10, v11}, Liw/u8;->d(Ljava/lang/Object;J)F

    move-result v0

    .line 257
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    invoke-virtual {v7, v13, v0}, Liw/z5;->o0(II)V

    goto :goto_c

    :pswitch_44
    const/4 v12, 0x0

    .line 258
    invoke-virtual/range {v0 .. v5}, Liw/r7;->q(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 259
    sget-object v0, Liw/w8;->c:Liw/u8;

    invoke-virtual {v0, v1, v10, v11}, Liw/u8;->f(Ljava/lang/Object;J)D

    move-result-wide v9

    .line 260
    invoke-static {v9, v10}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v9

    invoke-virtual {v7, v13, v9, v10}, Liw/z5;->q0(IJ)V

    :cond_b
    :goto_c
    add-int/lit8 v2, v2, 0x3

    const v10, 0xfffff

    move-object/from16 v0, p0

    goto/16 :goto_0

    .line 261
    :cond_c
    move-object v0, v1

    check-cast v0, Liw/o6;

    iget-object v0, v0, Liw/o6;->zzc:Liw/o8;

    .line 262
    invoke-virtual {v0, v6}, Liw/o8;->b(Liw/q;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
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
        :pswitch_33
        :pswitch_32
        :pswitch_31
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

.method public final h(Ljava/lang/Object;)V
    .locals 7

    .line 1
    invoke-static {p1}, Liw/r7;->l(Ljava/lang/Object;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    goto/16 :goto_2

    .line 8
    .line 9
    :cond_0
    instance-of v0, p1, Liw/o6;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    if-eqz v0, :cond_1

    .line 13
    .line 14
    move-object v0, p1

    .line 15
    check-cast v0, Liw/o6;

    .line 16
    .line 17
    invoke-virtual {v0}, Liw/o6;->g()V

    .line 18
    .line 19
    .line 20
    iput v1, v0, Liw/k5;->zza:I

    .line 21
    .line 22
    invoke-virtual {v0}, Liw/o6;->e()V

    .line 23
    .line 24
    .line 25
    :cond_1
    move v0, v1

    .line 26
    :goto_0
    iget-object v2, p0, Liw/r7;->a:[I

    .line 27
    .line 28
    array-length v3, v2

    .line 29
    if-ge v0, v3, :cond_5

    .line 30
    .line 31
    invoke-virtual {p0, v0}, Liw/r7;->j(I)I

    .line 32
    .line 33
    .line 34
    move-result v3

    .line 35
    const v4, 0xfffff

    .line 36
    .line 37
    .line 38
    and-int/2addr v4, v3

    .line 39
    invoke-static {v3}, Liw/r7;->k(I)I

    .line 40
    .line 41
    .line 42
    move-result v3

    .line 43
    int-to-long v4, v4

    .line 44
    const/16 v6, 0x9

    .line 45
    .line 46
    if-eq v3, v6, :cond_3

    .line 47
    .line 48
    const/16 v6, 0x3c

    .line 49
    .line 50
    if-eq v3, v6, :cond_2

    .line 51
    .line 52
    const/16 v6, 0x44

    .line 53
    .line 54
    if-eq v3, v6, :cond_2

    .line 55
    .line 56
    packed-switch v3, :pswitch_data_0

    .line 57
    .line 58
    .line 59
    goto :goto_1

    .line 60
    :pswitch_0
    sget-object v2, Liw/r7;->k:Lsun/misc/Unsafe;

    .line 61
    .line 62
    invoke-virtual {v2, p1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v3

    .line 66
    if-eqz v3, :cond_4

    .line 67
    .line 68
    move-object v6, v3

    .line 69
    check-cast v6, Liw/i7;

    .line 70
    .line 71
    iput-boolean v1, v6, Liw/i7;->a:Z

    .line 72
    .line 73
    invoke-virtual {v2, p1, v4, v5, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 74
    .line 75
    .line 76
    goto :goto_1

    .line 77
    :pswitch_1
    invoke-static {p1, v4, v5}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v2

    .line 81
    check-cast v2, Liw/r6;

    .line 82
    .line 83
    check-cast v2, Liw/l5;

    .line 84
    .line 85
    iget-boolean v3, v2, Liw/l5;->a:Z

    .line 86
    .line 87
    if-eqz v3, :cond_4

    .line 88
    .line 89
    iput-boolean v1, v2, Liw/l5;->a:Z

    .line 90
    .line 91
    goto :goto_1

    .line 92
    :cond_2
    aget v2, v2, v0

    .line 93
    .line 94
    invoke-virtual {p0, p1, v2, v0}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 95
    .line 96
    .line 97
    move-result v2

    .line 98
    if-eqz v2, :cond_4

    .line 99
    .line 100
    invoke-virtual {p0, v0}, Liw/r7;->B(I)Liw/e8;

    .line 101
    .line 102
    .line 103
    move-result-object v2

    .line 104
    sget-object v3, Liw/r7;->k:Lsun/misc/Unsafe;

    .line 105
    .line 106
    invoke-virtual {v3, p1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object v3

    .line 110
    invoke-interface {v2, v3}, Liw/e8;->h(Ljava/lang/Object;)V

    .line 111
    .line 112
    .line 113
    goto :goto_1

    .line 114
    :cond_3
    :pswitch_2
    invoke-virtual {p0, v0, p1}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 115
    .line 116
    .line 117
    move-result v2

    .line 118
    if-eqz v2, :cond_4

    .line 119
    .line 120
    invoke-virtual {p0, v0}, Liw/r7;->B(I)Liw/e8;

    .line 121
    .line 122
    .line 123
    move-result-object v2

    .line 124
    sget-object v3, Liw/r7;->k:Lsun/misc/Unsafe;

    .line 125
    .line 126
    invoke-virtual {v3, p1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object v3

    .line 130
    invoke-interface {v2, v3}, Liw/e8;->h(Ljava/lang/Object;)V

    .line 131
    .line 132
    .line 133
    :cond_4
    :goto_1
    add-int/lit8 v0, v0, 0x3

    .line 134
    .line 135
    goto :goto_0

    .line 136
    :cond_5
    iget-object p0, p0, Liw/r7;->i:Liw/a0;

    .line 137
    .line 138
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 139
    .line 140
    .line 141
    check-cast p1, Liw/o6;

    .line 142
    .line 143
    iget-object p0, p1, Liw/o6;->zzc:Liw/o8;

    .line 144
    .line 145
    iget-boolean p1, p0, Liw/o8;->e:Z

    .line 146
    .line 147
    if-eqz p1, :cond_6

    .line 148
    .line 149
    iput-boolean v1, p0, Liw/o8;->e:Z

    .line 150
    .line 151
    :cond_6
    :goto_2
    return-void

    .line 152
    nop

    .line 153
    :pswitch_data_0
    .packed-switch 0x11
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final i(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 10

    .line 1
    invoke-static {p1}, Liw/r7;->m(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    :goto_0
    iget-object v1, p0, Liw/r7;->a:[I

    .line 9
    .line 10
    array-length v2, v1

    .line 11
    if-ge v0, v2, :cond_4

    .line 12
    .line 13
    invoke-virtual {p0, v0}, Liw/r7;->j(I)I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    const v3, 0xfffff

    .line 18
    .line 19
    .line 20
    and-int/2addr v3, v2

    .line 21
    invoke-static {v2}, Liw/r7;->k(I)I

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    aget v1, v1, v0

    .line 26
    .line 27
    int-to-long v6, v3

    .line 28
    packed-switch v2, :pswitch_data_0

    .line 29
    .line 30
    .line 31
    :cond_0
    :goto_1
    move-object v5, p1

    .line 32
    goto/16 :goto_3

    .line 33
    .line 34
    :pswitch_0
    invoke-virtual {p0, v0, p1, p2}, Liw/r7;->A(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    goto :goto_1

    .line 38
    :pswitch_1
    invoke-virtual {p0, p2, v1, v0}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 39
    .line 40
    .line 41
    move-result v2

    .line 42
    if-eqz v2, :cond_0

    .line 43
    .line 44
    invoke-static {p2, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object v2

    .line 48
    invoke-static {p1, v6, v7, v2}, Liw/w8;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0, p1, v1, v0}, Liw/r7;->u(Ljava/lang/Object;II)V

    .line 52
    .line 53
    .line 54
    goto :goto_1

    .line 55
    :pswitch_2
    invoke-virtual {p0, v0, p1, p2}, Liw/r7;->A(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    goto :goto_1

    .line 59
    :pswitch_3
    invoke-virtual {p0, p2, v1, v0}, Liw/r7;->t(Ljava/lang/Object;II)Z

    .line 60
    .line 61
    .line 62
    move-result v2

    .line 63
    if-eqz v2, :cond_0

    .line 64
    .line 65
    invoke-static {p2, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v2

    .line 69
    invoke-static {p1, v6, v7, v2}, Liw/w8;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {p0, p1, v1, v0}, Liw/r7;->u(Ljava/lang/Object;II)V

    .line 73
    .line 74
    .line 75
    goto :goto_1

    .line 76
    :pswitch_4
    sget-object v1, Liw/f8;->a:Liw/a0;

    .line 77
    .line 78
    invoke-static {p1, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v1

    .line 82
    invoke-static {p2, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v2

    .line 86
    invoke-static {v1, v2}, Liw/a0;->f(Ljava/lang/Object;Ljava/lang/Object;)Liw/i7;

    .line 87
    .line 88
    .line 89
    move-result-object v1

    .line 90
    invoke-static {p1, v6, v7, v1}, Liw/w8;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 91
    .line 92
    .line 93
    goto :goto_1

    .line 94
    :pswitch_5
    invoke-static {p1, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v1

    .line 98
    check-cast v1, Liw/r6;

    .line 99
    .line 100
    invoke-static {p2, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object v2

    .line 104
    check-cast v2, Liw/r6;

    .line 105
    .line 106
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 107
    .line 108
    .line 109
    move-result v3

    .line 110
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 111
    .line 112
    .line 113
    move-result v4

    .line 114
    if-lez v3, :cond_2

    .line 115
    .line 116
    if-lez v4, :cond_2

    .line 117
    .line 118
    move-object v5, v1

    .line 119
    check-cast v5, Liw/l5;

    .line 120
    .line 121
    iget-boolean v5, v5, Liw/l5;->a:Z

    .line 122
    .line 123
    if-nez v5, :cond_1

    .line 124
    .line 125
    add-int/2addr v4, v3

    .line 126
    invoke-interface {v1, v4}, Liw/r6;->a(I)Liw/r6;

    .line 127
    .line 128
    .line 129
    move-result-object v1

    .line 130
    :cond_1
    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 131
    .line 132
    .line 133
    :cond_2
    if-gtz v3, :cond_3

    .line 134
    .line 135
    goto :goto_2

    .line 136
    :cond_3
    move-object v2, v1

    .line 137
    :goto_2
    invoke-static {p1, v6, v7, v2}, Liw/w8;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 138
    .line 139
    .line 140
    goto :goto_1

    .line 141
    :pswitch_6
    invoke-virtual {p0, v0, p1, p2}, Liw/r7;->z(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 142
    .line 143
    .line 144
    goto :goto_1

    .line 145
    :pswitch_7
    invoke-virtual {p0, v0, p2}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 146
    .line 147
    .line 148
    move-result v1

    .line 149
    if-eqz v1, :cond_0

    .line 150
    .line 151
    invoke-static {p2, v6, v7}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 152
    .line 153
    .line 154
    move-result-wide v1

    .line 155
    invoke-static {p1, v6, v7, v1, v2}, Liw/w8;->h(Ljava/lang/Object;JJ)V

    .line 156
    .line 157
    .line 158
    invoke-virtual {p0, v0, p1}, Liw/r7;->s(ILjava/lang/Object;)V

    .line 159
    .line 160
    .line 161
    goto/16 :goto_1

    .line 162
    .line 163
    :pswitch_8
    invoke-virtual {p0, v0, p2}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 164
    .line 165
    .line 166
    move-result v1

    .line 167
    if-eqz v1, :cond_0

    .line 168
    .line 169
    invoke-static {p2, v6, v7}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 170
    .line 171
    .line 172
    move-result v1

    .line 173
    invoke-static {p1, v6, v7, v1}, Liw/w8;->f(Ljava/lang/Object;JI)V

    .line 174
    .line 175
    .line 176
    invoke-virtual {p0, v0, p1}, Liw/r7;->s(ILjava/lang/Object;)V

    .line 177
    .line 178
    .line 179
    goto/16 :goto_1

    .line 180
    .line 181
    :pswitch_9
    invoke-virtual {p0, v0, p2}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 182
    .line 183
    .line 184
    move-result v1

    .line 185
    if-eqz v1, :cond_0

    .line 186
    .line 187
    invoke-static {p2, v6, v7}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 188
    .line 189
    .line 190
    move-result-wide v1

    .line 191
    invoke-static {p1, v6, v7, v1, v2}, Liw/w8;->h(Ljava/lang/Object;JJ)V

    .line 192
    .line 193
    .line 194
    invoke-virtual {p0, v0, p1}, Liw/r7;->s(ILjava/lang/Object;)V

    .line 195
    .line 196
    .line 197
    goto/16 :goto_1

    .line 198
    .line 199
    :pswitch_a
    invoke-virtual {p0, v0, p2}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 200
    .line 201
    .line 202
    move-result v1

    .line 203
    if-eqz v1, :cond_0

    .line 204
    .line 205
    invoke-static {p2, v6, v7}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 206
    .line 207
    .line 208
    move-result v1

    .line 209
    invoke-static {p1, v6, v7, v1}, Liw/w8;->f(Ljava/lang/Object;JI)V

    .line 210
    .line 211
    .line 212
    invoke-virtual {p0, v0, p1}, Liw/r7;->s(ILjava/lang/Object;)V

    .line 213
    .line 214
    .line 215
    goto/16 :goto_1

    .line 216
    .line 217
    :pswitch_b
    invoke-virtual {p0, v0, p2}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 218
    .line 219
    .line 220
    move-result v1

    .line 221
    if-eqz v1, :cond_0

    .line 222
    .line 223
    invoke-static {p2, v6, v7}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 224
    .line 225
    .line 226
    move-result v1

    .line 227
    invoke-static {p1, v6, v7, v1}, Liw/w8;->f(Ljava/lang/Object;JI)V

    .line 228
    .line 229
    .line 230
    invoke-virtual {p0, v0, p1}, Liw/r7;->s(ILjava/lang/Object;)V

    .line 231
    .line 232
    .line 233
    goto/16 :goto_1

    .line 234
    .line 235
    :pswitch_c
    invoke-virtual {p0, v0, p2}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 236
    .line 237
    .line 238
    move-result v1

    .line 239
    if-eqz v1, :cond_0

    .line 240
    .line 241
    invoke-static {p2, v6, v7}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 242
    .line 243
    .line 244
    move-result v1

    .line 245
    invoke-static {p1, v6, v7, v1}, Liw/w8;->f(Ljava/lang/Object;JI)V

    .line 246
    .line 247
    .line 248
    invoke-virtual {p0, v0, p1}, Liw/r7;->s(ILjava/lang/Object;)V

    .line 249
    .line 250
    .line 251
    goto/16 :goto_1

    .line 252
    .line 253
    :pswitch_d
    invoke-virtual {p0, v0, p2}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 254
    .line 255
    .line 256
    move-result v1

    .line 257
    if-eqz v1, :cond_0

    .line 258
    .line 259
    invoke-static {p2, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 260
    .line 261
    .line 262
    move-result-object v1

    .line 263
    invoke-static {p1, v6, v7, v1}, Liw/w8;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 264
    .line 265
    .line 266
    invoke-virtual {p0, v0, p1}, Liw/r7;->s(ILjava/lang/Object;)V

    .line 267
    .line 268
    .line 269
    goto/16 :goto_1

    .line 270
    .line 271
    :pswitch_e
    invoke-virtual {p0, v0, p1, p2}, Liw/r7;->z(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 272
    .line 273
    .line 274
    goto/16 :goto_1

    .line 275
    .line 276
    :pswitch_f
    invoke-virtual {p0, v0, p2}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 277
    .line 278
    .line 279
    move-result v1

    .line 280
    if-eqz v1, :cond_0

    .line 281
    .line 282
    invoke-static {p2, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 283
    .line 284
    .line 285
    move-result-object v1

    .line 286
    invoke-static {p1, v6, v7, v1}, Liw/w8;->j(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 287
    .line 288
    .line 289
    invoke-virtual {p0, v0, p1}, Liw/r7;->s(ILjava/lang/Object;)V

    .line 290
    .line 291
    .line 292
    goto/16 :goto_1

    .line 293
    .line 294
    :pswitch_10
    invoke-virtual {p0, v0, p2}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 295
    .line 296
    .line 297
    move-result v1

    .line 298
    if-eqz v1, :cond_0

    .line 299
    .line 300
    sget-object v1, Liw/w8;->c:Liw/u8;

    .line 301
    .line 302
    invoke-virtual {v1, p2, v6, v7}, Liw/u8;->b(Ljava/lang/Object;J)Z

    .line 303
    .line 304
    .line 305
    move-result v2

    .line 306
    invoke-virtual {v1, p1, v6, v7, v2}, Liw/u8;->c(Ljava/lang/Object;JZ)V

    .line 307
    .line 308
    .line 309
    invoke-virtual {p0, v0, p1}, Liw/r7;->s(ILjava/lang/Object;)V

    .line 310
    .line 311
    .line 312
    goto/16 :goto_1

    .line 313
    .line 314
    :pswitch_11
    invoke-virtual {p0, v0, p2}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 315
    .line 316
    .line 317
    move-result v1

    .line 318
    if-eqz v1, :cond_0

    .line 319
    .line 320
    invoke-static {p2, v6, v7}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 321
    .line 322
    .line 323
    move-result v1

    .line 324
    invoke-static {p1, v6, v7, v1}, Liw/w8;->f(Ljava/lang/Object;JI)V

    .line 325
    .line 326
    .line 327
    invoke-virtual {p0, v0, p1}, Liw/r7;->s(ILjava/lang/Object;)V

    .line 328
    .line 329
    .line 330
    goto/16 :goto_1

    .line 331
    .line 332
    :pswitch_12
    invoke-virtual {p0, v0, p2}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 333
    .line 334
    .line 335
    move-result v1

    .line 336
    if-eqz v1, :cond_0

    .line 337
    .line 338
    invoke-static {p2, v6, v7}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 339
    .line 340
    .line 341
    move-result-wide v1

    .line 342
    invoke-static {p1, v6, v7, v1, v2}, Liw/w8;->h(Ljava/lang/Object;JJ)V

    .line 343
    .line 344
    .line 345
    invoke-virtual {p0, v0, p1}, Liw/r7;->s(ILjava/lang/Object;)V

    .line 346
    .line 347
    .line 348
    goto/16 :goto_1

    .line 349
    .line 350
    :pswitch_13
    invoke-virtual {p0, v0, p2}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 351
    .line 352
    .line 353
    move-result v1

    .line 354
    if-eqz v1, :cond_0

    .line 355
    .line 356
    invoke-static {p2, v6, v7}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 357
    .line 358
    .line 359
    move-result v1

    .line 360
    invoke-static {p1, v6, v7, v1}, Liw/w8;->f(Ljava/lang/Object;JI)V

    .line 361
    .line 362
    .line 363
    invoke-virtual {p0, v0, p1}, Liw/r7;->s(ILjava/lang/Object;)V

    .line 364
    .line 365
    .line 366
    goto/16 :goto_1

    .line 367
    .line 368
    :pswitch_14
    invoke-virtual {p0, v0, p2}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 369
    .line 370
    .line 371
    move-result v1

    .line 372
    if-eqz v1, :cond_0

    .line 373
    .line 374
    invoke-static {p2, v6, v7}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 375
    .line 376
    .line 377
    move-result-wide v1

    .line 378
    invoke-static {p1, v6, v7, v1, v2}, Liw/w8;->h(Ljava/lang/Object;JJ)V

    .line 379
    .line 380
    .line 381
    invoke-virtual {p0, v0, p1}, Liw/r7;->s(ILjava/lang/Object;)V

    .line 382
    .line 383
    .line 384
    goto/16 :goto_1

    .line 385
    .line 386
    :pswitch_15
    invoke-virtual {p0, v0, p2}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 387
    .line 388
    .line 389
    move-result v1

    .line 390
    if-eqz v1, :cond_0

    .line 391
    .line 392
    invoke-static {p2, v6, v7}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 393
    .line 394
    .line 395
    move-result-wide v1

    .line 396
    invoke-static {p1, v6, v7, v1, v2}, Liw/w8;->h(Ljava/lang/Object;JJ)V

    .line 397
    .line 398
    .line 399
    invoke-virtual {p0, v0, p1}, Liw/r7;->s(ILjava/lang/Object;)V

    .line 400
    .line 401
    .line 402
    goto/16 :goto_1

    .line 403
    .line 404
    :pswitch_16
    invoke-virtual {p0, v0, p2}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 405
    .line 406
    .line 407
    move-result v1

    .line 408
    if-eqz v1, :cond_0

    .line 409
    .line 410
    sget-object v1, Liw/w8;->c:Liw/u8;

    .line 411
    .line 412
    invoke-virtual {v1, p2, v6, v7}, Liw/u8;->d(Ljava/lang/Object;J)F

    .line 413
    .line 414
    .line 415
    move-result v2

    .line 416
    invoke-virtual {v1, p1, v6, v7, v2}, Liw/u8;->e(Ljava/lang/Object;JF)V

    .line 417
    .line 418
    .line 419
    invoke-virtual {p0, v0, p1}, Liw/r7;->s(ILjava/lang/Object;)V

    .line 420
    .line 421
    .line 422
    goto/16 :goto_1

    .line 423
    .line 424
    :pswitch_17
    invoke-virtual {p0, v0, p2}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 425
    .line 426
    .line 427
    move-result v1

    .line 428
    if-eqz v1, :cond_0

    .line 429
    .line 430
    sget-object v4, Liw/w8;->c:Liw/u8;

    .line 431
    .line 432
    invoke-virtual {v4, p2, v6, v7}, Liw/u8;->f(Ljava/lang/Object;J)D

    .line 433
    .line 434
    .line 435
    move-result-wide v8

    .line 436
    move-object v5, p1

    .line 437
    invoke-virtual/range {v4 .. v9}, Liw/u8;->g(Ljava/lang/Object;JD)V

    .line 438
    .line 439
    .line 440
    invoke-virtual {p0, v0, v5}, Liw/r7;->s(ILjava/lang/Object;)V

    .line 441
    .line 442
    .line 443
    :goto_3
    add-int/lit8 v0, v0, 0x3

    .line 444
    .line 445
    move-object p1, v5

    .line 446
    goto/16 :goto_0

    .line 447
    .line 448
    :cond_4
    move-object v5, p1

    .line 449
    invoke-static {v5, p2}, Liw/f8;->b(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 450
    .line 451
    .line 452
    return-void

    .line 453
    :pswitch_data_0
    .packed-switch 0x0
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
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final j(I)I
    .locals 0

    .line 1
    add-int/lit8 p1, p1, 0x1

    .line 2
    .line 3
    iget-object p0, p0, Liw/r7;->a:[I

    .line 4
    .line 5
    aget p0, p0, p1

    .line 6
    .line 7
    return p0
.end method

.method public final p(Liw/o6;Liw/o6;I)Z
    .locals 0

    .line 1
    invoke-virtual {p0, p3, p1}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    invoke-virtual {p0, p3, p2}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-ne p1, p0, :cond_0

    .line 10
    .line 11
    const/4 p0, 0x1

    .line 12
    return p0

    .line 13
    :cond_0
    const/4 p0, 0x0

    .line 14
    return p0
.end method

.method public final q(Ljava/lang/Object;IIII)Z
    .locals 1

    .line 1
    const v0, 0xfffff

    .line 2
    .line 3
    .line 4
    if-ne p3, v0, :cond_0

    .line 5
    .line 6
    invoke-virtual {p0, p2, p1}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    return p0

    .line 11
    :cond_0
    and-int p0, p4, p5

    .line 12
    .line 13
    if-eqz p0, :cond_1

    .line 14
    .line 15
    const/4 p0, 0x1

    .line 16
    return p0

    .line 17
    :cond_1
    const/4 p0, 0x0

    .line 18
    return p0
.end method

.method public final r(ILjava/lang/Object;)Z
    .locals 6

    .line 1
    add-int/lit8 v0, p1, 0x2

    .line 2
    .line 3
    iget-object v1, p0, Liw/r7;->a:[I

    .line 4
    .line 5
    aget v0, v1, v0

    .line 6
    .line 7
    const v1, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int v2, v0, v1

    .line 11
    .line 12
    int-to-long v2, v2

    .line 13
    const-wide/32 v4, 0xfffff

    .line 14
    .line 15
    .line 16
    cmp-long v4, v2, v4

    .line 17
    .line 18
    const/4 v5, 0x1

    .line 19
    if-nez v4, :cond_2

    .line 20
    .line 21
    invoke-virtual {p0, p1}, Liw/r7;->j(I)I

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    and-int p1, p0, v1

    .line 26
    .line 27
    invoke-static {p0}, Liw/r7;->k(I)I

    .line 28
    .line 29
    .line 30
    move-result p0

    .line 31
    int-to-long v0, p1

    .line 32
    const-wide/16 v2, 0x0

    .line 33
    .line 34
    packed-switch p0, :pswitch_data_0

    .line 35
    .line 36
    .line 37
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 38
    .line 39
    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    .line 40
    .line 41
    .line 42
    throw p0

    .line 43
    :pswitch_0
    invoke-static {p2, v0, v1}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    if-eqz p0, :cond_3

    .line 48
    .line 49
    goto/16 :goto_0

    .line 50
    .line 51
    :pswitch_1
    invoke-static {p2, v0, v1}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 52
    .line 53
    .line 54
    move-result-wide p0

    .line 55
    cmp-long p0, p0, v2

    .line 56
    .line 57
    if-eqz p0, :cond_3

    .line 58
    .line 59
    goto/16 :goto_0

    .line 60
    .line 61
    :pswitch_2
    invoke-static {p2, v0, v1}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 62
    .line 63
    .line 64
    move-result p0

    .line 65
    if-eqz p0, :cond_3

    .line 66
    .line 67
    goto/16 :goto_0

    .line 68
    .line 69
    :pswitch_3
    invoke-static {p2, v0, v1}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 70
    .line 71
    .line 72
    move-result-wide p0

    .line 73
    cmp-long p0, p0, v2

    .line 74
    .line 75
    if-eqz p0, :cond_3

    .line 76
    .line 77
    goto/16 :goto_0

    .line 78
    .line 79
    :pswitch_4
    invoke-static {p2, v0, v1}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 80
    .line 81
    .line 82
    move-result p0

    .line 83
    if-eqz p0, :cond_3

    .line 84
    .line 85
    goto/16 :goto_0

    .line 86
    .line 87
    :pswitch_5
    invoke-static {p2, v0, v1}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 88
    .line 89
    .line 90
    move-result p0

    .line 91
    if-eqz p0, :cond_3

    .line 92
    .line 93
    goto/16 :goto_0

    .line 94
    .line 95
    :pswitch_6
    invoke-static {p2, v0, v1}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 96
    .line 97
    .line 98
    move-result p0

    .line 99
    if-eqz p0, :cond_3

    .line 100
    .line 101
    goto/16 :goto_0

    .line 102
    .line 103
    :pswitch_7
    sget-object p0, Liw/w5;->b:Liw/v5;

    .line 104
    .line 105
    invoke-static {p2, v0, v1}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    invoke-virtual {p0, p1}, Liw/w5;->equals(Ljava/lang/Object;)Z

    .line 110
    .line 111
    .line 112
    move-result p0

    .line 113
    if-nez p0, :cond_3

    .line 114
    .line 115
    goto/16 :goto_0

    .line 116
    .line 117
    :pswitch_8
    invoke-static {p2, v0, v1}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object p0

    .line 121
    if-eqz p0, :cond_3

    .line 122
    .line 123
    goto/16 :goto_0

    .line 124
    .line 125
    :pswitch_9
    invoke-static {p2, v0, v1}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object p0

    .line 129
    instance-of p1, p0, Ljava/lang/String;

    .line 130
    .line 131
    if-eqz p1, :cond_0

    .line 132
    .line 133
    check-cast p0, Ljava/lang/String;

    .line 134
    .line 135
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 136
    .line 137
    .line 138
    move-result p0

    .line 139
    if-nez p0, :cond_3

    .line 140
    .line 141
    goto/16 :goto_0

    .line 142
    .line 143
    :cond_0
    instance-of p1, p0, Liw/w5;

    .line 144
    .line 145
    if-eqz p1, :cond_1

    .line 146
    .line 147
    sget-object p1, Liw/w5;->b:Liw/v5;

    .line 148
    .line 149
    invoke-virtual {p1, p0}, Liw/w5;->equals(Ljava/lang/Object;)Z

    .line 150
    .line 151
    .line 152
    move-result p0

    .line 153
    if-nez p0, :cond_3

    .line 154
    .line 155
    goto :goto_0

    .line 156
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 157
    .line 158
    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    .line 159
    .line 160
    .line 161
    throw p0

    .line 162
    :pswitch_a
    sget-object p0, Liw/w8;->c:Liw/u8;

    .line 163
    .line 164
    invoke-virtual {p0, p2, v0, v1}, Liw/u8;->b(Ljava/lang/Object;J)Z

    .line 165
    .line 166
    .line 167
    move-result p0

    .line 168
    return p0

    .line 169
    :pswitch_b
    invoke-static {p2, v0, v1}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 170
    .line 171
    .line 172
    move-result p0

    .line 173
    if-eqz p0, :cond_3

    .line 174
    .line 175
    goto :goto_0

    .line 176
    :pswitch_c
    invoke-static {p2, v0, v1}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 177
    .line 178
    .line 179
    move-result-wide p0

    .line 180
    cmp-long p0, p0, v2

    .line 181
    .line 182
    if-eqz p0, :cond_3

    .line 183
    .line 184
    goto :goto_0

    .line 185
    :pswitch_d
    invoke-static {p2, v0, v1}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 186
    .line 187
    .line 188
    move-result p0

    .line 189
    if-eqz p0, :cond_3

    .line 190
    .line 191
    goto :goto_0

    .line 192
    :pswitch_e
    invoke-static {p2, v0, v1}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 193
    .line 194
    .line 195
    move-result-wide p0

    .line 196
    cmp-long p0, p0, v2

    .line 197
    .line 198
    if-eqz p0, :cond_3

    .line 199
    .line 200
    goto :goto_0

    .line 201
    :pswitch_f
    invoke-static {p2, v0, v1}, Liw/w8;->g(Ljava/lang/Object;J)J

    .line 202
    .line 203
    .line 204
    move-result-wide p0

    .line 205
    cmp-long p0, p0, v2

    .line 206
    .line 207
    if-eqz p0, :cond_3

    .line 208
    .line 209
    goto :goto_0

    .line 210
    :pswitch_10
    sget-object p0, Liw/w8;->c:Liw/u8;

    .line 211
    .line 212
    invoke-virtual {p0, p2, v0, v1}, Liw/u8;->d(Ljava/lang/Object;J)F

    .line 213
    .line 214
    .line 215
    move-result p0

    .line 216
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    .line 217
    .line 218
    .line 219
    move-result p0

    .line 220
    if-eqz p0, :cond_3

    .line 221
    .line 222
    goto :goto_0

    .line 223
    :pswitch_11
    sget-object p0, Liw/w8;->c:Liw/u8;

    .line 224
    .line 225
    invoke-virtual {p0, p2, v0, v1}, Liw/u8;->f(Ljava/lang/Object;J)D

    .line 226
    .line 227
    .line 228
    move-result-wide p0

    .line 229
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 230
    .line 231
    .line 232
    move-result-wide p0

    .line 233
    cmp-long p0, p0, v2

    .line 234
    .line 235
    if-eqz p0, :cond_3

    .line 236
    .line 237
    goto :goto_0

    .line 238
    :cond_2
    ushr-int/lit8 p0, v0, 0x14

    .line 239
    .line 240
    shl-int p0, v5, p0

    .line 241
    .line 242
    invoke-static {p2, v2, v3}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 243
    .line 244
    .line 245
    move-result p1

    .line 246
    and-int/2addr p0, p1

    .line 247
    if-eqz p0, :cond_3

    .line 248
    .line 249
    :goto_0
    return v5

    .line 250
    :cond_3
    const/4 p0, 0x0

    .line 251
    return p0

    .line 252
    nop

    .line 253
    :pswitch_data_0
    .packed-switch 0x0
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

.method public final s(ILjava/lang/Object;)V
    .locals 4

    .line 1
    add-int/lit8 p1, p1, 0x2

    .line 2
    .line 3
    iget-object p0, p0, Liw/r7;->a:[I

    .line 4
    .line 5
    aget p0, p0, p1

    .line 6
    .line 7
    const p1, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr p1, p0

    .line 11
    int-to-long v0, p1

    .line 12
    const-wide/32 v2, 0xfffff

    .line 13
    .line 14
    .line 15
    cmp-long p1, v0, v2

    .line 16
    .line 17
    if-nez p1, :cond_0

    .line 18
    .line 19
    return-void

    .line 20
    :cond_0
    ushr-int/lit8 p0, p0, 0x14

    .line 21
    .line 22
    invoke-static {p2, v0, v1}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 23
    .line 24
    .line 25
    move-result p1

    .line 26
    const/4 v2, 0x1

    .line 27
    shl-int p0, v2, p0

    .line 28
    .line 29
    or-int/2addr p0, p1

    .line 30
    invoke-static {p2, v0, v1, p0}, Liw/w8;->f(Ljava/lang/Object;JI)V

    .line 31
    .line 32
    .line 33
    return-void
.end method

.method public final t(Ljava/lang/Object;II)Z
    .locals 2

    .line 1
    add-int/lit8 p3, p3, 0x2

    .line 2
    .line 3
    iget-object p0, p0, Liw/r7;->a:[I

    .line 4
    .line 5
    aget p0, p0, p3

    .line 6
    .line 7
    const p3, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr p0, p3

    .line 11
    int-to-long v0, p0

    .line 12
    invoke-static {p1, v0, v1}, Liw/w8;->e(Ljava/lang/Object;J)I

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    if-ne p0, p2, :cond_0

    .line 17
    .line 18
    const/4 p0, 0x1

    .line 19
    return p0

    .line 20
    :cond_0
    const/4 p0, 0x0

    .line 21
    return p0
.end method

.method public final u(Ljava/lang/Object;II)V
    .locals 2

    .line 1
    add-int/lit8 p3, p3, 0x2

    .line 2
    .line 3
    iget-object p0, p0, Liw/r7;->a:[I

    .line 4
    .line 5
    aget p0, p0, p3

    .line 6
    .line 7
    const p3, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr p0, p3

    .line 11
    int-to-long v0, p0

    .line 12
    invoke-static {p1, v0, v1, p2}, Liw/w8;->f(Ljava/lang/Object;JI)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public final v(II)I
    .locals 5

    .line 1
    iget-object p0, p0, Liw/r7;->a:[I

    .line 2
    .line 3
    array-length v0, p0

    .line 4
    div-int/lit8 v0, v0, 0x3

    .line 5
    .line 6
    const/4 v1, -0x1

    .line 7
    add-int/2addr v0, v1

    .line 8
    :goto_0
    if-gt p2, v0, :cond_2

    .line 9
    .line 10
    add-int v2, v0, p2

    .line 11
    .line 12
    ushr-int/lit8 v2, v2, 0x1

    .line 13
    .line 14
    mul-int/lit8 v3, v2, 0x3

    .line 15
    .line 16
    aget v4, p0, v3

    .line 17
    .line 18
    if-ne p1, v4, :cond_0

    .line 19
    .line 20
    return v3

    .line 21
    :cond_0
    if-ge p1, v4, :cond_1

    .line 22
    .line 23
    add-int/lit8 v0, v2, -0x1

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_1
    add-int/lit8 p2, v2, 0x1

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_2
    return v1
.end method

.method public final w(Ljava/lang/Object;[BIIILiw/n5;)I
    .locals 33

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v5, p4

    move-object/from16 v7, p6

    .line 1
    invoke-static {v2}, Liw/r7;->m(Ljava/lang/Object;)V

    sget-object v1, Liw/r7;->k:Lsun/misc/Unsafe;

    move/from16 v4, p3

    const/4 v6, -0x1

    const/4 v8, 0x0

    const v9, 0xfffff

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_0
    if-ge v4, v5, :cond_89

    add-int/lit8 v15, v4, 0x1

    .line 2
    aget-byte v4, v3, v4

    if-gez v4, :cond_0

    .line 3
    invoke-static {v4, v3, v15, v7}, Liw/z0;->S(I[BILiw/n5;)I

    move-result v15

    iget v4, v7, Liw/n5;->a:I

    :cond_0
    move/from16 v32, v15

    move v15, v4

    move/from16 v4, v32

    const v16, 0xfffff

    ushr-int/lit8 v13, v15, 0x3

    iget v12, v0, Liw/r7;->d:I

    iget v11, v0, Liw/r7;->c:I

    const/4 v3, 0x3

    if-le v13, v6, :cond_2

    div-int/2addr v8, v3

    if-lt v13, v11, :cond_1

    if-gt v13, v12, :cond_1

    .line 4
    invoke-virtual {v0, v13, v8}, Liw/r7;->v(II)I

    move-result v6

    goto :goto_1

    :cond_1
    const/4 v6, -0x1

    :goto_1
    const/4 v11, 0x0

    :goto_2
    move v12, v6

    goto :goto_3

    :cond_2
    if-lt v13, v11, :cond_3

    if-gt v13, v12, :cond_3

    const/4 v11, 0x0

    .line 5
    invoke-virtual {v0, v13, v11}, Liw/r7;->v(II)I

    move-result v6

    goto :goto_2

    :cond_3
    const/4 v11, 0x0

    const/4 v6, -0x1

    goto :goto_2

    .line 6
    :goto_3
    sget-object v8, Liw/o8;->f:Liw/o8;

    const/4 v6, -0x1

    if-ne v12, v6, :cond_4

    move/from16 v0, p5

    move-object v10, v2

    move v3, v4

    move/from16 v17, v6

    move-object v4, v7

    move/from16 v27, v9

    move/from16 v29, v11

    move v11, v13

    move-object/from16 v7, p2

    move-object v9, v1

    goto/16 :goto_3b

    :cond_4
    and-int/lit8 v6, v15, 0x7

    add-int/lit8 v18, v12, 0x1

    .line 7
    iget-object v11, v0, Liw/r7;->a:[I

    aget v3, v11, v18

    move/from16 v18, v4

    invoke-static {v3}, Liw/r7;->k(I)I

    move-result v4

    and-int v5, v3, v16

    move-object/from16 v20, v11

    int-to-long v10, v5

    const/high16 v21, 0x20000000

    const-wide/16 v22, 0x0

    const-string v5, ""

    const-string v7, "CodedInputStream encountered an embedded string or message which claimed to have negative size."

    move-wide/from16 v26, v10

    const/16 v10, 0x11

    const/16 v28, 0x1

    if-gt v4, v10, :cond_1a

    add-int/lit8 v10, v12, 0x2

    .line 8
    aget v10, v20, v10

    ushr-int/lit8 v20, v10, 0x14

    shl-int v20, v28, v20

    and-int v10, v10, v16

    if-eq v10, v9, :cond_7

    move/from16 v11, v16

    move/from16 v29, v12

    if-eq v9, v11, :cond_5

    int-to-long v11, v9

    .line 9
    invoke-virtual {v1, v2, v11, v12, v14}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    const v11, 0xfffff

    :cond_5
    if-ne v10, v11, :cond_6

    const/4 v9, 0x0

    goto :goto_4

    :cond_6
    int-to-long v11, v10

    .line 10
    invoke-virtual {v1, v2, v11, v12}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v9

    :goto_4
    move v14, v9

    goto :goto_5

    :cond_7
    move/from16 v29, v12

    move v10, v9

    :goto_5
    packed-switch v4, :pswitch_data_0

    const/4 v4, 0x3

    if-ne v6, v4, :cond_8

    or-int v14, v14, v20

    move/from16 v11, v29

    .line 11
    invoke-virtual {v0, v11, v2}, Liw/r7;->E(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    shl-int/lit8 v4, v13, 0x3

    or-int/lit8 v8, v4, 0x4

    .line 12
    invoke-virtual {v0, v11}, Liw/r7;->B(I)Liw/e8;

    move-result-object v4

    move-object/from16 v5, p2

    move/from16 v7, p4

    move-object/from16 v9, p6

    move/from16 v6, v18

    const/16 v17, -0x1

    .line 13
    invoke-static/range {v3 .. v9}, Liw/z0;->j0(Ljava/lang/Object;Liw/e8;[BIIILiw/n5;)I

    move-result v4

    move-object v7, v5

    .line 14
    invoke-virtual {v0, v11, v2, v3}, Liw/r7;->F(ILjava/lang/Object;Ljava/lang/Object;)V

    move/from16 v5, p4

    move-object v3, v7

    :goto_6
    move-object v7, v9

    move v9, v10

    move v8, v11

    :goto_7
    move v6, v13

    goto/16 :goto_0

    :cond_8
    move-object/from16 v9, p6

    move/from16 v11, v29

    const/16 v17, -0x1

    move-object/from16 v12, p2

    move/from16 v19, v10

    move/from16 v24, v14

    move/from16 v4, v18

    move-object v10, v2

    move/from16 v18, v13

    move-object v13, v1

    goto/16 :goto_15

    :pswitch_0
    move-object/from16 v7, p2

    move-object/from16 v9, p6

    move/from16 v4, v18

    move/from16 v11, v29

    const/16 v17, -0x1

    if-nez v6, :cond_9

    or-int v14, v14, v20

    .line 15
    invoke-static {v7, v4, v9}, Liw/z0;->Y([BILiw/n5;)I

    move-result v8

    iget-wide v3, v9, Liw/n5;->b:J

    .line 16
    invoke-static {v3, v4}, Liw/z0;->J(J)J

    move-result-wide v5

    move-wide/from16 v3, v26

    .line 17
    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    move/from16 v5, p4

    move-object v3, v7

    move v4, v8

    goto :goto_6

    :cond_9
    move-object v12, v7

    move/from16 v19, v10

    move/from16 v18, v13

    move/from16 v24, v14

    :cond_a
    move-object v13, v1

    :cond_b
    move-object v10, v2

    goto/16 :goto_15

    :pswitch_1
    move-object/from16 v7, p2

    move-object/from16 v9, p6

    move-object v12, v2

    move/from16 v4, v18

    move-wide/from16 v2, v26

    move/from16 v11, v29

    const/16 v17, -0x1

    if-nez v6, :cond_c

    or-int v14, v14, v20

    .line 18
    invoke-static {v7, v4, v9}, Liw/z0;->L([BILiw/n5;)I

    move-result v4

    iget v5, v9, Liw/n5;->a:I

    and-int/lit8 v6, v5, 0x1

    ushr-int/lit8 v5, v5, 0x1

    neg-int v6, v6

    xor-int/2addr v5, v6

    .line 19
    invoke-virtual {v1, v12, v2, v3, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move/from16 v5, p4

    move-object v3, v7

    move-object v7, v9

    move v9, v10

    move v8, v11

    move-object v2, v12

    goto :goto_7

    :cond_c
    move/from16 v19, v10

    move-object v10, v12

    move/from16 v18, v13

    move/from16 v24, v14

    move-object v13, v1

    :goto_8
    move-object v12, v7

    goto/16 :goto_15

    :pswitch_2
    move-object/from16 v7, p2

    move-object/from16 v9, p6

    move-object v12, v2

    move v2, v14

    move/from16 v4, v18

    move/from16 v11, v29

    const/16 v17, -0x1

    move/from16 v18, v13

    move-wide/from16 v13, v26

    if-nez v6, :cond_10

    .line 20
    invoke-static {v7, v4, v9}, Liw/z0;->L([BILiw/n5;)I

    move-result v4

    iget v5, v9, Liw/n5;->a:I

    .line 21
    invoke-virtual {v0, v11}, Liw/r7;->D(I)Liw/ob;

    move-result-object v6

    const/high16 v19, -0x80000000

    and-int v3, v3, v19

    if-eqz v3, :cond_f

    if-eqz v6, :cond_f

    invoke-virtual {v6, v5}, Liw/ob;->a(I)Z

    move-result v3

    if-eqz v3, :cond_d

    goto :goto_b

    .line 22
    :cond_d
    move-object v3, v12

    check-cast v3, Liw/o6;

    iget-object v6, v3, Liw/o6;->zzc:Liw/o8;

    if-ne v6, v8, :cond_e

    invoke-static {}, Liw/o8;->a()Liw/o8;

    move-result-object v6

    .line 23
    iput-object v6, v3, Liw/o6;->zzc:Liw/o8;

    :cond_e
    int-to-long v13, v5

    .line 24
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v6, v15, v3}, Liw/o8;->d(ILjava/lang/Object;)V

    :goto_9
    move/from16 v5, p4

    move v14, v2

    move-object v3, v7

    move-object v7, v9

    :goto_a
    move v9, v10

    move v8, v11

    move-object v2, v12

    move/from16 v6, v18

    goto/16 :goto_0

    :cond_f
    :goto_b
    or-int v2, v2, v20

    .line 25
    invoke-virtual {v1, v12, v13, v14, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_9

    :cond_10
    move-object v13, v1

    move/from16 v24, v2

    :goto_c
    move/from16 v19, v10

    move-object v10, v12

    goto :goto_8

    :pswitch_3
    move-object/from16 v7, p2

    move-object/from16 v9, p6

    move-object v12, v2

    move v2, v14

    move/from16 v4, v18

    move/from16 v11, v29

    const/4 v3, 0x2

    const/16 v17, -0x1

    move/from16 v18, v13

    move-wide/from16 v13, v26

    if-ne v6, v3, :cond_10

    or-int v2, v2, v20

    .line 26
    invoke-static {v7, v4, v9}, Liw/z0;->h0([BILiw/n5;)I

    move-result v4

    iget-object v3, v9, Liw/n5;->c:Ljava/lang/Object;

    .line 27
    invoke-virtual {v1, v12, v13, v14, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_9

    :pswitch_4
    move-object/from16 v7, p2

    move-object/from16 v9, p6

    move-object v12, v2

    move v2, v14

    move/from16 v4, v18

    move/from16 v11, v29

    const/4 v3, 0x2

    const/16 v17, -0x1

    move/from16 v18, v13

    if-ne v6, v3, :cond_11

    or-int v14, v2, v20

    move-object v2, v1

    .line 28
    invoke-virtual {v0, v11, v12}, Liw/r7;->E(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v2

    .line 29
    invoke-virtual {v0, v11}, Liw/r7;->B(I)Liw/e8;

    move-result-object v2

    move/from16 v5, p4

    move-object v6, v9

    move-object v9, v3

    move-object v3, v7

    .line 30
    invoke-static/range {v1 .. v6}, Liw/z0;->i0(Ljava/lang/Object;Liw/e8;[BIILiw/n5;)I

    move-result v4

    move-object v2, v1

    move-object v1, v3

    .line 31
    invoke-virtual {v0, v11, v12, v2}, Liw/r7;->F(ILjava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 v7, p6

    move-object v1, v9

    goto :goto_a

    :cond_11
    move-object v9, v1

    move/from16 v24, v2

    move-object v13, v9

    goto :goto_c

    :pswitch_5
    move-object v9, v1

    move-object v12, v2

    move/from16 v19, v10

    move/from16 v24, v14

    move/from16 v4, v18

    move/from16 v11, v29

    const/4 v2, 0x2

    const/16 v17, -0x1

    move-object/from16 v1, p2

    move-object/from16 v10, p6

    move/from16 v18, v13

    move-wide/from16 v13, v26

    if-ne v6, v2, :cond_17

    and-int v2, v3, v21

    if-eqz v2, :cond_14

    .line 32
    invoke-static {v1, v4, v10}, Liw/z0;->L([BILiw/n5;)I

    move-result v2

    iget v3, v10, Liw/n5;->a:I

    if-ltz v3, :cond_13

    or-int v4, v24, v20

    if-nez v3, :cond_12

    .line 33
    iput-object v5, v10, Liw/n5;->c:Ljava/lang/Object;

    :goto_d
    move/from16 v32, v4

    move v4, v2

    move/from16 v2, v32

    goto :goto_f

    .line 34
    :cond_12
    invoke-static {v2, v3, v1}, Liw/a9;->d(II[B)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v10, Liw/n5;->c:Ljava/lang/Object;

    :goto_e
    add-int/2addr v2, v3

    goto :goto_d

    .line 35
    :cond_13
    new-instance v0, Liw/w6;

    .line 36
    invoke-direct {v0, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 37
    throw v0

    .line 38
    :cond_14
    invoke-static {v1, v4, v10}, Liw/z0;->L([BILiw/n5;)I

    move-result v2

    iget v3, v10, Liw/n5;->a:I

    if-ltz v3, :cond_16

    or-int v4, v24, v20

    if-nez v3, :cond_15

    .line 39
    iput-object v5, v10, Liw/n5;->c:Ljava/lang/Object;

    goto :goto_d

    :cond_15
    new-instance v5, Ljava/lang/String;

    .line 40
    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v1, v2, v3, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iput-object v5, v10, Liw/n5;->c:Ljava/lang/Object;

    goto :goto_e

    .line 41
    :goto_f
    iget-object v3, v10, Liw/n5;->c:Ljava/lang/Object;

    .line 42
    invoke-virtual {v9, v12, v13, v14, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :goto_10
    move/from16 v5, p4

    move-object v3, v1

    move v14, v2

    move-object v1, v9

    move-object v7, v10

    move v8, v11

    move-object v2, v12

    :goto_11
    move/from16 v6, v18

    :goto_12
    move/from16 v9, v19

    goto/16 :goto_0

    .line 43
    :cond_16
    new-instance v0, Liw/w6;

    .line 44
    invoke-direct {v0, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 45
    throw v0

    :cond_17
    move-object v13, v9

    move-object v10, v12

    move-object v12, v1

    goto/16 :goto_15

    :pswitch_6
    move-object v9, v1

    move-object v12, v2

    move/from16 v19, v10

    move/from16 v24, v14

    move/from16 v4, v18

    move/from16 v11, v29

    const/16 v17, -0x1

    move-object/from16 v1, p2

    move-object/from16 v10, p6

    move/from16 v18, v13

    move-wide/from16 v13, v26

    if-nez v6, :cond_17

    or-int v2, v24, v20

    .line 46
    invoke-static {v1, v4, v10}, Liw/z0;->Y([BILiw/n5;)I

    move-result v4

    iget-wide v5, v10, Liw/n5;->b:J

    cmp-long v3, v5, v22

    if-eqz v3, :cond_18

    move/from16 v3, v28

    goto :goto_13

    :cond_18
    const/4 v3, 0x0

    .line 47
    :goto_13
    sget-object v5, Liw/w8;->c:Liw/u8;

    invoke-virtual {v5, v12, v13, v14, v3}, Liw/u8;->c(Ljava/lang/Object;JZ)V

    goto :goto_10

    :pswitch_7
    move-object v9, v1

    move-object v12, v2

    move/from16 v19, v10

    move/from16 v24, v14

    move/from16 v4, v18

    move/from16 v11, v29

    const/4 v2, 0x5

    const/16 v17, -0x1

    move-object/from16 v1, p2

    move-object/from16 v10, p6

    move/from16 v18, v13

    move-wide/from16 v13, v26

    if-ne v6, v2, :cond_17

    add-int/lit8 v2, v4, 0x4

    or-int v3, v24, v20

    .line 48
    invoke-static {v1, v4}, Liw/z0;->b0([BI)I

    move-result v4

    invoke-virtual {v9, v12, v13, v14, v4}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move/from16 v5, p4

    move v4, v2

    move v14, v3

    move-object v7, v10

    move v8, v11

    move-object v2, v12

    move/from16 v6, v18

    move-object v3, v1

    move-object v1, v9

    goto :goto_12

    :pswitch_8
    move-object v9, v1

    move-object v12, v2

    move/from16 v19, v10

    move/from16 v24, v14

    move/from16 v4, v18

    move/from16 v2, v28

    move/from16 v11, v29

    const/16 v17, -0x1

    move-object/from16 v1, p2

    move-object/from16 v10, p6

    move/from16 v18, v13

    move-wide/from16 v13, v26

    if-ne v6, v2, :cond_19

    add-int/lit8 v7, v4, 0x8

    or-int v8, v24, v20

    .line 49
    invoke-static {v1, v4}, Liw/z0;->e0([BI)J

    move-result-wide v5

    move-object v2, v12

    move-wide v3, v13

    move-object v12, v1

    move-object v1, v9

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    move/from16 v5, p4

    move v4, v7

    move v14, v8

    :goto_14
    move-object v7, v10

    move v8, v11

    move-object v3, v12

    goto/16 :goto_11

    :cond_19
    move-object v2, v12

    move-object v12, v1

    move-object v10, v2

    move-object v13, v9

    goto/16 :goto_15

    :pswitch_9
    move-object/from16 v12, p2

    move/from16 v19, v10

    move/from16 v24, v14

    move/from16 v4, v18

    move/from16 v11, v29

    const/16 v17, -0x1

    move-object/from16 v10, p6

    move/from16 v18, v13

    move-wide/from16 v13, v26

    if-nez v6, :cond_a

    or-int v3, v24, v20

    .line 50
    invoke-static {v12, v4, v10}, Liw/z0;->L([BILiw/n5;)I

    move-result v4

    iget v5, v10, Liw/n5;->a:I

    .line 51
    invoke-virtual {v1, v2, v13, v14, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move/from16 v5, p4

    move v14, v3

    goto :goto_14

    :pswitch_a
    move-object/from16 v12, p2

    move/from16 v19, v10

    move/from16 v24, v14

    move/from16 v4, v18

    move/from16 v11, v29

    const/16 v17, -0x1

    move-object/from16 v10, p6

    move/from16 v18, v13

    move-wide/from16 v13, v26

    if-nez v6, :cond_a

    or-int v7, v24, v20

    .line 52
    invoke-static {v12, v4, v10}, Liw/z0;->Y([BILiw/n5;)I

    move-result v8

    iget-wide v5, v10, Liw/n5;->b:J

    move-wide v3, v13

    .line 53
    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    move/from16 v5, p4

    move v14, v7

    move v4, v8

    goto :goto_14

    :pswitch_b
    move-object/from16 v12, p2

    move/from16 v19, v10

    move/from16 v24, v14

    move/from16 v4, v18

    move-wide/from16 v9, v26

    move/from16 v11, v29

    const/16 v17, -0x1

    move/from16 v18, v13

    move-object v13, v1

    const/4 v1, 0x5

    if-ne v6, v1, :cond_b

    add-int/lit8 v1, v4, 0x4

    or-int v14, v24, v20

    .line 54
    invoke-static {v12, v4}, Liw/z0;->b0([BI)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    .line 55
    sget-object v4, Liw/w8;->c:Liw/u8;

    invoke-virtual {v4, v2, v9, v10, v3}, Liw/u8;->e(Ljava/lang/Object;JF)V

    move/from16 v5, p4

    move-object/from16 v7, p6

    move v4, v1

    move v8, v11

    move-object v3, v12

    move-object v1, v13

    goto/16 :goto_11

    :pswitch_c
    move-object/from16 v12, p2

    move/from16 v19, v10

    move/from16 v24, v14

    move/from16 v4, v18

    move-wide/from16 v9, v26

    move/from16 v11, v29

    const/16 v17, -0x1

    move/from16 v18, v13

    move-object v13, v1

    move/from16 v1, v28

    if-ne v6, v1, :cond_b

    add-int/lit8 v7, v4, 0x8

    or-int v14, v24, v20

    .line 56
    invoke-static {v12, v4}, Liw/z0;->e0([BI)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v5

    .line 57
    sget-object v1, Liw/w8;->c:Liw/u8;

    move-wide v3, v9

    invoke-virtual/range {v1 .. v6}, Liw/u8;->g(Ljava/lang/Object;JD)V

    move/from16 v5, p4

    move v4, v7

    move v8, v11

    move-object v3, v12

    move-object v1, v13

    move/from16 v6, v18

    move/from16 v9, v19

    move-object/from16 v7, p6

    goto/16 :goto_0

    :goto_15
    move/from16 v0, p5

    move v3, v4

    move/from16 v29, v11

    move-object v7, v12

    move-object v9, v13

    move/from16 v11, v18

    move/from16 v27, v19

    move/from16 v14, v24

    move-object/from16 v4, p6

    goto/16 :goto_3b

    :cond_1a
    move-object v10, v2

    move v11, v12

    const/16 v17, -0x1

    move-object/from16 v12, p2

    move/from16 v32, v13

    move-object v13, v1

    move-wide/from16 v1, v26

    move/from16 v27, v9

    move/from16 v26, v18

    move/from16 v18, v32

    const/16 v9, 0x1b

    if-ne v4, v9, :cond_1e

    const/4 v9, 0x2

    if-ne v6, v9, :cond_1d

    .line 58
    invoke-virtual {v13, v10, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Liw/r6;

    .line 59
    move-object v4, v3

    check-cast v4, Liw/l5;

    .line 60
    iget-boolean v4, v4, Liw/l5;->a:Z

    if-nez v4, :cond_1c

    .line 61
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_1b

    const/16 v12, 0xa

    goto :goto_16

    :cond_1b
    add-int v12, v4, v4

    .line 62
    :goto_16
    invoke-interface {v3, v12}, Liw/r6;->a(I)Liw/r6;

    move-result-object v3

    .line 63
    invoke-virtual {v13, v10, v1, v2, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_1c
    move-object v6, v3

    .line 64
    invoke-virtual {v0, v11}, Liw/r7;->B(I)Liw/e8;

    move-result-object v1

    move-object/from16 v3, p2

    move/from16 v5, p4

    move-object/from16 v7, p6

    move v2, v15

    move/from16 v4, v26

    .line 65
    invoke-static/range {v1 .. v7}, Liw/z0;->k0(Liw/e8;I[BIILiw/r6;Liw/n5;)I

    move-result v4

    move-object v2, v10

    move v8, v11

    move-object v1, v13

    move/from16 v6, v18

    move/from16 v9, v27

    goto/16 :goto_0

    :cond_1d
    move-object/from16 v7, p6

    move-object/from16 v30, v8

    move-object v9, v13

    move/from16 v8, v26

    move/from16 v26, v18

    move/from16 v18, v14

    goto/16 :goto_32

    :cond_1e
    const/16 v9, 0x31

    const-string v12, "Protocol message had invalid UTF-8."

    if-gt v4, v9, :cond_75

    move-object/from16 v30, v8

    int-to-long v8, v3

    .line 66
    invoke-virtual {v13, v10, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Liw/r6;

    move-wide/from16 v20, v8

    .line 67
    move-object v8, v3

    check-cast v8, Liw/l5;

    .line 68
    iget-boolean v8, v8, Liw/l5;->a:Z

    if-nez v8, :cond_1f

    .line 69
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v8

    add-int/2addr v8, v8

    .line 70
    invoke-interface {v3, v8}, Liw/r6;->a(I)Liw/r6;

    move-result-object v3

    .line 71
    invoke-virtual {v13, v10, v1, v2, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_1f
    move-object v8, v3

    const/4 v1, 0x0

    const-string v2, "While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length."

    packed-switch v4, :pswitch_data_1

    const/4 v4, 0x3

    if-ne v6, v4, :cond_21

    and-int/lit8 v1, v15, -0x8

    or-int/lit8 v6, v1, 0x4

    .line 72
    invoke-virtual {v0, v11}, Liw/r7;->B(I)Liw/e8;

    move-result-object v2

    .line 73
    invoke-interface {v2}, Liw/e8;->c()Liw/o6;

    move-result-object v1

    move-object/from16 v3, p2

    move/from16 v5, p4

    move-object/from16 v7, p6

    move/from16 v4, v26

    .line 74
    invoke-static/range {v1 .. v7}, Liw/z0;->j0(Ljava/lang/Object;Liw/e8;[BIIILiw/n5;)I

    move-result v9

    move v12, v4

    .line 75
    invoke-interface {v2, v1}, Liw/e8;->h(Ljava/lang/Object;)V

    iput-object v1, v7, Liw/n5;->c:Ljava/lang/Object;

    .line 76
    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_17
    if-ge v9, v5, :cond_20

    .line 77
    invoke-static {v3, v9, v7}, Liw/z0;->L([BILiw/n5;)I

    move-result v4

    iget v1, v7, Liw/n5;->a:I

    if-ne v15, v1, :cond_20

    .line 78
    invoke-interface {v2}, Liw/e8;->c()Liw/o6;

    move-result-object v1

    .line 79
    invoke-static/range {v1 .. v7}, Liw/z0;->j0(Ljava/lang/Object;Liw/e8;[BIIILiw/n5;)I

    move-result v9

    move-object v4, v7

    move-object v7, v3

    move v3, v5

    .line 80
    invoke-interface {v2, v1}, Liw/e8;->h(Ljava/lang/Object;)V

    iput-object v1, v4, Liw/n5;->c:Ljava/lang/Object;

    .line 81
    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v3, v7

    move-object v7, v4

    goto :goto_17

    :cond_20
    move-object v4, v7

    move-object v7, v3

    move v3, v5

    move-object v5, v4

    move v4, v3

    move-object v3, v7

    move-object v7, v5

    move v5, v9

    :goto_18
    move v8, v12

    move-object/from16 v31, v13

    move/from16 v26, v18

    :goto_19
    move/from16 v18, v14

    goto/16 :goto_31

    :cond_21
    move-object/from16 v3, p2

    move/from16 v4, p4

    move-object/from16 v7, p6

    move-object/from16 v31, v13

    move/from16 v8, v26

    :goto_1a
    move/from16 v26, v18

    :goto_1b
    move/from16 v18, v14

    goto/16 :goto_30

    :pswitch_d
    move-object/from16 v7, p2

    move/from16 v3, p4

    move-object/from16 v4, p6

    move/from16 v12, v26

    const/4 v9, 0x2

    if-ne v6, v9, :cond_25

    .line 82
    check-cast v8, Liw/e7;

    .line 83
    invoke-static {v7, v12, v4}, Liw/z0;->L([BILiw/n5;)I

    move-result v1

    iget v5, v4, Liw/n5;->a:I

    add-int/2addr v5, v1

    :goto_1c
    if-ge v1, v5, :cond_22

    .line 84
    invoke-static {v7, v1, v4}, Liw/z0;->Y([BILiw/n5;)I

    move-result v1

    iget-wide v9, v4, Liw/n5;->b:J

    .line 85
    invoke-static {v9, v10}, Liw/z0;->J(J)J

    move-result-wide v9

    invoke-virtual {v8, v9, v10}, Liw/e7;->e(J)V

    move-object/from16 v10, p1

    goto :goto_1c

    :cond_22
    if-ne v1, v5, :cond_24

    :cond_23
    move-object v5, v4

    move v4, v3

    move-object v3, v7

    move-object v7, v5

    move-object/from16 v10, p1

    move v5, v1

    goto :goto_18

    .line 86
    :cond_24
    new-instance v0, Liw/w6;

    .line 87
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 88
    throw v0

    :cond_25
    if-nez v6, :cond_26

    .line 89
    check-cast v8, Liw/e7;

    .line 90
    invoke-static {v7, v12, v4}, Liw/z0;->Y([BILiw/n5;)I

    move-result v1

    iget-wide v5, v4, Liw/n5;->b:J

    .line 91
    invoke-static {v5, v6}, Liw/z0;->J(J)J

    move-result-wide v5

    invoke-virtual {v8, v5, v6}, Liw/e7;->e(J)V

    :goto_1d
    if-ge v1, v3, :cond_23

    .line 92
    invoke-static {v7, v1, v4}, Liw/z0;->L([BILiw/n5;)I

    move-result v2

    iget v5, v4, Liw/n5;->a:I

    if-ne v15, v5, :cond_23

    .line 93
    invoke-static {v7, v2, v4}, Liw/z0;->Y([BILiw/n5;)I

    move-result v1

    iget-wide v5, v4, Liw/n5;->b:J

    invoke-static {v5, v6}, Liw/z0;->J(J)J

    move-result-wide v5

    .line 94
    invoke-virtual {v8, v5, v6}, Liw/e7;->e(J)V

    goto :goto_1d

    :cond_26
    :goto_1e
    move-object v8, v4

    move v4, v3

    move-object v3, v7

    move-object v7, v8

    move-object/from16 v10, p1

    :goto_1f
    move v8, v12

    move-object/from16 v31, v13

    goto :goto_1a

    :pswitch_e
    move-object/from16 v7, p2

    move/from16 v3, p4

    move-object/from16 v4, p6

    move/from16 v12, v26

    const/4 v9, 0x2

    if-ne v6, v9, :cond_2a

    if-nez v8, :cond_29

    .line 95
    invoke-static {v7, v12, v4}, Liw/z0;->L([BILiw/n5;)I

    move-result v5

    iget v6, v4, Liw/n5;->a:I

    add-int/2addr v6, v5

    if-lt v5, v6, :cond_28

    if-ne v5, v6, :cond_27

    move-object v8, v4

    move v4, v3

    move-object v3, v7

    move-object v7, v8

    move-object/from16 v10, p1

    goto/16 :goto_18

    .line 96
    :cond_27
    new-instance v0, Liw/w6;

    .line 97
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 98
    throw v0

    .line 99
    :cond_28
    invoke-static {v7, v5, v4}, Liw/z0;->L([BILiw/n5;)I

    .line 100
    throw v1

    .line 101
    :cond_29
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :cond_2a
    if-eqz v6, :cond_2b

    goto :goto_1e

    :cond_2b
    if-nez v8, :cond_2c

    .line 102
    invoke-static {v7, v12, v4}, Liw/z0;->L([BILiw/n5;)I

    .line 103
    throw v1

    .line 104
    :cond_2c
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :pswitch_f
    move-object/from16 v7, p2

    move/from16 v3, p4

    move-object/from16 v4, p6

    move/from16 v12, v26

    const/4 v9, 0x2

    if-ne v6, v9, :cond_30

    if-nez v8, :cond_2f

    .line 105
    invoke-static {v7, v12, v4}, Liw/z0;->L([BILiw/n5;)I

    move-result v9

    iget v5, v4, Liw/n5;->a:I

    add-int/2addr v5, v9

    if-lt v9, v5, :cond_2e

    if-ne v9, v5, :cond_2d

    .line 106
    invoke-virtual {v0, v11}, Liw/r7;->D(I)Liw/ob;

    move-result-object v4

    const/4 v5, 0x0

    iget-object v6, v0, Liw/r7;->i:Liw/a0;

    move-object v1, v8

    move v8, v3

    move-object v3, v1

    move-object/from16 v1, p1

    move-object/from16 v10, p6

    move/from16 v2, v18

    .line 107
    invoke-static/range {v1 .. v6}, Liw/f8;->c(Ljava/lang/Object;ILiw/r6;Liw/ob;Ljava/lang/Object;Liw/a0;)Ljava/lang/Object;

    move/from16 v26, v2

    move-object v3, v7

    move v4, v8

    move v5, v9

    move-object v7, v10

    move v8, v12

    move-object/from16 v31, v13

    move/from16 v18, v14

    move-object/from16 v10, p1

    goto/16 :goto_31

    .line 108
    :cond_2d
    new-instance v0, Liw/w6;

    .line 109
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 110
    throw v0

    :cond_2e
    move-object v10, v4

    .line 111
    invoke-static {v7, v9, v10}, Liw/z0;->L([BILiw/n5;)I

    .line 112
    throw v1

    .line 113
    :cond_2f
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :cond_30
    move-object v10, v8

    move v8, v3

    move-object v3, v10

    move-object v10, v4

    if-eqz v6, :cond_31

    move-object v3, v7

    :goto_20
    move v4, v8

    move-object v7, v10

    move v8, v12

    move-object/from16 v31, v13

    move/from16 v26, v18

    move-object/from16 v10, p1

    goto/16 :goto_1b

    :cond_31
    if-nez v3, :cond_32

    .line 114
    invoke-static {v7, v12, v10}, Liw/z0;->L([BILiw/n5;)I

    .line 115
    throw v1

    .line 116
    :cond_32
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :pswitch_10
    move-object/from16 v1, p2

    move-object/from16 v10, p6

    move-object v3, v8

    move/from16 v12, v26

    const/4 v9, 0x2

    move/from16 v8, p4

    if-ne v6, v9, :cond_3a

    .line 117
    invoke-static {v1, v12, v10}, Liw/z0;->L([BILiw/n5;)I

    move-result v4

    iget v5, v10, Liw/n5;->a:I

    if-ltz v5, :cond_39

    .line 118
    array-length v6, v1

    sub-int/2addr v6, v4

    if-gt v5, v6, :cond_38

    if-nez v5, :cond_33

    .line 119
    sget-object v5, Liw/w5;->b:Liw/v5;

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_22

    .line 120
    :cond_33
    invoke-static {v4, v5, v1}, Liw/w5;->i(II[B)Liw/v5;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_21
    add-int/2addr v4, v5

    :goto_22
    if-ge v4, v8, :cond_37

    .line 121
    invoke-static {v1, v4, v10}, Liw/z0;->L([BILiw/n5;)I

    move-result v5

    iget v6, v10, Liw/n5;->a:I

    if-ne v15, v6, :cond_37

    .line 122
    invoke-static {v1, v5, v10}, Liw/z0;->L([BILiw/n5;)I

    move-result v4

    iget v5, v10, Liw/n5;->a:I

    if-ltz v5, :cond_36

    .line 123
    array-length v6, v1

    sub-int/2addr v6, v4

    if-gt v5, v6, :cond_35

    if-nez v5, :cond_34

    .line 124
    sget-object v5, Liw/w5;->b:Liw/v5;

    .line 125
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_22

    .line 126
    :cond_34
    invoke-static {v4, v5, v1}, Liw/w5;->i(II[B)Liw/v5;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_21

    .line 127
    :cond_35
    new-instance v0, Liw/w6;

    .line 128
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 129
    throw v0

    .line 130
    :cond_36
    new-instance v0, Liw/w6;

    .line 131
    invoke-direct {v0, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 132
    throw v0

    :cond_37
    move-object v3, v1

    move v5, v4

    move v4, v8

    move-object v7, v10

    move v8, v12

    move-object/from16 v31, v13

    move/from16 v26, v18

    move-object/from16 v10, p1

    goto/16 :goto_19

    .line 133
    :cond_38
    new-instance v0, Liw/w6;

    .line 134
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 135
    throw v0

    .line 136
    :cond_39
    new-instance v0, Liw/w6;

    .line 137
    invoke-direct {v0, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 138
    throw v0

    :cond_3a
    move-object v3, v1

    goto/16 :goto_20

    :pswitch_11
    move-object/from16 v1, p2

    move-object/from16 v10, p6

    move-object v3, v8

    move/from16 v12, v26

    const/4 v9, 0x2

    move/from16 v8, p4

    if-ne v6, v9, :cond_3b

    .line 139
    invoke-virtual {v0, v11}, Liw/r7;->B(I)Liw/e8;

    move-result-object v1

    move-object v6, v3

    move v5, v8

    move-object v7, v10

    move v4, v12

    move v2, v15

    move/from16 v8, v18

    move-object/from16 v10, p1

    move-object/from16 v3, p2

    .line 140
    invoke-static/range {v1 .. v7}, Liw/z0;->k0(Liw/e8;I[BIILiw/r6;Liw/n5;)I

    move-result v1

    move/from16 v26, v4

    move v4, v5

    move/from16 v5, v26

    move/from16 v26, v8

    move v8, v5

    move v5, v1

    move-object/from16 v31, v13

    goto/16 :goto_19

    :cond_3b
    move-object v3, v1

    move v4, v8

    move-object v2, v10

    move-object/from16 v10, p1

    move-object v7, v2

    goto/16 :goto_1f

    :pswitch_12
    move v1, v14

    move-object v14, v8

    move/from16 v8, v18

    move/from16 v18, v1

    move-object/from16 v3, p2

    move/from16 v4, p4

    move-object/from16 v2, p6

    move/from16 v1, v26

    const/4 v9, 0x2

    if-ne v6, v9, :cond_49

    const-wide/32 v24, 0x20000000

    and-long v19, v20, v24

    cmp-long v6, v19, v22

    if-nez v6, :cond_41

    .line 141
    invoke-static {v3, v1, v2}, Liw/z0;->L([BILiw/n5;)I

    move-result v6

    iget v9, v2, Liw/n5;->a:I

    if-ltz v9, :cond_40

    if-nez v9, :cond_3c

    .line 142
    invoke-interface {v14, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v26, v8

    goto :goto_23

    .line 143
    :cond_3c
    new-instance v12, Ljava/lang/String;

    move/from16 v26, v8

    .line 144
    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v12, v3, v6, v9, v8}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 145
    invoke-interface {v14, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/2addr v6, v9

    :goto_23
    if-ge v6, v4, :cond_3f

    .line 146
    invoke-static {v3, v6, v2}, Liw/z0;->L([BILiw/n5;)I

    move-result v8

    iget v9, v2, Liw/n5;->a:I

    if-ne v15, v9, :cond_3f

    .line 147
    invoke-static {v3, v8, v2}, Liw/z0;->L([BILiw/n5;)I

    move-result v6

    iget v8, v2, Liw/n5;->a:I

    if-ltz v8, :cond_3e

    if-nez v8, :cond_3d

    .line 148
    invoke-interface {v14, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_23

    :cond_3d
    new-instance v9, Ljava/lang/String;

    .line 149
    sget-object v12, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v9, v3, v6, v8, v12}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 150
    invoke-interface {v14, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/2addr v6, v8

    goto :goto_23

    .line 151
    :cond_3e
    new-instance v0, Liw/w6;

    .line 152
    invoke-direct {v0, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 153
    throw v0

    :cond_3f
    move v8, v1

    move-object v7, v2

    move v5, v6

    :goto_24
    move-object/from16 v31, v13

    goto/16 :goto_31

    .line 154
    :cond_40
    new-instance v0, Liw/w6;

    .line 155
    invoke-direct {v0, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 156
    throw v0

    :cond_41
    move/from16 v26, v8

    .line 157
    invoke-static {v3, v1, v2}, Liw/z0;->L([BILiw/n5;)I

    move-result v6

    iget v8, v2, Liw/n5;->a:I

    if-ltz v8, :cond_48

    if-nez v8, :cond_42

    .line 158
    invoke-interface {v14, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v19, v1

    goto :goto_25

    :cond_42
    add-int v9, v6, v8

    .line 159
    invoke-static {v6, v9, v3}, Liw/a9;->a(II[B)Z

    move-result v19

    if-eqz v19, :cond_47

    move/from16 v19, v1

    .line 160
    new-instance v1, Ljava/lang/String;

    move/from16 v20, v9

    .line 161
    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v3, v6, v8, v9}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 162
    invoke-interface {v14, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v6, v20

    :goto_25
    if-ge v6, v4, :cond_46

    .line 163
    invoke-static {v3, v6, v2}, Liw/z0;->L([BILiw/n5;)I

    move-result v1

    iget v8, v2, Liw/n5;->a:I

    if-ne v15, v8, :cond_46

    .line 164
    invoke-static {v3, v1, v2}, Liw/z0;->L([BILiw/n5;)I

    move-result v6

    iget v1, v2, Liw/n5;->a:I

    if-ltz v1, :cond_45

    if-nez v1, :cond_43

    .line 165
    invoke-interface {v14, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_25

    :cond_43
    add-int v8, v6, v1

    .line 166
    invoke-static {v6, v8, v3}, Liw/a9;->a(II[B)Z

    move-result v9

    if-eqz v9, :cond_44

    .line 167
    new-instance v9, Ljava/lang/String;

    .line 168
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v9, v3, v6, v1, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 169
    invoke-interface {v14, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, p6

    move v6, v8

    goto :goto_25

    .line 170
    :cond_44
    new-instance v0, Liw/w6;

    .line 171
    invoke-direct {v0, v12}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 172
    throw v0

    .line 173
    :cond_45
    new-instance v0, Liw/w6;

    .line 174
    invoke-direct {v0, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 175
    throw v0

    :cond_46
    move-object/from16 v7, p6

    move v5, v6

    move-object/from16 v31, v13

    move/from16 v8, v19

    goto/16 :goto_31

    .line 176
    :cond_47
    new-instance v0, Liw/w6;

    .line 177
    invoke-direct {v0, v12}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 178
    throw v0

    .line 179
    :cond_48
    new-instance v0, Liw/w6;

    .line 180
    invoke-direct {v0, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 181
    throw v0

    :cond_49
    move/from16 v26, v8

    move-object/from16 v7, p6

    move v8, v1

    :goto_26
    move-object/from16 v31, v13

    goto/16 :goto_30

    :pswitch_13
    move v3, v14

    move-object v14, v8

    move/from16 v8, v26

    move/from16 v26, v18

    move/from16 v18, v3

    move-object/from16 v3, p2

    move/from16 v4, p4

    move-object/from16 v7, p6

    const/4 v9, 0x2

    if-ne v6, v9, :cond_4d

    if-nez v14, :cond_4c

    .line 182
    invoke-static {v3, v8, v7}, Liw/z0;->L([BILiw/n5;)I

    move-result v5

    iget v6, v7, Liw/n5;->a:I

    add-int/2addr v6, v5

    if-lt v5, v6, :cond_4b

    if-ne v5, v6, :cond_4a

    goto/16 :goto_24

    .line 183
    :cond_4a
    new-instance v0, Liw/w6;

    .line 184
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 185
    throw v0

    .line 186
    :cond_4b
    invoke-static {v3, v5, v7}, Liw/z0;->Y([BILiw/n5;)I

    .line 187
    throw v1

    .line 188
    :cond_4c
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :cond_4d
    if-eqz v6, :cond_4e

    :goto_27
    goto :goto_26

    :cond_4e
    if-nez v14, :cond_4f

    .line 189
    invoke-static {v3, v8, v7}, Liw/z0;->Y([BILiw/n5;)I

    .line 190
    throw v1

    .line 191
    :cond_4f
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :pswitch_14
    move v3, v14

    move-object v14, v8

    move/from16 v8, v26

    move/from16 v26, v18

    move/from16 v18, v3

    move-object/from16 v3, p2

    move/from16 v4, p4

    move-object/from16 v7, p6

    const/4 v9, 0x2

    if-ne v6, v9, :cond_52

    if-nez v14, :cond_51

    .line 192
    invoke-static {v3, v8, v7}, Liw/z0;->L([BILiw/n5;)I

    move-result v0

    iget v4, v7, Liw/n5;->a:I

    add-int/2addr v0, v4

    .line 193
    array-length v3, v3

    if-le v0, v3, :cond_50

    new-instance v0, Liw/w6;

    .line 194
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 195
    throw v0

    .line 196
    :cond_50
    throw v1

    .line 197
    :cond_51
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :cond_52
    const/4 v2, 0x5

    if-eq v6, v2, :cond_53

    goto :goto_27

    :cond_53
    if-nez v14, :cond_54

    .line 198
    invoke-static {v3, v8}, Liw/z0;->b0([BI)I

    throw v1

    .line 199
    :cond_54
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :pswitch_15
    move v3, v14

    move-object v14, v8

    move/from16 v8, v26

    move/from16 v26, v18

    move/from16 v18, v3

    move-object/from16 v3, p2

    move/from16 v4, p4

    move-object/from16 v7, p6

    const/4 v9, 0x2

    if-ne v6, v9, :cond_5b

    .line 200
    move-object v1, v14

    check-cast v1, Liw/e7;

    .line 201
    invoke-static {v3, v8, v7}, Liw/z0;->L([BILiw/n5;)I

    move-result v5

    iget v6, v7, Liw/n5;->a:I

    add-int v9, v5, v6

    .line 202
    array-length v12, v3

    if-gt v9, v12, :cond_5a

    .line 203
    iget v12, v1, Liw/e7;->c:I

    .line 204
    div-int/lit8 v6, v6, 0x8

    add-int/2addr v6, v12

    .line 205
    iget-object v12, v1, Liw/e7;->b:[J

    array-length v12, v12

    if-gt v6, v12, :cond_55

    goto :goto_29

    :cond_55
    if-eqz v12, :cond_57

    :goto_28
    if-ge v12, v6, :cond_56

    mul-int/lit8 v12, v12, 0x3

    const/16 v24, 0x2

    .line 206
    div-int/lit8 v12, v12, 0x2

    const/16 v28, 0x1

    add-int/lit8 v12, v12, 0x1

    const/16 v14, 0xa

    invoke-static {v12, v14}, Ljava/lang/Math;->max(II)I

    move-result v12

    goto :goto_28

    .line 207
    :cond_56
    iget-object v6, v1, Liw/e7;->b:[J

    .line 208
    invoke-static {v6, v12}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v6

    iput-object v6, v1, Liw/e7;->b:[J

    goto :goto_29

    :cond_57
    const/16 v14, 0xa

    .line 209
    invoke-static {v6, v14}, Ljava/lang/Math;->max(II)I

    move-result v6

    new-array v6, v6, [J

    iput-object v6, v1, Liw/e7;->b:[J

    :goto_29
    if-ge v5, v9, :cond_58

    move-object/from16 v31, v13

    .line 210
    invoke-static {v3, v5}, Liw/z0;->e0([BI)J

    move-result-wide v12

    invoke-virtual {v1, v12, v13}, Liw/e7;->e(J)V

    add-int/lit8 v5, v5, 0x8

    move-object/from16 v13, v31

    goto :goto_29

    :cond_58
    move-object/from16 v31, v13

    if-ne v5, v9, :cond_59

    goto/16 :goto_31

    .line 211
    :cond_59
    new-instance v0, Liw/w6;

    .line 212
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 213
    throw v0

    .line 214
    :cond_5a
    new-instance v0, Liw/w6;

    .line 215
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 216
    throw v0

    :cond_5b
    move-object/from16 v31, v13

    const/4 v1, 0x1

    if-ne v6, v1, :cond_71

    add-int/lit8 v1, v8, 0x8

    .line 217
    move-object v2, v14

    check-cast v2, Liw/e7;

    .line 218
    invoke-static {v3, v8}, Liw/z0;->e0([BI)J

    move-result-wide v5

    invoke-virtual {v2, v5, v6}, Liw/e7;->e(J)V

    :goto_2a
    if-ge v1, v4, :cond_5c

    .line 219
    invoke-static {v3, v1, v7}, Liw/z0;->L([BILiw/n5;)I

    move-result v5

    iget v6, v7, Liw/n5;->a:I

    if-ne v15, v6, :cond_5c

    .line 220
    invoke-static {v3, v5}, Liw/z0;->e0([BI)J

    move-result-wide v12

    invoke-virtual {v2, v12, v13}, Liw/e7;->e(J)V

    add-int/lit8 v1, v5, 0x8

    goto :goto_2a

    :cond_5c
    move v5, v1

    goto/16 :goto_31

    :pswitch_16
    move v3, v14

    move-object v14, v8

    move/from16 v8, v26

    move/from16 v26, v18

    move/from16 v18, v3

    move-object/from16 v3, p2

    move/from16 v4, p4

    move-object/from16 v7, p6

    move-object/from16 v31, v13

    const/4 v9, 0x2

    if-ne v6, v9, :cond_60

    if-nez v14, :cond_5f

    .line 221
    invoke-static {v3, v8, v7}, Liw/z0;->L([BILiw/n5;)I

    move-result v5

    iget v6, v7, Liw/n5;->a:I

    add-int/2addr v6, v5

    if-lt v5, v6, :cond_5e

    if-ne v5, v6, :cond_5d

    goto/16 :goto_31

    .line 222
    :cond_5d
    new-instance v0, Liw/w6;

    .line 223
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 224
    throw v0

    .line 225
    :cond_5e
    invoke-static {v3, v5, v7}, Liw/z0;->L([BILiw/n5;)I

    .line 226
    throw v1

    .line 227
    :cond_5f
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :cond_60
    if-eqz v6, :cond_61

    goto/16 :goto_30

    :cond_61
    if-nez v14, :cond_62

    .line 228
    invoke-static {v3, v8, v7}, Liw/z0;->L([BILiw/n5;)I

    .line 229
    throw v1

    .line 230
    :cond_62
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :pswitch_17
    move v3, v14

    move-object v14, v8

    move/from16 v8, v26

    move/from16 v26, v18

    move/from16 v18, v3

    move-object/from16 v3, p2

    move/from16 v4, p4

    move-object/from16 v7, p6

    move-object/from16 v31, v13

    const/4 v9, 0x2

    if-ne v6, v9, :cond_65

    .line 231
    move-object v1, v14

    check-cast v1, Liw/e7;

    .line 232
    invoke-static {v3, v8, v7}, Liw/z0;->L([BILiw/n5;)I

    move-result v5

    iget v6, v7, Liw/n5;->a:I

    add-int/2addr v6, v5

    :goto_2b
    if-ge v5, v6, :cond_63

    .line 233
    invoke-static {v3, v5, v7}, Liw/z0;->Y([BILiw/n5;)I

    move-result v5

    iget-wide v12, v7, Liw/n5;->b:J

    .line 234
    invoke-virtual {v1, v12, v13}, Liw/e7;->e(J)V

    goto :goto_2b

    :cond_63
    if-ne v5, v6, :cond_64

    goto/16 :goto_31

    .line 235
    :cond_64
    new-instance v0, Liw/w6;

    .line 236
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 237
    throw v0

    :cond_65
    if-nez v6, :cond_71

    .line 238
    move-object v1, v14

    check-cast v1, Liw/e7;

    .line 239
    invoke-static {v3, v8, v7}, Liw/z0;->Y([BILiw/n5;)I

    move-result v2

    iget-wide v5, v7, Liw/n5;->b:J

    .line 240
    invoke-virtual {v1, v5, v6}, Liw/e7;->e(J)V

    :goto_2c
    if-ge v2, v4, :cond_66

    .line 241
    invoke-static {v3, v2, v7}, Liw/z0;->L([BILiw/n5;)I

    move-result v5

    iget v6, v7, Liw/n5;->a:I

    if-ne v15, v6, :cond_66

    .line 242
    invoke-static {v3, v5, v7}, Liw/z0;->Y([BILiw/n5;)I

    move-result v2

    iget-wide v5, v7, Liw/n5;->b:J

    .line 243
    invoke-virtual {v1, v5, v6}, Liw/e7;->e(J)V

    goto :goto_2c

    :cond_66
    move v5, v2

    goto/16 :goto_31

    :pswitch_18
    move v3, v14

    move-object v14, v8

    move/from16 v8, v26

    move/from16 v26, v18

    move/from16 v18, v3

    move-object/from16 v3, p2

    move/from16 v4, p4

    move-object/from16 v7, p6

    move-object/from16 v31, v13

    const/4 v9, 0x2

    if-ne v6, v9, :cond_6d

    .line 244
    move-object v1, v14

    check-cast v1, Liw/i6;

    .line 245
    invoke-static {v3, v8, v7}, Liw/z0;->L([BILiw/n5;)I

    move-result v5

    iget v6, v7, Liw/n5;->a:I

    add-int v9, v5, v6

    .line 246
    array-length v12, v3

    if-gt v9, v12, :cond_6c

    .line 247
    iget v12, v1, Liw/i6;->c:I

    .line 248
    div-int/lit8 v6, v6, 0x4

    add-int/2addr v6, v12

    .line 249
    iget-object v12, v1, Liw/i6;->b:[F

    array-length v12, v12

    if-gt v6, v12, :cond_67

    goto :goto_2e

    :cond_67
    if-eqz v12, :cond_69

    :goto_2d
    if-ge v12, v6, :cond_68

    mul-int/lit8 v12, v12, 0x3

    const/16 v24, 0x2

    .line 250
    div-int/lit8 v12, v12, 0x2

    const/16 v28, 0x1

    add-int/lit8 v12, v12, 0x1

    const/16 v14, 0xa

    invoke-static {v12, v14}, Ljava/lang/Math;->max(II)I

    move-result v12

    goto :goto_2d

    .line 251
    :cond_68
    iget-object v6, v1, Liw/i6;->b:[F

    .line 252
    invoke-static {v6, v12}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v6

    iput-object v6, v1, Liw/i6;->b:[F

    goto :goto_2e

    :cond_69
    const/16 v14, 0xa

    .line 253
    invoke-static {v6, v14}, Ljava/lang/Math;->max(II)I

    move-result v6

    new-array v6, v6, [F

    iput-object v6, v1, Liw/i6;->b:[F

    :goto_2e
    if-ge v5, v9, :cond_6a

    .line 254
    invoke-static {v3, v5}, Liw/z0;->b0([BI)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    .line 255
    invoke-virtual {v1, v6}, Liw/i6;->d(F)V

    add-int/lit8 v5, v5, 0x4

    goto :goto_2e

    :cond_6a
    if-ne v5, v9, :cond_6b

    goto/16 :goto_31

    .line 256
    :cond_6b
    new-instance v0, Liw/w6;

    .line 257
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 258
    throw v0

    .line 259
    :cond_6c
    new-instance v0, Liw/w6;

    .line 260
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 261
    throw v0

    :cond_6d
    const/4 v2, 0x5

    if-ne v6, v2, :cond_71

    add-int/lit8 v1, v8, 0x4

    .line 262
    move-object v2, v14

    check-cast v2, Liw/i6;

    .line 263
    invoke-static {v3, v8}, Liw/z0;->b0([BI)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    .line 264
    invoke-virtual {v2, v5}, Liw/i6;->d(F)V

    :goto_2f
    if-ge v1, v4, :cond_5c

    .line 265
    invoke-static {v3, v1, v7}, Liw/z0;->L([BILiw/n5;)I

    move-result v5

    iget v6, v7, Liw/n5;->a:I

    if-ne v15, v6, :cond_5c

    .line 266
    invoke-static {v3, v5}, Liw/z0;->b0([BI)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    .line 267
    invoke-virtual {v2, v1}, Liw/i6;->d(F)V

    add-int/lit8 v1, v5, 0x4

    goto :goto_2f

    :pswitch_19
    move v3, v14

    move-object v14, v8

    move/from16 v8, v26

    move/from16 v26, v18

    move/from16 v18, v3

    move-object/from16 v3, p2

    move/from16 v4, p4

    move-object/from16 v7, p6

    move-object/from16 v31, v13

    const/4 v9, 0x2

    if-ne v6, v9, :cond_70

    if-nez v14, :cond_6f

    .line 268
    invoke-static {v3, v8, v7}, Liw/z0;->L([BILiw/n5;)I

    move-result v0

    iget v4, v7, Liw/n5;->a:I

    add-int/2addr v0, v4

    .line 269
    array-length v3, v3

    if-le v0, v3, :cond_6e

    new-instance v0, Liw/w6;

    .line 270
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 271
    throw v0

    .line 272
    :cond_6e
    throw v1

    .line 273
    :cond_6f
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :cond_70
    const/4 v2, 0x1

    if-eq v6, v2, :cond_73

    :cond_71
    :goto_30
    move v5, v8

    :goto_31
    if-eq v5, v8, :cond_72

    move v1, v5

    move v5, v4

    move v4, v1

    move-object v2, v10

    move v8, v11

    move/from16 v14, v18

    move/from16 v6, v26

    move/from16 v9, v27

    move-object/from16 v1, v31

    goto/16 :goto_0

    :cond_72
    move/from16 v0, p5

    move-object v4, v7

    move/from16 v29, v11

    move/from16 v14, v18

    move/from16 v11, v26

    move-object/from16 v8, v30

    move-object/from16 v9, v31

    move-object v7, v3

    move v3, v5

    goto/16 :goto_3b

    :cond_73
    if-nez v14, :cond_74

    .line 274
    invoke-static {v3, v8}, Liw/z0;->e0([BI)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->longBitsToDouble(J)D

    .line 275
    throw v1

    .line 276
    :cond_74
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :cond_75
    move-object/from16 v7, p6

    move-object/from16 v30, v8

    move-object/from16 v31, v13

    move/from16 v8, v26

    move/from16 v26, v18

    move/from16 v18, v14

    const/16 v9, 0x32

    if-ne v4, v9, :cond_78

    const/4 v9, 0x2

    if-ne v6, v9, :cond_77

    .line 277
    invoke-virtual {v0, v11}, Liw/r7;->C(I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v9, v31

    .line 278
    invoke-virtual {v9, v10, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 279
    move-object v4, v3

    check-cast v4, Liw/i7;

    .line 280
    iget-boolean v4, v4, Liw/i7;->a:Z

    if-nez v4, :cond_76

    .line 281
    sget-object v4, Liw/i7;->b:Liw/i7;

    .line 282
    invoke-virtual {v4}, Liw/i7;->a()Liw/i7;

    move-result-object v4

    .line 283
    invoke-static {v4, v3}, Liw/a0;->f(Ljava/lang/Object;Ljava/lang/Object;)Liw/i7;

    .line 284
    invoke-virtual {v9, v10, v1, v2, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 285
    :cond_76
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 286
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :cond_77
    move-object/from16 v9, v31

    :goto_32
    move/from16 v0, p5

    move-object v4, v7

    move v3, v8

    move/from16 v29, v11

    move/from16 v14, v18

    move/from16 v11, v26

    move-object/from16 v8, v30

    move-object/from16 v7, p2

    goto/16 :goto_3b

    :cond_78
    move-object/from16 v9, v31

    add-int/lit8 v13, v11, 0x2

    .line 287
    aget v13, v20, v13

    const v16, 0xfffff

    and-int v13, v13, v16

    int-to-long v13, v13

    packed-switch v4, :pswitch_data_2

    :cond_79
    move-object v4, v7

    move v3, v8

    move/from16 v29, v11

    move/from16 v11, v26

    move-object/from16 v8, v30

    move-object/from16 v7, p2

    goto/16 :goto_39

    :pswitch_1a
    const/4 v4, 0x3

    if-ne v6, v4, :cond_79

    and-int/lit8 v1, v15, -0x8

    or-int/lit8 v6, v1, 0x4

    move/from16 v12, v26

    .line 288
    invoke-virtual {v0, v10, v12, v11}, Liw/r7;->G(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v1

    .line 289
    invoke-virtual {v0, v11}, Liw/r7;->B(I)Liw/e8;

    move-result-object v2

    move-object/from16 v3, p2

    move/from16 v5, p4

    move v4, v8

    .line 290
    invoke-static/range {v1 .. v7}, Liw/z0;->j0(Ljava/lang/Object;Liw/e8;[BIIILiw/n5;)I

    move-result v2

    .line 291
    invoke-virtual {v0, v10, v12, v11, v1}, Liw/r7;->H(Ljava/lang/Object;IILjava/lang/Object;)V

    move-object v0, v7

    move-object v7, v3

    move v3, v4

    move-object v4, v0

    move v0, v2

    :goto_33
    move/from16 v29, v11

    move v11, v12

    move-object/from16 v8, v30

    goto/16 :goto_3a

    :pswitch_1b
    move-object/from16 v3, p2

    move v4, v8

    move/from16 v12, v26

    if-nez v6, :cond_7a

    .line 292
    invoke-static {v3, v4, v7}, Liw/z0;->Y([BILiw/n5;)I

    move-result v5

    move v8, v5

    iget-wide v5, v7, Liw/n5;->b:J

    .line 293
    invoke-static {v5, v6}, Liw/z0;->J(J)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v9, v10, v1, v2, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 294
    invoke-virtual {v9, v10, v13, v14, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move-object v0, v7

    move-object v7, v3

    move v3, v4

    move-object v4, v0

    move v0, v8

    goto :goto_33

    :cond_7a
    move-object v8, v7

    move-object v7, v3

    move v3, v4

    move-object v4, v8

    move/from16 v29, v11

    move v11, v12

    move-object/from16 v8, v30

    goto/16 :goto_39

    :pswitch_1c
    move-object/from16 v3, p2

    move v4, v8

    move/from16 v12, v26

    if-nez v6, :cond_7a

    .line 295
    invoke-static {v3, v4, v7}, Liw/z0;->L([BILiw/n5;)I

    move-result v5

    iget v6, v7, Liw/n5;->a:I

    and-int/lit8 v8, v6, 0x1

    const/16 v28, 0x1

    ushr-int/lit8 v6, v6, 0x1

    neg-int v8, v8

    xor-int/2addr v6, v8

    .line 296
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v9, v10, v1, v2, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 297
    invoke-virtual {v9, v10, v13, v14, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move-object v0, v7

    move-object v7, v3

    move v3, v4

    move-object v4, v0

    move v0, v5

    goto :goto_33

    :pswitch_1d
    move-object/from16 v3, p2

    move v4, v8

    move/from16 v12, v26

    if-nez v6, :cond_7e

    .line 298
    invoke-static {v3, v4, v7}, Liw/z0;->L([BILiw/n5;)I

    move-result v5

    iget v6, v7, Liw/n5;->a:I

    .line 299
    invoke-virtual {v0, v11}, Liw/r7;->D(I)Liw/ob;

    move-result-object v8

    if-eqz v8, :cond_7b

    invoke-virtual {v8, v6}, Liw/ob;->a(I)Z

    move-result v8

    if-eqz v8, :cond_7c

    :cond_7b
    move-object/from16 v8, v30

    goto :goto_34

    .line 300
    :cond_7c
    move-object v1, v10

    check-cast v1, Liw/o6;

    iget-object v2, v1, Liw/o6;->zzc:Liw/o8;

    move-object/from16 v8, v30

    if-ne v2, v8, :cond_7d

    invoke-static {}, Liw/o8;->a()Liw/o8;

    move-result-object v2

    .line 301
    iput-object v2, v1, Liw/o6;->zzc:Liw/o8;

    :cond_7d
    int-to-long v13, v6

    .line 302
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v2, v15, v1}, Liw/o8;->d(ILjava/lang/Object;)V

    goto :goto_35

    .line 303
    :goto_34
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v9, v10, v1, v2, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 304
    invoke-virtual {v9, v10, v13, v14, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :goto_35
    move-object v0, v7

    move-object v7, v3

    move v3, v4

    move-object v4, v0

    move v0, v5

    move/from16 v29, v11

    move v11, v12

    goto/16 :goto_3a

    :cond_7e
    move-object/from16 v8, v30

    :cond_7f
    move-object/from16 v29, v7

    move-object v7, v3

    move v3, v4

    move-object/from16 v4, v29

    move/from16 v29, v11

    move v11, v12

    goto/16 :goto_39

    :pswitch_1e
    move-object/from16 v3, p2

    move v4, v8

    move/from16 v12, v26

    move-object/from16 v8, v30

    const/4 v5, 0x2

    if-ne v6, v5, :cond_7f

    .line 305
    invoke-static {v3, v4, v7}, Liw/z0;->h0([BILiw/n5;)I

    move-result v5

    iget-object v6, v7, Liw/n5;->c:Ljava/lang/Object;

    .line 306
    invoke-virtual {v9, v10, v1, v2, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 307
    invoke-virtual {v9, v10, v13, v14, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_35

    :pswitch_1f
    move-object/from16 v3, p2

    move v4, v8

    move/from16 v12, v26

    move-object/from16 v8, v30

    const/4 v5, 0x2

    if-ne v6, v5, :cond_80

    .line 308
    invoke-virtual {v0, v10, v12, v11}, Liw/r7;->G(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v1

    .line 309
    invoke-virtual {v0, v11}, Liw/r7;->B(I)Liw/e8;

    move-result-object v2

    move/from16 v5, p4

    move-object v6, v7

    .line 310
    invoke-static/range {v1 .. v6}, Liw/z0;->i0(Ljava/lang/Object;Liw/e8;[BIILiw/n5;)I

    move-result v2

    move-object v7, v3

    move/from16 v26, v4

    move-object v4, v6

    .line 311
    invoke-virtual {v0, v10, v12, v11, v1}, Liw/r7;->H(Ljava/lang/Object;IILjava/lang/Object;)V

    move v0, v2

    move/from16 v29, v11

    move v11, v12

    move/from16 v3, v26

    goto/16 :goto_3a

    :cond_80
    move/from16 v26, v4

    move-object v4, v7

    move-object v7, v3

    move/from16 v29, v11

    move v11, v12

    move/from16 v3, v26

    goto/16 :goto_39

    :pswitch_20
    move/from16 v19, v3

    move-object v4, v7

    move v3, v8

    move/from16 v29, v11

    move/from16 v11, v26

    move-object/from16 v8, v30

    const/4 v0, 0x2

    move-object/from16 v7, p2

    if-ne v6, v0, :cond_85

    .line 312
    invoke-static {v7, v3, v4}, Liw/z0;->L([BILiw/n5;)I

    move-result v0

    iget v6, v4, Liw/n5;->a:I

    if-nez v6, :cond_81

    .line 313
    invoke-virtual {v9, v10, v1, v2, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_37

    :cond_81
    add-int v5, v0, v6

    and-int v19, v19, v21

    if-eqz v19, :cond_83

    .line 314
    invoke-static {v0, v5, v7}, Liw/a9;->a(II[B)Z

    move-result v19

    if-eqz v19, :cond_82

    goto :goto_36

    :cond_82
    new-instance v0, Liw/w6;

    .line 315
    invoke-direct {v0, v12}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 316
    throw v0

    :cond_83
    :goto_36
    new-instance v12, Ljava/lang/String;

    move/from16 v19, v5

    .line 317
    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v12, v7, v0, v6, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 318
    invoke-virtual {v9, v10, v1, v2, v12}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move/from16 v0, v19

    .line 319
    :goto_37
    invoke-virtual {v9, v10, v13, v14, v11}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_3a

    :pswitch_21
    move-object v4, v7

    move v3, v8

    move/from16 v29, v11

    move/from16 v11, v26

    move-object/from16 v8, v30

    move-object/from16 v7, p2

    if-nez v6, :cond_85

    .line 320
    invoke-static {v7, v3, v4}, Liw/z0;->Y([BILiw/n5;)I

    move-result v0

    iget-wide v5, v4, Liw/n5;->b:J

    cmp-long v5, v5, v22

    if-eqz v5, :cond_84

    const/16 v28, 0x1

    goto :goto_38

    :cond_84
    const/16 v28, 0x0

    .line 321
    :goto_38
    invoke-static/range {v28 .. v28}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v9, v10, v1, v2, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 322
    invoke-virtual {v9, v10, v13, v14, v11}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_3a

    :pswitch_22
    move-object v4, v7

    move v3, v8

    move/from16 v29, v11

    move/from16 v11, v26

    move-object/from16 v8, v30

    const/4 v0, 0x5

    move-object/from16 v7, p2

    if-ne v6, v0, :cond_85

    add-int/lit8 v0, v3, 0x4

    .line 323
    invoke-static {v7, v3}, Liw/z0;->b0([BI)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v9, v10, v1, v2, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 324
    invoke-virtual {v9, v10, v13, v14, v11}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_3a

    :pswitch_23
    move-object v4, v7

    move v3, v8

    move/from16 v29, v11

    move/from16 v11, v26

    move-object/from16 v8, v30

    const/4 v0, 0x1

    move-object/from16 v7, p2

    if-ne v6, v0, :cond_85

    add-int/lit8 v0, v3, 0x8

    .line 325
    invoke-static {v7, v3}, Liw/z0;->e0([BI)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v9, v10, v1, v2, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 326
    invoke-virtual {v9, v10, v13, v14, v11}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_3a

    :pswitch_24
    move-object v4, v7

    move v3, v8

    move/from16 v29, v11

    move/from16 v11, v26

    move-object/from16 v8, v30

    move-object/from16 v7, p2

    if-nez v6, :cond_85

    .line 327
    invoke-static {v7, v3, v4}, Liw/z0;->L([BILiw/n5;)I

    move-result v0

    iget v5, v4, Liw/n5;->a:I

    .line 328
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v9, v10, v1, v2, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 329
    invoke-virtual {v9, v10, v13, v14, v11}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_3a

    :pswitch_25
    move-object v4, v7

    move v3, v8

    move/from16 v29, v11

    move/from16 v11, v26

    move-object/from16 v8, v30

    move-object/from16 v7, p2

    if-nez v6, :cond_85

    .line 330
    invoke-static {v7, v3, v4}, Liw/z0;->Y([BILiw/n5;)I

    move-result v0

    iget-wide v5, v4, Liw/n5;->b:J

    .line 331
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v9, v10, v1, v2, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 332
    invoke-virtual {v9, v10, v13, v14, v11}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_3a

    :pswitch_26
    move-object v4, v7

    move v3, v8

    move/from16 v29, v11

    move/from16 v11, v26

    move-object/from16 v8, v30

    const/4 v0, 0x5

    move-object/from16 v7, p2

    if-ne v6, v0, :cond_85

    add-int/lit8 v0, v3, 0x4

    .line 333
    invoke-static {v7, v3}, Liw/z0;->b0([BI)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    .line 334
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v9, v10, v1, v2, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 335
    invoke-virtual {v9, v10, v13, v14, v11}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_3a

    :pswitch_27
    move-object v4, v7

    move v3, v8

    move/from16 v29, v11

    move/from16 v11, v26

    move-object/from16 v8, v30

    const/4 v0, 0x1

    move-object/from16 v7, p2

    if-ne v6, v0, :cond_85

    add-int/lit8 v0, v3, 0x8

    .line 336
    invoke-static {v7, v3}, Liw/z0;->e0([BI)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v5

    .line 337
    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    invoke-virtual {v9, v10, v1, v2, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 338
    invoke-virtual {v9, v10, v13, v14, v11}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_3a

    :cond_85
    :goto_39
    move v0, v3

    :goto_3a
    if-eq v0, v3, :cond_86

    move/from16 v5, p4

    move-object v3, v7

    move-object v1, v9

    move-object v2, v10

    move v6, v11

    move/from16 v14, v18

    move/from16 v9, v27

    move/from16 v8, v29

    move-object v7, v4

    move v4, v0

    move-object/from16 v0, p0

    goto/16 :goto_0

    :cond_86
    move v3, v0

    move/from16 v14, v18

    move/from16 v0, p5

    :goto_3b
    if-ne v15, v0, :cond_87

    if-eqz v0, :cond_87

    move/from16 v5, p4

    move v4, v3

    :goto_3c
    move/from16 v1, v27

    const v11, 0xfffff

    goto :goto_3d

    .line 339
    :cond_87
    move-object v1, v10

    check-cast v1, Liw/o6;

    iget-object v2, v1, Liw/o6;->zzc:Liw/o8;

    if-ne v2, v8, :cond_88

    invoke-static {}, Liw/o8;->a()Liw/o8;

    move-result-object v2

    .line 340
    iput-object v2, v1, Liw/o6;->zzc:Liw/o8;

    :cond_88
    move-object v5, v2

    move-object v6, v4

    move-object v2, v7

    move v1, v15

    move/from16 v4, p4

    .line 341
    invoke-static/range {v1 .. v6}, Liw/z0;->l0(I[BIILiw/o8;Liw/n5;)I

    move-result v3

    move v15, v1

    move-object/from16 v0, p0

    move-object/from16 v7, p6

    move v5, v4

    move-object v1, v9

    move-object v2, v10

    move v6, v11

    move/from16 v9, v27

    move/from16 v8, v29

    move v4, v3

    move-object/from16 v3, p2

    goto/16 :goto_0

    :cond_89
    move/from16 v0, p5

    move-object v10, v2

    move/from16 v27, v9

    move/from16 v18, v14

    move-object v9, v1

    goto :goto_3c

    :goto_3d
    if-eq v1, v11, :cond_8a

    int-to-long v1, v1

    .line 342
    invoke-virtual {v9, v10, v1, v2, v14}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_8a
    move-object/from16 v1, p0

    iget v2, v1, Liw/r7;->g:I

    :goto_3e
    iget v3, v1, Liw/r7;->h:I

    if-ge v2, v3, :cond_8d

    iget-object v3, v1, Liw/r7;->f:[I

    .line 343
    aget v3, v3, v2

    .line 344
    iget-object v6, v1, Liw/r7;->a:[I

    aget v6, v6, v3

    .line 345
    invoke-virtual {v1, v3}, Liw/r7;->j(I)I

    move-result v6

    const v7, 0xfffff

    and-int/2addr v6, v7

    int-to-long v6, v6

    .line 346
    invoke-static {v10, v6, v7}, Liw/w8;->i(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_8b

    goto :goto_3f

    .line 347
    :cond_8b
    invoke-virtual {v1, v3}, Liw/r7;->D(I)Liw/ob;

    move-result-object v7

    if-nez v7, :cond_8c

    :goto_3f
    add-int/lit8 v2, v2, 0x1

    goto :goto_3e

    .line 348
    :cond_8c
    check-cast v6, Liw/i7;

    .line 349
    invoke-virtual {v1, v3}, Liw/r7;->C(I)Ljava/lang/Object;

    move-result-object v0

    .line 350
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 351
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    .line 352
    :cond_8d
    const-string v1, "Failed to parse the message."

    if-nez v0, :cond_8f

    if-ne v4, v5, :cond_8e

    goto :goto_40

    :cond_8e
    new-instance v0, Liw/w6;

    .line 353
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 354
    throw v0

    :cond_8f
    if-gt v4, v5, :cond_90

    if-ne v15, v0, :cond_90

    :goto_40
    return v4

    :cond_90
    new-instance v0, Liw/w6;

    .line 355
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 356
    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_9
        :pswitch_2
        :pswitch_7
        :pswitch_8
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x12
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_16
        :pswitch_f
        :pswitch_14
        :pswitch_15
        :pswitch_e
        :pswitch_d
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_16
        :pswitch_f
        :pswitch_14
        :pswitch_15
        :pswitch_e
        :pswitch_d
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x33
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_24
        :pswitch_1d
        :pswitch_22
        :pswitch_23
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
    .end packed-switch
.end method

.method public final z(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 5

    .line 1
    invoke-virtual {p0, p1, p3}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    invoke-virtual {p0, p1}, Liw/r7;->j(I)I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    const v1, 0xfffff

    .line 13
    .line 14
    .line 15
    and-int/2addr v0, v1

    .line 16
    sget-object v1, Liw/r7;->k:Lsun/misc/Unsafe;

    .line 17
    .line 18
    int-to-long v2, v0

    .line 19
    invoke-virtual {v1, p3, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    if-eqz v0, :cond_4

    .line 24
    .line 25
    invoke-virtual {p0, p1}, Liw/r7;->B(I)Liw/e8;

    .line 26
    .line 27
    .line 28
    move-result-object p3

    .line 29
    invoke-virtual {p0, p1, p2}, Liw/r7;->r(ILjava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result v4

    .line 33
    if-nez v4, :cond_2

    .line 34
    .line 35
    invoke-static {v0}, Liw/r7;->l(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result v4

    .line 39
    if-nez v4, :cond_1

    .line 40
    .line 41
    invoke-virtual {v1, p2, v2, v3, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_1
    invoke-interface {p3}, Liw/e8;->c()Liw/o6;

    .line 46
    .line 47
    .line 48
    move-result-object v4

    .line 49
    invoke-interface {p3, v4, v0}, Liw/e8;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v1, p2, v2, v3, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    :goto_0
    invoke-virtual {p0, p1, p2}, Liw/r7;->s(ILjava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    return-void

    .line 59
    :cond_2
    invoke-virtual {v1, p2, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    invoke-static {p0}, Liw/r7;->l(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    move-result p1

    .line 67
    if-nez p1, :cond_3

    .line 68
    .line 69
    invoke-interface {p3}, Liw/e8;->c()Liw/o6;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    invoke-interface {p3, p1, p0}, Liw/e8;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v1, p2, v2, v3, p1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 77
    .line 78
    .line 79
    move-object p0, p1

    .line 80
    :cond_3
    invoke-interface {p3, p0, v0}, Liw/e8;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 81
    .line 82
    .line 83
    return-void

    .line 84
    :cond_4
    new-instance p2, Ljava/lang/IllegalStateException;

    .line 85
    .line 86
    iget-object p0, p0, Liw/r7;->a:[I

    .line 87
    .line 88
    aget p0, p0, p1

    .line 89
    .line 90
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object p1

    .line 94
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object p3

    .line 98
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    .line 99
    .line 100
    .line 101
    move-result p3

    .line 102
    add-int/lit8 p3, p3, 0x26

    .line 103
    .line 104
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 105
    .line 106
    .line 107
    move-result v0

    .line 108
    new-instance v1, Ljava/lang/StringBuilder;

    .line 109
    .line 110
    add-int/2addr p3, v0

    .line 111
    invoke-direct {v1, p3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 112
    .line 113
    .line 114
    const-string p3, "Source subfield "

    .line 115
    .line 116
    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    const-string p0, " is present but null: "

    .line 123
    .line 124
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    .line 126
    .line 127
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    .line 129
    .line 130
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object p0

    .line 134
    invoke-direct {p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 135
    .line 136
    .line 137
    throw p2
.end method
