###### Class ea.f (ea.f)
.class public final Lea/f;
.super Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(Lcom/huawei/hmf/tasks/Task;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<TResult:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/huawei/hmf/tasks/Task<",
            "TTResult;>;)TTResult;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/concurrent/ExecutionException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_5d

    invoke-virtual {p0}, Lcom/huawei/hmf/tasks/Task;->c()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-virtual {p0}, Lcom/huawei/hmf/tasks/Task;->d()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-virtual {p0}, Lcom/huawei/hmf/tasks/Task;->b()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_1b
    new-instance v0, Ljava/util/concurrent/ExecutionException;

    invoke-virtual {p0}, Lcom/huawei/hmf/tasks/Task;->a()Ljava/lang/Exception;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/concurrent/ExecutionException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_25
    new-instance v0, Lfa/h$a;

    invoke-direct {v0}, Lfa/h$a;-><init>()V

    move-object v1, p0

    check-cast v1, Lfa/f;

    sget-object v2, Lea/e;->c:Lea/e;

    iget-object v3, v2, Lea/e;->b:Lfa/a$a;

    new-instance v4, Lfa/e;

    invoke-direct {v4, v3, v0}, Lfa/e;-><init>(Lfa/a$a;Lea/c;)V

    invoke-virtual {v1, v4}, Lfa/f;->e(Lea/a;)V

    iget-object v2, v2, Lea/e;->b:Lfa/a$a;

    new-instance v3, Lfa/c;

    invoke-direct {v3, v2, v0}, Lfa/c;-><init>(Lfa/a$a;Lea/b;)V

    invoke-virtual {v1, v3}, Lfa/f;->e(Lea/a;)V

    iget-object v0, v0, Lfa/h$a;->a:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->await()V

    invoke-virtual {p0}, Lcom/huawei/hmf/tasks/Task;->d()Z

    move-result v0

    if-eqz v0, :cond_53

    invoke-virtual {p0}, Lcom/huawei/hmf/tasks/Task;->b()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_53
    new-instance v0, Ljava/util/concurrent/ExecutionException;

    invoke-virtual {p0}, Lcom/huawei/hmf/tasks/Task;->a()Ljava/lang/Exception;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/concurrent/ExecutionException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_5d
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "await must not be called on the UI thread"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
