.class public final synthetic Liw/k2;
.super Ljava/lang/Object;
.source "r8-map-id-9da5b8f575d5afd6f1f6ea3a4cf2b9a0433c0eebdea90880d5238375d013297a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/iron/tracker/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/iron/tracker/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Liw/k2;->a:Lcom/iron/tracker/MainActivity;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    .line 1
    iget-object p0, p0, Liw/k2;->a:Lcom/iron/tracker/MainActivity;

    .line 2
    .line 3
    invoke-static {p0}, Lcom/iron/tracker/WatchLink;->a(Lcom/iron/tracker/MainActivity;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
