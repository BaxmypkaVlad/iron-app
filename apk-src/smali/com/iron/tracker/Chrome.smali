.class public Lcom/iron/tracker/Chrome;
.super Landroid/webkit/WebChromeClient;

.field public a:Lcom/iron/tracker/MainActivity;

.method public constructor <init>(Lcom/iron/tracker/MainActivity;)V
    .registers 2
    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V
    iput-object p1, p0, Lcom/iron/tracker/Chrome;->a:Lcom/iron/tracker/MainActivity;
    return-void
.end method

.method public onShowFileChooser(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
    .registers 8
    iget-object v0, p0, Lcom/iron/tracker/Chrome;->a:Lcom/iron/tracker/MainActivity;
    iget-object v1, v0, Lcom/iron/tracker/MainActivity;->fileCb:Landroid/webkit/ValueCallback;
    const/4 v2, 0x0
    if-eqz v1, :fresh
    invoke-interface {v1, v2}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V
    :fresh
    iput-object p2, v0, Lcom/iron/tracker/MainActivity;->fileCb:Landroid/webkit/ValueCallback;
    :try_start
    new-instance v1, Landroid/content/Intent;
    const-string v3, "android.intent.action.GET_CONTENT"
    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v3, "android.intent.category.OPENABLE"
    invoke-virtual {v1, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    const-string v3, "*/*"
    invoke-virtual {v1, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
    const/16 v3, 0x7
    invoke-virtual {v0, v1, v3}, Lcom/iron/tracker/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :fail
    const/4 v1, 0x1
    return v1
    :fail
    iput-object v2, v0, Lcom/iron/tracker/MainActivity;->fileCb:Landroid/webkit/ValueCallback;
    const/4 v1, 0x0
    return v1
.end method
