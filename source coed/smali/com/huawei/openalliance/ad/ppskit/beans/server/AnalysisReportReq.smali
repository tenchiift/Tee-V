###### Class com.huawei.openalliance.ad.ppskit.beans.server.AnalysisReportReq (com.huawei.openalliance.ad.ppskit.beans.server.AnalysisReportReq)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/server/AnalysisReportReq;
.super Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportReq;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportReq;-><init>(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public b()Ljava/lang/String;
    .registers 2

    const-string v0, "/contserver/reportException/action"

    return-object v0
.end method
