###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.DelayInfo (com.huawei.openalliance.ad.ppskit.beans.metadata.DelayInfo)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;
.super Ljava/lang/Object;


# static fields
.field private static final AD_LOAD_TIMEOUT_AFTER_RESPONSE:I = 0x14

.field private static final AD_LOAD_TIMEOUT_BEFORE_RESPONSE:I = 0xa


# instance fields
.field private adAmount:Ljava/lang/Integer;

.field private adContentRspParseDuration:Ljava/lang/Long;

.field private adFilterDuration:Ljava/lang/Long;

.field private adIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private adLoadEndTimestamp:J

.field private adRequestBeforeCost:Ljava/lang/Long;

.field private adRequestDuration:Ljava/lang/Long;

.field private adResponseTime:J

.field private contentDownMethod:Ljava/lang/String;

.field private contentIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private costFromServer:Ljava/lang/String;

.field private creativeType:Ljava/lang/Integer;

.field private detailedRetCode:Ljava/lang/Integer;

.field private e2eDuration:Ljava/lang/Long;

.field private exSplashFlag:I

.field private isSpare:Z

.field private recEngineCostTime:J

.field private requestType:Ljava/lang/Integer;

.field private resDownloadDuration:Ljava/lang/Long;

.field private resultCode:I

.field private serverRetCode:I

.field private splashContentLoadedCost:Ljava/lang/Long;

.field private splashLoadDuration:Ljava/lang/Long;

.field private splashLoadMaterialCost:Ljava/lang/Long;

.field private splashShowMode:Ljava/lang/String;

.field private threadSwitchCost:Ljava/lang/Long;

.field private timeStatistics:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

.field private uiThreadSwithCostTime:J


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->isSpare:Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->timeStatistics:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    return-void
.end method

.method private g(JJ)Ljava/lang/Long;
    .registers 8

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_11

    cmp-long v0, p1, p3

    if-ltz v0, :cond_b

    goto :goto_11

    :cond_b
    sub-long/2addr p3, p1

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    :cond_11
    :goto_11
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public A()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->recEngineCostTime:J

    return-wide v0
.end method

.method public B()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->requestType:Ljava/lang/Integer;

    return-object v0
.end method

.method public a()J
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->e2eDuration:Ljava/lang/Long;

    if-nez v0, :cond_1e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->timeStatistics:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->a()J

    move-result-wide v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->timeStatistics:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->b()J

    move-result-wide v2

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->g(JJ)Ljava/lang/Long;

    move-result-object v0

    if-nez v0, :cond_19

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_19
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0

    :cond_1e
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public a(I)V
    .registers 2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->adAmount:Ljava/lang/Integer;

    return-void
.end method

.method public a(J)V
    .registers 3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->e2eDuration:Ljava/lang/Long;

    return-void
.end method

.method public a(JJ)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->g(JJ)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->adRequestBeforeCost:Ljava/lang/Long;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->timeStatistics:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    return-void
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->creativeType:Ljava/lang/Integer;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->splashShowMode:Ljava/lang/String;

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

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->adIds:Ljava/util/List;

    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->isSpare:Z

    return-void
.end method

.method public b()J
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->adRequestDuration:Ljava/lang/Long;

    if-nez v0, :cond_7

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->exSplashFlag:I

    return-void
.end method

.method public b(J)V
    .registers 3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->adRequestDuration:Ljava/lang/Long;

    return-void
.end method

.method public b(JJ)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->g(JJ)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->splashLoadDuration:Ljava/lang/Long;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->timeStatistics:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    invoke-virtual {p1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->n(J)V

    return-void
.end method

.method public b(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->detailedRetCode:Ljava/lang/Integer;

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->contentDownMethod:Ljava/lang/String;

    return-void
.end method

.method public b(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->contentIds:Ljava/util/List;

    return-void
.end method

.method public c()J
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->adFilterDuration:Ljava/lang/Long;

    if-nez v0, :cond_7

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->resultCode:I

    return-void
.end method

.method public c(J)V
    .registers 3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->adFilterDuration:Ljava/lang/Long;

    return-void
.end method

.method public c(JJ)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->g(JJ)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->resDownloadDuration:Ljava/lang/Long;

    return-void
.end method

.method public c(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->requestType:Ljava/lang/Integer;

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->costFromServer:Ljava/lang/String;

    return-void
.end method

.method public d()J
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->adRequestBeforeCost:Ljava/lang/Long;

    if-nez v0, :cond_7

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public d(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->serverRetCode:I

    return-void
.end method

.method public d(J)V
    .registers 3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->adRequestBeforeCost:Ljava/lang/Long;

    return-void
.end method

.method public d(JJ)V
    .registers 6

    iput-wide p3, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->adLoadEndTimestamp:J

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->g(JJ)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->e2eDuration:Ljava/lang/Long;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->timeStatistics:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->a(J)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->timeStatistics:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    invoke-virtual {p1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->b(J)V

    return-void
.end method

.method public e()J
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->threadSwitchCost:Ljava/lang/Long;

    if-nez v0, :cond_7

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public e(J)V
    .registers 3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->threadSwitchCost:Ljava/lang/Long;

    return-void
.end method

.method public e(JJ)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->g(JJ)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->splashLoadMaterialCost:Ljava/lang/Long;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->timeStatistics:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    invoke-virtual {p1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->o(J)V

    return-void
.end method

.method public f()J
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->adContentRspParseDuration:Ljava/lang/Long;

    if-nez v0, :cond_7

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public f(J)V
    .registers 3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->adContentRspParseDuration:Ljava/lang/Long;

    return-void
.end method

.method public f(JJ)V
    .registers 8

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_12

    cmp-long v0, p1, p3

    if-ltz v0, :cond_b

    goto :goto_12

    :cond_b
    sub-long/2addr p3, p1

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->splashContentLoadedCost:Ljava/lang/Long;

    :cond_12
    :goto_12
    return-void
.end method

.method public g()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->timeStatistics:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->h()J

    move-result-wide v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->timeStatistics:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->i()J

    move-result-wide v2

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->g(JJ)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->adContentRspParseDuration:Ljava/lang/Long;

    return-void
.end method

.method public g(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->adResponseTime:J

    return-void
.end method

.method public h()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->adIds:Ljava/util/List;

    return-object v0
.end method

.method public h(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->uiThreadSwithCostTime:J

    return-void
.end method

.method public i()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->contentIds:Ljava/util/List;

    return-object v0
.end method

.method public i(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->recEngineCostTime:J

    return-void
.end method

.method public j()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->adAmount:Ljava/lang/Integer;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public k()J
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->splashLoadDuration:Ljava/lang/Long;

    if-nez v0, :cond_7

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public l()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->splashShowMode:Ljava/lang/String;

    return-object v0
.end method

.method public m()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->contentDownMethod:Ljava/lang/String;

    return-object v0
.end method

.method public n()J
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->resDownloadDuration:Ljava/lang/Long;

    if-nez v0, :cond_7

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public o()J
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->splashLoadMaterialCost:Ljava/lang/Long;

    if-nez v0, :cond_7

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public p()J
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->splashContentLoadedCost:Ljava/lang/Long;

    if-nez v0, :cond_7

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public q()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->exSplashFlag:I

    return v0
.end method

.method public r()I
    .registers 8

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->adLoadEndTimestamp:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_19

    iget-wide v4, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->adResponseTime:J

    cmp-long v6, v4, v2

    if-nez v6, :cond_f

    goto :goto_19

    :cond_f
    cmp-long v2, v0, v4

    if-gtz v2, :cond_16

    const/16 v0, 0xa

    return v0

    :cond_16
    const/16 v0, 0x14

    return v0

    :cond_19
    :goto_19
    const/4 v0, 0x0

    return v0
.end method

.method public s()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->resultCode:I

    return v0
.end method

.method public t()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->isSpare:Z

    return v0
.end method

.method public u()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->serverRetCode:I

    return v0
.end method

.method public v()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->timeStatistics:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    return-object v0
.end method

.method public w()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->creativeType:Ljava/lang/Integer;

    return-object v0
.end method

.method public x()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->detailedRetCode:Ljava/lang/Integer;

    return-object v0
.end method

.method public y()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->costFromServer:Ljava/lang/String;

    return-object v0
.end method

.method public z()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->uiThreadSwithCostTime:J

    return-wide v0
.end method
