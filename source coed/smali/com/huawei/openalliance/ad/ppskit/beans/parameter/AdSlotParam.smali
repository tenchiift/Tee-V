###### Class com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam (com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    }
.end annotation


# instance fields
.field private adHeight:Ljava/lang/Integer;

.field private adIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private adType:I

.field private adWidth:Ljava/lang/Integer;

.field private adsLocSwitch:Ljava/lang/Integer;

.field private agcAaid:Ljava/lang/String;

.field private allowMobileTraffic:Ljava/lang/Integer;

.field private apkPkg:Ljava/lang/String;

.field private appInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

.field private bannerRefFlag:Ljava/lang/Integer;

.field private belongCountry:Ljava/lang/String;

.field private brand:Ljava/lang/Integer;

.field private contentBundle:Ljava/lang/String;

.field private detailedCreativeTypeList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private deviceType:I

.field private fcFlagMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private gpsSwitch:Ljava/lang/Integer;

.field private grpIdCode:I

.field private height:I

.field private imageOrientation:Ljava/lang/Integer;

.field private isPreload:Z

.field private isRequestMultipleImages:Z

.field private isSmart:Ljava/lang/Integer;

.field private isTrackLimited:Ljava/lang/Boolean;

.field private linkedMode:Ljava/lang/Integer;

.field private location:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

.field private maxCount:I

.field private mediaGpsSwitch:Ljava/lang/Integer;

.field private needDownloadImage:Z

.field private needVerify:Z
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/f;
    .end annotation
.end field

.field private oaid:Ljava/lang/String;

.field private orientation:I

.field private requestId:Ljava/lang/String;

.field private requestOptions:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;

.field private requestSequence:Ljava/lang/String;

.field private requestType:Ljava/lang/Integer;

.field private sdkType:Ljava/lang/Integer;

.field private sharePd:Z

.field private splashStartMode:Ljava/lang/Integer;

.field private splashType:Ljava/lang/Integer;

.field private supportTptAd:Ljava/lang/Boolean;

.field private test:Z

.field private totalDuration:I

.field private uiEngineVer:Ljava/lang/String;

.field private unsupportedTags:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private video:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;

.field private width:I


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isPreload:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->sharePd:Z

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adType:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->needDownloadImage:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isRequestMultipleImages:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->needVerify:Z

    return-void
.end method

.method private constructor <init>(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isPreload:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->sharePd:Z

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adType:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->needDownloadImage:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isRequestMultipleImages:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->needVerify:Z

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adIds:Ljava/util/List;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->b(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->orientation:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->c(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->test:Z

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->d(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->deviceType:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->e(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->width:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->f(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->height:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->g(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->requestSequence:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->h(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->oaid:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->i(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isTrackLimited:Ljava/lang/Boolean;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->j(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->appInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->k(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->video:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->l(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isPreload:Z

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->m(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->apkPkg:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->n(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->requestOptions:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->o(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->location:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->p(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->maxCount:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->q(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isSmart:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->r(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->needDownloadImage:Z

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->s(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->imageOrientation:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->t(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isRequestMultipleImages:Z

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->u(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adWidth:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->v(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adHeight:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->w(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->allowMobileTraffic:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->x(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->totalDuration:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->y(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->linkedMode:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->z(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->brand:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->A(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->bannerRefFlag:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->B(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->requestId:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->C(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->detailedCreativeTypeList:Ljava/util/List;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->D(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adType:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->E(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->contentBundle:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->F(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->agcAaid:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->G(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->unsupportedTags:Ljava/util/Map;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)V

    return-void
.end method


# virtual methods
.method public A()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->totalDuration:I

    return v0
.end method

.method public B()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->linkedMode:Ljava/lang/Integer;

    return-object v0
.end method

.method public C()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->splashType:Ljava/lang/Integer;

    return-object v0
.end method

.method public D()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->splashStartMode:Ljava/lang/Integer;

    return-object v0
.end method

.method public E()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adsLocSwitch:Ljava/lang/Integer;

    return-object v0
.end method

.method public F()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->gpsSwitch:Ljava/lang/Integer;

    return-object v0
.end method

.method public G()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->mediaGpsSwitch:Ljava/lang/Integer;

    return-object v0
.end method

.method public H()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->brand:Ljava/lang/Integer;

    return-object v0
.end method

.method public I()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->bannerRefFlag:Ljava/lang/Integer;

    return-object v0
.end method

.method public J()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->requestId:Ljava/lang/String;

    return-object v0
.end method

.method public K()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->detailedCreativeTypeList:Ljava/util/List;

    return-object v0
.end method

.method public L()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->requestType:Ljava/lang/Integer;

    return-object v0
.end method

.method public M()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->contentBundle:Ljava/lang/String;

    return-object v0
.end method

.method public N()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->agcAaid:Ljava/lang/String;

    return-object v0
.end method

.method public O()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->grpIdCode:I

    return v0
.end method

.method public P()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->sdkType:Ljava/lang/Integer;

    return-object v0
.end method

.method public Q()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->uiEngineVer:Ljava/lang/String;

    return-object v0
.end method

.method public R()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->unsupportedTags:Ljava/util/Map;

    return-object v0
.end method

.method public S()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->supportTptAd:Ljava/lang/Boolean;

    return-object v0
.end method

.method public T()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->fcFlagMap:Ljava/util/Map;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    return-object v0
.end method

.method public U()Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adIds:Ljava/util/List;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adIds:Ljava/util/List;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->orientation:I

    iput v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->orientation:I

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->test:Z

    iput-boolean v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->test:Z

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->deviceType:I

    iput v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->deviceType:I

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->width:I

    iput v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->width:I

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->height:I

    iput v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->height:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->requestSequence:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->requestSequence:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->oaid:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->oaid:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isTrackLimited:Ljava/lang/Boolean;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isTrackLimited:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->appInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->appInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->video:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->video:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isPreload:Z

    iput-boolean v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isPreload:Z

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->sharePd:Z

    iput-boolean v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->sharePd:Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->apkPkg:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->apkPkg:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->requestOptions:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->requestOptions:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->location:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->location:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->maxCount:I

    iput v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->maxCount:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->belongCountry:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->belongCountry:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isSmart:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isSmart:Ljava/lang/Integer;

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->needDownloadImage:Z

    iput-boolean v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->needDownloadImage:Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->imageOrientation:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->imageOrientation:Ljava/lang/Integer;

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isRequestMultipleImages:Z

    iput-boolean v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isRequestMultipleImages:Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adWidth:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adWidth:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adHeight:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adHeight:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->allowMobileTraffic:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->allowMobileTraffic:Ljava/lang/Integer;

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->needVerify:Z

    iput-boolean v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->needVerify:Z

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->totalDuration:I

    iput v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->totalDuration:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->linkedMode:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->linkedMode:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->splashType:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->splashType:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->splashStartMode:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->splashStartMode:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adsLocSwitch:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adsLocSwitch:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->gpsSwitch:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->gpsSwitch:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->mediaGpsSwitch:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->mediaGpsSwitch:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->brand:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->brand:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->bannerRefFlag:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->bannerRefFlag:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->detailedCreativeTypeList:Ljava/util/List;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->detailedCreativeTypeList:Ljava/util/List;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adType:I

    iput v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adType:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->requestType:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->requestType:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->contentBundle:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->contentBundle:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->agcAaid:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->agcAaid:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->sdkType:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->sdkType:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->uiEngineVer:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->uiEngineVer:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->unsupportedTags:Ljava/util/Map;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->unsupportedTags:Ljava/util/Map;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->supportTptAd:Ljava/lang/Boolean;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->supportTptAd:Ljava/lang/Boolean;

    return-object v0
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

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adIds:Ljava/util/List;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->orientation:I

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->appInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->location:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->video:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->requestOptions:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;

    return-void
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isSmart:Ljava/lang/Integer;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->requestSequence:Ljava/lang/String;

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

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adIds:Ljava/util/List;

    return-void
.end method

.method public a(Ljava/util/Map;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->fcFlagMap:Ljava/util/Map;

    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->test:Z

    return-void
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->orientation:I

    return v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->deviceType:I

    return-void
.end method

.method public b(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->allowMobileTraffic:Ljava/lang/Integer;

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->oaid:Ljava/lang/String;

    return-void
.end method

.method public b(Z)V
    .registers 2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isTrackLimited:Ljava/lang/Boolean;

    return-void
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->width:I

    return-void
.end method

.method public c(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->linkedMode:Ljava/lang/Integer;

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->apkPkg:Ljava/lang/String;

    return-void
.end method

.method public c(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isPreload:Z

    return-void
.end method

.method public c()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->test:Z

    return v0
.end method

.method public d()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->deviceType:I

    return v0
.end method

.method public d(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->height:I

    return-void
.end method

.method public d(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->splashType:Ljava/lang/Integer;

    return-void
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->belongCountry:Ljava/lang/String;

    return-void
.end method

.method public d(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->sharePd:Z

    return-void
.end method

.method public e()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->width:I

    return v0
.end method

.method public e(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adType:I

    return-void
.end method

.method public e(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->splashStartMode:Ljava/lang/Integer;

    return-void
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->requestId:Ljava/lang/String;

    return-void
.end method

.method public e(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->needDownloadImage:Z

    return-void
.end method

.method public f()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->height:I

    return v0
.end method

.method public f(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->totalDuration:I

    return-void
.end method

.method public f(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adsLocSwitch:Ljava/lang/Integer;

    return-void
.end method

.method public f(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->contentBundle:Ljava/lang/String;

    return-void
.end method

.method public f(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isRequestMultipleImages:Z

    return-void
.end method

.method public g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->requestSequence:Ljava/lang/String;

    return-object v0
.end method

.method public g(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->grpIdCode:I

    return-void
.end method

.method public g(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->mediaGpsSwitch:Ljava/lang/Integer;

    return-void
.end method

.method public g(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->agcAaid:Ljava/lang/String;

    return-void
.end method

.method public g(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->needVerify:Z

    return-void
.end method

.method public h()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->oaid:Ljava/lang/String;

    return-object v0
.end method

.method public h(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->gpsSwitch:Ljava/lang/Integer;

    return-void
.end method

.method public h(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->uiEngineVer:Ljava/lang/String;

    return-void
.end method

.method public i()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isTrackLimited:Ljava/lang/Boolean;

    return-object v0
.end method

.method public i(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->brand:Ljava/lang/Integer;

    return-void
.end method

.method public j()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->appInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    return-object v0
.end method

.method public j(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->requestType:Ljava/lang/Integer;

    return-void
.end method

.method public k(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->sdkType:Ljava/lang/Integer;

    return-void
.end method

.method public k()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isPreload:Z

    return v0
.end method

.method public l()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->video:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;

    return-object v0
.end method

.method public m()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->sharePd:Z

    return v0
.end method

.method public n()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adType:I

    return v0
.end method

.method public o()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->apkPkg:Ljava/lang/String;

    return-object v0
.end method

.method public p()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->location:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    return-object v0
.end method

.method public q()Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->requestOptions:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;

    return-object v0
.end method

.method public r()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->maxCount:I

    return v0
.end method

.method public s()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->belongCountry:Ljava/lang/String;

    return-object v0
.end method

.method public t()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isSmart:Ljava/lang/Integer;

    return-object v0
.end method

.method public u()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->needDownloadImage:Z

    return v0
.end method

.method public v()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->isRequestMultipleImages:Z

    return v0
.end method

.method public w()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adWidth:Ljava/lang/Integer;

    return-object v0
.end method

.method public x()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->adHeight:Ljava/lang/Integer;

    return-object v0
.end method

.method public y()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->allowMobileTraffic:Ljava/lang/Integer;

    return-object v0
.end method

.method public z()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->needVerify:Z

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam$1)
.class synthetic Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam.Builder (com.huawei.openalliance.ad.ppskit.beans.parameter.AdSlotParam$Builder)
.class public final Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private adHeight:Ljava/lang/Integer;

.field private adIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private adType:I

.field private adWidth:Ljava/lang/Integer;

.field private agcAaid:Ljava/lang/String;

.field private allowMobileTraffic:Ljava/lang/Integer;

.field private apkPkg:Ljava/lang/String;

.field private appInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

.field private bannerRefFlag:Ljava/lang/Integer;

.field private brand:Ljava/lang/Integer;

.field private contentBundle:Ljava/lang/String;

.field private detailedCreativeTypeList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private deviceType:I

.field private height:I

.field private imageOrientation:Ljava/lang/Integer;

.field private isPreload:Z

.field private isRequestMultipleImages:Z

.field private isSmart:Ljava/lang/Integer;

.field private isTrackLimited:Ljava/lang/Boolean;

.field private linkedMode:Ljava/lang/Integer;

.field private location:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

.field private maxCount:I

.field private needDownloadImage:Z

.field private oaid:Ljava/lang/String;

.field private orientation:I

.field private requestId:Ljava/lang/String;

.field private requestOptions:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;

.field private requestSequence:Ljava/lang/String;

.field private test:Z

.field private totalDuration:I

.field private unsupportedTags:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private video:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;

.field private width:I


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->adIds:Ljava/util/List;

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->orientation:I

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->test:Z

    const/4 v2, 0x4

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->deviceType:I

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->width:I

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->height:I

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->isPreload:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->needDownloadImage:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->isRequestMultipleImages:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->adType:I

    return-void
.end method

.method public static synthetic A(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->bannerRefFlag:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->requestId:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->detailedCreativeTypeList:Ljava/util/List;

    return-object p0
.end method

.method public static synthetic D(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->adType:I

    return p0
.end method

.method public static synthetic E(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->contentBundle:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic F(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->agcAaid:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic G(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->unsupportedTags:Ljava/util/Map;

    return-object p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->adIds:Ljava/util/List;

    return-object p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->orientation:I

    return p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->test:Z

    return p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->deviceType:I

    return p0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->width:I

    return p0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->height:I

    return p0
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->requestSequence:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->oaid:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/Boolean;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->isTrackLimited:Ljava/lang/Boolean;

    return-object p0
.end method

.method public static synthetic j(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->appInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    return-object p0
.end method

.method public static synthetic k(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->video:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;

    return-object p0
.end method

.method public static synthetic l(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->isPreload:Z

    return p0
.end method

.method public static synthetic m(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->apkPkg:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic n(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->requestOptions:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;

    return-object p0
.end method

.method public static synthetic o(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->location:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    return-object p0
.end method

.method public static synthetic p(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->maxCount:I

    return p0
.end method

.method public static synthetic q(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->isSmart:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic r(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->needDownloadImage:Z

    return p0
.end method

.method public static synthetic s(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->imageOrientation:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic t(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->isRequestMultipleImages:Z

    return p0
.end method

.method public static synthetic u(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->adWidth:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic v(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->adHeight:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic w(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->allowMobileTraffic:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic x(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->totalDuration:I

    return p0
.end method

.method public static synthetic y(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->linkedMode:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic z(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->brand:Ljava/lang/Integer;

    return-object p0
.end method


# virtual methods
.method public a(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->orientation:I

    return-object p0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->appInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    return-object p0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->location:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    return-object p0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->requestOptions:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;

    return-object p0
.end method

.method public a(Ljava/lang/Boolean;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->isTrackLimited:Ljava/lang/Boolean;

    return-object p0
.end method

.method public a(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->isSmart:Ljava/lang/Integer;

    return-object p0
.end method

.method public a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->requestSequence:Ljava/lang/String;

    return-object p0
.end method

.method public a(Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->adIds:Ljava/util/List;

    return-object p0
.end method

.method public a(Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->unsupportedTags:Ljava/util/Map;

    return-object p0
.end method

.method public a(Z)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->test:Z

    return-object p0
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

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->adIds:Ljava/util/List;

    return-object v0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->video:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;

    return-void
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->orientation:I

    return v0
.end method

.method public b(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->deviceType:I

    return-object p0
.end method

.method public b(Ljava/lang/Boolean;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->isPreload:Z

    return-object p0
.end method

.method public b(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->imageOrientation:Ljava/lang/Integer;

    return-object p0
.end method

.method public b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->oaid:Ljava/lang/String;

    return-object p0
.end method

.method public b(Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;"
        }
    .end annotation

    if-nez p1, :cond_3

    goto :goto_39

    :cond_3
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x64

    if-le v0, v1, :cond_10

    const/4 v0, 0x0

    invoke-interface {p1, v0, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    :cond_10
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->detailedCreativeTypeList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_39

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->detailedCreativeTypeList:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    :cond_39
    :goto_39
    return-object p0
.end method

.method public b(Z)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->needDownloadImage:Z

    return-object p0
.end method

.method public c(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->width:I

    return-object p0
.end method

.method public c(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->adWidth:Ljava/lang/Integer;

    return-object p0
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->apkPkg:Ljava/lang/String;

    return-void
.end method

.method public c(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->isRequestMultipleImages:Z

    return-void
.end method

.method public c()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->test:Z

    return v0
.end method

.method public d()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->deviceType:I

    return v0
.end method

.method public d(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->height:I

    return-object p0
.end method

.method public d(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->adHeight:Ljava/lang/Integer;

    return-object p0
.end method

.method public d(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->requestId:Ljava/lang/String;

    return-object p0
.end method

.method public e()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->width:I

    return v0
.end method

.method public e(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->maxCount:I

    return-object p0
.end method

.method public e(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->linkedMode:Ljava/lang/Integer;

    return-object p0
.end method

.method public e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->contentBundle:Ljava/lang/String;

    return-object p0
.end method

.method public f()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->height:I

    return v0
.end method

.method public f(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->allowMobileTraffic:Ljava/lang/Integer;

    return-object p0
.end method

.method public f(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->agcAaid:Ljava/lang/String;

    return-object p0
.end method

.method public f(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->brand:Ljava/lang/Integer;

    return-void
.end method

.method public g(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->totalDuration:I

    return-object p0
.end method

.method public g(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->bannerRefFlag:Ljava/lang/Integer;

    return-object p0
.end method

.method public g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->requestSequence:Ljava/lang/String;

    return-object v0
.end method

.method public h(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->adType:I

    return-object p0
.end method

.method public h()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->oaid:Ljava/lang/String;

    return-object v0
.end method

.method public i()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->isTrackLimited:Ljava/lang/Boolean;

    return-object v0
.end method

.method public j()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->appInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    return-object v0
.end method

.method public k()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->location:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    return-object v0
.end method

.method public l()Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->requestOptions:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;

    return-object v0
.end method

.method public m()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->isSmart:Ljava/lang/Integer;

    return-object v0
.end method

.method public n()Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$1;)V

    return-object v0
.end method

.method public o()Ljava/lang/Boolean;
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->isPreload:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public p()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->video:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Video;

    return-object v0
.end method

.method public q()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->apkPkg:Ljava/lang/String;

    return-object v0
.end method

.method public r()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->adWidth:Ljava/lang/Integer;

    return-object v0
.end method

.method public s()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->adHeight:Ljava/lang/Integer;

    return-object v0
.end method

.method public t()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->brand:Ljava/lang/Integer;

    return-object v0
.end method

.method public u()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->adType:I

    return v0
.end method

.method public v()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->requestId:Ljava/lang/String;

    return-object v0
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

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->detailedCreativeTypeList:Ljava/util/List;

    return-object v0
.end method

.method public x()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->agcAaid:Ljava/lang/String;

    return-object v0
.end method
