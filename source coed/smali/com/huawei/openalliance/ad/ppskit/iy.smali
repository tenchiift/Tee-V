###### Class com.huawei.openalliance.ad.ppskit.iy (com.huawei.openalliance.ad.ppskit.iy)
.class public Lcom/huawei/openalliance/ad/ppskit/iy;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/download/d;


# instance fields
.field private a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/download/d<",
            "Lcom/huawei/openalliance/ad/ppskit/ja;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private b:Lcom/huawei/openalliance/ad/ppskit/bc;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iy;->a:Ljava/util/Map;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/av;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/av;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iy;->b:Lcom/huawei/openalliance/ad/ppskit/bc;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/iy;)Lcom/huawei/openalliance/ad/ppskit/bc;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/iy;->b:Lcom/huawei/openalliance/ad/ppskit/bc;

    return-object p0
.end method

.method private declared-synchronized a(Ljava/lang/String;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/download/d<",
            "Lcom/huawei/openalliance/ad/ppskit/ja;",
            ">;>;"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iy;->a:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    monitor-exit p0

    return-object p1

    :catchall_b
    move-exception p1

    :try_start_c
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw p1
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ja;)V
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iy;->b:Lcom/huawei/openalliance/ad/ppskit/bc;

    if-eqz v0, :cond_13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/iy$1;

    move-object v2, p0

    move-object v4, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/iy$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/iy;Lcom/huawei/openalliance/ad/ppskit/ja;Ljava/lang/String;J)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    :cond_13
    return-void
.end method


# virtual methods
.method public bridge synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/ja;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/iy;->a(Lcom/huawei/openalliance/ad/ppskit/ja;)V

    return-void
.end method

.method public bridge synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Z)V
    .registers 3

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/ja;

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/iy;->a(Lcom/huawei/openalliance/ad/ppskit/ja;Z)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/ja;)V
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->o()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/iy;->a(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_1e

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/download/d;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/download/d;->a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    goto :goto_e

    :cond_1e
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/ja;Z)V
    .registers 5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->o()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/iy;->a(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_1e

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/download/d;

    invoke-interface {v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/d;->a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Z)V

    goto :goto_e

    :cond_1e
    return-void
.end method

.method public declared-synchronized a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/d;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/download/d<",
            "Lcom/huawei/openalliance/ad/ppskit/ja;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    if-eqz p2, :cond_28

    :try_start_3
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_28

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iy;->a:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-nez v0, :cond_21

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iy;->a:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_21

    :catchall_1f
    move-exception p1

    goto :goto_26

    :cond_21
    :goto_21
    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_1f

    monitor-exit p0

    return-void

    :goto_26
    :try_start_26
    monitor-exit p0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_1f

    throw p1

    :cond_28
    :goto_28
    monitor-exit p0

    return-void
.end method

.method public bridge synthetic b(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/ja;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/iy;->b(Lcom/huawei/openalliance/ad/ppskit/ja;)V

    return-void
.end method

.method public bridge synthetic b(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Z)V
    .registers 3

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/ja;

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/iy;->b(Lcom/huawei/openalliance/ad/ppskit/ja;Z)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/ja;)V
    .registers 2

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/ja;Z)V
    .registers 5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->o()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/iy;->a(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_1e

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/download/d;

    invoke-interface {v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/d;->b(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Z)V

    goto :goto_e

    :cond_1e
    return-void
.end method

.method public declared-synchronized b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/d;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/download/d<",
            "Lcom/huawei/openalliance/ad/ppskit/ja;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_28

    if-eqz v0, :cond_9

    monitor-exit p0

    return-void

    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iy;->a:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-eqz v0, :cond_2a

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    if-lez v1, :cond_2a

    invoke-interface {v0, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result p2

    if-gtz p2, :cond_2a

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/iy;->a:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_27
    .catchall {:try_start_9 .. :try_end_27} :catchall_28

    goto :goto_2a

    :catchall_28
    move-exception p1

    goto :goto_2c

    :cond_2a
    :goto_2a
    monitor-exit p0

    return-void

    :goto_2c
    :try_start_2c
    monitor-exit p0
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_28

    throw p1
.end method

.method public bridge synthetic c(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/ja;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/iy;->c(Lcom/huawei/openalliance/ad/ppskit/ja;)V

    return-void
.end method

.method public bridge synthetic c(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Z)V
    .registers 3

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/ja;

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/iy;->c(Lcom/huawei/openalliance/ad/ppskit/ja;Z)V

    return-void
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/ja;)V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ja;->a(Ljava/lang/Long;)V

    const-string v0, "72"

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/iy;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ja;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->o()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/iy;->a(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_2e

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/download/d;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/download/d;->c(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    goto :goto_1e

    :cond_2e
    return-void
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/ja;Z)V
    .registers 5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->o()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/iy;->a(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_1e

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/download/d;

    invoke-interface {v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/d;->c(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Z)V

    goto :goto_e

    :cond_1e
    return-void
.end method

.method public bridge synthetic d(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/ja;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/iy;->d(Lcom/huawei/openalliance/ad/ppskit/ja;)V

    return-void
.end method

.method public d(Lcom/huawei/openalliance/ad/ppskit/ja;)V
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->o()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/iy;->a(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_1e

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/download/d;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/download/d;->d(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    goto :goto_e

    :cond_1e
    return-void
.end method

.method public bridge synthetic e(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/ja;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/iy;->e(Lcom/huawei/openalliance/ad/ppskit/ja;)V

    return-void
.end method

.method public e(Lcom/huawei/openalliance/ad/ppskit/ja;)V
    .registers 4

    const-string v0, "5"

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/iy;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ja;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->o()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/iy;->a(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_23

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/download/d;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/download/d;->e(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    goto :goto_13

    :cond_23
    return-void
.end method

.method public bridge synthetic f(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/ja;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/iy;->f(Lcom/huawei/openalliance/ad/ppskit/ja;)V

    return-void
.end method

.method public f(Lcom/huawei/openalliance/ad/ppskit/ja;)V
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->o()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/iy;->a(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_1e

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/download/d;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/download/d;->f(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    goto :goto_e

    :cond_1e
    return-void
.end method

.method public bridge synthetic g(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/ja;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/iy;->g(Lcom/huawei/openalliance/ad/ppskit/ja;)V

    return-void
.end method

.method public g(Lcom/huawei/openalliance/ad/ppskit/ja;)V
    .registers 4

    const-string v0, "2"

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/iy;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ja;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->o()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/iy;->a(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_23

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/download/d;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/download/d;->g(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    goto :goto_13

    :cond_23
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iy.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.iy$1)
.class Lcom/huawei/openalliance/ad/ppskit/iy$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/ja;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:J

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/iy;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iy;Lcom/huawei/openalliance/ad/ppskit/ja;Ljava/lang/String;J)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iy$1;->d:Lcom/huawei/openalliance/ad/ppskit/iy;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/iy$1;->a:Lcom/huawei/openalliance/ad/ppskit/ja;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/iy$1;->b:Ljava/lang/String;

    iput-wide p4, p0, Lcom/huawei/openalliance/ad/ppskit/iy$1;->c:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iy$1;->d:Lcom/huawei/openalliance/ad/ppskit/iy;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/iy;->a(Lcom/huawei/openalliance/ad/ppskit/iy;)Lcom/huawei/openalliance/ad/ppskit/bc;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iy$1;->a:Lcom/huawei/openalliance/ad/ppskit/ja;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/iy$1;->b:Ljava/lang/String;

    iget-wide v3, p0, Lcom/huawei/openalliance/ad/ppskit/iy$1;->c:J

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/bc;->a(Lcom/huawei/openalliance/ad/ppskit/ja;Ljava/lang/String;J)V

    return-void
.end method
