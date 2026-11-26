###### Class com.huawei.opendevice.open.BaseWebActivity (com.huawei.opendevice.open.BaseWebActivity)
.class public abstract Lcom/huawei/opendevice/open/BaseWebActivity;
.super Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$a;
.implements Lcom/huawei/openalliance/ad/ppskit/views/web/b;
.implements Lha/a0;


# instance fields
.field public X:Z

.field public Y:Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;

.field public Z:Landroid/webkit/WebView;

.field public a0:Landroid/view/View;

.field public b0:Landroid/view/View;

.field public c0:Ljava/lang/String;

.field public final d0:Lcom/huawei/opendevice/open/BaseWebActivity$f;

.field public e0:Z

.field public f0:Z

.field public g0:Z

.field public h0:Z

.field public i0:Z

.field public j0:Lcom/huawei/openalliance/ad/ppskit/utils/ci;

.field public final k0:Lha/z;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;-><init>()V

    new-instance v0, Lcom/huawei/opendevice/open/BaseWebActivity$f;

    invoke-direct {v0, p0}, Lcom/huawei/opendevice/open/BaseWebActivity$f;-><init>(Lcom/huawei/opendevice/open/BaseWebActivity;)V

    iput-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->d0:Lcom/huawei/opendevice/open/BaseWebActivity$f;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->e0:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->f0:Z

    iput-boolean v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->g0:Z

    iput-boolean v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->h0:Z

    iput-boolean v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->i0:Z

    new-instance v0, Lha/z;

    invoke-direct {v0}, Lha/z;-><init>()V

    iput-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->k0:Lha/z;

    return-void
.end method

.method public static c(Lcom/huawei/opendevice/open/BaseWebActivity;)V
    .registers 4

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    :try_start_8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "layoutInDisplayCutoutMode"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_1e

    return-void

    :catchall_1e
    const-string p0, "BaseWebActivity"

    const-string v0, "setLayoutMode error"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public Q()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final R()V
    .registers 7

    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->b()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1a

    if-eqz v0, :cond_4e

    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    goto :goto_4e

    :cond_1a
    if-eqz v0, :cond_4e

    invoke-virtual {v0, v3}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    iget-boolean v1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->e0:Z

    if-nez v1, :cond_32

    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v4, 0x7f0d001c

    :goto_2a
    invoke-virtual {v1, v4, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/huawei/opendevice/open/BaseWebActivity;->b(Landroid/app/ActionBar;Landroid/view/View;)V

    goto :goto_4e

    :cond_32
    iget-boolean v1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->h0:Z

    if-eqz v1, :cond_41

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/app/Activity;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v4, 0x7f0d001d

    goto :goto_2a

    :cond_41
    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseWebActivity;->d()I

    move-result v1

    if-eqz v1, :cond_4e

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseWebActivity;->d()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setTitle(I)V

    :cond_4e
    :goto_4e
    const v0, 0x7f0a059f

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->a0:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setFitsSystemWindows(Z)V

    const v0, 0x7f0a05a0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/webkit/WebView;

    iput-object v1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Z:Landroid/webkit/WebView;

    iget-boolean v1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->i0:Z

    if-eqz v1, :cond_8a

    new-instance v1, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;

    sget v4, Lga/c;->Widget_Emui_HwProgressBar_Horizontal:I

    invoke-direct {v1, p0, v2, v4}, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->b0:Landroid/view/View;

    move-object v2, v1

    check-cast v2, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v4, Lga/b;->hwprogressbar_horizontal_emui:I

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->b0:Landroid/view/View;

    check-cast v1, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;

    invoke-virtual {v1, v3}, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;->setFlickerEnable(Z)V

    goto :goto_91

    :cond_8a
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/HiProgressBar;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/HiProgressBar;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->b0:Landroid/view/View;

    :goto_91
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v2

    const/4 v4, -0x1

    invoke-direct {v1, v4, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->a0:Landroid/view/View;

    check-cast v0, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->b0:Landroid/view/View;

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Z:Landroid/webkit/WebView;

    if-nez v0, :cond_b0

    goto :goto_b3

    :cond_b0
    invoke-virtual {v0, v5}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    :goto_b3
    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Z:Landroid/webkit/WebView;

    if-nez v0, :cond_b8

    goto :goto_f4

    :cond_b8
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    if-nez v0, :cond_bf

    goto :goto_f4

    :cond_bf
    iget-boolean v1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->g0:Z

    if-eqz v1, :cond_c8

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    :cond_c8
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setLoadsImagesAutomatically(Z)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {v0, v5}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    invoke-virtual {v0, v5}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    invoke-virtual {v0, v5}, Landroid/webkit/WebSettings;->setGeolocationEnabled(Z)V

    invoke-virtual {v0, v5}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/opendevice/open/BaseWebActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    :goto_f4
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/web/g;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/g;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/b;)V

    iget-object v1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->b0:Landroid/view/View;

    iget-boolean v2, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->i0:Z

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/web/g;->a(Landroid/view/View;Z)V

    iget-object v1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Z:Landroid/webkit/WebView;

    if-eqz v1, :cond_146

    iget-object v2, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->d0:Lcom/huawei/opendevice/open/BaseWebActivity$f;

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    iget-object v1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Z:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Z:Landroid/webkit/WebView;

    new-instance v1, Lcom/huawei/opendevice/open/BaseWebActivity$c;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-boolean v3, v1, Lcom/huawei/opendevice/open/BaseWebActivity$c;->b:Z

    iput-boolean v5, v1, Lcom/huawei/opendevice/open/BaseWebActivity$c;->c:Z

    iput-boolean v5, v1, Lcom/huawei/opendevice/open/BaseWebActivity$c;->d:Z

    iput-object p0, v1, Lcom/huawei/opendevice/open/BaseWebActivity$c;->a:Lcom/huawei/opendevice/open/BaseWebActivity;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v4

    iput-boolean v4, v1, Lcom/huawei/opendevice/open/BaseWebActivity$c;->b:Z

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result v4

    iput-boolean v4, v1, Lcom/huawei/opendevice/open/BaseWebActivity$c;->c:Z

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/aj;->f()Z

    move-result v2

    if-nez v2, :cond_139

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/s;->a()Z

    move-result v2

    if-eqz v2, :cond_13a

    :cond_139
    const/4 v5, 0x1

    :cond_13a
    iput-boolean v5, v1, Lcom/huawei/opendevice/open/BaseWebActivity$c;->d:Z

    const-string v2, "HwPPSPrivacy"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Z:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :cond_146
    invoke-virtual {p0, p0}, Lcom/huawei/opendevice/open/BaseWebActivity;->d(Lcom/huawei/opendevice/open/BaseWebActivity;)V

    new-instance v0, Lcom/huawei/opendevice/open/BaseWebActivity$d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, v0, Lcom/huawei/opendevice/open/BaseWebActivity$d;->a:Ljava/lang/ref/WeakReference;

    sput-object v0, Lag/h0;->d:Lcom/huawei/opendevice/open/BaseWebActivity$d;

    const v0, 0x7f0a1137

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;

    iput-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Y:Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;

    if-eqz v0, :cond_176

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->setState(I)V

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Y:Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->setOnEmptyClickListener(Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$a;)V

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Y:Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setClickable(Z)V

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Y:Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setFitsSystemWindows(Z)V

    :cond_176
    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->h0:Z

    if-eqz v0, :cond_193

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->g0:Z

    if-nez v0, :cond_193

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0600f3

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iget-object v1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->a0:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Y:Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_193
    return-void
.end method

.method public final S()V
    .registers 3

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    or-int/lit16 v1, v1, 0x1002

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    :cond_15
    return-void

    :catchall_16
    const-string v0, "BaseWebActivity"

    const-string v1, "hideNavigation error "

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a()Landroid/content/Context;
    .registers 1

    return-object p0
.end method

.method public final a(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->b0:Landroid/view/View;

    if-eqz v0, :cond_2e

    const/16 v1, 0x64

    const/16 v2, 0x8

    if-ne p1, v1, :cond_e

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_e
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-ne v0, v2, :cond_1a

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->b0:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1a
    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->i0:Z

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->b0:Landroid/view/View;

    check-cast v0, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;->setProgress(IZ)V

    return-void

    :cond_27
    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->b0:Landroid/view/View;

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/HiProgressBar;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/HiProgressBar;->setProgress(I)V

    :cond_2e
    return-void
.end method

.method public final a(Lha/z;)V
    .registers 8

    const-string v0, "BaseWebActivity"

    const-string v1, "onPrivacyInfoUpdate"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->k0:Lha/z;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v1, p1, Lha/z;->c:J

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_16

    iput-wide v1, v0, Lha/z;->c:J

    :cond_16
    iget-wide v1, p1, Lha/z;->d:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_1e

    iput-wide v1, v0, Lha/z;->d:J

    :cond_1e
    iget-object v1, p1, Lha/z;->a:Ljava/lang/String;

    iput-object v1, v0, Lha/z;->a:Ljava/lang/String;

    iget-object v1, p1, Lha/z;->b:Ljava/lang/String;

    iput-object v1, v0, Lha/z;->b:Ljava/lang/String;

    iget-object v1, p1, Lha/z;->e:Ljava/lang/String;

    iput-object v1, v0, Lha/z;->e:Ljava/lang/String;

    iget-object p1, p1, Lha/z;->f:Ljava/lang/String;

    iput-object p1, v0, Lha/z;->f:Ljava/lang/String;

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .registers 4

    const-string v0, "BaseWebActivity"

    const-string v1, "onGrsSuccess"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->c0:Ljava/lang/String;

    new-instance v0, Lcom/huawei/opendevice/open/BaseWebActivity$b;

    invoke-direct {v0, p0, p1}, Lcom/huawei/opendevice/open/BaseWebActivity$b;-><init>(Lcom/huawei/opendevice/open/BaseWebActivity;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final b()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Y:Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->e(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_12

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Y:Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;

    const/4 v1, -0x2

    :goto_e
    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->setState(I)V

    return-void

    :cond_12
    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Y:Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;

    const/4 v1, -0x1

    goto :goto_e
.end method

.method public final b(Landroid/app/ActionBar;Landroid/view/View;)V
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setDisplayShowCustomEnabled(Z)V

    invoke-virtual {p1, p2}, Landroid/app/ActionBar;->setCustomView(Landroid/view/View;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setElevation(F)V

    :try_start_f
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, v0, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/Toolbar;

    if-nez v0, :cond_1f

    goto :goto_44

    :cond_1f
    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-boolean p1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->h0:Z

    if-eqz p1, :cond_34

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f0600f3

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_34
    new-instance p1, Lha/b;

    invoke-direct {p1, p0, p2, v0}, Lha/b;-><init>(Lcom/huawei/opendevice/open/BaseWebActivity;Landroid/view/View;Landroid/widget/Toolbar;)V

    invoke-virtual {p2, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_3c
    .catchall {:try_start_f .. :try_end_3c} :catchall_3d

    goto :goto_44

    :catchall_3d
    const-string p1, "BaseWebActivity"

    const-string p2, "setCustomToolBar error."

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_44
    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseWebActivity;->d()I

    move-result p1

    if-eqz p1, :cond_5a

    const p1, 0x7f0a0605

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseWebActivity;->d()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    :cond_5a
    return-void
.end method

.method public final c()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Y:Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->getCurrentState()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_18

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Y:Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->setState(I)V

    :cond_18
    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Y:Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->setState(I)V

    return-void
.end method

.method public d()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public d(Lcom/huawei/opendevice/open/BaseWebActivity;)V
    .registers 2

    return-void
.end method

.method public final e(I)V
    .registers 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0x1d
    .end annotation

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_13

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Z:Landroid/webkit/WebView;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setForceDark(I)V

    :cond_13
    return-void
.end method

.method public final finish()V
    .registers 3

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->j0:Lcom/huawei/openalliance/ad/ppskit/utils/ci;

    if-nez v0, :cond_e

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/ci;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ci;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->j0:Lcom/huawei/openalliance/ad/ppskit/utils/ci;

    :cond_e
    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->j0:Lcom/huawei/openalliance/ad/ppskit/utils/ci;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ci;->a(I)V

    return-void
.end method

.method public h()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    new-instance v0, Lcom/huawei/opendevice/open/BaseWebActivity$a;

    invoke-direct {v0, p0, p1}, Lcom/huawei/opendevice/open/BaseWebActivity$a;-><init>(Lcom/huawei/opendevice/open/BaseWebActivity;Landroid/view/View;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 4

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "currentNightMode="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BaseWebActivity"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_29

    invoke-virtual {p0, v1}, Lcom/huawei/opendevice/open/BaseWebActivity;->e(I)V

    return-void

    :cond_29
    const/16 v0, 0x20

    if-ne v0, p1, :cond_32

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/huawei/opendevice/open/BaseWebActivity;->e(I)V

    return-void

    :cond_32
    invoke-virtual {p0, v1}, Lcom/huawei/opendevice/open/BaseWebActivity;->e(I)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 8

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->f0:Z

    if-eqz v0, :cond_11

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/s;->a()Z

    move-result v0

    if-eqz v0, :cond_11

    const v0, 0x7f14018f

    :goto_d
    invoke-virtual {p0, v0}, Landroid/content/Context;->setTheme(I)V

    goto :goto_29

    :cond_11
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "androidhwext:style/Theme.Emui.WithActionBar"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_29

    goto :goto_d

    :cond_25
    const v0, 0x7f14018d

    goto :goto_d

    :cond_29
    :goto_29
    const/4 v0, 0x3

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bt;->a(Landroid/content/Context;I)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o(Landroid/content/Context;)Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "is oobe: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BaseWebActivity"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_5c

    if-nez v0, :cond_5c

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    :cond_5c
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/ci;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ci;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->j0:Lcom/huawei/openalliance/ad/ppskit/utils/ci;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ci;->a(I)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v3

    iput-boolean v3, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->f0:Z

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result v3

    iput-boolean v3, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->g0:Z

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->f()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_87

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/s;->a()Z

    move-result v3

    if-eqz v3, :cond_85

    goto :goto_87

    :cond_85
    const/4 v3, 0x0

    goto :goto_88

    :cond_87
    :goto_87
    const/4 v3, 0x1

    :goto_88
    iput-boolean v3, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->h0:Z

    iget-boolean v5, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->g0:Z

    if-nez v5, :cond_99

    if-eqz v3, :cond_99

    const-string v3, "com.huawei.uikit.phone.hwprogressbar.widget.HwProgressBar"

    invoke-interface {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/aj;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_99

    goto :goto_9a

    :cond_99
    const/4 v1, 0x0

    :goto_9a
    iput-boolean v1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->i0:Z

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->n(Landroid/content/Context;)V

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->e0:Z

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->c(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->X:Z

    :try_start_ae
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_bc

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseWebActivity;->S()V

    goto :goto_bc

    :catchall_b8
    move-exception p1

    goto :goto_db

    :catch_ba
    move-exception p1

    goto :goto_e1

    :cond_bc
    :goto_bc
    iget-boolean p1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->f0:Z

    if-eqz p1, :cond_c8

    new-instance p1, Ld7/j;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/xs;->a(Lcom/huawei/openalliance/ad/ppskit/utils/be;)V

    :cond_c8
    invoke-static {p0}, Lcom/huawei/opendevice/open/BaseWebActivity;->c(Lcom/huawei/opendevice/open/BaseWebActivity;)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseWebActivity;->h()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(I)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseWebActivity;->R()V

    iget-object p1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->a0:Landroid/view/View;

    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/view/View;Landroid/app/Activity;)V
    :try_end_da
    .catch Ljava/lang/RuntimeException; {:try_start_ae .. :try_end_da} :catch_ba
    .catchall {:try_start_ae .. :try_end_da} :catchall_b8

    return-void

    :goto_db
    const-string v0, "onCreate ex: "

    invoke-static {v0, v2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_e6

    :goto_e1
    const-string v0, "onCreate "

    invoke-static {p1, v0, v2}, Landroidx/appcompat/view/menu/r;->h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V

    :goto_e6
    return-void
.end method

.method public final onDestroy()V
    .registers 2

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onDestroy()V

    const/4 v0, 0x0

    sput-object v0, Lag/h0;->d:Lcom/huawei/opendevice/open/BaseWebActivity$d;

    return-void
.end method

.method public final onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 5

    const-string v0, "BaseWebActivity"

    :try_start_2
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    const v2, 0x102002c

    if-ne v1, v2, :cond_14

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onBackPressed()V

    const/4 p1, 0x1

    return p1

    :catchall_10
    move-exception p1

    goto :goto_19

    :catch_12
    move-exception p1

    goto :goto_1f

    :cond_14
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1
    :try_end_18
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_18} :catch_12
    .catchall {:try_start_2 .. :try_end_18} :catchall_10

    return p1

    :goto_19
    const-string v1, "onOptionsItemSelected ex: "

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_24

    :goto_1f
    const-string v1, "onOptionsItemSelected "

    invoke-static {p1, v1, v0}, Landroidx/appcompat/view/menu/r;->h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V

    :goto_24
    const/4 p1, 0x0

    return p1
.end method

.method public final onPause()V
    .registers 4

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onPause()V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_32

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->k0:Lha/z;

    if-eqz v0, :cond_32

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_1a

    const-string v1, "BaseWebActivity"

    const-string v2, "onPause, record privacy close time."

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1a
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v1

    iput-wide v1, v0, Lha/z;->d:J

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseWebActivity;->Q()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lha/z;->a:Ljava/lang/String;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/aw;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/aw;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Lha/z;)V

    :cond_32
    return-void
.end method

.method public final onResume()V
    .registers 4

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onResume()V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseWebActivity;->S()V

    :cond_c
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_29

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->k0:Lha/z;

    if-eqz v0, :cond_29

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_23

    const-string v1, "BaseWebActivity"

    const-string v2, "onResume, record privacy open time."

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_23
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v1

    iput-wide v1, v0, Lha/z;->c:J

    :cond_29
    return-void
.end method

###### Class com.huawei.opendevice.open.BaseWebActivity.a (com.huawei.opendevice.open.BaseWebActivity$a)
.class public final Lcom/huawei/opendevice/open/BaseWebActivity$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/view/View;

.field public final synthetic b:Lcom/huawei/opendevice/open/BaseWebActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/BaseWebActivity;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/opendevice/open/BaseWebActivity$a;->b:Lcom/huawei/opendevice/open/BaseWebActivity;

    iput-object p2, p0, Lcom/huawei/opendevice/open/BaseWebActivity$a;->a:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity$a;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0a0ede

    iget-object v2, p0, Lcom/huawei/opendevice/open/BaseWebActivity$a;->b:Lcom/huawei/opendevice/open/BaseWebActivity;

    if-ne v0, v1, :cond_11

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->r(Landroid/content/Context;)V

    return-void

    :cond_11
    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, v2, Lcom/huawei/opendevice/open/BaseWebActivity;->Z:Landroid/webkit/WebView;

    if-eqz v0, :cond_20

    iget-object v1, v2, Lcom/huawei/opendevice/open/BaseWebActivity;->c0:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_20
    return-void
.end method

###### Class com.huawei.opendevice.open.BaseWebActivity.b (com.huawei.opendevice.open.BaseWebActivity$b)
.class public final Lcom/huawei/opendevice/open/BaseWebActivity$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Lcom/huawei/opendevice/open/BaseWebActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/BaseWebActivity;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/opendevice/open/BaseWebActivity$b;->b:Lcom/huawei/opendevice/open/BaseWebActivity;

    iput-object p2, p0, Lcom/huawei/opendevice/open/BaseWebActivity$b;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity$b;->b:Lcom/huawei/opendevice/open/BaseWebActivity;

    iget-object v0, v0, Lcom/huawei/opendevice/open/BaseWebActivity;->Z:Landroid/webkit/WebView;

    if-eqz v0, :cond_b

    iget-object v1, p0, Lcom/huawei/opendevice/open/BaseWebActivity$b;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_b
    return-void
.end method

###### Class com.huawei.opendevice.open.BaseWebActivity.c (com.huawei.opendevice.open.BaseWebActivity$c)
.class public final Lcom/huawei/opendevice/open/BaseWebActivity$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public a:Lcom/huawei/opendevice/open/BaseWebActivity;

.field public b:Z

.field public c:Z

.field public d:Z


# direct methods
.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_14

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_13

    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_13
    return-object p0

    :cond_14
    const-string p0, ""

    return-object p0
.end method


# virtual methods
.method public getPkgName()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity$c;->a:Lcom/huawei/opendevice/open/BaseWebActivity;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isDarkMode()Z
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity$c;->a:Lcom/huawei/opendevice/open/BaseWebActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->s(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public isEMuiVersion10()Z
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->e()Z

    move-result v0

    return v0
.end method

.method public isEinkDevice()Z
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity$c;->a:Lcom/huawei/opendevice/open/BaseWebActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->C(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public isHarmonyOS()Z
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity$c;->d:Z

    return v0
.end method

.method public isPortableScreenDevice()Z
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity$c;->a:Lcom/huawei/opendevice/open/BaseWebActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->D(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public isSpanVisible(Ljava/lang/String;)Z
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity$c;->a:Lcom/huawei/opendevice/open/BaseWebActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/jw;->t(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public isTv()Z
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity$c;->a:Lcom/huawei/opendevice/open/BaseWebActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public queryAdsBrainLables()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity$c;->a:Lcom/huawei/opendevice/open/BaseWebActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->u(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public queryApiLevel()I
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    return v0
.end method

.method public querySite()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity$c;->a:Lcom/huawei/opendevice/open/BaseWebActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->E(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public queryThemeColor()Ljava/lang/String;
    .registers 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "BaseWebActivity"

    const-string v1, "#"

    iget-object v2, p0, Lcom/huawei/opendevice/open/BaseWebActivity$c;->a:Lcom/huawei/opendevice/open/BaseWebActivity;

    :try_start_6
    iget-boolean v3, p0, Lcom/huawei/opendevice/open/BaseWebActivity$c;->d:Z

    if-eqz v3, :cond_11

    iget-boolean v3, p0, Lcom/huawei/opendevice/open/BaseWebActivity$c;->c:Z

    if-eqz v3, :cond_15

    goto :goto_11

    :catch_f
    move-exception v1

    goto :goto_87

    :cond_11
    :goto_11
    iget-boolean v3, p0, Lcom/huawei/opendevice/open/BaseWebActivity$c;->b:Z

    if-nez v3, :cond_21

    :cond_15
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0600ec

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    goto :goto_2c

    :cond_21
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0600dc

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    :goto_2c
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2}, Landroid/graphics/Color;->red(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2}, Landroid/graphics/Color;->green(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Lcom/huawei/opendevice/open/BaseWebActivity$c;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v4}, Lcom/huawei/opendevice/open/BaseWebActivity$c;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v5}, Lcom/huawei/opendevice/open/BaseWebActivity$c;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2}, Lcom/huawei/opendevice/open/BaseWebActivity$c;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " color=%s"

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    invoke-static {v0, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0
    :try_end_86
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_86} :catch_f

    return-object v0

    :goto_87
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "catch theme color exception:"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "#FF007DFF"

    return-object v0
.end method

.method public showMore()Z
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity$c;->a:Lcom/huawei/opendevice/open/BaseWebActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/s;->g(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->e()Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

###### Class com.huawei.opendevice.open.BaseWebActivity.d (com.huawei.opendevice.open.BaseWebActivity$d)
.class public final Lcom/huawei/opendevice/open/BaseWebActivity$d;
.super Ljava/lang/Object;

# interfaces
.implements Lha/a0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lha/a0;",
            ">;"
        }
    .end annotation
.end field


# virtual methods
.method public final a(Lha/z;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity$d;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lha/a0;

    if-eqz v0, :cond_d

    invoke-interface {v0, p1}, Lha/a0;->a(Lha/z;)V

    :cond_d
    return-void
.end method

###### Class com.huawei.opendevice.open.BaseWebActivity.e (com.huawei.opendevice.open.BaseWebActivity$e)
.class public final Lcom/huawei/opendevice/open/BaseWebActivity$e;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

###### Class com.huawei.opendevice.open.BaseWebActivity.f (com.huawei.opendevice.open.BaseWebActivity$f)
.class public final Lcom/huawei/opendevice/open/BaseWebActivity$f;
.super Landroid/webkit/WebChromeClient;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "f"
.end annotation


# instance fields
.field public final synthetic a:Lcom/huawei/opendevice/open/BaseWebActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/BaseWebActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/opendevice/open/BaseWebActivity$f;->a:Lcom/huawei/opendevice/open/BaseWebActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public final onConsoleMessage(Landroid/webkit/ConsoleMessage;)Z
    .registers 5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-virtual {p1}, Landroid/webkit/ConsoleMessage;->message()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "BaseWebActivity"

    const-string v2, "logFromJs: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_17
    invoke-super {p0, p1}, Landroid/webkit/WebChromeClient;->onConsoleMessage(Landroid/webkit/ConsoleMessage;)Z

    move-result p1

    return p1
.end method

.method public final onProgressChanged(Landroid/webkit/WebView;I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity$f;->a:Lcom/huawei/opendevice/open/BaseWebActivity;

    invoke-virtual {v0, p2}, Lcom/huawei/opendevice/open/BaseWebActivity;->a(I)V

    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onProgressChanged(Landroid/webkit/WebView;I)V

    return-void
.end method
