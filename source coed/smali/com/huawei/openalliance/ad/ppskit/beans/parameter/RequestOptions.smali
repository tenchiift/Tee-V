###### Class com.huawei.openalliance.ad.ppskit.beans.parameter.RequestOptions (com.huawei.openalliance.ad.ppskit.beans.parameter.RequestOptions)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;
    }
.end annotation


# static fields
.field public static final AD_CONTENT_CLASSIFICATION_A:Ljava/lang/String; = "A"

.field public static final AD_CONTENT_CLASSIFICATION_J:Ljava/lang/String; = "J"

.field public static final AD_CONTENT_CLASSIFICATION_PI:Ljava/lang/String; = "PI"

.field public static final AD_CONTENT_CLASSIFICATION_UNSPECIFIED:Ljava/lang/String; = ""

.field public static final AD_CONTENT_CLASSIFICATION_W:Ljava/lang/String; = "W"

.field private static final TAG:Ljava/lang/String; = "RequestOptions"

.field public static final TAG_FOR_CHILD_PROTECTION_FALSE:I = 0x0

.field public static final TAG_FOR_CHILD_PROTECTION_TRUE:I = 0x1

.field public static final TAG_FOR_CHILD_PROTECTION_UNSPECIFIED:I = -0x1

.field public static final TAG_FOR_UNDER_AGE_OF_PROMISE_FALSE:I = 0x0

.field public static final TAG_FOR_UNDER_AGE_OF_PROMISE_TRUE:I = 0x1

.field public static final TAG_FOR_UNDER_AGE_OF_PROMISE_UNSPECIFIED:I = -0x1


# instance fields
.field private acString:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/d;
        a = "gACString"
    .end annotation
.end field

.field private adContentClassification:Ljava/lang/String;

.field private app:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

.field private appCountry:Ljava/lang/String;

.field private appLang:Ljava/lang/String;

.field private consent:Ljava/lang/String;

.field private extras:Ljava/util/Map;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/f;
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
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImpEXs;",
            ">;"
        }
    .end annotation
.end field

.field private nonPersonalizedAd:Ljava/lang/Integer;

.field private requestLocation:Ljava/lang/Boolean;

.field private searchInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SearchInfo;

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

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->nonPersonalizedAd:Ljava/lang/Integer;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->hwNonPersonalizedAd:Ljava/lang/Integer;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->thirdNonPersonalizedAd:Ljava/lang/Integer;

    return-void
.end method

.method private constructor <init>(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->nonPersonalizedAd:Ljava/lang/Integer;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->hwNonPersonalizedAd:Ljava/lang/Integer;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->thirdNonPersonalizedAd:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->tagForChildProtection:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->b(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->tagForUnderAgeOfPromise:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->c(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->adContentClassification:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->d(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->nonPersonalizedAd:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->e(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->hwNonPersonalizedAd:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->f(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->thirdNonPersonalizedAd:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->g(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->appLang:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->h(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->appCountry:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->i(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->searchTerm:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->j(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->extras:Ljava/util/Map;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->k(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->consent:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->l(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->app:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->m(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SearchInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->searchInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SearchInfo;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->n(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->acString:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->o(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->hwACString:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->p(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->supportFa:Ljava/lang/Boolean;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)V

    return-void
.end method

.method public static synthetic u()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->acString:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/Boolean;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->requestLocation:Ljava/lang/Boolean;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->hwACString:Ljava/lang/String;

    return-object v0
.end method

.method public c()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->tagForChildProtection:Ljava/lang/Integer;

    return-object v0
.end method

.method public d()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->tagForUnderAgeOfPromise:Ljava/lang/Integer;

    return-object v0
.end method

.method public e()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->nonPersonalizedAd:Ljava/lang/Integer;

    return-object v0
.end method

.method public f()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->hwNonPersonalizedAd:Ljava/lang/Integer;

    return-object v0
.end method

.method public g()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->thirdNonPersonalizedAd:Ljava/lang/Integer;

    return-object v0
.end method

.method public h()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->appLang:Ljava/lang/String;

    return-object v0
.end method

.method public i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->appCountry:Ljava/lang/String;

    return-object v0
.end method

.method public j()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->adContentClassification:Ljava/lang/String;

    if-nez v0, :cond_6

    const-string v0, ""

    :cond_6
    return-object v0
.end method

.method public k()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->searchTerm:Ljava/lang/String;

    return-object v0
.end method

.method public l()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->extras:Ljava/util/Map;

    return-object v0
.end method

.method public m()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImpEXs;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->impEXs:Ljava/util/Map;

    return-object v0
.end method

.method public n()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->consent:Ljava/lang/String;

    return-object v0
.end method

.method public o()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->app:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    return-object v0
.end method

.method public p()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->requestLocation:Ljava/lang/Boolean;

    return-object v0
.end method

.method public q()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SearchInfo;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->searchInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SearchInfo;

    return-object v0
.end method

.method public r()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->supportFa:Ljava/lang/Boolean;

    return-object v0
.end method

.method public s()Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->tagForChildProtection:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->a(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->tagForUnderAgeOfPromise:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->b(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->adContentClassification:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->appLang:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->appCountry:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->nonPersonalizedAd:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->c(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->hwNonPersonalizedAd:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->d(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->thirdNonPersonalizedAd:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->e(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->searchTerm:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->d(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->extras:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->a(Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->consent:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->acString:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->f(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->hwACString:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->g(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->app:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->searchInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SearchInfo;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SearchInfo;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->supportFa:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->a(Ljava/lang/Boolean;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    move-result-object v0

    return-object v0
.end method

.method public t()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->adContentClassification:Ljava/lang/String;

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.beans.parameter.RequestOptions.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.beans.parameter.RequestOptions$1)
.class synthetic Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.openalliance.ad.ppskit.beans.parameter.RequestOptions.Builder (com.huawei.openalliance.ad.ppskit.beans.parameter.RequestOptions$Builder)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private acString:Ljava/lang/String;

.field private adContentClassification:Ljava/lang/String;

.field private app:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

.field private appCountry:Ljava/lang/String;

.field private appLang:Ljava/lang/String;

.field private consent:Ljava/lang/String;

.field private extras:Ljava/util/Map;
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

.field private nonPersonalizedAd:Ljava/lang/Integer;

.field private searchInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SearchInfo;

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

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->nonPersonalizedAd:Ljava/lang/Integer;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->hwNonPersonalizedAd:Ljava/lang/Integer;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->thirdNonPersonalizedAd:Ljava/lang/Integer;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->tagForChildProtection:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->tagForUnderAgeOfPromise:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->adContentClassification:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->nonPersonalizedAd:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->hwNonPersonalizedAd:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->thirdNonPersonalizedAd:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->appLang:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->appCountry:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->searchTerm:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic j(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->extras:Ljava/util/Map;

    return-object p0
.end method

.method public static synthetic k(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->consent:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic l(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->app:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    return-object p0
.end method

.method public static synthetic m(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SearchInfo;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->searchInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SearchInfo;

    return-object p0
.end method

.method public static synthetic n(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->acString:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic o(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->hwACString:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic p(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;)Ljava/lang/Boolean;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->supportFa:Ljava/lang/Boolean;

    return-object p0
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;
    .registers 3

    if-nez p1, :cond_c

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->u()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Invalid appInfo"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_c
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->app:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    return-object p0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SearchInfo;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;
    .registers 3

    if-nez p1, :cond_c

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->u()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Invalid searchInfo"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_c
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->searchInfo:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SearchInfo;

    return-object p0
.end method

.method public a(Ljava/lang/Boolean;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->supportFa:Ljava/lang/Boolean;

    return-object p0
.end method

.method public a(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;
    .registers 5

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

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->u()Ljava/lang/String;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "Invalid value for setTagForChildProtection: %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0

    :cond_25
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->tagForChildProtection:Ljava/lang/Integer;

    return-object p0
.end method

.method public a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;
    .registers 5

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

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->u()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "Invalid value for setAdContentClassification: %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0

    :cond_3b
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->adContentClassification:Ljava/lang/String;

    return-object p0

    :cond_3e
    :goto_3e
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->adContentClassification:Ljava/lang/String;

    return-object p0
.end method

.method public a(Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->extras:Ljava/util/Map;

    return-object p0
.end method

.method public a()Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$1;)V

    return-object v0
.end method

.method public b(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;
    .registers 5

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

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->u()Ljava/lang/String;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "Invalid value for setTagForUnderAgeOfPromise: %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0

    :cond_25
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->tagForUnderAgeOfPromise:Ljava/lang/Integer;

    return-object p0
.end method

.method public b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;
    .registers 3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->u()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Invalid value passed to setAppLang"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_10
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->appLang:Ljava/lang/String;

    return-object p0
.end method

.method public c(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;
    .registers 5

    if-eqz p1, :cond_25

    const/4 v0, 0x1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v0, v1, :cond_25

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_25

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->u()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid value passed to setNonPersonalizedAd: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_25
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->nonPersonalizedAd:Ljava/lang/Integer;

    return-object p0
.end method

.method public c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;
    .registers 3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->u()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Invalid value passed to setAppCountry"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_10
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->appCountry:Ljava/lang/String;

    return-object p0
.end method

.method public d(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;
    .registers 5

    if-eqz p1, :cond_25

    const/4 v0, 0x1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v0, v1, :cond_25

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_25

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->u()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid value passed to setHwNonPersonalizedAd: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_25
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->hwNonPersonalizedAd:Ljava/lang/Integer;

    return-object p0
.end method

.method public d(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;
    .registers 3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->u()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Invalid value passed to searchTerm"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_10
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->searchTerm:Ljava/lang/String;

    return-object p0
.end method

.method public e(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;
    .registers 5

    if-eqz p1, :cond_25

    const/4 v0, 0x1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v0, v1, :cond_25

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_25

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->u()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid value passed to setThirdNonPersonalizedAd: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_25
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->thirdNonPersonalizedAd:Ljava/lang/Integer;

    return-object p0
.end method

.method public e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->consent:Ljava/lang/String;

    return-object p0
.end method

.method public f(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->acString:Ljava/lang/String;

    return-object p0
.end method

.method public g(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->hwACString:Ljava/lang/String;

    return-object p0
.end method
