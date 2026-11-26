###### Class zc.f (zc.f)
.class public final Lzc/f;
.super Ljava/lang/Object;


# direct methods
.method public static a(Lzc/c0;Lad/g;Lpc/p;I)Lzc/k0;
    .registers 5

    const/4 v0, 0x1

    and-int/2addr p3, v0

    if-eqz p3, :cond_6

    sget-object p1, Lgc/g;->a:Lgc/g;

    :cond_6
    invoke-static {p0, p1}, Lzc/w;->b(Lzc/c0;Lgc/f;)Lgc/f;

    move-result-object p0

    new-instance p1, Lzc/k0;

    invoke-direct {p1, p0, v0}, Lzc/a;-><init>(Lgc/f;Z)V

    sget-object p0, Lzc/e0;->a:Lzc/e0;

    invoke-virtual {p1, p0, p1, p2}, Lzc/a;->l0(Lzc/e0;Lzc/a;Lpc/p;)V

    return-object p1
.end method

.method public static b(Lzc/c0;Lgc/f;Lpc/p;I)Lzc/z1;
    .registers 5

    and-int/lit8 v0, p3, 0x1

    if-eqz v0, :cond_6

    sget-object p1, Lgc/g;->a:Lgc/g;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_d

    sget-object p3, Lzc/e0;->a:Lzc/e0;

    goto :goto_f

    :cond_d
    sget-object p3, Lzc/e0;->d:Lzc/e0;

    :goto_f
    invoke-static {p0, p1}, Lzc/w;->b(Lzc/c0;Lgc/f;)Lgc/f;

    move-result-object p0

    sget-object p1, Lzc/e0;->b:Lzc/e0;

    if-ne p3, p1, :cond_1d

    new-instance p1, Lzc/r1;

    invoke-direct {p1, p0, p2}, Lzc/r1;-><init>(Lgc/f;Lpc/p;)V

    goto :goto_23

    :cond_1d
    new-instance p1, Lzc/z1;

    const/4 v0, 0x1

    invoke-direct {p1, p0, v0}, Lzc/a;-><init>(Lgc/f;Z)V

    :goto_23
    invoke-virtual {p1, p3, p1, p2}, Lzc/a;->l0(Lzc/e0;Lzc/a;Lpc/p;)V

    return-object p1
.end method

.method public static final c(Lgc/f;Lpc/p;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lgc/f;",
            "Lpc/p<",
            "-",
            "Lzc/c0;",
            "-",
            "Lgc/d<",
            "-TT;>;+",
            "Ljava/lang/Object;",
            ">;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    sget-object v1, Lgc/e$a;->a:Lgc/e$a;

    invoke-interface {p0, v1}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v2

    check-cast v2, Lgc/e;

    sget-object v3, Lgc/g;->a:Lgc/g;

    const/4 v4, 0x1

    if-nez v2, :cond_2c

    invoke-static {}, Lzc/c2;->a()Lzc/w0;

    move-result-object v2

    invoke-interface {p0, v2}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object p0

    invoke-static {v3, p0, v4}, Lzc/w;->a(Lgc/f;Lgc/f;Z)Lgc/f;

    move-result-object p0

    sget-object v3, Lzc/r0;->a:Lgd/c;

    if-eq p0, v3, :cond_4c

    invoke-interface {p0, v1}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v1

    if-nez v1, :cond_4c

    invoke-interface {p0, v3}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object p0

    goto :goto_4c

    :cond_2c
    instance-of v5, v2, Lzc/w0;

    if-eqz v5, :cond_32

    check-cast v2, Lzc/w0;

    :cond_32
    sget-object v2, Lzc/c2;->a:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lzc/w0;

    invoke-static {v3, p0, v4}, Lzc/w;->a(Lgc/f;Lgc/f;Z)Lgc/f;

    move-result-object p0

    sget-object v3, Lzc/r0;->a:Lgd/c;

    if-eq p0, v3, :cond_4c

    invoke-interface {p0, v1}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v1

    if-nez v1, :cond_4c

    invoke-interface {p0, v3}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object p0

    :cond_4c
    :goto_4c
    new-instance v1, Lzc/d;

    invoke-direct {v1, p0, v0, v2}, Lzc/d;-><init>(Lgc/f;Ljava/lang/Thread;Lzc/w0;)V

    sget-object p0, Lzc/e0;->a:Lzc/e0;

    invoke-virtual {v1, p0, v1, p1}, Lzc/a;->l0(Lzc/e0;Lzc/a;Lpc/p;)V

    const/4 p0, 0x0

    iget-object p1, v1, Lzc/d;->e:Lzc/w0;

    if-eqz p1, :cond_5e

    invoke-virtual {p1, p0}, Lzc/w0;->V(Z)V

    :cond_5e
    :goto_5e
    :try_start_5e
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_98

    if-eqz p1, :cond_6d

    invoke-virtual {p1}, Lzc/w0;->W()J

    move-result-wide v2

    goto :goto_72

    :catchall_6b
    move-exception v0

    goto :goto_a1

    :cond_6d
    const-wide v2, 0x7fffffffffffffffL

    :goto_72
    invoke-virtual {v1}, Lzc/p1;->x()Z

    move-result v0

    if-nez v0, :cond_7c

    invoke-static {v1, v2, v3}, Ljava/util/concurrent/locks/LockSupport;->parkNanos(Ljava/lang/Object;J)V
    :try_end_7b
    .catchall {:try_start_5e .. :try_end_7b} :catchall_6b

    goto :goto_5e

    :cond_7c
    if-eqz p1, :cond_81

    invoke-virtual {p1, p0}, Lzc/w0;->T(Z)V

    :cond_81
    invoke-virtual {v1}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lzc/j;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Lzc/s;

    if-eqz p1, :cond_91

    move-object p1, p0

    check-cast p1, Lzc/s;

    goto :goto_92

    :cond_91
    const/4 p1, 0x0

    :goto_92
    if-nez p1, :cond_95

    return-object p0

    :cond_95
    iget-object p0, p1, Lzc/s;->a:Ljava/lang/Throwable;

    throw p0

    :cond_98
    :try_start_98
    new-instance v0, Ljava/lang/InterruptedException;

    invoke-direct {v0}, Ljava/lang/InterruptedException;-><init>()V

    invoke-virtual {v1, v0}, Lzc/p1;->C(Ljava/lang/Object;)Z

    throw v0
    :try_end_a1
    .catchall {:try_start_98 .. :try_end_a1} :catchall_6b

    :goto_a1
    if-eqz p1, :cond_a6

    invoke-virtual {p1, p0}, Lzc/w0;->T(Z)V

    :cond_a6
    throw v0
.end method

.method public static final d(Lgc/f;Lpc/p;Lgc/d;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lgc/f;",
            "Lpc/p<",
            "-",
            "Lzc/c0;",
            "-",
            "Lgc/d<",
            "-TT;>;+",
            "Ljava/lang/Object;",
            ">;",
            "Lgc/d<",
            "-TT;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-interface {p2}, Lgc/d;->getContext()Lgc/f;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v2, Lzc/x;->a:Lzc/x;

    invoke-interface {p0, v1, v2}, Lgc/f;->fold(Ljava/lang/Object;Lpc/p;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1a

    invoke-interface {v0, p0}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object p0

    goto :goto_1e

    :cond_1a
    invoke-static {v0, p0, v2}, Lzc/w;->a(Lgc/f;Lgc/f;Z)Lgc/f;

    move-result-object p0

    :goto_1e
    invoke-static {p0}, La1/h;->i(Lgc/f;)V

    if-ne p0, v0, :cond_2d

    new-instance v0, Led/w;

    invoke-direct {v0, p2, p0}, Led/w;-><init>(Lgc/d;Lgc/f;)V

    invoke-static {v0, v0, p1}, Lzc/g0;->d(Led/w;Led/w;Lpc/p;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_2d
    sget-object v1, Lgc/e$a;->a:Lgc/e$a;

    invoke-interface {p0, v1}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v3

    invoke-interface {v0, v1}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v0

    invoke-static {v3, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    new-instance v0, Lzc/i2;

    invoke-direct {v0, p2, p0}, Lzc/i2;-><init>(Lgc/d;Lgc/f;)V

    const/4 p0, 0x0

    iget-object p2, v0, Lzc/a;->c:Lgc/f;

    invoke-static {p2, p0}, Led/b0;->b(Lgc/f;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :try_start_49
    invoke-static {v0, v0, p1}, Lzc/g0;->d(Led/w;Led/w;Lpc/p;)Ljava/lang/Object;

    move-result-object p1
    :try_end_4d
    .catchall {:try_start_49 .. :try_end_4d} :catchall_51

    invoke-static {p2, p0}, Led/b0;->a(Lgc/f;Ljava/lang/Object;)V

    return-object p1

    :catchall_51
    move-exception p1

    invoke-static {p2, p0}, Led/b0;->a(Lgc/f;Ljava/lang/Object;)V

    throw p1

    :cond_56
    new-instance v0, Lzc/o0;

    invoke-direct {v0, p2, p0}, Led/w;-><init>(Lgc/d;Lgc/f;)V

    invoke-static {p1, v0, v0}, Lag/w;->q(Lpc/p;Lzc/a;Lzc/a;)V

    sget-object p0, Lzc/o0;->e:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    :cond_60
    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result p1

    if-eqz p1, :cond_83

    const/4 p0, 0x2

    if-ne p1, p0, :cond_7b

    invoke-virtual {v0}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lzc/j;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Lzc/s;

    if-nez p1, :cond_76

    return-object p0

    :cond_76
    check-cast p0, Lzc/s;

    iget-object p0, p0, Lzc/s;->a:Ljava/lang/Throwable;

    throw p0

    :cond_7b
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Already suspended"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_83
    const/4 p1, 0x1

    invoke-virtual {p0, v0, v2, p1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result p1

    if-eqz p1, :cond_60

    sget-object p0, Lhc/a;->a:Lhc/a;

    return-object p0
.end method
