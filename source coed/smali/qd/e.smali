###### Class qd.e (qd.e)
.class public final Lqd/e;
.super Ljava/lang/Object;


# static fields
.field public static final f:J


# instance fields
.field public a:Ljava/util/concurrent/FutureTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/FutureTask<",
            "*>;"
        }
    .end annotation
.end field

.field public final b:Ljava/util/concurrent/locks/ReentrantLock;

.field public final c:Ljava/util/concurrent/locks/Condition;

.field public d:Z

.field public final e:Lag/l;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x5

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v0

    sput-wide v0, Lqd/e;->f:J

    return-void
.end method

.method public constructor <init>(Lag/l;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqd/e;->e:Lag/l;

    new-instance p1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {p1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object p1, p0, Lqd/e;->b:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->newCondition()Ljava/util/concurrent/locks/Condition;

    move-result-object p1

    iput-object p1, p0, Lqd/e;->c:Ljava/util/concurrent/locks/Condition;

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 2

    iget-object v0, p0, Lqd/e;->a:Ljava/util/concurrent/FutureTask;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/util/concurrent/FutureTask;->isCancelled()Z

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x1

    return v0
.end method

.method public final b()V
    .registers 3

    iget-object v0, p0, Lqd/e;->b:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v1, 0x1

    :try_start_6
    iput-boolean v1, p0, Lqd/e;->d:Z

    iget-object v1, p0, Lqd/e;->c:Ljava/util/concurrent/locks/Condition;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Condition;->signalAll()V

    sget-object v1, Lcc/r;->a:Lcc/r;
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_13

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_13
    move-exception v1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method

.method public final c(Ljava/lang/Runnable;)V
    .registers 5

    iget-object v0, p0, Lqd/e;->b:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const/4 v1, 0x0

    :try_start_6
    iput-boolean v1, p0, Lqd/e;->d:Z

    new-instance v1, Ljava/util/concurrent/FutureTask;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/lang/Runnable;Ljava/lang/Object;)V

    iput-object v1, p0, Lqd/e;->a:Ljava/util/concurrent/FutureTask;

    iget-object p1, p0, Lqd/e;->e:Lag/l;

    iget-object p1, p1, Lag/l;->a:Ljava/lang/Object;

    check-cast p1, Lkd/s;

    invoke-interface {p1, v1}, Lkd/s;->execute(Ljava/lang/Runnable;)Z

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_1b
    .catchall {:try_start_6 .. :try_end_1b} :catchall_1f

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_1f
    move-exception p1

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p1
.end method

.method public final d()V
    .registers 4

    iget-object v0, p0, Lqd/e;->b:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    :try_start_5
    iget-object v1, p0, Lqd/e;->a:Ljava/util/concurrent/FutureTask;

    if-eqz v1, :cond_10

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    goto :goto_10

    :catchall_e
    move-exception v1

    goto :goto_19

    :cond_10
    :goto_10
    const/4 v1, 0x0

    iput-object v1, p0, Lqd/e;->a:Ljava/util/concurrent/FutureTask;

    sget-object v1, Lcc/r;->a:Lcc/r;
    :try_end_15
    .catchall {:try_start_5 .. :try_end_15} :catchall_e

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :goto_19
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method
