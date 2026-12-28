.class public final Liw/k1;
.super Ljava/lang/Object;
.source "r8-map-id-9da5b8f575d5afd6f1f6ea3a4cf2b9a0433c0eebdea90880d5238375d013297a"


# instance fields
.field public final a:Landroid/os/Bundle;

.field public b:Landroidx/core/graphics/drawable/IconCompat;

.field public final c:Z

.field public final d:Z

.field public final e:I

.field public final f:Ljava/lang/CharSequence;

.field public final g:Landroid/app/PendingIntent;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/app/PendingIntent;)V
    .locals 5

    .line 1
    const/high16 v0, 0x7f040000

    .line 2
    .line 3
    invoke-static {v0}, Landroidx/core/graphics/drawable/IconCompat;->a(I)Landroidx/core/graphics/drawable/IconCompat;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    new-instance v1, Landroid/os/Bundle;

    .line 8
    .line 9
    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 10
    .line 11
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    .line 14
    .line 15
    const/4 v2, 0x1

    .line 16
    iput-boolean v2, p0, Liw/k1;->d:Z

    .line 17
    .line 18
    iput-object v0, p0, Liw/k1;->b:Landroidx/core/graphics/drawable/IconCompat;

    .line 19
    .line 20
    iget v3, v0, Landroidx/core/graphics/drawable/IconCompat;->a:I

    .line 21
    .line 22
    const/4 v4, -0x1

    .line 23
    if-ne v3, v4, :cond_0

    .line 24
    .line 25
    iget-object v3, v0, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    .line 26
    .line 27
    check-cast v3, Landroid/graphics/drawable/Icon;

    .line 28
    .line 29
    invoke-virtual {v3}, Landroid/graphics/drawable/Icon;->getType()I

    .line 30
    .line 31
    .line 32
    move-result v3

    .line 33
    :cond_0
    const/4 v4, 0x2

    .line 34
    if-ne v3, v4, :cond_1

    .line 35
    .line 36
    invoke-virtual {v0}, Landroidx/core/graphics/drawable/IconCompat;->b()I

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    iput v0, p0, Liw/k1;->e:I

    .line 41
    .line 42
    :cond_1
    invoke-static {p1}, Liw/l1;->a(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    iput-object p1, p0, Liw/k1;->f:Ljava/lang/CharSequence;

    .line 47
    .line 48
    iput-object p2, p0, Liw/k1;->g:Landroid/app/PendingIntent;

    .line 49
    .line 50
    iput-object v1, p0, Liw/k1;->a:Landroid/os/Bundle;

    .line 51
    .line 52
    iput-boolean v2, p0, Liw/k1;->c:Z

    .line 53
    .line 54
    iput-boolean v2, p0, Liw/k1;->d:Z

    .line 55
    .line 56
    return-void
.end method
