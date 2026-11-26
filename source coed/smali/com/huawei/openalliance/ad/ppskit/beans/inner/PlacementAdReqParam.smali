###### Class com.huawei.openalliance.ad.ppskit.beans.inner.PlacementAdReqParam (com.huawei.openalliance.ad.ppskit.beans.inner.PlacementAdReqParam)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/inner/PlacementAdReqParam;
.super Lcom/huawei/openalliance/ad/ppskit/beans/inner/BaseAdReqParam;


# instance fields
.field private autoCache:Z

.field private extraInfo:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/BaseAdReqParam;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/PlacementAdReqParam;->extraInfo:Ljava/lang/String;

    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/PlacementAdReqParam;->autoCache:Z

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/PlacementAdReqParam;->extraInfo:Ljava/lang/String;

    return-object v0
.end method

.method public c()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/PlacementAdReqParam;->autoCache:Z

    return v0
.end method
