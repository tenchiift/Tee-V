###### Class com.huawei.hms.framework.network.grs.f.b (com.huawei.hms.framework.network.grs.f.b)
.class public Lcom/huawei/hms/framework/network/grs/f/b;
.super Ljava/lang/Object;


# static fields
.field private static final b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/hms/framework/network/grs/f/b;",
            ">;"
        }
    .end annotation
.end field

.field private static final c:Ljava/lang/Object;


# instance fields
.field private a:Lcom/huawei/hms/framework/network/grs/f/a;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v0, Lcom/huawei/hms/framework/network/grs/f/b;->b:Ljava/util/Map;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/huawei/hms/framework/network/grs/f/b;->c:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0, p1, p2}, Lcom/huawei/hms/framework/network/grs/f/b;->a(Landroid/content/Context;Z)V

    sget-object p2, Lcom/huawei/hms/framework/network/grs/f/b;->b:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static a(Ljava/lang/String;)Lcom/huawei/hms/framework/network/grs/f/b;
    .registers 2

    sget-object v0, Lcom/huawei/hms/framework/network/grs/f/b;->b:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/huawei/hms/framework/network/grs/f/b;

    return-object p0
.end method


# virtual methods
.method public a()Lcom/huawei/hms/framework/network/grs/local/model/a;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/framework/network/grs/f/b;->a:Lcom/huawei/hms/framework/network/grs/f/a;

    invoke-virtual {v0}, Lcom/huawei/hms/framework/network/grs/f/a;->a()Lcom/huawei/hms/framework/network/grs/local/model/a;

    move-result-object v0

    return-object v0
.end method

.method public a(Landroid/content/Context;Lcom/huawei/hms/framework/network/grs/e/a;Lcom/huawei/hms/framework/network/grs/GrsBaseInfo;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .registers 16

    sget-object v1, Lcom/huawei/hms/framework/network/grs/f/b;->c:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget-object v2, p0, Lcom/huawei/hms/framework/network/grs/f/b;->a:Lcom/huawei/hms/framework/network/grs/f/a;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move v8, p6

    invoke-virtual/range {v2 .. v8}, Lcom/huawei/hms/framework/network/grs/f/a;->a(Landroid/content/Context;Lcom/huawei/hms/framework/network/grs/e/a;Lcom/huawei/hms/framework/network/grs/GrsBaseInfo;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    monitor-exit v1

    return-object p1

    :catchall_11
    move-exception v0

    move-object p1, v0

    monitor-exit v1
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_11

    throw p1
.end method

.method public a(Landroid/content/Context;Lcom/huawei/hms/framework/network/grs/e/a;Lcom/huawei/hms/framework/network/grs/GrsBaseInfo;Ljava/lang/String;Z)Ljava/util/Map;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/hms/framework/network/grs/e/a;",
            "Lcom/huawei/hms/framework/network/grs/GrsBaseInfo;",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v1, Lcom/huawei/hms/framework/network/grs/f/b;->c:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget-object v2, p0, Lcom/huawei/hms/framework/network/grs/f/b;->a:Lcom/huawei/hms/framework/network/grs/f/a;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move v7, p5

    invoke-virtual/range {v2 .. v7}, Lcom/huawei/hms/framework/network/grs/f/a;->a(Landroid/content/Context;Lcom/huawei/hms/framework/network/grs/e/a;Lcom/huawei/hms/framework/network/grs/GrsBaseInfo;Ljava/lang/String;Z)Ljava/util/Map;

    move-result-object p1

    monitor-exit v1

    return-object p1

    :catchall_10
    move-exception v0

    move-object p1, v0

    monitor-exit v1
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_10

    throw p1
.end method

.method public a(Landroid/content/Context;Z)V
    .registers 7

    invoke-static {}, Lcom/huawei/hms/framework/network/grs/GrsApp;->getInstance()Lcom/huawei/hms/framework/network/grs/GrsApp;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/huawei/hms/framework/network/grs/GrsApp;->getBrand(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/huawei/hms/framework/common/AssetsUtil;->list(Landroid/content/Context;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_16

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_1a

    :cond_16
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    :goto_1a
    invoke-static {}, Lcom/huawei/hms/framework/network/grs/GrsApp;->getInstance()Lcom/huawei/hms/framework/network/grs/GrsApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/hms/framework/network/grs/GrsApp;->getAppConfigName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "appConfigName is: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "LocalManagerProxy"

    invoke-static {v3, v2}, Lcom/huawei/hms/framework/common/Logger;->i(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v2, Lcom/huawei/hms/framework/network/grs/f/d;

    const/4 v3, 0x0

    invoke-direct {v2, v3, p2}, Lcom/huawei/hms/framework/network/grs/f/d;-><init>(ZZ)V

    iput-object v2, p0, Lcom/huawei/hms/framework/network/grs/f/b;->a:Lcom/huawei/hms/framework/network/grs/f/a;

    const-string v2, "grs_app_global_route_config.json"

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4b

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_52

    :cond_4b
    new-instance v2, Lcom/huawei/hms/framework/network/grs/f/d;

    invoke-direct {v2, p1, v1, p2}, Lcom/huawei/hms/framework/network/grs/f/d;-><init>(Landroid/content/Context;Ljava/lang/String;Z)V

    iput-object v2, p0, Lcom/huawei/hms/framework/network/grs/f/b;->a:Lcom/huawei/hms/framework/network/grs/f/a;

    :cond_52
    iget-object v1, p0, Lcom/huawei/hms/framework/network/grs/f/b;->a:Lcom/huawei/hms/framework/network/grs/f/a;

    invoke-virtual {v1}, Lcom/huawei/hms/framework/network/grs/f/a;->c()Z

    move-result v1

    if-nez v1, :cond_69

    const-string v1, "grs_sdk_global_route_config.json"

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_69

    new-instance v1, Lcom/huawei/hms/framework/network/grs/f/c;

    invoke-direct {v1, p1, p2}, Lcom/huawei/hms/framework/network/grs/f/c;-><init>(Landroid/content/Context;Z)V

    iput-object v1, p0, Lcom/huawei/hms/framework/network/grs/f/b;->a:Lcom/huawei/hms/framework/network/grs/f/a;

    :cond_69
    iget-object p2, p0, Lcom/huawei/hms/framework/network/grs/f/b;->a:Lcom/huawei/hms/framework/network/grs/f/a;

    invoke-virtual {p2, p1, v0}, Lcom/huawei/hms/framework/network/grs/f/a;->a(Landroid/content/Context;Ljava/util/List;)V

    return-void
.end method

.method public a(Lcom/huawei/hms/framework/network/grs/GrsBaseInfo;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/framework/network/grs/f/b;->a:Lcom/huawei/hms/framework/network/grs/f/a;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/framework/network/grs/f/a;->a(Lcom/huawei/hms/framework/network/grs/GrsBaseInfo;)V

    return-void
.end method

.method public b()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/framework/network/grs/f/b;->a:Lcom/huawei/hms/framework/network/grs/f/a;

    invoke-virtual {v0}, Lcom/huawei/hms/framework/network/grs/f/a;->b()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method
