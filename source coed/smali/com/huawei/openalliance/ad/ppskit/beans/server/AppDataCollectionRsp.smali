###### Class com.huawei.openalliance.ad.ppskit.beans.server.AppDataCollectionRsp (com.huawei.openalliance.ad.ppskit.beans.server.AppDataCollectionRsp)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/server/AppDataCollectionRsp;
.super Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;


# instance fields
.field private retcode:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;-><init>()V

    return-void
.end method


# virtual methods
.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppDataCollectionRsp;->retcode:I

    return v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppDataCollectionRsp;->retcode:I

    return-void
.end method
