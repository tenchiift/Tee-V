###### Class com.huawei.openalliance.ad.ppskit.activity.BasePureWebActivity (com.huawei.openalliance.ad.ppskit.activity.BasePureWebActivity)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;
.super Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;


# static fields
.field private static final a:Ljava/lang/String; = "BasePureWebActivity"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;-><init>()V

    return-void
.end method

.method private a(Landroid/app/ActionBar;)V
    .registers 6

    if-eqz p1, :cond_7c

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;->h()Z

    move-result v0

    if-eqz v0, :cond_7c

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;->e()I

    move-result v1

    if-nez v1, :cond_1f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;->d()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7c

    :cond_1f
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_63

    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d001c

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setDisplayShowCustomEnabled(Z)V

    invoke-virtual {p1, v1}, Landroid/app/ActionBar;->setCustomView(Landroid/view/View;)V

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;->a(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;->d()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p1

    const v0, 0x7f0a0605

    if-nez p1, :cond_55

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_55
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;->e()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    return-void

    :cond_63
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;->d()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_75

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V

    return-void

    :cond_75
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;->e()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setTitle(I)V

    :cond_7c
    return-void
.end method

.method private a(Landroid/view/View;)V
    .registers 5
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    :try_start_0
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/widget/Toolbar;

    if-eqz v1, :cond_12

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_12
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity$1;

    invoke-direct {v0, p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;Landroid/view/View;Landroid/widget/Toolbar;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1b

    return-void

    :catchall_1b
    const-string p1, "BasePureWebActivity"

    const-string v0, "setCustomToolBar error."

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private g()V
    .registers 2

    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;->a(Landroid/app/ActionBar;)V

    return-void
.end method

.method private h()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public d()Ljava/lang/String;
    .registers 2

    const-string v0, ""

    return-object v0
.end method

.method public e()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;->g()V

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
    const-string v0, "BasePureWebActivity"

    const-string v1, "onOptionsItemSelected ex: "

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.BasePureWebActivity.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.activity.BasePureWebActivity$1)
.class Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity$1;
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

.field final synthetic b:Landroid/widget/Toolbar;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;Landroid/view/View;Landroid/widget/Toolbar;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity$1;->c:Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity$1;->a:Landroid/view/View;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity$1;->b:Landroid/widget/Toolbar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    :try_start_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity$1;->c:Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x10102eb

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v1

    if-eqz v1, :cond_26

    iget v0, v0, Landroid/util/TypedValue;->data:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity$1;->c:Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/TypedValue;->complexToDimensionPixelSize(ILandroid/util/DisplayMetrics;)I

    move-result v0

    goto :goto_27

    :cond_26
    const/4 v0, 0x0

    :goto_27
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity$1;->a:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-lez v0, :cond_38

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity$1;->b:Landroid/widget/Toolbar;

    invoke-virtual {v1, v0}, Landroid/view/View;->setMinimumHeight(I)V
    :try_end_38
    .catchall {:try_start_0 .. :try_end_38} :catchall_39

    :cond_38
    return-void

    :catchall_39
    const-string v0, "BasePureWebActivity"

    const-string v1, "set toolBar min height error."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
