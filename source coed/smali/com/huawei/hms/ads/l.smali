###### Class com.huawei.hms.ads.l (com.huawei.hms.ads.l)
.class public Lcom/huawei/hms/ads/l;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/r;
.implements Lcom/huawei/openalliance/ad/inter/listeners/d;
.implements Lcom/huawei/openalliance/ad/inter/listeners/o;


# static fields
.field private static final Code:Ljava/lang/String; = "l"


# instance fields
.field private B:Landroid/content/Context;

.field private I:Lcom/huawei/hms/ads/BannerAdSize;

.field private V:Lcom/huawei/hms/ads/AdListener;

.field private Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/views/PPSBannerView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/l;->B:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    return-void
.end method

.method private I(Lcom/huawei/hms/ads/BannerAdSize;)V
    .registers 12

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->B:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/huawei/hms/ads/BannerAdSize;->getWidthPx(Landroid/content/Context;)I

    move-result v0

    iget-object v1, p0, Lcom/huawei/hms/ads/l;->B:Landroid/content/Context;

    invoke-virtual {p1, v1}, Lcom/huawei/hms/ads/BannerAdSize;->getHeightPx(Landroid/content/Context;)I

    move-result v1

    iget-object v2, p0, Lcom/huawei/hms/ads/l;->B:Landroid/content/Context;

    invoke-virtual {p1, v2}, Lcom/huawei/hms/ads/AdSize;->V(Landroid/content/Context;)I

    move-result v2

    iget-object v3, p0, Lcom/huawei/hms/ads/l;->B:Landroid/content/Context;

    invoke-virtual {p1, v3}, Lcom/huawei/hms/ads/AdSize;->Code(Landroid/content/Context;)I

    move-result p1

    sget-object v3, Lcom/huawei/hms/ads/l;->Code:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v8, 0x4

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v4, v8, v9

    const/4 v4, 0x1

    aput-object v5, v8, v4

    const/4 v4, 0x2

    aput-object v6, v8, v4

    const/4 v4, 0x3

    aput-object v7, v8, v4

    const-string v4, "set advanced size width: %s height: %s reqW %s reqH %s"

    invoke-static {v3, v4, v8}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-lez v0, :cond_52

    if-lez v1, :cond_52

    if-lez v2, :cond_52

    if-gtz p1, :cond_47

    goto :goto_52

    :cond_47
    iget-object v3, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    new-instance v4, Lcom/huawei/openalliance/ad/inter/data/b;

    invoke-direct {v4, v0, v1, v2, p1}, Lcom/huawei/openalliance/ad/inter/data/b;-><init>(IIII)V

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setBannerSize(Lcom/huawei/openalliance/ad/inter/data/b;)V

    return-void

    :cond_52
    :goto_52
    iget-object p1, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    sget-object v0, Lcom/huawei/openalliance/ad/inter/data/b;->B:Lcom/huawei/openalliance/ad/inter/data/b;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setBannerSize(Lcom/huawei/openalliance/ad/inter/data/b;)V

    return-void
.end method

.method private V(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->V:Lcom/huawei/hms/ads/AdListener;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/AdListener;->onAdFailed(I)V

    :cond_7
    return-void
.end method

.method private V(Lcom/huawei/hms/ads/AdParam;)V
    .registers 6

    if-eqz p1, :cond_46

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    if-eqz v0, :cond_46

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->V()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setRequestOptions(Lcom/huawei/hms/ads/RequestOptions;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->Code()Landroid/location/Location;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setLocation(Landroid/location/Location;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->C()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setContentBundle(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->B:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->Z()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->setCountryCode(Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/inter/data/s;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->getKeywords()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->getGender()I

    move-result v2

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->getTargetingContentUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->I()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, v2, v3, p1}, Lcom/huawei/openalliance/ad/inter/data/s;-><init>(Ljava/util/Set;ILjava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setTargetingInfo(Lcom/huawei/openalliance/ad/inter/data/s;)V

    :cond_46
    return-void
.end method

.method private V(Lcom/huawei/hms/ads/BannerAdSize;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->B:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/huawei/hms/ads/BannerAdSize;->getWidthPx(Landroid/content/Context;)I

    move-result v0

    iget-object v1, p0, Lcom/huawei/hms/ads/l;->B:Landroid/content/Context;

    invoke-virtual {p1, v1}, Lcom/huawei/hms/ads/BannerAdSize;->getHeightPx(Landroid/content/Context;)I

    move-result p1

    iget-object v1, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    new-instance v2, Lcom/huawei/openalliance/ad/inter/data/b;

    invoke-direct {v2, v0, p1}, Lcom/huawei/openalliance/ad/inter/data/b;-><init>(II)V

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setBannerSize(Lcom/huawei/openalliance/ad/inter/data/b;)V

    return-void
.end method


# virtual methods
.method public B()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->getAdId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public C()Lcom/huawei/hms/ads/AdListener;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->V:Lcom/huawei/hms/ads/AdListener;

    return-object v0
.end method

.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V()V

    return-void
.end method

.method public Code(I)V
    .registers 2

    invoke-static {p1}, Lcom/huawei/hms/ads/ci;->Code(I)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/l;->V(I)V

    return-void
.end method

.method public Code(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setBannerRefresh(J)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/AdListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/l;->V:Lcom/huawei/hms/ads/AdListener;

    iget-object p1, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setAdListener(Lcom/huawei/openalliance/ad/inter/listeners/d;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setOnBannerAdStatusTrackingListener(Lcom/huawei/openalliance/ad/inter/listeners/o;)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/AdParam;)V
    .registers 5

    sget-object v0, Lcom/huawei/hms/ads/l;->Code:Ljava/lang/String;

    const-string v1, "load banner "

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v1, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_INVALID:Lcom/huawei/hms/ads/BannerAdSize;

    iget-object v2, p0, Lcom/huawei/hms/ads/l;->I:Lcom/huawei/hms/ads/BannerAdSize;

    invoke-virtual {v1, v2}, Lcom/huawei/hms/ads/BannerAdSize;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1b

    const-string p1, "invalid ad size"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v2}, Lcom/huawei/hms/ads/l;->V(I)V

    return-void

    :cond_1b
    iget-object v1, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->getAdId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-direct {p0, v2}, Lcom/huawei/hms/ads/l;->V(I)V

    const-string p1, " ad id is empty."

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_30
    invoke-static {}, Lcom/huawei/hms/ads/k;->Code()Lcom/huawei/hms/ads/k;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/l;->B:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/k;->Code(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/l;->V(Lcom/huawei/hms/ads/AdParam;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code()V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/BannerAdSize;)V
    .registers 7

    if-nez p1, :cond_a

    sget-object p1, Lcom/huawei/hms/ads/l;->Code:Ljava/lang/String;

    const-string v0, "invalid para."

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    sget-object v0, Lcom/huawei/hms/ads/l;->Code:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/BannerAdSize;->getWidth()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/BannerAdSize;->getHeight()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v2, v3, v1

    const-string v1, "setBannerAdSize width: %s  height: %s"

    invoke-static {v0, v1, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/huawei/hms/ads/l;->I:Lcom/huawei/hms/ads/BannerAdSize;

    sget-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_DYNAMIC:Lcom/huawei/hms/ads/BannerAdSize;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/BannerAdSize;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_53

    sget-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_SMART:Lcom/huawei/hms/ads/BannerAdSize;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/BannerAdSize;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    goto :goto_53

    :cond_3d
    sget-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_INVALID:Lcom/huawei/hms/ads/BannerAdSize;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/BannerAdSize;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_48

    iput-object v0, p0, Lcom/huawei/hms/ads/l;->I:Lcom/huawei/hms/ads/BannerAdSize;

    return-void

    :cond_48
    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/l;->I(Lcom/huawei/hms/ads/BannerAdSize;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    sget-object v0, Lcom/huawei/openalliance/ad/constant/w;->aL:Ljava/lang/Integer;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setIsSmart(Ljava/lang/Integer;)V

    return-void

    :cond_53
    :goto_53
    sget-object p1, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_SMART:Lcom/huawei/hms/ads/BannerAdSize;

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/l;->V(Lcom/huawei/hms/ads/BannerAdSize;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    sget-object v0, Lcom/huawei/openalliance/ad/constant/w;->aK:Ljava/lang/Integer;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setIsSmart(Ljava/lang/Integer;)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/banner/BannerView;)V
    .registers 7

    if-eqz p1, :cond_41

    sget-object v0, Lcom/huawei/hms/ads/AdSize;->AD_SIZE_SMART:Lcom/huawei/hms/ads/AdSize;

    iget-object v1, p0, Lcom/huawei/hms/ads/l;->I:Lcom/huawei/hms/ads/BannerAdSize;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/AdSize;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_41

    :cond_d
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_41

    sget-object v0, Lcom/huawei/hms/ads/l;->Code:Ljava/lang/String;

    iget v1, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v2, v3, v1

    const-string v1, "layoutParams width: %s height: "

    invoke-static {v0, v1, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v1, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-gez v1, :cond_37

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ltz p1, :cond_41

    :cond_37
    const-string p1, "Smart banner is not suitable for fixed AdView."

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {p1, v4}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setAdContainerSizeMatched(Z)V

    :cond_41
    :goto_41
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setRewardVerifyConfig(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setAdId(Ljava/lang/String;)V

    return-void
.end method

.method public D()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->V:Lcom/huawei/hms/ads/AdListener;

    if-eqz v0, :cond_5

    nop

    :cond_5
    return-void
.end method

.method public F()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->V:Lcom/huawei/hms/ads/AdListener;

    if-eqz v0, :cond_5

    nop

    :cond_5
    return-void
.end method

.method public I()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Z()V

    return-void
.end method

.method public L()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->V:Lcom/huawei/hms/ads/AdListener;

    if-eqz v0, :cond_5

    nop

    :cond_5
    return-void
.end method

.method public S()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->C()Z

    move-result v0

    return v0
.end method

.method public V()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->I()V

    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setContentBundle(Ljava/lang/String;)V

    return-void
.end method

.method public Z()Lcom/huawei/hms/ads/BannerAdSize;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->I:Lcom/huawei/hms/ads/BannerAdSize;

    return-object v0
.end method

.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->V:Lcom/huawei/hms/ads/AdListener;

    if-eqz v0, :cond_5

    nop

    :cond_5
    return-void
.end method

.method public b()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->V:Lcom/huawei/hms/ads/AdListener;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/huawei/hms/ads/AdListener;->onAdClosed()V

    :cond_7
    return-void
.end method

.method public c()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/l;->V:Lcom/huawei/hms/ads/AdListener;

    if-eqz v0, :cond_5

    nop

    :cond_5
    return-void
.end method
