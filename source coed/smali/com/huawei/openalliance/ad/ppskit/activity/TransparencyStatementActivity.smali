###### Class com.huawei.openalliance.ad.ppskit.activity.TransparencyStatementActivity (com.huawei.openalliance.ad.ppskit.activity.TransparencyStatementActivity)
.class public Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;
.super Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$a;


# static fields
.field private static final a:Ljava/lang/String; = "Transparency"

.field private static final b:J = 0x2710L


# instance fields
.field private c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

.field private d:Landroid/widget/TextView;

.field private e:Z

.field private f:I

.field private g:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->e:Z

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->f:I

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;)Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    return-object p0
.end method

.method private a(Landroid/app/ActionBar;)V
    .registers 8
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d001d

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0x8

    :try_start_10
    invoke-virtual {p1, v1}, Landroid/app/ActionBar;->setDisplayShowCustomEnabled(Z)V

    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setCustomView(Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/widget/Toolbar;

    if-eqz v1, :cond_2c

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0600f3

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/view/View;->setBackgroundColor(I)V
    :try_end_2c
    .catchall {:try_start_10 .. :try_end_2c} :catchall_33

    :cond_2c
    :goto_2c
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p1, v2}, Landroid/app/ActionBar;->setDisplayShowCustomEnabled(Z)V

    return-void

    :catchall_33
    :try_start_33
    const-string v1, "Transparency"

    const-string v4, "setCustomToolBar error."

    invoke-static {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3a
    .catchall {:try_start_33 .. :try_end_3a} :catchall_3b

    goto :goto_2c

    :catchall_3b
    move-exception v1

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p1, v2}, Landroid/app/ActionBar;->setDisplayShowCustomEnabled(Z)V

    throw v1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->a(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;)Landroid/widget/TextView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->d:Landroid/widget/TextView;

    return-object p0
.end method

.method private b(I)V
    .registers 3
    .annotation build Landroid/annotation/TargetApi;
        value = 0x1d
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-nez v0, :cond_b

    goto :goto_1b

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    if-eqz v0, :cond_1a

    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setForceDark(I)V

    :cond_1a
    return-void

    :cond_1b
    :goto_1b
    const-string p1, "Transparency"

    const-string v0, "webView is null"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->e:Z

    return p0
.end method

.method private h()V
    .registers 4

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->e:Z

    if-nez v1, :cond_24

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->l()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0600f3

    :goto_1c
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    return-void

    :cond_24
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0600d5

    goto :goto_1c
.end method

.method private i()V
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->e:Z

    if-eqz v0, :cond_8

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->j()V

    return-void

    :cond_8
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->k()V

    return-void
.end method

.method private j()V
    .registers 3

    const v0, 0x7f0a139d

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->d:Landroid/widget/TextView;

    if-nez v0, :cond_15

    const-string v0, "Transparency"

    const-string v1, "get text view failed"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_15
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->g()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->d:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private k()V
    .registers 3

    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->l()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->a(Landroid/app/ActionBar;)V

    :cond_17
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->g()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setTitle(I)V

    return-void
.end method

.method private l()Z
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method private m()V
    .registers 5

    const v0, 0x7f0a13a2

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    const-string v1, "Transparency"

    if-nez v0, :cond_15

    const-string v0, "get webview error."

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_15
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$b;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;)V

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->setOnLoadFinishedListener(Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView$a;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->e:Z

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->setProcessBarNeedHide(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->c:Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$a;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$a;-><init>(Landroid/content/Context;)V

    const-string v3, "HwPPSTransparency"

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->a(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-nez v0, :cond_41

    const-string v0, "resources is null"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_41
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method private p()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->g:Ljava/lang/String;

    if-nez v0, :cond_a

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->q()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->g:Ljava/lang/String;

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->g:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->a(Ljava/lang/String;)V

    return-void
.end method

.method private q()Ljava/lang/String;
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;-><init>(Landroid/content/Intent;)V

    const-string v1, "dsa_url"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "Transparency"

    const-string v3, "statement url:%s"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

.method private r()V
    .registers 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->e:Z

    if-nez v0, :cond_4a

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->l()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_4a

    :cond_b
    :try_start_b
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    const/high16 v1, 0x8000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lga/a;->emui_color_subbg:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lga/a;->emui_color_subbg:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V
    :try_end_33
    .catchall {:try_start_b .. :try_end_33} :catchall_34

    return-void

    :catchall_34
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "Transparency"

    const-string v2, "setStatusAndNavigationBarColor error. %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4a
    :goto_4a
    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    const-string v0, "initLayout"

    const-string v1, "Transparency"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_7
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->h()V

    const v0, 0x7f0d01c6

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_11

    goto :goto_16

    :catchall_11
    const-string v0, "set content view error"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_16
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->r()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->i()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->m()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->p()V

    return-void
.end method

.method public a(I)V
    .registers 3

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->f:I

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->e:Z

    if-eqz v0, :cond_10

    if-nez p1, :cond_10

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$2;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_10
    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    const-string v0, "Transparency"

    return-object v0
.end method

.method public g()I
    .registers 2

    const v0, 0x7f130231

    return v0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 5

    if-nez p1, :cond_3

    goto :goto_c

    :cond_3
    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_d

    :goto_c
    return-void

    :cond_d
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->e:Z

    const/4 v1, 0x2

    if-eqz v0, :cond_16

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->b(I)V

    return-void

    :cond_16
    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "currentNightMode="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Transparency"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x20

    if-ne v0, p1, :cond_35

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->b(I)V

    return-void

    :cond_35
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->b(I)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->e:Z

    if-eqz v0, :cond_e

    const v0, 0x7f14018e

    invoke-virtual {p0, v0}, Landroid/content/Context;->setTheme(I)V

    :cond_e
    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 4

    :try_start_0
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_10

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onBackPressed()V

    const/4 p1, 0x1

    return p1

    :catchall_e
    move-exception p1

    goto :goto_15

    :cond_10
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_e

    return p1

    :goto_15
    const-string v0, "Transparency"

    const-string v1, "onOptionsItemSelected ex: "

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public onResume()V
    .registers 3

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onResume()V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->f:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_d

    const/4 v1, -0x2

    if-ne v0, v1, :cond_c

    goto :goto_d

    :cond_c
    return-void

    :cond_d
    :goto_d
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->p()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.TransparencyStatementActivity.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.activity.TransparencyStatementActivity$1)
.class Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$1;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$1;->b:Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$1;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$1;->b:Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;)Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$1;->b:Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;)Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$1;->a:Ljava/lang/String;

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureWebView;->a(Ljava/lang/String;J)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.TransparencyStatementActivity.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.activity.TransparencyStatementActivity$2)
.class Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->b(Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->b(Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_12
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.TransparencyStatementActivity.a (com.huawei.openalliance.ad.ppskit.activity.TransparencyStatementActivity$a)
.class public Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private final a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$a;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getDeviceType()I
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->c()I

    move-result v0

    return v0
.end method

.method public isDarkMode()Z
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->s(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.TransparencyStatementActivity.b (com.huawei.openalliance.ad.ppskit.activity.TransparencyStatementActivity$b)
.class Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$b;
.super Lcom/huawei/openalliance/ad/ppskit/views/web/f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$b;->a:Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/f;-><init>()V

    return-void
.end method

.method private a(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .registers 4

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$b;->a:Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->c(Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;)Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$b;->a:Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_17
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$b;->b(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_22
    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$b;->c(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private b(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .registers 3

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/w;->a(Landroid/content/Context;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method private c(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .registers 4

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v0, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 p2, 0x10000000

    invoke-virtual {v0, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/content/Context;Landroid/content/Intent;)V

    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .registers 6
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "Transparency"

    const-string v2, "WebResourceRequest url=%s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$b;->a(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/activity/TransparencyStatementActivity$b;->a(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
