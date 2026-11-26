###### Class com.huawei.openalliance.ad.beans.inner.ApiStatisticsRsp (com.huawei.openalliance.ad.beans.inner.ApiStatisticsRsp)
.class public Lcom/huawei/openalliance/ad/beans/inner/ApiStatisticsRsp;
.super Ljava/lang/Object;


# instance fields
.field private retcode:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/beans/inner/ApiStatisticsRsp;->retcode:I

    return-void
.end method


# virtual methods
.method public Code()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/inner/ApiStatisticsRsp;->retcode:I

    return v0
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/inner/ApiStatisticsRsp;->retcode:I

    return-void
.end method
