###### Class com.huawei.openalliance.ad.ppskit.views.k (com.huawei.openalliance.ad.ppskit.views.k)
.class Lcom/huawei/openalliance/ad/ppskit/views/k;
.super Lcom/huawei/openalliance/ad/ppskit/views/web/f;


# static fields
.field private static final a:Ljava/lang/String; = "PPSWebViewClient"


# instance fields
.field private b:Z

.field private c:Z

.field private d:Landroid/view/View;

.field private e:Lcom/huawei/openalliance/ad/ppskit/sv;

.field private f:Landroid/webkit/WebViewClient;

.field private g:Landroid/webkit/WebViewClient;

.field private h:Lcom/huawei/openalliance/ad/ppskit/yq;

.field private i:Z

.field private j:J

.field private k:Lcom/huawei/openalliance/ad/ppskit/ip;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/yq;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/f;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->b:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->c:Z

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->h:Lcom/huawei/openalliance/ad/ppskit/yq;

    return-void
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .registers 6

    new-instance v0, Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v1

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance p1, Landroid/webkit/WebResourceResponse;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dt;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v0, "UTF-8"

    invoke-direct {p1, p2, v0, v1}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object p1
.end method

.method private a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ip;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->k:Lcom/huawei/openalliance/ad/ppskit/ip;

    if-nez v0, :cond_c

    const-string v0, "webview_preload"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->k:Lcom/huawei/openalliance/ad/ppskit/ip;

    :cond_c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->k:Lcom/huawei/openalliance/ad/ppskit/ip;

    return-object p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/k;)Lcom/huawei/openalliance/ad/ppskit/yq;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->h:Lcom/huawei/openalliance/ad/ppskit/yq;

    return-object p0
.end method

.method private a(Landroid/webkit/WebView;Z)V
    .registers 3

    if-eqz p2, :cond_e

    const-string p2, "about:blank"

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->h:Lcom/huawei/openalliance/ad/ppskit/yq;

    if-eqz p1, :cond_e

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/yq;->i()V

    :cond_e
    return-void
.end method

.method private a(Ljava/lang/String;)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->e:Lcom/huawei/openalliance/ad/ppskit/sv;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    if-eqz p1, :cond_21

    const-string v0, "about:blank"

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_11

    goto :goto_21

    :cond_11
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->c:Z

    if-eqz p1, :cond_18

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->c:Z

    return v1

    :cond_18
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->b:Z

    if-eqz p1, :cond_1d

    return v1

    :cond_1d
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->b:Z

    return p1

    :cond_21
    :goto_21
    return v1
.end method

.method private a(Ljava/lang/String;Landroid/content/Context;)Z
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_24

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->C(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_24

    const-string p1, "PPSWebViewClient"

    const-string p2, "url is blocked"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->e:Lcom/huawei/openalliance/ad/ppskit/sv;

    if-eqz p1, :cond_22

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/sv;->c()V

    :cond_22
    const/4 p1, 0x1

    return p1

    :cond_24
    const/4 p1, 0x0

    return p1
.end method

.method private b(Landroid/webkit/WebView;)V
    .registers 3

    const-string p1, "PPSWebViewClient"

    const-string v0, "processError"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->c:Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->d:Landroid/view/View;

    if-eqz p1, :cond_2f

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_2f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->d:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->i:Z

    if-eqz p1, :cond_28

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->d:Landroid/view/View;

    check-cast p1, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;->setProgress(I)V

    return-void

    :cond_28
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->d:Landroid/view/View;

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/HiProgressBar;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/HiProgressBar;->a()V

    :cond_2f
    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Z)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->d:Landroid/view/View;

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->i:Z

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c()Z

    move-result v0

    if-eqz v0, :cond_1d

    const-string v0, "PPSWebViewClient"

    const-string v1, "rtl language, set rtl direction."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_19

    const/high16 p2, 0x43340000    # 180.0f

    invoke-virtual {p1, p2}, Landroid/view/View;->setRotation(F)V

    return-void

    :cond_19
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutDirection(I)V

    :cond_1d
    return-void
.end method

.method public a(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->h:Lcom/huawei/openalliance/ad/ppskit/yq;

    if-eqz v0, :cond_22

    invoke-virtual {p3}, Landroid/net/http/SslError;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->h:Lcom/huawei/openalliance/ad/ppskit/yq;

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/yq;->getCurrentPageUrl()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/k;->b(Landroid/webkit/WebView;)V

    goto :goto_23

    :cond_22
    const/4 v0, 0x0

    :cond_23
    :goto_23
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v1, :cond_2b

    invoke-virtual {v1, p1, p2, p3}, Landroid/webkit/WebViewClient;->onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V

    goto :goto_31

    :cond_2b
    if-eqz v0, :cond_31

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Landroid/webkit/WebView;Z)V

    :cond_31
    :goto_31
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/k$4;

    invoke-direct {p1, p0, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/views/k$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/k;Landroid/net/http/SslError;Z)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Landroid/webkit/WebViewClient;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->g:Landroid/webkit/WebViewClient;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/sv;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->e:Lcom/huawei/openalliance/ad/ppskit/sv;

    return-void
.end method

.method public b(Landroid/webkit/WebViewClient;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    return-void
.end method

.method public doUpdateVisitedHistory(Landroid/webkit/WebView;Ljava/lang/String;Z)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1, p2, p3}, Landroid/webkit/WebViewClient;->doUpdateVisitedHistory(Landroid/webkit/WebView;Ljava/lang/String;Z)V

    return-void

    :cond_8
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->doUpdateVisitedHistory(Landroid/webkit/WebView;Ljava/lang/String;Z)V

    return-void
.end method

.method public onFormResubmission(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onFormResubmission(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V

    return-void

    :cond_8
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onFormResubmission(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V

    return-void
.end method

.method public onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void

    :cond_8
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public onPageCommitVisible(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0x17
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->onPageCommitVisible(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void

    :cond_8
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageCommitVisible(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 11

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebSettings;->getLoadsImagesAutomatically()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_12

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setLoadsImagesAutomatically(Z)V

    :cond_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->d:Landroid/view/View;

    if-eqz v0, :cond_30

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->i:Z

    const/16 v2, 0x64

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->d:Landroid/view/View;

    check-cast v0, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;

    invoke-virtual {v0, v2, v1}, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;->setProgress(IZ)V

    goto :goto_30

    :cond_29
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->d:Landroid/view/View;

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/HiProgressBar;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/HiProgressBar;->setProgress(I)V

    :cond_30
    :goto_30
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->e:Lcom/huawei/openalliance/ad/ppskit/sv;

    if-eqz v0, :cond_69

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_69

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_64

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-array v4, v1, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const-string v0, "PPSWebViewClient"

    const-string v6, "onPageFinished, load finish time is: %d"

    invoke-static {v0, v6, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-wide v6, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->j:J

    sub-long/2addr v2, v6

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v2, v1, v5

    const-string v2, "onPageFinished, load time is: %d"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_64
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->e:Lcom/huawei/openalliance/ad/ppskit/sv;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/sv;->b()V

    :cond_69
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->g:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_70

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    :cond_70
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_77

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    :cond_77
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .registers 9

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ip;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->j:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "PPSWebViewClient"

    const-string v4, "onPageFinished, load start time is: %d"

    invoke-static {v1, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_25

    goto :goto_85

    :cond_25
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->h:Lcom/huawei/openalliance/ad/ppskit/yq;

    if-eqz v2, :cond_2c

    invoke-interface {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/yq;->b(Ljava/lang/String;)V

    :cond_2c
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    if-eqz v2, :cond_5c

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_5c

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->C(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->e:Lcom/huawei/openalliance/ad/ppskit/sv;

    if-eqz p1, :cond_54

    const-string p1, "url is blocked"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->e:Lcom/huawei/openalliance/ad/ppskit/sv;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/sv;->c()V

    :cond_54
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->h:Lcom/huawei/openalliance/ad/ppskit/yq;

    if-eqz p1, :cond_85

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/yq;->j()V

    return-void

    :cond_5c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->g:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_63

    invoke-virtual {v0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    :cond_63
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_6b

    invoke-virtual {v0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    return-void

    :cond_6b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->d:Landroid/view/View;

    if-eqz p1, :cond_85

    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->i:Z

    if-eqz p1, :cond_7e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->d:Landroid/view/View;

    check-cast p1, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;

    invoke-virtual {p1, v3}, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;->setProgress(I)V

    return-void

    :cond_7e
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->d:Landroid/view/View;

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/HiProgressBar;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/HiProgressBar;->a()V

    :cond_85
    :goto_85
    return-void
.end method

.method public onReceivedClientCertRequest(Landroid/webkit/WebView;Landroid/webkit/ClientCertRequest;)V
    .registers 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->onReceivedClientCertRequest(Landroid/webkit/WebView;Landroid/webkit/ClientCertRequest;)V

    return-void

    :cond_8
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onReceivedClientCertRequest(Landroid/webkit/WebView;Landroid/webkit/ClientCertRequest;)V

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .registers 9

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p3, v1, v0

    const-string v2, "PPSWebViewClient"

    const-string v3, "onReceivedError, errorCode: %d description: %s"

    invoke-static {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/k;->b(Landroid/webkit/WebView;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v1, :cond_1f

    invoke-virtual {v1, p1, p2, p3, p4}, Landroid/webkit/WebViewClient;->onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_22

    :cond_1f
    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Landroid/webkit/WebView;Z)V

    :goto_22
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/k$1;

    invoke-direct {p1, p0, p4, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/k$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/k;Ljava/lang/String;ILjava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .registers 7
    .annotation build Landroid/annotation/TargetApi;
        value = 0x17
    .end annotation

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onReceivedError, isForMainFrame:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", description:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Landroid/webkit/WebResourceError;->getDescription()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PPSWebViewClient"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_28

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/k;->b(Landroid/webkit/WebView;)V

    :cond_28
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v1, :cond_30

    invoke-virtual {v1, p1, p2, p3}, Landroid/webkit/WebViewClient;->onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V

    goto :goto_39

    :cond_30
    if-eqz v0, :cond_36

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Landroid/webkit/WebView;Z)V

    goto :goto_39

    :cond_36
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V

    :goto_39
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/k$2;

    invoke-direct {p1, p0, p2, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/views/k$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/k;Landroid/webkit/WebResourceRequest;ZLandroid/webkit/WebResourceError;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onReceivedHttpAuthRequest(Landroid/webkit/WebView;Landroid/webkit/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/webkit/WebViewClient;->onReceivedHttpAuthRequest(Landroid/webkit/WebView;Landroid/webkit/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_8
    invoke-super {p0, p1, p2, p3, p4}, Landroid/webkit/WebViewClient;->onReceivedHttpAuthRequest(Landroid/webkit/WebView;Landroid/webkit/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onReceivedHttpError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceResponse;)V
    .registers 7
    .annotation build Landroid/annotation/TargetApi;
        value = 0x17
    .end annotation

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onReceivedHttpError, isForMainFrame:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", ReasonPhrase:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Landroid/webkit/WebResourceResponse;->getReasonPhrase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PPSWebViewClient"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_28

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/k;->b(Landroid/webkit/WebView;)V

    :cond_28
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v1, :cond_30

    invoke-virtual {v1, p1, p2, p3}, Landroid/webkit/WebViewClient;->onReceivedHttpError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceResponse;)V

    goto :goto_39

    :cond_30
    if-eqz v0, :cond_36

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Landroid/webkit/WebView;Z)V

    goto :goto_39

    :cond_36
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onReceivedHttpError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceResponse;)V

    :goto_39
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/k$3;

    invoke-direct {p1, p0, p2, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/views/k$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/k;Landroid/webkit/WebResourceRequest;ZLandroid/webkit/WebResourceResponse;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onReceivedLoginRequest(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/webkit/WebViewClient;->onReceivedLoginRequest(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_8
    invoke-super {p0, p1, p2, p3, p4}, Landroid/webkit/WebViewClient;->onReceivedLoginRequest(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onScaleChanged(Landroid/webkit/WebView;FF)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onScaleChanged(Landroid/webkit/WebView;FF)V

    return-void

    :cond_8
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onScaleChanged(Landroid/webkit/WebView;FF)V

    return-void
.end method

.method public onTooManyRedirects(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onTooManyRedirects(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V

    return-void

    :cond_8
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onTooManyRedirects(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V

    return-void
.end method

.method public onUnhandledKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->onUnhandledKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)V

    return-void

    :cond_8
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onUnhandledKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)V

    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .registers 11
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const/4 v2, 0x1

    aput-object v3, v4, v2

    const-string v3, "PPSWebViewClient"

    const-string v6, "url is : %s, diskCache url is : %s"

    invoke-static {v3, v6, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_82

    if-nez v4, :cond_31

    goto :goto_82

    :cond_31
    :try_start_31
    invoke-direct {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v6

    invoke-virtual {v6, v4, v1}, Lcom/huawei/openalliance/ad/ppskit/ip;->f(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_55

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dt;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_55

    const-string v1, "exist cacheFile. url: %s"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-array v7, v2, [Ljava/lang/Object;

    aput-object v6, v7, v5

    invoke-static {v3, v1, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0, v4, v0}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    :catch_53
    move-exception v0

    goto :goto_63

    :cond_55
    const-string v1, "not exist cacheFile. url: %s"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-array v4, v2, [Ljava/lang/Object;

    aput-object v0, v4, v5

    invoke-static {v3, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_62
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_62} :catch_53

    goto :goto_74

    :goto_63
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    aput-object v0, v1, v5

    const-string v0, "Read cache file met error: %s"

    invoke-static {v3, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_74
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_7d

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    :cond_7d
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    :cond_82
    :goto_82
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .registers 10

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v2, v3, v1

    const-string v2, "PPSWebViewClient"

    const-string v5, "url is : %s, diskCache url is : %s"

    invoke-static {v2, v5, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_7a

    if-nez v3, :cond_29

    goto :goto_7a

    :cond_29
    :try_start_29
    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v5

    invoke-virtual {v5, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->f(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4d

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dt;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4d

    const-string v0, "exist cacheFile. url: %s"

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-array v6, v1, [Ljava/lang/Object;

    aput-object v5, v6, v4

    invoke-static {v2, v0, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0, v3, p2}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    :catch_4b
    move-exception v0

    goto :goto_5b

    :cond_4d
    const-string v0, "not exist cacheFile. url: %s"

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-array v5, v1, [Ljava/lang/Object;

    aput-object v3, v5, v4

    invoke-static {v2, v0, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_5a} :catch_4b

    goto :goto_6c

    :goto_5b
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v4

    const-string v0, "Read cache file met error: %s"

    invoke-static {v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_6c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_75

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    :cond_75
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    :cond_7a
    :goto_7a
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1
.end method

.method public shouldOverrideKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_9
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .registers 6
    .annotation build Landroid/annotation/TargetApi;
        value = 0x18
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->h:Lcom/huawei/openalliance/ad/ppskit/yq;

    const/4 v1, 0x1

    if-eqz v0, :cond_2d

    if-eqz p2, :cond_2d

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_2d

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_20

    return v1

    :cond_20
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->h:Lcom/huawei/openalliance/ad/ppskit/yq;

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/yq;->b(Ljava/lang/String;)V

    :cond_2d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->g:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_47

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v2, :cond_47

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z

    move-result v0

    if-nez v0, :cond_46

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z

    move-result p1

    if-eqz p1, :cond_44

    goto :goto_46

    :cond_44
    const/4 p1, 0x0

    return p1

    :cond_46
    :goto_46
    return v1

    :cond_47
    if-eqz v0, :cond_4e

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z

    move-result p1

    return p1

    :cond_4e
    if-eqz p2, :cond_5f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->e:Lcom/huawei/openalliance/ad/ppskit/sv;

    if-eqz v0, :cond_5f

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/sv;->a(Landroid/webkit/WebView;Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_5f

    return v1

    :cond_5f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_68

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z

    move-result p1

    return p1

    :cond_68
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z

    move-result p1

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->h:Lcom/huawei/openalliance/ad/ppskit/yq;

    const/4 v1, 0x1

    if-eqz v0, :cond_15

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_10

    return v1

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->h:Lcom/huawei/openalliance/ad/ppskit/yq;

    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/yq;->b(Ljava/lang/String;)V

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->g:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_2f

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v2, :cond_2f

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2c

    goto :goto_2e

    :cond_2c
    const/4 p1, 0x0

    return p1

    :cond_2e
    :goto_2e
    return v1

    :cond_2f
    if-eqz v0, :cond_36

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_36
    :try_start_36
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->e:Lcom/huawei/openalliance/ad/ppskit/sv;

    if-eqz v0, :cond_4c

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/sv;->a(Landroid/webkit/WebView;Landroid/net/Uri;)Z

    move-result v0
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_42} :catch_45

    if-eqz v0, :cond_4c

    return v1

    :catch_45
    const-string v0, "PPSWebViewClient"

    const-string v1, "shouldOverrideUrlLoading Exception"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k;->f:Landroid/webkit/WebViewClient;

    if-eqz v0, :cond_55

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_55
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.k.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.k$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/k$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:I

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/views/k;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/k;Ljava/lang/String;ILjava/lang/String;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$1;->d:Lcom/huawei/openalliance/ad/ppskit/views/k;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$1;->a:Ljava/lang/String;

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$1;->b:I

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$1;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$1;->d:Lcom/huawei/openalliance/ad/ppskit/views/k;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Lcom/huawei/openalliance/ad/ppskit/views/k;)Lcom/huawei/openalliance/ad/ppskit/yq;

    move-result-object v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$1;->d:Lcom/huawei/openalliance/ad/ppskit/views/k;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Lcom/huawei/openalliance/ad/ppskit/views/k;)Lcom/huawei/openalliance/ad/ppskit/yq;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$1;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mainframe:true, errorCode:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$1;->b:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", desc:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$1;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "onReceivedError"

    invoke-interface {v0, v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/yq;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2f
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.k.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.k$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/k$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/webkit/WebResourceRequest;

.field final synthetic b:Z

.field final synthetic c:Landroid/webkit/WebResourceError;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/views/k;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/k;Landroid/webkit/WebResourceRequest;ZLandroid/webkit/WebResourceError;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$2;->d:Lcom/huawei/openalliance/ad/ppskit/views/k;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$2;->a:Landroid/webkit/WebResourceRequest;

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$2;->b:Z

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$2;->c:Landroid/webkit/WebResourceError;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$2;->d:Lcom/huawei/openalliance/ad/ppskit/views/k;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Lcom/huawei/openalliance/ad/ppskit/views/k;)Lcom/huawei/openalliance/ad/ppskit/yq;

    move-result-object v0

    if-eqz v0, :cond_51

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$2;->d:Lcom/huawei/openalliance/ad/ppskit/views/k;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Lcom/huawei/openalliance/ad/ppskit/views/k;)Lcom/huawei/openalliance/ad/ppskit/yq;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$2;->a:Landroid/webkit/WebResourceRequest;

    invoke-interface {v1}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mainframe:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$2;->b:Z

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", errorCode:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$2;->c:Landroid/webkit/WebResourceError;

    invoke-virtual {v3}, Landroid/webkit/WebResourceError;->getErrorCode()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", desc:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$2;->c:Landroid/webkit/WebResourceError;

    invoke-virtual {v3}, Landroid/webkit/WebResourceError;->getDescription()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "onReceivedError"

    invoke-interface {v0, v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/yq;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_51
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.k.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.views.k$3)
.class Lcom/huawei/openalliance/ad/ppskit/views/k$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/webkit/WebResourceRequest;

.field final synthetic b:Z

.field final synthetic c:Landroid/webkit/WebResourceResponse;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/views/k;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/k;Landroid/webkit/WebResourceRequest;ZLandroid/webkit/WebResourceResponse;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$3;->d:Lcom/huawei/openalliance/ad/ppskit/views/k;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$3;->a:Landroid/webkit/WebResourceRequest;

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$3;->b:Z

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$3;->c:Landroid/webkit/WebResourceResponse;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$3;->d:Lcom/huawei/openalliance/ad/ppskit/views/k;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Lcom/huawei/openalliance/ad/ppskit/views/k;)Lcom/huawei/openalliance/ad/ppskit/yq;

    move-result-object v0

    if-eqz v0, :cond_4d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$3;->d:Lcom/huawei/openalliance/ad/ppskit/views/k;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Lcom/huawei/openalliance/ad/ppskit/views/k;)Lcom/huawei/openalliance/ad/ppskit/yq;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$3;->a:Landroid/webkit/WebResourceRequest;

    invoke-interface {v1}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mainframe:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$3;->b:Z

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", statusCode:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$3;->c:Landroid/webkit/WebResourceResponse;

    invoke-virtual {v3}, Landroid/webkit/WebResourceResponse;->getStatusCode()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", reasonPhrase:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$3;->c:Landroid/webkit/WebResourceResponse;

    invoke-virtual {v3}, Landroid/webkit/WebResourceResponse;->getReasonPhrase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "onReceivedHttpError"

    invoke-interface {v0, v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/yq;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4d
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.k.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.views.k$4)
.class Lcom/huawei/openalliance/ad/ppskit/views/k$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/net/http/SslError;

.field final synthetic b:Z

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/views/k;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/k;Landroid/net/http/SslError;Z)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$4;->c:Lcom/huawei/openalliance/ad/ppskit/views/k;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$4;->a:Landroid/net/http/SslError;

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$4;->b:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$4;->c:Lcom/huawei/openalliance/ad/ppskit/views/k;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Lcom/huawei/openalliance/ad/ppskit/views/k;)Lcom/huawei/openalliance/ad/ppskit/yq;

    move-result-object v0

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$4;->c:Lcom/huawei/openalliance/ad/ppskit/views/k;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Lcom/huawei/openalliance/ad/ppskit/views/k;)Lcom/huawei/openalliance/ad/ppskit/yq;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$4;->a:Landroid/net/http/SslError;

    invoke-virtual {v1}, Landroid/net/http/SslError;->getUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mainframe:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$4;->b:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", SSL error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/k$4;->a:Landroid/net/http/SslError;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "onReceivedSslError"

    invoke-interface {v0, v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/yq;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_37
    return-void
.end method
