###### Class com.huawei.openalliance.ad.beans.inner.PlacementAdReqParam (com.huawei.openalliance.ad.beans.inner.PlacementAdReqParam)
.class public Lcom/huawei/openalliance/ad/beans/inner/PlacementAdReqParam;
.super Lcom/huawei/openalliance/ad/beans/inner/BaseAdReqParam;


# instance fields
.field private autoCache:Z

.field private extraInfo:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/beans/inner/BaseAdReqParam;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/PlacementAdReqParam;->extraInfo:Ljava/lang/String;

    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/beans/inner/PlacementAdReqParam;->autoCache:Z

    return-void
.end method
