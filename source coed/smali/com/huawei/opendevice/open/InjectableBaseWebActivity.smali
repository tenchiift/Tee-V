###### Class com.huawei.opendevice.open.InjectableBaseWebActivity (com.huawei.opendevice.open.InjectableBaseWebActivity)
.class public abstract Lcom/huawei/opendevice/open/InjectableBaseWebActivity;
.super Lcom/huawei/opendevice/open/BaseWebActivity;

# interfaces
.implements Lcom/huawei/opendevice/open/a$a;


# instance fields
.field public l0:Z

.field public m0:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/opendevice/open/BaseWebActivity;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/opendevice/open/InjectableBaseWebActivity;->l0:Z

    iput-boolean v0, p0, Lcom/huawei/opendevice/open/InjectableBaseWebActivity;->m0:Z

    return-void
.end method


# virtual methods
.method public P()V
    .registers 3

    const-string v0, "InjectableBaseWebActivity"

    const-string v1, "onScriptLoaded."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/opendevice/open/InjectableBaseWebActivity;->l0:Z

    return-void
.end method

.method public i()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1}, Lcom/huawei/opendevice/open/BaseWebActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/InjectableBaseWebActivity;->i()Z

    move-result p1

    if-eqz p1, :cond_19

    iget-object p1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Z:Landroid/webkit/WebView;

    if-eqz p1, :cond_19

    new-instance v0, Lcom/huawei/opendevice/open/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object p0, v0, Lcom/huawei/opendevice/open/a;->a:Lcom/huawei/opendevice/open/InjectableBaseWebActivity;

    const-string v1, "ContentInject"

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_19
    return-void
.end method
