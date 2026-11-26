###### Class com.huawei.openalliance.ad.beans.server.AppConfigRsp (com.huawei.openalliance.ad.beans.server.AppConfigRsp)
.class public Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;
.super Ljava/lang/Object;


# instance fields
.field private adsCoreSel:Ljava/lang/Integer;

.field private allowAdSkipTime:Ljava/lang/Integer;

.field private bdinterval:Ljava/lang/Integer;

.field private configMap:Ljava/lang/String;

.field private configRefreshInterval:Ljava/lang/Integer;

.field private defBrowerPkgList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private globalSwitch:Ljava/lang/String;

.field private limitOfContainerAspectRatio:D

.field private locationExpireTime:Ljava/lang/Long;

.field private locationRefreshInterval:Ljava/lang/Long;

.field private locationSwitch:I

.field private maxBannerInterval:Ljava/lang/Long;

.field private minBannerInterval:Ljava/lang/Long;

.field private oaidReportOnNpa:Ljava/lang/Integer;

.field private preloadSplashReqTimeInterval:J

.field private retcode:I

.field private sha256:Ljava/lang/String;

.field private singleInstanceLSModelList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private sloganShowMinTimeRealMode:J

.field private sloganShowTime:Ljava/lang/Integer;

.field private splashInteractCloseEffectiveTime:Ljava/lang/Integer;

.field private splashSkipArea:I

.field private splashUserAppDayImpFc:I

.field private splashmode:Ljava/lang/Integer;

.field private splashshow:I

.field private testCountryCode:Ljava/lang/String;

.field private trustAppList:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xbb8

    iput v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->splashshow:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->splashSkipArea:I

    const-wide/16 v1, 0x12c

    iput-wide v1, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->sloganShowMinTimeRealMode:J

    iput v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->splashUserAppDayImpFc:I

    const-wide/32 v1, 0x1b7740

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->locationExpireTime:Ljava/lang/Long;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->locationRefreshInterval:Ljava/lang/Long;

    iput v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->locationSwitch:I

    const-wide/32 v0, 0x927c0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->preloadSplashReqTimeInterval:J

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->retcode:I

    return-void
.end method

.method private r()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->sloganShowTime:Ljava/lang/Integer;

    const/16 v1, 0x7d0

    if-nez v0, :cond_7

    return v1

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v2, 0x1f4

    if-lt v0, v2, :cond_20

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->sloganShowTime:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v2, 0x1388

    if-gt v0, v2, :cond_20

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->sloganShowTime:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_20
    return v1
.end method

.method private s()I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->sloganShowTime:Ljava/lang/Integer;

    if-nez v0, :cond_7

    const/16 v0, 0x7d0

    return v0

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ltz v0, :cond_1e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->sloganShowTime:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x1388

    if-gt v0, v1, :cond_1e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->sloganShowTime:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_1e
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public B()Ljava/lang/Integer;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->sloganShowTime:Ljava/lang/Integer;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->splashmode:Ljava/lang/Integer;

    if-eqz v0, :cond_30

    const/4 v1, 0x1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v1, v0, :cond_12

    goto :goto_30

    :cond_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->splashmode:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x2

    if-eq v1, v0, :cond_2b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->splashmode:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x3

    if-ne v1, v0, :cond_25

    goto :goto_2b

    :cond_25
    const/4 v0, 0x0

    :goto_26
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :cond_2b
    :goto_2b
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->r()I

    move-result v0

    goto :goto_26

    :cond_30
    :goto_30
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->s()I

    move-result v0

    goto :goto_26
.end method

.method public B(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->splashInteractCloseEffectiveTime:Ljava/lang/Integer;

    return-void
.end method

.method public C()I
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->splashshow:I

    const/16 v1, 0x7d0

    if-lt v0, v1, :cond_7

    return v0

    :cond_7
    const/16 v0, 0xbb8

    return v0
.end method

.method public Code()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->retcode:I

    return v0
.end method

.method public Code(D)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->limitOfContainerAspectRatio:D

    return-void
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->locationSwitch:I

    return-void
.end method

.method public Code(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->adsCoreSel:Ljava/lang/Integer;

    return-void
.end method

.method public Code(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->minBannerInterval:Ljava/lang/Long;

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->trustAppList:Ljava/lang/String;

    return-void
.end method

.method public Code(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->singleInstanceLSModelList:Ljava/util/List;

    return-void
.end method

.method public D()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->configRefreshInterval:Ljava/lang/Integer;

    return-object v0
.end method

.method public F()I
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->splashSkipArea:I

    if-ltz v0, :cond_9

    const/16 v1, 0xc8

    if-gt v0, v1, :cond_9

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public I()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->splashUserAppDayImpFc:I

    if-lez v0, :cond_5

    return v0

    :cond_5
    const/4 v0, 0x0

    return v0
.end method

.method public I(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->oaidReportOnNpa:Ljava/lang/Integer;

    return-void
.end method

.method public I(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->locationExpireTime:Ljava/lang/Long;

    return-void
.end method

.method public L()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->globalSwitch:Ljava/lang/String;

    return-object v0
.end method

.method public S()Ljava/lang/Integer;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->splashmode:Ljava/lang/Integer;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-eq v1, v0, :cond_1f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->splashmode:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, 0x2

    if-eq v2, v0, :cond_1f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->splashmode:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, 0x3

    if-ne v2, v0, :cond_25

    :cond_1f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->splashmode:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :cond_25
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public V()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->trustAppList:Ljava/lang/String;

    return-object v0
.end method

.method public V(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->bdinterval:Ljava/lang/Integer;

    return-void
.end method

.method public V(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->maxBannerInterval:Ljava/lang/Long;

    return-void
.end method

.method public Z()J
    .registers 6

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->sloganShowMinTimeRealMode:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_f

    const-wide/16 v2, 0x1388

    cmp-long v4, v0, v2

    if-gtz v4, :cond_f

    return-wide v0

    :cond_f
    const-wide/16 v0, 0x12c

    return-wide v0
.end method

.method public Z(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->allowAdSkipTime:Ljava/lang/Integer;

    return-void
.end method

.method public Z(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->locationRefreshInterval:Ljava/lang/Long;

    return-void
.end method

.method public a()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->defBrowerPkgList:Ljava/util/List;

    return-object v0
.end method

.method public b()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->preloadSplashReqTimeInterval:J

    return-wide v0
.end method

.method public c()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->minBannerInterval:Ljava/lang/Long;

    return-object v0
.end method

.method public d()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->maxBannerInterval:Ljava/lang/Long;

    return-object v0
.end method

.method public e()Ljava/lang/Long;
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->locationExpireTime:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->locationExpireTime:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    goto :goto_16

    :cond_13
    const-wide/32 v0, 0x1b7740

    :goto_16
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public f()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->locationSwitch:I

    return v0
.end method

.method public g()Ljava/lang/Long;
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->locationRefreshInterval:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->locationRefreshInterval:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    goto :goto_16

    :cond_13
    const-wide/32 v0, 0x1b7740

    :goto_16
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public h()D
    .registers 6

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->limitOfContainerAspectRatio:D

    const-wide/16 v2, 0x0

    cmpg-double v4, v0, v2

    if-gtz v4, :cond_d

    const-wide v0, 0x3fa99999a0000000L    # 0.05000000074505806

    :cond_d
    return-wide v0
.end method

.method public i()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->adsCoreSel:Ljava/lang/Integer;

    return-object v0
.end method

.method public j()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->testCountryCode:Ljava/lang/String;

    return-object v0
.end method

.method public k()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->configMap:Ljava/lang/String;

    return-object v0
.end method

.method public l()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->bdinterval:Ljava/lang/Integer;

    return-object v0
.end method

.method public m()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->oaidReportOnNpa:Ljava/lang/Integer;

    return-object v0
.end method

.method public n()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->allowAdSkipTime:Ljava/lang/Integer;

    return-object v0
.end method

.method public o()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->splashInteractCloseEffectiveTime:Ljava/lang/Integer;

    return-object v0
.end method

.method public p()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->singleInstanceLSModelList:Ljava/util/List;

    return-object v0
.end method

.method public q()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->sha256:Ljava/lang/String;

    return-object v0
.end method
