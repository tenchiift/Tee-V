###### Class com.huawei.hms.ads.consent.bean.network.ApiStatisticsReq (com.huawei.hms.ads.consent.bean.network.ApiStatisticsReq)
.class public Lcom/huawei/hms/ads/consent/bean/network/ApiStatisticsReq;
.super Ljava/lang/Object;


# instance fields
.field private apiName:Ljava/lang/String;

.field private callTime:J

.field private costTime:J

.field private params:Ljava/lang/String;

.field private result:I

.field private resultCode:I

.field private service:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/hms/ads/consent/bean/network/ApiStatisticsReq;->callTime:J

    return-void
.end method


# virtual methods
.method public getApiName()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/consent/bean/network/ApiStatisticsReq;->apiName:Ljava/lang/String;

    return-object v0
.end method

.method public getCallTime()J
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-wide v0, p0, Lcom/huawei/hms/ads/consent/bean/network/ApiStatisticsReq;->callTime:J

    return-wide v0
.end method

.method public getCostTime()J
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-wide v0, p0, Lcom/huawei/hms/ads/consent/bean/network/ApiStatisticsReq;->costTime:J

    return-wide v0
.end method

.method public getParams()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/consent/bean/network/ApiStatisticsReq;->params:Ljava/lang/String;

    return-object v0
.end method

.method public getResult()I
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget v0, p0, Lcom/huawei/hms/ads/consent/bean/network/ApiStatisticsReq;->result:I

    return v0
.end method

.method public getResultCode()I
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget v0, p0, Lcom/huawei/hms/ads/consent/bean/network/ApiStatisticsReq;->resultCode:I

    return v0
.end method

.method public getService()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/consent/bean/network/ApiStatisticsReq;->service:Ljava/lang/String;

    return-object v0
.end method

.method public setApiName(Ljava/lang/String;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/consent/bean/network/ApiStatisticsReq;->apiName:Ljava/lang/String;

    return-void
.end method

.method public setCallTime(J)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-wide p1, p0, Lcom/huawei/hms/ads/consent/bean/network/ApiStatisticsReq;->callTime:J

    return-void
.end method

.method public setCostTime(J)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-wide p1, p0, Lcom/huawei/hms/ads/consent/bean/network/ApiStatisticsReq;->costTime:J

    return-void
.end method

.method public setParams(Ljava/lang/String;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/consent/bean/network/ApiStatisticsReq;->params:Ljava/lang/String;

    return-void
.end method

.method public setResult(I)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput p1, p0, Lcom/huawei/hms/ads/consent/bean/network/ApiStatisticsReq;->result:I

    return-void
.end method

.method public setResultCode(I)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput p1, p0, Lcom/huawei/hms/ads/consent/bean/network/ApiStatisticsReq;->resultCode:I

    return-void
.end method

.method public setService(Ljava/lang/String;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/consent/bean/network/ApiStatisticsReq;->service:Ljava/lang/String;

    return-void
.end method
