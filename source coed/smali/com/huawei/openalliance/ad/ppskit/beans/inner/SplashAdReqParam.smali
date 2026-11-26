###### Class com.huawei.openalliance.ad.ppskit.beans.inner.SplashAdReqParam (com.huawei.openalliance.ad.ppskit.beans.inner.SplashAdReqParam)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/inner/SplashAdReqParam;
.super Lcom/huawei/openalliance/ad/ppskit/beans/inner/BaseAdReqParam;


# instance fields
.field private showMode:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/BaseAdReqParam;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/SplashAdReqParam;->showMode:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/SplashAdReqParam;->showMode:Ljava/lang/String;

    return-object v0
.end method
