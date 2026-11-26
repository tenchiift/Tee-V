###### Class com.huawei.openalliance.ad.ppskit.mu (com.huawei.openalliance.ad.ppskit.mu)
.class public Lcom/huawei/openalliance/ad/ppskit/mu;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "MediaCacheFactory"

.field private static b:Landroid/content/Context;

.field private static c:Z

.field private static d:Lcom/huawei/openalliance/ad/ppskit/nd;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lcom/huawei/openalliance/ad/ppskit/nd;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mu;->d:Lcom/huawei/openalliance/ad/ppskit/nd;

    return-object v0
.end method

.method public static a(Landroid/content/Context;)V
    .registers 3

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/mu;->c:Z

    const-string v1, "MediaCacheFactory"

    if-eqz v0, :cond_c

    const-string p0, "SdkFactory already initialized."

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    const-string v0, "init"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/mu;->c:Z

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/mu;->b:Landroid/content/Context;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/mu;->b(Landroid/content/Context;)V

    return-void
.end method

.method private static b(Landroid/content/Context;)V
    .registers 6

    const-string v0, "MediaCacheFactory"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_2e

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_2e

    invoke-static {}, Lcom/huawei/hms/network/ShareNetworkKit;->isInit()Z

    move-result p0

    if-eqz p0, :cond_2e

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/mu;->b:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-static {p0, v2}, Lcom/huawei/hms/network/NetworkKit;->init(Landroid/content/Context;Lcom/huawei/hms/network/NetworkKit$Callback;)Ljava/util/concurrent/Future;

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/mw;

    const/16 v2, 0x1388

    const/16 v3, 0x7530

    const/16 v4, 0x8

    invoke-direct {p0, v4, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/mw;-><init>(III)V

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/mu;->d:Lcom/huawei/openalliance/ad/ppskit/nd;

    const-string p0, "initNetowrkKit end."

    :goto_2a
    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2e
    sput-boolean v1, Lcom/huawei/openalliance/ad/ppskit/mu;->c:Z

    const-string p0, "not init Networkkit in oobe"
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_33

    goto :goto_2a

    :catchall_33
    sput-boolean v1, Lcom/huawei/openalliance/ad/ppskit/mu;->c:Z

    const-string p0, "init networkKit failed."

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
