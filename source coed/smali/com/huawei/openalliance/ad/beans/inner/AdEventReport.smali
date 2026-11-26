###### Class com.huawei.openalliance.ad.beans.inner.AdEventReport (com.huawei.openalliance.ad.beans.inner.AdEventReport)
.class public Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;
.super Ljava/lang/Object;


# instance fields
.field private activityName:Ljava/lang/String;

.field private adType:I

.field private apiVer:I

.field private clickX:Ljava/lang/Integer;

.field private clickY:Ljava/lang/Integer;

.field private contentId:Ljava/lang/String;

.field private creativeSize:Ljava/lang/String;

.field private ctrlExt:Ljava/lang/String;

.field private transient ctrlExtObj:Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;
    .annotation runtime Lcom/huawei/openalliance/ad/annotations/d;
    .end annotation
.end field

.field private customData:Ljava/lang/String;

.field private density:Ljava/lang/Float;

.field private destination:Ljava/lang/String;

.field private endProgress:Ljava/lang/Integer;

.field private endTime:Ljava/lang/Long;

.field private eventTime:Ljava/lang/Long;

.field private eventType:Ljava/lang/String;

.field private feedbackInfoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;",
            ">;"
        }
    .end annotation
.end field

.field private intentDest:Ljava/lang/Integer;

.field private intentFailReason:Ljava/lang/Integer;

.field private isAdContainerSizeMatched:Ljava/lang/String;

.field private isFromExSplash:Z
    .annotation runtime Lcom/huawei/openalliance/ad/annotations/d;
    .end annotation
.end field

.field private isReportNow:Ljava/lang/Boolean;

.field private isSupportImpCtrl:Z

.field private keyWords:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mute:Z

.field private phyShow:Z

.field private recallSource:I

.field private requestId:Ljava/lang/String;

.field private screenOrientation:Ljava/lang/Integer;

.field private screenX:Ljava/lang/Integer;

.field private screenY:Ljava/lang/Integer;

.field private showDuration:Ljava/lang/Long;

.field private showId:Ljava/lang/String;

.field private showRatio:Ljava/lang/Integer;

.field private sld:Ljava/lang/Integer;

.field private slotId:Ljava/lang/String;

.field private slotPosition:Ljava/lang/String;

.field private source:Ljava/lang/Integer;

.field private startProgress:Ljava/lang/Integer;

.field private startShowTime:J

.field private startTime:Ljava/lang/Long;

.field private templateId:Ljava/lang/String;

.field private upX:Ljava/lang/Integer;

.field private upY:Ljava/lang/Integer;

.field private userId:Ljava/lang/String;

.field private x:I

.field private y:I


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->showId:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->isFromExSplash:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->recallSource:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->isSupportImpCtrl:Z

    return-void
.end method


# virtual methods
.method public A()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->startShowTime:J

    return-wide v0
.end method

.method public B()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->adType:I

    return v0
.end method

.method public B(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->recallSource:I

    return-void
.end method

.method public B(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->intentDest:Ljava/lang/Integer;

    return-void
.end method

.method public B(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->showId:Ljava/lang/String;

    return-void
.end method

.method public C(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->intentFailReason:Ljava/lang/Integer;

    return-void
.end method

.method public C(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->requestId:Ljava/lang/String;

    return-void
.end method

.method public C()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->phyShow:Z

    return v0
.end method

.method public Code()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->ctrlExt:Ljava/lang/String;

    return-object v0
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->adType:I

    return-void
.end method

.method public Code(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->startShowTime:J

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->ctrlExtObj:Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;

    return-void
.end method

.method public Code(Ljava/lang/Boolean;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->isReportNow:Ljava/lang/Boolean;

    return-void
.end method

.method public Code(Ljava/lang/Float;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->density:Ljava/lang/Float;

    return-void
.end method

.method public Code(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->showRatio:Ljava/lang/Integer;

    return-void
.end method

.method public Code(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->showDuration:Ljava/lang/Long;

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->ctrlExt:Ljava/lang/String;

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

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->keyWords:Ljava/util/List;

    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->isSupportImpCtrl:Z

    return-void
.end method

.method public D()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->source:Ljava/lang/Integer;

    return-object v0
.end method

.method public D(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->screenX:Ljava/lang/Integer;

    return-void
.end method

.method public D(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->activityName:Ljava/lang/String;

    return-void
.end method

.method public E()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->feedbackInfoList:Ljava/util/List;

    return-object v0
.end method

.method public F()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->showRatio:Ljava/lang/Integer;

    return-object v0
.end method

.method public F(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->clickY:Ljava/lang/Integer;

    return-void
.end method

.method public F(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->userId:Ljava/lang/String;

    return-void
.end method

.method public G()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->apiVer:I

    return v0
.end method

.method public H()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->templateId:Ljava/lang/String;

    return-object v0
.end method

.method public I(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->y:I

    return-void
.end method

.method public I(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->startProgress:Ljava/lang/Integer;

    return-void
.end method

.method public I(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->endTime:Ljava/lang/Long;

    return-void
.end method

.method public I(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->eventType:Ljava/lang/String;

    return-void
.end method

.method public I(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->mute:Z

    return-void
.end method

.method public I()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->isSupportImpCtrl:Z

    return v0
.end method

.method public J()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->slotId:Ljava/lang/String;

    return-object v0
.end method

.method public K()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->sld:Ljava/lang/Integer;

    return-object v0
.end method

.method public L(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->screenY:Ljava/lang/Integer;

    return-void
.end method

.method public L(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->isAdContainerSizeMatched:Ljava/lang/String;

    return-void
.end method

.method public L()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->mute:Z

    return v0
.end method

.method public M()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->upX:Ljava/lang/Integer;

    return-object v0
.end method

.method public N()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->upY:Ljava/lang/Integer;

    return-object v0
.end method

.method public O()Ljava/lang/Float;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->density:Ljava/lang/Float;

    return-object v0
.end method

.method public P()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->recallSource:I

    return v0
.end method

.method public Q()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->slotPosition:Ljava/lang/String;

    return-object v0
.end method

.method public S()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->showDuration:Ljava/lang/Long;

    return-object v0
.end method

.method public S(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->clickX:Ljava/lang/Integer;

    return-void
.end method

.method public S(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->customData:Ljava/lang/String;

    return-void
.end method

.method public V()Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->ctrlExtObj:Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;

    if-nez v0, :cond_13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->ctrlExt:Ljava/lang/String;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->ctrlExtObj:Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;

    :cond_13
    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->ctrlExtObj:Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;

    return-object v0
.end method

.method public V(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->x:I

    return-void
.end method

.method public V(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->source:Ljava/lang/Integer;

    return-void
.end method

.method public V(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->startTime:Ljava/lang/Long;

    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->contentId:Ljava/lang/String;

    return-void
.end method

.method public V(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->feedbackInfoList:Ljava/util/List;

    return-void
.end method

.method public V(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->phyShow:Z

    return-void
.end method

.method public Z()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->contentId:Ljava/lang/String;

    return-object v0
.end method

.method public Z(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->apiVer:I

    return-void
.end method

.method public Z(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->endProgress:Ljava/lang/Integer;

    return-void
.end method

.method public Z(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->eventTime:Ljava/lang/Long;

    return-void
.end method

.method public Z(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->destination:Ljava/lang/String;

    return-void
.end method

.method public Z(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->isFromExSplash:Z

    return-void
.end method

.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->eventType:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->screenOrientation:Ljava/lang/Integer;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->creativeSize:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->startTime:Ljava/lang/Long;

    return-object v0
.end method

.method public b(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->sld:Ljava/lang/Integer;

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->templateId:Ljava/lang/String;

    return-void
.end method

.method public c()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->endTime:Ljava/lang/Long;

    return-object v0
.end method

.method public c(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->upX:Ljava/lang/Integer;

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->slotId:Ljava/lang/String;

    return-void
.end method

.method public d()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->startProgress:Ljava/lang/Integer;

    return-object v0
.end method

.method public d(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->upY:Ljava/lang/Integer;

    return-void
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->slotPosition:Ljava/lang/String;

    return-void
.end method

.method public e()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->endProgress:Ljava/lang/Integer;

    return-object v0
.end method

.method public f()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->x:I

    return v0
.end method

.method public g()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->y:I

    return v0
.end method

.method public h()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->destination:Ljava/lang/String;

    return-object v0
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

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->keyWords:Ljava/util/List;

    return-object v0
.end method

.method public j()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->intentDest:Ljava/lang/Integer;

    return-object v0
.end method

.method public k()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->intentFailReason:Ljava/lang/Integer;

    return-object v0
.end method

.method public l()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->showId:Ljava/lang/String;

    return-object v0
.end method

.method public m()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->requestId:Ljava/lang/String;

    return-object v0
.end method

.method public n()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->customData:Ljava/lang/String;

    return-object v0
.end method

.method public o()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->userId:Ljava/lang/String;

    return-object v0
.end method

.method public p()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->activityName:Ljava/lang/String;

    return-object v0
.end method

.method public q()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->isAdContainerSizeMatched:Ljava/lang/String;

    return-object v0
.end method

.method public r()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->clickX:Ljava/lang/Integer;

    return-object v0
.end method

.method public s()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->clickY:Ljava/lang/Integer;

    return-object v0
.end method

.method public t()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->creativeSize:Ljava/lang/String;

    return-object v0
.end method

.method public u()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->isFromExSplash:Z

    return v0
.end method

.method public v()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->eventTime:Ljava/lang/Long;

    return-object v0
.end method

.method public w()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->isReportNow:Ljava/lang/Boolean;

    return-object v0
.end method

.method public x()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->screenX:Ljava/lang/Integer;

    return-object v0
.end method

.method public y()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->screenY:Ljava/lang/Integer;

    return-object v0
.end method

.method public z()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->screenOrientation:Ljava/lang/Integer;

    return-object v0
.end method
