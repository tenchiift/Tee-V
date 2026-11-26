###### Class com.huawei.hms.ads.HwAds (com.huawei.hms.ads.HwAds)
.class public Lcom/huawei/hms/ads/HwAds;
.super Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAppActivateStyle()I
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-static {}, Lcom/huawei/hms/ads/k;->Code()Lcom/huawei/hms/ads/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/k;->C()I

    move-result v0

    return v0
.end method

.method public static getRequestOptions()Lcom/huawei/hms/ads/RequestOptions;
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-static {}, Lcom/huawei/hms/ads/k;->Code()Lcom/huawei/hms/ads/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/k;->I()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v0

    return-object v0
.end method

.method public static getSDKVersion()Ljava/lang/String;
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-static {}, Lcom/huawei/hms/ads/k;->Code()Lcom/huawei/hms/ads/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/k;->V()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/huawei/hms/ads/HwAds;->init(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static init(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-static {}, Lcom/huawei/hms/ads/k;->Code()Lcom/huawei/hms/ads/k;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/huawei/hms/ads/k;->Code(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static isAppInstalledNotify()Z
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-static {}, Lcom/huawei/hms/ads/k;->Code()Lcom/huawei/hms/ads/k;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/k;->B()Z

    move-result v0

    return v0
.end method

.method public static setAppActivateStyle(I)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-static {}, Lcom/huawei/hms/ads/k;->Code()Lcom/huawei/hms/ads/k;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/huawei/hms/ads/k;->V(I)V

    return-void
.end method

.method public static setAppInstalledNotify(Z)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-static {}, Lcom/huawei/hms/ads/k;->Code()Lcom/huawei/hms/ads/k;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/huawei/hms/ads/k;->V(Z)V

    return-void
.end method

.method public static setBrand(I)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-static {}, Lcom/huawei/hms/ads/k;->Code()Lcom/huawei/hms/ads/k;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/huawei/hms/ads/k;->Code(I)V

    return-void
.end method

.method public static setConsent(Ljava/lang/String;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-static {}, Lcom/huawei/hms/ads/k;->Code()Lcom/huawei/hms/ads/k;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/huawei/hms/ads/k;->Code(Ljava/lang/String;)V

    return-void
.end method

.method public static setRequestOptions(Lcom/huawei/hms/ads/RequestOptions;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-static {}, Lcom/huawei/hms/ads/k;->Code()Lcom/huawei/hms/ads/k;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/huawei/hms/ads/k;->Code(Lcom/huawei/hms/ads/RequestOptions;)V

    return-void
.end method

.method public static setVideoMuted(Z)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-static {}, Lcom/huawei/hms/ads/k;->Code()Lcom/huawei/hms/ads/k;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/huawei/hms/ads/k;->Code(Z)V

    return-void
.end method

.method public static setVideoVolume(F)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-static {}, Lcom/huawei/hms/ads/k;->Code()Lcom/huawei/hms/ads/k;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/huawei/hms/ads/k;->Code(F)V

    return-void
.end method
