###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.AdSlot30 (com.huawei.openalliance.ad.ppskit.beans.metadata.AdSlot30)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;
.super Ljava/lang/Object;


# instance fields
.field private adHeight:Ljava/lang/Integer;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/d;
        a = "h"
    .end annotation
.end field

.field private adWidth:Ljava/lang/Integer;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/d;
        a = "w"
    .end annotation
.end field

.field private adtype:I

.field private amttpv:Ljava/lang/Integer;

.field private bsrSet:Ljava/lang/Integer;

.field private cachedContentTplates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/CachedContentTplate;",
            ">;"
        }
    .end annotation
.end field

.field private detailedCreativeTypeList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private fcFlag:I

.field private height:I

.field private impEXs:Ljava/util/List;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImpEX;",
            ">;"
        }
    .end annotation
.end field

.field private isSmart:Ljava/lang/Integer;

.field private linkedMode:Ljava/lang/Integer;

.field private maxCount:Ljava/lang/Integer;

.field private orientation:Ljava/lang/Integer;

.field private slotid:Ljava/lang/String;

.field private splashStartMode:Ljava/lang/Integer;

.field private splashType:Ljava/lang/Integer;

.field private templateEnginVer:Ljava/lang/String;

.field private templateIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private test:I

.field private totalDuration:Ljava/lang/Integer;

.field private width:I


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->test:I

    const/4 v1, 0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->adtype:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->fcFlag:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIIZ)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->fcFlag:I

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->slotid:Ljava/lang/String;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->width:I

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->height:I

    iput p5, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->test:I

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->adtype:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIIZLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 10

    invoke-direct/range {p0 .. p5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;-><init>(Ljava/lang/String;IIIZ)V

    move-object p1, p0

    iput-object p6, p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->maxCount:Ljava/lang/Integer;

    iput-object p7, p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->isSmart:Ljava/lang/Integer;

    iput-object p8, p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->adWidth:Ljava/lang/Integer;

    iput-object p9, p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->adHeight:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->slotid:Ljava/lang/String;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->width:I

    return-void
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->maxCount:Ljava/lang/Integer;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->slotid:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImpEX;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->impEXs:Ljava/util/List;

    return-void
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->width:I

    return v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->height:I

    return-void
.end method

.method public b(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->isSmart:Ljava/lang/Integer;

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->templateEnginVer:Ljava/lang/String;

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

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->detailedCreativeTypeList:Ljava/util/List;

    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->height:I

    return v0
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->adtype:I

    return-void
.end method

.method public c(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->adWidth:Ljava/lang/Integer;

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

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->templateIds:Ljava/util/List;

    return-void
.end method

.method public d()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->adtype:I

    return v0
.end method

.method public d(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->test:I

    return-void
.end method

.method public d(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->adHeight:Ljava/lang/Integer;

    return-void
.end method

.method public d(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/CachedContentTplate;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->cachedContentTplates:Ljava/util/List;

    return-void
.end method

.method public e()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->test:I

    return v0
.end method

.method public e(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->fcFlag:I

    return-void
.end method

.method public e(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->amttpv:Ljava/lang/Integer;

    return-void
.end method

.method public f()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->maxCount:Ljava/lang/Integer;

    return-object v0
.end method

.method public f(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->totalDuration:Ljava/lang/Integer;

    return-void
.end method

.method public g()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->isSmart:Ljava/lang/Integer;

    return-object v0
.end method

.method public g(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->linkedMode:Ljava/lang/Integer;

    return-void
.end method

.method public h()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->adWidth:Ljava/lang/Integer;

    return-object v0
.end method

.method public h(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->splashType:Ljava/lang/Integer;

    return-void
.end method

.method public i()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->adHeight:Ljava/lang/Integer;

    return-object v0
.end method

.method public i(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->splashStartMode:Ljava/lang/Integer;

    return-void
.end method

.method public j()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->amttpv:Ljava/lang/Integer;

    return-object v0
.end method

.method public j(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->orientation:Ljava/lang/Integer;

    return-void
.end method

.method public k()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImpEX;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->impEXs:Ljava/util/List;

    return-object v0
.end method

.method public k(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->bsrSet:Ljava/lang/Integer;

    return-void
.end method

.method public l()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->totalDuration:Ljava/lang/Integer;

    return-object v0
.end method

.method public m()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->linkedMode:Ljava/lang/Integer;

    return-object v0
.end method

.method public n()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->splashType:Ljava/lang/Integer;

    return-object v0
.end method

.method public o()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->splashStartMode:Ljava/lang/Integer;

    return-object v0
.end method

.method public p()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->orientation:Ljava/lang/Integer;

    return-object v0
.end method

.method public q()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->bsrSet:Ljava/lang/Integer;

    return-object v0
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

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->detailedCreativeTypeList:Ljava/util/List;

    return-object v0
.end method

.method public s()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->templateEnginVer:Ljava/lang/String;

    return-object v0
.end method

.method public t()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->templateIds:Ljava/util/List;

    return-object v0
.end method

.method public u()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/CachedContentTplate;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->cachedContentTplates:Ljava/util/List;

    return-object v0
.end method

.method public v()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->fcFlag:I

    return v0
.end method
