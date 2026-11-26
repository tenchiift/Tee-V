###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.InstallConfig (com.huawei.openalliance.ad.ppskit.beans.metadata.InstallConfig)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InstallConfig;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x7b8dac889b68ba68L


# instance fields
.field private appBtnInstallWay:Ljava/lang/String;

.field private contentBtnInstallWay:Ljava/lang/String;

.field private creativeInstallWay:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InstallConfig;->creativeInstallWay:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/Integer;)Ljava/lang/String;
    .registers 4

    if-eqz p1, :cond_16

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_11

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/16 v0, 0xe

    if-ne p1, v0, :cond_16

    :cond_11
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InstallConfig;->c()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_16
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InstallConfig;->b()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InstallConfig;->creativeInstallWay:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InstallConfig;->appBtnInstallWay:Ljava/lang/String;

    return-object v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InstallConfig;->appBtnInstallWay:Ljava/lang/String;

    return-void
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InstallConfig;->contentBtnInstallWay:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InstallConfig;->appBtnInstallWay:Ljava/lang/String;

    return-object v0

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InstallConfig;->contentBtnInstallWay:Ljava/lang/String;

    return-object v0
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InstallConfig;->contentBtnInstallWay:Ljava/lang/String;

    return-void
.end method
