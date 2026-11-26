###### Class com.huawei.hms.ads.AdParam (com.huawei.hms.ads.AdParam)
.class public Lcom/huawei/hms/ads/AdParam;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/AdParam$Builder;,
        Lcom/huawei/hms/ads/AdParam$ErrorCode;
    }
.end annotation


# instance fields
.field private Code:Lcom/huawei/hms/ads/q;


# direct methods
.method private constructor <init>(Lcom/huawei/hms/ads/AdParam$Builder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/huawei/hms/ads/AdParam$Builder;->Code(Lcom/huawei/hms/ads/AdParam$Builder;)Lcom/huawei/hms/ads/q;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/AdParam;->Code:Lcom/huawei/hms/ads/q;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/hms/ads/AdParam$Builder;Lcom/huawei/hms/ads/AdParam$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/AdParam;-><init>(Lcom/huawei/hms/ads/AdParam$Builder;)V

    return-void
.end method


# virtual methods
.method public B()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0}, Lcom/huawei/hms/ads/q;->L()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final C()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0}, Lcom/huawei/hms/ads/q;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final Code()Landroid/location/Location;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0}, Lcom/huawei/hms/ads/q;->B()Landroid/location/Location;

    move-result-object v0

    return-object v0
.end method

.method public I()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0}, Lcom/huawei/hms/ads/q;->V()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public S()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0}, Lcom/huawei/hms/ads/q;->b()Z

    move-result v0

    return v0
.end method

.method public V()Lcom/huawei/hms/ads/RequestOptions;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0}, Lcom/huawei/hms/ads/q;->C()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v0

    return-object v0
.end method

.method public Z()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0}, Lcom/huawei/hms/ads/q;->F()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getGender()I
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0}, Lcom/huawei/hms/ads/q;->I()I

    move-result v0

    return v0
.end method

.method public final getKeywords()Ljava/util/Set;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0}, Lcom/huawei/hms/ads/q;->Z()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getTargetingContentUrl()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0}, Lcom/huawei/hms/ads/q;->Code()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.hms.ads.AdParam.AnonymousClass1 (com.huawei.hms.ads.AdParam$1)
.class synthetic Lcom/huawei/hms/ads/AdParam$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.hms.ads.AdParam.Builder (com.huawei.hms.ads.AdParam$Builder)
.class public final Lcom/huawei/hms/ads/AdParam$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/AdParam;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private Code:Lcom/huawei/hms/ads/q;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/huawei/hms/ads/j;

    invoke-direct {v0}, Lcom/huawei/hms/ads/j;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/AdParam$Builder;)Lcom/huawei/hms/ads/q;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    return-object p0
.end method


# virtual methods
.method public final addKeyword(Ljava/lang/String;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-object p0
.end method

.method public final build()Lcom/huawei/hms/ads/AdParam;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/AdParam;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/hms/ads/AdParam;-><init>(Lcom/huawei/hms/ads/AdParam$Builder;Lcom/huawei/hms/ads/AdParam$1;)V

    return-object v0
.end method

.method public final setAdContentClassification(Ljava/lang/String;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->S(Ljava/lang/String;)V

    return-object p0
.end method

.method public final setAppCountry(Ljava/lang/String;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->C(Ljava/lang/String;)V

    return-object p0
.end method

.method public final setAppInfo(Lcom/huawei/hms/ads/App;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->Code(Lcom/huawei/hms/ads/App;)V

    return-object p0
.end method

.method public final setAppLang(Ljava/lang/String;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->B(Ljava/lang/String;)V

    return-object p0
.end method

.method public final setBelongCountryCode(Ljava/lang/String;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->F(Ljava/lang/String;)V

    return-object p0
.end method

.method public final setConsent(Ljava/lang/String;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->L(Ljava/lang/String;)V

    return-object p0
.end method

.method public final setContentBundle(Ljava/lang/String;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->a(Ljava/lang/String;)V

    return-object p0
.end method

.method public final setDetailedCreativeTypeList(Ljava/util/List;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/huawei/hms/ads/AdParam$Builder;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->Code(Ljava/util/List;)V

    return-object p0
.end method

.method public final setGender(I)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->Code(I)V

    return-object p0
.end method

.method public final setHwNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->I(Ljava/lang/Integer;)V

    return-object p0
.end method

.method public final setLocation(Landroid/location/Location;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->Code(Landroid/location/Location;)V

    return-object p0
.end method

.method public final setNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->V(Ljava/lang/Integer;)V

    return-object p0
.end method

.method public final setRequestLocation(Z)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->V(Z)V

    return-object p0
.end method

.method public final setRequestOrigin(Ljava/lang/String;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->Z(Ljava/lang/String;)V

    return-object p0
.end method

.method public final setSearchInfo(Lcom/huawei/hms/ads/data/SearchInfo;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->Code(Lcom/huawei/hms/ads/data/SearchInfo;)V

    return-object p0
.end method

.method public final setSearchTerm(Ljava/lang/String;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->D(Ljava/lang/String;)V

    return-object p0
.end method

.method public final setSupportFa(Ljava/lang/Integer;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->C(Ljava/lang/Integer;)V

    return-object p0
.end method

.method public final setSupportTemplate(Z)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->I(Z)V

    return-object p0
.end method

.method public final setTagForChildProtection(Ljava/lang/Integer;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->Code(Ljava/lang/Integer;)V

    return-object p0
.end method

.method public final setTagForUnderAgeOfPromise(Ljava/lang/Integer;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->B(Ljava/lang/Integer;)V

    return-object p0
.end method

.method public final setTargetingContentUrl(Ljava/lang/String;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->I(Ljava/lang/String;)V

    return-object p0
.end method

.method public final setThirdNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/AdParam$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AdParam$Builder;->Code:Lcom/huawei/hms/ads/q;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/q;->Z(Ljava/lang/Integer;)V

    return-object p0
.end method

###### Class com.huawei.hms.ads.AdParam.ErrorCode (com.huawei.hms.ads.AdParam$ErrorCode)
.class public interface abstract Lcom/huawei/hms/ads/AdParam$ErrorCode;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/AdParam;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ErrorCode"
.end annotation


# static fields
.field public static final AD_LOADING:I = 0x4

.field public static final BANNER_AD_CANCEL:I = 0x7

.field public static final BANNER_AD_EXPIRE:I = 0x6

.field public static final HMS_NOT_SUPPORT_SET_APP:I = 0x8

.field public static final INNER:I = 0x0

.field public static final INVALID_REQUEST:I = 0x1

.field public static final LOW_API:I = 0x5

.field public static final NETWORK_ERROR:I = 0x2

.field public static final NO_AD:I = 0x3
