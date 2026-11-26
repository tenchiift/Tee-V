###### Class com.huawei.openalliance.ad.ppskit.beans.inner.KitPreloadCfg (com.huawei.openalliance.ad.ppskit.beans.inner.KitPreloadCfg)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/inner/KitPreloadCfg;
.super Ljava/lang/Object;


# instance fields
.field private preloadMode:I
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/d;
        a = "plMode"
    .end annotation
.end field

.field private preloadRandom:I
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/d;
        a = "plr"
    .end annotation
.end field

.field private preloadSchedule:Ljava/util/List;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/d;
        a = "pls"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/KitPreloadCfg;->preloadMode:I

    return v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/KitPreloadCfg;->preloadMode:I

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

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/KitPreloadCfg;->preloadSchedule:Ljava/util/List;

    return-void
.end method

.method public b()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/KitPreloadCfg;->preloadSchedule:Ljava/util/List;

    return-object v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/KitPreloadCfg;->preloadRandom:I

    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/KitPreloadCfg;->preloadRandom:I

    return v0
.end method
