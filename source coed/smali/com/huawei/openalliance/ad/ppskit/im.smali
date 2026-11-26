###### Class com.huawei.openalliance.ad.ppskit.im (com.huawei.openalliance.ad.ppskit.im)
.class public Lcom/huawei/openalliance/ad/ppskit/im;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "im"

.field private static b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/ip;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/im;->b:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;
    .registers 4

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/im;

    monitor-enter v0

    :try_start_3
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    const-string p1, "normal"

    goto :goto_e

    :catchall_c
    move-exception p0

    goto :goto_24

    :cond_e
    :goto_e
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/im;->b:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/ip;

    if-nez v1, :cond_1d

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ip;

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ip;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1d
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/im;->b:Ljava/util/Map;

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_c

    monitor-exit v0

    return-object v1

    :goto_24
    :try_start_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_c

    throw p0
.end method

.method public static declared-synchronized a()V
    .registers 4

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/im;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/im;->b:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_d
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/im;->b:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/ip;

    if-eqz v2, :cond_d

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/ip;->a()V

    goto :goto_d

    :catchall_27
    move-exception v1

    goto :goto_30

    :cond_29
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/im;->b:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_27

    monitor-exit v0

    return-void

    :goto_30
    :try_start_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_30 .. :try_end_31} :catchall_27

    throw v1
.end method
