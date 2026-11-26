###### Class com.huawei.openalliance.ad.inter.g (com.huawei.openalliance.ad.inter.g)
.class public final Lcom/huawei/openalliance/ad/inter/g;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/h;


# static fields
.field private static final I:[B

.field private static V:Lcom/huawei/openalliance/ad/inter/g;


# instance fields
.field private B:Lcom/huawei/hms/ads/ec;

.field private C:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

.field private F:Lcom/huawei/openalliance/ad/inter/listeners/f;

.field private S:Ljava/lang/Integer;

.field private Z:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/inter/g;->I:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/g;->S:Ljava/lang/Integer;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/inter/g;->Z:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/g;->B:Lcom/huawei/hms/ads/ec;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/g;->Z:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/hms/ads/cl;->V(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_5c

    new-instance p1, Landroid/content/IntentFilter;

    const-string v1, "com.huawei.hms.EXSPLASH_START_LINKED"

    invoke-direct {p1, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/g;->Z:Landroid/content/Context;

    const-string v3, "com.huawei.permission.app.DOWNLOAD"

    invoke-virtual {v2, v0, p1, v3, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    move-result-object v2

    if-eqz v2, :cond_47

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_47

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_47

    new-instance v1, Lcom/huawei/openalliance/ad/inter/c;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/inter/g;->Z:Landroid/content/Context;

    invoke-direct {v1, v4}, Lcom/huawei/openalliance/ad/inter/c;-><init>(Landroid/content/Context;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/inter/g;->Z:Landroid/content/Context;

    invoke-virtual {v1, v4, v2}, Lcom/huawei/openalliance/ad/inter/c;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    :cond_47
    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/g;->Z:Landroid/content/Context;

    new-instance v2, Lcom/huawei/openalliance/ad/inter/c;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/inter/g;->Z:Landroid/content/Context;

    invoke-direct {v2, v4}, Lcom/huawei/openalliance/ad/inter/c;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2, p1, v3, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/g;->Z:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/d;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/d;->V()V

    :cond_5c
    return-void
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/h;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/inter/g;->I(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/h;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/inter/g;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/g;->Z:Landroid/content/Context;

    return-object p0
.end method

.method private static I(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/h;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/inter/g;->I:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/inter/g;->V:Lcom/huawei/openalliance/ad/inter/g;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/inter/g;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/inter/g;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/inter/g;->V:Lcom/huawei/openalliance/ad/inter/g;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/inter/g;->V:Lcom/huawei/openalliance/ad/inter/g;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/inter/g;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/g;->S:Ljava/lang/Integer;

    return-object p0
.end method


# virtual methods
.method public C()Lcom/huawei/openalliance/ad/inter/listeners/f;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/g;->F:Lcom/huawei/openalliance/ad/inter/listeners/f;

    return-object v0
.end method

.method public C(I)V
    .registers 3

    const/4 v0, 0x1

    if-eq v0, p1, :cond_7

    const/4 v0, 0x2

    if-eq v0, p1, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/g;->Z:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/ec;->S(I)V

    return-void
.end method

.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/g;->C:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/inter/g;->Z(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;)V

    return-void
.end method

.method public I()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/g;->S:Ljava/lang/Integer;

    return-object v0
.end method

.method public I(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;)V
    .registers 2

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->g()Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/g;->C:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    :cond_8
    return-void
.end method

.method public Z(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;)V
    .registers 4

    const-string v0, "preloadAd request"

    const-string v1, "HiAdSplash"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1f

    const-string v0, "request preload splash ad"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/inter/g$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/inter/g$2;-><init>(Lcom/huawei/openalliance/ad/inter/g;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->V(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/g;->Z:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->B()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/utils/af;->Code(Landroid/content/Context;Lcom/huawei/hms/ads/RequestOptions;)V

    :cond_1f
    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.g.AnonymousClass2 (com.huawei.openalliance.ad.inter.g$2)
.class Lcom/huawei/openalliance/ad/inter/g$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

.field final synthetic V:Lcom/huawei/openalliance/ad/inter/g;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/g;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/g$2;->V:Lcom/huawei/openalliance/ad/inter/g;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/inter/g$2;->Code:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/g$2;->Code:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Code(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/g$2;->Code:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/g$2;->V:Lcom/huawei/openalliance/ad/inter/g;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/g;->V(Lcom/huawei/openalliance/ad/inter/g;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->I(Ljava/lang/Integer;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/g$2;->Code:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->B()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/hms/ads/cj;->Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Code(Lcom/huawei/hms/ads/RequestOptions;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/g$2;->V:Lcom/huawei/openalliance/ad/inter/g;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/g;->I(Lcom/huawei/openalliance/ad/inter/g;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/cw;->V()Z

    move-result v0

    if-eqz v0, :cond_3d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/g$2;->Code:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/g$2;->V:Lcom/huawei/openalliance/ad/inter/g;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/g;->I(Lcom/huawei/openalliance/ad/inter/g;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/a;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->I(Ljava/lang/String;)V

    :cond_3d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/g$2;->Code:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/g$2;->V:Lcom/huawei/openalliance/ad/inter/g;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/g;->I(Lcom/huawei/openalliance/ad/inter/g;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/d;->d(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->a(Ljava/lang/Integer;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/g$2;->Code:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-static {}, Lcom/huawei/hms/ads/g;->Code()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Z(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/g$2;->Code:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/g$2;->V:Lcom/huawei/openalliance/ad/inter/g;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/g;->I(Lcom/huawei/openalliance/ad/inter/g;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v1

    const-string v2, "reqPreSplashAd"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, v3}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method
