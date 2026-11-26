###### Class zc.a (zc.a)
.class public abstract Lzc/a;
.super Lzc/p1;

# interfaces
.implements Lgc/d;
.implements Lzc/c0;


# instance fields
.field public final c:Lgc/f;


# direct methods
.method public constructor <init>(Lgc/f;Z)V
    .registers 3

    invoke-direct {p0, p2}, Lzc/p1;-><init>(Z)V

    sget-object p2, Lzc/j1$a;->a:Lzc/j1$a;

    invoke-interface {p1, p2}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object p2

    check-cast p2, Lzc/j1;

    invoke-virtual {p0, p2}, Lzc/p1;->U(Lzc/j1;)V

    invoke-interface {p1, p0}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object p1

    iput-object p1, p0, Lzc/a;->c:Lgc/f;

    return-void
.end method


# virtual methods
.method public final F()Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, " was cancelled"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final T(Lzc/u;)V
    .registers 3

    iget-object v0, p0, Lzc/a;->c:Lgc/f;

    invoke-static {v0, p1}, Lzc/a0;->a(Lgc/f;Ljava/lang/Throwable;)V

    return-void
.end method

.method public final d0(Ljava/lang/Object;)V
    .registers 4

    instance-of v0, p1, Lzc/s;

    if-eqz v0, :cond_17

    check-cast p1, Lzc/s;

    iget-object v0, p1, Lzc/s;->a:Ljava/lang/Throwable;

    sget-object v1, Lzc/s;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    invoke-virtual {p0, v0, p1}, Lzc/a;->j0(Ljava/lang/Throwable;Z)V

    return-void

    :cond_17
    invoke-virtual {p0, p1}, Lzc/a;->k0(Ljava/lang/Object;)V

    return-void
.end method

.method public final getContext()Lgc/f;
    .registers 2

    iget-object v0, p0, Lzc/a;->c:Lgc/f;

    return-object v0
.end method

.method public final getCoroutineContext()Lgc/f;
    .registers 2

    iget-object v0, p0, Lzc/a;->c:Lgc/f;

    return-object v0
.end method

.method public j0(Ljava/lang/Throwable;Z)V
    .registers 3

    return-void
.end method

.method public k0(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    return-void
.end method

.method public final l0(Lzc/e0;Lzc/a;Lpc/p;)V
    .registers 7

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    if-eqz p1, :cond_56

    const/4 v0, 0x1

    if-eq p1, v0, :cond_55

    const/4 v0, 0x2

    if-eq p1, v0, :cond_48

    const/4 v1, 0x3

    if-ne p1, v1, :cond_42

    :try_start_f
    iget-object p1, p0, Lzc/a;->c:Lgc/f;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Led/b0;->b(Lgc/f;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_16
    .catchall {:try_start_f .. :try_end_16} :catchall_33

    :try_start_16
    instance-of v2, p3, Lic/a;

    if-nez v2, :cond_21

    invoke-static {p3, p2, p0}, Landroidx/appcompat/widget/i;->v(Lpc/p;Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p2

    goto :goto_28

    :catchall_1f
    move-exception p2

    goto :goto_35

    :cond_21
    invoke-static {v0, p3}, Lkotlin/jvm/internal/d0;->b(ILjava/lang/Object;)V

    invoke-interface {p3, p2, p0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_28
    .catchall {:try_start_16 .. :try_end_28} :catchall_1f

    :goto_28
    :try_start_28
    invoke-static {p1, v1}, Led/b0;->a(Lgc/f;Ljava/lang/Object;)V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_33

    sget-object p1, Lhc/a;->a:Lhc/a;

    if-eq p2, p1, :cond_55

    invoke-virtual {p0, p2}, Lzc/a;->resumeWith(Ljava/lang/Object;)V

    return-void

    :catchall_33
    move-exception p1

    goto :goto_39

    :goto_35
    :try_start_35
    invoke-static {p1, v1}, Led/b0;->a(Lgc/f;Ljava/lang/Object;)V

    throw p2
    :try_end_39
    .catchall {:try_start_35 .. :try_end_39} :catchall_33

    :goto_39
    new-instance p2, Lcc/k$a;

    invoke-direct {p2, p1}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p0, p2}, Lzc/a;->resumeWith(Ljava/lang/Object;)V

    return-void

    :cond_42
    new-instance p1, Lcc/h;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_48
    invoke-static {p2, p0, p3}, Landroidx/appcompat/widget/i;->i(Lgc/d;Lgc/d;Lpc/p;)Lgc/d;

    move-result-object p1

    invoke-static {p1}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object p1

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-interface {p1, p2}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    :cond_55
    return-void

    :cond_56
    invoke-static {p3, p2, p0}, Lag/w;->q(Lpc/p;Lzc/a;Lzc/a;)V

    return-void
.end method

.method public final resumeWith(Ljava/lang/Object;)V
    .registers 4

    invoke-static {p1}, Lcc/k;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_d

    :cond_7
    new-instance p1, Lzc/s;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lzc/s;-><init>(Ljava/lang/Throwable;Z)V

    :goto_d
    invoke-virtual {p0, p1}, Lzc/p1;->Z(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lzc/j;->c:Led/z;

    if-ne p1, v0, :cond_16

    return-void

    :cond_16
    invoke-virtual {p0, p1}, Lzc/a;->z(Ljava/lang/Object;)V

    return-void
.end method
