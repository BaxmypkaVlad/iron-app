.class public final Liw/ka;
.super Liw/ja;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"


# virtual methods
.method public final c(Lcom/google/android/gms/common/data/DataHolder;)V
    .locals 1

    .line 1
    new-instance v0, Liw/g0;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Liw/g0;-><init>(Lcom/google/android/gms/common/data/DataHolder;)V

    .line 4
    .line 5
    .line 6
    iget-object p1, p0, Liw/ja;->b:Liw/f6;

    .line 7
    .line 8
    if-eqz p1, :cond_0

    .line 9
    .line 10
    invoke-virtual {p1, v0}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->q0(Liw/t1;)V

    .line 11
    .line 12
    .line 13
    const/4 p1, 0x0

    .line 14
    iput-object p1, p0, Liw/ja;->b:Liw/f6;

    .line 15
    .line 16
    :cond_0
    return-void
.end method
