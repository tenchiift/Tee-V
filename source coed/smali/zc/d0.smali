###### Class zc.d0 (zc.d0)
.class public final Lzc/d0;
.super Ljava/lang/Object;


# direct methods
.method public static final a(Lgc/f;)Led/e;
    .registers 3

    new-instance v0, Led/e;

    sget-object v1, Lzc/j1$a;->a:Lzc/j1$a;

    invoke-interface {p0, v1}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v1

    if-eqz v1, :cond_b

    goto :goto_14

    :cond_b
    new-instance v1, Lzc/m1;

    invoke-direct {v1}, Lzc/m1;-><init>()V

    invoke-interface {p0, v1}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object p0

    :goto_14
    invoke-direct {v0, p0}, Led/e;-><init>(Lgc/f;)V

    return-object v0
.end method

.method public static final b()Led/e;
    .registers 3

    new-instance v0, Led/e;

    new-instance v1, Lzc/a2;

    invoke-direct {v1}, Lzc/m1;-><init>()V

    sget-object v2, Lzc/r0;->a:Lgd/c;

    sget-object v2, Led/r;->a:Lad/g;

    invoke-static {v1, v2}, Lgc/f$a;->a(Lgc/f;Lgc/f;)Lgc/f;

    move-result-object v1

    invoke-direct {v0, v1}, Led/e;-><init>(Lgc/f;)V

    return-object v0
.end method

.method public static c(Lzc/c0;)V
    .registers 4

    invoke-interface {p0}, Lzc/c0;->getCoroutineContext()Lgc/f;

    move-result-object v0

    sget-object v1, Lzc/j1$a;->a:Lzc/j1$a;

    invoke-interface {v0, v1}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v0

    check-cast v0, Lzc/j1;

    if-eqz v0, :cond_13

    const/4 p0, 0x0

    invoke-interface {v0, p0}, Lzc/j1;->a(Ljava/util/concurrent/CancellationException;)V

    return-void

    :cond_13
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Scope cannot be cancelled because it does not have a job: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final d(Lpc/p;Lgc/d;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Lpc/p<",
            "-",
            "Lzc/c0;",
            "-",
            "Lgc/d<",
            "-TR;>;+",
            "Ljava/lang/Object;",
            ">;",
            "Lgc/d<",
            "-TR;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    new-instance v0, Led/w;

    invoke-interface {p1}, Lgc/d;->getContext()Lgc/f;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Led/w;-><init>(Lgc/d;Lgc/f;)V

    invoke-static {v0, v0, p0}, Lzc/g0;->d(Led/w;Led/w;Lpc/p;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final e(Lzc/c0;)Z
    .registers 2

    invoke-interface {p0}, Lzc/c0;->getCoroutineContext()Lgc/f;

    move-result-object p0

    sget-object v0, Lzc/j1$a;->a:Lzc/j1$a;

    invoke-interface {p0, v0}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object p0

    check-cast p0, Lzc/j1;

    if-eqz p0, :cond_13

    invoke-interface {p0}, Lzc/j1;->isActive()Z

    move-result p0

    return p0

    :cond_13
    const/4 p0, 0x1

    return p0
.end method

.method public static final f(Lzc/c0;Lgc/f;)Led/e;
    .registers 3

    new-instance v0, Led/e;

    invoke-interface {p0}, Lzc/c0;->getCoroutineContext()Lgc/f;

    move-result-object p0

    invoke-interface {p0, p1}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object p0

    invoke-direct {v0, p0}, Led/e;-><init>(Lgc/f;)V

    return-object v0
.end method
