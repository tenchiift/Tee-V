###### Class com.huawei.hms.ads.RequestOptions (com.huawei.hms.ads.RequestOptions)
.class public Lcom/huawei/hms/ads/RequestOptions;
.super Ljava/lang/Object;


# annotations
.annotation build Lcom/huawei/openalliance/ad/annotations/DataKeep;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/RequestOptions$Builder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "RequestOptions"


# instance fields
.field private acString:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/annotations/c;
        Code = "gACString"
    .end annotation
.end field

.field private adContentClassification:Ljava/lang/String;

.field private app:Lcom/huawei/hms/ads/App;

.field private appCountry:Ljava/lang/String;

.field private appLang:Ljava/lang/String;

.field private consent:Ljava/lang/String;

.field private extras:Ljava/util/Map;
    .annotation runtime Lcom/huawei/openalliance/ad/annotations/d;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            ">;"
        }
    .end annotation
.end field

.field private hwACString:Ljava/lang/String;

.field private hwNonPersonalizedAd:Ljava/lang/Integer;

.field private impEXs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/beans/metadata/ImpEXs;",
            ">;"
        }
    .end annotation
.end field

.field private nonPersonalizedAd:Ljava/lang/Integer;

.field private requestLocation:Ljava/lang/Boolean;

.field private searchInfo:Lcom/huawei/hms/ads/data/SearchInfo;

.field private searchTerm:Ljava/lang/String;

.field private supportFa:Ljava/lang/Boolean;

.field private tagForChildProtection:Ljava/lang/Integer;

.field private tagForUnderAgeOfPromise:Ljava/lang/Integer;

.field private thirdNonPersonalizedAd:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->nonPersonalizedAd:Ljava/lang/Integer;

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->hwNonPersonalizedAd:Ljava/lang/Integer;

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->thirdNonPersonalizedAd:Ljava/lang/Integer;

    return-void
.end method

.method private constructor <init>(Lcom/huawei/hms/ads/RequestOptions$Builder;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->nonPersonalizedAd:Ljava/lang/Integer;

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->hwNonPersonalizedAd:Ljava/lang/Integer;

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->thirdNonPersonalizedAd:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->Code(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->tagForChildProtection:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->V(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->tagForUnderAgeOfPromise:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->I(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->adContentClassification:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->Z(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->nonPersonalizedAd:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->B(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->hwNonPersonalizedAd:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->C(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->thirdNonPersonalizedAd:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->S(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->appLang:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->F(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->appCountry:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->D(Lcom/huawei/hms/ads/RequestOptions$Builder;)Lcom/huawei/hms/ads/App;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->app:Lcom/huawei/hms/ads/App;

    invoke-static {p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->L(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->requestLocation:Ljava/lang/Boolean;

    invoke-static {p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->a(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->searchTerm:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->b(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->extras:Ljava/util/Map;

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/RequestOptions;->Code(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->impEXs:Ljava/util/Map;

    invoke-static {p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->c(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->consent:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->d(Lcom/huawei/hms/ads/RequestOptions$Builder;)Lcom/huawei/hms/ads/data/SearchInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->searchInfo:Lcom/huawei/hms/ads/data/SearchInfo;

    invoke-static {p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->e(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->acString:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->f(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->hwACString:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->g(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions;->supportFa:Ljava/lang/Boolean;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/hms/ads/RequestOptions$Builder;Lcom/huawei/hms/ads/RequestOptions$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/RequestOptions;-><init>(Lcom/huawei/hms/ads/RequestOptions$Builder;)V

    return-void
.end method

.method private Code(Ljava/util/Map;)Ljava/util/Map;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/beans/metadata/ImpEXs;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_65

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_65

    :cond_9
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_16
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_64

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Bundle;

    if-nez v1, :cond_31

    goto :goto_16

    :cond_31
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    new-instance v6, Lcom/huawei/openalliance/ad/beans/metadata/ImpEX;

    invoke-virtual {v1, v5}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/huawei/openalliance/ad/utils/ax;->S(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v5, v7}, Lcom/huawei/openalliance/ad/beans/metadata/ImpEX;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    :cond_5b
    new-instance v1, Lcom/huawei/openalliance/ad/beans/metadata/ImpEXs;

    invoke-direct {v1, v3}, Lcom/huawei/openalliance/ad/beans/metadata/ImpEXs;-><init>(Ljava/util/List;)V

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_16

    :cond_64
    return-object v0

    :cond_65
    :goto_65
    const/4 p1, 0x0

    return-object p1
.end method

.method public static synthetic L()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/RequestOptions;->TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public B()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->searchTerm:Ljava/lang/String;

    return-object v0
.end method

.method public C()Lcom/huawei/hms/ads/data/SearchInfo;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->searchInfo:Lcom/huawei/hms/ads/data/SearchInfo;

    return-object v0
.end method

.method public Code()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->hwNonPersonalizedAd:Ljava/lang/Integer;

    return-object v0
.end method

.method public Code(Ljava/lang/Boolean;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions;->supportFa:Ljava/lang/Boolean;

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions;->consent:Ljava/lang/String;

    return-void
.end method

.method public D()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->supportFa:Ljava/lang/Boolean;

    return-object v0
.end method

.method public F()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->hwACString:Ljava/lang/String;

    return-object v0
.end method

.method public I()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->requestLocation:Ljava/lang/Boolean;

    return-object v0
.end method

.method public I(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions;->hwACString:Ljava/lang/String;

    return-void
.end method

.method public S()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->acString:Ljava/lang/String;

    return-object v0
.end method

.method public V()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->thirdNonPersonalizedAd:Ljava/lang/Integer;

    return-object v0
.end method

.method public V(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions;->acString:Ljava/lang/String;

    return-void
.end method

.method public Z()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->adContentClassification:Ljava/lang/String;

    return-object v0
.end method

.method public getAdContentClassification()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->adContentClassification:Ljava/lang/String;

    if-nez v0, :cond_6

    const-string v0, ""

    :cond_6
    return-object v0
.end method

.method public getApp()Lcom/huawei/hms/ads/App;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->app:Lcom/huawei/hms/ads/App;

    return-object v0
.end method

.method public getAppCountry()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->appCountry:Ljava/lang/String;

    return-object v0
.end method

.method public getAppLang()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->appLang:Ljava/lang/String;

    return-object v0
.end method

.method public getConsent()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->consent:Ljava/lang/String;

    return-object v0
.end method

.method public getExtras()Ljava/util/Map;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->extras:Ljava/util/Map;

    return-object v0
.end method

.method public getNonPersonalizedAd()Ljava/lang/Integer;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->nonPersonalizedAd:Ljava/lang/Integer;

    return-object v0
.end method

.method public getTagForChildProtection()Ljava/lang/Integer;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->tagForChildProtection:Ljava/lang/Integer;

    return-object v0
.end method

.method public getTagForUnderAgeOfPromise()Ljava/lang/Integer;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->tagForUnderAgeOfPromise:Ljava/lang/Integer;

    return-object v0
.end method

.method public isRequestLocation()Z
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/RequestOptions;->requestLocation:Ljava/lang/Boolean;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public toBuilder()Lcom/huawei/hms/ads/RequestOptions$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;-><init>()V

    iget-object v1, p0, Lcom/huawei/hms/ads/RequestOptions;->tagForChildProtection:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setTagForChildProtection(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/RequestOptions;->tagForUnderAgeOfPromise:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setTagForUnderAgeOfPromise(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/RequestOptions;->adContentClassification:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setAdContentClassification(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/RequestOptions;->nonPersonalizedAd:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/RequestOptions;->hwNonPersonalizedAd:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setHwNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/RequestOptions;->thirdNonPersonalizedAd:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setThirdNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/RequestOptions;->appLang:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setAppLang(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/RequestOptions;->app:Lcom/huawei/hms/ads/App;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setApp(Lcom/huawei/hms/ads/App;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/RequestOptions;->appCountry:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setAppCountry(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/RequestOptions;->requestLocation:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setRequestLocation(Ljava/lang/Boolean;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/RequestOptions;->searchTerm:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setSearchTerm(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/RequestOptions;->extras:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setExtras(Ljava/util/Map;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/RequestOptions;->consent:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setConsent(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/RequestOptions;->searchInfo:Lcom/huawei/hms/ads/data/SearchInfo;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setSearchInfo(Lcom/huawei/hms/ads/data/SearchInfo;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/RequestOptions;->acString:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->Code(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/RequestOptions;->hwACString:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->V(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/RequestOptions;->supportFa:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setSupportFa(Ljava/lang/Boolean;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.hms.ads.RequestOptions.AnonymousClass1 (com.huawei.hms.ads.RequestOptions$1)
.class synthetic Lcom/huawei/hms/ads/RequestOptions$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.hms.ads.RequestOptions.Builder (com.huawei.hms.ads.RequestOptions$Builder)
.class public Lcom/huawei/hms/ads/RequestOptions$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/RequestOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private B:Ljava/lang/Integer;

.field private C:Ljava/lang/Integer;

.field private Code:Ljava/lang/Integer;

.field private D:Lcom/huawei/hms/ads/App;

.field private F:Ljava/lang/String;

.field private I:Ljava/lang/String;

.field private L:Ljava/lang/Boolean;

.field private S:Ljava/lang/String;

.field private V:Ljava/lang/Integer;

.field private Z:Ljava/lang/Integer;

.field private a:Ljava/lang/String;

.field private b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            ">;"
        }
    .end annotation
.end field

.field private c:Ljava/lang/String;

.field private d:Lcom/huawei/hms/ads/data/SearchInfo;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->Z:Ljava/lang/Integer;

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->B:Ljava/lang/Integer;

    iput-object v0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->C:Ljava/lang/Integer;

    return-void
.end method

.method public static synthetic B(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->B:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic C(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->C:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->Code:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic D(Lcom/huawei/hms/ads/RequestOptions$Builder;)Lcom/huawei/hms/ads/App;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->D:Lcom/huawei/hms/ads/App;

    return-object p0
.end method

.method public static synthetic F(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->F:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic I(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->I:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic L(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/Boolean;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->L:Ljava/lang/Boolean;

    return-object p0
.end method

.method public static synthetic S(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->S:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->V:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic Z(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->Z:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic a(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->a:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic b(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->b:Ljava/util/Map;

    return-object p0
.end method

.method public static synthetic c(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->c:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic d(Lcom/huawei/hms/ads/RequestOptions$Builder;)Lcom/huawei/hms/ads/data/SearchInfo;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->d:Lcom/huawei/hms/ads/data/SearchInfo;

    return-object p0
.end method

.method public static synthetic e(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->e:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic f(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->f:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic g(Lcom/huawei/hms/ads/RequestOptions$Builder;)Ljava/lang/Boolean;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->g:Ljava/lang/Boolean;

    return-object p0
.end method


# virtual methods
.method public Code(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->e:Ljava/lang/String;

    return-object p0
.end method

.method public V(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->f:Ljava/lang/String;

    return-object p0
.end method

.method public build()Lcom/huawei/hms/ads/RequestOptions;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/RequestOptions;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/hms/ads/RequestOptions;-><init>(Lcom/huawei/hms/ads/RequestOptions$Builder;Lcom/huawei/hms/ads/RequestOptions$1;)V

    return-object v0
.end method

.method public setAdContentClassification(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;
    .registers 5
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    if-eqz p1, :cond_3e

    const-string v0, ""

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_3e

    :cond_b
    const-string v0, "W"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "PI"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "J"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "A"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    invoke-static {}, Lcom/huawei/hms/ads/RequestOptions;->L()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "Invalid value for setAdContentClassification: %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0

    :cond_3b
    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->I:Ljava/lang/String;

    return-object p0

    :cond_3e
    :goto_3e
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->I:Ljava/lang/String;

    return-object p0
.end method

.method public setApp(Lcom/huawei/hms/ads/App;)Lcom/huawei/hms/ads/RequestOptions$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    if-nez p1, :cond_c

    invoke-static {}, Lcom/huawei/hms/ads/RequestOptions;->L()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Invalid appInfo"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_c
    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->D:Lcom/huawei/hms/ads/App;

    return-object p0
.end method

.method public setAppCountry(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {}, Lcom/huawei/hms/ads/RequestOptions;->L()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Invalid value passed to setAppCountry"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_10
    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->F:Ljava/lang/String;

    return-object p0
.end method

.method public setAppLang(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {}, Lcom/huawei/hms/ads/RequestOptions;->L()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Invalid value passed to setAppLang"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_10
    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->S:Ljava/lang/String;

    return-object p0
.end method

.method public setConsent(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->c:Ljava/lang/String;

    return-object p0
.end method

.method public setExtras(Ljava/util/Map;)Lcom/huawei/hms/ads/RequestOptions$Builder;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            ">;)",
            "Lcom/huawei/hms/ads/RequestOptions$Builder;"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->b:Ljava/util/Map;

    return-object p0
.end method

.method public setHwNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;
    .registers 5
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    if-eqz p1, :cond_25

    const/4 v0, 0x1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v0, v1, :cond_25

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_25

    invoke-static {}, Lcom/huawei/hms/ads/RequestOptions;->L()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid value passed to setHwNonPersonalizedAd: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_25
    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->B:Ljava/lang/Integer;

    return-object p0
.end method

.method public setNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;
    .registers 5
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    if-eqz p1, :cond_25

    const/4 v0, 0x1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v0, v1, :cond_25

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_25

    invoke-static {}, Lcom/huawei/hms/ads/RequestOptions;->L()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid value passed to setNonPersonalizedAd: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_25
    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->Z:Ljava/lang/Integer;

    return-object p0
.end method

.method public setRequestLocation(Ljava/lang/Boolean;)Lcom/huawei/hms/ads/RequestOptions$Builder;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->L:Ljava/lang/Boolean;

    return-object p0
.end method

.method public setSearchInfo(Lcom/huawei/hms/ads/data/SearchInfo;)Lcom/huawei/hms/ads/RequestOptions$Builder;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->d:Lcom/huawei/hms/ads/data/SearchInfo;

    return-object p0
.end method

.method public setSearchTerm(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {}, Lcom/huawei/hms/ads/RequestOptions;->L()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Invalid value setSearchTerm"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_10
    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->a:Ljava/lang/String;

    return-object p0
.end method

.method public setSupportFa(Ljava/lang/Boolean;)Lcom/huawei/hms/ads/RequestOptions$Builder;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->g:Ljava/lang/Boolean;

    return-object p0
.end method

.method public setTagForChildProtection(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;
    .registers 5
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    if-eqz p1, :cond_25

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_25

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_25

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_25

    invoke-static {}, Lcom/huawei/hms/ads/RequestOptions;->L()Ljava/lang/String;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "Invalid value passed to setTagForChildProtection: %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0

    :cond_25
    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->Code:Ljava/lang/Integer;

    return-object p0
.end method

.method public setTagForUnderAgeOfPromise(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;
    .registers 5
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    if-eqz p1, :cond_25

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_25

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_25

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_25

    invoke-static {}, Lcom/huawei/hms/ads/RequestOptions;->L()Ljava/lang/String;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "Invalid value passed to setTagForUnderAgeOfPromise: %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0

    :cond_25
    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->V:Ljava/lang/Integer;

    return-object p0
.end method

.method public setThirdNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;
    .registers 5
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    if-eqz p1, :cond_25

    const/4 v0, 0x1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v0, v1, :cond_25

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_25

    invoke-static {}, Lcom/huawei/hms/ads/RequestOptions;->L()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid value passed to setThirdNonPersonalizedAd: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_25
    iput-object p1, p0, Lcom/huawei/hms/ads/RequestOptions$Builder;->C:Ljava/lang/Integer;

    return-object p0
.end method
