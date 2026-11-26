###### Class com.huawei.hms.ads.instreamad.InstreamAdLoader (com.huawei.hms.ads.instreamad.InstreamAdLoader)
.class public Lcom/huawei/hms/ads/instreamad/InstreamAdLoader;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$Builder;
    }
.end annotation


# instance fields
.field private Code:Lcom/huawei/hms/ads/y;


# direct methods
.method private constructor <init>(Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$Builder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$Builder;->Code(Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$Builder;)Lcom/huawei/hms/ads/y;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/instreamad/InstreamAdLoader;->Code:Lcom/huawei/hms/ads/y;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$Builder;Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/instreamad/InstreamAdLoader;-><init>(Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$Builder;)V

    return-void
.end method


# virtual methods
.method public isLoading()Z
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamAdLoader;->Code:Lcom/huawei/hms/ads/y;

    invoke-interface {v0}, Lcom/huawei/hms/ads/y;->Code()Z

    move-result v0

    return v0
.end method

.method public loadAd(Lcom/huawei/hms/ads/AdParam;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamAdLoader;->Code:Lcom/huawei/hms/ads/y;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/y;->Code(Lcom/huawei/hms/ads/AdParam;)V

    return-void
.end method

###### Class com.huawei.hms.ads.instreamad.InstreamAdLoader.AnonymousClass1 (com.huawei.hms.ads.instreamad.InstreamAdLoader$1)
.class synthetic Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.hms.ads.instreamad.InstreamAdLoader.Builder (com.huawei.hms.ads.instreamad.InstreamAdLoader$Builder)
.class public Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/instreamad/InstreamAdLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private Code:Lcom/huawei/hms/ads/y;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/huawei/hms/ads/z;

    invoke-direct {v0, p1, p2}, Lcom/huawei/hms/ads/z;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$Builder;->Code:Lcom/huawei/hms/ads/y;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$Builder;)Lcom/huawei/hms/ads/y;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$Builder;->Code:Lcom/huawei/hms/ads/y;

    return-object p0
.end method


# virtual methods
.method public build()Lcom/huawei/hms/ads/instreamad/InstreamAdLoader;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/instreamad/InstreamAdLoader;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/hms/ads/instreamad/InstreamAdLoader;-><init>(Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$Builder;Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$1;)V

    return-object v0
.end method

.method public setInstreamAdLoadListener(Lcom/huawei/hms/ads/instreamad/InstreamAdLoadListener;)Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$Builder;->Code:Lcom/huawei/hms/ads/y;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/y;->Code(Lcom/huawei/hms/ads/instreamad/InstreamAdLoadListener;)V

    return-object p0
.end method

.method public setMaxCount(I)Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$Builder;->Code:Lcom/huawei/hms/ads/y;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/y;->V(I)V

    return-object p0
.end method

.method public setTotalDuration(I)Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamAdLoader$Builder;->Code:Lcom/huawei/hms/ads/y;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/y;->Code(I)V

    return-object p0
.end method
