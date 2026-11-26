###### Class com.huawei.hms.ads.aa (com.huawei.hms.ads.aa)
.class public Lcom/huawei/hms/ads/aa;
.super Ljava/lang/Object;


# instance fields
.field private B:Ljava/lang/String;

.field private C:Lcom/huawei/hms/ads/reward/OnMetadataChangedListener;

.field private D:Landroid/os/Bundle;

.field private I:Landroid/content/Context;

.field private L:Ljava/lang/String;

.field private S:Lcom/huawei/hms/ads/reward/RewardAdListener;

.field private V:Lcom/huawei/hms/ads/aa$a;

.field private Z:Lcom/huawei/hms/ads/AdListener;

.field private a:J

.field private b:J

.field private c:J

.field private d:Lcom/huawei/hms/ads/App;

.field private e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/inter/data/IInterstitialAd;",
            ">;"
        }
    .end annotation
.end field

.field private f:Lcom/huawei/hms/ads/inter/data/IInterstitialAd;

.field private g:Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

.field private h:Lcom/huawei/openalliance/ad/inter/listeners/i;

.field private i:Ljava/lang/Integer;

.field private j:Lcom/huawei/hms/ads/inter/listeners/IInterstitialAdStatusListener;

.field private k:Lcom/huawei/openalliance/ad/inter/listeners/INonwifiActionListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/huawei/hms/ads/aa$a;->Code:Lcom/huawei/hms/ads/aa$a;

    iput-object v0, p0, Lcom/huawei/hms/ads/aa;->V:Lcom/huawei/hms/ads/aa$a;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/aa;->e:Ljava/util/List;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/hms/ads/aa;->f:Lcom/huawei/hms/ads/inter/data/IInterstitialAd;

    new-instance v0, Lcom/huawei/hms/ads/aa$b;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/aa$b;-><init>(Lcom/huawei/hms/ads/aa;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/aa;->j:Lcom/huawei/hms/ads/inter/listeners/IInterstitialAdStatusListener;

    new-instance v0, Lcom/huawei/hms/ads/aa$1;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/aa$1;-><init>(Lcom/huawei/hms/ads/aa;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/aa;->k:Lcom/huawei/openalliance/ad/inter/listeners/INonwifiActionListener;

    iput-object p1, p0, Lcom/huawei/hms/ads/aa;->I:Landroid/content/Context;

    return-void
.end method

.method public static synthetic B(Lcom/huawei/hms/ads/aa;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/aa;->L:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic C(Lcom/huawei/hms/ads/aa;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/aa;->e:Ljava/util/List;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/aa;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/hms/ads/aa;->c:J

    return-wide p1
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/AdListener;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/aa;->Z:Lcom/huawei/hms/ads/AdListener;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/aa;Lcom/huawei/hms/ads/aa$a;)Lcom/huawei/hms/ads/aa$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/aa;->V:Lcom/huawei/hms/ads/aa$a;

    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/aa;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/aa;->L:Ljava/lang/String;

    return-object p1
.end method

.method private Code(I)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onAdFailed, errorCode:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "InterstitialAdManager"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/hms/ads/aa$3;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/aa$3;-><init>(Lcom/huawei/hms/ads/aa;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method private Code(Landroid/content/Context;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/inter/data/IInterstitialAd;

    if-eqz v1, :cond_6

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/inter/data/e;->Z()Z

    move-result v2

    if-nez v2, :cond_6

    iput-object v1, p0, Lcom/huawei/hms/ads/aa;->f:Lcom/huawei/hms/ads/inter/data/IInterstitialAd;

    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->g:Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

    invoke-interface {v1, v0}, Lcom/huawei/openalliance/ad/inter/data/d;->Code(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->S:Lcom/huawei/hms/ads/reward/RewardAdListener;

    invoke-interface {v1, v0}, Lcom/huawei/hms/ads/inter/data/IInterstitialAd;->setRewardAdListener(Lcom/huawei/hms/ads/reward/RewardAdListener;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->k:Lcom/huawei/openalliance/ad/inter/listeners/INonwifiActionListener;

    invoke-interface {v1, v0}, Lcom/huawei/hms/ads/inter/data/IInterstitialAd;->setNonwifiActionListener(Lcom/huawei/openalliance/ad/inter/listeners/INonwifiActionListener;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->j:Lcom/huawei/hms/ads/inter/listeners/IInterstitialAdStatusListener;

    invoke-static {}, Lcom/TryRoom;->DianePie()V

    :cond_30
    return-void
.end method

.method private Code(Lcom/huawei/hms/ads/AdParam;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)V
    .registers 6

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v2, p0, Lcom/huawei/hms/ads/aa;->B:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Lcom/huawei/hms/ads/aa;->I:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/m;->I(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Ljava/util/List;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->V(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/hms/ads/aa;->I:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->orientation:I

    if-ne v2, v1, :cond_28

    goto :goto_29

    :cond_28
    const/4 v1, 0x0

    :goto_29
    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/aa;->I:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/d;->Z(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->I(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/aa;->I:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/d;->B(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Z(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->i:Ljava/lang/Integer;

    if-eqz v0, :cond_47

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->S(Ljava/lang/Integer;)V

    :cond_47
    if-eqz p1, :cond_97

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->V()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/cj;->Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/RequestOptions;->getApp()Lcom/huawei/hms/ads/App;

    move-result-object v1

    if-eqz v1, :cond_59

    iput-object v1, p0, Lcom/huawei/hms/ads/aa;->d:Lcom/huawei/hms/ads/App;

    :cond_59
    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->getGender()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->S(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->getTargetingContentUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->V(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->getKeywords()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Ljava/util/Set;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/aa;->d:Lcom/huawei/hms/ads/App;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Lcom/huawei/hms/ads/App;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->I()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->I(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->C()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->C(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->Code()Landroid/location/Location;

    move-result-object v0

    if-eqz v0, :cond_97

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->Code()Landroid/location/Location;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Landroid/location/Location;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    :cond_97
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/aa;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/aa;->Code(I)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/aa;Ljava/util/Map;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/aa;->V(Ljava/util/Map;)V

    return-void
.end method

.method private Code(Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/inter/data/IInterstitialAd;",
            ">;>;)V"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onAdsLoaded, size:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_12

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :goto_13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "InterstitialAdManager"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/hms/ads/aa$4;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/aa$4;-><init>(Lcom/huawei/hms/ads/aa;Ljava/util/Map;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic D(Lcom/huawei/hms/ads/aa;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/hms/ads/aa;->b:J

    return-wide v0
.end method

.method public static synthetic F(Lcom/huawei/hms/ads/aa;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/hms/ads/aa;->a:J

    return-wide v0
.end method

.method private F()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->I:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_19

    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->Z:Lcom/huawei/hms/ads/AdListener;

    const/4 v2, 0x5

    if-eqz v0, :cond_11

    invoke-virtual {v0, v2}, Lcom/huawei/hms/ads/AdListener;->onAdFailed(I)V

    :cond_11
    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->S:Lcom/huawei/hms/ads/reward/RewardAdListener;

    if-eqz v0, :cond_18

    invoke-interface {v0, v2}, Lcom/huawei/hms/ads/reward/RewardAdListener;->onRewardAdFailedToLoad(I)V

    :cond_18
    return v1

    :cond_19
    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->V:Lcom/huawei/hms/ads/aa$a;

    sget-object v2, Lcom/huawei/hms/ads/aa$a;->V:Lcom/huawei/hms/ads/aa$a;

    const-string v3, "InterstitialAdManager"

    if-ne v0, v2, :cond_36

    const-string v0, "waiting for request finish"

    invoke-static {v3, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->Z:Lcom/huawei/hms/ads/AdListener;

    const/4 v2, 0x4

    if-eqz v0, :cond_2e

    invoke-virtual {v0, v2}, Lcom/huawei/hms/ads/AdListener;->onAdFailed(I)V

    :cond_2e
    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->S:Lcom/huawei/hms/ads/reward/RewardAdListener;

    if-eqz v0, :cond_35

    invoke-interface {v0, v2}, Lcom/huawei/hms/ads/reward/RewardAdListener;->onRewardAdFailedToLoad(I)V

    :cond_35
    return v1

    :cond_36
    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->B:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_53

    const-string v0, "empty ad ids"

    invoke-static {v3, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->Z:Lcom/huawei/hms/ads/AdListener;

    if-eqz v0, :cond_4b

    invoke-virtual {v0, v2}, Lcom/huawei/hms/ads/AdListener;->onAdFailed(I)V

    :cond_4b
    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->S:Lcom/huawei/hms/ads/reward/RewardAdListener;

    if-eqz v0, :cond_52

    invoke-interface {v0, v2}, Lcom/huawei/hms/ads/reward/RewardAdListener;->onRewardAdFailedToLoad(I)V

    :cond_52
    return v1

    :cond_53
    return v2
.end method

.method public static synthetic I(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/inter/data/IInterstitialAd;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/aa;->f:Lcom/huawei/hms/ads/inter/data/IInterstitialAd;

    return-object p0
.end method

.method public static synthetic L(Lcom/huawei/hms/ads/aa;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/hms/ads/aa;->c:J

    return-wide v0
.end method

.method public static synthetic S(Lcom/huawei/hms/ads/aa;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/aa;->I:Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/aa;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/hms/ads/aa;->b:J

    return-wide p1
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/reward/RewardAdListener;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/aa;->S:Lcom/huawei/hms/ads/reward/RewardAdListener;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/aa;Ljava/util/Map;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/aa;->Code(Ljava/util/Map;)V

    return-void
.end method

.method private V(Ljava/util/Map;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/inter/data/IInterstitialAd;",
            ">;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_63

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_63

    :cond_9
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_11
    :goto_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_24

    goto :goto_11

    :cond_24
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_28
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/inter/data/IInterstitialAd;

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/inter/data/d;->g()Z

    move-result v2

    if-nez v2, :cond_46

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/inter/data/e;->V()Z

    move-result v2

    if-eqz v2, :cond_46

    iget-object v2, p0, Lcom/huawei/hms/ads/aa;->e:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_28

    :cond_46
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ad is invalid, content id:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/inter/data/d;->L()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "InterstitialAdManager"

    invoke-static {v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_28

    :cond_5e
    iget-object p1, p0, Lcom/huawei/hms/ads/aa;->C:Lcom/huawei/hms/ads/reward/OnMetadataChangedListener;

    if-eqz p1, :cond_63

    nop

    :cond_63
    :goto_63
    return-void
.end method

.method public static synthetic Z(Lcom/huawei/hms/ads/aa;)Lcom/huawei/openalliance/ad/inter/listeners/i;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/aa;->h:Lcom/huawei/openalliance/ad/inter/listeners/i;

    return-object p0
.end method


# virtual methods
.method public final C()Landroid/os/Bundle;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->D:Landroid/os/Bundle;

    if-nez v0, :cond_9

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    :cond_9
    return-object v0
.end method

.method public final Code()Lcom/huawei/hms/ads/AdListener;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->Z:Lcom/huawei/hms/ads/AdListener;

    return-object v0
.end method

.method public final Code(Landroid/app/Activity;)V
    .registers 4

    const-string v0, "InterstitialAdManager"

    const-string v1, "show activity"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/aa;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public final Code(Lcom/huawei/hms/ads/AdListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/aa;->Z:Lcom/huawei/hms/ads/AdListener;

    return-void
.end method

.method public final Code(Lcom/huawei/hms/ads/AdParam;)V
    .registers 11

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/hms/ads/aa;->a:J

    const-string v0, "loadAd"

    const-string v1, "InterstitialAdManager"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/hms/ads/aa;->F()Z

    move-result v0

    if-nez v0, :cond_14

    return-void

    :cond_14
    new-instance v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;-><init>()V

    invoke-direct {p0, p1, v0}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/AdParam;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/aa;->d:Lcom/huawei/hms/ads/App;

    if-eqz p1, :cond_33

    iget-object p1, p0, Lcom/huawei/hms/ads/aa;->I:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/w;->I(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_33

    const-string p1, "hms ver not support set appInfo."

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x2c2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/aa;->Code(I)V

    return-void

    :cond_33
    iget-object p1, p0, Lcom/huawei/hms/ads/aa;->I:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->V()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/utils/af;->Code(Landroid/content/Context;Lcom/huawei/hms/ads/RequestOptions;)V

    sget-object p1, Lcom/huawei/hms/ads/aa$a;->V:Lcom/huawei/hms/ads/aa$a;

    iput-object p1, p0, Lcom/huawei/hms/ads/aa;->V:Lcom/huawei/hms/ads/aa$a;

    iget-object p1, p0, Lcom/huawei/hms/ads/aa;->e:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    new-instance p1, Lcom/huawei/openalliance/ad/beans/inner/BaseAdReqParam;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/beans/inner/BaseAdReqParam;-><init>()V

    iget-wide v1, p0, Lcom/huawei/hms/ads/aa;->a:J

    invoke-virtual {p1, v1, v2}, Lcom/huawei/openalliance/ad/beans/inner/BaseAdReqParam;->Code(J)V

    iget-object v3, p0, Lcom/huawei/hms/ads/aa;->I:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->S()Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    move-result-object v5

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lcom/huawei/hms/ads/aa$2;

    invoke-direct {v7, p0}, Lcom/huawei/hms/ads/aa$2;-><init>(Lcom/huawei/hms/ads/aa;)V

    const-class v8, Ljava/lang/String;

    const-string v4, "interstitial_ad_load"

    invoke-static/range {v3 .. v8}, Lcom/huawei/hms/ads/jd;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public final Code(Lcom/huawei/hms/ads/reward/OnMetadataChangedListener;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->C:Lcom/huawei/hms/ads/reward/OnMetadataChangedListener;

    if-eqz v0, :cond_b

    const-string v0, "InterstitialAdManager"

    const-string v1, "Update ad metadata listener."

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    iput-object p1, p0, Lcom/huawei/hms/ads/aa;->C:Lcom/huawei/hms/ads/reward/OnMetadataChangedListener;

    return-void
.end method

.method public final Code(Lcom/huawei/hms/ads/reward/RewardAdListener;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->S:Lcom/huawei/hms/ads/reward/RewardAdListener;

    if-eqz v0, :cond_b

    const-string v0, "InterstitialAdManager"

    const-string v1, "Update rewarded video listener."

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    iput-object p1, p0, Lcom/huawei/hms/ads/aa;->S:Lcom/huawei/hms/ads/reward/RewardAdListener;

    return-void
.end method

.method public final Code(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/aa;->g:Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/listeners/i;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/aa;->h:Lcom/huawei/openalliance/ad/inter/listeners/i;

    return-void
.end method

.method public Code(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/aa;->i:Ljava/lang/Integer;

    return-void
.end method

.method public final Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/aa;->B:Ljava/lang/String;

    return-void
.end method

.method public final I()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->e:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    :cond_a
    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/hms/ads/inter/data/IInterstitialAd;

    if-eqz v2, :cond_10

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/inter/data/e;->Z()Z

    move-result v2

    if-nez v2, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_26
    return v1
.end method

.method public final S()V
    .registers 3

    const-string v0, "InterstitialAdManager"

    const-string v1, "show"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->I:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/aa;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public final V()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->B:Ljava/lang/String;

    return-object v0
.end method

.method public final Z()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/aa;->V:Lcom/huawei/hms/ads/aa$a;

    sget-object v1, Lcom/huawei/hms/ads/aa$a;->V:Lcom/huawei/hms/ads/aa$a;

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

###### Class com.huawei.hms.ads.aa.AnonymousClass1 (com.huawei.hms.ads.aa$1)
.class Lcom/huawei/hms/ads/aa$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/listeners/INonwifiActionListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/aa;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/aa;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/aa$1;->Code:Lcom/huawei/hms/ads/aa;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(J)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;J)Z
    .registers 4

    const/4 p1, 0x0

    return p1
.end method

###### Class com.huawei.hms.ads.aa.AnonymousClass2 (com.huawei.hms.ads.aa$2)
.class Lcom/huawei/hms/ads/aa$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/aa;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/aa;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/aa$2;->Code:Lcom/huawei/hms/ads/aa;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object p1, p0, Lcom/huawei/hms/ads/aa$2;->Code:Lcom/huawei/hms/ads/aa;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/aa;J)J

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    const/16 v0, 0xc8

    if-ne p1, v0, :cond_ca

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Class;

    const-class v0, Ljava/util/List;

    const/4 v1, 0x0

    aput-object v0, p2, v1

    const-class v0, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v1, 0x1

    aput-object v0, p2, v1

    const-class v0, Ljava/util/Map;

    invoke-static {p1, v0, p2}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    iget-object p2, p0, Lcom/huawei/hms/ads/aa$2;->Code:Lcom/huawei/hms/ads/aa;

    invoke-static {p2}, Lcom/huawei/hms/ads/aa;->Z(Lcom/huawei/hms/ads/aa;)Lcom/huawei/openalliance/ad/inter/listeners/i;

    move-result-object p2

    if-eqz p2, :cond_3d

    iget-object p2, p0, Lcom/huawei/hms/ads/aa$2;->Code:Lcom/huawei/hms/ads/aa;

    invoke-static {p2}, Lcom/huawei/hms/ads/aa;->Z(Lcom/huawei/hms/ads/aa;)Lcom/huawei/openalliance/ad/inter/listeners/i;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/inter/listeners/i;->Code(Ljava/util/Map;)V

    :cond_3d
    const/16 p2, 0xcc

    if-eqz p1, :cond_af

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_af

    new-instance v0, Ljava/util/HashMap;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_58
    :goto_58
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_58

    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iget-object v5, p0, Lcom/huawei/hms/ads/aa$2;->Code:Lcom/huawei/hms/ads/aa;

    invoke-static {v5}, Lcom/huawei/hms/ads/aa;->B(Lcom/huawei/hms/ads/aa;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_9c

    iget-object v5, p0, Lcom/huawei/hms/ads/aa$2;->Code:Lcom/huawei/hms/ads/aa;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->K()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/aa;Ljava/lang/String;)Ljava/lang/String;

    :cond_9c
    new-instance v5, Lcom/huawei/hms/ads/inter/data/a;

    invoke-direct {v5, v4}, Lcom/huawei/hms/ads/inter/data/a;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7f

    :cond_a5
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_58

    :cond_a9
    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ai;->Code(Ljava/util/Map;)Z

    move-result p1

    if-eqz p1, :cond_b2

    :cond_af
    :goto_af
    iget-object p1, p0, Lcom/huawei/hms/ads/aa$2;->Code:Lcom/huawei/hms/ads/aa;

    goto :goto_d0

    :cond_b2
    iget-object p1, p0, Lcom/huawei/hms/ads/aa$2;->Code:Lcom/huawei/hms/ads/aa;

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/aa;Ljava/util/Map;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/aa$2;->Code:Lcom/huawei/hms/ads/aa;

    invoke-static {p1}, Lcom/huawei/hms/ads/aa;->C(Lcom/huawei/hms/ads/aa;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result p1

    if-eqz p1, :cond_c4

    goto :goto_af

    :cond_c4
    iget-object p1, p0, Lcom/huawei/hms/ads/aa$2;->Code:Lcom/huawei/hms/ads/aa;

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/aa;->V(Lcom/huawei/hms/ads/aa;Ljava/util/Map;)V

    goto :goto_d3

    :cond_ca
    iget-object p1, p0, Lcom/huawei/hms/ads/aa$2;->Code:Lcom/huawei/hms/ads/aa;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p2

    :goto_d0
    invoke-static {p1, p2}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/aa;I)V

    :goto_d3
    iget-object p1, p0, Lcom/huawei/hms/ads/aa$2;->Code:Lcom/huawei/hms/ads/aa;

    sget-object p2, Lcom/huawei/hms/ads/aa$a;->Code:Lcom/huawei/hms/ads/aa$a;

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/aa;Lcom/huawei/hms/ads/aa$a;)Lcom/huawei/hms/ads/aa$a;

    return-void
.end method

###### Class com.huawei.hms.ads.aa.AnonymousClass3 (com.huawei.hms.ads.aa$3)
.class Lcom/huawei/hms/ads/aa$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic V:Lcom/huawei/hms/ads/aa;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/aa;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/aa$3;->V:Lcom/huawei/hms/ads/aa;

    iput p2, p0, Lcom/huawei/hms/ads/aa$3;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$3;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/aa;->V(Lcom/huawei/hms/ads/aa;J)J

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$3;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/AdListener;

    move-result-object v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$3;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/AdListener;

    move-result-object v0

    iget v1, p0, Lcom/huawei/hms/ads/aa$3;->Code:I

    invoke-static {v1}, Lcom/huawei/hms/ads/ci;->Code(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/AdListener;->onAdFailed(I)V

    :cond_20
    iget-object v0, p0, Lcom/huawei/hms/ads/aa$3;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->Z(Lcom/huawei/hms/ads/aa;)Lcom/huawei/openalliance/ad/inter/listeners/i;

    move-result-object v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$3;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->Z(Lcom/huawei/hms/ads/aa;)Lcom/huawei/openalliance/ad/inter/listeners/i;

    move-result-object v0

    iget v1, p0, Lcom/huawei/hms/ads/aa$3;->Code:I

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/inter/listeners/i;->Code(I)V

    :cond_33
    iget-object v0, p0, Lcom/huawei/hms/ads/aa$3;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->V(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/reward/RewardAdListener;

    move-result-object v0

    if-eqz v0, :cond_4a

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$3;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->V(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/reward/RewardAdListener;

    move-result-object v0

    iget v1, p0, Lcom/huawei/hms/ads/aa$3;->Code:I

    invoke-static {v1}, Lcom/huawei/hms/ads/ci;->Code(I)I

    move-result v1

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/reward/RewardAdListener;->onRewardAdFailedToLoad(I)V

    :cond_4a
    iget-object v0, p0, Lcom/huawei/hms/ads/aa$3;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->S(Lcom/huawei/hms/ads/aa;)Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/huawei/hms/ads/aa$3;->Code:I

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$3;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->B(Lcom/huawei/hms/ads/aa;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$3;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->F(Lcom/huawei/hms/ads/aa;)J

    move-result-wide v6

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$3;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->D(Lcom/huawei/hms/ads/aa;)J

    move-result-wide v8

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$3;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->L(Lcom/huawei/hms/ads/aa;)J

    move-result-wide v10

    const/16 v4, 0xc

    const/4 v5, 0x0

    invoke-static/range {v1 .. v11}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;ILjava/lang/String;ILjava/util/Map;JJJ)V

    return-void
.end method

###### Class com.huawei.hms.ads.aa.AnonymousClass4 (com.huawei.hms.ads.aa$4)
.class Lcom/huawei/hms/ads/aa$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/util/Map;

.field final synthetic V:Lcom/huawei/hms/ads/aa;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/aa;Ljava/util/Map;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/aa$4;->V:Lcom/huawei/hms/ads/aa;

    iput-object p2, p0, Lcom/huawei/hms/ads/aa$4;->Code:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$4;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/aa;->V(Lcom/huawei/hms/ads/aa;J)J

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$4;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/AdListener;

    move-result-object v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$4;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/AdListener;

    move-result-object v0

    nop

    :cond_18
    iget-object v0, p0, Lcom/huawei/hms/ads/aa$4;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->V(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/reward/RewardAdListener;

    move-result-object v0

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$4;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->V(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/reward/RewardAdListener;

    move-result-object v0

    nop

    :cond_27
    iget-object v0, p0, Lcom/huawei/hms/ads/aa$4;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->S(Lcom/huawei/hms/ads/aa;)Landroid/content/Context;

    move-result-object v1

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$4;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->B(Lcom/huawei/hms/ads/aa;)Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lcom/huawei/hms/ads/aa$4;->Code:Ljava/util/Map;

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$4;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->F(Lcom/huawei/hms/ads/aa;)J

    move-result-wide v6

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$4;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->D(Lcom/huawei/hms/ads/aa;)J

    move-result-wide v8

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$4;->V:Lcom/huawei/hms/ads/aa;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->L(Lcom/huawei/hms/ads/aa;)J

    move-result-wide v10

    const/16 v2, 0xc8

    const/16 v4, 0xc

    invoke-static/range {v1 .. v11}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;ILjava/lang/String;ILjava/util/Map;JJJ)V

    return-void
.end method

###### Class com.huawei.hms.ads.aa.a (com.huawei.hms.ads.aa$a)
.class final enum Lcom/huawei/hms/ads/aa$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/huawei/hms/ads/aa$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum Code:Lcom/huawei/hms/ads/aa$a;

.field private static final synthetic I:[Lcom/huawei/hms/ads/aa$a;

.field public static final enum V:Lcom/huawei/hms/ads/aa$a;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lcom/huawei/hms/ads/aa$a;

    const-string v1, "IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/huawei/hms/ads/aa$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/huawei/hms/ads/aa$a;->Code:Lcom/huawei/hms/ads/aa$a;

    new-instance v1, Lcom/huawei/hms/ads/aa$a;

    const-string v3, "LOADING"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/huawei/hms/ads/aa$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/huawei/hms/ads/aa$a;->V:Lcom/huawei/hms/ads/aa$a;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/huawei/hms/ads/aa$a;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/huawei/hms/ads/aa$a;->I:[Lcom/huawei/hms/ads/aa$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/hms/ads/aa$a;
    .registers 2

    const-class v0, Lcom/huawei/hms/ads/aa$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/hms/ads/aa$a;

    return-object p0
.end method

.method public static values()[Lcom/huawei/hms/ads/aa$a;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/aa$a;->I:[Lcom/huawei/hms/ads/aa$a;

    invoke-virtual {v0}, [Lcom/huawei/hms/ads/aa$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/hms/ads/aa$a;

    return-object v0
.end method

###### Class com.huawei.hms.ads.aa.b (com.huawei.hms.ads.aa$b)
.class Lcom/huawei/hms/ads/aa$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/inter/listeners/IInterstitialAdStatusListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private Code:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/hms/ads/aa;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/aa;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/aa$b;->Code:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onAdClicked()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$b;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/aa;

    if-eqz v0, :cond_15

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/AdListener;

    move-result-object v1

    if-eqz v1, :cond_15

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/AdListener;

    move-result-object v0

    nop

    :cond_15
    return-void
.end method

.method public onAdClosed()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$b;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/aa;

    if-eqz v0, :cond_24

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/AdListener;

    move-result-object v1

    if-eqz v1, :cond_17

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/AdListener;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/hms/ads/AdListener;->onAdClosed()V

    :cond_17
    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->V(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/reward/RewardAdListener;

    move-result-object v1

    if-eqz v1, :cond_24

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->V(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/reward/RewardAdListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/reward/RewardAdListener;->onRewardAdClosed()V

    :cond_24
    return-void
.end method

.method public onAdCompleted()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$b;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/aa;

    if-eqz v0, :cond_17

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->V(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/reward/RewardAdListener;

    move-result-object v1

    if-eqz v1, :cond_17

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->V(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/reward/RewardAdListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/reward/RewardAdListener;->onRewardAdCompleted()V

    :cond_17
    return-void
.end method

.method public onAdError(II)V
    .registers 5

    iget-object p2, p0, Lcom/huawei/hms/ads/aa$b;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/hms/ads/aa;

    if-eqz p2, :cond_2c

    invoke-static {p2}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/AdListener;

    move-result-object v0

    if-eqz v0, :cond_1b

    invoke-static {p2}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/AdListener;

    move-result-object v0

    invoke-static {p1}, Lcom/huawei/hms/ads/ci;->Code(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/AdListener;->onAdFailed(I)V

    :cond_1b
    invoke-static {p2}, Lcom/huawei/hms/ads/aa;->V(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/reward/RewardAdListener;

    move-result-object v0

    if-eqz v0, :cond_2c

    invoke-static {p2}, Lcom/huawei/hms/ads/aa;->V(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/reward/RewardAdListener;

    move-result-object p2

    invoke-static {p1}, Lcom/huawei/hms/ads/ci;->Code(I)I

    move-result p1

    invoke-interface {p2, p1}, Lcom/huawei/hms/ads/reward/RewardAdListener;->onRewardAdFailedToLoad(I)V

    :cond_2c
    return-void
.end method

.method public onAdShown()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$b;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/aa;

    if-eqz v0, :cond_22

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/AdListener;

    move-result-object v1

    if-eqz v1, :cond_15

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/AdListener;

    move-result-object v1

    nop

    :cond_15
    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->V(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/reward/RewardAdListener;

    move-result-object v1

    if-eqz v1, :cond_22

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->V(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/reward/RewardAdListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/reward/RewardAdListener;->onRewardAdOpened()V

    :cond_22
    return-void
.end method

.method public onLeftApp()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$b;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/aa;

    if-eqz v0, :cond_22

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/AdListener;

    move-result-object v1

    if-eqz v1, :cond_15

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/AdListener;

    move-result-object v1

    nop

    :cond_15
    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->V(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/reward/RewardAdListener;

    move-result-object v1

    if-eqz v1, :cond_22

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->V(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/reward/RewardAdListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/reward/RewardAdListener;->onRewardAdLeftApp()V

    :cond_22
    return-void
.end method

.method public onRewarded()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/aa$b;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/aa;

    if-eqz v0, :cond_22

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->V(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/reward/RewardAdListener;

    move-result-object v1

    if-eqz v1, :cond_22

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->V(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/reward/RewardAdListener;

    move-result-object v1

    new-instance v2, Lcom/huawei/hms/ads/cb;

    invoke-static {v0}, Lcom/huawei/hms/ads/aa;->I(Lcom/huawei/hms/ads/aa;)Lcom/huawei/hms/ads/inter/data/IInterstitialAd;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/data/e;->B()Lcom/huawei/openalliance/ad/inter/data/RewardItem;

    move-result-object v0

    invoke-direct {v2, v0}, Lcom/huawei/hms/ads/cb;-><init>(Lcom/huawei/openalliance/ad/inter/data/RewardItem;)V

    nop

    :cond_22
    return-void
.end method
