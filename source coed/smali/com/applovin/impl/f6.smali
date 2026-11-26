###### Class com.applovin.impl.f6 (com.applovin.impl.f6)
.class public Lcom/applovin/impl/f6;
.super Ljava/lang/Object;


# static fields
.field private static final r:Ljava/util/concurrent/ExecutorService;


# instance fields
.field private final a:Lcom/applovin/impl/sdk/l;

.field private final b:Lcom/applovin/impl/sdk/p;

.field private final c:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field private final d:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field private final e:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field private final f:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field private final g:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field private final h:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field private final i:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field private final j:Ljava/util/Map;

.field private k:Ljava/util/concurrent/ExecutorService;

.field private l:Ljava/util/concurrent/ExecutorService;

.field private final m:Ljava/util/List;

.field private final n:Ljava/lang/Object;

.field private o:Z

.field private p:Z

.field private final q:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x4

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/applovin/impl/f6;->r:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public constructor <init>(Lcom/applovin/impl/sdk/l;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/applovin/impl/f6;->j:Ljava/util/Map;

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/applovin/impl/f6;->m:Ljava/util/List;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/applovin/impl/f6;->n:Ljava/lang/Object;

    iput-object p1, p0, Lcom/applovin/impl/f6;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/f6;->b:Lcom/applovin/impl/sdk/p;

    sget-object v0, Lcom/applovin/impl/z4;->T:Lcom/applovin/impl/z4;

    invoke-virtual {p1, v0}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/applovin/impl/f6;->p:Z

    sget-object v0, Lcom/applovin/impl/z4;->W6:Lcom/applovin/impl/z4;

    invoke-virtual {p1, v0}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/applovin/impl/f6;->q:Z

    sget-object v0, Lcom/applovin/impl/z4;->O:Lcom/applovin/impl/z4;

    invoke-virtual {p1, v0}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const-string v1, "auxiliary_operations"

    invoke-direct {p0, v1, v0}, Lcom/applovin/impl/f6;->b(Ljava/lang/String;I)Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/f6;->c:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    sget-object v0, Lcom/applovin/impl/z4;->N:Lcom/applovin/impl/z4;

    invoke-virtual {p1, v0}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const-string v1, "shared_thread_pool"

    invoke-direct {p0, v1, v0}, Lcom/applovin/impl/f6;->b(Ljava/lang/String;I)Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/f6;->d:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    sget-object v0, Lcom/applovin/impl/z4;->U:Lcom/applovin/impl/z4;

    invoke-virtual {p1, v0}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const-string v1, "core"

    invoke-direct {p0, v1, v0}, Lcom/applovin/impl/f6;->b(Ljava/lang/String;I)Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/f6;->e:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    sget-object v0, Lcom/applovin/impl/z4;->V:Lcom/applovin/impl/z4;

    invoke-virtual {p1, v0}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const-string v1, "caching"

    invoke-direct {p0, v1, v0}, Lcom/applovin/impl/f6;->b(Ljava/lang/String;I)Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/f6;->g:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    sget-object v0, Lcom/applovin/impl/z4;->W:Lcom/applovin/impl/z4;

    invoke-virtual {p1, v0}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const-string v1, "mediation"

    invoke-direct {p0, v1, v0}, Lcom/applovin/impl/f6;->b(Ljava/lang/String;I)Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/f6;->h:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    sget-object v0, Lcom/applovin/impl/z4;->X:Lcom/applovin/impl/z4;

    invoke-virtual {p1, v0}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const-string v1, "timeout"

    invoke-direct {p0, v1, v0}, Lcom/applovin/impl/f6;->b(Ljava/lang/String;I)Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/f6;->f:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    sget-object v0, Lcom/applovin/impl/z4;->Y:Lcom/applovin/impl/z4;

    invoke-virtual {p1, v0}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const-string v1, "other"

    invoke-direct {p0, v1, v0}, Lcom/applovin/impl/f6;->b(Ljava/lang/String;I)Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/f6;->i:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    sget-object v0, Lcom/applovin/impl/z4;->J0:Lcom/applovin/impl/z4;

    invoke-virtual {p1, v0}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_117

    sget-object v0, Lcom/applovin/impl/z4;->K0:Lcom/applovin/impl/z4;

    invoke-virtual {p1, v0}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_117

    sget-object v0, Lcom/applovin/impl/z4;->L0:Lcom/applovin/impl/z4;

    invoke-virtual {p1, v0}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    new-instance v1, Lcom/applovin/impl/f6$d;

    const-string v2, "com.applovin.sdk.caching.shared"

    invoke-direct {v1, p0, v2}, Lcom/applovin/impl/f6$d;-><init>(Lcom/applovin/impl/f6;Ljava/lang/String;)V

    invoke-static {v0, v1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/f6;->k:Ljava/util/concurrent/ExecutorService;

    sget-object v0, Lcom/applovin/impl/z4;->M0:Lcom/applovin/impl/z4;

    invoke-virtual {p1, v0}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    new-instance v0, Lcom/applovin/impl/f6$d;

    const-string v1, "com.applovin.sdk.caching.html.shared"

    invoke-direct {v0, p0, v1}, Lcom/applovin/impl/f6$d;-><init>(Lcom/applovin/impl/f6;Ljava/lang/String;)V

    invoke-static {p1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/impl/f6;->l:Ljava/util/concurrent/ExecutorService;

    :cond_117
    return-void
.end method

.method public static synthetic a(Lcom/applovin/impl/f6;)Lcom/applovin/impl/sdk/l;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/f6;->a:Lcom/applovin/impl/sdk/l;

    return-object p0
.end method

.method private a(Lcom/applovin/impl/f6$e;)Ljava/util/concurrent/ScheduledThreadPoolExecutor;
    .registers 3

    sget-object v0, Lcom/applovin/impl/f6$a;->a:[I

    iget-object p1, p1, Lcom/applovin/impl/f6$e;->e:Lcom/applovin/impl/f6$b;

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_22

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1f

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1c

    const/4 v0, 0x4

    if-eq p1, v0, :cond_19

    iget-object p1, p0, Lcom/applovin/impl/f6;->i:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    return-object p1

    :cond_19
    iget-object p1, p0, Lcom/applovin/impl/f6;->f:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    return-object p1

    :cond_1c
    iget-object p1, p0, Lcom/applovin/impl/f6;->h:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    return-object p1

    :cond_1f
    iget-object p1, p0, Lcom/applovin/impl/f6;->g:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    return-object p1

    :cond_22
    iget-object p1, p0, Lcom/applovin/impl/f6;->e:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    return-object p1
.end method

.method private a(Lcom/applovin/impl/f6$e;JZ)V
    .registers 9

    iget-boolean v0, p0, Lcom/applovin/impl/f6;->p:Z

    if-eqz v0, :cond_9

    invoke-direct {p0, p1}, Lcom/applovin/impl/f6;->a(Lcom/applovin/impl/f6$e;)Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v0

    goto :goto_b

    :cond_9
    iget-object v0, p0, Lcom/applovin/impl/f6;->d:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    :goto_b
    const-wide/16 v1, 0x0

    cmp-long v3, p2, v1

    if-lez v3, :cond_24

    if-eqz p4, :cond_1e

    iget-object p4, p0, Lcom/applovin/impl/f6;->a:Lcom/applovin/impl/sdk/l;

    new-instance v1, Lcom/applovin/impl/g9;

    invoke-direct {v1, v0, p1}, Lcom/applovin/impl/g9;-><init>(Ljava/util/concurrent/ScheduledThreadPoolExecutor;Lcom/applovin/impl/f6$e;)V

    invoke-static {p2, p3, p4, v1}, Lcom/applovin/impl/i0;->a(JLcom/applovin/impl/sdk/l;Ljava/lang/Runnable;)Lcom/applovin/impl/i0;

    return-void

    :cond_1e
    sget-object p4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p1, p2, p3, p4}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    return-void

    :cond_24
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method private synthetic a(Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 5

    new-instance v0, Lcom/applovin/impl/u6;

    iget-object v1, p0, Lcom/applovin/impl/f6;->a:Lcom/applovin/impl/sdk/l;

    invoke-direct {v0, v1, p1, p2}, Lcom/applovin/impl/u6;-><init>(Lcom/applovin/impl/sdk/l;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Lcom/applovin/impl/f6;->a(Lcom/applovin/impl/k5;)V

    return-void
.end method

.method private static synthetic a(Ljava/util/concurrent/ScheduledThreadPoolExecutor;Lcom/applovin/impl/f6$e;)V
    .registers 2

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic b(Lcom/applovin/impl/f6;)Lcom/applovin/impl/sdk/p;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/f6;->b:Lcom/applovin/impl/sdk/p;

    return-object p0
.end method

.method private b(Ljava/lang/String;I)Ljava/util/concurrent/ScheduledThreadPoolExecutor;
    .registers 5

    new-instance v0, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    new-instance v1, Lcom/applovin/impl/f6$d;

    invoke-direct {v1, p0, p1}, Lcom/applovin/impl/f6$d;-><init>(Lcom/applovin/impl/f6;Ljava/lang/String;)V

    invoke-direct {v0, p2, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(ILjava/util/concurrent/ThreadFactory;)V

    return-object v0
.end method

.method public static synthetic b(Ljava/util/concurrent/ScheduledThreadPoolExecutor;Lcom/applovin/impl/f6$e;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/applovin/impl/f6;->a(Ljava/util/concurrent/ScheduledThreadPoolExecutor;Lcom/applovin/impl/f6$e;)V

    return-void
.end method

.method private b(Lcom/applovin/impl/f6$e;)Z
    .registers 5

    iget-object v0, p1, Lcom/applovin/impl/f6$e;->d:Lcom/applovin/impl/k5;

    invoke-virtual {v0}, Lcom/applovin/impl/k5;->d()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    :cond_a
    iget-object v0, p0, Lcom/applovin/impl/f6;->n:Ljava/lang/Object;

    monitor-enter v0

    :try_start_d
    iget-boolean v2, p0, Lcom/applovin/impl/f6;->o:Z

    if-eqz v2, :cond_15

    monitor-exit v0

    return v1

    :catchall_13
    move-exception p1

    goto :goto_1d

    :cond_15
    iget-object v1, p0, Lcom/applovin/impl/f6;->m:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    monitor-exit v0

    return p1

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_d .. :try_end_1e} :catchall_13

    throw p1
.end method

.method public static synthetic c(Lcom/applovin/impl/f6;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/applovin/impl/f6;->a(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/util/List;Ljava/util/concurrent/ExecutorService;)Ljava/util/List;
    .registers 7

    const-string v0, "TaskManager"

    const-string v1, "Awaiting "

    :try_start_4
    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v2

    if-eqz v2, :cond_27

    iget-object v2, p0, Lcom/applovin/impl/f6;->b:Lcom/applovin/impl/sdk/p;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " tasks..."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_27

    :catchall_25
    move-exception p1

    goto :goto_2c

    :cond_27
    :goto_27
    invoke-interface {p2, p1}, Ljava/util/concurrent/ExecutorService;->invokeAll(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1
    :try_end_2b
    .catchall {:try_start_4 .. :try_end_2b} :catchall_25

    return-object p1

    :goto_2c
    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result p2

    if-eqz p2, :cond_39

    iget-object p2, p0, Lcom/applovin/impl/f6;->b:Lcom/applovin/impl/sdk/p;

    const-string v1, "Awaiting tasks were interrupted"

    invoke-virtual {p2, v0, v1, p1}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_39
    const/4 p1, 0x0

    return-object p1
.end method

.method public a(Ljava/lang/String;)Ljava/util/concurrent/Executor;
    .registers 3

    new-instance v0, Lcom/applovin/impl/f9;

    invoke-direct {v0, p0, p1}, Lcom/applovin/impl/f9;-><init>(Lcom/applovin/impl/f6;Ljava/lang/String;)V

    return-object v0
.end method

.method public a()Ljava/util/concurrent/ExecutorService;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/f6;->k:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public a(Ljava/lang/String;I)Ljava/util/concurrent/ExecutorService;
    .registers 4

    new-instance v0, Lcom/applovin/impl/f6$d;

    invoke-direct {v0, p0, p1}, Lcom/applovin/impl/f6$d;-><init>(Lcom/applovin/impl/f6;Ljava/lang/String;)V

    invoke-static {p2, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/applovin/impl/k5;)V
    .registers 6

    if-eqz p1, :cond_55

    iget-boolean v0, p0, Lcom/applovin/impl/f6;->p:Z

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/applovin/impl/f6;->e:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    goto :goto_b

    :cond_9
    iget-object v0, p0, Lcom/applovin/impl/f6;->d:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    :goto_b
    :try_start_b
    invoke-static {}, Lcom/applovin/impl/q7;->i()Z

    move-result v1

    if-eqz v1, :cond_20

    new-instance v1, Lcom/applovin/impl/f6$e;

    iget-object v2, p0, Lcom/applovin/impl/f6;->a:Lcom/applovin/impl/sdk/l;

    sget-object v3, Lcom/applovin/impl/f6$b;->a:Lcom/applovin/impl/f6$b;

    invoke-direct {v1, v2, p1, v3}, Lcom/applovin/impl/f6$e;-><init>(Lcom/applovin/impl/sdk/l;Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void

    :catchall_1e
    move-exception v0

    goto :goto_40

    :cond_20
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lcom/applovin/impl/f6;->a:Lcom/applovin/impl/sdk/l;

    sget-object v2, Lcom/applovin/impl/z4;->v:Lcom/applovin/impl/z4;

    invoke-virtual {v1, v2}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Lcom/applovin/impl/k5;->b(Ljava/lang/Thread;J)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    if-eqz v0, :cond_3f

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z
    :try_end_3f
    .catchall {:try_start_b .. :try_end_3f} :catchall_1e

    :cond_3f
    return-void

    :goto_40
    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v1

    if-eqz v1, :cond_51

    iget-object v1, p0, Lcom/applovin/impl/f6;->b:Lcom/applovin/impl/sdk/p;

    invoke-virtual {p1}, Lcom/applovin/impl/k5;->c()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Task failed execution"

    invoke-virtual {v1, v2, v3, v0}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_51
    invoke-virtual {p1, v0}, Lcom/applovin/impl/k5;->a(Ljava/lang/Throwable;)V

    return-void

    :cond_55
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "No task specified"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;)V
    .registers 5

    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/applovin/impl/f6;->a(Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;J)V

    return-void
.end method

.method public a(Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;J)V
    .registers 11

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/applovin/impl/f6;->a(Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;JZ)V

    return-void
.end method

.method public a(Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;JZ)V
    .registers 13

    if-eqz p1, :cond_4a

    const-wide/16 v0, 0x0

    cmp-long v2, p3, v0

    if-ltz v2, :cond_3d

    iget-boolean v0, p0, Lcom/applovin/impl/f6;->q:Z

    if-eqz v0, :cond_17

    new-instance v1, Lcom/applovin/impl/f6$c;

    iget-object v2, p0, Lcom/applovin/impl/f6;->a:Lcom/applovin/impl/sdk/l;

    move-object v3, p1

    move-object v4, p2

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/applovin/impl/f6$c;-><init>(Lcom/applovin/impl/sdk/l;Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;J)V

    goto :goto_21

    :cond_17
    move-object v3, p1

    move-object v4, p2

    move-wide v5, p3

    new-instance v1, Lcom/applovin/impl/f6$e;

    iget-object p1, p0, Lcom/applovin/impl/f6;->a:Lcom/applovin/impl/sdk/l;

    invoke-direct {v1, p1, v3, v4}, Lcom/applovin/impl/f6$e;-><init>(Lcom/applovin/impl/sdk/l;Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;)V

    :goto_21
    invoke-direct {p0, v1}, Lcom/applovin/impl/f6;->b(Lcom/applovin/impl/f6$e;)Z

    move-result p1

    if-nez p1, :cond_2b

    invoke-direct {p0, v1, v5, v6, p5}, Lcom/applovin/impl/f6;->a(Lcom/applovin/impl/f6$e;JZ)V

    return-void

    :cond_2b
    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result p1

    if-eqz p1, :cond_3c

    iget-object p1, p0, Lcom/applovin/impl/f6;->b:Lcom/applovin/impl/sdk/p;

    invoke-virtual {v3}, Lcom/applovin/impl/k5;->c()Ljava/lang/String;

    move-result-object p2

    const-string p3, "Task execution delayed until after init"

    invoke-virtual {p1, p2, p3}, Lcom/applovin/impl/sdk/p;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3c
    return-void

    :cond_3d
    move-wide v5, p3

    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid delay (millis) specified: "

    invoke-static {v5, v6, p2}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "No task specified"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Lcom/applovin/impl/k5;Lcom/applovin/impl/m3;)V
    .registers 6

    invoke-virtual {p2}, Lcom/applovin/impl/m3;->b()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/applovin/impl/f6;->j:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    if-nez v0, :cond_18

    const/4 v0, 0x1

    invoke-direct {p0, p2, v0}, Lcom/applovin/impl/f6;->b(Ljava/lang/String;I)Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v0

    iget-object v1, p0, Lcom/applovin/impl/f6;->j:Ljava/util/Map;

    invoke-interface {v1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_18
    new-instance p2, Lcom/applovin/impl/f6$e;

    iget-object v1, p0, Lcom/applovin/impl/f6;->a:Lcom/applovin/impl/sdk/l;

    sget-object v2, Lcom/applovin/impl/f6$b;->c:Lcom/applovin/impl/f6$b;

    invoke-direct {p2, v1, p1, v2}, Lcom/applovin/impl/f6$e;-><init>(Lcom/applovin/impl/sdk/l;Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;)V

    invoke-virtual {v0, p2}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public a(Ljava/lang/Runnable;Lcom/applovin/impl/f6$b;)V
    .registers 7

    iget-boolean v0, p0, Lcom/applovin/impl/f6;->p:Z

    if-eqz v0, :cond_1a

    new-instance v0, Lcom/applovin/impl/f6$e;

    iget-object v1, p0, Lcom/applovin/impl/f6;->a:Lcom/applovin/impl/sdk/l;

    new-instance v2, Lcom/applovin/impl/u6;

    const-string v3, "auxiliaryOperation"

    invoke-direct {v2, v1, v3, p1}, Lcom/applovin/impl/u6;-><init>(Lcom/applovin/impl/sdk/l;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-direct {v0, v1, v2, p2}, Lcom/applovin/impl/f6$e;-><init>(Lcom/applovin/impl/sdk/l;Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;)V

    invoke-direct {p0, v0}, Lcom/applovin/impl/f6;->a(Lcom/applovin/impl/f6$e;)Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void

    :cond_1a
    iget-object p2, p0, Lcom/applovin/impl/f6;->c:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    invoke-virtual {p2, p1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public b()Ljava/util/concurrent/ExecutorService;
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/impl/f6;->p:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/applovin/impl/f6;->g:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    return-object v0

    :cond_7
    sget-object v0, Lcom/applovin/impl/f6;->r:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public b(Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;J)Ljava/util/concurrent/ScheduledFuture;
    .registers 7

    iget-boolean v0, p0, Lcom/applovin/impl/f6;->p:Z

    if-eqz v0, :cond_16

    new-instance v0, Lcom/applovin/impl/f6$e;

    iget-object v1, p0, Lcom/applovin/impl/f6;->a:Lcom/applovin/impl/sdk/l;

    invoke-direct {v0, v1, p1, p2}, Lcom/applovin/impl/f6$e;-><init>(Lcom/applovin/impl/sdk/l;Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;)V

    invoke-direct {p0, v0}, Lcom/applovin/impl/f6;->a(Lcom/applovin/impl/f6$e;)Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object p2

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p2, p1, p3, p4, v0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p1

    return-object p1

    :cond_16
    iget-object p2, p0, Lcom/applovin/impl/f6;->c:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p2, p1, p3, p4, v0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p1

    return-object p1
.end method

.method public c()Ljava/util/concurrent/Executor;
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/impl/f6;->p:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/applovin/impl/f6;->e:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    return-object v0

    :cond_7
    iget-object v0, p0, Lcom/applovin/impl/f6;->d:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    return-object v0
.end method

.method public d()Ljava/util/concurrent/ExecutorService;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/f6;->l:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public e()Z
    .registers 2

    invoke-virtual {p0}, Lcom/applovin/impl/f6;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Lcom/applovin/impl/f6;->d()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public f()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/impl/f6;->o:Z

    return v0
.end method

.method public g()V
    .registers 8

    iget-object v0, p0, Lcom/applovin/impl/f6;->n:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_4
    iput-boolean v1, p0, Lcom/applovin/impl/f6;->o:Z

    iget-object v1, p0, Lcom/applovin/impl/f6;->m:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/applovin/impl/f6$e;

    iget-boolean v3, p0, Lcom/applovin/impl/f6;->q:Z

    if-eqz v3, :cond_2c

    check-cast v2, Lcom/applovin/impl/f6$c;

    iget-object v3, v2, Lcom/applovin/impl/f6$e;->d:Lcom/applovin/impl/k5;

    iget-object v4, v2, Lcom/applovin/impl/f6$e;->e:Lcom/applovin/impl/f6$b;

    invoke-static {v2}, Lcom/applovin/impl/f6$c;->a(Lcom/applovin/impl/f6$c;)J

    move-result-wide v5

    invoke-virtual {p0, v3, v4, v5, v6}, Lcom/applovin/impl/f6;->a(Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;J)V

    goto :goto_c

    :catchall_2a
    move-exception v1

    goto :goto_3b

    :cond_2c
    iget-object v3, v2, Lcom/applovin/impl/f6$e;->d:Lcom/applovin/impl/k5;

    iget-object v2, v2, Lcom/applovin/impl/f6$e;->e:Lcom/applovin/impl/f6$b;

    invoke-virtual {p0, v3, v2}, Lcom/applovin/impl/f6;->a(Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;)V

    goto :goto_c

    :cond_34
    iget-object v1, p0, Lcom/applovin/impl/f6;->m:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    monitor-exit v0

    return-void

    :goto_3b
    monitor-exit v0
    :try_end_3c
    .catchall {:try_start_4 .. :try_end_3c} :catchall_2a

    throw v1
.end method

.method public h()V
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/f6;->n:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_4
    iput-boolean v1, p0, Lcom/applovin/impl/f6;->o:Z

    monitor-exit v0

    return-void

    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_8

    throw v1
.end method

###### Class com.applovin.impl.f6.a (com.applovin.impl.f6$a)
.class abstract synthetic Lcom/applovin/impl/f6$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation


# static fields
.field static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/applovin/impl/f6$b;->values()[Lcom/applovin/impl/f6$b;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/applovin/impl/f6$a;->a:[I

    :try_start_9
    sget-object v1, Lcom/applovin/impl/f6$b;->a:Lcom/applovin/impl/f6$b;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/applovin/impl/f6$a;->a:[I

    sget-object v1, Lcom/applovin/impl/f6$b;->b:Lcom/applovin/impl/f6$b;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/applovin/impl/f6$a;->a:[I

    sget-object v1, Lcom/applovin/impl/f6$b;->c:Lcom/applovin/impl/f6$b;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/applovin/impl/f6$a;->a:[I

    sget-object v1, Lcom/applovin/impl/f6$b;->d:Lcom/applovin/impl/f6$b;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    return-void
.end method

###### Class com.applovin.impl.f6.b (com.applovin.impl.f6$b)
.class public final enum Lcom/applovin/impl/f6$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation


# static fields
.field public static final enum a:Lcom/applovin/impl/f6$b;

.field public static final enum b:Lcom/applovin/impl/f6$b;

.field public static final enum c:Lcom/applovin/impl/f6$b;

.field public static final enum d:Lcom/applovin/impl/f6$b;

.field public static final enum e:Lcom/applovin/impl/f6$b;

.field private static final synthetic f:[Lcom/applovin/impl/f6$b;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/applovin/impl/f6$b;

    const-string v1, "CORE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/f6$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/f6$b;->a:Lcom/applovin/impl/f6$b;

    new-instance v0, Lcom/applovin/impl/f6$b;

    const-string v1, "CACHING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/f6$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/f6$b;->b:Lcom/applovin/impl/f6$b;

    new-instance v0, Lcom/applovin/impl/f6$b;

    const-string v1, "MEDIATION"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/f6$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/f6$b;->c:Lcom/applovin/impl/f6$b;

    new-instance v0, Lcom/applovin/impl/f6$b;

    const-string v1, "TIMEOUT"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/f6$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/f6$b;->d:Lcom/applovin/impl/f6$b;

    new-instance v0, Lcom/applovin/impl/f6$b;

    const-string v1, "OTHER"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/f6$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/f6$b;->e:Lcom/applovin/impl/f6$b;

    invoke-static {}, Lcom/applovin/impl/f6$b;->a()[Lcom/applovin/impl/f6$b;

    move-result-object v0

    sput-object v0, Lcom/applovin/impl/f6$b;->f:[Lcom/applovin/impl/f6$b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method private static synthetic a()[Lcom/applovin/impl/f6$b;
    .registers 3

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/applovin/impl/f6$b;

    sget-object v1, Lcom/applovin/impl/f6$b;->a:Lcom/applovin/impl/f6$b;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/f6$b;->b:Lcom/applovin/impl/f6$b;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/f6$b;->c:Lcom/applovin/impl/f6$b;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/f6$b;->d:Lcom/applovin/impl/f6$b;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/f6$b;->e:Lcom/applovin/impl/f6$b;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/applovin/impl/f6$b;
    .registers 2

    const-class v0, Lcom/applovin/impl/f6$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/applovin/impl/f6$b;

    return-object p0
.end method

.method public static values()[Lcom/applovin/impl/f6$b;
    .registers 1

    sget-object v0, Lcom/applovin/impl/f6$b;->f:[Lcom/applovin/impl/f6$b;

    invoke-virtual {v0}, [Lcom/applovin/impl/f6$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/applovin/impl/f6$b;

    return-object v0
.end method

###### Class com.applovin.impl.f6.c (com.applovin.impl.f6$c)
.class Lcom/applovin/impl/f6$c;
.super Lcom/applovin/impl/f6$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field private final f:J


# direct methods
.method public constructor <init>(Lcom/applovin/impl/sdk/l;Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;J)V
    .registers 6

    invoke-direct {p0, p1, p2, p3}, Lcom/applovin/impl/f6$e;-><init>(Lcom/applovin/impl/sdk/l;Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;)V

    iput-wide p4, p0, Lcom/applovin/impl/f6$c;->f:J

    return-void
.end method

.method public static synthetic a(Lcom/applovin/impl/f6$c;)J
    .registers 3

    iget-wide v0, p0, Lcom/applovin/impl/f6$c;->f:J

    return-wide v0
.end method

###### Class com.applovin.impl.f6.d (com.applovin.impl.f6$d)
.class Lcom/applovin/impl/f6$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field private final a:Ljava/lang/String;

.field final synthetic b:Lcom/applovin/impl/f6;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/f6;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/applovin/impl/f6$d;->b:Lcom/applovin/impl/f6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/applovin/impl/f6$d;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AppLovinSdk:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/applovin/impl/f6$d;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/Thread;->setDaemon(Z)V

    iget-object p1, p0, Lcom/applovin/impl/f6$d;->b:Lcom/applovin/impl/f6;

    invoke-static {p1}, Lcom/applovin/impl/f6;->a(Lcom/applovin/impl/f6;)Lcom/applovin/impl/sdk/l;

    move-result-object p1

    sget-object v0, Lcom/applovin/impl/z4;->Q:Lcom/applovin/impl/z4;

    invoke-virtual {p1, v0}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/Thread;->setPriority(I)V

    new-instance p1, Lcom/applovin/impl/f6$d$a;

    invoke-direct {p1, p0}, Lcom/applovin/impl/f6$d$a;-><init>(Lcom/applovin/impl/f6$d;)V

    invoke-virtual {v1, p1}, Ljava/lang/Thread;->setUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    return-object v1
.end method

###### Class com.applovin.impl.f6.d.a (com.applovin.impl.f6$d$a)
.class Lcom/applovin/impl/f6$d$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/applovin/impl/f6$d;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/f6$d;)V
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/f6$d$a;->a:Lcom/applovin/impl/f6$d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 5

    iget-object p1, p0, Lcom/applovin/impl/f6$d$a;->a:Lcom/applovin/impl/f6$d;

    iget-object p1, p1, Lcom/applovin/impl/f6$d;->b:Lcom/applovin/impl/f6;

    invoke-static {p1}, Lcom/applovin/impl/f6;->b(Lcom/applovin/impl/f6;)Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result p1

    if-eqz p1, :cond_1c

    iget-object p1, p0, Lcom/applovin/impl/f6$d$a;->a:Lcom/applovin/impl/f6$d;

    iget-object p1, p1, Lcom/applovin/impl/f6$d;->b:Lcom/applovin/impl/f6;

    invoke-static {p1}, Lcom/applovin/impl/f6;->b(Lcom/applovin/impl/f6;)Lcom/applovin/impl/sdk/p;

    move-result-object p1

    const-string v0, "TaskManager"

    const-string v1, "Caught unhandled exception"

    invoke-virtual {p1, v0, v1, p2}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1c
    return-void
.end method

###### Class com.applovin.impl.f6.e (com.applovin.impl.f6$e)
.class Lcom/applovin/impl/f6$e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# instance fields
.field private final a:Lcom/applovin/impl/sdk/l;

.field private final b:Ljava/lang/String;

.field private final c:Lcom/applovin/impl/sdk/p;

.field protected final d:Lcom/applovin/impl/k5;

.field protected final e:Lcom/applovin/impl/f6$b;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/sdk/l;Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/f6$e;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/impl/f6$e;->c:Lcom/applovin/impl/sdk/p;

    invoke-virtual {p2}, Lcom/applovin/impl/k5;->c()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/impl/f6$e;->b:Ljava/lang/String;

    iput-object p2, p0, Lcom/applovin/impl/f6$e;->d:Lcom/applovin/impl/k5;

    iput-object p3, p0, Lcom/applovin/impl/f6$e;->e:Lcom/applovin/impl/f6$b;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    const-string v0, " queue finished task "

    :try_start_2
    invoke-static {}, Lcom/applovin/impl/p0;->a()V

    iget-object v1, p0, Lcom/applovin/impl/f6$e;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v1}, Lcom/applovin/impl/sdk/l;->G0()Z

    move-result v1

    if-eqz v1, :cond_38

    iget-object v1, p0, Lcom/applovin/impl/f6$e;->d:Lcom/applovin/impl/k5;

    invoke-virtual {v1}, Lcom/applovin/impl/k5;->d()Z

    move-result v1

    if-eqz v1, :cond_16

    goto :goto_38

    :cond_16
    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v1

    if-eqz v1, :cond_28

    iget-object v1, p0, Lcom/applovin/impl/f6$e;->c:Lcom/applovin/impl/sdk/p;

    iget-object v2, p0, Lcom/applovin/impl/f6$e;->b:Ljava/lang/String;

    const-string v3, "Task re-scheduled..."

    invoke-virtual {v1, v2, v3}, Lcom/applovin/impl/sdk/p;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_28

    :catchall_26
    move-exception v1

    goto :goto_83

    :cond_28
    :goto_28
    iget-object v1, p0, Lcom/applovin/impl/f6$e;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v1}, Lcom/applovin/impl/sdk/l;->s0()Lcom/applovin/impl/f6;

    move-result-object v1

    iget-object v2, p0, Lcom/applovin/impl/f6$e;->d:Lcom/applovin/impl/k5;

    iget-object v3, p0, Lcom/applovin/impl/f6$e;->e:Lcom/applovin/impl/f6$b;

    const-wide/16 v4, 0x7d0

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/applovin/impl/f6;->a(Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;J)V

    goto :goto_5b

    :cond_38
    :goto_38
    iget-object v1, p0, Lcom/applovin/impl/f6$e;->d:Lcom/applovin/impl/k5;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    iget-object v3, p0, Lcom/applovin/impl/f6$e;->a:Lcom/applovin/impl/sdk/l;

    sget-object v4, Lcom/applovin/impl/z4;->v:Lcom/applovin/impl/z4;

    invoke-virtual {v3, v4}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/applovin/impl/k5;->b(Ljava/lang/Thread;J)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v1

    iget-object v2, p0, Lcom/applovin/impl/f6$e;->d:Lcom/applovin/impl/k5;

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    if-eqz v1, :cond_5b

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/concurrent/Future;->cancel(Z)Z
    :try_end_5b
    .catchall {:try_start_2 .. :try_end_5b} :catchall_26

    :cond_5b
    :goto_5b
    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v1

    if-eqz v1, :cond_c1

    iget-object v1, p0, Lcom/applovin/impl/f6$e;->c:Lcom/applovin/impl/sdk/p;

    iget-object v2, p0, Lcom/applovin/impl/f6$e;->b:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/applovin/impl/f6$e;->e:Lcom/applovin/impl/f6$b;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/applovin/impl/f6$e;->d:Lcom/applovin/impl/k5;

    invoke-virtual {v0}, Lcom/applovin/impl/k5;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/applovin/impl/sdk/p;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :goto_83
    :try_start_83
    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v2

    if-eqz v2, :cond_95

    iget-object v2, p0, Lcom/applovin/impl/f6$e;->c:Lcom/applovin/impl/sdk/p;

    iget-object v3, p0, Lcom/applovin/impl/f6$e;->b:Ljava/lang/String;

    const-string v4, "Task failed execution"

    invoke-virtual {v2, v3, v4, v1}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_95

    :catchall_93
    move-exception v1

    goto :goto_c2

    :cond_95
    :goto_95
    iget-object v2, p0, Lcom/applovin/impl/f6$e;->d:Lcom/applovin/impl/k5;

    invoke-virtual {v2, v1}, Lcom/applovin/impl/k5;->a(Ljava/lang/Throwable;)V
    :try_end_9a
    .catchall {:try_start_83 .. :try_end_9a} :catchall_93

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v1

    if-eqz v1, :cond_c1

    iget-object v1, p0, Lcom/applovin/impl/f6$e;->c:Lcom/applovin/impl/sdk/p;

    iget-object v2, p0, Lcom/applovin/impl/f6$e;->b:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/applovin/impl/f6$e;->e:Lcom/applovin/impl/f6$b;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/applovin/impl/f6$e;->d:Lcom/applovin/impl/k5;

    invoke-virtual {v0}, Lcom/applovin/impl/k5;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/applovin/impl/sdk/p;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c1
    return-void

    :goto_c2
    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v2

    if-eqz v2, :cond_e9

    iget-object v2, p0, Lcom/applovin/impl/f6$e;->c:Lcom/applovin/impl/sdk/p;

    iget-object v3, p0, Lcom/applovin/impl/f6$e;->b:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/applovin/impl/f6$e;->e:Lcom/applovin/impl/f6$b;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/applovin/impl/f6$e;->d:Lcom/applovin/impl/k5;

    invoke-virtual {v0}, Lcom/applovin/impl/k5;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Lcom/applovin/impl/sdk/p;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e9
    throw v1
.end method

###### Class com.applovin.impl.f9 (com.applovin.impl.f9)
.class public final synthetic Lcom/applovin/impl/f9;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Executor;


# instance fields
.field public final synthetic a:Lcom/applovin/impl/f6;

.field public final synthetic b:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/applovin/impl/f6;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/f9;->a:Lcom/applovin/impl/f6;

    iput-object p2, p0, Lcom/applovin/impl/f9;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final execute(Ljava/lang/Runnable;)V
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/f9;->a:Lcom/applovin/impl/f6;

    iget-object v1, p0, Lcom/applovin/impl/f9;->b:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/applovin/impl/f6;->c(Lcom/applovin/impl/f6;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.applovin.impl.g9 (com.applovin.impl.g9)
.class public final synthetic Lcom/applovin/impl/g9;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field public final synthetic b:Lcom/applovin/impl/f6$e;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/ScheduledThreadPoolExecutor;Lcom/applovin/impl/f6$e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/g9;->a:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    iput-object p2, p0, Lcom/applovin/impl/g9;->b:Lcom/applovin/impl/f6$e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/g9;->a:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    iget-object v1, p0, Lcom/applovin/impl/g9;->b:Lcom/applovin/impl/f6$e;

    invoke-static {v0, v1}, Lcom/applovin/impl/f6;->b(Ljava/util/concurrent/ScheduledThreadPoolExecutor;Lcom/applovin/impl/f6$e;)V

    return-void
.end method
