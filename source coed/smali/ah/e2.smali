###### Class ah.e2 (ah.e2)
.class public final Lah/e2;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lah/e2;

.field public static b:Z

.field public static c:Z

.field public static final d:Lah/p2;

.field public static final e:Lah/i0;

.field public static final f:Lah/v0;

.field public static final g:Lah/q5;

.field public static final h:Lah/d5;

.field public static final i:Lah/v1;

.field public static j:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field public static k:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lah/e2;

    invoke-direct {v0}, Lah/e2;-><init>()V

    sput-object v0, Lah/e2;->a:Lah/e2;

    new-instance v0, Lah/p2;

    invoke-direct {v0}, Lah/p2;-><init>()V

    sput-object v0, Lah/e2;->d:Lah/p2;

    new-instance v0, Lah/i0;

    invoke-direct {v0}, Lah/i0;-><init>()V

    sput-object v0, Lah/e2;->e:Lah/i0;

    new-instance v0, Lah/v0;

    invoke-direct {v0}, Lah/p;-><init>()V

    sput-object v0, Lah/e2;->f:Lah/v0;

    new-instance v0, Lah/q5;

    invoke-direct {v0}, Lah/q5;-><init>()V

    sput-object v0, Lah/e2;->g:Lah/q5;

    new-instance v0, Lah/d5;

    invoke-direct {v0}, Lah/d5;-><init>()V

    sput-object v0, Lah/e2;->h:Lah/d5;

    new-instance v0, Lah/v1;

    invoke-direct {v0}, Lah/v1;-><init>()V

    sput-object v0, Lah/e2;->i:Lah/v1;

    invoke-static {}, Lah/e2;->c()Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/util/concurrent/ScheduledThreadPoolExecutor;)V
    .registers 4

    if-nez p0, :cond_3

    goto :goto_3d

    :cond_3
    const/4 v0, 0x6

    new-array v0, v0, [Lah/p;

    sget-object v1, Lah/e2;->d:Lah/p2;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lah/e2;->i:Lah/v1;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lah/e2;->e:Lah/i0;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lah/e2;->f:Lah/v0;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lah/e2;->g:Lah/q5;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lah/e2;->h:Lah/d5;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lah/p;

    iput-object p0, v1, Lah/p;->a:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    goto :goto_2e

    :cond_3d
    :goto_3d
    return-void
.end method

.method public static b(Lwc/h;Lpc/l;I)Lag/y;
    .registers 7

    new-instance v0, Lag/y;

    invoke-direct {v0}, Lag/y;-><init>()V

    new-instance v1, Lah/g;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p1, v0}, Lah/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p0}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_53

    const/4 p1, 0x1

    if-gt p2, p1, :cond_2a

    invoke-interface {p0}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_53

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p1}, Lah/g;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1c

    :cond_2a
    invoke-static {p2}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    invoke-interface {p0}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_32
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_46

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    new-instance v2, Lah/a2;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v1, p2}, Lah/a2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_32

    :cond_46
    invoke-interface {p1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    const-wide v1, 0x7fffffffffffffffL

    sget-object p0, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p1, v1, v2, p0}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    :cond_53
    return-object v0
.end method

.method public static c()Ljava/util/concurrent/ScheduledThreadPoolExecutor;
    .registers 3

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    const/4 v1, 0x4

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-instance v1, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    invoke-direct {v1, v0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(I)V

    new-instance v0, Lah/e2$a;

    invoke-direct {v0}, Lah/e2$a;-><init>()V

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->setThreadFactory(Ljava/util/concurrent/ThreadFactory;)V

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    const/16 v2, 0xc

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->setMaximumPoolSize(I)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->setExecuteExistingDelayedTasksAfterShutdownPolicy(Z)V

    sput-object v1, Lah/e2;->j:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    return-object v1
.end method

.method public static d(Ljava/util/List;ILpc/l;)V
    .registers 10

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-le p1, v1, :cond_6b

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-gt v2, v1, :cond_b

    goto :goto_6b

    :cond_b
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    new-array v1, p1, [Ljava/util/LinkedList;

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1c
    if-ge v4, p1, :cond_28

    new-instance v5, Ljava/util/LinkedList;

    invoke-direct {v5}, Ljava/util/LinkedList;-><init>()V

    aput-object v5, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    :cond_28
    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v4, 0x0

    :goto_2f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_49

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v6, v4, 0x1

    if-ltz v4, :cond_45

    rem-int/2addr v4, p1

    aget-object v4, v1, v4

    invoke-virtual {v4, v5}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    move v4, v6

    goto :goto_2f

    :cond_45
    invoke-static {}, Ldc/l;->N()V

    throw v0

    :cond_49
    invoke-static {p1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object p0

    :goto_4d
    if-ge v3, p1, :cond_5d

    aget-object v0, v1, v3

    new-instance v4, Lah/d2;

    const/4 v5, 0x0

    invoke-direct {v4, v2, v0, p2, v5}, Lah/d2;-><init>(Ljava/lang/Object;Ljava/util/List;Ljava/lang/Object;I)V

    invoke-interface {p0, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_4d

    :cond_5d
    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    const-wide p1, 0x7fffffffffffffffL

    sget-object v0, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p0, p1, p2, v0}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    return-void

    :cond_6b
    :goto_6b
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6f
    :goto_6f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_8f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    :try_start_79
    invoke-interface {p2, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1
    :try_end_83
    .catch Ljava/lang/InterruptedException; {:try_start_79 .. :try_end_83} :catch_89
    .catch Ljava/lang/Exception; {:try_start_79 .. :try_end_83} :catch_87

    const/4 v1, 0x2

    if-ne p1, v1, :cond_6f

    goto :goto_8f

    :catch_87
    move-exception p1

    goto :goto_8b

    :catch_89
    nop

    goto :goto_6f

    :goto_8b
    invoke-static {p1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_6f

    :cond_8f
    :goto_8f
    return-void
.end method

.method public static e(Ljava/lang/Number;Lpc/a;)V
    .registers 5

    sget-object v0, Lah/e2;->j:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    if-nez v0, :cond_5

    goto :goto_b

    :cond_5
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v1

    if-eqz v1, :cond_c

    :goto_b
    return-void

    :cond_c
    new-instance v1, Lag/f0;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2}, Lag/f0;-><init>(Lpc/a;I)V

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, p0, p1, v2}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    return-void
.end method

.method public static synthetic f(Lah/e2;Lpc/a;)V
    .registers 3

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, p1}, Lah/e2;->e(Ljava/lang/Number;Lpc/a;)V

    return-void
.end method

.method public static g()V
    .registers 4

    const/4 v0, 0x1

    sput-boolean v0, Lah/e2;->k:Z

    sget-object v1, Llg/a;->a:Lag/x;

    sget-object v1, Lnl;->a:Lnl;

    invoke-virtual {v1}, Lnl;->l()V

    sput-boolean v0, Llg/a;->b:Z

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v0

    const/16 v2, 0x19

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lag/h0;->m(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-instance v1, Lah/e;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lah/e;-><init>(I)V

    invoke-static {v0, v1}, Lah/e2;->e(Ljava/lang/Number;Lpc/a;)V

    return-void
.end method

.method public static h(J)V
    .registers 5

    const/4 v0, 0x1

    sput-boolean v0, Lah/e2;->c:Z

    sget-object v1, Lah/e2;->j:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    if-nez v1, :cond_c

    new-instance v1, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    invoke-direct {v1, v0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(I)V

    :cond_c
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v0

    if-eqz v0, :cond_13

    return-void

    :cond_13
    new-instance v0, Lah/z1;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v0, p0, p1, v2}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    return-void
.end method

.method public static i(Lah/e2;)V
    .registers 7

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    long-to-double v2, v2

    mul-double v0, v0, v2

    double-to-long v0, v0

    const/16 v4, 0x14

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    mul-double v4, v4, v2

    double-to-long v2, v4

    invoke-static {v0, v1, v2, v3}, Lag/h0;->m(JJ)J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v1}, Lah/e2;->h(J)V

    return-void
.end method

###### Class ah.e2.a (ah.e2$a)
.class public final Lah/e2$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final a:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lah/e2$a;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method


# virtual methods
.method public final newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 5

    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Lah/e2$a;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v1

    const-string v2, "exec-"

    invoke-static {v1, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    return-object v0
.end method
