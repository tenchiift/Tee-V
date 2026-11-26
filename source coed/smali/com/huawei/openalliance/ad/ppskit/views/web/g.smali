###### Class com.huawei.openalliance.ad.ppskit.views.web.g (com.huawei.openalliance.ad.ppskit.views.web.g)
.class public Lcom/huawei/openalliance/ad/ppskit/views/web/g;
.super Lcom/huawei/openalliance/ad/ppskit/views/web/f;


# static fields
.field private static final a:Ljava/lang/String; = "g"

.field private static final b:Ljava/lang/String; = "com.huawei.systemmanager"

.field private static final c:Ljava/lang/String; = "com.hihonor.systemmanager"

.field private static final d:Ljava/lang/String; = "com.huawei.dataprivacycenter.MainActivity"


# instance fields
.field private e:Landroid/view/View;

.field private f:Lcom/huawei/openalliance/ad/ppskit/views/web/b;

.field private g:Z


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/web/b;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/f;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->g:Z

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->f:Lcom/huawei/openalliance/ad/ppskit/views/web/b;

    return-void
.end method

.method private a()V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->a:Ljava/lang/String;

    const-string v1, "onPageFinished"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->f:Lcom/huawei/openalliance/ad/ppskit/views/web/b;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/b;->c()V

    return-void
.end method

.method private a(Ljava/lang/String;)Z
    .registers 7

    const-string v0, "com.huawei.systemmanager"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->f:Lcom/huawei/openalliance/ad/ppskit/views/web/b;

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/views/web/b;->a()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_98

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_98

    const-string v3, "oobe://more"

    invoke-static {p1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_47

    :try_start_1a
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_23} :catch_2b

    const-string v3, "com.huawei.dataprivacycenter.MainActivity"

    if-eqz v2, :cond_2d

    :goto_27
    :try_start_27
    invoke-virtual {p1, v0, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_30

    :catch_2b
    move-exception p1

    goto :goto_39

    :cond_2d
    const-string v0, "com.hihonor.systemmanager"

    goto :goto_27

    :goto_30
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/aw;->ko:Landroid/content/ClipData;

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    invoke-virtual {v1, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_38} :catch_2b

    goto :goto_46

    :goto_39
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->a:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_46
    return v4

    :cond_47
    const-string v0, "http"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_98

    :try_start_4f
    invoke-static {p1, v4}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "android.intent.category.BROWSABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_6c

    const v0, 0x8000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    goto :goto_6c

    :catch_6a
    move-exception p1

    goto :goto_8a

    :cond_6c
    :goto_6c
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setSelector(Landroid/content/Intent;)V

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p1, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_97

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/aw;->ko:Landroid/content/ClipData;

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    invoke-virtual {v1, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_89
    .catch Ljava/net/URISyntaxException; {:try_start_4f .. :try_end_89} :catch_6a

    goto :goto_97

    :goto_8a
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->a:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_97
    :goto_97
    return v4

    :cond_98
    return v2
.end method

.method private b(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->f:Lcom/huawei/openalliance/ad/ppskit/views/web/b;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/b;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/w;->a(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Z)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->e:Landroid/view/View;

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->g:Z

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c()Z

    move-result v0

    if-eqz v0, :cond_1d

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->a:Ljava/lang/String;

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

.method public a(Landroid/webkit/WebView;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->a:Ljava/lang/String;

    const-string v1, "onReceivedError"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->f:Lcom/huawei/openalliance/ad/ppskit/views/web/b;

    if-eqz v0, :cond_1e

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/b;->a()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_17

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_3a

    :cond_17
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->C(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_3a

    :cond_1e
    const-string v0, "about:blank"

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->e:Landroid/view/View;

    if-eqz p1, :cond_33

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_33

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->e:Landroid/view/View;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_33
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->f:Lcom/huawei/openalliance/ad/ppskit/views/web/b;

    if-eqz p1, :cond_3a

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/b;->b()V

    :cond_3a
    :goto_3a
    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->e:Landroid/view/View;

    if-eqz p1, :cond_1e

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->g:Z

    const/16 p2, 0x64

    if-eqz p1, :cond_17

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->e:Landroid/view/View;

    check-cast p1, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;->setProgress(IZ)V

    goto :goto_1e

    :cond_17
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->e:Landroid/view/View;

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/HiProgressBar;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/HiProgressBar;->setProgress(I)V

    :cond_1e
    :goto_1e
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->a()V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .registers 5

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->a:Ljava/lang/String;

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p2, p3, v0

    const-string p2, "onPageStarted url=%s"

    invoke-static {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->e:Landroid/view/View;

    if-eqz p1, :cond_14

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_14
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .registers 6

    invoke-super {p0, p1, p2, p3, p4}, Landroid/webkit/WebViewClient;->onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V

    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->a:Ljava/lang/String;

    const/4 p4, 0x1

    new-array p4, p4, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p3, p4, v0

    const-string p3, "onReceivedError description:%s"

    invoke-static {p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->a(Landroid/webkit/WebView;)V

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .registers 6
    .annotation build Landroid/annotation/TargetApi;
        value = 0x17
    .end annotation

    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V

    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->a:Ljava/lang/String;

    invoke-virtual {p3}, Landroid/webkit/WebResourceError;->getDescription()Ljava/lang/CharSequence;

    move-result-object p3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p3, v0, v1

    const-string p3, "onReceivedError error:%s"

    invoke-static {p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->a(Landroid/webkit/WebView;)V

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .registers 7
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->a:Ljava/lang/String;

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "WebResourceRequest url=%s"

    invoke-static {p1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->a(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_26

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->b(Ljava/lang/String;)V

    :cond_26
    return v1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .registers 6

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->a:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const-string v2, "shouldOverrideUrlLoading url=%s"

    invoke-static {p1, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->a(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_16

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->b(Ljava/lang/String;)V

    :cond_16
    return v0
.end method
