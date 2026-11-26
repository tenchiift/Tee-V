###### Class com.huawei.openalliance.ad.ppskit.beans.server.AppDataCollectionReq (com.huawei.openalliance.ad.ppskit.beans.server.AppDataCollectionReq)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/server/AppDataCollectionReq;
.super Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;


# instance fields
.field private appList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    const-string v0, "reportAppData"

    return-object v0
.end method

.method public a(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    const v0, 0x7f130215

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppDataCollectionReq;->appList:Ljava/util/List;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    const-string v0, "/contserver/reportAppData"

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .registers 2

    const-string v0, "100003"

    return-object v0
.end method

.method public d()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppDataCollectionReq;->appList:Ljava/util/List;

    return-object v0
.end method
