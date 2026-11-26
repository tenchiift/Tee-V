###### Class com.huawei.openalliance.ad.ppskit.activity.InterstitialAdActivity (com.huawei.openalliance.ad.ppskit.activity.InterstitialAdActivity)
.class public Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;
.super Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;
.implements Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$b;


# static fields
.field private static final a:Ljava/lang/String; = "InterstitialActivity"

.field private static final b:I = -0x1

.field private static final c:I = -0x1


# instance fields
.field private d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

.field private h:I

.field private i:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->f:Ljava/lang/String;

    return-object p0
.end method

.method private a(III)V
    .registers 6

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.huawei.hms.pps.action.PPS_INTERSTITIAL_STATUS_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "interstitial_ad_status"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 v1, 0x6

    if-ne p1, v1, :cond_1e

    const-string p1, "interstitial_ad_error"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "interstitial_ad_extra"

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :cond_1e
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_28

    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void

    :cond_28
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->f:Ljava/lang/String;

    const-string p2, "interstitial_status_receive"

    invoke-static {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/c;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity$a;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity$a;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method private p()V
    .registers 6

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->h:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_11

    const v0, 0x7f0a0ecb

    :goto_8
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    goto :goto_15

    :cond_11
    const v0, 0x7f0a0eca

    goto :goto_8

    :goto_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->f:Ljava/lang/String;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->orientation:I

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->e:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;ILjava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->setOnCloseListener(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$b;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->h()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 6

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->c()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->f:Ljava/lang/String;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->f:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bi(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->h:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_21

    if-eqz v0, :cond_21

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->h:I

    :cond_21
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->b()Ljava/lang/String;

    move-result-object v0

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->h:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const-string v2, "iteAdFs %s"

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->h:I

    if-ne v0, v1, :cond_4b

    const v0, 0x7f0d0099

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    const v0, 0x7f0a09d3

    :goto_42
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    return-void

    :cond_4b
    const v0, 0x7f0d0098

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    const v0, 0x7f0a09d4

    goto :goto_42
.end method

.method public a(II)V
    .registers 4

    const/4 v0, 0x1

    invoke-direct {p0, v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->a(III)V

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    const-string v0, "InterstitialAdActivity"

    return-object v0
.end method

.method public b_()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_f
    return-void
.end method

.method public c_()V
    .registers 9

    const-string v0, "unique_id"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->c()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->f:Ljava/lang/String;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->f:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->bi(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->h:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_23

    if-eqz v1, :cond_23

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->h:I

    :cond_23
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    :try_start_27
    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->h:I

    if-nez v3, :cond_55

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0600cc

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v3

    and-int/lit8 v3, v3, -0x11

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/view/View;->setSystemUiVisibility(I)V

    goto :goto_67

    :catchall_53
    move-exception v1

    goto :goto_7c

    :cond_55
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0600b5

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_67
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1c

    if-lt v3, v4, :cond_91

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    invoke-static {v3, v2}, La9/a;->g(Landroid/view/WindowManager$LayoutParams;I)V

    invoke-virtual {v1, v3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_7b
    .catchall {:try_start_27 .. :try_end_7b} :catchall_53

    goto :goto_91

    :goto_7c
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "interstitial adapterONotch error "

    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_91
    :goto_91
    :try_start_91
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    if-nez v1, :cond_a8

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->b()Ljava/lang/String;

    move-result-object v0

    const-string v1, "intent is null"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_a0
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    goto/16 :goto_156

    :catchall_a5
    move-exception v0

    goto/16 :goto_141

    :cond_a8
    const-string v2, "content_id"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "request_id"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "show_id"

    invoke-virtual {v1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "custom_data_key"

    invoke-virtual {v1, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "user_id_key"

    invoke-virtual {v1, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "sdk_version"

    invoke-virtual {v1, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->e:Ljava/lang/String;

    invoke-virtual {v1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_de

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v7

    invoke-virtual {v7, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->i:Ljava/lang/String;

    :cond_de
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity$1;

    invoke-direct {v0, p0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;Ljava/lang/String;Landroid/content/Intent;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->b(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_136

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->f:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->x(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->e:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->B(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->C(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->a(Landroid/content/Intent;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->J(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->K(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    if-eqz v0, :cond_128

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->s(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    :cond_128
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->y(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/app/Activity;I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->p()V

    invoke-direct {p0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->a(Landroid/content/Context;)V

    goto :goto_156

    :cond_136
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->b()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Insterstitial ad is null, finish, this should not happen"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_13f
    .catchall {:try_start_91 .. :try_end_13f} :catchall_a5

    goto/16 :goto_a0

    :goto_141
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "init interstitial ad fail "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_156
    return-void
.end method

.method public f_()V
    .registers 1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finishAndRemoveTask()V

    return-void
.end method

.method public g()V
    .registers 3

    const/16 v0, 0x8

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->a(III)V

    return-void
.end method

.method public h()V
    .registers 3

    const/4 v0, 0x1

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->a(III)V

    return-void
.end method

.method public i()V
    .registers 3

    const/4 v0, 0x2

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->a(III)V

    return-void
.end method

.method public j()V
    .registers 3

    const/4 v0, 0x3

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->a(III)V

    return-void
.end method

.method public k()V
    .registers 3

    const/4 v0, 0x5

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->a(III)V

    return-void
.end method

.method public l()V
    .registers 3

    const/4 v0, 0x4

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->a(III)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    return-void
.end method

.method public m()V
    .registers 3

    const/16 v0, 0x9

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->a(III)V

    return-void
.end method

.method public onBackPressed()V
    .registers 3

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onBackPressed()V

    const/4 v0, 0x4

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->a(III)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->c_()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->o()V

    return-void
.end method

.method public onDestroy()V
    .registers 2

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onDestroy()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->e()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h()V

    :cond_f
    return-void
.end method

.method public onPause()V
    .registers 3

    const-string v0, "InterstitialActivity"

    const-string v1, "onPause"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g()V

    :cond_e
    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onPause()V

    return-void
.end method

.method public onResume()V
    .registers 3

    const-string v0, "InterstitialActivity"

    const-string v1, "onResume"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->f()V

    :cond_e
    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onResume()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.InterstitialAdActivity.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.activity.InterstitialAdActivity$1)
.class Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Landroid/content/Intent;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;Ljava/lang/String;Landroid/content/Intent;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity$1;->c:Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity$1;->b:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity$1;->c:Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity$1;->a:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity$1;->b:Landroid/content/Intent;

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/r;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity$1;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.InterstitialAdActivity.a (com.huawei.openalliance.ad.ppskit.activity.InterstitialAdActivity$a)
.class Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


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

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity$a;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/at;->a()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-static {}, Lcom/huawei/hag/abilitykit/api/KitSdkManager;->getInstance()Lcom/huawei/hag/abilitykit/api/KitSdkManager;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity$a;->a:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/huawei/hag/abilitykit/api/KitSdkManager;->initSync(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "InterstitialAdActivity"

    const-string v2, "init abilitySDK retCode is %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_21
    return-void
.end method
