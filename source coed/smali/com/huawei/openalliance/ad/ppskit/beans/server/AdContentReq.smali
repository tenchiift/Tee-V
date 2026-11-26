###### Class com.huawei.openalliance.ad.ppskit.beans.server.AdContentReq (com.huawei.openalliance.ad.ppskit.beans.server.AdContentReq)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;
.super Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;


# instance fields
.field private acString:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation

    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/d;
        a = "gACString"
    .end annotation
.end field

.field private app:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

.field private appRunningStatus:Ljava/lang/Integer;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/d;
        a = "rtenv"
    .end annotation
.end field

.field private appSdkVer:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/d;
        a = "appsdkversion"
    .end annotation
.end field

.field private audIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cacheSloganId:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cachecontentid:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cachedTemplates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private clientAdRequestId:Ljava/lang/String;

.field private consent:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field

.field private cridDispTime:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private device:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;

.field private hwACString:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field

.field private hwDspNpa:Ljava/lang/Integer;

.field private loc:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation

    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/d;
        a = "geo"
    .end annotation
.end field

.field private multislot:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;",
            ">;"
        }
    .end annotation
.end field

.field private network:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;

.field private nonPersonalizedAd:Ljava/lang/Integer;

.field private opts:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/d;
        a = "regs"
    .end annotation
.end field

.field private parentCtrlUser:I

.field private pdToOther:I

.field private ppsStore:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field

.field private preloadTriggerMode:Ljava/lang/Integer;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/d;
        a = "pltm"
    .end annotation
.end field

.field private removedContentId:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private reqPurpose:I

.field private requestType:Ljava/lang/Integer;

.field private scrnReadStat:I

.field private sdkversion:Ljava/lang/String;

.field private search:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SearchInfo;

.field private tag:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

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

.field private thirdDspNpa:Ljava/lang/Integer;

.field private version:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;-><init>()V

    const-string v0, "3.4"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->version:Ljava/lang/String;

    const-string v0, "3.4.66.300"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->sdkversion:Ljava/lang/String;

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->reqPurpose:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->appRunningStatus:Ljava/lang/Integer;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;IIIZLjava/lang/String;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;IIIZ",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;-><init>()V

    const-string v0, "3.4"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->version:Ljava/lang/String;

    const-string v0, "3.4.66.300"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->sdkversion:Ljava/lang/String;

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->reqPurpose:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->appRunningStatus:Ljava/lang/Integer;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->multislot:Ljava/util/List;

    move-object p2, p1

    move-object p1, p0

    invoke-direct/range {p1 .. p10}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->a(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Ljava/util/List;IIIZLjava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;Ljava/lang/Integer;)Ljava/lang/Integer;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->appRunningStatus:Ljava/lang/Integer;

    return-object p1
.end method

.method private a(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Ljava/util/List;IIIZLjava/lang/String;)V
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;IIIZ",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object/from16 v6, p9

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq$1;

    invoke-direct {v0, p0, p1, v6}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->b()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    move-result-object v2

    if-eqz v2, :cond_21

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;->c()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_21

    :goto_1e
    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->app:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    goto :goto_27

    :cond_21
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    invoke-direct {v2, p1, v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1e

    :goto_27
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;

    move-result-object v2

    if-eqz v2, :cond_31

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->network:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;

    move v5, p8

    goto :goto_39

    :cond_31
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;

    move v5, p8

    invoke-direct {v2, p1, p8}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;-><init>(Landroid/content/Context;Z)V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->network:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;

    :goto_39
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->c()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;

    move-result-object v0

    if-eqz v0, :cond_49

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->device:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;

    invoke-virtual {v0, p1, p5, p6, p7}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->a(Landroid/content/Context;III)V

    goto :goto_54

    :cond_49
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;

    move-object v1, p1

    move v2, p5

    move v3, p6

    move v4, p7

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;-><init>(Landroid/content/Context;IIIZ)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->device:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;

    :goto_54
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->device:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v2

    invoke-interface {v2, v6}, Lcom/huawei/openalliance/ad/ppskit/kl;->aF(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->a(Ljava/util/List;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->cachecontentid:Ljava/util/List;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->cacheSloganId:Ljava/util/List;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->cachedTemplates:Ljava/util/List;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->b(Landroid/content/Context;Z)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->parentCtrlUser:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->k(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->scrnReadStat:I

    return-void
.end method


# virtual methods
.method public A()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->consent:Ljava/lang/String;

    return-object v0
.end method

.method public B()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->cridDispTime:Ljava/util/List;

    return-object v0
.end method

.method public C()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SearchInfo;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->search:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SearchInfo;

    return-object v0
.end method

.method public D()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->acString:Ljava/lang/String;

    return-object v0
.end method

.method public E()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->hwACString:Ljava/lang/String;

    return-object v0
.end method

.method public F()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->tag:Ljava/util/Map;

    return-object v0
.end method

.method public G()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->templateEnginVer:Ljava/lang/String;

    return-object v0
.end method

.method public H()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->templateIds:Ljava/util/List;

    return-object v0
.end method

.method public I()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->preloadTriggerMode:Ljava/lang/Integer;

    return-object v0
.end method

.method public J()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->audIds:Ljava/util/List;

    return-object v0
.end method

.method public K()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->requestType:Ljava/lang/Integer;

    return-object v0
.end method

.method public a()Ljava/lang/String;
    .registers 2

    const-string v0, "result.ad"

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->parentCtrlUser:I

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->app:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->device:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->loc:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->network:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->opts:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SearchInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->search:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SearchInfo;

    return-void
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->nonPersonalizedAd:Ljava/lang/Integer;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->version:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->multislot:Ljava/util/List;

    return-void
.end method

.method public a(Ljava/util/Map;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->tag:Ljava/util/Map;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    const-string v0, "/result.ad"

    return-object v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->scrnReadStat:I

    return-void
.end method

.method public b(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->hwDspNpa:Ljava/lang/Integer;

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->sdkversion:Ljava/lang/String;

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

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->cachecontentid:Ljava/util/List;

    return-void
.end method

.method public c()Ljava/lang/String;
    .registers 2

    const-string v0, "100003"

    return-object v0
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->reqPurpose:I

    return-void
.end method

.method public c(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->thirdDspNpa:Ljava/lang/Integer;

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->ppsStore:Ljava/lang/String;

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

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->cacheSloganId:Ljava/util/List;

    return-void
.end method

.method public d()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->parentCtrlUser:I

    return v0
.end method

.method public d(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->pdToOther:I

    return-void
.end method

.method public d(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->appRunningStatus:Ljava/lang/Integer;

    return-void
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->clientAdRequestId:Ljava/lang/String;

    return-void
.end method

.method public d(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->removedContentId:Ljava/util/List;

    return-void
.end method

.method public e()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->scrnReadStat:I

    return v0
.end method

.method public e(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->preloadTriggerMode:Ljava/lang/Integer;

    return-void
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->appSdkVer:Ljava/lang/String;

    return-void
.end method

.method public e(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->cachedTemplates:Ljava/util/List;

    return-void
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->version:Ljava/lang/String;

    return-object v0
.end method

.method public f(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->requestType:Ljava/lang/Integer;

    return-void
.end method

.method public f(Ljava/lang/String;)V
    .registers 2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->consent:Ljava/lang/String;

    return-void
.end method

.method public f(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->cridDispTime:Ljava/util/List;

    return-void
.end method

.method public g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->sdkversion:Ljava/lang/String;

    return-object v0
.end method

.method public g(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->acString:Ljava/lang/String;

    return-void
.end method

.method public g(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->templateIds:Ljava/util/List;

    return-void
.end method

.method public h()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->app:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    return-object v0
.end method

.method public h(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->hwACString:Ljava/lang/String;

    return-void
.end method

.method public h(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->audIds:Ljava/util/List;

    return-void
.end method

.method public i()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->device:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;

    return-object v0
.end method

.method public i(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->templateEnginVer:Ljava/lang/String;

    return-void
.end method

.method public j()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->network:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;

    return-object v0
.end method

.method public k()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->multislot:Ljava/util/List;

    return-object v0
.end method

.method public l()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->cachecontentid:Ljava/util/List;

    return-object v0
.end method

.method public m()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->cacheSloganId:Ljava/util/List;

    return-object v0
.end method

.method public n()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->removedContentId:Ljava/util/List;

    return-object v0
.end method

.method public o()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->ppsStore:Ljava/lang/String;

    return-object v0
.end method

.method public p()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->reqPurpose:I

    return v0
.end method

.method public q()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->pdToOther:I

    return v0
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

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->cachedTemplates:Ljava/util/List;

    return-object v0
.end method

.method public s()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->clientAdRequestId:Ljava/lang/String;

    return-object v0
.end method

.method public t()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->appSdkVer:Ljava/lang/String;

    return-object v0
.end method

.method public u()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->nonPersonalizedAd:Ljava/lang/Integer;

    return-object v0
.end method

.method public v()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->hwDspNpa:Ljava/lang/Integer;

    return-object v0
.end method

.method public w()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->thirdDspNpa:Ljava/lang/Integer;

    return-object v0
.end method

.method public x()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->opts:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;

    return-object v0
.end method

.method public y()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->loc:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    return-object v0
.end method

.method public z()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->appRunningStatus:Ljava/lang/Integer;

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.beans.server.AdContentReq.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.beans.server.AdContentReq$1)
.class Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;

.field final synthetic val$callerPkgName:Ljava/lang/String;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq$1;->this$0:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq$1;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq$1;->val$callerPkgName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq$1;->this$0:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq$1;->val$context:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq$1;->val$callerPkgName:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->d(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;Ljava/lang/Integer;)Ljava/lang/Integer;

    return-void
.end method
