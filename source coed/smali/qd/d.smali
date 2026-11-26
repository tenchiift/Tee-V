###### Class qd.d (qd.d)
.class public final Lqd/d;
.super Ljava/lang/Object;

# interfaces
.implements Lu3/b;


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/lang/Object;

.field public final d:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lbc/a;Lbc/a;Li7/u;Lbc/a;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqd/d;->a:Ljava/lang/Object;

    iput-object p2, p0, Lqd/d;->b:Ljava/lang/Object;

    iput-object p3, p0, Lqd/d;->c:Ljava/lang/Object;

    iput-object p4, p0, Lqd/d;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lkd/s;)V
    .registers 14

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    if-eqz p1, :cond_c

    new-instance v1, Lag/l;

    invoke-direct {v1, p1}, Lag/l;-><init>(Ljava/lang/Object;)V

    goto :goto_23

    :cond_c
    new-instance p1, Lqd/c;

    const-string v1, "callback-"

    const/4 v2, 0x5

    invoke-direct {p1, v1, v2}, Lqd/c;-><init>(Ljava/lang/String;I)V

    invoke-static {p1}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v1, Lqd/a;

    invoke-direct {v1, p1, v0}, Lqd/a;-><init>(Ljava/util/concurrent/ExecutorService;Z)V

    new-instance p1, Lag/l;

    invoke-direct {p1, v1}, Lag/l;-><init>(Ljava/lang/Object;)V

    move-object v1, p1

    :goto_23
    iput-object v1, p0, Lqd/d;->a:Ljava/lang/Object;

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Runtime;->availableProcessors()I

    move-result p1

    const/4 v1, 0x2

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    mul-int/lit8 v4, p1, 0x2

    new-instance v9, Lqd/c;

    const-string p1, "io-"

    const/4 v11, 0x1

    invoke-direct {v9, p1, v11}, Lqd/c;-><init>(Ljava/lang/String;I)V

    new-instance v8, Lqd/f;

    invoke-direct {v8, v0}, Lqd/f;-><init>(I)V

    new-instance v2, Ljava/util/concurrent/ThreadPoolExecutor;

    const-wide/16 v5, 0xf

    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const/4 v3, 0x0

    move-object v10, v8

    invoke-direct/range {v2 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    new-instance p1, Lqd/a;

    invoke-direct {p1, v2, v11}, Lqd/a;-><init>(Ljava/util/concurrent/ExecutorService;Z)V

    new-instance v2, Lag/l;

    invoke-direct {v2, p1}, Lag/l;-><init>(Ljava/lang/Object;)V

    iput-object v2, p0, Lqd/d;->b:Ljava/lang/Object;

    new-instance p1, Lqd/a;

    new-instance v2, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v7, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v8, Ljava/util/concurrent/SynchronousQueue;

    invoke-direct {v8}, Ljava/util/concurrent/SynchronousQueue;-><init>()V

    new-instance v9, Lqd/c;

    const-string v3, "mg-"

    invoke-direct {v9, v3, v11}, Lqd/c;-><init>(Ljava/lang/String;I)V

    const/4 v3, 0x0

    const v4, 0x7fffffff

    const-wide/16 v5, 0x0

    invoke-direct/range {v2 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-direct {p1, v2, v0}, Lqd/a;-><init>(Ljava/util/concurrent/ExecutorService;Z)V

    new-instance v0, Lag/l;

    invoke-direct {v0, p1}, Lag/l;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lqd/d;->c:Ljava/lang/Object;

    new-instance p1, Lqd/a;

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/SynchronousQueue;

    invoke-direct {v9}, Ljava/util/concurrent/SynchronousQueue;-><init>()V

    new-instance v10, Lqd/c;

    const-string v0, "sv-"

    invoke-direct {v10, v0, v1}, Lqd/c;-><init>(Ljava/lang/String;I)V

    const/4 v4, 0x0

    const v5, 0x7fffffff

    move-object v8, v7

    const-wide/16 v6, 0x0

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-direct {p1, v3, v11}, Lqd/a;-><init>(Ljava/util/concurrent/ExecutorService;Z)V

    new-instance v0, Lag/l;

    invoke-direct {v0, p1}, Lag/l;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lqd/d;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public get()Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Lqd/d;->a:Ljava/lang/Object;

    check-cast v0, Lbc/a;

    invoke-interface {v0}, Lbc/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Executor;

    iget-object v1, p0, Lqd/d;->b:Ljava/lang/Object;

    check-cast v1, Lbc/a;

    invoke-interface {v1}, Lbc/a;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ly3/c;

    iget-object v2, p0, Lqd/d;->c:Ljava/lang/Object;

    check-cast v2, Li7/u;

    invoke-virtual {v2}, Li7/u;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx3/m;

    iget-object v3, p0, Lqd/d;->d:Ljava/lang/Object;

    check-cast v3, Lbc/a;

    invoke-interface {v3}, Lbc/a;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lz3/b;

    new-instance v4, Lx3/l;

    invoke-direct {v4, v0, v1, v2, v3}, Lx3/l;-><init>(Ljava/util/concurrent/Executor;Ly3/c;Lx3/m;Lz3/b;)V

    return-object v4
.end method
