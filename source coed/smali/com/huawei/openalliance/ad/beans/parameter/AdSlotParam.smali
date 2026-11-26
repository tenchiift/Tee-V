###### Class com.huawei.openalliance.ad.beans.parameter.AdSlotParam (com.huawei.openalliance.ad.beans.parameter.AdSlotParam)
.class public Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AdSlotParam"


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

.field private appInfo:Lcom/huawei/hms/ads/App;

.field private bannerRefFlag:Ljava/lang/Integer;

.field private belongCountry:Ljava/lang/String;

.field private brand:Ljava/lang/Integer;

.field private contentBundle:Ljava/lang/String;

.field private contentBundleMap:Ljava/util/Map;
    .annotation runtime Lcom/huawei/openalliance/ad/annotations/d;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private contentUrl:Ljava/lang/String;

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

.field private endMode:Ljava/lang/Integer;

.field private gender:I

.field private gpsSwitch:Ljava/lang/Integer;

.field private height:I

.field private imageOrientation:Ljava/lang/Integer;

.field private isPreload:Z

.field private isRequestMultipleImages:Z

.field private isSmart:Ljava/lang/Integer;

.field private keyWordsSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private linkedMode:Ljava/lang/Integer;

.field private location:Lcom/huawei/openalliance/ad/beans/metadata/Location;

.field private maxCount:I

.field private mediaGpsSwitch:Ljava/lang/Integer;

.field private needDownloadImage:Z

.field private orientation:I

.field private requestAgent:Ljava/lang/String;

.field private requestId:Ljava/lang/String;

.field private requestOptions:Lcom/huawei/hms/ads/RequestOptions;

.field private requestSequence:Ljava/lang/String;

.field private requestType:Ljava/lang/Integer;

.field private sdkType:Ljava/lang/Integer;

.field private sharePd:Z

.field private splashStartMode:Ljava/lang/Integer;

.field private splashType:Ljava/lang/Integer;

.field private supportTptAd:Z

.field private test:Z

.field private testDeviceId:Ljava/lang/String;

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

.field private video:Lcom/huawei/openalliance/ad/beans/metadata/Video;

.field private width:I


# direct methods
.method public constructor <init>()V
    .registers 4
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->isPreload:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->sharePd:Z

    const/4 v2, 0x3

    iput v2, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adType:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->needDownloadImage:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->isRequestMultipleImages:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->supportTptAd:Z

    return-void
.end method

.method private constructor <init>(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->isPreload:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->sharePd:Z

    const/4 v2, 0x3

    iput v2, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adType:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->needDownloadImage:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->isRequestMultipleImages:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->supportTptAd:Z

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adIds:Ljava/util/List;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->V(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->orientation:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->I(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->test:Z

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Z(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->deviceType:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->B(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->width:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->C(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->height:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->S(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->requestSequence:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->F(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Lcom/huawei/openalliance/ad/beans/metadata/Video;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->video:Lcom/huawei/openalliance/ad/beans/metadata/Video;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->D(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->isPreload:Z

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->L(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adType:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->a(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->requestOptions:Lcom/huawei/hms/ads/RequestOptions;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code()Lcom/huawei/openalliance/ad/beans/metadata/Location;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->location:Lcom/huawei/openalliance/ad/beans/metadata/Location;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->b(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->gender:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->c(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->contentUrl:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->d(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->requestAgent:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->e(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->keyWordsSet:Ljava/util/Set;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->f(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->maxCount:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->g(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->isSmart:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->h(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->needDownloadImage:Z

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->i(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->imageOrientation:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->j(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->testDeviceId:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->k(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->isRequestMultipleImages:Z

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->l(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adWidth:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->m(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adHeight:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->n(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->allowMobileTraffic:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->o(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Lcom/huawei/hms/ads/App;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->appInfo:Lcom/huawei/hms/ads/App;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->p(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->totalDuration:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->q(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->brand:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->r(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->bannerRefFlag:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->s(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->requestId:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->t(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->detailedCreativeTypeList:Ljava/util/List;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->u(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->requestType:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->v(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->contentBundle:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->w(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->contentBundleMap:Ljava/util/Map;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->x(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->agcAaid:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->y(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->endMode:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->z(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->unsupportedTags:Ljava/util/Map;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->A(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->supportTptAd:Z

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;-><init>(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)V

    return-void
.end method

.method public static synthetic Code(Ljava/util/Map;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->V(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static V(Ljava/util/Map;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    new-instance v2, Lcom/huawei/openalliance/ad/beans/metadata/ImpEX;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ax;->S(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Lcom/huawei/openalliance/ad/beans/metadata/ImpEX;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_32
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "contentBundle"

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public B()Lcom/huawei/hms/ads/RequestOptions;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->requestOptions:Lcom/huawei/hms/ads/RequestOptions;

    return-object v0
.end method

.method public B(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->height:I

    return-void
.end method

.method public B(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->splashStartMode:Ljava/lang/Integer;

    return-void
.end method

.method public B(Ljava/lang/String;)V
    .registers 7

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    const-class v2, Ljava/util/Map;

    invoke-static {p1, v2, v1}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ai;->Code(Ljava/util/Map;)Z

    move-result v3

    const-string v4, "AdSlotParam"

    if-nez v3, :cond_7a

    iget-object v3, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->contentBundleMap:Ljava/util/Map;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/ai;->Code(Ljava/util/Map;)Z

    move-result v3

    if-nez v3, :cond_7a

    const-string p1, "merge auto content Bundle"

    invoke-static {v4, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_28
    :goto_28
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_58

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->contentBundleMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_28

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_28

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->contentBundleMap:Ljava/util/Map;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_28

    :cond_58
    iget-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->contentBundleMap:Ljava/util/Map;

    const-string v0, "content"

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_71

    iget-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->contentBundleMap:Ljava/util/Map;

    const-string v0, "contentAuto"

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_71

    iget-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->contentBundleMap:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_71
    iget-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->contentBundleMap:Ljava/util/Map;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->V(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->contentBundle:Ljava/lang/String;

    return-void

    :cond_7a
    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ai;->Code(Ljava/util/Map;)Z

    move-result v1

    if-nez v1, :cond_9f

    const-string v1, "set auto content Bundle"

    invoke-static {v4, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-array v0, v0, [Ljava/lang/Class;

    invoke-static {p1, v2, v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ai;->Code(Ljava/util/Map;)Z

    move-result v0

    if-nez v0, :cond_9a

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->V(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->contentBundle:Ljava/lang/String;

    return-void

    :cond_9a
    const-string p1, "auto contentBundle info is empty or not json string"

    invoke-static {v4, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9f
    return-void
.end method

.method public C()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->allowMobileTraffic:Ljava/lang/Integer;

    return-object v0
.end method

.method public C(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adsLocSwitch:Ljava/lang/Integer;

    return-void
.end method

.method public Code()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adIds:Ljava/util/List;

    return-object v0
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adType:I

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/App;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->appInfo:Lcom/huawei/hms/ads/App;

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/RequestOptions;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->requestOptions:Lcom/huawei/hms/ads/RequestOptions;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/beans/metadata/Location;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->location:Lcom/huawei/openalliance/ad/beans/metadata/Location;

    return-void
.end method

.method public Code(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adWidth:Ljava/lang/Integer;

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->belongCountry:Ljava/lang/String;

    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->isPreload:Z

    return-void
.end method

.method public D()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adsLocSwitch:Ljava/lang/Integer;

    return-object v0
.end method

.method public D(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->brand:Ljava/lang/Integer;

    return-void
.end method

.method public F()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->splashStartMode:Ljava/lang/Integer;

    return-object v0
.end method

.method public F(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->mediaGpsSwitch:Ljava/lang/Integer;

    return-void
.end method

.method public I()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->deviceType:I

    return v0
.end method

.method public I(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->deviceType:I

    return-void
.end method

.method public I(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->allowMobileTraffic:Ljava/lang/Integer;

    return-void
.end method

.method public I(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->agcAaid:Ljava/lang/String;

    return-void
.end method

.method public L()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->gpsSwitch:Ljava/lang/Integer;

    return-object v0
.end method

.method public L(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->linkedMode:Ljava/lang/Integer;

    return-void
.end method

.method public S()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->splashType:Ljava/lang/Integer;

    return-object v0
.end method

.method public S(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->gpsSwitch:Ljava/lang/Integer;

    return-void
.end method

.method public V()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->orientation:I

    return v0
.end method

.method public V(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->orientation:I

    return-void
.end method

.method public V(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adHeight:Ljava/lang/Integer;

    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->requestId:Ljava/lang/String;

    return-void
.end method

.method public V(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->sharePd:Z

    return-void
.end method

.method public Z()Lcom/huawei/openalliance/ad/beans/metadata/Location;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->location:Lcom/huawei/openalliance/ad/beans/metadata/Location;

    return-object v0
.end method

.method public Z(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->width:I

    return-void
.end method

.method public Z(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->splashType:Ljava/lang/Integer;

    return-void
.end method

.method public Z(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->uiEngineVer:Ljava/lang/String;

    return-void
.end method

.method public a()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->mediaGpsSwitch:Ljava/lang/Integer;

    return-object v0
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->sdkType:Ljava/lang/Integer;

    return-void
.end method

.method public b()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->brand:Ljava/lang/Integer;

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->requestId:Ljava/lang/String;

    return-object v0
.end method

.method public d()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->detailedCreativeTypeList:Ljava/util/List;

    return-object v0
.end method

.method public e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->agcAaid:Ljava/lang/String;

    return-object v0
.end method

.method public f()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->endMode:Ljava/lang/Integer;

    return-object v0
.end method

.method public g()Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adIds:Ljava/util/List;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adIds:Ljava/util/List;

    iget v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->orientation:I

    iput v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->orientation:I

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->test:Z

    iput-boolean v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->test:Z

    iget v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->deviceType:I

    iput v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->deviceType:I

    iget v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->width:I

    iput v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->width:I

    iget v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->height:I

    iput v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->height:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->requestSequence:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->requestSequence:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->video:Lcom/huawei/openalliance/ad/beans/metadata/Video;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->video:Lcom/huawei/openalliance/ad/beans/metadata/Video;

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->isPreload:Z

    iput-boolean v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->isPreload:Z

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->sharePd:Z

    iput-boolean v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->sharePd:Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->requestOptions:Lcom/huawei/hms/ads/RequestOptions;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->requestOptions:Lcom/huawei/hms/ads/RequestOptions;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->location:Lcom/huawei/openalliance/ad/beans/metadata/Location;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->location:Lcom/huawei/openalliance/ad/beans/metadata/Location;

    iget v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->gender:I

    iput v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->gender:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->contentUrl:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->contentUrl:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->requestAgent:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->requestAgent:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->keyWordsSet:Ljava/util/Set;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->keyWordsSet:Ljava/util/Set;

    iget v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->maxCount:I

    iput v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->maxCount:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->belongCountry:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->belongCountry:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->isSmart:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->isSmart:Ljava/lang/Integer;

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->needDownloadImage:Z

    iput-boolean v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->needDownloadImage:Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->imageOrientation:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->imageOrientation:Ljava/lang/Integer;

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->isRequestMultipleImages:Z

    iput-boolean v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->isRequestMultipleImages:Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adWidth:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adWidth:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adHeight:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adHeight:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->allowMobileTraffic:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->allowMobileTraffic:Ljava/lang/Integer;

    iget v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->totalDuration:I

    iput v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->totalDuration:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->splashStartMode:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->splashStartMode:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->splashType:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->splashType:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adsLocSwitch:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->adsLocSwitch:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->gpsSwitch:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->gpsSwitch:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->mediaGpsSwitch:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->mediaGpsSwitch:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->brand:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->brand:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->bannerRefFlag:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->bannerRefFlag:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->detailedCreativeTypeList:Ljava/util/List;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->detailedCreativeTypeList:Ljava/util/List;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->requestType:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->requestType:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->contentBundle:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->contentBundle:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->contentBundleMap:Ljava/util/Map;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->contentBundleMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->agcAaid:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->agcAaid:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->endMode:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->endMode:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->unsupportedTags:Ljava/util/Map;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->unsupportedTags:Ljava/util/Map;

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->supportTptAd:Z

    iput-boolean v1, v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->supportTptAd:Z

    return-object v0
.end method

.method public h()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->linkedMode:Ljava/lang/Integer;

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.beans.parameter.AdSlotParam.AnonymousClass1 (com.huawei.openalliance.ad.beans.parameter.AdSlotParam$1)
.class synthetic Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.openalliance.ad.beans.parameter.AdSlotParam.a (com.huawei.openalliance.ad.beans.parameter.AdSlotParam$a)
.class public final Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field private A:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private B:I

.field private C:I

.field private Code:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private D:Lcom/huawei/openalliance/ad/beans/metadata/Video;

.field private E:Z

.field private F:Z

.field private I:Z

.field private L:I

.field private S:Ljava/lang/String;

.field private V:I

.field private Z:I

.field private a:Landroid/location/Location;

.field private b:Lcom/huawei/hms/ads/RequestOptions;

.field private c:I

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private g:I

.field private h:Ljava/lang/Integer;

.field private i:Z

.field private j:Ljava/lang/Integer;

.field private k:Ljava/lang/String;

.field private l:Z

.field private m:Ljava/lang/Integer;

.field private n:Ljava/lang/Integer;

.field private o:Ljava/lang/Integer;

.field private p:Lcom/huawei/hms/ads/App;

.field private q:I

.field private r:Ljava/lang/Integer;

.field private s:Ljava/lang/Integer;

.field private t:Ljava/lang/String;

.field private u:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private v:Ljava/lang/Integer;

.field private w:Ljava/lang/String;

.field private x:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private y:Ljava/lang/String;

.field private z:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code:Ljava/util/List;

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->V:I

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->I:Z

    const/4 v2, 0x4

    iput v2, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Z:I

    iput v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->B:I

    iput v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->C:I

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->F:Z

    const/4 v2, 0x3

    iput v2, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->L:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->i:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->l:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->E:Z

    return-void
.end method

.method public static synthetic A(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->E:Z

    return p0
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->B:I

    return p0
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->C:I

    return p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code:Ljava/util/List;

    return-object p0
.end method

.method public static synthetic D(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->F:Z

    return p0
.end method

.method public static synthetic F(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Lcom/huawei/openalliance/ad/beans/metadata/Video;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->D:Lcom/huawei/openalliance/ad/beans/metadata/Video;

    return-object p0
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->I:Z

    return p0
.end method

.method public static synthetic L(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->L:I

    return p0
.end method

.method public static synthetic S(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->S:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->V:I

    return p0
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Z:I

    return p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Lcom/huawei/hms/ads/RequestOptions;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->b:Lcom/huawei/hms/ads/RequestOptions;

    return-object p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->c:I

    return p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->d:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->e:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/util/Set;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->f:Ljava/util/Set;

    return-object p0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->g:I

    return p0
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->h:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->i:Z

    return p0
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->j:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic j(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->k:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic k(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->l:Z

    return p0
.end method

.method public static synthetic l(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->m:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic m(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->n:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic n(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->o:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic o(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Lcom/huawei/hms/ads/App;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->p:Lcom/huawei/hms/ads/App;

    return-object p0
.end method

.method public static synthetic p(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->q:I

    return p0
.end method

.method public static synthetic q(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->r:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic r(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->s:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic s(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->t:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic t(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->u:Ljava/util/List;

    return-object p0
.end method

.method public static synthetic u(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->v:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic v(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->w:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic w(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->x:Ljava/util/Map;

    return-object p0
.end method

.method public static synthetic x(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->y:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic y(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->z:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic z(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->A:Ljava/util/Map;

    return-object p0
.end method


# virtual methods
.method public B(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->g:I

    return-object p0
.end method

.method public B(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->t:Ljava/lang/String;

    return-object p0
.end method

.method public B()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->m:Ljava/lang/Integer;

    return-object v0
.end method

.method public B(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->r:Ljava/lang/Integer;

    return-void
.end method

.method public C(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->L:I

    return-object p0
.end method

.method public C(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->s:Ljava/lang/Integer;

    return-object p0
.end method

.method public C(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 4
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Ljava/util/Map;

    invoke-static {p1, v1, v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ai;->Code(Ljava/util/Map;)Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-static {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Code(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->x:Ljava/util/Map;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->w:Ljava/lang/String;

    return-object p0

    :cond_1a
    const-string p1, "AdSlotParam"

    const-string v0, "contentBundle info is empty or not json string"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public C()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->n:Ljava/lang/Integer;

    return-object v0
.end method

.method public Code()Lcom/huawei/openalliance/ad/beans/metadata/Location;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->a:Landroid/location/Location;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    new-instance v1, Lcom/huawei/openalliance/ad/beans/metadata/Location;

    invoke-virtual {v0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->a:Landroid/location/Location;

    invoke-virtual {v2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/huawei/openalliance/ad/beans/metadata/Location;-><init>(Ljava/lang/Double;Ljava/lang/Double;)V

    return-object v1
.end method

.method public Code(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->V:I

    return-object p0
.end method

.method public Code(Landroid/location/Location;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->a:Landroid/location/Location;

    return-object p0
.end method

.method public Code(Lcom/huawei/hms/ads/App;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->p:Lcom/huawei/hms/ads/App;

    return-object p0
.end method

.method public Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->b:Lcom/huawei/hms/ads/RequestOptions;

    return-object p0
.end method

.method public Code(Ljava/lang/Boolean;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->F:Z

    return-object p0
.end method

.method public Code(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->h:Ljava/lang/Integer;

    return-object p0
.end method

.method public Code(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->S:Ljava/lang/String;

    return-object p0
.end method

.method public Code(Ljava/util/List;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code:Ljava/util/List;

    return-object p0
.end method

.method public Code(Ljava/util/Map;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->A:Ljava/util/Map;

    return-object p0
.end method

.method public Code(Ljava/util/Set;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->f:Ljava/util/Set;

    return-object p0
.end method

.method public Code(Z)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->I:Z

    return-object p0
.end method

.method public Code(Lcom/huawei/openalliance/ad/beans/metadata/Video;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->D:Lcom/huawei/openalliance/ad/beans/metadata/Video;

    return-void
.end method

.method public D(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->q:I

    return-object p0
.end method

.method public D()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->t:Ljava/lang/String;

    return-object v0
.end method

.method public F(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->j:Ljava/lang/Integer;

    return-object p0
.end method

.method public F()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->r:Ljava/lang/Integer;

    return-object v0
.end method

.method public I(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->B:I

    return-object p0
.end method

.method public I(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->n:Ljava/lang/Integer;

    return-object p0
.end method

.method public I(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->e:Ljava/lang/String;

    return-object p0
.end method

.method public I(Z)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->l:Z

    return-void
.end method

.method public I()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->l:Z

    return v0
.end method

.method public L(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->o:Ljava/lang/Integer;

    return-object p0
.end method

.method public L()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->v:Ljava/lang/Integer;

    return-object v0
.end method

.method public S(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->c:I

    return-object p0
.end method

.method public S(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->y:Ljava/lang/String;

    return-object p0
.end method

.method public S()Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;-><init>(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$1;)V

    return-object v0
.end method

.method public S(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->v:Ljava/lang/Integer;

    return-void
.end method

.method public V()Lcom/huawei/hms/ads/RequestOptions;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->b:Lcom/huawei/hms/ads/RequestOptions;

    return-object v0
.end method

.method public V(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Z:I

    return-object p0
.end method

.method public V(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->m:Ljava/lang/Integer;

    return-object p0
.end method

.method public V(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->d:Ljava/lang/String;

    return-object p0
.end method

.method public V(Ljava/util/List;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 4
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;"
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

    iput-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->u:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_39

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->u:Ljava/util/List;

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

.method public V(Z)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->i:Z

    return-object p0
.end method

.method public Z(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->C:I

    return-object p0
.end method

.method public Z(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->z:Ljava/lang/Integer;

    return-object p0
.end method

.method public Z(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->k:Ljava/lang/String;

    return-object p0
.end method

.method public Z(Z)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->E:Z

    return-object p0
.end method

.method public Z()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->u:Ljava/util/List;

    return-object v0
.end method

.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->y:Ljava/lang/String;

    return-object v0
.end method
