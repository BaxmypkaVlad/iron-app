.class public final Liw/g0;
.super Liw/j0;
.source "r8-map-id-9da5b8f575d5afd6f1f6ea3a4cf2b9a0433c0eebdea90880d5238375d013297a"

# interfaces
.implements Liw/t1;


# instance fields
.field public final d:Lcom/google/android/gms/common/api/Status;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/common/data/DataHolder;)V
    .locals 2

    .line 1
    invoke-direct {p0, p1}, Liw/j0;-><init>(Lcom/google/android/gms/common/data/DataHolder;)V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    .line 5
    .line 6
    iget p1, p1, Lcom/google/android/gms/common/data/DataHolder;->e:I

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    invoke-direct {v0, p1, v1, v1, v1}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Liw/y;)V

    .line 10
    .line 11
    .line 12
    iput-object v0, p0, Liw/g0;->d:Lcom/google/android/gms/common/api/Status;

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final bridge synthetic b(II)Ljava/lang/Object;
    .locals 1

    .line 1
    new-instance v0, Liw/f7;

    .line 2
    .line 3
    iget-object p0, p0, Liw/j0;->a:Lcom/google/android/gms/common/data/DataHolder;

    .line 4
    .line 5
    invoke-direct {v0, p0, p1, p2}, Liw/f7;-><init>(Lcom/google/android/gms/common/data/DataHolder;II)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public final f()Lcom/google/android/gms/common/api/Status;
    .locals 0

    .line 1
    iget-object p0, p0, Liw/g0;->d:Lcom/google/android/gms/common/api/Status;

    .line 2
    .line 3
    return-object p0
.end method
