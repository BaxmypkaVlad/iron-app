.class public final Liw/h0;
.super Ljava/lang/Object;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"


# instance fields
.field public final a:Ljava/util/HashMap;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/HashMap;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Liw/h0;->a:Ljava/util/HashMap;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 6

    .line 1
    instance-of v0, p1, Liw/h0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    return v1

    .line 7
    :cond_0
    check-cast p1, Liw/h0;

    .line 8
    .line 9
    iget-object p1, p1, Liw/h0;->a:Ljava/util/HashMap;

    .line 10
    .line 11
    iget-object p0, p0, Liw/h0;->a:Ljava/util/HashMap;

    .line 12
    .line 13
    invoke-virtual {p0}, Ljava/util/HashMap;->size()I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    if-eq v0, v2, :cond_1

    .line 22
    .line 23
    return v1

    .line 24
    :cond_1
    invoke-virtual {p0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    if-eqz v2, :cond_e

    .line 37
    .line 38
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    check-cast v2, Ljava/lang/String;

    .line 43
    .line 44
    invoke-virtual {p0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object v3

    .line 48
    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v2

    .line 52
    instance-of v4, v3, Lcom/google/android/gms/wearable/Asset;

    .line 53
    .line 54
    if-eqz v4, :cond_5

    .line 55
    .line 56
    instance-of v4, v2, Lcom/google/android/gms/wearable/Asset;

    .line 57
    .line 58
    if-nez v4, :cond_3

    .line 59
    .line 60
    return v1

    .line 61
    :cond_3
    check-cast v3, Lcom/google/android/gms/wearable/Asset;

    .line 62
    .line 63
    iget-object v4, v3, Lcom/google/android/gms/wearable/Asset;->b:Ljava/lang/String;

    .line 64
    .line 65
    check-cast v2, Lcom/google/android/gms/wearable/Asset;

    .line 66
    .line 67
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 68
    .line 69
    .line 70
    move-result v5

    .line 71
    if-nez v5, :cond_4

    .line 72
    .line 73
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 74
    .line 75
    .line 76
    iget-object v2, v2, Lcom/google/android/gms/wearable/Asset;->b:Ljava/lang/String;

    .line 77
    .line 78
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 79
    .line 80
    .line 81
    move-result v2

    .line 82
    goto :goto_0

    .line 83
    :cond_4
    iget-object v3, v3, Lcom/google/android/gms/wearable/Asset;->a:[B

    .line 84
    .line 85
    iget-object v2, v2, Lcom/google/android/gms/wearable/Asset;->a:[B

    .line 86
    .line 87
    invoke-static {v3, v2}, Ljava/util/Arrays;->equals([B[B)Z

    .line 88
    .line 89
    .line 90
    move-result v2

    .line 91
    :goto_0
    if-nez v2, :cond_2

    .line 92
    .line 93
    return v1

    .line 94
    :cond_5
    instance-of v4, v3, [Ljava/lang/String;

    .line 95
    .line 96
    if-eqz v4, :cond_7

    .line 97
    .line 98
    instance-of v4, v2, [Ljava/lang/String;

    .line 99
    .line 100
    if-nez v4, :cond_6

    .line 101
    .line 102
    return v1

    .line 103
    :cond_6
    check-cast v3, [Ljava/lang/String;

    .line 104
    .line 105
    check-cast v2, [Ljava/lang/String;

    .line 106
    .line 107
    invoke-static {v3, v2}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    .line 108
    .line 109
    .line 110
    move-result v2

    .line 111
    if-nez v2, :cond_2

    .line 112
    .line 113
    return v1

    .line 114
    :cond_7
    instance-of v4, v3, [J

    .line 115
    .line 116
    if-eqz v4, :cond_9

    .line 117
    .line 118
    instance-of v4, v2, [J

    .line 119
    .line 120
    if-nez v4, :cond_8

    .line 121
    .line 122
    return v1

    .line 123
    :cond_8
    check-cast v3, [J

    .line 124
    .line 125
    check-cast v2, [J

    .line 126
    .line 127
    invoke-static {v3, v2}, Ljava/util/Arrays;->equals([J[J)Z

    .line 128
    .line 129
    .line 130
    move-result v2

    .line 131
    if-nez v2, :cond_2

    .line 132
    .line 133
    return v1

    .line 134
    :cond_9
    instance-of v4, v3, [F

    .line 135
    .line 136
    if-eqz v4, :cond_b

    .line 137
    .line 138
    instance-of v4, v2, [F

    .line 139
    .line 140
    if-nez v4, :cond_a

    .line 141
    .line 142
    return v1

    .line 143
    :cond_a
    check-cast v3, [F

    .line 144
    .line 145
    check-cast v2, [F

    .line 146
    .line 147
    invoke-static {v3, v2}, Ljava/util/Arrays;->equals([F[F)Z

    .line 148
    .line 149
    .line 150
    move-result v2

    .line 151
    if-nez v2, :cond_2

    .line 152
    .line 153
    return v1

    .line 154
    :cond_b
    instance-of v4, v3, [B

    .line 155
    .line 156
    if-eqz v4, :cond_d

    .line 157
    .line 158
    instance-of v4, v2, [B

    .line 159
    .line 160
    if-nez v4, :cond_c

    .line 161
    .line 162
    return v1

    .line 163
    :cond_c
    check-cast v3, [B

    .line 164
    .line 165
    check-cast v2, [B

    .line 166
    .line 167
    invoke-static {v3, v2}, Ljava/util/Arrays;->equals([B[B)Z

    .line 168
    .line 169
    .line 170
    move-result v2

    .line 171
    if-nez v2, :cond_2

    .line 172
    .line 173
    return v1

    .line 174
    :cond_d
    invoke-static {v3, v2}, Liw/z0;->p(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 175
    .line 176
    .line 177
    move-result v2

    .line 178
    if-nez v2, :cond_2

    .line 179
    .line 180
    return v1

    .line 181
    :cond_e
    const/4 p0, 0x1

    .line 182
    return p0
.end method

.method public final hashCode()I
    .locals 0

    .line 1
    iget-object p0, p0, Liw/h0;->a:Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    mul-int/lit8 p0, p0, 0x1d

    .line 8
    .line 9
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/h0;->a:Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method
