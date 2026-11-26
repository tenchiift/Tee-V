###### Class com.huawei.hms.ads.banner.BannerView (com.huawei.hms.ads.banner.BannerView)
.class public Lcom/huawei/hms/ads/banner/BannerView;
.super Landroid/widget/FrameLayout;

# interfaces
.implements Lcom/huawei/hms/ads/banner/IBannerView;


# static fields
.field private static final Code:Ljava/lang/String; = "BannerView"


# instance fields
.field private I:Lcom/huawei/hms/ads/r;

.field private V:Lcom/huawei/openalliance/ad/views/PPSBannerView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/banner/BannerView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/banner/BannerView;->Code(Landroid/content/Context;)V

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/banner/BannerView;->Code(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/banner/BannerView;->Code(Landroid/content/Context;)V

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/banner/BannerView;->Code(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private Code(Landroid/content/Context;)V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/banner/BannerView;->V:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iget-object v1, p0, Lcom/huawei/hms/ads/banner/BannerView;->V:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {p0, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/huawei/hms/ads/l;

    iget-object v1, p0, Lcom/huawei/hms/ads/banner/BannerView;->V:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-direct {v0, p1, v1}, Lcom/huawei/hms/ads/l;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/views/PPSBannerView;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    return-void
.end method

.method private Code(Landroid/util/AttributeSet;)V
    .registers 8

    const-string v0, "initDefAttr "

    sget-object v1, Lcom/huawei/hms/ads/banner/BannerView;->Code:Ljava/lang/String;

    const-string v2, "initDefAttr"

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Lcom/huawei/hms/ads/banner/R$styleable;->BannerView:[I

    invoke-virtual {v2, p1, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    if-eqz p1, :cond_77

    :try_start_15
    sget v2, Lcom/huawei/hms/ads/banner/R$styleable;->BannerView_adId:I

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2d

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2d

    iget-object v3, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    invoke-interface {v3, v2}, Lcom/huawei/hms/ads/r;->Code(Ljava/lang/String;)V

    goto :goto_2d

    :catchall_29
    move-exception v1

    goto :goto_4d

    :catch_2b
    move-exception v1

    goto :goto_64

    :cond_2d
    :goto_2d
    sget v2, Lcom/huawei/hms/ads/banner/R$styleable;->BannerView_bannerSize:I

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_49

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_49

    const-string v3, "AdSize:%s"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    invoke-static {v1, v3, v4}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0, v2}, Lcom/huawei/hms/ads/banner/BannerView;->Code(Ljava/lang/String;)V
    :try_end_49
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_49} :catch_2b
    .catchall {:try_start_15 .. :try_end_49} :catchall_29

    :cond_49
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :goto_4d
    :try_start_4d
    sget-object v2, Lcom/huawei/hms/ads/banner/BannerView;->Code:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_5b
    invoke-static {v2, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5e
    .catchall {:try_start_4d .. :try_end_5e} :catchall_62

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_77

    :catchall_62
    move-exception v0

    goto :goto_73

    :goto_64
    :try_start_64
    sget-object v2, Lcom/huawei/hms/ads/banner/BannerView;->Code:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_72
    .catchall {:try_start_64 .. :try_end_72} :catchall_62

    goto :goto_5b

    :goto_73
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw v0

    :cond_77
    :goto_77
    return-void
.end method

.method private Code(Ljava/lang/String;)V
    .registers 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_cc

    goto/16 :goto_8e

    :sswitch_d
    const-string v0, "BANNER_SIZE_728_90"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    goto/16 :goto_8e

    :cond_17
    const/16 v1, 0xa

    goto/16 :goto_8e

    :sswitch_1b
    const-string v0, "BANNER_SIZE_468_60"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_25

    goto/16 :goto_8e

    :cond_25
    const/16 v1, 0x9

    goto/16 :goto_8e

    :sswitch_29
    const-string v0, "BANNER_SIZE_360_57"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_33

    goto/16 :goto_8e

    :cond_33
    const/16 v1, 0x8

    goto/16 :goto_8e

    :sswitch_37
    const-string v0, "BANNER_SIZE_320_50"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_40

    goto :goto_8e

    :cond_40
    const/4 v1, 0x7

    goto :goto_8e

    :sswitch_42
    const-string v0, "BANNER_SIZE_DYNAMIC"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4b

    goto :goto_8e

    :cond_4b
    const/4 v1, 0x6

    goto :goto_8e

    :sswitch_4d
    const-string v0, "BANNER_SIZE_SMART"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_56

    goto :goto_8e

    :cond_56
    const/4 v1, 0x5

    goto :goto_8e

    :sswitch_58
    const-string v0, "BANNER_SIZE_160_600"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_61

    goto :goto_8e

    :cond_61
    const/4 v1, 0x4

    goto :goto_8e

    :sswitch_63
    const-string v0, "BANNER_SIZE_360_144"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6c

    goto :goto_8e

    :cond_6c
    const/4 v1, 0x3

    goto :goto_8e

    :sswitch_6e
    const-string v0, "BANNER_SIZE_ADVANCED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_77

    goto :goto_8e

    :cond_77
    const/4 v1, 0x2

    goto :goto_8e

    :sswitch_79
    const-string v0, "BANNER_SIZE_320_100"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_82

    goto :goto_8e

    :cond_82
    const/4 v1, 0x1

    goto :goto_8e

    :sswitch_84
    const-string v0, "BANNER_SIZE_300_250"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8d

    goto :goto_8e

    :cond_8d
    const/4 v1, 0x0

    :goto_8e
    packed-switch v1, :pswitch_data_fa

    return-void

    :pswitch_92
    iget-object p1, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    sget-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_728_90:Lcom/huawei/hms/ads/BannerAdSize;

    :goto_96
    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/r;->Code(Lcom/huawei/hms/ads/BannerAdSize;)V

    return-void

    :pswitch_9a
    iget-object p1, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    sget-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_468_60:Lcom/huawei/hms/ads/BannerAdSize;

    goto :goto_96

    :pswitch_9f
    iget-object p1, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    sget-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_360_57:Lcom/huawei/hms/ads/BannerAdSize;

    goto :goto_96

    :pswitch_a4
    iget-object p1, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    sget-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_320_50:Lcom/huawei/hms/ads/BannerAdSize;

    goto :goto_96

    :pswitch_a9
    iget-object p1, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    sget-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_DYNAMIC:Lcom/huawei/hms/ads/BannerAdSize;

    goto :goto_96

    :pswitch_ae
    iget-object p1, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    sget-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_SMART:Lcom/huawei/hms/ads/BannerAdSize;

    goto :goto_96

    :pswitch_b3
    iget-object p1, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    sget-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_160_600:Lcom/huawei/hms/ads/BannerAdSize;

    goto :goto_96

    :pswitch_b8
    iget-object p1, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    sget-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_360_144:Lcom/huawei/hms/ads/BannerAdSize;

    goto :goto_96

    :pswitch_bd
    iget-object p1, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    sget-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_ADVANCED:Lcom/huawei/hms/ads/BannerAdSize;

    goto :goto_96

    :pswitch_c2
    iget-object p1, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    sget-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_320_100:Lcom/huawei/hms/ads/BannerAdSize;

    goto :goto_96

    :pswitch_c7
    iget-object p1, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    sget-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_300_250:Lcom/huawei/hms/ads/BannerAdSize;

    goto :goto_96

    :sswitch_data_cc
    .sparse-switch
        -0x77cdce8a -> :sswitch_84
        -0x746421a8 -> :sswitch_79
        -0x72609533 -> :sswitch_6e
        -0x6d90beac -> :sswitch_63
        0x28a2dd17 -> :sswitch_58
        0x2eb582de -> :sswitch_4d
        0x530c5814 -> :sswitch_42
        0x6fdbbd54 -> :sswitch_37
        0x70141b5f -> :sswitch_29
        0x71cc970e -> :sswitch_1b
        0x76b2c344 -> :sswitch_d
    .end sparse-switch

    :pswitch_data_fa
    .packed-switch 0x0
        :pswitch_c7
        :pswitch_c2
        :pswitch_bd
        :pswitch_b8
        :pswitch_b3
        :pswitch_ae
        :pswitch_a9
        :pswitch_a4
        :pswitch_9f
        :pswitch_9a
        :pswitch_92
    .end packed-switch
.end method


# virtual methods
.method public destroy()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/banner/BannerView;->V:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->S()V

    iget-object v0, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    invoke-interface {v0}, Lcom/huawei/hms/ads/r;->Code()V

    return-void
.end method

.method public getAdId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    invoke-interface {v0}, Lcom/huawei/hms/ads/r;->B()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAdListener()Lcom/huawei/hms/ads/AdListener;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    invoke-interface {v0}, Lcom/huawei/hms/ads/r;->C()Lcom/huawei/hms/ads/AdListener;

    move-result-object v0

    return-object v0
.end method

.method public getBannerAdSize()Lcom/huawei/hms/ads/BannerAdSize;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    invoke-interface {v0}, Lcom/huawei/hms/ads/r;->Z()Lcom/huawei/hms/ads/BannerAdSize;

    move-result-object v0

    return-object v0
.end method

.method public isLoading()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    invoke-interface {v0}, Lcom/huawei/hms/ads/r;->S()Z

    move-result v0

    return v0
.end method

.method public loadAd(Lcom/huawei/hms/ads/AdParam;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/r;->Code(Lcom/huawei/hms/ads/AdParam;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    invoke-interface {p1, p0}, Lcom/huawei/hms/ads/r;->Code(Lcom/huawei/hms/ads/banner/BannerView;)V

    return-void
.end method

.method public pause()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    invoke-interface {v0}, Lcom/huawei/hms/ads/r;->V()V

    return-void
.end method

.method public resume()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    invoke-interface {v0}, Lcom/huawei/hms/ads/r;->I()V

    return-void
.end method

.method public setAdId(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/r;->Code(Ljava/lang/String;)V

    return-void
.end method

.method public setAdListener(Lcom/huawei/hms/ads/AdListener;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/r;->Code(Lcom/huawei/hms/ads/AdListener;)V

    return-void
.end method

.method public setBannerAdSize(Lcom/huawei/hms/ads/BannerAdSize;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/r;->Code(Lcom/huawei/hms/ads/BannerAdSize;)V

    return-void
.end method

.method public setBannerRefresh(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/r;->Code(J)V

    return-void
.end method

.method public setContentBundle(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/r;->V(Ljava/lang/String;)V

    return-void
.end method

.method public setRewardVerifyConfig(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/banner/BannerView;->I:Lcom/huawei/hms/ads/r;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/r;->Code(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V

    return-void
.end method
