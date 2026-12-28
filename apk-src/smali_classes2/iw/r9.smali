.class public final Liw/r9;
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
    iput p1, p0, Liw/r9;->a:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static a(Liw/n0;Landroid/os/Parcel;I)V
    .locals 4

    .line 1
    const/16 v0, 0x4f45

    .line 2
    .line 3
    invoke-static {p1, v0}, Liw/z0;->T(Landroid/os/Parcel;I)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget v1, p0, Liw/n0;->a:I

    .line 8
    .line 9
    const/4 v2, 0x1

    .line 10
    const/4 v3, 0x4

    .line 11
    invoke-static {p1, v2, v3}, Liw/z0;->R(Landroid/os/Parcel;II)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 15
    .line 16
    .line 17
    iget v1, p0, Liw/n0;->b:I

    .line 18
    .line 19
    const/4 v2, 0x2

    .line 20
    invoke-static {p1, v2, v3}, Liw/z0;->R(Landroid/os/Parcel;II)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 24
    .line 25
    .line 26
    iget v1, p0, Liw/n0;->c:I

    .line 27
    .line 28
    const/4 v2, 0x3

    .line 29
    invoke-static {p1, v2, v3}, Liw/z0;->R(Landroid/os/Parcel;II)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 33
    .line 34
    .line 35
    iget-object v1, p0, Liw/n0;->d:Ljava/lang/String;

    .line 36
    .line 37
    invoke-static {p1, v3, v1}, Liw/z0;->F(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 38
    .line 39
    .line 40
    const/4 v1, 0x5

    .line 41
    iget-object v2, p0, Liw/n0;->e:Landroid/os/IBinder;

    .line 42
    .line 43
    invoke-static {p1, v1, v2}, Liw/z0;->D(Landroid/os/Parcel;ILandroid/os/IBinder;)V

    .line 44
    .line 45
    .line 46
    const/4 v1, 0x6

    .line 47
    iget-object v2, p0, Liw/n0;->f:[Lcom/google/android/gms/common/api/Scope;

    .line 48
    .line 49
    invoke-static {p1, v1, v2, p2}, Liw/z0;->H(Landroid/os/Parcel;I[Landroid/os/Parcelable;I)V

    .line 50
    .line 51
    .line 52
    const/4 v1, 0x7

    .line 53
    iget-object v2, p0, Liw/n0;->g:Landroid/os/Bundle;

    .line 54
    .line 55
    invoke-static {p1, v1, v2}, Liw/z0;->B(Landroid/os/Parcel;ILandroid/os/Bundle;)V

    .line 56
    .line 57
    .line 58
    const/16 v1, 0x8

    .line 59
    .line 60
    iget-object v2, p0, Liw/n0;->h:Landroid/accounts/Account;

    .line 61
    .line 62
    invoke-static {p1, v1, v2, p2}, Liw/z0;->E(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 63
    .line 64
    .line 65
    const/16 v1, 0xa

    .line 66
    .line 67
    iget-object v2, p0, Liw/n0;->i:[Liw/l0;

    .line 68
    .line 69
    invoke-static {p1, v1, v2, p2}, Liw/z0;->H(Landroid/os/Parcel;I[Landroid/os/Parcelable;I)V

    .line 70
    .line 71
    .line 72
    const/16 v1, 0xb

    .line 73
    .line 74
    iget-object v2, p0, Liw/n0;->j:[Liw/l0;

    .line 75
    .line 76
    invoke-static {p1, v1, v2, p2}, Liw/z0;->H(Landroid/os/Parcel;I[Landroid/os/Parcelable;I)V

    .line 77
    .line 78
    .line 79
    iget-boolean p2, p0, Liw/n0;->k:Z

    .line 80
    .line 81
    const/16 v1, 0xc

    .line 82
    .line 83
    invoke-static {p1, v1, v3}, Liw/z0;->R(Landroid/os/Parcel;II)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 87
    .line 88
    .line 89
    iget p2, p0, Liw/n0;->l:I

    .line 90
    .line 91
    const/16 v1, 0xd

    .line 92
    .line 93
    invoke-static {p1, v1, v3}, Liw/z0;->R(Landroid/os/Parcel;II)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 97
    .line 98
    .line 99
    iget-boolean p2, p0, Liw/n0;->m:Z

    .line 100
    .line 101
    const/16 v1, 0xe

    .line 102
    .line 103
    invoke-static {p1, v1, v3}, Liw/z0;->R(Landroid/os/Parcel;II)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 107
    .line 108
    .line 109
    const/16 p2, 0xf

    .line 110
    .line 111
    iget-object p0, p0, Liw/n0;->n:Ljava/lang/String;

    .line 112
    .line 113
    invoke-static {p1, p2, p0}, Liw/z0;->F(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 114
    .line 115
    .line 116
    invoke-static {p1, v0}, Liw/z0;->a0(Landroid/os/Parcel;I)V

    .line 117
    .line 118
    .line 119
    return-void
.end method


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget v0, v0, Liw/r9;->a:I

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
    const/4 v6, 0x1

    .line 28
    if-eq v5, v6, :cond_1

    .line 29
    .line 30
    const/4 v6, 0x2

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
    invoke-static {v1, v4}, Liw/z0;->s(Landroid/os/Parcel;I)Z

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
    new-instance v0, Liw/ib;

    .line 51
    .line 52
    invoke-direct {v0, v2, v3}, Liw/ib;-><init>(IZ)V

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
    const/4 v3, 0x0

    .line 62
    :goto_1
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 63
    .line 64
    .line 65
    move-result v4

    .line 66
    if-ge v4, v0, :cond_5

    .line 67
    .line 68
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 69
    .line 70
    .line 71
    move-result v4

    .line 72
    int-to-char v5, v4

    .line 73
    const/4 v6, 0x1

    .line 74
    if-eq v5, v6, :cond_4

    .line 75
    .line 76
    const/4 v6, 0x2

    .line 77
    if-eq v5, v6, :cond_3

    .line 78
    .line 79
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 80
    .line 81
    .line 82
    goto :goto_1

    .line 83
    :cond_3
    invoke-static {v1, v4}, Liw/z0;->l(Landroid/os/Parcel;I)Ljava/util/ArrayList;

    .line 84
    .line 85
    .line 86
    move-result-object v2

    .line 87
    goto :goto_1

    .line 88
    :cond_4
    invoke-static {v1, v4}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 89
    .line 90
    .line 91
    move-result v3

    .line 92
    goto :goto_1

    .line 93
    :cond_5
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 94
    .line 95
    .line 96
    new-instance v0, Liw/eb;

    .line 97
    .line 98
    invoke-direct {v0, v3, v2}, Liw/eb;-><init>(ZLjava/util/ArrayList;)V

    .line 99
    .line 100
    .line 101
    return-object v0

    .line 102
    :pswitch_1
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 103
    .line 104
    .line 105
    move-result v0

    .line 106
    const/4 v2, 0x0

    .line 107
    const/4 v3, 0x0

    .line 108
    move v5, v2

    .line 109
    move v7, v5

    .line 110
    move v10, v7

    .line 111
    move-object v6, v3

    .line 112
    move-object v8, v6

    .line 113
    move-object v9, v8

    .line 114
    :goto_2
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 115
    .line 116
    .line 117
    move-result v2

    .line 118
    if-ge v2, v0, :cond_6

    .line 119
    .line 120
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 121
    .line 122
    .line 123
    move-result v2

    .line 124
    int-to-char v3, v2

    .line 125
    packed-switch v3, :pswitch_data_1

    .line 126
    .line 127
    .line 128
    invoke-static {v1, v2}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 129
    .line 130
    .line 131
    goto :goto_2

    .line 132
    :pswitch_2
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 133
    .line 134
    .line 135
    move-result v10

    .line 136
    goto :goto_2

    .line 137
    :pswitch_3
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object v9

    .line 141
    goto :goto_2

    .line 142
    :pswitch_4
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object v8

    .line 146
    goto :goto_2

    .line 147
    :pswitch_5
    invoke-static {v1, v2}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 148
    .line 149
    .line 150
    move-result v7

    .line 151
    goto :goto_2

    .line 152
    :pswitch_6
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object v6

    .line 156
    goto :goto_2

    .line 157
    :pswitch_7
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 158
    .line 159
    .line 160
    move-result v5

    .line 161
    goto :goto_2

    .line 162
    :cond_6
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 163
    .line 164
    .line 165
    new-instance v4, Lcom/google/android/gms/wearable/Term;

    .line 166
    .line 167
    invoke-direct/range {v4 .. v10}, Lcom/google/android/gms/wearable/Term;-><init>(ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;I)V

    .line 168
    .line 169
    .line 170
    return-object v4

    .line 171
    :pswitch_8
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 172
    .line 173
    .line 174
    move-result v0

    .line 175
    const/4 v2, 0x0

    .line 176
    const/4 v3, 0x0

    .line 177
    move v4, v3

    .line 178
    move-object v3, v2

    .line 179
    :goto_3
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 180
    .line 181
    .line 182
    move-result v5

    .line 183
    if-ge v5, v0, :cond_a

    .line 184
    .line 185
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 186
    .line 187
    .line 188
    move-result v5

    .line 189
    int-to-char v6, v5

    .line 190
    const/4 v7, 0x1

    .line 191
    if-eq v6, v7, :cond_9

    .line 192
    .line 193
    const/4 v7, 0x2

    .line 194
    if-eq v6, v7, :cond_8

    .line 195
    .line 196
    const/4 v7, 0x3

    .line 197
    if-eq v6, v7, :cond_7

    .line 198
    .line 199
    invoke-static {v1, v5}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 200
    .line 201
    .line 202
    goto :goto_3

    .line 203
    :cond_7
    sget-object v3, Liw/sa;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 204
    .line 205
    invoke-static {v1, v5, v3}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 206
    .line 207
    .line 208
    move-result-object v3

    .line 209
    check-cast v3, Liw/sa;

    .line 210
    .line 211
    goto :goto_3

    .line 212
    :cond_8
    sget-object v2, Liw/wa;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 213
    .line 214
    invoke-static {v1, v5, v2}, Liw/z0;->n(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 215
    .line 216
    .line 217
    move-result-object v2

    .line 218
    goto :goto_3

    .line 219
    :cond_9
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 220
    .line 221
    .line 222
    move-result v4

    .line 223
    goto :goto_3

    .line 224
    :cond_a
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 225
    .line 226
    .line 227
    new-instance v0, Liw/bb;

    .line 228
    .line 229
    invoke-direct {v0, v4, v2, v3}, Liw/bb;-><init>(ILjava/util/ArrayList;Liw/sa;)V

    .line 230
    .line 231
    .line 232
    return-object v0

    .line 233
    :pswitch_9
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 234
    .line 235
    .line 236
    move-result v0

    .line 237
    const-wide/16 v2, 0x0

    .line 238
    .line 239
    const/4 v4, 0x0

    .line 240
    move-wide v9, v2

    .line 241
    move-object v6, v4

    .line 242
    move-object v7, v6

    .line 243
    move-object v8, v7

    .line 244
    :goto_4
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 245
    .line 246
    .line 247
    move-result v2

    .line 248
    if-ge v2, v0, :cond_f

    .line 249
    .line 250
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 251
    .line 252
    .line 253
    move-result v2

    .line 254
    int-to-char v3, v2

    .line 255
    const/4 v4, 0x2

    .line 256
    if-eq v3, v4, :cond_e

    .line 257
    .line 258
    const/4 v4, 0x4

    .line 259
    if-eq v3, v4, :cond_d

    .line 260
    .line 261
    const/4 v4, 0x5

    .line 262
    if-eq v3, v4, :cond_c

    .line 263
    .line 264
    const/4 v4, 0x6

    .line 265
    if-eq v3, v4, :cond_b

    .line 266
    .line 267
    invoke-static {v1, v2}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 268
    .line 269
    .line 270
    goto :goto_4

    .line 271
    :cond_b
    invoke-static {v1, v2}, Liw/z0;->w(Landroid/os/Parcel;I)J

    .line 272
    .line 273
    .line 274
    move-result-wide v2

    .line 275
    move-wide v9, v2

    .line 276
    goto :goto_4

    .line 277
    :cond_c
    invoke-static {v1, v2}, Liw/z0;->i(Landroid/os/Parcel;I)[B

    .line 278
    .line 279
    .line 280
    move-result-object v2

    .line 281
    move-object v8, v2

    .line 282
    goto :goto_4

    .line 283
    :cond_d
    invoke-static {v1, v2}, Liw/z0;->h(Landroid/os/Parcel;I)Landroid/os/Bundle;

    .line 284
    .line 285
    .line 286
    move-result-object v2

    .line 287
    move-object v7, v2

    .line 288
    goto :goto_4

    .line 289
    :cond_e
    sget-object v3, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 290
    .line 291
    invoke-static {v1, v2, v3}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 292
    .line 293
    .line 294
    move-result-object v2

    .line 295
    check-cast v2, Landroid/net/Uri;

    .line 296
    .line 297
    move-object v6, v2

    .line 298
    goto :goto_4

    .line 299
    :cond_f
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 300
    .line 301
    .line 302
    new-instance v5, Liw/r1;

    .line 303
    .line 304
    invoke-direct/range {v5 .. v10}, Liw/r1;-><init>(Landroid/net/Uri;Landroid/os/Bundle;[BJ)V

    .line 305
    .line 306
    .line 307
    return-object v5

    .line 308
    :pswitch_a
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 309
    .line 310
    .line 311
    move-result v0

    .line 312
    const/4 v2, 0x0

    .line 313
    :goto_5
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 314
    .line 315
    .line 316
    move-result v3

    .line 317
    if-ge v3, v0, :cond_11

    .line 318
    .line 319
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 320
    .line 321
    .line 322
    move-result v3

    .line 323
    int-to-char v4, v3

    .line 324
    const/4 v5, 0x1

    .line 325
    if-eq v4, v5, :cond_10

    .line 326
    .line 327
    invoke-static {v1, v3}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 328
    .line 329
    .line 330
    goto :goto_5

    .line 331
    :cond_10
    invoke-static {v1, v3}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 332
    .line 333
    .line 334
    move-result v2

    .line 335
    goto :goto_5

    .line 336
    :cond_11
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 337
    .line 338
    .line 339
    new-instance v0, Liw/k;

    .line 340
    .line 341
    invoke-direct {v0, v2}, Liw/k;-><init>(I)V

    .line 342
    .line 343
    .line 344
    return-object v0

    .line 345
    :pswitch_b
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 346
    .line 347
    .line 348
    move-result v0

    .line 349
    const/4 v2, 0x0

    .line 350
    move-object v4, v2

    .line 351
    move-object v5, v4

    .line 352
    move-object v6, v5

    .line 353
    move-object v7, v6

    .line 354
    move-object v8, v7

    .line 355
    move-object v9, v8

    .line 356
    move-object v10, v9

    .line 357
    :goto_6
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 358
    .line 359
    .line 360
    move-result v3

    .line 361
    if-ge v3, v0, :cond_13

    .line 362
    .line 363
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 364
    .line 365
    .line 366
    move-result v3

    .line 367
    int-to-char v11, v3

    .line 368
    packed-switch v11, :pswitch_data_2

    .line 369
    .line 370
    .line 371
    invoke-static {v1, v3}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 372
    .line 373
    .line 374
    goto :goto_6

    .line 375
    :pswitch_c
    sget-object v10, Liw/eb;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 376
    .line 377
    invoke-static {v1, v3, v10}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 378
    .line 379
    .line 380
    move-result-object v3

    .line 381
    move-object v10, v3

    .line 382
    check-cast v10, Liw/eb;

    .line 383
    .line 384
    goto :goto_6

    .line 385
    :pswitch_d
    invoke-static {v1, v3}, Liw/z0;->x(Landroid/os/Parcel;I)I

    .line 386
    .line 387
    .line 388
    move-result v3

    .line 389
    if-nez v3, :cond_12

    .line 390
    .line 391
    move-object v9, v2

    .line 392
    goto :goto_6

    .line 393
    :cond_12
    const/4 v9, 0x4

    .line 394
    invoke-static {v1, v3, v9}, Liw/z0;->W(Landroid/os/Parcel;II)V

    .line 395
    .line 396
    .line 397
    invoke-virtual {v1}, Landroid/os/Parcel;->readFloat()F

    .line 398
    .line 399
    .line 400
    move-result v3

    .line 401
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 402
    .line 403
    .line 404
    move-result-object v3

    .line 405
    move-object v9, v3

    .line 406
    goto :goto_6

    .line 407
    :pswitch_e
    invoke-static {v1, v3}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 408
    .line 409
    .line 410
    move-result-object v8

    .line 411
    goto :goto_6

    .line 412
    :pswitch_f
    invoke-static {v1, v3}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 413
    .line 414
    .line 415
    move-result-object v7

    .line 416
    goto :goto_6

    .line 417
    :pswitch_10
    sget-object v6, Liw/sa;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 418
    .line 419
    invoke-static {v1, v3, v6}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 420
    .line 421
    .line 422
    move-result-object v3

    .line 423
    move-object v6, v3

    .line 424
    check-cast v6, Liw/sa;

    .line 425
    .line 426
    goto :goto_6

    .line 427
    :pswitch_11
    invoke-static {v1, v3}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 428
    .line 429
    .line 430
    move-result-object v5

    .line 431
    goto :goto_6

    .line 432
    :pswitch_12
    invoke-static {v1, v3}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 433
    .line 434
    .line 435
    move-result-object v4

    .line 436
    goto :goto_6

    .line 437
    :cond_13
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 438
    .line 439
    .line 440
    new-instance v3, Liw/wa;

    .line 441
    .line 442
    invoke-direct/range {v3 .. v10}, Liw/wa;-><init>(Ljava/lang/String;Ljava/lang/String;Liw/sa;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;Liw/eb;)V

    .line 443
    .line 444
    .line 445
    return-object v3

    .line 446
    :pswitch_13
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 447
    .line 448
    .line 449
    move-result v0

    .line 450
    const/4 v2, 0x0

    .line 451
    move v3, v2

    .line 452
    move v4, v3

    .line 453
    :goto_7
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 454
    .line 455
    .line 456
    move-result v5

    .line 457
    if-ge v5, v0, :cond_17

    .line 458
    .line 459
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 460
    .line 461
    .line 462
    move-result v5

    .line 463
    int-to-char v6, v5

    .line 464
    const/4 v7, 0x1

    .line 465
    if-eq v6, v7, :cond_16

    .line 466
    .line 467
    const/4 v7, 0x2

    .line 468
    if-eq v6, v7, :cond_15

    .line 469
    .line 470
    const/4 v7, 0x3

    .line 471
    if-eq v6, v7, :cond_14

    .line 472
    .line 473
    invoke-static {v1, v5}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 474
    .line 475
    .line 476
    goto :goto_7

    .line 477
    :cond_14
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 478
    .line 479
    .line 480
    move-result v4

    .line 481
    goto :goto_7

    .line 482
    :cond_15
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 483
    .line 484
    .line 485
    move-result v3

    .line 486
    goto :goto_7

    .line 487
    :cond_16
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 488
    .line 489
    .line 490
    move-result v2

    .line 491
    goto :goto_7

    .line 492
    :cond_17
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 493
    .line 494
    .line 495
    new-instance v0, Liw/j;

    .line 496
    .line 497
    invoke-direct {v0, v2, v3, v4}, Liw/j;-><init>(III)V

    .line 498
    .line 499
    .line 500
    return-object v0

    .line 501
    :pswitch_14
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 502
    .line 503
    .line 504
    move-result v0

    .line 505
    const/4 v2, 0x0

    .line 506
    const/4 v3, 0x0

    .line 507
    move-object v6, v2

    .line 508
    move-object v7, v6

    .line 509
    move-object v8, v7

    .line 510
    move-object v9, v8

    .line 511
    move-object v10, v9

    .line 512
    move-object v11, v10

    .line 513
    move-object/from16 v16, v11

    .line 514
    .line 515
    move v5, v3

    .line 516
    move v12, v5

    .line 517
    move v13, v12

    .line 518
    move v14, v13

    .line 519
    move v15, v14

    .line 520
    :goto_8
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 521
    .line 522
    .line 523
    move-result v2

    .line 524
    if-ge v2, v0, :cond_18

    .line 525
    .line 526
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 527
    .line 528
    .line 529
    move-result v2

    .line 530
    int-to-char v3, v2

    .line 531
    packed-switch v3, :pswitch_data_3

    .line 532
    .line 533
    .line 534
    invoke-static {v1, v2}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 535
    .line 536
    .line 537
    goto :goto_8

    .line 538
    :pswitch_15
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 539
    .line 540
    .line 541
    move-result-object v16

    .line 542
    goto :goto_8

    .line 543
    :pswitch_16
    invoke-static {v1, v2}, Liw/z0;->t(Landroid/os/Parcel;I)B

    .line 544
    .line 545
    .line 546
    move-result v15

    .line 547
    goto :goto_8

    .line 548
    :pswitch_17
    invoke-static {v1, v2}, Liw/z0;->t(Landroid/os/Parcel;I)B

    .line 549
    .line 550
    .line 551
    move-result v14

    .line 552
    goto :goto_8

    .line 553
    :pswitch_18
    invoke-static {v1, v2}, Liw/z0;->t(Landroid/os/Parcel;I)B

    .line 554
    .line 555
    .line 556
    move-result v13

    .line 557
    goto :goto_8

    .line 558
    :pswitch_19
    invoke-static {v1, v2}, Liw/z0;->t(Landroid/os/Parcel;I)B

    .line 559
    .line 560
    .line 561
    move-result v12

    .line 562
    goto :goto_8

    .line 563
    :pswitch_1a
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 564
    .line 565
    .line 566
    move-result-object v11

    .line 567
    goto :goto_8

    .line 568
    :pswitch_1b
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 569
    .line 570
    .line 571
    move-result-object v10

    .line 572
    goto :goto_8

    .line 573
    :pswitch_1c
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 574
    .line 575
    .line 576
    move-result-object v9

    .line 577
    goto :goto_8

    .line 578
    :pswitch_1d
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 579
    .line 580
    .line 581
    move-result-object v8

    .line 582
    goto :goto_8

    .line 583
    :pswitch_1e
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 584
    .line 585
    .line 586
    move-result-object v7

    .line 587
    goto :goto_8

    .line 588
    :pswitch_1f
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 589
    .line 590
    .line 591
    move-result-object v6

    .line 592
    goto :goto_8

    .line 593
    :pswitch_20
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 594
    .line 595
    .line 596
    move-result v5

    .line 597
    goto :goto_8

    .line 598
    :cond_18
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 599
    .line 600
    .line 601
    new-instance v4, Liw/ua;

    .line 602
    .line 603
    invoke-direct/range {v4 .. v16}, Liw/ua;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;BBBBLjava/lang/String;)V

    .line 604
    .line 605
    .line 606
    return-object v4

    .line 607
    :pswitch_21
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 608
    .line 609
    .line 610
    move-result v0

    .line 611
    const/4 v2, 0x0

    .line 612
    move v3, v2

    .line 613
    :goto_9
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 614
    .line 615
    .line 616
    move-result v4

    .line 617
    if-ge v4, v0, :cond_1b

    .line 618
    .line 619
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 620
    .line 621
    .line 622
    move-result v4

    .line 623
    int-to-char v5, v4

    .line 624
    const/4 v6, 0x1

    .line 625
    if-eq v5, v6, :cond_1a

    .line 626
    .line 627
    const/4 v6, 0x2

    .line 628
    if-eq v5, v6, :cond_19

    .line 629
    .line 630
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 631
    .line 632
    .line 633
    goto :goto_9

    .line 634
    :cond_19
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 635
    .line 636
    .line 637
    move-result v3

    .line 638
    goto :goto_9

    .line 639
    :cond_1a
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 640
    .line 641
    .line 642
    move-result v2

    .line 643
    goto :goto_9

    .line 644
    :cond_1b
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 645
    .line 646
    .line 647
    new-instance v0, Liw/i;

    .line 648
    .line 649
    invoke-direct {v0, v2, v3}, Liw/i;-><init>(II)V

    .line 650
    .line 651
    .line 652
    return-object v0

    .line 653
    :pswitch_22
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 654
    .line 655
    .line 656
    move-result v0

    .line 657
    new-instance v2, Landroid/os/Bundle;

    .line 658
    .line 659
    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 660
    .line 661
    .line 662
    sget-object v3, Liw/n0;->o:[Lcom/google/android/gms/common/api/Scope;

    .line 663
    .line 664
    const/4 v4, 0x0

    .line 665
    const/4 v5, 0x0

    .line 666
    sget-object v6, Liw/n0;->p:[Liw/l0;

    .line 667
    .line 668
    move-object v14, v2

    .line 669
    move-object v13, v3

    .line 670
    move-object v11, v4

    .line 671
    move-object v12, v11

    .line 672
    move-object v15, v12

    .line 673
    move-object/from16 v21, v15

    .line 674
    .line 675
    move v8, v5

    .line 676
    move v9, v8

    .line 677
    move v10, v9

    .line 678
    move/from16 v18, v10

    .line 679
    .line 680
    move/from16 v19, v18

    .line 681
    .line 682
    move/from16 v20, v19

    .line 683
    .line 684
    move-object/from16 v16, v6

    .line 685
    .line 686
    move-object/from16 v17, v16

    .line 687
    .line 688
    :goto_a
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 689
    .line 690
    .line 691
    move-result v2

    .line 692
    if-ge v2, v0, :cond_1c

    .line 693
    .line 694
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 695
    .line 696
    .line 697
    move-result v2

    .line 698
    int-to-char v3, v2

    .line 699
    packed-switch v3, :pswitch_data_4

    .line 700
    .line 701
    .line 702
    :pswitch_23
    invoke-static {v1, v2}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 703
    .line 704
    .line 705
    goto :goto_a

    .line 706
    :pswitch_24
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 707
    .line 708
    .line 709
    move-result-object v21

    .line 710
    goto :goto_a

    .line 711
    :pswitch_25
    invoke-static {v1, v2}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 712
    .line 713
    .line 714
    move-result v20

    .line 715
    goto :goto_a

    .line 716
    :pswitch_26
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 717
    .line 718
    .line 719
    move-result v19

    .line 720
    goto :goto_a

    .line 721
    :pswitch_27
    invoke-static {v1, v2}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 722
    .line 723
    .line 724
    move-result v18

    .line 725
    goto :goto_a

    .line 726
    :pswitch_28
    sget-object v3, Liw/l0;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 727
    .line 728
    invoke-static {v1, v2, v3}, Liw/z0;->m(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    .line 729
    .line 730
    .line 731
    move-result-object v2

    .line 732
    move-object/from16 v17, v2

    .line 733
    .line 734
    check-cast v17, [Liw/l0;

    .line 735
    .line 736
    goto :goto_a

    .line 737
    :pswitch_29
    sget-object v3, Liw/l0;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 738
    .line 739
    invoke-static {v1, v2, v3}, Liw/z0;->m(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    .line 740
    .line 741
    .line 742
    move-result-object v2

    .line 743
    move-object/from16 v16, v2

    .line 744
    .line 745
    check-cast v16, [Liw/l0;

    .line 746
    .line 747
    goto :goto_a

    .line 748
    :pswitch_2a
    sget-object v3, Landroid/accounts/Account;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 749
    .line 750
    invoke-static {v1, v2, v3}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 751
    .line 752
    .line 753
    move-result-object v2

    .line 754
    move-object v15, v2

    .line 755
    check-cast v15, Landroid/accounts/Account;

    .line 756
    .line 757
    goto :goto_a

    .line 758
    :pswitch_2b
    invoke-static {v1, v2}, Liw/z0;->h(Landroid/os/Parcel;I)Landroid/os/Bundle;

    .line 759
    .line 760
    .line 761
    move-result-object v14

    .line 762
    goto :goto_a

    .line 763
    :pswitch_2c
    sget-object v3, Lcom/google/android/gms/common/api/Scope;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 764
    .line 765
    invoke-static {v1, v2, v3}, Liw/z0;->m(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    .line 766
    .line 767
    .line 768
    move-result-object v2

    .line 769
    move-object v13, v2

    .line 770
    check-cast v13, [Lcom/google/android/gms/common/api/Scope;

    .line 771
    .line 772
    goto :goto_a

    .line 773
    :pswitch_2d
    invoke-static {v1, v2}, Liw/z0;->u(Landroid/os/Parcel;I)Landroid/os/IBinder;

    .line 774
    .line 775
    .line 776
    move-result-object v12

    .line 777
    goto :goto_a

    .line 778
    :pswitch_2e
    invoke-static {v1, v2}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 779
    .line 780
    .line 781
    move-result-object v11

    .line 782
    goto :goto_a

    .line 783
    :pswitch_2f
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 784
    .line 785
    .line 786
    move-result v10

    .line 787
    goto :goto_a

    .line 788
    :pswitch_30
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 789
    .line 790
    .line 791
    move-result v9

    .line 792
    goto :goto_a

    .line 793
    :pswitch_31
    invoke-static {v1, v2}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 794
    .line 795
    .line 796
    move-result v8

    .line 797
    goto :goto_a

    .line 798
    :cond_1c
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 799
    .line 800
    .line 801
    new-instance v7, Liw/n0;

    .line 802
    .line 803
    invoke-direct/range {v7 .. v21}, Liw/n0;-><init>(IIILjava/lang/String;Landroid/os/IBinder;[Lcom/google/android/gms/common/api/Scope;Landroid/os/Bundle;Landroid/accounts/Account;[Liw/l0;[Liw/l0;ZIZLjava/lang/String;)V

    .line 804
    .line 805
    .line 806
    return-object v7

    .line 807
    :pswitch_32
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 808
    .line 809
    .line 810
    move-result v0

    .line 811
    const/4 v2, 0x0

    .line 812
    const/4 v3, 0x0

    .line 813
    move-object v5, v2

    .line 814
    move-object v8, v5

    .line 815
    move-object v10, v8

    .line 816
    move v6, v3

    .line 817
    move v7, v6

    .line 818
    move v9, v7

    .line 819
    :goto_b
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 820
    .line 821
    .line 822
    move-result v3

    .line 823
    if-ge v3, v0, :cond_1f

    .line 824
    .line 825
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 826
    .line 827
    .line 828
    move-result v3

    .line 829
    int-to-char v4, v3

    .line 830
    packed-switch v4, :pswitch_data_5

    .line 831
    .line 832
    .line 833
    invoke-static {v1, v3}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 834
    .line 835
    .line 836
    goto :goto_b

    .line 837
    :pswitch_33
    invoke-static {v1, v3}, Liw/z0;->x(Landroid/os/Parcel;I)I

    .line 838
    .line 839
    .line 840
    move-result v3

    .line 841
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 842
    .line 843
    .line 844
    move-result v4

    .line 845
    if-nez v3, :cond_1d

    .line 846
    .line 847
    move-object v10, v2

    .line 848
    goto :goto_b

    .line 849
    :cond_1d
    invoke-virtual {v1}, Landroid/os/Parcel;->createIntArray()[I

    .line 850
    .line 851
    .line 852
    move-result-object v10

    .line 853
    add-int/2addr v4, v3

    .line 854
    invoke-virtual {v1, v4}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 855
    .line 856
    .line 857
    goto :goto_b

    .line 858
    :pswitch_34
    invoke-static {v1, v3}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 859
    .line 860
    .line 861
    move-result v9

    .line 862
    goto :goto_b

    .line 863
    :pswitch_35
    invoke-static {v1, v3}, Liw/z0;->x(Landroid/os/Parcel;I)I

    .line 864
    .line 865
    .line 866
    move-result v3

    .line 867
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 868
    .line 869
    .line 870
    move-result v4

    .line 871
    if-nez v3, :cond_1e

    .line 872
    .line 873
    move-object v8, v2

    .line 874
    goto :goto_b

    .line 875
    :cond_1e
    invoke-virtual {v1}, Landroid/os/Parcel;->createIntArray()[I

    .line 876
    .line 877
    .line 878
    move-result-object v8

    .line 879
    add-int/2addr v4, v3

    .line 880
    invoke-virtual {v1, v4}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 881
    .line 882
    .line 883
    goto :goto_b

    .line 884
    :pswitch_36
    invoke-static {v1, v3}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 885
    .line 886
    .line 887
    move-result v7

    .line 888
    goto :goto_b

    .line 889
    :pswitch_37
    invoke-static {v1, v3}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 890
    .line 891
    .line 892
    move-result v6

    .line 893
    goto :goto_b

    .line 894
    :pswitch_38
    sget-object v4, Liw/v1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 895
    .line 896
    invoke-static {v1, v3, v4}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 897
    .line 898
    .line 899
    move-result-object v3

    .line 900
    move-object v5, v3

    .line 901
    check-cast v5, Liw/v1;

    .line 902
    .line 903
    goto :goto_b

    .line 904
    :cond_1f
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 905
    .line 906
    .line 907
    new-instance v4, Liw/z;

    .line 908
    .line 909
    invoke-direct/range {v4 .. v10}, Liw/z;-><init>(Liw/v1;ZZ[II[I)V

    .line 910
    .line 911
    .line 912
    return-object v4

    .line 913
    :pswitch_39
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 914
    .line 915
    .line 916
    move-result v0

    .line 917
    const/4 v2, 0x0

    .line 918
    const/4 v3, 0x0

    .line 919
    :goto_c
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 920
    .line 921
    .line 922
    move-result v4

    .line 923
    if-ge v4, v0, :cond_22

    .line 924
    .line 925
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 926
    .line 927
    .line 928
    move-result v4

    .line 929
    int-to-char v5, v4

    .line 930
    const/4 v6, 0x1

    .line 931
    if-eq v5, v6, :cond_21

    .line 932
    .line 933
    const/4 v6, 0x2

    .line 934
    if-eq v5, v6, :cond_20

    .line 935
    .line 936
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 937
    .line 938
    .line 939
    goto :goto_c

    .line 940
    :cond_20
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 941
    .line 942
    .line 943
    move-result v2

    .line 944
    goto :goto_c

    .line 945
    :cond_21
    sget-object v3, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 946
    .line 947
    invoke-static {v1, v4, v3}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 948
    .line 949
    .line 950
    move-result-object v3

    .line 951
    check-cast v3, Landroid/net/Uri;

    .line 952
    .line 953
    goto :goto_c

    .line 954
    :cond_22
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 955
    .line 956
    .line 957
    new-instance v0, Liw/na;

    .line 958
    .line 959
    invoke-direct {v0, v3, v2}, Liw/na;-><init>(Landroid/net/Uri;I)V

    .line 960
    .line 961
    .line 962
    return-object v0

    .line 963
    :pswitch_3a
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 964
    .line 965
    .line 966
    move-result v0

    .line 967
    const/4 v2, 0x0

    .line 968
    const/4 v3, 0x0

    .line 969
    move v4, v3

    .line 970
    :goto_d
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 971
    .line 972
    .line 973
    move-result v5

    .line 974
    if-ge v5, v0, :cond_26

    .line 975
    .line 976
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 977
    .line 978
    .line 979
    move-result v5

    .line 980
    int-to-char v6, v5

    .line 981
    const/4 v7, 0x2

    .line 982
    if-eq v6, v7, :cond_25

    .line 983
    .line 984
    const/4 v7, 0x3

    .line 985
    if-eq v6, v7, :cond_24

    .line 986
    .line 987
    const/4 v7, 0x4

    .line 988
    if-eq v6, v7, :cond_23

    .line 989
    .line 990
    invoke-static {v1, v5}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 991
    .line 992
    .line 993
    goto :goto_d

    .line 994
    :cond_23
    invoke-static {v1, v5}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 995
    .line 996
    .line 997
    move-result-object v2

    .line 998
    goto :goto_d

    .line 999
    :cond_24
    invoke-static {v1, v5}, Liw/z0;->t(Landroid/os/Parcel;I)B

    .line 1000
    .line 1001
    .line 1002
    move-result v4

    .line 1003
    goto :goto_d

    .line 1004
    :cond_25
    invoke-static {v1, v5}, Liw/z0;->t(Landroid/os/Parcel;I)B

    .line 1005
    .line 1006
    .line 1007
    move-result v3

    .line 1008
    goto :goto_d

    .line 1009
    :cond_26
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1010
    .line 1011
    .line 1012
    new-instance v0, Liw/ha;

    .line 1013
    .line 1014
    invoke-direct {v0, v3, v4, v2}, Liw/ha;-><init>(BBLjava/lang/String;)V

    .line 1015
    .line 1016
    .line 1017
    return-object v0

    .line 1018
    :pswitch_3b
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1019
    .line 1020
    .line 1021
    move-result v0

    .line 1022
    const/4 v2, 0x0

    .line 1023
    const/4 v3, 0x0

    .line 1024
    move-object v4, v2

    .line 1025
    move v5, v3

    .line 1026
    move-object v3, v4

    .line 1027
    :goto_e
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1028
    .line 1029
    .line 1030
    move-result v6

    .line 1031
    if-ge v6, v0, :cond_2b

    .line 1032
    .line 1033
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1034
    .line 1035
    .line 1036
    move-result v6

    .line 1037
    int-to-char v7, v6

    .line 1038
    const/4 v8, 0x1

    .line 1039
    if-eq v7, v8, :cond_2a

    .line 1040
    .line 1041
    const/4 v8, 0x2

    .line 1042
    if-eq v7, v8, :cond_29

    .line 1043
    .line 1044
    const/4 v8, 0x3

    .line 1045
    if-eq v7, v8, :cond_28

    .line 1046
    .line 1047
    const/4 v8, 0x4

    .line 1048
    if-eq v7, v8, :cond_27

    .line 1049
    .line 1050
    invoke-static {v1, v6}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1051
    .line 1052
    .line 1053
    goto :goto_e

    .line 1054
    :cond_27
    sget-object v4, Liw/z;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1055
    .line 1056
    invoke-static {v1, v6, v4}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1057
    .line 1058
    .line 1059
    move-result-object v4

    .line 1060
    check-cast v4, Liw/z;

    .line 1061
    .line 1062
    goto :goto_e

    .line 1063
    :cond_28
    invoke-static {v1, v6}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1064
    .line 1065
    .line 1066
    move-result v5

    .line 1067
    goto :goto_e

    .line 1068
    :cond_29
    sget-object v3, Liw/l0;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1069
    .line 1070
    invoke-static {v1, v6, v3}, Liw/z0;->m(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    .line 1071
    .line 1072
    .line 1073
    move-result-object v3

    .line 1074
    check-cast v3, [Liw/l0;

    .line 1075
    .line 1076
    goto :goto_e

    .line 1077
    :cond_2a
    invoke-static {v1, v6}, Liw/z0;->h(Landroid/os/Parcel;I)Landroid/os/Bundle;

    .line 1078
    .line 1079
    .line 1080
    move-result-object v2

    .line 1081
    goto :goto_e

    .line 1082
    :cond_2b
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1083
    .line 1084
    .line 1085
    new-instance v0, Liw/fa;

    .line 1086
    .line 1087
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1088
    .line 1089
    .line 1090
    iput-object v2, v0, Liw/fa;->a:Landroid/os/Bundle;

    .line 1091
    .line 1092
    iput-object v3, v0, Liw/fa;->b:[Liw/l0;

    .line 1093
    .line 1094
    iput v5, v0, Liw/fa;->c:I

    .line 1095
    .line 1096
    iput-object v4, v0, Liw/fa;->d:Liw/z;

    .line 1097
    .line 1098
    return-object v0

    .line 1099
    :pswitch_3c
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1100
    .line 1101
    .line 1102
    move-result v0

    .line 1103
    const/4 v2, 0x0

    .line 1104
    const-wide/16 v3, 0x0

    .line 1105
    .line 1106
    const/4 v5, 0x0

    .line 1107
    :goto_f
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1108
    .line 1109
    .line 1110
    move-result v6

    .line 1111
    if-ge v6, v0, :cond_2f

    .line 1112
    .line 1113
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1114
    .line 1115
    .line 1116
    move-result v6

    .line 1117
    int-to-char v7, v6

    .line 1118
    const/4 v8, 0x2

    .line 1119
    if-eq v7, v8, :cond_2e

    .line 1120
    .line 1121
    const/4 v8, 0x3

    .line 1122
    if-eq v7, v8, :cond_2d

    .line 1123
    .line 1124
    const/4 v8, 0x4

    .line 1125
    if-eq v7, v8, :cond_2c

    .line 1126
    .line 1127
    invoke-static {v1, v6}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1128
    .line 1129
    .line 1130
    goto :goto_f

    .line 1131
    :cond_2c
    sget-object v2, Liw/w9;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1132
    .line 1133
    invoke-static {v1, v6, v2}, Liw/z0;->n(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 1134
    .line 1135
    .line 1136
    move-result-object v2

    .line 1137
    goto :goto_f

    .line 1138
    :cond_2d
    invoke-static {v1, v6}, Liw/z0;->w(Landroid/os/Parcel;I)J

    .line 1139
    .line 1140
    .line 1141
    move-result-wide v3

    .line 1142
    goto :goto_f

    .line 1143
    :cond_2e
    invoke-static {v1, v6}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1144
    .line 1145
    .line 1146
    move-result v5

    .line 1147
    goto :goto_f

    .line 1148
    :cond_2f
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1149
    .line 1150
    .line 1151
    new-instance v0, Liw/ea;

    .line 1152
    .line 1153
    invoke-direct {v0, v5, v3, v4, v2}, Liw/ea;-><init>(IJLjava/util/ArrayList;)V

    .line 1154
    .line 1155
    .line 1156
    return-object v0

    .line 1157
    :pswitch_3d
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1158
    .line 1159
    .line 1160
    move-result v0

    .line 1161
    const/4 v2, 0x0

    .line 1162
    move-object v3, v2

    .line 1163
    move-object v4, v3

    .line 1164
    :goto_10
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1165
    .line 1166
    .line 1167
    move-result v5

    .line 1168
    if-ge v5, v0, :cond_33

    .line 1169
    .line 1170
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1171
    .line 1172
    .line 1173
    move-result v5

    .line 1174
    int-to-char v6, v5

    .line 1175
    const/4 v7, 0x1

    .line 1176
    if-eq v6, v7, :cond_32

    .line 1177
    .line 1178
    const/4 v7, 0x2

    .line 1179
    if-eq v6, v7, :cond_31

    .line 1180
    .line 1181
    const/4 v7, 0x3

    .line 1182
    if-eq v6, v7, :cond_30

    .line 1183
    .line 1184
    invoke-static {v1, v5}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1185
    .line 1186
    .line 1187
    goto :goto_10

    .line 1188
    :cond_30
    invoke-static {v1, v5}, Liw/z0;->l(Landroid/os/Parcel;I)Ljava/util/ArrayList;

    .line 1189
    .line 1190
    .line 1191
    move-result-object v4

    .line 1192
    goto :goto_10

    .line 1193
    :cond_31
    invoke-static {v1, v5}, Liw/z0;->l(Landroid/os/Parcel;I)Ljava/util/ArrayList;

    .line 1194
    .line 1195
    .line 1196
    move-result-object v3

    .line 1197
    goto :goto_10

    .line 1198
    :cond_32
    sget-object v2, Liw/na;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1199
    .line 1200
    invoke-static {v1, v5, v2}, Liw/z0;->n(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 1201
    .line 1202
    .line 1203
    move-result-object v2

    .line 1204
    goto :goto_10

    .line 1205
    :cond_33
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1206
    .line 1207
    .line 1208
    new-instance v0, Liw/s9;

    .line 1209
    .line 1210
    invoke-direct {v0, v2, v3, v4}, Liw/s9;-><init>(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 1211
    .line 1212
    .line 1213
    return-object v0

    .line 1214
    :pswitch_3e
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1215
    .line 1216
    .line 1217
    move-result v0

    .line 1218
    const/4 v2, 0x0

    .line 1219
    move v3, v2

    .line 1220
    :goto_11
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1221
    .line 1222
    .line 1223
    move-result v4

    .line 1224
    if-ge v4, v0, :cond_36

    .line 1225
    .line 1226
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1227
    .line 1228
    .line 1229
    move-result v4

    .line 1230
    int-to-char v5, v4

    .line 1231
    const/4 v6, 0x2

    .line 1232
    if-eq v5, v6, :cond_35

    .line 1233
    .line 1234
    const/4 v6, 0x3

    .line 1235
    if-eq v5, v6, :cond_34

    .line 1236
    .line 1237
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1238
    .line 1239
    .line 1240
    goto :goto_11

    .line 1241
    :cond_34
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1242
    .line 1243
    .line 1244
    move-result v3

    .line 1245
    goto :goto_11

    .line 1246
    :cond_35
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1247
    .line 1248
    .line 1249
    move-result v2

    .line 1250
    goto :goto_11

    .line 1251
    :cond_36
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1252
    .line 1253
    .line 1254
    new-instance v0, Liw/da;

    .line 1255
    .line 1256
    invoke-direct {v0, v2, v3}, Liw/da;-><init>(II)V

    .line 1257
    .line 1258
    .line 1259
    return-object v0

    .line 1260
    :pswitch_3f
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1261
    .line 1262
    .line 1263
    move-result v0

    .line 1264
    const/4 v2, 0x0

    .line 1265
    const/4 v3, 0x0

    .line 1266
    move v4, v3

    .line 1267
    :goto_12
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1268
    .line 1269
    .line 1270
    move-result v5

    .line 1271
    if-ge v5, v0, :cond_3a

    .line 1272
    .line 1273
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1274
    .line 1275
    .line 1276
    move-result v5

    .line 1277
    int-to-char v6, v5

    .line 1278
    const/4 v7, 0x1

    .line 1279
    if-eq v6, v7, :cond_39

    .line 1280
    .line 1281
    const/4 v7, 0x2

    .line 1282
    if-eq v6, v7, :cond_38

    .line 1283
    .line 1284
    const/4 v7, 0x3

    .line 1285
    if-eq v6, v7, :cond_37

    .line 1286
    .line 1287
    invoke-static {v1, v5}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1288
    .line 1289
    .line 1290
    goto :goto_12

    .line 1291
    :cond_37
    invoke-static {v1, v5}, Liw/z0;->i(Landroid/os/Parcel;I)[B

    .line 1292
    .line 1293
    .line 1294
    move-result-object v2

    .line 1295
    goto :goto_12

    .line 1296
    :cond_38
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1297
    .line 1298
    .line 1299
    move-result v4

    .line 1300
    goto :goto_12

    .line 1301
    :cond_39
    invoke-static {v1, v5}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1302
    .line 1303
    .line 1304
    move-result v3

    .line 1305
    goto :goto_12

    .line 1306
    :cond_3a
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1307
    .line 1308
    .line 1309
    new-instance v0, Liw/ca;

    .line 1310
    .line 1311
    invoke-direct {v0, v3, v4, v2}, Liw/ca;-><init>(II[B)V

    .line 1312
    .line 1313
    .line 1314
    return-object v0

    .line 1315
    :pswitch_40
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1316
    .line 1317
    .line 1318
    move-result v0

    .line 1319
    const/4 v2, 0x0

    .line 1320
    :goto_13
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1321
    .line 1322
    .line 1323
    move-result v3

    .line 1324
    if-ge v3, v0, :cond_3c

    .line 1325
    .line 1326
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1327
    .line 1328
    .line 1329
    move-result v3

    .line 1330
    int-to-char v4, v3

    .line 1331
    const/4 v5, 0x1

    .line 1332
    if-eq v4, v5, :cond_3b

    .line 1333
    .line 1334
    invoke-static {v1, v3}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1335
    .line 1336
    .line 1337
    goto :goto_13

    .line 1338
    :cond_3b
    invoke-static {v1, v3}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1339
    .line 1340
    .line 1341
    move-result-object v2

    .line 1342
    goto :goto_13

    .line 1343
    :cond_3c
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1344
    .line 1345
    .line 1346
    new-instance v0, Liw/ba;

    .line 1347
    .line 1348
    invoke-direct {v0, v2}, Liw/ba;-><init>(Ljava/lang/String;)V

    .line 1349
    .line 1350
    .line 1351
    return-object v0

    .line 1352
    :pswitch_41
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1353
    .line 1354
    .line 1355
    move-result v0

    .line 1356
    const/4 v2, 0x0

    .line 1357
    :goto_14
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1358
    .line 1359
    .line 1360
    move-result v3

    .line 1361
    if-ge v3, v0, :cond_3e

    .line 1362
    .line 1363
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1364
    .line 1365
    .line 1366
    move-result v3

    .line 1367
    int-to-char v4, v3

    .line 1368
    const/4 v5, 0x2

    .line 1369
    if-eq v4, v5, :cond_3d

    .line 1370
    .line 1371
    invoke-static {v1, v3}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1372
    .line 1373
    .line 1374
    goto :goto_14

    .line 1375
    :cond_3d
    invoke-static {v1, v3}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1376
    .line 1377
    .line 1378
    move-result v2

    .line 1379
    goto :goto_14

    .line 1380
    :cond_3e
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1381
    .line 1382
    .line 1383
    new-instance v0, Liw/aa;

    .line 1384
    .line 1385
    invoke-direct {v0, v2}, Liw/aa;-><init>(I)V

    .line 1386
    .line 1387
    .line 1388
    return-object v0

    .line 1389
    :pswitch_42
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1390
    .line 1391
    .line 1392
    move-result v0

    .line 1393
    const/4 v2, 0x0

    .line 1394
    const/4 v3, 0x0

    .line 1395
    :goto_15
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1396
    .line 1397
    .line 1398
    move-result v4

    .line 1399
    if-ge v4, v0, :cond_41

    .line 1400
    .line 1401
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1402
    .line 1403
    .line 1404
    move-result v4

    .line 1405
    int-to-char v5, v4

    .line 1406
    const/4 v6, 0x2

    .line 1407
    if-eq v5, v6, :cond_40

    .line 1408
    .line 1409
    const/4 v6, 0x3

    .line 1410
    if-eq v5, v6, :cond_3f

    .line 1411
    .line 1412
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1413
    .line 1414
    .line 1415
    goto :goto_15

    .line 1416
    :cond_3f
    sget-object v2, Liw/d7;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1417
    .line 1418
    invoke-static {v1, v4, v2}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1419
    .line 1420
    .line 1421
    move-result-object v2

    .line 1422
    check-cast v2, Liw/d7;

    .line 1423
    .line 1424
    goto :goto_15

    .line 1425
    :cond_40
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1426
    .line 1427
    .line 1428
    move-result v3

    .line 1429
    goto :goto_15

    .line 1430
    :cond_41
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1431
    .line 1432
    .line 1433
    new-instance v0, Liw/z9;

    .line 1434
    .line 1435
    invoke-direct {v0, v3, v2}, Liw/z9;-><init>(ILiw/d7;)V

    .line 1436
    .line 1437
    .line 1438
    return-object v0

    .line 1439
    :pswitch_43
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1440
    .line 1441
    .line 1442
    move-result v0

    .line 1443
    const/4 v2, 0x0

    .line 1444
    const/4 v3, 0x0

    .line 1445
    :goto_16
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1446
    .line 1447
    .line 1448
    move-result v4

    .line 1449
    if-ge v4, v0, :cond_44

    .line 1450
    .line 1451
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1452
    .line 1453
    .line 1454
    move-result v4

    .line 1455
    int-to-char v5, v4

    .line 1456
    const/4 v6, 0x2

    .line 1457
    if-eq v5, v6, :cond_43

    .line 1458
    .line 1459
    const/4 v6, 0x3

    .line 1460
    if-eq v5, v6, :cond_42

    .line 1461
    .line 1462
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1463
    .line 1464
    .line 1465
    goto :goto_16

    .line 1466
    :cond_42
    invoke-static {v1, v4}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1467
    .line 1468
    .line 1469
    move-result-object v2

    .line 1470
    goto :goto_16

    .line 1471
    :cond_43
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1472
    .line 1473
    .line 1474
    move-result v3

    .line 1475
    goto :goto_16

    .line 1476
    :cond_44
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1477
    .line 1478
    .line 1479
    new-instance v0, Liw/y9;

    .line 1480
    .line 1481
    invoke-direct {v0, v3, v2}, Liw/y9;-><init>(ILjava/lang/String;)V

    .line 1482
    .line 1483
    .line 1484
    return-object v0

    .line 1485
    :pswitch_44
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1486
    .line 1487
    .line 1488
    move-result v0

    .line 1489
    const/4 v2, 0x0

    .line 1490
    :goto_17
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1491
    .line 1492
    .line 1493
    move-result v3

    .line 1494
    if-ge v3, v0, :cond_46

    .line 1495
    .line 1496
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1497
    .line 1498
    .line 1499
    move-result v3

    .line 1500
    int-to-char v4, v3

    .line 1501
    const/4 v5, 0x1

    .line 1502
    if-eq v4, v5, :cond_45

    .line 1503
    .line 1504
    invoke-static {v1, v3}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1505
    .line 1506
    .line 1507
    goto :goto_17

    .line 1508
    :cond_45
    invoke-static {v1, v3}, Liw/z0;->i(Landroid/os/Parcel;I)[B

    .line 1509
    .line 1510
    .line 1511
    move-result-object v2

    .line 1512
    goto :goto_17

    .line 1513
    :cond_46
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1514
    .line 1515
    .line 1516
    new-instance v0, Liw/x9;

    .line 1517
    .line 1518
    invoke-direct {v0, v2}, Liw/x9;-><init>([B)V

    .line 1519
    .line 1520
    .line 1521
    return-object v0

    .line 1522
    :pswitch_45
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1523
    .line 1524
    .line 1525
    move-result v0

    .line 1526
    const-wide/16 v2, 0x0

    .line 1527
    .line 1528
    const/4 v4, 0x0

    .line 1529
    move-object v5, v4

    .line 1530
    :goto_18
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1531
    .line 1532
    .line 1533
    move-result v6

    .line 1534
    if-ge v6, v0, :cond_4a

    .line 1535
    .line 1536
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1537
    .line 1538
    .line 1539
    move-result v6

    .line 1540
    int-to-char v7, v6

    .line 1541
    const/4 v8, 0x2

    .line 1542
    if-eq v7, v8, :cond_49

    .line 1543
    .line 1544
    const/4 v8, 0x3

    .line 1545
    if-eq v7, v8, :cond_48

    .line 1546
    .line 1547
    const/4 v8, 0x4

    .line 1548
    if-eq v7, v8, :cond_47

    .line 1549
    .line 1550
    invoke-static {v1, v6}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1551
    .line 1552
    .line 1553
    goto :goto_18

    .line 1554
    :cond_47
    invoke-static {v1, v6}, Liw/z0;->w(Landroid/os/Parcel;I)J

    .line 1555
    .line 1556
    .line 1557
    move-result-wide v2

    .line 1558
    goto :goto_18

    .line 1559
    :cond_48
    invoke-static {v1, v6}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1560
    .line 1561
    .line 1562
    move-result-object v5

    .line 1563
    goto :goto_18

    .line 1564
    :cond_49
    invoke-static {v1, v6}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1565
    .line 1566
    .line 1567
    move-result-object v4

    .line 1568
    goto :goto_18

    .line 1569
    :cond_4a
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1570
    .line 1571
    .line 1572
    new-instance v0, Liw/w9;

    .line 1573
    .line 1574
    invoke-direct {v0, v4, v5, v2, v3}, Liw/w9;-><init>(Ljava/lang/String;Ljava/lang/String;J)V

    .line 1575
    .line 1576
    .line 1577
    return-object v0

    .line 1578
    :pswitch_46
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1579
    .line 1580
    .line 1581
    move-result v0

    .line 1582
    const/4 v2, 0x0

    .line 1583
    const/4 v3, 0x0

    .line 1584
    :goto_19
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1585
    .line 1586
    .line 1587
    move-result v4

    .line 1588
    if-ge v4, v0, :cond_4d

    .line 1589
    .line 1590
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1591
    .line 1592
    .line 1593
    move-result v4

    .line 1594
    int-to-char v5, v4

    .line 1595
    const/4 v6, 0x2

    .line 1596
    if-eq v5, v6, :cond_4c

    .line 1597
    .line 1598
    const/4 v6, 0x3

    .line 1599
    if-eq v5, v6, :cond_4b

    .line 1600
    .line 1601
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1602
    .line 1603
    .line 1604
    goto :goto_19

    .line 1605
    :cond_4b
    sget-object v2, Liw/s5;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1606
    .line 1607
    invoke-static {v1, v4, v2}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1608
    .line 1609
    .line 1610
    move-result-object v2

    .line 1611
    check-cast v2, Liw/s5;

    .line 1612
    .line 1613
    goto :goto_19

    .line 1614
    :cond_4c
    invoke-static {v1, v4}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1615
    .line 1616
    .line 1617
    move-result v3

    .line 1618
    goto :goto_19

    .line 1619
    :cond_4d
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1620
    .line 1621
    .line 1622
    new-instance v0, Liw/v9;

    .line 1623
    .line 1624
    invoke-direct {v0, v3, v2}, Liw/v9;-><init>(ILiw/s5;)V

    .line 1625
    .line 1626
    .line 1627
    return-object v0

    .line 1628
    :pswitch_47
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1629
    .line 1630
    .line 1631
    move-result v0

    .line 1632
    const/4 v2, 0x0

    .line 1633
    const/4 v3, 0x0

    .line 1634
    move-object v4, v3

    .line 1635
    move-object v5, v4

    .line 1636
    move v3, v2

    .line 1637
    :goto_1a
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1638
    .line 1639
    .line 1640
    move-result v6

    .line 1641
    if-ge v6, v0, :cond_52

    .line 1642
    .line 1643
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1644
    .line 1645
    .line 1646
    move-result v6

    .line 1647
    int-to-char v7, v6

    .line 1648
    const/4 v8, 0x2

    .line 1649
    if-eq v7, v8, :cond_51

    .line 1650
    .line 1651
    const/4 v8, 0x3

    .line 1652
    if-eq v7, v8, :cond_50

    .line 1653
    .line 1654
    const/4 v8, 0x4

    .line 1655
    if-eq v7, v8, :cond_4f

    .line 1656
    .line 1657
    const/4 v8, 0x5

    .line 1658
    if-eq v7, v8, :cond_4e

    .line 1659
    .line 1660
    invoke-static {v1, v6}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1661
    .line 1662
    .line 1663
    goto :goto_1a

    .line 1664
    :cond_4e
    invoke-static {v1, v6}, Liw/z0;->s(Landroid/os/Parcel;I)Z

    .line 1665
    .line 1666
    .line 1667
    move-result v3

    .line 1668
    goto :goto_1a

    .line 1669
    :cond_4f
    invoke-static {v1, v6}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1670
    .line 1671
    .line 1672
    move-result v2

    .line 1673
    goto :goto_1a

    .line 1674
    :cond_50
    invoke-static {v1, v6}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1675
    .line 1676
    .line 1677
    move-result-object v5

    .line 1678
    goto :goto_1a

    .line 1679
    :cond_51
    invoke-static {v1, v6}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1680
    .line 1681
    .line 1682
    move-result-object v4

    .line 1683
    goto :goto_1a

    .line 1684
    :cond_52
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1685
    .line 1686
    .line 1687
    new-instance v0, Liw/u9;

    .line 1688
    .line 1689
    invoke-direct {v0, v4, v5, v2, v3}, Liw/u9;-><init>(Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 1690
    .line 1691
    .line 1692
    return-object v0

    .line 1693
    :pswitch_48
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1694
    .line 1695
    .line 1696
    move-result v0

    .line 1697
    const/4 v2, 0x0

    .line 1698
    :goto_1b
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1699
    .line 1700
    .line 1701
    move-result v3

    .line 1702
    if-ge v3, v0, :cond_54

    .line 1703
    .line 1704
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1705
    .line 1706
    .line 1707
    move-result v3

    .line 1708
    int-to-char v4, v3

    .line 1709
    const/4 v5, 0x2

    .line 1710
    if-eq v4, v5, :cond_53

    .line 1711
    .line 1712
    invoke-static {v1, v3}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1713
    .line 1714
    .line 1715
    goto :goto_1b

    .line 1716
    :cond_53
    invoke-static {v1, v3}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1717
    .line 1718
    .line 1719
    move-result v2

    .line 1720
    goto :goto_1b

    .line 1721
    :cond_54
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1722
    .line 1723
    .line 1724
    new-instance v0, Liw/p9;

    .line 1725
    .line 1726
    invoke-direct {v0, v2}, Liw/p9;-><init>(I)V

    .line 1727
    .line 1728
    .line 1729
    return-object v0

    .line 1730
    :pswitch_49
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1731
    .line 1732
    .line 1733
    move-result v0

    .line 1734
    const/4 v2, 0x0

    .line 1735
    move-object v3, v2

    .line 1736
    :goto_1c
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1737
    .line 1738
    .line 1739
    move-result v4

    .line 1740
    if-ge v4, v0, :cond_57

    .line 1741
    .line 1742
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1743
    .line 1744
    .line 1745
    move-result v4

    .line 1746
    int-to-char v5, v4

    .line 1747
    const/4 v6, 0x1

    .line 1748
    if-eq v5, v6, :cond_56

    .line 1749
    .line 1750
    const/4 v6, 0x2

    .line 1751
    if-eq v5, v6, :cond_55

    .line 1752
    .line 1753
    invoke-static {v1, v4}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1754
    .line 1755
    .line 1756
    goto :goto_1c

    .line 1757
    :cond_55
    sget-object v3, Lcom/google/android/gms/common/data/DataHolder;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1758
    .line 1759
    invoke-static {v1, v4, v3}, Liw/z0;->j(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1760
    .line 1761
    .line 1762
    move-result-object v3

    .line 1763
    check-cast v3, Lcom/google/android/gms/common/data/DataHolder;

    .line 1764
    .line 1765
    goto :goto_1c

    .line 1766
    :cond_56
    invoke-static {v1, v4}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1767
    .line 1768
    .line 1769
    move-result-object v2

    .line 1770
    goto :goto_1c

    .line 1771
    :cond_57
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1772
    .line 1773
    .line 1774
    new-instance v0, Liw/t9;

    .line 1775
    .line 1776
    invoke-direct {v0, v2, v3}, Liw/t9;-><init>(Ljava/lang/String;Lcom/google/android/gms/common/data/DataHolder;)V

    .line 1777
    .line 1778
    .line 1779
    return-object v0

    .line 1780
    :pswitch_4a
    invoke-static {v1}, Liw/z0;->A(Landroid/os/Parcel;)I

    .line 1781
    .line 1782
    .line 1783
    move-result v0

    .line 1784
    const/4 v2, 0x0

    .line 1785
    const/4 v3, 0x0

    .line 1786
    move-object v4, v2

    .line 1787
    move v5, v3

    .line 1788
    move-object v3, v4

    .line 1789
    :goto_1d
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1790
    .line 1791
    .line 1792
    move-result v6

    .line 1793
    if-ge v6, v0, :cond_5c

    .line 1794
    .line 1795
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1796
    .line 1797
    .line 1798
    move-result v6

    .line 1799
    int-to-char v7, v6

    .line 1800
    const/4 v8, 0x2

    .line 1801
    if-eq v7, v8, :cond_5b

    .line 1802
    .line 1803
    const/4 v8, 0x3

    .line 1804
    if-eq v7, v8, :cond_5a

    .line 1805
    .line 1806
    const/4 v8, 0x4

    .line 1807
    if-eq v7, v8, :cond_59

    .line 1808
    .line 1809
    const/4 v8, 0x5

    .line 1810
    if-eq v7, v8, :cond_58

    .line 1811
    .line 1812
    invoke-static {v1, v6}, Liw/z0;->y(Landroid/os/Parcel;I)V

    .line 1813
    .line 1814
    .line 1815
    goto :goto_1d

    .line 1816
    :cond_58
    invoke-static {v1, v6}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1817
    .line 1818
    .line 1819
    move-result-object v4

    .line 1820
    goto :goto_1d

    .line 1821
    :cond_59
    invoke-static {v1, v6}, Liw/z0;->i(Landroid/os/Parcel;I)[B

    .line 1822
    .line 1823
    .line 1824
    move-result-object v3

    .line 1825
    goto :goto_1d

    .line 1826
    :cond_5a
    invoke-static {v1, v6}, Liw/z0;->k(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1827
    .line 1828
    .line 1829
    move-result-object v2

    .line 1830
    goto :goto_1d

    .line 1831
    :cond_5b
    invoke-static {v1, v6}, Liw/z0;->v(Landroid/os/Parcel;I)I

    .line 1832
    .line 1833
    .line 1834
    move-result v5

    .line 1835
    goto :goto_1d

    .line 1836
    :cond_5c
    invoke-static {v1, v0}, Liw/z0;->o(Landroid/os/Parcel;I)V

    .line 1837
    .line 1838
    .line 1839
    new-instance v0, Liw/q9;

    .line 1840
    .line 1841
    invoke-direct {v0, v5, v2, v3, v4}, Liw/q9;-><init>(ILjava/lang/String;[BLjava/lang/String;)V

    .line 1842
    .line 1843
    .line 1844
    return-object v0

    .line 1845
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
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
        :pswitch_32
        :pswitch_22
        :pswitch_21
        :pswitch_14
        :pswitch_13
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_1
        :pswitch_0
    .end packed-switch

    .line 1846
    .line 1847
    .line 1848
    .line 1849
    .line 1850
    .line 1851
    .line 1852
    .line 1853
    .line 1854
    .line 1855
    .line 1856
    .line 1857
    .line 1858
    .line 1859
    .line 1860
    .line 1861
    .line 1862
    .line 1863
    .line 1864
    .line 1865
    .line 1866
    .line 1867
    .line 1868
    .line 1869
    .line 1870
    .line 1871
    .line 1872
    .line 1873
    .line 1874
    .line 1875
    .line 1876
    .line 1877
    .line 1878
    .line 1879
    .line 1880
    .line 1881
    .line 1882
    .line 1883
    .line 1884
    .line 1885
    .line 1886
    .line 1887
    .line 1888
    .line 1889
    .line 1890
    .line 1891
    .line 1892
    .line 1893
    .line 1894
    .line 1895
    .line 1896
    .line 1897
    .line 1898
    .line 1899
    .line 1900
    .line 1901
    .line 1902
    .line 1903
    .line 1904
    .line 1905
    .line 1906
    .line 1907
    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
    .end packed-switch

    .line 1908
    .line 1909
    .line 1910
    .line 1911
    .line 1912
    .line 1913
    .line 1914
    .line 1915
    .line 1916
    .line 1917
    .line 1918
    .line 1919
    .line 1920
    .line 1921
    .line 1922
    .line 1923
    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
    .end packed-switch

    .line 1924
    .line 1925
    .line 1926
    .line 1927
    .line 1928
    .line 1929
    .line 1930
    .line 1931
    .line 1932
    .line 1933
    .line 1934
    .line 1935
    .line 1936
    .line 1937
    .line 1938
    .line 1939
    .line 1940
    .line 1941
    :pswitch_data_3
    .packed-switch 0x2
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
    .end packed-switch

    .line 1942
    .line 1943
    .line 1944
    .line 1945
    .line 1946
    .line 1947
    .line 1948
    .line 1949
    .line 1950
    .line 1951
    .line 1952
    .line 1953
    .line 1954
    .line 1955
    .line 1956
    .line 1957
    .line 1958
    .line 1959
    .line 1960
    .line 1961
    .line 1962
    .line 1963
    .line 1964
    .line 1965
    .line 1966
    .line 1967
    .line 1968
    .line 1969
    :pswitch_data_4
    .packed-switch 0x1
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_23
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
    .end packed-switch

    .line 1970
    .line 1971
    .line 1972
    .line 1973
    .line 1974
    .line 1975
    .line 1976
    .line 1977
    .line 1978
    .line 1979
    .line 1980
    .line 1981
    .line 1982
    .line 1983
    .line 1984
    .line 1985
    .line 1986
    .line 1987
    .line 1988
    .line 1989
    .line 1990
    .line 1991
    .line 1992
    .line 1993
    .line 1994
    .line 1995
    .line 1996
    .line 1997
    .line 1998
    .line 1999
    .line 2000
    .line 2001
    .line 2002
    .line 2003
    :pswitch_data_5
    .packed-switch 0x1
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
    .end packed-switch
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 1
    iget p0, p0, Liw/r9;->a:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-array p0, p1, [Liw/ib;

    .line 7
    .line 8
    return-object p0

    .line 9
    :pswitch_0
    new-array p0, p1, [Liw/eb;

    .line 10
    .line 11
    return-object p0

    .line 12
    :pswitch_1
    new-array p0, p1, [Lcom/google/android/gms/wearable/Term;

    .line 13
    .line 14
    return-object p0

    .line 15
    :pswitch_2
    new-array p0, p1, [Liw/bb;

    .line 16
    .line 17
    return-object p0

    .line 18
    :pswitch_3
    new-array p0, p1, [Liw/r1;

    .line 19
    .line 20
    return-object p0

    .line 21
    :pswitch_4
    new-array p0, p1, [Liw/k;

    .line 22
    .line 23
    return-object p0

    .line 24
    :pswitch_5
    new-array p0, p1, [Liw/wa;

    .line 25
    .line 26
    return-object p0

    .line 27
    :pswitch_6
    new-array p0, p1, [Liw/j;

    .line 28
    .line 29
    return-object p0

    .line 30
    :pswitch_7
    new-array p0, p1, [Liw/ua;

    .line 31
    .line 32
    return-object p0

    .line 33
    :pswitch_8
    new-array p0, p1, [Liw/i;

    .line 34
    .line 35
    return-object p0

    .line 36
    :pswitch_9
    new-array p0, p1, [Liw/n0;

    .line 37
    .line 38
    return-object p0

    .line 39
    :pswitch_a
    new-array p0, p1, [Liw/z;

    .line 40
    .line 41
    return-object p0

    .line 42
    :pswitch_b
    new-array p0, p1, [Liw/na;

    .line 43
    .line 44
    return-object p0

    .line 45
    :pswitch_c
    new-array p0, p1, [Liw/ha;

    .line 46
    .line 47
    return-object p0

    .line 48
    :pswitch_d
    new-array p0, p1, [Liw/fa;

    .line 49
    .line 50
    return-object p0

    .line 51
    :pswitch_e
    new-array p0, p1, [Liw/ea;

    .line 52
    .line 53
    return-object p0

    .line 54
    :pswitch_f
    new-array p0, p1, [Liw/s9;

    .line 55
    .line 56
    return-object p0

    .line 57
    :pswitch_10
    new-array p0, p1, [Liw/da;

    .line 58
    .line 59
    return-object p0

    .line 60
    :pswitch_11
    new-array p0, p1, [Liw/ca;

    .line 61
    .line 62
    return-object p0

    .line 63
    :pswitch_12
    new-array p0, p1, [Liw/ba;

    .line 64
    .line 65
    return-object p0

    .line 66
    :pswitch_13
    new-array p0, p1, [Liw/aa;

    .line 67
    .line 68
    return-object p0

    .line 69
    :pswitch_14
    new-array p0, p1, [Liw/z9;

    .line 70
    .line 71
    return-object p0

    .line 72
    :pswitch_15
    new-array p0, p1, [Liw/y9;

    .line 73
    .line 74
    return-object p0

    .line 75
    :pswitch_16
    new-array p0, p1, [Liw/x9;

    .line 76
    .line 77
    return-object p0

    .line 78
    :pswitch_17
    new-array p0, p1, [Liw/w9;

    .line 79
    .line 80
    return-object p0

    .line 81
    :pswitch_18
    new-array p0, p1, [Liw/v9;

    .line 82
    .line 83
    return-object p0

    .line 84
    :pswitch_19
    new-array p0, p1, [Liw/u9;

    .line 85
    .line 86
    return-object p0

    .line 87
    :pswitch_1a
    new-array p0, p1, [Liw/p9;

    .line 88
    .line 89
    return-object p0

    .line 90
    :pswitch_1b
    new-array p0, p1, [Liw/t9;

    .line 91
    .line 92
    return-object p0

    .line 93
    :pswitch_1c
    new-array p0, p1, [Liw/q9;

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
