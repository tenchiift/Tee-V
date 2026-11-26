###### Class com.huawei.hms.ads.InterstitialAd (com.huawei.hms.ads.InterstitialAd)
.class public Lcom/huawei/hms/ads/InterstitialAd;
.super Ljava/lang/Object;


# instance fields
.field private final Code:Lcom/huawei/hms/ads/aa;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/huawei/hms/ads/aa;

    invoke-direct {v0, p1}, Lcom/huawei/hms/ads/aa;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/InterstitialAd;->Code:Lcom/huawei/hms/ads/aa;

    return-void
.end method


# virtual methods
.method public final getAdId()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/InterstitialAd;->Code:Lcom/huawei/hms/ads/aa;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/aa;->V()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getAdListener()Lcom/huawei/hms/ads/AdListener;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/InterstitialAd;->Code:Lcom/huawei/hms/ads/aa;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/aa;->Code()Lcom/huawei/hms/ads/AdListener;

    move-result-object v0

    return-object v0
.end method

.method public final getAdMetadata()Landroid/os/Bundle;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/InterstitialAd;->Code:Lcom/huawei/hms/ads/aa;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/aa;->C()Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method

.method public final isLoaded()Z
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/InterstitialAd;->Code:Lcom/huawei/hms/ads/aa;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/aa;->I()Z

    move-result v0

    return v0
.end method

.method public final isLoading()Z
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/InterstitialAd;->Code:Lcom/huawei/hms/ads/aa;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/aa;->Z()Z

    move-result v0

    return v0
.end method

.method public final loadAd(Lcom/huawei/hms/ads/AdParam;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/InterstitialAd;->Code:Lcom/huawei/hms/ads/aa;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/AdParam;)V

    return-void
.end method

.method public final setAdId(Ljava/lang/String;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/InterstitialAd;->Code:Lcom/huawei/hms/ads/aa;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/aa;->Code(Ljava/lang/String;)V

    return-void
.end method

.method public final setAdListener(Lcom/huawei/hms/ads/AdListener;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/InterstitialAd;->Code:Lcom/huawei/hms/ads/aa;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/AdListener;)V

    return-void
.end method

.method public final setAdMetadataListener(Lcom/huawei/hms/ads/reward/OnMetadataChangedListener;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/InterstitialAd;->Code:Lcom/huawei/hms/ads/aa;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/reward/OnMetadataChangedListener;)V

    return-void
.end method

.method public final setRewardAdListener(Lcom/huawei/hms/ads/reward/RewardAdListener;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/InterstitialAd;->Code:Lcom/huawei/hms/ads/aa;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/reward/RewardAdListener;)V

    return-void
.end method

.method public final setRewardVerifyConfig(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/InterstitialAd;->Code:Lcom/huawei/hms/ads/aa;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/aa;->Code(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V

    return-void
.end method

.method public final show()V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/InterstitialAd;->Code:Lcom/huawei/hms/ads/aa;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/aa;->S()V

    return-void
.end method

.method public final show(Landroid/app/Activity;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/InterstitialAd;->Code:Lcom/huawei/hms/ads/aa;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/aa;->Code(Landroid/app/Activity;)V

    return-void
.end method
