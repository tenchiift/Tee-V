###### Class com.huawei.hms.ads.templatead.TemplateAdLoader (com.huawei.hms.ads.templatead.TemplateAdLoader)
.class public Lcom/huawei/hms/ads/templatead/TemplateAdLoader;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/templatead/TemplateAdLoader$Builder;
    }
.end annotation


# instance fields
.field private Code:Lcom/huawei/hms/ads/p;


# direct methods
.method private constructor <init>(Lcom/huawei/hms/ads/templatead/TemplateAdLoader$Builder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/huawei/hms/ads/templatead/TemplateAdLoader$Builder;->Code(Lcom/huawei/hms/ads/templatead/TemplateAdLoader$Builder;)Lcom/huawei/hms/ads/p;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/templatead/TemplateAdLoader;->Code:Lcom/huawei/hms/ads/p;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/hms/ads/templatead/TemplateAdLoader$Builder;Lcom/huawei/hms/ads/templatead/TemplateAdLoader$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/templatead/TemplateAdLoader;-><init>(Lcom/huawei/hms/ads/templatead/TemplateAdLoader$Builder;)V

    return-void
.end method


# virtual methods
.method public loadNativeAd(Lcom/huawei/hms/ads/AdParam;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/templatead/TemplateAdLoader;->Code:Lcom/huawei/hms/ads/p;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/p;->Code(Lcom/huawei/hms/ads/AdParam;)V

    return-void
.end method

###### Class com.huawei.hms.ads.templatead.TemplateAdLoader.AnonymousClass1 (com.huawei.hms.ads.templatead.TemplateAdLoader$1)
.class synthetic Lcom/huawei/hms/ads/templatead/TemplateAdLoader$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.hms.ads.templatead.TemplateAdLoader.Builder (com.huawei.hms.ads.templatead.TemplateAdLoader$Builder)
.class public Lcom/huawei/hms/ads/templatead/TemplateAdLoader$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/templatead/TemplateAdLoader;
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

    iput-object v0, p0, Lcom/huawei/hms/ads/templatead/TemplateAdLoader$Builder;->Code:Lcom/huawei/hms/ads/p;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/templatead/TemplateAdLoader$Builder;)Lcom/huawei/hms/ads/p;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/templatead/TemplateAdLoader$Builder;->Code:Lcom/huawei/hms/ads/p;

    return-object p0
.end method


# virtual methods
.method public build()Lcom/huawei/hms/ads/templatead/TemplateAdLoader;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/templatead/TemplateAdLoader;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/hms/ads/templatead/TemplateAdLoader;-><init>(Lcom/huawei/hms/ads/templatead/TemplateAdLoader$Builder;Lcom/huawei/hms/ads/templatead/TemplateAdLoader$1;)V

    return-object v0
.end method

.method public setAdListener(Lcom/huawei/hms/ads/AdListener;)Lcom/huawei/hms/ads/templatead/TemplateAdLoader$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/templatead/TemplateAdLoader$Builder;->Code:Lcom/huawei/hms/ads/p;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/p;->Code(Lcom/huawei/hms/ads/AdListener;)V

    return-object p0
.end method

.method public setAdsReturnedFromThread(Z)Lcom/huawei/hms/ads/templatead/TemplateAdLoader$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/templatead/TemplateAdLoader$Builder;->Code:Lcom/huawei/hms/ads/p;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/p;->Code(Z)V

    return-object p0
.end method

.method public setNativeAdOptions(Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;)Lcom/huawei/hms/ads/templatead/TemplateAdLoader$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/templatead/TemplateAdLoader$Builder;->Code:Lcom/huawei/hms/ads/p;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/p;->Code(Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;)V

    return-object p0
.end method

.method public setTemplateAdListener(Lcom/huawei/hms/ads/templatead/TemplateAdListener;)Lcom/huawei/hms/ads/templatead/TemplateAdLoader$Builder;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    return-object p0
.end method
