###### Class com.huawei.openalliance.ad.ppskit.uf (com.huawei.openalliance.ad.ppskit.uf)
.class public Lcom/huawei/openalliance/ad/ppskit/uf;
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

    const-string v0, "AppPropagandaFilter"

    return-object v0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)Z
    .registers 6

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->c()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_11

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/uf;->a()Ljava/lang/String;

    move-result-object p1

    const-string v1, "isNeedDiscard metaData is null"

    :goto_d
    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_11
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->p()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;

    move-result-object v1

    if-nez v1, :cond_1e

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/uf;->a()Ljava/lang/String;

    move-result-object p1

    const-string v1, "isNeedDiscard apkInfo is null"

    goto :goto_d

    :cond_1e
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ug;->a:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;->a()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_45

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->l()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ug;->a:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_45

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/uf;->a()Ljava/lang/String;

    move-result-object p1

    const-string v0, "isNeedDiscard intent check fail"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_45
    return v0
.end method

.method public b()I
    .registers 2

    const/4 v0, 0x4

    return v0
.end method
