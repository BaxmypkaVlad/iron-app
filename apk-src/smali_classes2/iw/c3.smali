.class public final Liw/c3;
.super Ljava/lang/Object;
.source "r8-map-id-9da5b8f575d5afd6f1f6ea3a4cf2b9a0433c0eebdea90880d5238375d013297a"

# interfaces
.implements Liw/p;


# instance fields
.field public final a:Liw/d;

.field public final b:Liw/g;

.field public c:Liw/y0;

.field public d:Ljava/util/Set;

.field public e:Z

.field public final synthetic f:Liw/v0;


# direct methods
.method public constructor <init>(Liw/v0;Liw/d;Liw/g;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Liw/c3;->f:Liw/v0;

    .line 5
    .line 6
    const/4 p1, 0x0

    .line 7
    iput-object p1, p0, Liw/c3;->c:Liw/y0;

    .line 8
    .line 9
    iput-object p1, p0, Liw/c3;->d:Ljava/util/Set;

    .line 10
    .line 11
    const/4 p1, 0x0

    .line 12
    iput-boolean p1, p0, Liw/c3;->e:Z

    .line 13
    .line 14
    iput-object p2, p0, Liw/c3;->a:Liw/d;

    .line 15
    .line 16
    iput-object p3, p0, Liw/c3;->b:Liw/g;

    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public final a(Liw/y;)V
    .locals 1

    .line 1
    iget-object v0, p0, Liw/c3;->f:Liw/v0;

    .line 2
    .line 3
    iget-object v0, v0, Liw/v0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 4
    .line 5
    iget-object p0, p0, Liw/c3;->b:Liw/g;

    .line 6
    .line 7
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Liw/z2;

    .line 12
    .line 13
    if-eqz p0, :cond_0

    .line 14
    .line 15
    invoke-virtual {p0, p1}, Liw/z2;->p(Liw/y;)V

    .line 16
    .line 17
    .line 18
    :cond_0
    return-void
.end method

.method public final b(Liw/y;)V
    .locals 3

    .line 1
    iget-object v0, p0, Liw/c3;->f:Liw/v0;

    .line 2
    .line 3
    iget-object v0, v0, Liw/v0;->m:Liw/g4;

    .line 4
    .line 5
    new-instance v1, Liw/b3;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    invoke-direct {v1, v2, p0, p1}, Liw/b3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 12
    .line 13
    .line 14
    return-void
.end method
