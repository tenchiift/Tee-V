###### Class com.huawei.openalliance.ad.ppskit.beans.server.OaidPortraitReq (com.huawei.openalliance.ad.ppskit.beans.server.OaidPortraitReq)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;
.super Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;


# static fields
.field private static final TAG:Ljava/lang/String; = "OaidPortraitReq"


# instance fields
.field private accessToken:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field

.field private language:Ljava/lang/String;

.field private networkType:Ljava/lang/Integer;

.field private oaid:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field

.field private sdkversion:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;-><init>()V

    const-string v0, "3.4.66.300"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;->sdkversion:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    const-string v0, "queryUserProfileInfo"

    return-object v0
.end method

.method public a(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    const v0, 0x7f13023c

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;->networkType:Ljava/lang/Integer;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;->accessToken:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    const-string v0, "/contserver/queryUserProfileInfo"

    return-object v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;->oaid:Ljava/lang/String;

    return-void
.end method

.method public c()Ljava/lang/String;
    .registers 2

    const-string v0, "100003"

    return-object v0
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;->language:Ljava/lang/String;

    return-void
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;->accessToken:Ljava/lang/String;

    return-object v0
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;->sdkversion:Ljava/lang/String;

    return-void
.end method

.method public e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;->oaid:Ljava/lang/String;

    return-object v0
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;->language:Ljava/lang/String;

    return-object v0
.end method

.method public g()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;->networkType:Ljava/lang/Integer;

    return-object v0
.end method

.method public h()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;->sdkversion:Ljava/lang/String;

    return-object v0
.end method
