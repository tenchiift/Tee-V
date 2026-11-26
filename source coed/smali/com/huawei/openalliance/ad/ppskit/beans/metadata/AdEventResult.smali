###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.AdEventResult (com.huawei.openalliance.ad.ppskit.beans.metadata.AdEventResult)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEventResult;
.super Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;


# instance fields
.field private retcode:I

.field private seq:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEventResult;->seq:Ljava/lang/String;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEventResult;->retcode:I

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEventResult;->seq:Ljava/lang/String;

    return-void
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEventResult;->retcode:I

    return v0
.end method
