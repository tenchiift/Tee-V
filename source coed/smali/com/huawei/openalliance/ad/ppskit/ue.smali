###### Class com.huawei.openalliance.ad.ppskit.ue (com.huawei.openalliance.ad.ppskit.ue)
.class public Lcom/huawei/openalliance/ad/ppskit/ue;
.super Lcom/huawei/openalliance/ad/ppskit/ug;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ug;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    const-string v0, "AppPromoteAdFilter"

    return-object v0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)Z
    .registers 5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->c()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_11

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/ue;->a()Ljava/lang/String;

    move-result-object p1

    const-string v1, "metaData is null"

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_11
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->l()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->p()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;

    move-result-object p1

    if-nez p1, :cond_1d

    const/4 p1, 0x0

    goto :goto_21

    :cond_1d
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;->a()Ljava/lang/String;

    move-result-object p1

    :goto_21
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ug;->a:Landroid/content/Context;

    invoke-static {v2, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_2b

    const/4 p1, 0x1

    return p1

    :cond_2b
    return v0
.end method

.method public b()I
    .registers 2

    const/4 v0, 0x2

    return v0
.end method
