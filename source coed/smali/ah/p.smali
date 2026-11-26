###### Class ah.p (ah.p)
.class public abstract Lah/p;
.super Ljava/lang/Object;


# instance fields
.field public a:Ljava/util/concurrent/ScheduledThreadPoolExecutor;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static d(Lah/p;JLjava/lang/Runnable;I)V
    .registers 12

    const/16 v0, 0x64

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_10

    const/4 p4, 0x0

    goto :goto_11

    :cond_10
    const/4 p4, 0x1

    :goto_11
    new-instance v2, Lah/n;

    invoke-direct {v2, p4, p3, p0}, Lah/n;-><init>(ZLjava/lang/Runnable;Lah/p;)V

    move-object v1, p0

    move-wide v5, p1

    invoke-virtual/range {v1 .. v6}, Lah/p;->b(Ljava/lang/Runnable;JJ)V

    return-void
.end method


# virtual methods
.method public abstract a()V
.end method

.method public final declared-synchronized b(Ljava/lang/Runnable;JJ)V
    .registers 15

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lah/p;->a:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move-object v0, v1

    :cond_7
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_2f

    if-eqz v0, :cond_f

    monitor-exit p0

    return-void

    :cond_f
    :try_start_f
    new-instance v3, Lah/o;

    const/4 v0, 0x0

    invoke-direct {v3, p1, v0}, Lah/o;-><init>(Ljava/lang/Object;I)V

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x64

    cmp-long p1, p4, v4

    if-lez p1, :cond_32

    iget-object p1, p0, Lah/p;->a:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    if-nez p1, :cond_23

    move-object v2, v1

    goto :goto_24

    :cond_23
    move-object v2, p1

    :goto_24
    invoke-static {p2, p3, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    move-wide v6, p4

    invoke-virtual/range {v2 .. v8}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    goto :goto_41

    :catchall_2f
    move-exception v0

    move-object p1, v0

    goto :goto_43

    :cond_32
    iget-object p1, p0, Lah/p;->a:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    if-nez p1, :cond_37

    goto :goto_38

    :cond_37
    move-object v1, p1

    :goto_38
    invoke-static {p2, p3, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    sget-object p3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v3, p1, p2, p3}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_41
    .catchall {:try_start_f .. :try_end_41} :catchall_2f

    :goto_41
    monitor-exit p0

    return-void

    :goto_43
    :try_start_43
    monitor-exit p0
    :try_end_44
    .catchall {:try_start_43 .. :try_end_44} :catchall_2f

    throw p1
.end method

.method public abstract c()V
.end method
