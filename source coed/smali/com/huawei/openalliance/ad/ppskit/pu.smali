###### Class com.huawei.openalliance.ad.ppskit.pu (com.huawei.openalliance.ad.ppskit.pu)
.class public Lcom/huawei/openalliance/ad/ppskit/pu;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "AdSessionAgentFactory"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Lcom/huawei/openalliance/ad/ppskit/pp;Z)Lcom/huawei/openalliance/ad/ppskit/qp;
    .registers 11

    const-string v0, "AdSessionAgentFactory"

    if-eqz p1, :cond_a4

    if-nez p0, :cond_8

    goto/16 :goto_a4

    :cond_8
    if-eqz p3, :cond_1d

    if-eqz p2, :cond_12

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/ppskit/pp;->getOpenMeasureView()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_1d

    :cond_12
    const-string p0, "MeasureView is null"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/px;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/px;-><init>()V

    return-object p0

    :cond_1d
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/pt;->a()Z

    move-result v1

    if-eqz v1, :cond_99

    const-string v1, "AdSessionAgent is avalible"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/pt;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/pt;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->ah()Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_39

    const-string p0, "Oms is null"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_39
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_78

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->b()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object v3

    if-nez v3, :cond_68

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->s()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    move-result-object v3

    if-eqz v3, :cond_78

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->s()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->a()Ljava/lang/String;

    move-result-object p1

    const-string v3, "video/mp4"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_78

    :cond_68
    const-string p1, "Video adsession"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/qm;->d:Lcom/huawei/openalliance/ad/ppskit/qm;

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/qr;->f:Lcom/huawei/openalliance/ad/ppskit/qr;

    sget-object v5, Lcom/huawei/openalliance/ad/ppskit/qs;->a:Lcom/huawei/openalliance/ad/ppskit/qs;

    invoke-static {p1, v3, v5, v5, v4}, Lcom/huawei/openalliance/ad/ppskit/qj;->a(Lcom/huawei/openalliance/ad/ppskit/qm;Lcom/huawei/openalliance/ad/ppskit/qr;Lcom/huawei/openalliance/ad/ppskit/qs;Lcom/huawei/openalliance/ad/ppskit/qs;Z)Lcom/huawei/openalliance/ad/ppskit/qj;

    move-result-object p1

    goto :goto_84

    :cond_78
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/qm;->c:Lcom/huawei/openalliance/ad/ppskit/qm;

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/qr;->f:Lcom/huawei/openalliance/ad/ppskit/qr;

    sget-object v5, Lcom/huawei/openalliance/ad/ppskit/qs;->a:Lcom/huawei/openalliance/ad/ppskit/qs;

    sget-object v6, Lcom/huawei/openalliance/ad/ppskit/qs;->c:Lcom/huawei/openalliance/ad/ppskit/qs;

    invoke-static {p1, v3, v5, v6, v4}, Lcom/huawei/openalliance/ad/ppskit/qj;->a(Lcom/huawei/openalliance/ad/ppskit/qm;Lcom/huawei/openalliance/ad/ppskit/qr;Lcom/huawei/openalliance/ad/ppskit/qs;Lcom/huawei/openalliance/ad/ppskit/qs;Z)Lcom/huawei/openalliance/ad/ppskit/qj;

    move-result-object p1

    :goto_84
    if-nez p1, :cond_87

    goto :goto_98

    :cond_87
    const-string v3, "init adSessionAgent"

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, p0, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/pt;->a(Landroid/content/Context;Ljava/util/List;Lcom/huawei/openalliance/ad/ppskit/qj;)V

    if-eqz p3, :cond_98

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/ppskit/pp;->getOpenMeasureView()Landroid/view/View;

    move-result-object p0

    invoke-interface {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/qp;->a(Landroid/view/View;)V

    :cond_98
    :goto_98
    return-object v1

    :cond_99
    const-string p0, "AdSessionAgent is not avalible"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/px;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/px;-><init>()V

    return-object p0

    :cond_a4
    :goto_a4
    const-string p0, "adContentData or context is null"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/px;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/px;-><init>()V

    return-object p0
.end method
