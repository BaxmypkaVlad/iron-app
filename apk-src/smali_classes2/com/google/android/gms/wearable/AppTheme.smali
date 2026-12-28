.class public Lcom/google/android/gms/wearable/AppTheme;
.super Liw/a;
.source "r8-map-id-9da5b8f575d5afd6f1f6ea3a4cf2b9a0433c0eebdea90880d5238375d013297a"

# interfaces
.implements Lcom/google/android/gms/common/internal/ReflectedParcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/gms/wearable/AppTheme;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:Liw/k;

.field public g:Liw/j;

.field public h:Liw/i;

.field public i:Liw/h;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Liw/o1;

    .line 2
    .line 3
    const/16 v1, 0xf

    .line 4
    .line 5
    invoke-direct {v0, v1}, Liw/o1;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lcom/google/android/gms/wearable/AppTheme;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p0, p1, :cond_0

    .line 3
    .line 4
    goto/16 :goto_1

    .line 5
    .line 6
    :cond_0
    instance-of v1, p1, Lcom/google/android/gms/wearable/AppTheme;

    .line 7
    .line 8
    if-nez v1, :cond_1

    .line 9
    .line 10
    goto/16 :goto_2

    .line 11
    .line 12
    :cond_1
    check-cast p1, Lcom/google/android/gms/wearable/AppTheme;

    .line 13
    .line 14
    iget v1, p0, Lcom/google/android/gms/wearable/AppTheme;->b:I

    .line 15
    .line 16
    if-nez v1, :cond_2

    .line 17
    .line 18
    move v1, v0

    .line 19
    :cond_2
    iget v2, p1, Lcom/google/android/gms/wearable/AppTheme;->b:I

    .line 20
    .line 21
    if-nez v2, :cond_3

    .line 22
    .line 23
    move v2, v0

    .line 24
    :cond_3
    if-ne v1, v2, :cond_a

    .line 25
    .line 26
    iget v1, p0, Lcom/google/android/gms/wearable/AppTheme;->a:I

    .line 27
    .line 28
    if-nez v1, :cond_4

    .line 29
    .line 30
    move v1, v0

    .line 31
    :cond_4
    iget v2, p1, Lcom/google/android/gms/wearable/AppTheme;->a:I

    .line 32
    .line 33
    if-nez v2, :cond_5

    .line 34
    .line 35
    move v2, v0

    .line 36
    :cond_5
    if-ne v1, v2, :cond_a

    .line 37
    .line 38
    iget v1, p0, Lcom/google/android/gms/wearable/AppTheme;->c:I

    .line 39
    .line 40
    if-nez v1, :cond_6

    .line 41
    .line 42
    move v1, v0

    .line 43
    :cond_6
    iget v2, p1, Lcom/google/android/gms/wearable/AppTheme;->c:I

    .line 44
    .line 45
    if-nez v2, :cond_7

    .line 46
    .line 47
    move v2, v0

    .line 48
    :cond_7
    if-ne v1, v2, :cond_a

    .line 49
    .line 50
    iget v1, p0, Lcom/google/android/gms/wearable/AppTheme;->d:I

    .line 51
    .line 52
    const/4 v2, 0x3

    .line 53
    if-nez v1, :cond_8

    .line 54
    .line 55
    move v1, v2

    .line 56
    :cond_8
    iget v3, p1, Lcom/google/android/gms/wearable/AppTheme;->d:I

    .line 57
    .line 58
    if-nez v3, :cond_9

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_9
    move v2, v3

    .line 62
    :goto_0
    if-ne v1, v2, :cond_a

    .line 63
    .line 64
    iget v1, p0, Lcom/google/android/gms/wearable/AppTheme;->e:I

    .line 65
    .line 66
    iget v2, p1, Lcom/google/android/gms/wearable/AppTheme;->e:I

    .line 67
    .line 68
    if-ne v1, v2, :cond_a

    .line 69
    .line 70
    iget-object v1, p0, Lcom/google/android/gms/wearable/AppTheme;->f:Liw/k;

    .line 71
    .line 72
    iget-object v2, p1, Lcom/google/android/gms/wearable/AppTheme;->f:Liw/k;

    .line 73
    .line 74
    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    move-result v1

    .line 78
    if-eqz v1, :cond_a

    .line 79
    .line 80
    iget-object v1, p0, Lcom/google/android/gms/wearable/AppTheme;->g:Liw/j;

    .line 81
    .line 82
    iget-object v2, p1, Lcom/google/android/gms/wearable/AppTheme;->g:Liw/j;

    .line 83
    .line 84
    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 85
    .line 86
    .line 87
    move-result v1

    .line 88
    if-eqz v1, :cond_a

    .line 89
    .line 90
    iget-object v1, p0, Lcom/google/android/gms/wearable/AppTheme;->h:Liw/i;

    .line 91
    .line 92
    iget-object v2, p1, Lcom/google/android/gms/wearable/AppTheme;->h:Liw/i;

    .line 93
    .line 94
    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    move-result v1

    .line 98
    if-eqz v1, :cond_a

    .line 99
    .line 100
    iget-object p0, p0, Lcom/google/android/gms/wearable/AppTheme;->i:Liw/h;

    .line 101
    .line 102
    iget-object p1, p1, Lcom/google/android/gms/wearable/AppTheme;->i:Liw/h;

    .line 103
    .line 104
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 105
    .line 106
    .line 107
    move-result p0

    .line 108
    if-eqz p0, :cond_a

    .line 109
    .line 110
    :goto_1
    return v0

    .line 111
    :cond_a
    :goto_2
    const/4 p0, 0x0

    .line 112
    return p0
.end method

.method public final hashCode()I
    .locals 3

    .line 1
    iget v0, p0, Lcom/google/android/gms/wearable/AppTheme;->b:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    move v0, v1

    .line 7
    :cond_0
    mul-int/lit8 v0, v0, 0x1f

    .line 8
    .line 9
    iget v2, p0, Lcom/google/android/gms/wearable/AppTheme;->a:I

    .line 10
    .line 11
    if-nez v2, :cond_1

    .line 12
    .line 13
    move v2, v1

    .line 14
    :cond_1
    add-int/2addr v2, v0

    .line 15
    mul-int/lit8 v2, v2, 0x1f

    .line 16
    .line 17
    iget v0, p0, Lcom/google/android/gms/wearable/AppTheme;->c:I

    .line 18
    .line 19
    if-nez v0, :cond_2

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_2
    move v1, v0

    .line 23
    :goto_0
    add-int/2addr v1, v2

    .line 24
    mul-int/lit8 v1, v1, 0x1f

    .line 25
    .line 26
    iget v0, p0, Lcom/google/android/gms/wearable/AppTheme;->d:I

    .line 27
    .line 28
    if-nez v0, :cond_3

    .line 29
    .line 30
    const/4 v0, 0x3

    .line 31
    :cond_3
    add-int/2addr v0, v1

    .line 32
    mul-int/lit8 v0, v0, 0x1f

    .line 33
    .line 34
    iget v1, p0, Lcom/google/android/gms/wearable/AppTheme;->e:I

    .line 35
    .line 36
    add-int/2addr v0, v1

    .line 37
    iget-object v1, p0, Lcom/google/android/gms/wearable/AppTheme;->f:Liw/k;

    .line 38
    .line 39
    invoke-static {v1}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    .line 40
    .line 41
    .line 42
    move-result v1

    .line 43
    mul-int/lit8 v0, v0, 0x1f

    .line 44
    .line 45
    add-int/2addr v0, v1

    .line 46
    iget-object v1, p0, Lcom/google/android/gms/wearable/AppTheme;->g:Liw/j;

    .line 47
    .line 48
    invoke-static {v1}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    .line 49
    .line 50
    .line 51
    move-result v1

    .line 52
    mul-int/lit8 v0, v0, 0x1f

    .line 53
    .line 54
    add-int/2addr v0, v1

    .line 55
    iget-object v1, p0, Lcom/google/android/gms/wearable/AppTheme;->h:Liw/i;

    .line 56
    .line 57
    invoke-static {v1}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    .line 58
    .line 59
    .line 60
    move-result v1

    .line 61
    mul-int/lit8 v0, v0, 0x1f

    .line 62
    .line 63
    add-int/2addr v0, v1

    .line 64
    iget-object p0, p0, Lcom/google/android/gms/wearable/AppTheme;->i:Liw/h;

    .line 65
    .line 66
    invoke-static {p0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    .line 67
    .line 68
    .line 69
    move-result p0

    .line 70
    mul-int/lit8 v0, v0, 0x1f

    .line 71
    .line 72
    add-int/2addr v0, p0

    .line 73
    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lcom/google/android/gms/wearable/AppTheme;->e:I

    .line 4
    .line 5
    iget v2, v0, Lcom/google/android/gms/wearable/AppTheme;->a:I

    .line 6
    .line 7
    const/4 v3, 0x1

    .line 8
    if-nez v2, :cond_0

    .line 9
    .line 10
    move v2, v3

    .line 11
    :cond_0
    iget v4, v0, Lcom/google/android/gms/wearable/AppTheme;->b:I

    .line 12
    .line 13
    if-nez v4, :cond_1

    .line 14
    .line 15
    move v4, v3

    .line 16
    :cond_1
    iget v5, v0, Lcom/google/android/gms/wearable/AppTheme;->d:I

    .line 17
    .line 18
    if-nez v5, :cond_2

    .line 19
    .line 20
    const/4 v5, 0x3

    .line 21
    :cond_2
    iget v6, v0, Lcom/google/android/gms/wearable/AppTheme;->c:I

    .line 22
    .line 23
    if-nez v6, :cond_3

    .line 24
    .line 25
    move v6, v3

    .line 26
    :cond_3
    iget-object v7, v0, Lcom/google/android/gms/wearable/AppTheme;->f:Liw/k;

    .line 27
    .line 28
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v7

    .line 32
    iget-object v8, v0, Lcom/google/android/gms/wearable/AppTheme;->g:Liw/j;

    .line 33
    .line 34
    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v8

    .line 38
    iget-object v9, v0, Lcom/google/android/gms/wearable/AppTheme;->h:Liw/i;

    .line 39
    .line 40
    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v9

    .line 44
    iget-object v0, v0, Lcom/google/android/gms/wearable/AppTheme;->i:Liw/h;

    .line 45
    .line 46
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v10

    .line 54
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 55
    .line 56
    .line 57
    move-result v10

    .line 58
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v11

    .line 62
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    .line 63
    .line 64
    .line 65
    move-result v11

    .line 66
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v12

    .line 70
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    .line 71
    .line 72
    .line 73
    move-result v12

    .line 74
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object v13

    .line 78
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    .line 79
    .line 80
    .line 81
    move-result v13

    .line 82
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object v14

    .line 86
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    .line 87
    .line 88
    .line 89
    move-result v14

    .line 90
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 91
    .line 92
    .line 93
    move-result v15

    .line 94
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    .line 95
    .line 96
    .line 97
    move-result v16

    .line 98
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    .line 99
    .line 100
    .line 101
    move-result v17

    .line 102
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 103
    .line 104
    .line 105
    move-result v18

    .line 106
    add-int/lit8 v10, v10, 0x2a

    .line 107
    .line 108
    add-int/2addr v10, v11

    .line 109
    add-int/lit8 v10, v10, 0x10

    .line 110
    .line 111
    add-int/2addr v10, v12

    .line 112
    add-int/lit8 v10, v10, 0x13

    .line 113
    .line 114
    add-int/2addr v10, v13

    .line 115
    add-int/lit8 v10, v10, 0x13

    .line 116
    .line 117
    add-int/2addr v10, v14

    .line 118
    add-int/lit8 v10, v10, 0x8

    .line 119
    .line 120
    add-int/2addr v10, v15

    .line 121
    add-int/lit8 v10, v10, 0xc

    .line 122
    .line 123
    add-int v10, v10, v16

    .line 124
    .line 125
    add-int/lit8 v10, v10, 0xf

    .line 126
    .line 127
    add-int v10, v10, v17

    .line 128
    .line 129
    add-int/lit8 v10, v10, 0x10

    .line 130
    .line 131
    add-int v10, v10, v18

    .line 132
    .line 133
    new-instance v11, Ljava/lang/StringBuilder;

    .line 134
    .line 135
    add-int/2addr v10, v3

    .line 136
    invoke-direct {v11, v10}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 137
    .line 138
    .line 139
    const-string v3, "AppTheme {deviceExperience ="

    .line 140
    .line 141
    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    .line 143
    .line 144
    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 145
    .line 146
    .line 147
    const-string v1, ", colorTheme ="

    .line 148
    .line 149
    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    .line 151
    .line 152
    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 153
    .line 154
    .line 155
    const-string v1, ", dynamicColor ="

    .line 156
    .line 157
    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 158
    .line 159
    .line 160
    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 161
    .line 162
    .line 163
    const-string v1, ", screenItemsSize ="

    .line 164
    .line 165
    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    .line 167
    .line 168
    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 169
    .line 170
    .line 171
    const-string v1, ", screenAlignment ="

    .line 172
    .line 173
    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    .line 175
    .line 176
    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 177
    .line 178
    .line 179
    const-string v1, ", icon ="

    .line 180
    .line 181
    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    .line 183
    .line 184
    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 185
    .line 186
    .line 187
    const-string v1, ", headline ="

    .line 188
    .line 189
    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 190
    .line 191
    .line 192
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    .line 194
    .line 195
    const-string v1, ", description ="

    .line 196
    .line 197
    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    .line 199
    .line 200
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 201
    .line 202
    .line 203
    const-string v1, ", callToAction ="

    .line 204
    .line 205
    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 206
    .line 207
    .line 208
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    .line 210
    .line 211
    const-string v0, "}"

    .line 212
    .line 213
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 214
    .line 215
    .line 216
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 217
    .line 218
    .line 219
    move-result-object v0

    .line 220
    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 5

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
    iget v1, p0, Lcom/google/android/gms/wearable/AppTheme;->a:I

    .line 8
    .line 9
    const/4 v2, 0x1

    .line 10
    if-nez v1, :cond_0

    .line 11
    .line 12
    move v1, v2

    .line 13
    :cond_0
    const/4 v3, 0x4

    .line 14
    invoke-static {p1, v2, v3}, Liw/z0;->R(Landroid/os/Parcel;II)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 18
    .line 19
    .line 20
    iget v1, p0, Lcom/google/android/gms/wearable/AppTheme;->b:I

    .line 21
    .line 22
    if-nez v1, :cond_1

    .line 23
    .line 24
    move v1, v2

    .line 25
    :cond_1
    const/4 v4, 0x2

    .line 26
    invoke-static {p1, v4, v3}, Liw/z0;->R(Landroid/os/Parcel;II)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 30
    .line 31
    .line 32
    iget v1, p0, Lcom/google/android/gms/wearable/AppTheme;->c:I

    .line 33
    .line 34
    if-nez v1, :cond_2

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_2
    move v2, v1

    .line 38
    :goto_0
    const/4 v1, 0x3

    .line 39
    invoke-static {p1, v1, v3}, Liw/z0;->R(Landroid/os/Parcel;II)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 43
    .line 44
    .line 45
    iget v2, p0, Lcom/google/android/gms/wearable/AppTheme;->d:I

    .line 46
    .line 47
    if-nez v2, :cond_3

    .line 48
    .line 49
    goto :goto_1

    .line 50
    :cond_3
    move v1, v2

    .line 51
    :goto_1
    invoke-static {p1, v3, v3}, Liw/z0;->R(Landroid/os/Parcel;II)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 55
    .line 56
    .line 57
    iget v1, p0, Lcom/google/android/gms/wearable/AppTheme;->e:I

    .line 58
    .line 59
    const/4 v2, 0x5

    .line 60
    invoke-static {p1, v2, v3}, Liw/z0;->R(Landroid/os/Parcel;II)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 64
    .line 65
    .line 66
    const/4 v1, 0x6

    .line 67
    iget-object v2, p0, Lcom/google/android/gms/wearable/AppTheme;->f:Liw/k;

    .line 68
    .line 69
    invoke-static {p1, v1, v2, p2}, Liw/z0;->E(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 70
    .line 71
    .line 72
    const/4 v1, 0x7

    .line 73
    iget-object v2, p0, Lcom/google/android/gms/wearable/AppTheme;->g:Liw/j;

    .line 74
    .line 75
    invoke-static {p1, v1, v2, p2}, Liw/z0;->E(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 76
    .line 77
    .line 78
    const/16 v1, 0x8

    .line 79
    .line 80
    iget-object v2, p0, Lcom/google/android/gms/wearable/AppTheme;->h:Liw/i;

    .line 81
    .line 82
    invoke-static {p1, v1, v2, p2}, Liw/z0;->E(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 83
    .line 84
    .line 85
    const/16 v1, 0x9

    .line 86
    .line 87
    iget-object p0, p0, Lcom/google/android/gms/wearable/AppTheme;->i:Liw/h;

    .line 88
    .line 89
    invoke-static {p1, v1, p0, p2}, Liw/z0;->E(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 90
    .line 91
    .line 92
    invoke-static {p1, v0}, Liw/z0;->a0(Landroid/os/Parcel;I)V

    .line 93
    .line 94
    .line 95
    return-void
.end method
