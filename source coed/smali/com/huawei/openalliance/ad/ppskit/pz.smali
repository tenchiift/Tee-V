###### Class com.huawei.openalliance.ad.ppskit.pz (com.huawei.openalliance.ad.ppskit.pz)
.class public Lcom/huawei/openalliance/ad/ppskit/pz;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)Lcom/huawei/openalliance/ad/ppskit/qa;
    .registers 2

    if-eqz p0, :cond_50

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_50

    :cond_9
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->b()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object v0

    if-nez v0, :cond_3e

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->s()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    move-result-object v0

    if-eqz v0, :cond_32

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->s()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->a()Ljava/lang/String;

    move-result-object p0

    const-string v0, "video/mp4"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_32

    goto :goto_3e

    :cond_32
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/pv;->a()Z

    move-result p0

    if-eqz p0, :cond_4a

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/pv;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/pv;-><init>()V

    return-object p0

    :cond_3e
    :goto_3e
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/qd;->f()Z

    move-result p0

    if-eqz p0, :cond_4a

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/qd;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;-><init>()V

    return-object p0

    :cond_4a
    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/py;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/py;-><init>()V

    return-object p0

    :cond_50
    :goto_50
    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/py;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/py;-><init>()V

    return-object p0
.end method
