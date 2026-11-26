###### Class com.huawei.hms.ads.consent.bean.network.ConfirmResultReq (com.huawei.hms.ads.consent.bean.network.ConfirmResultReq)
.class public Lcom/huawei/hms/ads/consent/bean/network/ConfirmResultReq;
.super Ljava/lang/Object;


# instance fields
.field private caches:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/consent/bean/network/ApiStatisticsReq;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/consent/bean/network/ConfirmResultReq;->caches:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCaches()Ljava/util/List;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/consent/bean/network/ApiStatisticsReq;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/consent/bean/network/ConfirmResultReq;->caches:Ljava/util/List;

    return-object v0
.end method

.method public setCaches(Ljava/util/List;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/consent/bean/network/ApiStatisticsReq;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/consent/bean/network/ConfirmResultReq;->caches:Ljava/util/List;

    return-void
.end method
