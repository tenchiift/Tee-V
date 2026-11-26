###### Class com.huawei.hms.ads.ip (com.huawei.hms.ads.ip)
.class public Lcom/huawei/hms/ads/ip;
.super Lcom/huawei/hms/ads/fz;

# interfaces
.implements Lcom/huawei/hms/ads/jb;


# instance fields
.field private B:Landroid/content/Context;

.field private C:Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;

.field private I:Lcom/huawei/hms/ads/ec;

.field private Z:Lcom/huawei/openalliance/ad/inter/listeners/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/hms/ads/ka;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/fz;-><init>()V

    invoke-virtual {p0, p2}, Lcom/huawei/hms/ads/fz;->Code(Lcom/huawei/hms/ads/gb;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/hms/ads/ip;->B:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/ip;->I:Lcom/huawei/hms/ads/ec;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/ip;)Lcom/huawei/hms/ads/ec;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/ip;->I:Lcom/huawei/hms/ads/ec;

    return-object p0
.end method

.method private F()V
    .registers 3

    const-string v0, "SplashPresenter"

    const-string v1, "notifyNotSupport"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ip;->Z:Lcom/huawei/openalliance/ad/inter/listeners/b;

    const/16 v1, 0x3e9

    if-eqz v0, :cond_10

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/inter/listeners/b;->Code(I)V

    :cond_10
    iget-object v0, p0, Lcom/huawei/hms/ads/ip;->C:Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;

    if-eqz v0, :cond_1b

    invoke-static {v1}, Lcom/huawei/hms/ads/ci;->Code(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;->onAdFailedToLoad(I)V

    :cond_1b
    return-void
.end method


# virtual methods
.method public C()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/ip;->B:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/d;->L(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public Code()V
    .registers 3

    new-instance v0, Lcom/huawei/hms/ads/ip$1;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/ip$1;-><init>(Lcom/huawei/hms/ads/ip;)V

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/az;->Code(Ljava/util/concurrent/Callable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/ka;

    invoke-interface {v1, v0}, Lcom/huawei/hms/ads/ka;->Code(I)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ip;->C:Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/listeners/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ip;->Z:Lcom/huawei/openalliance/ad/inter/listeners/b;

    return-void
.end method

.method public Code(Ljava/lang/String;I)V
    .registers 5

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "slotid"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "adType"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/huawei/hms/ads/ip;->B:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object p1

    const-string p2, "rptSplashDismissForExSplash"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, v1, v1}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    :try_end_1f
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_1f} :catch_20

    return-void

    :catch_20
    const-string p1, "onSplashDismissForExsplash JSONException"

    const-string p2, "SplashPresenter"

    invoke-static {p2, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public S()V
    .registers 3

    const-string v0, "SplashPresenter"

    const-string v1, "notifyAdDismissed"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ip;->Z:Lcom/huawei/openalliance/ad/inter/listeners/b;

    if-eqz v0, :cond_e

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/listeners/b;->V()V

    :cond_e
    iget-object v0, p0, Lcom/huawei/hms/ads/ip;->C:Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;->onAdDismissed()V

    :cond_15
    iget-object v0, p0, Lcom/huawei/hms/ads/ip;->B:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ba;->V(Landroid/content/Context;)V

    return-void
.end method

.method public V()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/ip;->B:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_10

    invoke-direct {p0}, Lcom/huawei/hms/ads/ip;->F()V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ip;->S()V

    const/4 v0, 0x0

    return v0

    :cond_10
    const/4 v0, 0x1

    return v0
.end method

###### Class com.huawei.hms.ads.ip.AnonymousClass1 (com.huawei.hms.ads.ip$1)
.class Lcom/huawei/hms/ads/ip$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/ip;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ip;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ip$1;->Code:Lcom/huawei/hms/ads/ip;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/ip$1;->Code:Lcom/huawei/hms/ads/ip;

    invoke-static {v0}, Lcom/huawei/hms/ads/ip;->Code(Lcom/huawei/hms/ads/ip;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->I()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ip$1;->Code()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
