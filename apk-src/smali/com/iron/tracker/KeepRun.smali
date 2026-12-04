.class public Lcom/iron/tracker/KeepRun;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

# Включает/выключает «экран не гаснет» на UI-потоке
.field public a:Landroid/app/Activity;
.field public on:Z

.method public constructor <init>(Landroid/app/Activity;Z)V
    .registers 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/iron/tracker/KeepRun;->a:Landroid/app/Activity;
    iput-boolean p2, p0, Lcom/iron/tracker/KeepRun;->on:Z
    return-void
.end method

.method public run()V
    .registers 4
    :try_start
    iget-object v0, p0, Lcom/iron/tracker/KeepRun;->a:Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/16 v1, 0x80
    iget-boolean v2, p0, Lcom/iron/tracker/KeepRun;->on:Z
    if-eqz v2, :off
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V
    goto :done
    :off
    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V
    :done
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    return-void
.end method
