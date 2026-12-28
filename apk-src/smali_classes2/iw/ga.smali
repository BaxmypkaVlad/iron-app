.class public final Liw/ga;
.super Ljava/lang/Object;
.source "r8-map-id-7c5a594254ed62f06bb470209aeb842e7e17962726d7ac37eeaabac4482d5c1f"


# instance fields
.field public final synthetic a:I

.field public final b:Ljava/util/concurrent/Executor;

.field public final c:Ljava/lang/Object;

.field public final d:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/util/concurrent/Executor;Liw/l2;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Liw/ga;->a:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Liw/ga;->c:Ljava/lang/Object;

    iput-object p1, p0, Liw/ga;->b:Ljava/util/concurrent/Executor;

    iput-object p2, p0, Liw/ga;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/Executor;Liw/n1;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Liw/ga;->a:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Liw/ga;->c:Ljava/lang/Object;

    iput-object p1, p0, Liw/ga;->b:Ljava/util/concurrent/Executor;

    iput-object p2, p0, Liw/ga;->d:Ljava/lang/Object;

    return-void
.end method
