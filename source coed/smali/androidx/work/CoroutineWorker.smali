###### Class androidx.work.CoroutineWorker (androidx.work.CoroutineWorker)
.class public abstract Landroidx/work/CoroutineWorker;
.super Landroidx/work/ListenableWorker;


# instance fields
.field private final coroutineContext:Lzc/y;

.field private final future:Lv2/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv2/c<",
            "Landroidx/work/ListenableWorker$a;",
            ">;"
        }
    .end annotation
.end field

.field private final job:Lzc/q;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroidx/work/ListenableWorker;-><init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V

    new-instance p1, Lzc/m1;

    invoke-direct {p1}, Lzc/m1;-><init>()V

    iput-object p1, p0, Landroidx/work/CoroutineWorker;->job:Lzc/q;

    new-instance p1, Lv2/c;

    invoke-direct {p1}, Lv2/a;-><init>()V

    iput-object p1, p0, Landroidx/work/CoroutineWorker;->future:Lv2/c;

    new-instance p2, Landroidx/work/CoroutineWorker$a;

    invoke-direct {p2, p0}, Landroidx/work/CoroutineWorker$a;-><init>(Landroidx/work/CoroutineWorker;)V

    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getTaskExecutor()Lw2/a;

    move-result-object v0

    check-cast v0, Lw2/b;

    iget-object v0, v0, Lw2/b;->a:Lu2/i;

    invoke-virtual {p1, p2, v0}, Lv2/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    sget-object p1, Lzc/r0;->a:Lgd/c;

    iput-object p1, p0, Landroidx/work/CoroutineWorker;->coroutineContext:Lzc/y;

    return-void
.end method

.method public static synthetic getCoroutineContext$annotations()V
    .registers 0

    return-void
.end method

.method public static synthetic getForegroundInfo$suspendImpl(Landroidx/work/CoroutineWorker;Lgc/d;)Ljava/lang/Object;
    .registers 2

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Not implemented"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public abstract doWork(Lgc/d;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "-",
            "Landroidx/work/ListenableWorker$a;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method

.method public getCoroutineContext()Lzc/y;
    .registers 2

    iget-object v0, p0, Landroidx/work/CoroutineWorker;->coroutineContext:Lzc/y;

    return-object v0
.end method

.method public getForegroundInfo(Lgc/d;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "-",
            "Lk2/g;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-static {p0, p1}, Landroidx/work/CoroutineWorker;->getForegroundInfo$suspendImpl(Landroidx/work/CoroutineWorker;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final getForegroundInfoAsync()Lt9/a;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lt9/a<",
            "Lk2/g;",
            ">;"
        }
    .end annotation

    new-instance v0, Lzc/m1;

    invoke-direct {v0}, Lzc/m1;-><init>()V

    invoke-virtual {p0}, Landroidx/work/CoroutineWorker;->getCoroutineContext()Lzc/y;

    move-result-object v1

    invoke-virtual {v1, v0}, Lgc/a;->plus(Lgc/f;)Lgc/f;

    move-result-object v1

    invoke-static {v1}, Lzc/d0;->a(Lgc/f;)Led/e;

    move-result-object v1

    new-instance v2, Lk2/j;

    invoke-direct {v2, v0}, Lk2/j;-><init>(Lzc/m1;)V

    new-instance v0, Landroidx/work/CoroutineWorker$b;

    const/4 v3, 0x0

    invoke-direct {v0, v2, p0, v3}, Landroidx/work/CoroutineWorker$b;-><init>(Lk2/j;Landroidx/work/CoroutineWorker;Lgc/d;)V

    const/4 v4, 0x3

    invoke-static {v1, v3, v0, v4}, Lzc/f;->b(Lzc/c0;Lgc/f;Lpc/p;I)Lzc/z1;

    return-object v2
.end method

.method public final getFuture$work_runtime_ktx_release()Lv2/c;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lv2/c<",
            "Landroidx/work/ListenableWorker$a;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Landroidx/work/CoroutineWorker;->future:Lv2/c;

    return-object v0
.end method

.method public final getJob$work_runtime_ktx_release()Lzc/q;
    .registers 2

    iget-object v0, p0, Landroidx/work/CoroutineWorker;->job:Lzc/q;

    return-object v0
.end method

.method public final onStopped()V
    .registers 3

    invoke-super {p0}, Landroidx/work/ListenableWorker;->onStopped()V

    iget-object v0, p0, Landroidx/work/CoroutineWorker;->future:Lv2/c;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lv2/a;->cancel(Z)Z

    return-void
.end method

.method public final setForeground(Lk2/g;Lgc/d;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lk2/g;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Landroidx/work/ListenableWorker;->setForegroundAsync(Lk2/g;)Lt9/a;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v0

    if-eqz v0, :cond_19

    :try_start_a
    invoke-interface {p1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p1
    :try_end_e
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_a .. :try_end_e} :catch_f

    goto :goto_34

    :catch_f
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    if-nez p2, :cond_17

    goto :goto_18

    :cond_17
    move-object p1, p2

    :goto_18
    throw p1

    :cond_19
    new-instance v0, Lzc/i;

    invoke-static {p2}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object p2

    const/4 v1, 0x1

    invoke-direct {v0, v1, p2}, Lzc/i;-><init>(ILgc/d;)V

    invoke-virtual {v0}, Lzc/i;->s()V

    new-instance p2, Lj8/b;

    invoke-direct {p2, v1, v0, p1}, Lj8/b;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lk2/e;->a:Lk2/e;

    invoke-interface {p1, p2, v1}, Lt9/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    invoke-virtual {v0}, Lzc/i;->r()Ljava/lang/Object;

    move-result-object p1

    :goto_34
    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p1, p2, :cond_39

    return-object p1

    :cond_39
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

.method public final setProgress(Landroidx/work/b;Lgc/d;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/work/b;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Landroidx/work/ListenableWorker;->setProgressAsync(Landroidx/work/b;)Lt9/a;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v0

    if-eqz v0, :cond_19

    :try_start_a
    invoke-interface {p1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p1
    :try_end_e
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_a .. :try_end_e} :catch_f

    goto :goto_34

    :catch_f
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    if-nez p2, :cond_17

    goto :goto_18

    :cond_17
    move-object p1, p2

    :goto_18
    throw p1

    :cond_19
    new-instance v0, Lzc/i;

    invoke-static {p2}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object p2

    const/4 v1, 0x1

    invoke-direct {v0, v1, p2}, Lzc/i;-><init>(ILgc/d;)V

    invoke-virtual {v0}, Lzc/i;->s()V

    new-instance p2, Lj8/b;

    invoke-direct {p2, v1, v0, p1}, Lj8/b;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lk2/e;->a:Lk2/e;

    invoke-interface {p1, p2, v1}, Lt9/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    invoke-virtual {v0}, Lzc/i;->r()Ljava/lang/Object;

    move-result-object p1

    :goto_34
    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p1, p2, :cond_39

    return-object p1

    :cond_39
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

.method public final startWork()Lt9/a;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lt9/a<",
            "Landroidx/work/ListenableWorker$a;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Landroidx/work/CoroutineWorker;->getCoroutineContext()Lzc/y;

    move-result-object v0

    iget-object v1, p0, Landroidx/work/CoroutineWorker;->job:Lzc/q;

    invoke-virtual {v0, v1}, Lgc/a;->plus(Lgc/f;)Lgc/f;

    move-result-object v0

    invoke-static {v0}, Lzc/d0;->a(Lgc/f;)Led/e;

    move-result-object v0

    new-instance v1, Landroidx/work/CoroutineWorker$c;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroidx/work/CoroutineWorker$c;-><init>(Landroidx/work/CoroutineWorker;Lgc/d;)V

    const/4 v3, 0x3

    invoke-static {v0, v2, v1, v3}, Lzc/f;->b(Lzc/c0;Lgc/f;Lpc/p;I)Lzc/z1;

    iget-object v0, p0, Landroidx/work/CoroutineWorker;->future:Lv2/c;

    return-object v0
.end method

###### Class androidx.work.CoroutineWorker.a (androidx.work.CoroutineWorker$a)
.class public final Landroidx/work/CoroutineWorker$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/work/CoroutineWorker;


# direct methods
.method public constructor <init>(Landroidx/work/CoroutineWorker;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/work/CoroutineWorker$a;->a:Landroidx/work/CoroutineWorker;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Landroidx/work/CoroutineWorker$a;->a:Landroidx/work/CoroutineWorker;

    invoke-virtual {v0}, Landroidx/work/CoroutineWorker;->getFuture$work_runtime_ktx_release()Lv2/c;

    move-result-object v0

    iget-object v0, v0, Lv2/a;->a:Ljava/lang/Object;

    instance-of v0, v0, Lv2/a$b;

    if-eqz v0, :cond_16

    iget-object v0, p0, Landroidx/work/CoroutineWorker$a;->a:Landroidx/work/CoroutineWorker;

    invoke-virtual {v0}, Landroidx/work/CoroutineWorker;->getJob$work_runtime_ktx_release()Lzc/q;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lzc/j1;->a(Ljava/util/concurrent/CancellationException;)V

    :cond_16
    return-void
.end method

###### Class androidx.work.CoroutineWorker.b (androidx.work.CoroutineWorker$b)
.class public final Landroidx/work/CoroutineWorker$b;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lic/i;",
        "Lpc/p<",
        "Lzc/c0;",
        "Lgc/d<",
        "-",
        "Lcc/r;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lic/e;
    c = "androidx.work.CoroutineWorker$getForegroundInfoAsync$1"
    f = "CoroutineWorker.kt"
    l = {
        0x86
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:Lk2/j;

.field public b:I

.field public final synthetic c:Lk2/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lk2/j<",
            "Lk2/g;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic d:Landroidx/work/CoroutineWorker;


# direct methods
.method public constructor <init>(Lk2/j;Landroidx/work/CoroutineWorker;Lgc/d;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lk2/j<",
            "Lk2/g;",
            ">;",
            "Landroidx/work/CoroutineWorker;",
            "Lgc/d<",
            "-",
            "Landroidx/work/CoroutineWorker$b;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Landroidx/work/CoroutineWorker$b;->c:Lk2/j;

    iput-object p2, p0, Landroidx/work/CoroutineWorker$b;->d:Landroidx/work/CoroutineWorker;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance p1, Landroidx/work/CoroutineWorker$b;

    iget-object v0, p0, Landroidx/work/CoroutineWorker$b;->c:Lk2/j;

    iget-object v1, p0, Landroidx/work/CoroutineWorker$b;->d:Landroidx/work/CoroutineWorker;

    invoke-direct {p1, v0, v1, p2}, Landroidx/work/CoroutineWorker$b;-><init>(Lk2/j;Landroidx/work/CoroutineWorker;Lgc/d;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Landroidx/work/CoroutineWorker$b;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Landroidx/work/CoroutineWorker$b;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Landroidx/work/CoroutineWorker$b;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget v0, p0, Landroidx/work/CoroutineWorker$b;->b:I

    const/4 v1, 0x1

    if-eqz v0, :cond_15

    if-ne v0, v1, :cond_d

    iget-object v0, p0, Landroidx/work/CoroutineWorker$b;->a:Lk2/j;

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_29

    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_15
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object v0, p0, Landroidx/work/CoroutineWorker$b;->c:Lk2/j;

    iput-object v0, p0, Landroidx/work/CoroutineWorker$b;->a:Lk2/j;

    iput v1, p0, Landroidx/work/CoroutineWorker$b;->b:I

    iget-object p1, p0, Landroidx/work/CoroutineWorker$b;->d:Landroidx/work/CoroutineWorker;

    invoke-virtual {p1, p0}, Landroidx/work/CoroutineWorker;->getForegroundInfo(Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object v1, Lhc/a;->a:Lhc/a;

    if-ne p1, v1, :cond_29

    return-object v1

    :cond_29
    :goto_29
    iget-object v0, v0, Lk2/j;->a:Lv2/c;

    invoke-virtual {v0, p1}, Lv2/c;->i(Ljava/lang/Object;)Z

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class androidx.work.CoroutineWorker.c (androidx.work.CoroutineWorker$c)
.class public final Landroidx/work/CoroutineWorker$c;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lic/i;",
        "Lpc/p<",
        "Lzc/c0;",
        "Lgc/d<",
        "-",
        "Lcc/r;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lic/e;
    c = "androidx.work.CoroutineWorker$startWork$1"
    f = "CoroutineWorker.kt"
    l = {
        0x44
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public final synthetic b:Landroidx/work/CoroutineWorker;


# direct methods
.method public constructor <init>(Landroidx/work/CoroutineWorker;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/work/CoroutineWorker;",
            "Lgc/d<",
            "-",
            "Landroidx/work/CoroutineWorker$c;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Landroidx/work/CoroutineWorker$c;->b:Landroidx/work/CoroutineWorker;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance p1, Landroidx/work/CoroutineWorker$c;

    iget-object v0, p0, Landroidx/work/CoroutineWorker$c;->b:Landroidx/work/CoroutineWorker;

    invoke-direct {p1, v0, p2}, Landroidx/work/CoroutineWorker$c;-><init>(Landroidx/work/CoroutineWorker;Lgc/d;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Landroidx/work/CoroutineWorker$c;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Landroidx/work/CoroutineWorker$c;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Landroidx/work/CoroutineWorker$c;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iget v0, p0, Landroidx/work/CoroutineWorker$c;->a:I

    const/4 v1, 0x1

    iget-object v2, p0, Landroidx/work/CoroutineWorker$c;->b:Landroidx/work/CoroutineWorker;

    if-eqz v0, :cond_17

    if-ne v0, v1, :cond_f

    :try_start_9
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_d

    goto :goto_25

    :catchall_d
    move-exception p1

    goto :goto_2f

    :cond_f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_17
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    :try_start_1a
    iput v1, p0, Landroidx/work/CoroutineWorker$c;->a:I

    invoke-virtual {v2, p0}, Landroidx/work/CoroutineWorker;->doWork(Lgc/d;)Ljava/lang/Object;

    move-result-object p1
    :try_end_20
    .catchall {:try_start_1a .. :try_end_20} :catchall_d

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_25

    return-object v0

    :cond_25
    :goto_25
    :try_start_25
    check-cast p1, Landroidx/work/ListenableWorker$a;

    invoke-virtual {v2}, Landroidx/work/CoroutineWorker;->getFuture$work_runtime_ktx_release()Lv2/c;

    move-result-object v0

    invoke-virtual {v0, p1}, Lv2/c;->i(Ljava/lang/Object;)Z
    :try_end_2e
    .catchall {:try_start_25 .. :try_end_2e} :catchall_d

    goto :goto_36

    :goto_2f
    invoke-virtual {v2}, Landroidx/work/CoroutineWorker;->getFuture$work_runtime_ktx_release()Lv2/c;

    move-result-object v0

    invoke-virtual {v0, p1}, Lv2/c;->j(Ljava/lang/Throwable;)Z

    :goto_36
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
