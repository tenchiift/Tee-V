###### Class com.huawei.openalliance.ad.ppskit.mj (com.huawei.openalliance.ad.ppskit.mj)
.class public Lcom/huawei/openalliance/ad/ppskit/mj;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/mg;


# static fields
.field private static final a:Ljava/lang/String; = "mj"

.field private static b:Lcom/huawei/openalliance/ad/ppskit/mj;

.field private static final c:[B


# instance fields
.field private final d:[B

.field private e:Lcom/huawei/openalliance/ad/ppskit/mh;

.field private f:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lcom/huawei/openalliance/ad/ppskit/mj$a;",
            ">;"
        }
    .end annotation
.end field

.field private g:Landroid/content/Context;

.field private h:Lcom/huawei/openalliance/ad/ppskit/nk;

.field private i:Lcom/huawei/openalliance/ad/ppskit/ni;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/mj;->c:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->d:[B

    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->f:Ljava/util/Queue;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mj$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mj$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/mj;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->h:Lcom/huawei/openalliance/ad/ppskit/nk;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mj$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mj$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/mj;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->i:Lcom/huawei/openalliance/ad/ppskit/ni;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->g:Landroid/content/Context;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/mj;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mj;->c:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mj;->b:Lcom/huawei/openalliance/ad/ppskit/mj;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/mj;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/mj;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/mj;->b:Lcom/huawei/openalliance/ad/ppskit/mj;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/mj;->b:Lcom/huawei/openalliance/ad/ppskit/mj;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method public static synthetic a()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mj;->a:Ljava/lang/String;

    return-object v0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/mj;)[B
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->d:[B

    return-object p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/mj;)Lcom/huawei/openalliance/ad/ppskit/mh;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->e:Lcom/huawei/openalliance/ad/ppskit/mh;

    return-object p0
.end method

.method private b()V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->g:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->d:[B

    monitor-enter v0

    :try_start_c
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->f:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/mj$a;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_2f

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/mj;->a:Ljava/lang/String;

    const-string v5, "playNextTask - task: %s currentPlayer: %s"

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->e:Lcom/huawei/openalliance/ad/ppskit/mh;

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v1, v7, v4

    aput-object v6, v7, v3

    invoke-static {v2, v5, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2f

    :catchall_2d
    move-exception v1

    goto :goto_63

    :cond_2f
    :goto_2f
    if-eqz v1, :cond_5e

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    if-eqz v2, :cond_44

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/mj;->a:Ljava/lang/String;

    const-string v5, "playNextTask - play: %s"

    iget-object v6, v1, Lcom/huawei/openalliance/ad/ppskit/mj$a;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v6, v3, v4

    invoke-static {v2, v5, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_44
    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/mj$a;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->h:Lcom/huawei/openalliance/ad/ppskit/nk;

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/nk;)V

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/mj$a;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->i:Lcom/huawei/openalliance/ad/ppskit/ni;

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/ni;)V

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/mj$a;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iget-object v3, v1, Lcom/huawei/openalliance/ad/ppskit/mj$a;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Ljava/lang/String;)V

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/mj$a;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->e:Lcom/huawei/openalliance/ad/ppskit/mh;

    goto :goto_61

    :cond_5e
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->e:Lcom/huawei/openalliance/ad/ppskit/mh;

    :goto_61
    monitor-exit v0

    return-void

    :goto_63
    monitor-exit v0
    :try_end_64
    .catchall {:try_start_c .. :try_end_64} :catchall_2d

    throw v1
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/mj;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mj;->b()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->d:[B

    monitor-enter v0

    :try_start_6
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->e:Lcom/huawei/openalliance/ad/ppskit/mh;

    if-ne p1, v1, :cond_13

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/mj;->b(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->e:Lcom/huawei/openalliance/ad/ppskit/mh;

    goto :goto_13

    :catchall_11
    move-exception p1

    goto :goto_32

    :cond_13
    :goto_13
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->f:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_19
    :goto_19
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_30

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/mj$a;

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/mj$a;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    if-ne v2, p1, :cond_19

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/mj;->b(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_19

    :cond_30
    monitor-exit v0

    return-void

    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_6 .. :try_end_33} :catchall_11

    throw p1
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 9

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5e

    if-nez p2, :cond_9

    goto :goto_5e

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->d:[B

    monitor-enter v0

    :try_start_c
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_29

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mj;->a:Ljava/lang/String;

    const-string v2, "autoPlay - url: %s player: %s"

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    const/4 v3, 0x1

    aput-object p2, v4, v3

    invoke-static {v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_29

    :catchall_27
    move-exception p1

    goto :goto_5c

    :cond_29
    :goto_29
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->e:Lcom/huawei/openalliance/ad/ppskit/mh;

    if-eq p2, v1, :cond_44

    if-nez v1, :cond_30

    goto :goto_44

    :cond_30
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/mj$a;

    invoke-direct {v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/mj$a;-><init>(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/mh;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->f:Ljava/util/Queue;

    invoke-interface {p1, v1}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->f:Ljava/util/Queue;

    invoke-interface {p1, v1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/mj;->a:Ljava/lang/String;

    const-string p2, "autoPlay - add to queue"

    goto :goto_57

    :cond_44
    :goto_44
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->h:Lcom/huawei/openalliance/ad/ppskit/nk;

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/nk;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->i:Lcom/huawei/openalliance/ad/ppskit/ni;

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/ni;)V

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Ljava/lang/String;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->e:Lcom/huawei/openalliance/ad/ppskit/mh;

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/mj;->a:Ljava/lang/String;

    const-string p2, "autoPlay - play directly"

    :goto_57
    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :goto_5c
    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_c .. :try_end_5d} :catchall_27

    throw p1

    :cond_5e
    :goto_5e
    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->d:[B

    monitor-enter v0

    if-eqz p1, :cond_12

    :try_start_5
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->h:Lcom/huawei/openalliance/ad/ppskit/nk;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Lcom/huawei/openalliance/ad/ppskit/nk;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->i:Lcom/huawei/openalliance/ad/ppskit/ni;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Lcom/huawei/openalliance/ad/ppskit/ni;)V

    goto :goto_12

    :catchall_10
    move-exception p1

    goto :goto_14

    :cond_12
    :goto_12
    monitor-exit v0

    return-void

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_5 .. :try_end_15} :catchall_10

    throw p1
.end method

.method public b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 9

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5d

    if-nez p2, :cond_9

    goto :goto_5d

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->d:[B

    monitor-enter v0

    :try_start_c
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_29

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mj;->a:Ljava/lang/String;

    const-string v2, "manualPlay - url: %s player: %s"

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    const/4 v3, 0x1

    aput-object p2, v4, v3

    invoke-static {v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_29

    :catchall_27
    move-exception p1

    goto :goto_5b

    :cond_29
    :goto_29
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->e:Lcom/huawei/openalliance/ad/ppskit/mh;

    if-eqz v1, :cond_39

    if-eq p2, v1, :cond_39

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->c()V

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mj;->a:Ljava/lang/String;

    const-string v2, "manualPlay - stop other"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_39
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mj;->a:Ljava/lang/String;

    const-string v2, "manualPlay - play new"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->h:Lcom/huawei/openalliance/ad/ppskit/nk;

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/nk;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->i:Lcom/huawei/openalliance/ad/ppskit/ni;

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/ni;)V

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Ljava/lang/String;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->e:Lcom/huawei/openalliance/ad/ppskit/mh;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->f:Ljava/util/Queue;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/mj$a;

    invoke-direct {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/mj$a;-><init>(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/mh;)V

    invoke-interface {v1, v2}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :goto_5b
    monitor-exit v0
    :try_end_5c
    .catchall {:try_start_c .. :try_end_5c} :catchall_27

    throw p1

    :cond_5d
    :goto_5d
    return-void
.end method

.method public c(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 9

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_53

    if-nez p2, :cond_9

    goto :goto_53

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->d:[B

    monitor-enter v0

    :try_start_c
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_29

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mj;->a:Ljava/lang/String;

    const-string v2, "stop - url: %s player: %s"

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    const/4 v3, 0x1

    aput-object p2, v4, v3

    invoke-static {v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_29

    :catchall_27
    move-exception p1

    goto :goto_51

    :cond_29
    :goto_29
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->e:Lcom/huawei/openalliance/ad/ppskit/mh;

    if-ne p2, v1, :cond_3b

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mj;->a:Ljava/lang/String;

    const-string v2, "stop current"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->e:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/String;)V

    goto :goto_4f

    :cond_3b
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mj;->a:Ljava/lang/String;

    const-string v2, "stop - remove from queue"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->f:Ljava/util/Queue;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/mj$a;

    invoke-direct {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/mj$a;-><init>(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/mh;)V

    invoke-interface {v1, v2}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/mj;->b(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    :goto_4f
    monitor-exit v0

    return-void

    :goto_51
    monitor-exit v0
    :try_end_52
    .catchall {:try_start_c .. :try_end_52} :catchall_27

    throw p1

    :cond_53
    :goto_53
    return-void
.end method

.method public d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 9

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_50

    if-nez p2, :cond_9

    goto :goto_50

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->d:[B

    monitor-enter v0

    :try_start_c
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_29

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mj;->a:Ljava/lang/String;

    const-string v2, "pause - url: %s player: %s"

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    const/4 v3, 0x1

    aput-object p2, v4, v3

    invoke-static {v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_29

    :catchall_27
    move-exception p1

    goto :goto_4e

    :cond_29
    :goto_29
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->e:Lcom/huawei/openalliance/ad/ppskit/mh;

    if-ne p2, v1, :cond_38

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mj;->a:Ljava/lang/String;

    const-string v2, "pause current"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->c(Ljava/lang/String;)V

    goto :goto_4c

    :cond_38
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mj;->a:Ljava/lang/String;

    const-string v2, "pause - remove from queue"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj;->f:Ljava/util/Queue;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/mj$a;

    invoke-direct {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/mj$a;-><init>(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/mh;)V

    invoke-interface {v1, v2}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/mj;->b(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    :goto_4c
    monitor-exit v0

    return-void

    :goto_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_c .. :try_end_4f} :catchall_27

    throw p1

    :cond_50
    :goto_50
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mj.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.mj$1)
.class Lcom/huawei/openalliance/ad/ppskit/mj$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nk;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mj;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mj;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mj$1;->a:Lcom/huawei/openalliance/ad/ppskit/mj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mj$1;->a:Lcom/huawei/openalliance/ad/ppskit/mj;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mj;->a(Lcom/huawei/openalliance/ad/ppskit/mj;)[B

    move-result-object v0

    monitor-enter v0

    :try_start_7
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/mj;->a()Ljava/lang/String;

    move-result-object v1

    const-string v2, "checkAndPlayNext current player: %s"

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/mj$1;->a:Lcom/huawei/openalliance/ad/ppskit/mj;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/mj;->b(Lcom/huawei/openalliance/ad/ppskit/mj;)Lcom/huawei/openalliance/ad/ppskit/mh;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    invoke-static {v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_25

    :catchall_23
    move-exception v1

    goto :goto_34

    :cond_25
    :goto_25
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj$1;->a:Lcom/huawei/openalliance/ad/ppskit/mj;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mj;->b(Lcom/huawei/openalliance/ad/ppskit/mj;)Lcom/huawei/openalliance/ad/ppskit/mh;

    move-result-object v1

    if-nez v1, :cond_32

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj$1;->a:Lcom/huawei/openalliance/ad/ppskit/mj;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mj;->c(Lcom/huawei/openalliance/ad/ppskit/mj;)V

    :cond_32
    monitor-exit v0

    return-void

    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_7 .. :try_end_35} :catchall_23

    throw v1
.end method


# virtual methods
.method public a(II)V
    .registers 3

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 3

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p2

    if-eqz p2, :cond_15

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/mj;->a()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "onMediaPause: %s"

    invoke-static {p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_15
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mj$1;->a()V

    return-void
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p2

    if-eqz p2, :cond_15

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/mj;->a()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "onMediaStop: %s"

    invoke-static {p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_15
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mj$1;->a()V

    return-void
.end method

.method public d(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p2

    if-eqz p2, :cond_15

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/mj;->a()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "onMediaCompletion: %s"

    invoke-static {p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_15
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mj$1;->a:Lcom/huawei/openalliance/ad/ppskit/mj;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/mj;->c(Lcom/huawei/openalliance/ad/ppskit/mj;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mj.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.mj$2)
.class Lcom/huawei/openalliance/ad/ppskit/mj$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ni;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mj;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mj;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mj$2;->a:Lcom/huawei/openalliance/ad/ppskit/mj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/mh;III)V
    .registers 6

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p2

    if-eqz p2, :cond_15

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/mj;->a()Ljava/lang/String;

    move-result-object p2

    const-string p3, "onError: %s"

    const/4 p4, 0x1

    new-array p4, p4, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p4, v0

    invoke-static {p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_15
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mj$2;->a:Lcom/huawei/openalliance/ad/ppskit/mj;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/mj;->a(Lcom/huawei/openalliance/ad/ppskit/mj;)[B

    move-result-object p2

    monitor-enter p2

    :try_start_1c
    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Lcom/huawei/openalliance/ad/ppskit/ni;)V

    monitor-exit p2
    :try_end_20
    .catchall {:try_start_1c .. :try_end_20} :catchall_26

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mj$2;->a:Lcom/huawei/openalliance/ad/ppskit/mj;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/mj;->c(Lcom/huawei/openalliance/ad/ppskit/mj;)V

    return-void

    :catchall_26
    move-exception p1

    :try_start_27
    monitor-exit p2
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.mj.a (com.huawei.openalliance.ad.ppskit.mj$a)
.class Lcom/huawei/openalliance/ad/ppskit/mj$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field final a:Ljava/lang/String;

.field final b:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mj$a;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mj$a;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p1, :cond_1f

    instance-of v1, p1, Lcom/huawei/openalliance/ad/ppskit/mj$a;

    if-nez v1, :cond_8

    goto :goto_1f

    :cond_8
    const/4 v1, 0x1

    if-ne p0, p1, :cond_c

    return v1

    :cond_c
    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/mj$a;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mj$a;->a:Ljava/lang/String;

    iget-object v3, p1, Lcom/huawei/openalliance/ad/ppskit/mj$a;->a:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1f

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mj$a;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/mj$a;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    if-ne v2, p1, :cond_1f

    return v1

    :cond_1f
    :goto_1f
    return v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mj$a;->a:Ljava/lang/String;

    const/4 v1, -0x1

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    goto :goto_b

    :cond_a
    const/4 v0, -0x1

    :goto_b
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mj$a;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    if-eqz v2, :cond_13

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :cond_13
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    and-int/2addr v0, v2

    and-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Task ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mj$a;->a:Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
