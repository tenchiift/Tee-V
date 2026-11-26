###### Class com.huawei.openalliance.ad.ppskit.beans.server.AdPreReq (com.huawei.openalliance.ad.ppskit.beans.server.AdPreReq)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/server/AdPreReq;
.super Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;


# instance fields
.field private sdkversion:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;-><init>()V

    const-string v0, "3.4.66.300"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdPreReq;->sdkversion:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdPreReq;->sdkversion:Ljava/lang/String;

    return-void
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdPreReq;->sdkversion:Ljava/lang/String;

    return-object v0
.end method
