###### Class xf.a (xf.a)
.class public final Lxf/a;
.super Lwf/c;


# instance fields
.field public c:Z

.field public d:Lcom/applovin/mediation/ads/MaxInterstitialAd;


# virtual methods
.method public final a(Landroid/view/ViewGroup;)V
    .registers 8

    const-wide v0, 0x5f00000000L

    sget-object v2, Lxa/d;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x6600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lcom/applovin/mediation/ads/MaxAdView;

    const-wide v3, 0x6f00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Lcom/applovin/mediation/ads/MaxAdView;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x32

    int-to-float v3, v3

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    const/4 v5, 0x1

    invoke-static {v5, v3, v4}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v3

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-float v3, v3

    float-to-int v3, v3

    const/4 v4, -0x1

    invoke-direct {v1, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Lcom/applovin/mediation/ads/MaxAdView;->setBackgroundColor(I)V

    invoke-virtual {v0}, Lcom/applovin/mediation/ads/MaxAdView;->stopAutoRefresh()V

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-wide v3, 0x8000000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-void
.end method

.method public final b(Landroid/content/Context;)V
    .registers 7

    const-wide/16 v0, 0x0

    sget-object v2, Lxa/d;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x400000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration;->builder(Ljava/lang/String;Landroid/content/Context;)Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;

    move-result-object v0

    const-wide v3, 0x5b00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;->setMediationProvider(Ljava/lang/String;)Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;

    move-result-object v0

    invoke-interface {v0}, Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;->build()Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration;

    move-result-object v0

    invoke-static {p1}, Lcom/applovin/sdk/AppLovinSdk;->getInstance(Landroid/content/Context;)Lcom/applovin/sdk/AppLovinSdk;

    move-result-object p1

    new-instance v1, Lcom/applovin/impl/sdk/ad/g;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Lcom/applovin/impl/sdk/ad/g;-><init>(Ljava/lang/Object;I)V

    nop

    return-void
.end method

.method public final c()V
    .registers 10

    iget-boolean v0, p0, Lxf/a;->c:Z

    if-nez v0, :cond_c

    iget-object v0, p0, Lwf/c;->a:Lwf/b;

    if-eqz v0, :cond_5f

    invoke-virtual {v0}, Lwf/b;->c()V

    return-void

    :cond_c
    iget-object v0, p0, Lwf/c;->a:Lwf/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_4e

    iget-object v0, v0, Lwf/b;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_4e

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1d
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_25

    const/4 v4, 0x1

    goto :goto_26

    :cond_25
    const/4 v4, 0x0

    :goto_26
    if-eqz v4, :cond_4e

    add-int/lit8 v4, v3, 0x1

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_48

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    const-wide v6, 0x8900000000L

    sget-object v8, Lxa/d;->a:[Ljava/lang/String;

    invoke-static {v6, v7, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_46

    goto :goto_4f

    :cond_46
    move v3, v4

    goto :goto_1d

    :cond_48
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0

    :cond_4e
    move-object v3, v1

    :goto_4f
    instance-of v0, v3, Lcom/applovin/mediation/ads/MaxAdView;

    if-eqz v0, :cond_56

    move-object v1, v3

    check-cast v1, Lcom/applovin/mediation/ads/MaxAdView;

    :cond_56
    if-nez v1, :cond_60

    iget-object v0, p0, Lwf/c;->a:Lwf/b;

    if-eqz v0, :cond_5f

    invoke-virtual {v0}, Lwf/b;->c()V

    :cond_5f
    return-void

    :cond_60
    new-instance v0, Lxf/a$a;

    invoke-direct {v0, p0, v1}, Lxf/a$a;-><init>(Lxf/a;Lcom/applovin/mediation/ads/MaxAdView;)V

    invoke-virtual {v1, v0}, Lcom/applovin/mediation/ads/MaxAdView;->setListener(Lcom/applovin/mediation/MaxAdViewAdListener;)V

    invoke-static {}, Lcom/TryRoom;->DianePie()V

    return-void
.end method

.method public final d()V
    .registers 6

    iget-object v0, p0, Lwf/c;->b:Lc4/a0;

    if-eqz v0, :cond_35

    iget-object v0, v0, Lc4/a0;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_11

    goto :goto_35

    :cond_11
    iget-object v1, p0, Lxf/a;->d:Lcom/applovin/mediation/ads/MaxInterstitialAd;

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Lcom/applovin/mediation/ads/MaxInterstitialAd;->destroy()V

    :cond_18
    new-instance v1, Lcom/applovin/mediation/ads/MaxInterstitialAd;

    const-wide v2, 0x9200000000L

    sget-object v4, Lxa/d;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lcom/applovin/mediation/ads/MaxInterstitialAd;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    iput-object v1, p0, Lxf/a;->d:Lcom/applovin/mediation/ads/MaxInterstitialAd;

    new-instance v0, Lxf/a$b;

    invoke-direct {v0, p0, v1}, Lxf/a$b;-><init>(Lxf/a;Lcom/applovin/mediation/ads/MaxInterstitialAd;)V

    invoke-virtual {v1, v0}, Lcom/applovin/mediation/ads/MaxInterstitialAd;->setListener(Lcom/applovin/mediation/MaxAdListener;)V

    invoke-static {}, Lcom/TryRoom;->DianePie()V

    :cond_35
    :goto_35
    return-void
.end method

###### Class xf.a.C0390a (xf.a$a)
.class public final Lxf/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/mediation/MaxAdViewAdListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lxf/a;

.field public final synthetic b:Lcom/applovin/mediation/ads/MaxAdView;


# direct methods
.method public constructor <init>(Lxf/a;Lcom/applovin/mediation/ads/MaxAdView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxf/a$a;->a:Lxf/a;

    iput-object p2, p0, Lxf/a$a;->b:Lcom/applovin/mediation/ads/MaxAdView;

    return-void
.end method


# virtual methods
.method public final onAdClicked(Lcom/applovin/mediation/MaxAd;)V
    .registers 4

    const-wide v0, 0xb000000000L

    sget-object p1, Lxa/d;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public final onAdCollapsed(Lcom/applovin/mediation/MaxAd;)V
    .registers 4

    const-wide v0, 0xc600000000L

    sget-object p1, Lxa/d;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public final onAdDisplayFailed(Lcom/applovin/mediation/MaxAd;Lcom/applovin/mediation/MaxError;)V
    .registers 4

    const-wide p1, 0xbd00000000L

    sget-object v0, Lxa/d;->a:[Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide p1, 0xc000000000L

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public final onAdDisplayed(Lcom/applovin/mediation/MaxAd;)V
    .registers 4

    const-wide v0, 0xaa00000000L

    sget-object p1, Lxa/d;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public final onAdExpanded(Lcom/applovin/mediation/MaxAd;)V
    .registers 4

    const-wide v0, 0xc300000000L

    sget-object p1, Lxa/d;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public final onAdHidden(Lcom/applovin/mediation/MaxAd;)V
    .registers 4

    const-wide v0, 0xad00000000L

    sget-object p1, Lxa/d;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public final onAdLoadFailed(Ljava/lang/String;Lcom/applovin/mediation/MaxError;)V
    .registers 4

    const-wide p1, 0xb300000000L

    sget-object v0, Lxa/d;->a:[Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide p1, 0xb600000000L

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide p1, 0xb900000000L

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lxf/a$a;->a:Lxf/a;

    iget-object p1, p1, Lwf/c;->a:Lwf/b;

    if-eqz p1, :cond_25

    invoke-virtual {p1}, Lwf/b;->c()V

    :cond_25
    return-void
.end method

.method public final onAdLoaded(Lcom/applovin/mediation/MaxAd;)V
    .registers 4

    const-wide v0, 0xa300000000L

    sget-object p1, Lxa/d;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v0, 0xa600000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lxf/a$a;->a:Lxf/a;

    iget-object v0, p1, Lwf/c;->a:Lwf/b;

    if-eqz v0, :cond_2e

    invoke-virtual {v0}, Lwf/b;->a()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2e

    iget-object p1, p1, Lwf/c;->a:Lwf/b;

    if-eqz p1, :cond_28

    invoke-virtual {p1}, Lwf/b;->b()V

    :cond_28
    iget-object p1, p0, Lxf/a$a;->b:Lcom/applovin/mediation/ads/MaxAdView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_2e
    return-void
.end method

###### Class xf.a.b (xf.a$b)
.class public final Lxf/a$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/mediation/MaxAdListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lxf/a;

.field public final synthetic b:Lcom/applovin/mediation/ads/MaxInterstitialAd;


# direct methods
.method public constructor <init>(Lxf/a;Lcom/applovin/mediation/ads/MaxInterstitialAd;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxf/a$b;->a:Lxf/a;

    iput-object p2, p0, Lxf/a$b;->b:Lcom/applovin/mediation/ads/MaxInterstitialAd;

    return-void
.end method


# virtual methods
.method public final onAdClicked(Lcom/applovin/mediation/MaxAd;)V
    .registers 4

    const-wide v0, 0xd600000000L

    sget-object p1, Lxa/d;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public final onAdDisplayFailed(Lcom/applovin/mediation/MaxAd;Lcom/applovin/mediation/MaxError;)V
    .registers 4

    const-wide p1, 0xe300000000L

    sget-object v0, Lxa/d;->a:[Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide p1, 0xe600000000L

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lxf/a$b;->a:Lxf/a;

    iget-object p2, p1, Lxf/a;->d:Lcom/applovin/mediation/ads/MaxInterstitialAd;

    if-eqz p2, :cond_1b

    invoke-virtual {p2}, Lcom/applovin/mediation/ads/MaxInterstitialAd;->destroy()V

    :cond_1b
    const/4 p2, 0x0

    iput-object p2, p1, Lxf/a;->d:Lcom/applovin/mediation/ads/MaxInterstitialAd;

    iget-object p1, p1, Lwf/c;->b:Lc4/a0;

    if-eqz p1, :cond_25

    invoke-virtual {p1}, Lc4/a0;->d()V

    :cond_25
    return-void
.end method

.method public final onAdDisplayed(Lcom/applovin/mediation/MaxAd;)V
    .registers 4

    const-wide v0, 0xd000000000L

    sget-object p1, Lxa/d;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public final onAdHidden(Lcom/applovin/mediation/MaxAd;)V
    .registers 4

    const-wide v0, 0xd300000000L

    sget-object p1, Lxa/d;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lxf/a$b;->a:Lxf/a;

    iget-object v0, p1, Lxf/a;->d:Lcom/applovin/mediation/ads/MaxInterstitialAd;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lcom/applovin/mediation/ads/MaxInterstitialAd;->destroy()V

    :cond_13
    const/4 v0, 0x0

    iput-object v0, p1, Lxf/a;->d:Lcom/applovin/mediation/ads/MaxInterstitialAd;

    return-void
.end method

.method public final onAdLoadFailed(Ljava/lang/String;Lcom/applovin/mediation/MaxError;)V
    .registers 4

    const-wide p1, 0xd900000000L

    sget-object v0, Lxa/d;->a:[Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide p1, 0xdc00000000L

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide p1, 0xdf00000000L

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lxf/a$b;->a:Lxf/a;

    iget-object p2, p1, Lxf/a;->d:Lcom/applovin/mediation/ads/MaxInterstitialAd;

    if-eqz p2, :cond_25

    invoke-virtual {p2}, Lcom/applovin/mediation/ads/MaxInterstitialAd;->destroy()V

    :cond_25
    const/4 p2, 0x0

    iput-object p2, p1, Lxf/a;->d:Lcom/applovin/mediation/ads/MaxInterstitialAd;

    iget-object p1, p1, Lwf/c;->b:Lc4/a0;

    if-eqz p1, :cond_2f

    invoke-virtual {p1}, Lc4/a0;->d()V

    :cond_2f
    return-void
.end method

.method public final onAdLoaded(Lcom/applovin/mediation/MaxAd;)V
    .registers 4

    const-wide v0, 0xc900000000L

    sget-object p1, Lxa/d;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v0, 0xcc00000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lxf/a$b;->a:Lxf/a;

    iget-object p1, p1, Lwf/c;->b:Lc4/a0;

    if-eqz p1, :cond_26

    invoke-virtual {p1}, Lc4/a0;->c()Z

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_26

    iget-object p1, p0, Lxf/a$b;->b:Lcom/applovin/mediation/ads/MaxInterstitialAd;

    invoke-static {}, Lcom/TryRoom;->DianePie()V

    :cond_26
    return-void
.end method
