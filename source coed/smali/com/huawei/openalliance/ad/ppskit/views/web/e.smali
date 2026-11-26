###### Class com.huawei.openalliance.ad.ppskit.views.web.e (com.huawei.openalliance.ad.ppskit.views.web.e)
.class public Lcom/huawei/openalliance/ad/ppskit/views/web/e;
.super Lcom/huawei/openalliance/ad/ppskit/views/web/f;


# static fields
.field private static final b:Ljava/lang/String; = "PureWebViewClient"


# instance fields
.field protected a:Lcom/huawei/openalliance/ad/ppskit/yk;

.field private c:Landroid/widget/ProgressBar;

.field private d:Landroid/webkit/WebViewClient;

.field private e:Lcom/huawei/openalliance/ad/ppskit/sv;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/yk;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/f;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->a:Lcom/huawei/openalliance/ad/ppskit/yk;

    return-void
.end method

.method private c()V
    .registers 3

    const-string v0, "PureWebViewClient"

    const-string v1, "onPageFinished"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->a:Lcom/huawei/openalliance/ad/ppskit/yk;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/yk;->a()V

    return-void
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/sv;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->e:Lcom/huawei/openalliance/ad/ppskit/sv;

    return-object v0
.end method

.method public a(Landroid/webkit/WebView;)V
    .registers 4

    const-string v0, "PureWebViewClient"

    const-string v1, "onReceivedError"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "about:blank"

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->c:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_1c

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_1c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->c:Landroid/widget/ProgressBar;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_1c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->a:Lcom/huawei/openalliance/ad/ppskit/yk;

    if-eqz p1, :cond_23

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/yq;->i()V

    :cond_23
    return-void
.end method

.method public a(Landroid/webkit/WebViewClient;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->d:Landroid/webkit/WebViewClient;

    return-void
.end method

.method public a(Landroid/widget/ProgressBar;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->c:Landroid/widget/ProgressBar;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/sv;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->e:Lcom/huawei/openalliance/ad/ppskit/sv;

    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 5

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebSettings;->getLoadsImagesAutomatically()Z

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setLoadsImagesAutomatically(Z)V

    :cond_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->c:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_21

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->c:Landroid/widget/ProgressBar;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_21
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->c()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->d:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_2b

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    :cond_2b
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .registers 8

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string v2, "PureWebViewClient"

    const-string v3, "onPageStarted url=%s"

    invoke-static {v2, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->c:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_14

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_14
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->d:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_1b

    invoke-virtual {v0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    :cond_1b
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-super {p0, p1, p2, p3, p4}, Landroid/webkit/WebViewClient;->onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 p4, 0x0

    aput-object p3, p2, p4

    const-string p3, "PureWebViewClient"

    const-string p4, "onReceivedError description:%s"

    invoke-static {p3, p4, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->a(Landroid/webkit/WebView;)V

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .registers 5
    .annotation build Landroid/annotation/TargetApi;
        value = 0x17
    .end annotation

    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V

    invoke-virtual {p3}, Landroid/webkit/WebResourceError;->getDescription()Ljava/lang/CharSequence;

    move-result-object p2

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p2, p3, v0

    const-string p2, "PureWebViewClient"

    const-string v0, "onReceivedError error:%s"

    invoke-static {p2, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->a(Landroid/webkit/WebView;)V

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .registers 5
    .annotation build Landroid/annotation/TargetApi;
        value = 0x18
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->a:Lcom/huawei/openalliance/ad/ppskit/yk;

    if-eqz v0, :cond_19

    if-eqz p2, :cond_19

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->a:Lcom/huawei/openalliance/ad/ppskit/yk;

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/yq;->b(Ljava/lang/String;)V

    :cond_19
    if-eqz p2, :cond_2b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->e:Lcom/huawei/openalliance/ad/ppskit/sv;

    if-eqz v0, :cond_2b

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/sv;->a(Landroid/webkit/WebView;Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_2b

    const/4 p1, 0x1

    return p1

    :cond_2b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->d:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_34

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z

    move-result p1

    return p1

    :cond_34
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z

    move-result p1

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->a:Lcom/huawei/openalliance/ad/ppskit/yk;

    if-eqz v0, :cond_7

    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/yq;->b(Ljava/lang/String;)V

    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->e:Lcom/huawei/openalliance/ad/ppskit/sv;

    if-eqz v0, :cond_1e

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/sv;->a(Landroid/webkit/WebView;Landroid/net/Uri;)Z

    move-result v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_13} :catch_17

    if-eqz v0, :cond_1e

    const/4 p1, 0x1

    return p1

    :catch_17
    const-string v0, "PureWebViewClient"

    const-string v1, "shouldOverrideUrlLoading Exception"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->d:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_27

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_27
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
