###### Class com.huawei.hms.ads.i (com.huawei.hms.ads.i)
.class public Lcom/huawei/hms/ads/i;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/p;
.implements Lcom/huawei/openalliance/ad/inter/listeners/j;


# static fields
.field private static final Z:Ljava/lang/Integer;


# instance fields
.field Code:Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

.field private D:Lcom/huawei/hms/ads/nativead/NativeAd$NativeAdLoadedListener;

.field private F:Ljava/lang/String;

.field private L:Lcom/huawei/hms/ads/AdListener;

.field private S:Landroid/content/Context;

.field V:Lcom/huawei/openalliance/ad/inter/m;

.field private a:Z

.field private b:I

.field private c:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lcom/huawei/hms/ads/i;->Z:Ljava/lang/Integer;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/i;->a:Z

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/i;->S:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/hms/ads/i;->F:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/m;->I(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/huawei/hms/ads/i;->b:I

    return-void
.end method

.method private Code(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/i;->L:Lcom/huawei/hms/ads/AdListener;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/AdListener;->onAdFailed(I)V

    :cond_7
    return-void
.end method

.method private V()Lcom/huawei/openalliance/ad/inter/i;
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    if-nez v0, :cond_14

    new-instance v0, Lcom/huawei/openalliance/ad/inter/m;

    iget-object v1, p0, Lcom/huawei/hms/ads/i;->S:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/hms/ads/i;->F:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/inter/m;-><init>(Landroid/content/Context;[Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    :cond_14
    iget-object v0, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    return-object v0
.end method

.method private V(Lcom/huawei/hms/ads/AdParam;)V
    .registers 4

    if-eqz p1, :cond_6c

    iget-object v0, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    if-eqz v0, :cond_6c

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->V()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/hms/ads/cj;->Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/m;->Code(Lcom/huawei/hms/ads/RequestOptions;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/m;->Code(Z)V

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->Code()Landroid/location/Location;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/inter/m;->Code(Landroid/location/Location;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->getKeywords()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/m;->Code(Ljava/util/Set;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->getGender()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/m;->Code(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->getTargetingContentUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/m;->V(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->I()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/m;->I(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->B()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/m;->Code(Ljava/util/List;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->C()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/m;->Z(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->S()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/m;->Z(Z)V

    iget-object v0, p0, Lcom/huawei/hms/ads/i;->S:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->Z()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->setCountryCode(Ljava/lang/String;)V

    :cond_6c
    return-void
.end method

.method private V(Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;)V
    .registers 7

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    if-eqz p1, :cond_7c

    iget-object v1, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    if-eqz v1, :cond_7c

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/inter/m;->Code(Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;)V

    invoke-virtual {p1}, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->V()Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, -0x1

    if-eqz v1, :cond_35

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v2, :cond_21

    iget-object v1, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/inter/m;->Code(Ljava/lang/Integer;)V

    goto :goto_35

    :cond_21
    iget-object v3, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sget-object v4, Lcom/huawei/hms/ads/i;->Z:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/huawei/openalliance/ad/inter/m;->Code(Ljava/lang/Integer;)V

    :cond_35
    :goto_35
    invoke-virtual {p1}, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->getAdSize()Lcom/huawei/hms/ads/AdSize;

    move-result-object v1

    if-eqz v1, :cond_71

    sget-object v3, Lcom/huawei/hms/ads/AdSize;->AD_SIZE_SMART:Lcom/huawei/hms/ads/AdSize;

    invoke-virtual {v3, v1}, Lcom/huawei/hms/ads/AdSize;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4e

    iget-object v0, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/inter/m;->Code(Ljava/lang/Integer;)V

    goto :goto_53

    :cond_4e
    iget-object v3, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    invoke-virtual {v3, v0}, Lcom/huawei/openalliance/ad/inter/m;->Code(Ljava/lang/Integer;)V

    :goto_53
    iget-object v0, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    iget-object v3, p0, Lcom/huawei/hms/ads/i;->S:Landroid/content/Context;

    invoke-virtual {v1, v3}, Lcom/huawei/hms/ads/AdSize;->getWidthPx(Landroid/content/Context;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/inter/m;->V(Ljava/lang/Integer;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    iget-object v3, p0, Lcom/huawei/hms/ads/i;->S:Landroid/content/Context;

    invoke-virtual {v1, v3}, Lcom/huawei/hms/ads/AdSize;->getHeightPx(Landroid/content/Context;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/m;->I(Ljava/lang/Integer;)V

    :cond_71
    invoke-virtual {p1}, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->getAdType()I

    move-result p1

    if-eq v2, p1, :cond_7c

    iget-object v0, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/m;->I(I)V

    :cond_7c
    return-void
.end method


# virtual methods
.method public Code(IZ)V
    .registers 3

    invoke-static {p1}, Lcom/huawei/hms/ads/ci;->Code(I)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/i;->Code(I)V

    if-eqz p2, :cond_c

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/hms/ads/i;->a:Z

    :cond_c
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/AdListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/i;->L:Lcom/huawei/hms/ads/AdListener;

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/AdParam;)V
    .registers 3

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/huawei/hms/ads/i;->Code(Lcom/huawei/hms/ads/AdParam;I)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/AdParam;I)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/i;->F:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_14

    invoke-direct {p0, v1}, Lcom/huawei/hms/ads/i;->Code(I)V

    const-string p1, "AdLoadMediator"

    const-string p2, " ad uint id is invalid."

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_14
    invoke-static {}, Lcom/huawei/hms/ads/k;->Code()Lcom/huawei/hms/ads/k;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/hms/ads/i;->S:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/huawei/hms/ads/k;->Code(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/huawei/hms/ads/i;->V()Lcom/huawei/openalliance/ad/inter/i;

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/i;->V(Lcom/huawei/hms/ads/AdParam;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/i;->Code:Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/i;->V(Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    if-eqz p1, :cond_45

    iput-boolean v1, p0, Lcom/huawei/hms/ads/i;->a:Z

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/inter/m;->V(I)V

    iget-object p1, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/inter/m;->Code(Lcom/huawei/openalliance/ad/inter/listeners/j;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    iget-boolean p2, p0, Lcom/huawei/hms/ads/i;->c:Z

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/inter/m;->I(Z)V

    iget-object p1, p0, Lcom/huawei/hms/ads/i;->V:Lcom/huawei/openalliance/ad/inter/m;

    iget p2, p0, Lcom/huawei/hms/ads/i;->b:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lcom/huawei/openalliance/ad/inter/m;->Code(IZ)V

    :cond_45
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/nativead/NativeAd$NativeAdLoadedListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/i;->D:Lcom/huawei/hms/ads/nativead/NativeAd$NativeAdLoadedListener;

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/i;->Code:Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

    return-void
.end method

.method public Code(Ljava/util/Map;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/g;",
            ">;>;Z)V"
        }
    .end annotation

    if-eqz p2, :cond_5

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/hms/ads/i;->a:Z

    :cond_5
    if-eqz p1, :cond_54

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p2

    if-lez p2, :cond_54

    iget-object p2, p0, Lcom/huawei/hms/ads/i;->F:Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_53

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_53

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_21
    :goto_21
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/inter/data/g;

    iget-object v0, p0, Lcom/huawei/hms/ads/i;->D:Lcom/huawei/hms/ads/nativead/NativeAd$NativeAdLoadedListener;

    if-eqz v0, :cond_21

    if-eqz p2, :cond_21

    new-instance v0, Lcom/huawei/hms/ads/bw;

    iget-object v1, p0, Lcom/huawei/hms/ads/i;->S:Landroid/content/Context;

    invoke-direct {v0, v1, p2}, Lcom/huawei/hms/ads/bw;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/g;)V

    iget-object p2, p0, Lcom/huawei/hms/ads/i;->Code:Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

    if-eqz p2, :cond_45

    invoke-virtual {p2}, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->Code()Z

    move-result p2

    invoke-virtual {v0, p2}, Lcom/huawei/hms/ads/bw;->Code(Z)V

    :cond_45
    iget-object p2, p0, Lcom/huawei/hms/ads/i;->L:Lcom/huawei/hms/ads/AdListener;

    invoke-virtual {v0, p2}, Lcom/huawei/hms/ads/bw;->Code(Lcom/huawei/hms/ads/AdListener;)V

    iget-object p2, p0, Lcom/huawei/hms/ads/i;->D:Lcom/huawei/hms/ads/nativead/NativeAd$NativeAdLoadedListener;

    nop

    goto :goto_21

    :cond_4e
    iget-object p1, p0, Lcom/huawei/hms/ads/i;->L:Lcom/huawei/hms/ads/AdListener;

    if-eqz p1, :cond_53

    nop

    :cond_53
    return-void

    :cond_54
    const-string p1, "AdLoadMediator"

    const-string p2, " ads map is empty."

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/i;->Code(I)V

    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/i;->c:Z

    return-void
.end method

.method public Code()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/i;->a:Z

    return v0
.end method
