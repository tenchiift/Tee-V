###### Class com.huawei.openalliance.ad.ppskit.beans.inner.BaseAdReqParam (com.huawei.openalliance.ad.ppskit.beans.inner.BaseAdReqParam)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/inner/BaseAdReqParam;
.super Ljava/lang/Object;


# instance fields
.field private adLoadStartTime:J


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/BaseAdReqParam;->adLoadStartTime:J

    return-wide v0
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/BaseAdReqParam;->adLoadStartTime:J

    return-void
.end method
