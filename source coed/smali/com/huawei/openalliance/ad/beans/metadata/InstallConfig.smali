###### Class com.huawei.openalliance.ad.beans.metadata.InstallConfig (com.huawei.openalliance.ad.beans.metadata.InstallConfig)
.class public Lcom/huawei/openalliance/ad/beans/metadata/InstallConfig;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x795c16c0a0aa215L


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
.method public Code()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/InstallConfig;->creativeInstallWay:Ljava/lang/String;

    return-object v0
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/InstallConfig;->creativeInstallWay:Ljava/lang/String;

    return-void
.end method

.method public I()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/InstallConfig;->contentBtnInstallWay:Ljava/lang/String;

    return-object v0
.end method

.method public I(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/InstallConfig;->contentBtnInstallWay:Ljava/lang/String;

    return-void
.end method

.method public V()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/InstallConfig;->appBtnInstallWay:Ljava/lang/String;

    return-object v0
.end method

.method public V(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/InstallConfig;->appBtnInstallWay:Ljava/lang/String;

    return-void
.end method
