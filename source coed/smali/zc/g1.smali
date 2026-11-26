###### Class zc.g1 (zc.g1)
.class public final Lzc/g1;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "kotlinx.coroutines.InterruptibleKt$runInterruptible$2"
    f = "Interruptible.kt"
    l = {}
    m = "invokeSuspend"
.end annotation


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public final synthetic b:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lpc/a;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/a<",
            "Ljava/lang/Object;",
            ">;",
            "Lgc/d<",
            "-",
            "Lzc/g1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lzc/g1;->b:Lpc/a;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lic/i;-><init>(ILgc/d;)V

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

    new-instance v0, Lzc/g1;

    iget-object v1, p0, Lzc/g1;->b:Lpc/a;

    invoke-direct {v0, v1, p2}, Lzc/g1;-><init>(Lpc/a;Lgc/d;)V

    iput-object p1, v0, Lzc/g1;->a:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Lzc/g1;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Lzc/g1;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Lzc/g1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, Lzc/g1;->a:Ljava/lang/Object;

    check-cast p1, Lzc/c0;

    invoke-interface {p1}, Lzc/c0;->getCoroutineContext()Lgc/f;

    move-result-object p1

    iget-object v0, p0, Lzc/g1;->b:Lpc/a;

    :try_start_d
    new-instance v3, Lzc/d2;

    invoke-static {p1}, La1/h;->j(Lgc/f;)Lzc/j1;

    move-result-object p1

    invoke-direct {v3, p1}, Lzc/d2;-><init>(Lzc/j1;)V

    instance-of v1, p1, Lzc/p1;

    const/4 v8, 0x1

    if-eqz v1, :cond_22

    check-cast p1, Lzc/p1;

    invoke-virtual {p1, v8, v8, v3}, Lzc/p1;->V(ZZLzc/f1;)Lzc/s0;

    move-result-object p1

    goto :goto_33

    :cond_22
    new-instance v1, Lzc/n1;

    const-class v4, Lzc/f1;

    const-string v5, "invoke"

    const-string v6, "invoke(Ljava/lang/Throwable;)V"

    const/4 v7, 0x0

    const/4 v2, 0x1

    invoke-direct/range {v1 .. v7}, Lkotlin/jvm/internal/k;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {p1, v8, v8, v1}, Lzc/j1;->K(ZZLzc/n1;)Lzc/s0;

    move-result-object p1

    :goto_33
    iput-object p1, v3, Lzc/d2;->c:Lzc/s0;

    sget-object p1, Lzc/d2;->d:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    :cond_37
    invoke-virtual {p1, v3}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v1

    if-eqz v1, :cond_49

    const/4 p1, 0x2

    if-eq v1, p1, :cond_50

    const/4 p1, 0x3

    if-ne v1, p1, :cond_44

    goto :goto_50

    :cond_44
    invoke-static {v1}, Lzc/d2;->c(I)V

    const/4 p1, 0x0

    throw p1

    :cond_49
    const/4 v2, 0x0

    invoke-virtual {p1, v3, v1, v2}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v1
    :try_end_4e
    .catch Ljava/lang/InterruptedException; {:try_start_d .. :try_end_4e} :catch_58

    if-eqz v1, :cond_37

    :cond_50
    :goto_50
    :try_start_50
    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object p1
    :try_end_54
    .catchall {:try_start_50 .. :try_end_54} :catchall_5b

    :try_start_54
    invoke-virtual {v3}, Lzc/d2;->b()V

    return-object p1

    :catch_58
    move-exception v0

    move-object p1, v0

    goto :goto_61

    :catchall_5b
    move-exception v0

    move-object p1, v0

    invoke-virtual {v3}, Lzc/d2;->b()V

    throw p1
    :try_end_61
    .catch Ljava/lang/InterruptedException; {:try_start_54 .. :try_end_61} :catch_58

    :goto_61
    new-instance v0, Ljava/util/concurrent/CancellationException;

    const-string v1, "Blocking call was interrupted due to parent cancellation"

    invoke-direct {v0, v1}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object p1

    throw p1
.end method
