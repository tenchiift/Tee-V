###### Class com.huawei.openalliance.ad.ppskit.views.web.PureWebView (com.huawei.openalliance.ad.ppskit.views.web.PureWebView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;
.super Landroid/widget/RelativeLayout;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$a;
.implements Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$b;
.implements Lcom/huawei/openalliance/ad/ppskit/yk;


# static fields
.field private static final a:Ljava/lang/String; = "PureWebView"


# instance fields
.field private b:Landroid/widget/ProgressBar;

.field private c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

.field private d:Landroid/webkit/WebView;

.field private e:Ljava/lang/String;

.field private f:Lcom/huawei/openalliance/ad/ppskit/sv;

.field private g:Lcom/huawei/openalliance/ad/ppskit/views/web/e;

.field private h:Landroid/os/Handler;

.field private i:J

.field private j:Z

.field private k:I

.field private l:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$a;

.field private final m:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->j:Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->m:Ljava/lang/Runnable;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->j:Z

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->m:Ljava/lang/Runnable;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->j:Z

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->m:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->j:Z

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->m:Ljava/lang/Runnable;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->k:I

    return p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->e:Ljava/lang/String;

    return-object p1
.end method

.method private a(I)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleProgressChanged:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PureWebView"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->k:I

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->j:Z

    if-eqz v0, :cond_1a

    goto :goto_39

    :cond_1a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->b:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_39

    const/16 v1, 0x64

    const/16 v2, 0x8

    if-ne p1, v1, :cond_28

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_28
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-ne v0, v2, :cond_34

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->b:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_34
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->b:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_39
    :goto_39
    return-void
.end method

.method private a(J)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->h:Landroid/os/Handler;

    if-nez v0, :cond_f

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->h:Landroid/os/Handler;

    :cond_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->m:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->m:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 4

    const v0, 0x7f0d01aa

    invoke-static {p1, v0, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const v0, 0x7f0a05a0

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->d:Landroid/webkit/WebView;

    const v0, 0x7f0a139e

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->b:Landroid/widget/ProgressBar;

    const v0, 0x7f0a1137

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    if-eqz v0, :cond_3c

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->setState(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->setOnEmptyClickListener(Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$b;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->setOnConfigurationChangedListener(Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$a;)V

    :cond_3c
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sl;

    invoke-direct {v0, p1, p0}, Lcom/huawei/openalliance/ad/ppskit/sl;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/yq;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->f:Lcom/huawei/openalliance/ad/ppskit/sv;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->d:Landroid/webkit/WebView;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$b;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$1;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->d:Landroid/webkit/WebView;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/web/e;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/e;-><init>(Lcom/huawei/openalliance/ad/ppskit/yk;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->g:Lcom/huawei/openalliance/ad/ppskit/views/web/e;

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->g:Lcom/huawei/openalliance/ad/ppskit/views/web/e;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->f:Lcom/huawei/openalliance/ad/ppskit/sv;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->a(Lcom/huawei/openalliance/ad/ppskit/sv;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->a(I)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;Ljava/lang/String;J)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->b(Ljava/lang/String;J)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;)Landroid/webkit/WebView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->d:Landroid/webkit/WebView;

    return-object p0
.end method

.method private b(Ljava/lang/String;J)V
    .registers 7

    const-string v0, "PureWebView"

    const-string v1, "startLoad"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->k:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    if-eqz v0, :cond_12

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->setState(I)V

    :cond_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->d:Landroid/webkit/WebView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-lez v2, :cond_21

    invoke-direct {p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->a(J)V

    :cond_21
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->f:Lcom/huawei/openalliance/ad/ppskit/sv;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object p3

    invoke-interface {p2, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/sv;->a(Ljava/lang/String;Landroid/webkit/WebView;)V

    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->i:J

    return-wide v0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;)Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    return-object p0
.end method


# virtual methods
.method public a()V
    .registers 7

    const-string v0, "showPageFinishPage"

    const-string v1, "PureWebView"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    if-nez v0, :cond_c

    goto :goto_49

    :cond_c
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->getCurrentState()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const-string v2, "state:%s"

    invoke-static {v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->getCurrentState()I

    move-result v1

    if-ne v1, v3, :cond_42

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->e(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_42

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    invoke-virtual {v1, v5}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->setState(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->d:Landroid/webkit/WebView;

    if-eqz v1, :cond_42

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->d:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    :cond_42
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->l:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$a;

    if-eqz v1, :cond_49

    invoke-interface {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$a;->a(I)V

    :cond_49
    :goto_49
    return-void
.end method

.method public a(Landroid/view/View;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;Landroid/view/View;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;)V
    .registers 4

    if-eqz p1, :cond_17

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->d:Landroid/webkit/WebView;

    if-nez v0, :cond_7

    goto :goto_17

    :cond_7
    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_14

    goto :goto_17

    :cond_14
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_17
    :goto_17
    return-void
.end method

.method public a(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->f:Lcom/huawei/openalliance/ad/ppskit/sv;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object v1

    invoke-interface {v0, p1, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/sv;->a(Ljava/lang/Object;Ljava/lang/String;Landroid/webkit/WebView;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 4

    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->a(Ljava/lang/String;J)V

    return-void
.end method

.method public a(Ljava/lang/String;J)V
    .registers 5

    iput-wide p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->i:J

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$3;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;Ljava/lang/String;J)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    return-void
.end method

.method public b()V
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dt;->a(Landroid/webkit/WebView;)V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->e:Ljava/lang/String;

    return-void
.end method

.method public getCurrentPageUrl()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->e:Ljava/lang/String;

    return-object v0
.end method

.method public getWebView()Landroid/webkit/WebView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->d:Landroid/webkit/WebView;

    return-object v0
.end method

.method public i()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->e(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    const/4 v1, -0x2

    :goto_12
    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->setState(I)V

    return-void

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    const/4 v1, -0x1

    goto :goto_12
.end method

.method public j()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->d:Landroid/webkit/WebView;

    if-eqz v0, :cond_9

    const-string v1, "about:blank"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->b:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_12

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_12
    return-void
.end method

.method public setOnLoadFinishedListener(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->l:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$a;

    return-void
.end method

.method public setProcessBarNeedHide(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->j:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->b:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_f

    if-eqz p1, :cond_b

    const/16 p1, 0x8

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_f
    return-void
.end method

.method public setWebViewClient(Landroid/webkit/WebViewClient;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->g:Lcom/huawei/openalliance/ad/ppskit/views/web/e;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/e;->a(Landroid/webkit/WebViewClient;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.PureWebView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.web.PureWebView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->a(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;)I

    move-result v0

    const/16 v1, 0x64

    if-ge v0, v1, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->i()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->b(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    :cond_18
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.PureWebView.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.web.PureWebView$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/view/View;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;Landroid/view/View;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$2;->b:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$2;->a:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$2;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0a0ede

    if-ne v0, v1, :cond_15

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$2;->b:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->r(Landroid/content/Context;)V

    return-void

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$2;->b:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$2;->b:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->getCurrentPageUrl()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$2;->b:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->c(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->a(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;Ljava/lang/String;J)V

    return-void

    :cond_31
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$2;->b:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->d(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;)Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    move-result-object v0

    if-eqz v0, :cond_43

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$2;->b:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->d(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;)Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    move-result-object v0

    const/4 v1, -0x2

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->setState(I)V

    :cond_43
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.PureWebView.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.views.web.PureWebView$3)
.class Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$3;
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

.field final synthetic b:J

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;Ljava/lang/String;J)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$3;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$3;->a:Ljava/lang/String;

    iput-wide p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$3;->b:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$3;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$3;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->a(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$3;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->b()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$3;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$3;->a:Ljava/lang/String;

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$3;->b:J

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->a(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;Ljava/lang/String;J)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.PureWebView.a (com.huawei.openalliance.ad.ppskit.views.web.PureWebView$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(I)V
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.PureWebView.b (com.huawei.openalliance.ad.ppskit.views.web.PureWebView$b)
.class Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$b;
.super Landroid/webkit/WebChromeClient;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$b;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;)V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$b;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->a(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;I)V

    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onProgressChanged(Landroid/webkit/WebView;I)V

    return-void
.end method

.method public onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method
