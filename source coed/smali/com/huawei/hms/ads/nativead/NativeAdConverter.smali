###### Class com.huawei.hms.ads.nativead.NativeAdConverter (com.huawei.hms.ads.nativead.NativeAdConverter)
.class public Lcom/huawei/hms/ads/nativead/NativeAdConverter;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static deserialization(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/hms/ads/nativead/NativeAd;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/huawei/hms/ads/nativead/NativeAdConverter;->deserialization(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;)Lcom/huawei/hms/ads/nativead/NativeAd;

    move-result-object p0

    return-object p0
.end method

.method public static deserialization(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;)Lcom/huawei/hms/ads/nativead/NativeAd;
    .registers 4
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/data/g$a;->Code(Ljava/lang/String;)Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object p1

    if-eqz p1, :cond_11

    new-instance v0, Lcom/huawei/hms/ads/bw;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/bw;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/g;)V

    if-eqz p2, :cond_10

    invoke-virtual {v0, p2}, Lcom/huawei/hms/ads/bw;->Code(Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;)V

    :cond_10
    return-object v0

    :cond_11
    const/4 p0, 0x0

    return-object p0
.end method

.method public static serialization(Lcom/huawei/hms/ads/nativead/NativeAd;)Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    instance-of v0, p0, Lcom/huawei/hms/ads/bw;

    if-eqz v0, :cond_f

    check-cast p0, Lcom/huawei/hms/ads/bw;

    invoke-virtual {p0}, Lcom/huawei/hms/ads/bw;->Code()Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/inter/data/g$a;->Code(Lcom/huawei/openalliance/ad/inter/data/g;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_f
    const/4 p0, 0x0

    return-object p0
.end method
