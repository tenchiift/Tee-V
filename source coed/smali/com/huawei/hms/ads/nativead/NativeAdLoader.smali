###### Class com.huawei.hms.ads.nativead.NativeAdLoader (com.huawei.hms.ads.nativead.NativeAdLoader)
.class public Lcom/huawei/hms/ads/nativead/NativeAdLoader;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/nativead/NativeAdLoader$Builder;
    }
.end annotation


# instance fields
.field private Code:Lcom/huawei/hms/ads/p;


# direct methods
.method private constructor <init>(Lcom/huawei/hms/ads/nativead/NativeAdLoader$Builder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/huawei/hms/ads/nativead/NativeAdLoader$Builder;->Code(Lcom/huawei/hms/ads/nativead/NativeAdLoader$Builder;)Lcom/huawei/hms/ads/p;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdLoader;->Code:Lcom/huawei/hms/ads/p;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/hms/ads/nativead/NativeAdLoader$Builder;Lcom/huawei/hms/ads/nativead/NativeAdLoader$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/nativead/NativeAdLoader;-><init>(Lcom/huawei/hms/ads/nativead/NativeAdLoader$Builder;)V

    return-void
.end method


# virtual methods
.method public isLoading()Z
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdLoader;->Code:Lcom/huawei/hms/ads/p;

    invoke-interface {v0}, Lcom/huawei/hms/ads/p;->Code()Z

    move-result v0

    return v0
.end method

.method public loadAd(Lcom/huawei/hms/ads/AdParam;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdLoader;->Code:Lcom/huawei/hms/ads/p;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/p;->Code(Lcom/huawei/hms/ads/AdParam;)V

    return-void
.end method

.method public loadAds(Lcom/huawei/hms/ads/AdParam;I)V
    .registers 4
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdLoader;->Code:Lcom/huawei/hms/ads/p;

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/p;->Code(Lcom/huawei/hms/ads/AdParam;I)V

    return-void
.end method

###### Class com.huawei.hms.ads.nativead.NativeAdLoader.AnonymousClass1 (com.huawei.hms.ads.nativead.NativeAdLoader$1)
.class synthetic Lcom/huawei/hms/ads/nativead/NativeAdLoader$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.hms.ads.nativead.NativeAdLoader.Builder (com.huawei.hms.ads.nativead.NativeAdLoader$Builder)
.class public Lcom/huawei/hms/ads/nativead/NativeAdLoader$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/nativead/NativeAdLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private Code:Lcom/huawei/hms/ads/p;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/huawei/hms/ads/i;

    invoke-direct {v0, p1, p2}, Lcom/huawei/hms/ads/i;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdLoader$Builder;->Code:Lcom/huawei/hms/ads/p;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/nativead/NativeAdLoader$Builder;)Lcom/huawei/hms/ads/p;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/nativead/NativeAdLoader$Builder;->Code:Lcom/huawei/hms/ads/p;

    return-object p0
.end method


# virtual methods
.method public build()Lcom/huawei/hms/ads/nativead/NativeAdLoader;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/nativead/NativeAdLoader;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/hms/ads/nativead/NativeAdLoader;-><init>(Lcom/huawei/hms/ads/nativead/NativeAdLoader$Builder;Lcom/huawei/hms/ads/nativead/NativeAdLoader$1;)V

    return-object v0
.end method

.method public setAdListener(Lcom/huawei/hms/ads/AdListener;)Lcom/huawei/hms/ads/nativead/NativeAdLoader$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdLoader$Builder;->Code:Lcom/huawei/hms/ads/p;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/p;->Code(Lcom/huawei/hms/ads/AdListener;)V

    return-object p0
.end method

.method public setAdsReturnedFromThread(Z)Lcom/huawei/hms/ads/nativead/NativeAdLoader$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdLoader$Builder;->Code:Lcom/huawei/hms/ads/p;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/p;->Code(Z)V

    return-object p0
.end method

.method public setNativeAdLoadedListener(Lcom/huawei/hms/ads/nativead/NativeAd$NativeAdLoadedListener;)Lcom/huawei/hms/ads/nativead/NativeAdLoader$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdLoader$Builder;->Code:Lcom/huawei/hms/ads/p;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/p;->Code(Lcom/huawei/hms/ads/nativead/NativeAd$NativeAdLoadedListener;)V

    return-object p0
.end method

.method public setNativeAdOptions(Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;)Lcom/huawei/hms/ads/nativead/NativeAdLoader$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdLoader$Builder;->Code:Lcom/huawei/hms/ads/p;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/p;->Code(Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;)V

    return-object p0
.end method
