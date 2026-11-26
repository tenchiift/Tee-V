###### Class com.huawei.hms.ads.ce (com.huawei.hms.ads.ce)
.class public Lcom/huawei/hms/ads/ce;
.super Lcom/huawei/hms/ads/uiengine/b$b;


# static fields
.field private static final D:[B

.field private static F:Lcom/huawei/hms/ads/ce; = null

.field private static final S:Ljava/lang/String; = "MultiMPlayingManagerPro"


# instance fields
.field private L:Landroid/content/Context;

.field private a:Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

.field private final b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/huawei/hms/ads/cd;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/ce;->D:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/uiengine/b$b;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/ce;->b:Ljava/util/Map;

    iput-object p1, p0, Lcom/huawei/hms/ads/ce;->L:Landroid/content/Context;

    return-void
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ce;
    .registers 1

    invoke-static {p0}, Lcom/huawei/hms/ads/ce;->V(Landroid/content/Context;)Lcom/huawei/hms/ads/ce;

    move-result-object p0

    return-object p0
.end method

.method private I(Lcom/huawei/hms/ads/uiengine/a;)Ljava/lang/Long;
    .registers 4

    if-eqz p1, :cond_21

    :try_start_2
    invoke-interface {p1}, Lcom/huawei/hms/ads/uiengine/a;->Code()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_b

    return-object p1

    :catchall_b
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "MultiMPlayingManagerPro"

    const-string v1, "get id err: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_21
    const/4 p1, 0x0

    return-object p1
.end method

.method private static V(Landroid/content/Context;)Lcom/huawei/hms/ads/ce;
    .registers 3

    sget-object v0, Lcom/huawei/hms/ads/ce;->D:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/ce;->F:Lcom/huawei/hms/ads/ce;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/hms/ads/ce;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/ce;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/hms/ads/ce;->F:Lcom/huawei/hms/ads/ce;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/hms/ads/ce;->F:Lcom/huawei/hms/ads/ce;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method private Z(Lcom/huawei/hms/ads/uiengine/a;)Lcom/huawei/hms/ads/cd;
    .registers 9

    const-string v0, "MultiMPlayingManagerPro"

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_4
    invoke-interface {p1}, Lcom/huawei/hms/ads/uiengine/a;->Code()J

    move-result-wide v3

    iget-object v5, p0, Lcom/huawei/hms/ads/ce;->b:Ljava/util/Map;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_23

    iget-object p1, p0, Lcom/huawei/hms/ads/ce;->b:Ljava/util/Map;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/hms/ads/cd;

    goto :goto_34

    :catchall_21
    move-exception p1

    goto :goto_4b

    :cond_23
    new-instance v5, Lcom/huawei/hms/ads/cd;

    iget-object v6, p0, Lcom/huawei/hms/ads/ce;->L:Landroid/content/Context;

    invoke-direct {v5, v6, p1}, Lcom/huawei/hms/ads/cd;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/uiengine/a;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ce;->b:Ljava/util/Map;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {p1, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, v5

    :goto_34
    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v5

    if-eqz v5, :cond_4a

    const-string v5, "getProxy = %s, proxy = %s"

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v2

    aput-object p1, v4, v1

    invoke-static {v0, v5, v4}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_4a
    .catchall {:try_start_4 .. :try_end_4a} :catchall_21

    :cond_4a
    return-object p1

    :goto_4b
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v2

    const-string p1, "getProxy err: %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public Code(Lcom/huawei/hms/ads/uiengine/a;)V
    .registers 6

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/ce;->I(Lcom/huawei/hms/ads/uiengine/a;)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v2, "MultiMPlayingManagerPro"

    const-string v3, "removeAgent %s"

    invoke-static {v2, v3, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/ce;->a:Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

    if-eqz v1, :cond_1c

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/ce;->Z(Lcom/huawei/hms/ads/uiengine/a;)Lcom/huawei/hms/ads/cd;

    move-result-object p1

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;->Code(Lcom/huawei/openalliance/ad/media/b;)V

    :cond_1c
    if-eqz v0, :cond_23

    iget-object p1, p0, Lcom/huawei/hms/ads/ce;->b:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_23
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ce;->a:Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

    return-void
.end method

.method public Code(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
    .registers 6

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/ce;->I(Lcom/huawei/hms/ads/uiengine/a;)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "MultiMPlayingManagerPro"

    const-string v2, "autoPlay %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ce;->a:Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

    if-eqz v0, :cond_1c

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/ce;->Z(Lcom/huawei/hms/ads/uiengine/a;)Lcom/huawei/hms/ads/cd;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;->Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/media/b;)V

    :cond_1c
    return-void
.end method

.method public I(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
    .registers 6

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/ce;->I(Lcom/huawei/hms/ads/uiengine/a;)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "MultiMPlayingManagerPro"

    const-string v2, "stop %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ce;->a:Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

    if-eqz v0, :cond_1c

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/ce;->Z(Lcom/huawei/hms/ads/uiengine/a;)Lcom/huawei/hms/ads/cd;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;->I(Ljava/lang/String;Lcom/huawei/openalliance/ad/media/b;)V

    :cond_1c
    return-void
.end method

.method public V(Lcom/huawei/hms/ads/uiengine/a;)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/ce;->I(Lcom/huawei/hms/ads/uiengine/a;)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "MultiMPlayingManagerPro"

    const-string v2, "removeListeners %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/ce;->Z(Lcom/huawei/hms/ads/uiengine/a;)Lcom/huawei/hms/ads/cd;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/hms/ads/ce;->a:Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

    if-eqz v0, :cond_1c

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;->V(Lcom/huawei/openalliance/ad/media/b;)V

    :cond_1c
    return-void
.end method

.method public V(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
    .registers 6

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/ce;->I(Lcom/huawei/hms/ads/uiengine/a;)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "MultiMPlayingManagerPro"

    const-string v2, "manualPlay %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ce;->a:Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

    if-eqz v0, :cond_1c

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/ce;->Z(Lcom/huawei/hms/ads/uiengine/a;)Lcom/huawei/hms/ads/cd;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;->V(Ljava/lang/String;Lcom/huawei/openalliance/ad/media/b;)V

    :cond_1c
    return-void
.end method

.method public Z(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
    .registers 6

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/ce;->I(Lcom/huawei/hms/ads/uiengine/a;)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "MultiMPlayingManagerPro"

    const-string v2, "pause %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ce;->a:Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

    if-eqz v0, :cond_1c

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/ce;->Z(Lcom/huawei/hms/ads/uiengine/a;)Lcom/huawei/hms/ads/cd;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;->Z(Ljava/lang/String;Lcom/huawei/openalliance/ad/media/b;)V

    :cond_1c
    return-void
.end method
