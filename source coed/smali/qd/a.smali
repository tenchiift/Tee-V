###### Class qd.a (qd.a)
.class public final Lqd/a;
.super Ljava/lang/Object;

# interfaces
.implements Lkd/s;


# static fields
.field public static final c:J


# instance fields
.field public final a:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/util/concurrent/ExecutorService;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    sget v0, Lkd/n;->b:I

    int-to-long v0, v0

    sput-wide v0, Lqd/a;->c:J

    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/ExecutorService;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p2, p0, Lqd/a;->b:Z

    new-instance p2, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {p2, p1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lqd/a;->a:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method


# virtual methods
.method public final execute(Ljava/lang/Runnable;)Z
    .registers 4

    iget-object v0, p0, Lqd/a;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/ExecutorService;

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    :try_start_b
    invoke-interface {v0, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_e
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_b .. :try_end_e} :catch_10

    const/4 p1, 0x1

    return p1

    :catch_10
    :cond_10
    return v1
.end method

.method public final terminate()V
    .registers 5

    iget-object v0, p0, Lqd/a;->a:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_2a

    iget-boolean v1, p0, Lqd/a;->b:Z

    if-nez v1, :cond_13

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-void

    :cond_13
    :try_start_13
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    sget-wide v1, Lqd/a;->c:J

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v1, v2, v3}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1

    if-nez v1, :cond_2a

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;
    :try_end_23
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_23} :catch_24

    return-void

    :catch_24
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    invoke-static {}, Landroidx/lifecycle/s;->x()V

    :cond_2a
    return-void
.end method
