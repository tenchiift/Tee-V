###### Class com.huawei.hms.ads.gv (com.huawei.hms.ads.gv)
.class public Lcom/huawei/hms/ads/gv;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/hms/ads/gw;
    .registers 2

    if-nez p0, :cond_8

    new-instance p0, Lcom/huawei/hms/ads/gu;

    invoke-direct {p0}, Lcom/huawei/hms/ads/gu;-><init>()V

    return-object p0

    :cond_8
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->s()Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    move-result-object v0

    if-nez v0, :cond_31

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->t()Lcom/huawei/openalliance/ad/beans/metadata/MediaFile;

    move-result-object v0

    if-eqz v0, :cond_25

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->t()Lcom/huawei/openalliance/ad/beans/metadata/MediaFile;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/beans/metadata/MediaFile;->Code()Ljava/lang/String;

    move-result-object p0

    const-string v0, "video/mp4"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_25

    goto :goto_31

    :cond_25
    invoke-static {}, Lcom/huawei/hms/ads/gr;->Code()Z

    move-result p0

    if-eqz p0, :cond_3d

    new-instance p0, Lcom/huawei/hms/ads/gr;

    invoke-direct {p0}, Lcom/huawei/hms/ads/gr;-><init>()V

    return-object p0

    :cond_31
    :goto_31
    invoke-static {}, Lcom/huawei/hms/ads/gz;->C()Z

    move-result p0

    if-eqz p0, :cond_3d

    new-instance p0, Lcom/huawei/hms/ads/gz;

    invoke-direct {p0}, Lcom/huawei/hms/ads/gz;-><init>()V

    return-object p0

    :cond_3d
    new-instance p0, Lcom/huawei/hms/ads/gu;

    invoke-direct {p0}, Lcom/huawei/hms/ads/gu;-><init>()V

    return-object p0
.end method
