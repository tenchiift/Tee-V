###### Class com.huawei.hms.ads.gq (com.huawei.hms.ads.gq)
.class public Lcom/huawei/hms/ads/gq;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "AdSessionAgentFactory"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/gk;Z)Lcom/huawei/hms/ads/hl;
    .registers 11

    if-eqz p1, :cond_8e

    if-nez p0, :cond_6

    goto/16 :goto_8e

    :cond_6
    const-string v0, "AdSessionAgentFactory"

    if-eqz p3, :cond_1d

    if-eqz p2, :cond_12

    invoke-interface {p2}, Lcom/huawei/hms/ads/gk;->getOpenMeasureView()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_1d

    :cond_12
    const-string p0, "MeasureView is null"

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Lcom/huawei/hms/ads/gt;

    invoke-direct {p0}, Lcom/huawei/hms/ads/gt;-><init>()V

    return-object p0

    :cond_1d
    invoke-static {}, Lcom/huawei/hms/ads/gp;->Code()Z

    move-result v1

    if-eqz v1, :cond_88

    const-string v1, "AdSessionAgent is avalible"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/hms/ads/gp;

    invoke-direct {v1}, Lcom/huawei/hms/ads/gp;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ai()Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_39

    const-string p0, "Oms is null"

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_39
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->s()Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    move-result-object v3

    const/4 v4, 0x0

    if-nez v3, :cond_64

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->t()Lcom/huawei/openalliance/ad/beans/metadata/MediaFile;

    move-result-object v3

    if-eqz v3, :cond_57

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->t()Lcom/huawei/openalliance/ad/beans/metadata/MediaFile;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/MediaFile;->Code()Ljava/lang/String;

    move-result-object p1

    const-string v3, "video/mp4"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_57

    goto :goto_64

    :cond_57
    sget-object p1, Lcom/huawei/hms/ads/hi;->I:Lcom/huawei/hms/ads/hi;

    sget-object v3, Lcom/huawei/hms/ads/hn;->C:Lcom/huawei/hms/ads/hn;

    sget-object v5, Lcom/huawei/hms/ads/ho;->Code:Lcom/huawei/hms/ads/ho;

    sget-object v6, Lcom/huawei/hms/ads/ho;->I:Lcom/huawei/hms/ads/ho;

    invoke-static {p1, v3, v5, v6, v4}, Lcom/huawei/hms/ads/hf;->Code(Lcom/huawei/hms/ads/hi;Lcom/huawei/hms/ads/hn;Lcom/huawei/hms/ads/ho;Lcom/huawei/hms/ads/ho;Z)Lcom/huawei/hms/ads/hf;

    move-result-object p1

    goto :goto_73

    :cond_64
    :goto_64
    const-string p1, "Video adsession"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/huawei/hms/ads/hi;->Z:Lcom/huawei/hms/ads/hi;

    sget-object v3, Lcom/huawei/hms/ads/hn;->C:Lcom/huawei/hms/ads/hn;

    sget-object v5, Lcom/huawei/hms/ads/ho;->Code:Lcom/huawei/hms/ads/ho;

    invoke-static {p1, v3, v5, v5, v4}, Lcom/huawei/hms/ads/hf;->Code(Lcom/huawei/hms/ads/hi;Lcom/huawei/hms/ads/hn;Lcom/huawei/hms/ads/ho;Lcom/huawei/hms/ads/ho;Z)Lcom/huawei/hms/ads/hf;

    move-result-object p1

    :goto_73
    if-nez p1, :cond_76

    goto :goto_87

    :cond_76
    const-string v3, "init adSessionAgent"

    invoke-static {v0, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, p0, v2, p1}, Lcom/huawei/hms/ads/gp;->Code(Landroid/content/Context;Ljava/util/List;Lcom/huawei/hms/ads/hf;)V

    if-eqz p3, :cond_87

    invoke-interface {p2}, Lcom/huawei/hms/ads/gk;->getOpenMeasureView()Landroid/view/View;

    move-result-object p0

    invoke-interface {v1, p0}, Lcom/huawei/hms/ads/hl;->Code(Landroid/view/View;)V

    :cond_87
    :goto_87
    return-object v1

    :cond_88
    new-instance p0, Lcom/huawei/hms/ads/gt;

    invoke-direct {p0}, Lcom/huawei/hms/ads/gt;-><init>()V

    return-object p0

    :cond_8e
    :goto_8e
    new-instance p0, Lcom/huawei/hms/ads/gt;

    invoke-direct {p0}, Lcom/huawei/hms/ads/gt;-><init>()V

    return-object p0
.end method
