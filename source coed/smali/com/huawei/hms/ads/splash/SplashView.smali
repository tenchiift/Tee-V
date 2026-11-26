###### Class com.huawei.hms.ads.splash.SplashView (com.huawei.hms.ads.splash.SplashView)
.class public Lcom/huawei/hms/ads/splash/SplashView;
.super Lcom/huawei/openalliance/ad/views/PPSSplashView;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;
    }
.end annotation


# instance fields
.field private D:Lcom/huawei/hms/ads/splash/SplashAdDisplayListener;

.field private F:Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSSplashView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PPSSplashView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private Z()V
    .registers 4

    const/4 v0, 0x0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/huawei/hms/ads/splash/SplashView;->F:Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;

    if-eqz v0, :cond_16

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;->onAdFailedToLoad(I)V

    return-void

    :cond_c
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->getSplashPresenter()Lcom/huawei/hms/ads/jb;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/jb;->V()Z

    move-result v1

    if-nez v1, :cond_17

    :cond_16
    return-void

    :cond_17
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->getAdSlotParam()Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    move-result-object v1

    invoke-interface {v0}, Lcom/huawei/hms/ads/jb;->C()Z

    move-result v2

    if-eqz v2, :cond_4a

    if-eqz v1, :cond_4a

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->F()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_4a

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez v2, :cond_4a

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Code()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_41

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_42

    :cond_41
    const/4 v1, 0x0

    :goto_42
    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/ads/jb;->Code(Ljava/lang/String;I)V

    invoke-interface {v0}, Lcom/huawei/hms/ads/jb;->S()V

    return-void

    :cond_4a
    if-eqz v1, :cond_5b

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->B()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/af;->Code(Landroid/content/Context;Lcom/huawei/hms/ads/RequestOptions;)V

    :cond_5b
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->getSplashPresenter()Lcom/huawei/hms/ads/jb;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/jb;->Code()V

    return-void
.end method

.method private setAdLoadListener(Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/splash/SplashView;->F:Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->getSplashPresenter()Lcom/huawei/hms/ads/jb;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/jb;->Code(Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->getAdMediator()Lcom/huawei/hms/ads/fs;

    move-result-object v0

    if-eqz v0, :cond_16

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->getAdMediator()Lcom/huawei/hms/ads/fs;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/fs;->Code(Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;)V

    :cond_16
    return-void
.end method


# virtual methods
.method public Code(I)V
    .registers 3

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->getAdMediator()Lcom/huawei/hms/ads/fs;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/hms/ads/splash/SplashView;->F:Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/fs;->Code(Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->getAdMediator()Lcom/huawei/hms/ads/fs;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/hms/ads/splash/SplashView;->D:Lcom/huawei/hms/ads/splash/SplashAdDisplayListener;

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/fs;->Code(Lcom/huawei/hms/ads/splash/SplashAdDisplayListener;)V

    return-void
.end method

.method public destroyView()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->destroyView()V

    return-void
.end method

.method public isLoaded()Z
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->isLoaded()Z

    move-result v0

    return v0
.end method

.method public isLoading()Z
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->isLoading()Z

    move-result v0

    return v0
.end method

.method public load(Ljava/lang/String;ILcom/huawei/hms/ads/AdParam;Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;)V
    .registers 7
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->C:J

    const-string v0, "SplashView"

    const-string v1, "loadAd"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    nop

    new-instance p4, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    invoke-direct {p4}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;-><init>()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, p2, p3, p4}, Lcom/huawei/hms/ads/splash/SplashAd;->Code(Landroid/content/Context;Ljava/lang/String;ILcom/huawei/hms/ads/AdParam;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)V

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->S()Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    move-result-object p1

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->setAdSlotParam(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;)V

    invoke-direct {p0}, Lcom/huawei/hms/ads/splash/SplashView;->Z()V

    return-void
.end method

.method public pauseView()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->pauseView()V

    return-void
.end method

.method public resumeView()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->resumeView()V

    return-void
.end method

.method public setAdDisplayListener(Lcom/huawei/hms/ads/splash/SplashAdDisplayListener;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/splash/SplashView;->D:Lcom/huawei/hms/ads/splash/SplashAdDisplayListener;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->getAdMediator()Lcom/huawei/hms/ads/fs;

    move-result-object p1

    if-eqz p1, :cond_11

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->getAdMediator()Lcom/huawei/hms/ads/fs;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/hms/ads/splash/SplashView;->D:Lcom/huawei/hms/ads/splash/SplashAdDisplayListener;

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/fs;->Code(Lcom/huawei/hms/ads/splash/SplashAdDisplayListener;)V

    :cond_11
    return-void
.end method

.method public setAudioFocusType(I)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->setAudioFocusType(I)V

    return-void
.end method

.method public setLogo(Landroid/view/View;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->setLogo(Landroid/view/View;)V

    return-void
.end method

.method public setLogo(Landroid/view/View;I)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->setLogo(Landroid/view/View;I)V

    return-void
.end method

.method public setLogoBitmap(Landroid/graphics/Bitmap;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->setLogoBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public setLogoResId(I)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->setLogoResId(I)V

    return-void
.end method

.method public setMediaNameResId(I)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->setMediaNameResId(I)V

    return-void
.end method

.method public setMediaNameString(Ljava/lang/String;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->setMediaNameString(Ljava/lang/String;)V

    return-void
.end method

.method public setRewardVerifyConfig(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->setRewardVerifyConfig(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V

    return-void
.end method

.method public setSloganResId(I)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->setSloganResId(I)V

    return-void
.end method

.method public setSloganView(Landroid/view/View;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->setSloganView(Landroid/view/View;)V

    return-void
.end method

.method public setWideSloganResId(I)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->setWideSloganResId(I)V

    return-void
.end method

###### Class com.huawei.hms.ads.splash.SplashView.SplashAdLoadListener (com.huawei.hms.ads.splash.SplashView$SplashAdLoadListener)
.class public abstract Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/splash/SplashView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "SplashAdLoadListener"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdDismissed()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    return-void
.end method

.method public onAdFailedToLoad(I)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    return-void
.end method

.method public onAdLoaded()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    return-void
.end method
