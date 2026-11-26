###### Class com.huawei.openalliance.ad.ppskit.beans.client.ApiStatisticsReq (com.huawei.openalliance.ad.ppskit.beans.client.ApiStatisticsReq)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;
.super Ljava/lang/Object;


# instance fields
.field private adType:I

.field private additionId:Ljava/lang/String;

.field private apiName:Ljava/lang/String;

.field private callTime:J

.field private contentId:Ljava/lang/String;

.field private costTime:J

.field private delayInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

.field private extraStr1:Ljava/lang/String;

.field private isLimitTracking:Ljava/lang/String;

.field private oaid:Ljava/lang/String;

.field private params:Ljava/lang/String;

.field private requestId:Ljava/lang/String;

.field private result:I

.field private resultCode:I

.field private service:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->callTime:J

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->adType:I

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->service:Ljava/lang/String;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->result:I

    return-void
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->callTime:J

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->delayInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->service:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->apiName:Ljava/lang/String;

    return-object v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->resultCode:I

    return-void
.end method

.method public b(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->costTime:J

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->apiName:Ljava/lang/String;

    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->result:I

    return v0
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->adType:I

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->params:Ljava/lang/String;

    return-void
.end method

.method public d()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->resultCode:I

    return v0
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->additionId:Ljava/lang/String;

    return-void
.end method

.method public e()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->callTime:J

    return-wide v0
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->oaid:Ljava/lang/String;

    return-void
.end method

.method public f()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->costTime:J

    return-wide v0
.end method

.method public f(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->isLimitTracking:Ljava/lang/String;

    return-void
.end method

.method public g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->params:Ljava/lang/String;

    return-object v0
.end method

.method public g(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->requestId:Ljava/lang/String;

    return-void
.end method

.method public h()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->additionId:Ljava/lang/String;

    return-object v0
.end method

.method public h(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->extraStr1:Ljava/lang/String;

    return-void
.end method

.method public i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->oaid:Ljava/lang/String;

    return-object v0
.end method

.method public i(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->contentId:Ljava/lang/String;

    return-void
.end method

.method public j()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->isLimitTracking:Ljava/lang/String;

    return-object v0
.end method

.method public k()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->requestId:Ljava/lang/String;

    return-object v0
.end method

.method public l()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->adType:I

    return v0
.end method

.method public m()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->extraStr1:Ljava/lang/String;

    return-object v0
.end method

.method public n()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->contentId:Ljava/lang/String;

    return-object v0
.end method

.method public o()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->delayInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    return-object v0
.end method
