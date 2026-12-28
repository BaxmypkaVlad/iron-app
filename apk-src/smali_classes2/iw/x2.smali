.class public final Liw/x2;
.super Ljava/lang/Object;
.source "r8-map-id-9da5b8f575d5afd6f1f6ea3a4cf2b9a0433c0eebdea90880d5238375d013297a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Liw/z2;


# direct methods
.method public constructor <init>(Liw/z2;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Liw/x2;->b:Liw/z2;

    .line 5
    .line 6
    iput p2, p0, Liw/x2;->a:I

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 1
    iget-object v0, p0, Liw/x2;->b:Liw/z2;

    .line 2
    .line 3
    iget p0, p0, Liw/x2;->a:I

    .line 4
    .line 5
    invoke-virtual {v0, p0}, Liw/z2;->i(I)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
