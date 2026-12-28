.class public Lcom/iron/tracker/WatchService;
.super Liw/o2;
.source "r8-map-id-9da5b8f575d5afd6f1f6ea3a4cf2b9a0433c0eebdea90880d5238375d013297a"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Liw/o2;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public onDataChanged(Liw/d0;)V
    .locals 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance v0, Liw/b0;

    .line 5
    .line 6
    invoke-direct {v0, p1}, Liw/b0;-><init>(Liw/j0;)V

    .line 7
    .line 8
    .line 9
    :cond_0
    :goto_0
    invoke-virtual {v0}, Liw/b0;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-eqz p1, :cond_1

    .line 14
    .line 15
    invoke-virtual {v0}, Liw/b0;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    check-cast p1, Liw/v6;

    .line 20
    .line 21
    invoke-virtual {p1}, Liw/c0;->f()I

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    const/4 v2, 0x1

    .line 26
    if-ne v1, v2, :cond_0

    .line 27
    .line 28
    new-instance v1, Liw/f7;

    .line 29
    .line 30
    iget-object v2, p1, Liw/c0;->a:Lcom/google/android/gms/common/data/DataHolder;

    .line 31
    .line 32
    iget v3, p1, Liw/c0;->b:I

    .line 33
    .line 34
    iget p1, p1, Liw/v6;->d:I

    .line 35
    .line 36
    invoke-direct {v1, v2, v3, p1}, Liw/f7;-><init>(Lcom/google/android/gms/common/data/DataHolder;II)V

    .line 37
    .line 38
    .line 39
    invoke-static {p0, v1}, Lcom/iron/tracker/WatchLink;->save(Landroid/content/Context;Liw/e0;)V

    .line 40
    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_1
    invoke-static {}, Lcom/iron/tracker/WatchLink;->poke()V

    .line 44
    .line 45
    .line 46
    return-void
.end method
