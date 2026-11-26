###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.AdEvent (com.huawei.openalliance.ad.ppskit.beans.metadata.AdEvent)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;
.super Ljava/lang/Object;


# instance fields
.field private agVerifyCode:Ljava/lang/String;

.field private appDownloadRelatedActionSource:Ljava/lang/Integer;

.field private appSdkVersion:Ljava/lang/String;

.field private appVersionCode:Ljava/lang/String;

.field private clickSuccessDestination:Ljava/lang/String;

.field private clickX:Ljava/lang/Integer;

.field private clickY:Ljava/lang/Integer;

.field private closeReason:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private closeReasonType:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private contentDownMethod:Ljava/lang/Integer;

.field private creativeSize:Ljava/lang/String;

.field private customData:Ljava/lang/String;

.field private downloadDuration:Ljava/lang/Integer;

.field private downloadReason:Ljava/lang/Integer;

.field private downloadSize:Ljava/lang/Long;

.field private encodingMode:Ljava/lang/Integer;

.field private ext:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field

.field private fullDownload:Ljava/lang/Integer;

.field private hmsVersion:Ljava/lang/String;

.field private impSource:Ljava/lang/Integer;

.field private installRelatedActionSource:Ljava/lang/Integer;

.field private installType:Ljava/lang/String;

.field private intentDestination:Ljava/lang/Integer;

.field private intentFailReason:Ljava/lang/Integer;

.field private isAdContainerSizeMatched:Ljava/lang/Integer;

.field private landingPageType:I

.field private lastFailReason:Ljava/lang/String;

.field private lastReportTime:Ljava/lang/String;

.field private maxShowRatio:Ljava/lang/Integer;

.field private opTimesInLandingPage:I

.field private paramfromserver:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field

.field private playedProgress:Ljava/lang/String;

.field private playedTime:Ljava/lang/Integer;

.field private preCheckResult:Ljava/lang/Integer;

.field private preContentSuccessList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private rawX:I

.field private rawY:I

.field private repeatedCount:J

.field private requestType:Ljava/lang/Integer;

.field private rewardAmount:Ljava/lang/String;

.field private rewardType:Ljava/lang/String;

.field private riskToken:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field

.field private seq:Ljava/lang/String;

.field private showTimeDuration:Ljava/lang/Long;

.field private showid:Ljava/lang/String;

.field private slotId:Ljava/lang/String;

.field private slotPosition:Ljava/lang/String;

.field private startShowTime:Ljava/lang/Long;

.field private time:J

.field private type:Ljava/lang/String;

.field private userId:Ljava/lang/String;

.field private venusExt:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field

.field private videoPlayEndProgress:Ljava/lang/Integer;

.field private videoPlayEndTime:Ljava/lang/Long;

.field private videoPlayStartProgress:Ljava/lang/Integer;

.field private videoPlayStartTime:Ljava/lang/Long;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IILcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->type:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->showid:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->paramfromserver:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->time:J

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->rawX:I

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->rawY:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->type:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->showid:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->paramfromserver:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->time:J

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->opTimesInLandingPage:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->type:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->showid:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->paramfromserver:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->time:J

    return-void
.end method


# virtual methods
.method public A()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->installRelatedActionSource:Ljava/lang/Integer;

    return-object v0
.end method

.method public B()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->preCheckResult:Ljava/lang/Integer;

    return-object v0
.end method

.method public C()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->impSource:Ljava/lang/Integer;

    return-object v0
.end method

.method public D()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->appVersionCode:Ljava/lang/String;

    return-object v0
.end method

.method public E()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->downloadSize:Ljava/lang/Long;

    return-object v0
.end method

.method public F()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->downloadDuration:Ljava/lang/Integer;

    return-object v0
.end method

.method public G()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->fullDownload:Ljava/lang/Integer;

    return-object v0
.end method

.method public H()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->downloadReason:Ljava/lang/Integer;

    return-object v0
.end method

.method public I()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->hmsVersion:Ljava/lang/String;

    return-object v0
.end method

.method public J()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->appSdkVersion:Ljava/lang/String;

    return-object v0
.end method

.method public K()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->slotId:Ljava/lang/String;

    return-object v0
.end method

.method public L()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->customData:Ljava/lang/String;

    return-object v0
.end method

.method public M()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->userId:Ljava/lang/String;

    return-object v0
.end method

.method public N()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->rewardType:Ljava/lang/String;

    return-object v0
.end method

.method public O()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->rewardAmount:Ljava/lang/String;

    return-object v0
.end method

.method public P()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->requestType:Ljava/lang/Integer;

    return-object v0
.end method

.method public Q()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->riskToken:Ljava/lang/String;

    return-object v0
.end method

.method public R()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->isAdContainerSizeMatched:Ljava/lang/Integer;

    return-object v0
.end method

.method public S()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->agVerifyCode:Ljava/lang/String;

    return-object v0
.end method

.method public T()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->installType:Ljava/lang/String;

    return-object v0
.end method

.method public U()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->clickY:Ljava/lang/Integer;

    return-object v0
.end method

.method public V()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->creativeSize:Ljava/lang/String;

    return-object v0
.end method

.method public W()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->venusExt:Ljava/lang/String;

    return-object v0
.end method

.method public X()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->startShowTime:Ljava/lang/Long;

    return-object v0
.end method

.method public Y()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->landingPageType:I

    return v0
.end method

.method public Z()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->encodingMode:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public a()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->maxShowRatio:Ljava/lang/Integer;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->rawX:I

    return-void
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->time:J

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->paramfromserver:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;

    return-void
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->maxShowRatio:Ljava/lang/Integer;

    return-void
.end method

.method public a(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->showTimeDuration:Ljava/lang/Long;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->clickSuccessDestination:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_29

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_29

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->closeReason:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_13
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->closeReason:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_29
    return-void
.end method

.method public aa()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->playedTime:Ljava/lang/Integer;

    return-object v0
.end method

.method public ab()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->playedProgress:Ljava/lang/String;

    return-object v0
.end method

.method public ac()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->slotPosition:Ljava/lang/String;

    return-object v0
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->clickSuccessDestination:Ljava/lang/String;

    return-object v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->rawY:I

    return-void
.end method

.method public b(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->repeatedCount:J

    return-void
.end method

.method public b(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->videoPlayStartProgress:Ljava/lang/Integer;

    return-void
.end method

.method public b(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->videoPlayStartTime:Ljava/lang/Long;

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->showid:Ljava/lang/String;

    return-void
.end method

.method public b(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_29

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_29

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->closeReasonType:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_13
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->closeReasonType:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_29
    return-void
.end method

.method public c()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->showTimeDuration:Ljava/lang/Long;

    return-object v0
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->opTimesInLandingPage:I

    return-void
.end method

.method public c(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->videoPlayEndProgress:Ljava/lang/Integer;

    return-void
.end method

.method public c(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->videoPlayEndTime:Ljava/lang/Long;

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->type:Ljava/lang/String;

    return-void
.end method

.method public c(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->preContentSuccessList:Ljava/util/List;

    return-void
.end method

.method public d()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->videoPlayStartTime:Ljava/lang/Long;

    return-object v0
.end method

.method public d(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->landingPageType:I

    return-void
.end method

.method public d(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->contentDownMethod:Ljava/lang/Integer;

    return-void
.end method

.method public d(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->downloadSize:Ljava/lang/Long;

    return-void
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->seq:Ljava/lang/String;

    return-void
.end method

.method public e()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->videoPlayEndTime:Ljava/lang/Long;

    return-object v0
.end method

.method public e(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->intentDestination:Ljava/lang/Integer;

    return-void
.end method

.method public e(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->startShowTime:Ljava/lang/Long;

    return-void
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->ext:Ljava/lang/String;

    return-void
.end method

.method public f()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->videoPlayStartProgress:Ljava/lang/Integer;

    return-object v0
.end method

.method public f(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->intentFailReason:Ljava/lang/Integer;

    return-void
.end method

.method public f(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->lastReportTime:Ljava/lang/String;

    return-void
.end method

.method public g()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->videoPlayEndProgress:Ljava/lang/Integer;

    return-object v0
.end method

.method public g(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->appDownloadRelatedActionSource:Ljava/lang/Integer;

    return-void
.end method

.method public g(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->lastFailReason:Ljava/lang/String;

    return-void
.end method

.method public h()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->showid:Ljava/lang/String;

    return-object v0
.end method

.method public h(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->installRelatedActionSource:Ljava/lang/Integer;

    return-void
.end method

.method public h(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->appVersionCode:Ljava/lang/String;

    return-void
.end method

.method public i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->type:Ljava/lang/String;

    return-object v0
.end method

.method public i(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->preCheckResult:Ljava/lang/Integer;

    return-void
.end method

.method public i(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->hmsVersion:Ljava/lang/String;

    return-void
.end method

.method public j()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->time:J

    return-wide v0
.end method

.method public j(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->impSource:Ljava/lang/Integer;

    return-void
.end method

.method public j(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->appSdkVersion:Ljava/lang/String;

    return-void
.end method

.method public k()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->seq:Ljava/lang/String;

    return-object v0
.end method

.method public k(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->downloadDuration:Ljava/lang/Integer;

    return-void
.end method

.method public k(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->slotId:Ljava/lang/String;

    return-void
.end method

.method public l()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->paramfromserver:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;

    return-object v0
.end method

.method public l(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->fullDownload:Ljava/lang/Integer;

    return-void
.end method

.method public l(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->customData:Ljava/lang/String;

    return-void
.end method

.method public m()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->rawX:I

    return v0
.end method

.method public m(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->downloadReason:Ljava/lang/Integer;

    return-void
.end method

.method public m(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->userId:Ljava/lang/String;

    return-void
.end method

.method public n()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->rawY:I

    return v0
.end method

.method public n(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->requestType:Ljava/lang/Integer;

    return-void
.end method

.method public n(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->rewardType:Ljava/lang/String;

    return-void
.end method

.method public o()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->opTimesInLandingPage:I

    return v0
.end method

.method public o(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->isAdContainerSizeMatched:Ljava/lang/Integer;

    return-void
.end method

.method public o(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->rewardAmount:Ljava/lang/String;

    return-void
.end method

.method public p()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->ext:Ljava/lang/String;

    return-object v0
.end method

.method public p(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->clickX:Ljava/lang/Integer;

    return-void
.end method

.method public p(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->riskToken:Ljava/lang/String;

    return-void
.end method

.method public q()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->closeReason:Ljava/util/List;

    return-object v0
.end method

.method public q(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->clickY:Ljava/lang/Integer;

    return-void
.end method

.method public q(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->agVerifyCode:Ljava/lang/String;

    return-void
.end method

.method public r()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->closeReasonType:Ljava/util/List;

    return-object v0
.end method

.method public r(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->encodingMode:Ljava/lang/Integer;

    return-void
.end method

.method public r(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->installType:Ljava/lang/String;

    return-void
.end method

.method public s()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->repeatedCount:J

    return-wide v0
.end method

.method public s(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->playedTime:Ljava/lang/Integer;

    return-void
.end method

.method public s(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->creativeSize:Ljava/lang/String;

    return-void
.end method

.method public t()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->lastReportTime:Ljava/lang/String;

    return-object v0
.end method

.method public t(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->venusExt:Ljava/lang/String;

    return-void
.end method

.method public u()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->lastFailReason:Ljava/lang/String;

    return-object v0
.end method

.method public u(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->playedProgress:Ljava/lang/String;

    return-void
.end method

.method public v()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->contentDownMethod:Ljava/lang/Integer;

    return-object v0
.end method

.method public v(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->slotPosition:Ljava/lang/String;

    return-void
.end method

.method public w()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->preContentSuccessList:Ljava/util/List;

    return-object v0
.end method

.method public x()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->intentDestination:Ljava/lang/Integer;

    return-object v0
.end method

.method public y()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->intentFailReason:Ljava/lang/Integer;

    return-object v0
.end method

.method public z()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->appDownloadRelatedActionSource:Ljava/lang/Integer;

    return-object v0
.end method
