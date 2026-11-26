###### Class com.huawei.openalliance.ad.ppskit.beans.inner.NativeAdReqParam (com.huawei.openalliance.ad.ppskit.beans.inner.NativeAdReqParam)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;
.super Lcom/huawei/openalliance/ad/ppskit/beans/inner/BaseAdReqParam;


# instance fields
.field private cacheContentIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private enableDirectCacheVideo:Z

.field private enableDirectReturnVideoAd:Z

.field private enableVideoDownloadInMobileNetwork:Z

.field private extraInfo:Ljava/lang/String;

.field private linkedVideoMode:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/BaseAdReqParam;-><init>()V

    const/16 v0, 0xa

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->linkedVideoMode:I

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->linkedVideoMode:I

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->extraInfo:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->cacheContentIds:Ljava/util/List;

    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->enableVideoDownloadInMobileNetwork:Z

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->extraInfo:Ljava/lang/String;

    return-object v0
.end method

.method public b(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->enableDirectReturnVideoAd:Z

    return-void
.end method

.method public c(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->enableDirectCacheVideo:Z

    return-void
.end method

.method public c()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->enableVideoDownloadInMobileNetwork:Z

    return v0
.end method

.method public d()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->enableDirectReturnVideoAd:Z

    return v0
.end method

.method public e()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->enableDirectCacheVideo:Z

    return v0
.end method

.method public f()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->cacheContentIds:Ljava/util/List;

    return-object v0
.end method

.method public g()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->linkedVideoMode:I

    return v0
.end method
