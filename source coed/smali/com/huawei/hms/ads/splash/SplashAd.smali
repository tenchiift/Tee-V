###### Class com.huawei.hms.ads.splash.SplashAd (com.huawei.hms.ads.splash.SplashAd)
.class public Lcom/huawei/hms/ads/splash/SplashAd;
.super Ljava/lang/Object;


# static fields
.field private static Z:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static Code(Landroid/content/Context;I)I
    .registers 4

    const/4 v0, 0x0

    if-eqz p1, :cond_17

    const/4 v1, 0x1

    if-eq p1, v1, :cond_16

    if-eqz p0, :cond_16

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    const/4 p1, 0x2

    if-ne p0, p1, :cond_16

    return v0

    :cond_16
    return v1

    :cond_17
    return v0
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;ILcom/huawei/hms/ads/AdParam;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)V
    .registers 7

    if-eqz p3, :cond_6f

    if-nez p4, :cond_5

    goto :goto_6f

    :cond_5
    sget v0, Lcom/huawei/hms/ads/splash/SplashAd;->Z:I

    invoke-virtual {p4, v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->V(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->Z(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->I(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->B(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Z(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v0

    invoke-virtual {p3}, Lcom/huawei/hms/ads/AdParam;->V()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/hms/ads/cj;->Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v0

    invoke-virtual {p3}, Lcom/huawei/hms/ads/AdParam;->getGender()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->S(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v0

    invoke-virtual {p3}, Lcom/huawei/hms/ads/AdParam;->getTargetingContentUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->V(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v0

    invoke-virtual {p3}, Lcom/huawei/hms/ads/AdParam;->getKeywords()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Ljava/util/Set;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v0

    invoke-virtual {p3}, Lcom/huawei/hms/ads/AdParam;->I()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->I(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v0

    invoke-virtual {p3}, Lcom/huawei/hms/ads/AdParam;->C()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->C(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    invoke-virtual {p3}, Lcom/huawei/hms/ads/AdParam;->Code()Landroid/location/Location;

    move-result-object v0

    if-eqz v0, :cond_5b

    invoke-virtual {p3}, Lcom/huawei/hms/ads/AdParam;->Code()Landroid/location/Location;

    move-result-object p3

    invoke-virtual {p4, p3}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Landroid/location/Location;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    :cond_5b
    new-instance p3, Ljava/util/ArrayList;

    const/4 v0, 0x1

    invoke-direct {p3, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {p0, p2}, Lcom/huawei/hms/ads/splash/SplashAd;->Code(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {p4, p3}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Ljava/util/List;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    :cond_6f
    :goto_6f
    return-void
.end method

.method public static dismissExSplashSlogan(Landroid/content/Context;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/splash/SplashAd$1;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/splash/SplashAd$1;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static isExSplashEnable(Landroid/content/Context;)Z
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->L(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static preloadAd(Landroid/content/Context;Ljava/lang/String;ILcom/huawei/hms/ads/AdParam;)V
    .registers 6
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    if-eqz p0, :cond_28

    if-nez p1, :cond_5

    goto :goto_28

    :cond_5
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/m;->I(Landroid/content/Context;)I

    move-result v0

    sput v0, Lcom/huawei/hms/ads/splash/SplashAd;->Z:I

    invoke-static {p0}, Lcom/huawei/openalliance/ad/inter/g;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/h;

    move-result-object v0

    instance-of v1, v0, Lcom/huawei/openalliance/ad/inter/g;

    if-eqz v1, :cond_28

    new-instance v1, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;-><init>()V

    invoke-static {p0, p1, p2, p3, v1}, Lcom/huawei/hms/ads/splash/SplashAd;->Code(Landroid/content/Context;Ljava/lang/String;ILcom/huawei/hms/ads/AdParam;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;)V

    move-object p0, v0

    check-cast p0, Lcom/huawei/openalliance/ad/inter/g;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->S()Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/inter/g;->I(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;)V

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/h;->Code()V

    :cond_28
    :goto_28
    return-void
.end method

.method public static setDefaultSplashMode(Landroid/content/Context;I)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-static {p0}, Lcom/huawei/openalliance/ad/inter/g;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/h;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/huawei/openalliance/ad/inter/h;->C(I)V

    return-void
.end method

.method public static setSloganShowTimeWhenNoAd(Landroid/content/Context;I)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/splash/SplashAd$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/splash/SplashAd$2;-><init>(Landroid/content/Context;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public dismissExSplash(Landroid/content/Context;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/splash/SplashAd$3;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/splash/SplashAd$3;-><init>(Lcom/huawei/hms/ads/splash/SplashAd;Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setExSplashShowTime(Landroid/content/Context;I)V
    .registers 4
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/splash/SplashAd$4;

    invoke-direct {v0, p0, p1, p2}, Lcom/huawei/hms/ads/splash/SplashAd$4;-><init>(Lcom/huawei/hms/ads/splash/SplashAd;Landroid/content/Context;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.splash.SplashAd.AnonymousClass1 (com.huawei.hms.ads.splash.SplashAd$1)
.class final Lcom/huawei/hms/ads/splash/SplashAd$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/splash/SplashAd$1;->Code:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/splash/SplashAd$1;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v0

    const-string v1, "dismissExSplashSlogan"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2, v2}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

###### Class com.huawei.hms.ads.splash.SplashAd.AnonymousClass2 (com.huawei.hms.ads.splash.SplashAd$2)
.class final Lcom/huawei/hms/ads/splash/SplashAd$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;

.field final synthetic V:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/splash/SplashAd$2;->Code:Landroid/content/Context;

    iput p2, p0, Lcom/huawei/hms/ads/splash/SplashAd$2;->V:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/splash/SplashAd$2;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v0

    iget v1, p0, Lcom/huawei/hms/ads/splash/SplashAd$2;->V:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "setSloganTimeNoAd"

    invoke-virtual {v0, v3, v1, v2, v2}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

###### Class com.huawei.hms.ads.splash.SplashAd.AnonymousClass3 (com.huawei.hms.ads.splash.SplashAd$3)
.class Lcom/huawei/hms/ads/splash/SplashAd$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;

.field final synthetic V:Lcom/huawei/hms/ads/splash/SplashAd;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/splash/SplashAd;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/splash/SplashAd$3;->V:Lcom/huawei/hms/ads/splash/SplashAd;

    iput-object p2, p0, Lcom/huawei/hms/ads/splash/SplashAd$3;->Code:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/splash/SplashAd$3;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v0

    const-string v1, "dismissExSplash"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2, v2}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

###### Class com.huawei.hms.ads.splash.SplashAd.AnonymousClass4 (com.huawei.hms.ads.splash.SplashAd$4)
.class Lcom/huawei/hms/ads/splash/SplashAd$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;

.field final synthetic I:Lcom/huawei/hms/ads/splash/SplashAd;

.field final synthetic V:I


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/splash/SplashAd;Landroid/content/Context;I)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/splash/SplashAd$4;->I:Lcom/huawei/hms/ads/splash/SplashAd;

    iput-object p2, p0, Lcom/huawei/hms/ads/splash/SplashAd$4;->Code:Landroid/content/Context;

    iput p3, p0, Lcom/huawei/hms/ads/splash/SplashAd$4;->V:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/splash/SplashAd$4;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v0

    iget v1, p0, Lcom/huawei/hms/ads/splash/SplashAd$4;->V:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "setSplashTime"

    invoke-virtual {v0, v3, v1, v2, v2}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method
