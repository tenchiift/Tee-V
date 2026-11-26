###### Class zc.i (zc.i)
.class public Lzc/i;
.super Lzc/p0;

# interfaces
.implements Lzc/h;
.implements Lic/d;
.implements Lzc/k2;


# static fields
.field public static final synthetic f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

.field public static final synthetic g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

.field public static final synthetic h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;


# instance fields
.field private volatile synthetic _decisionAndIndex$volatile:I

.field private volatile synthetic _parentHandle$volatile:Ljava/lang/Object;

.field private volatile synthetic _state$volatile:Ljava/lang/Object;

.field public final d:Lgc/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lgc/d<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final e:Lgc/f;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "_decisionAndIndex$volatile"

    const-class v1, Lzc/i;

    invoke-static {v1, v0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    move-result-object v0

    sput-object v0, Lzc/i;->f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    const-string v0, "_state$volatile"

    const-class v2, Ljava/lang/Object;

    invoke-static {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lzc/i;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const-string v0, "_parentHandle$volatile"

    invoke-static {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lzc/i;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    return-void
.end method

.method public constructor <init>(ILgc/d;)V
    .registers 3

    invoke-direct {p0, p1}, Lzc/p0;-><init>(I)V

    iput-object p2, p0, Lzc/i;->d:Lgc/d;

    invoke-interface {p2}, Lgc/d;->getContext()Lgc/f;

    move-result-object p1

    iput-object p1, p0, Lzc/i;->e:Lgc/f;

    const p1, 0x1fffffff

    iput p1, p0, Lzc/i;->_decisionAndIndex$volatile:I

    sget-object p1, Lzc/b;->a:Lzc/b;

    iput-object p1, p0, Lzc/i;->_state$volatile:Ljava/lang/Object;

    return-void
.end method

.method public static C(Lzc/v1;Ljava/lang/Object;ILpc/l;)Ljava/lang/Object;
    .registers 10

    instance-of v0, p1, Lzc/s;

    if-eqz v0, :cond_5

    return-object p1

    :cond_5
    const/4 v0, 0x1

    if-eq p2, v0, :cond_d

    const/4 v0, 0x2

    if-ne p2, v0, :cond_c

    goto :goto_d

    :cond_c
    return-object p1

    :cond_d
    :goto_d
    if-nez p3, :cond_14

    instance-of p2, p0, Lzc/g;

    if-nez p2, :cond_14

    return-object p1

    :cond_14
    new-instance v0, Lzc/r;

    instance-of p2, p0, Lzc/g;

    if-eqz p2, :cond_1e

    check-cast p0, Lzc/g;

    :goto_1c
    move-object v2, p0

    goto :goto_20

    :cond_1e
    const/4 p0, 0x0

    goto :goto_1c

    :goto_20
    const/4 v4, 0x0

    const/16 v5, 0x10

    move-object v1, p1

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lzc/r;-><init>(Ljava/lang/Object;Lzc/g;Lpc/l;Ljava/lang/Throwable;I)V

    return-object v0
.end method

.method public static x(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "It\'s prohibited to register multiple handlers, tried to register "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ", already has "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final A(Ljava/lang/Object;ILpc/l;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "I",
            "Lpc/l<",
            "-",
            "Ljava/lang/Throwable;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    :goto_0
    sget-object v0, Lzc/i;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lzc/v1;

    if-eqz v2, :cond_2b

    move-object v2, v1

    check-cast v2, Lzc/v1;

    invoke-static {v2, p1, p2, p3}, Lzc/i;->C(Lzc/v1;Ljava/lang/Object;ILpc/l;)Ljava/lang/Object;

    move-result-object v2

    :cond_11
    invoke-virtual {v0, p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    invoke-virtual {p0}, Lzc/i;->w()Z

    move-result p1

    if-nez p1, :cond_20

    invoke-virtual {p0}, Lzc/i;->n()V

    :cond_20
    invoke-virtual {p0, p2}, Lzc/i;->p(I)V

    return-void

    :cond_24
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, v1, :cond_11

    goto :goto_0

    :cond_2b
    instance-of p2, v1, Lzc/k;

    if-eqz p2, :cond_43

    check-cast v1, Lzc/k;

    sget-object p2, Lzc/k;->c:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    const/4 v0, 0x0

    const/4 v2, 0x1

    invoke-virtual {p2, v1, v0, v2}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result p2

    if-eqz p2, :cond_43

    if-eqz p3, :cond_42

    iget-object p1, v1, Lzc/s;->a:Ljava/lang/Throwable;

    invoke-virtual {p0, p3, p1}, Lzc/i;->i(Lpc/l;Ljava/lang/Throwable;)V

    :cond_42
    return-void

    :cond_43
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Already resumed, but proposed with update "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final B(Lzc/y;Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lzc/y;",
            "TT;)V"
        }
    .end annotation

    iget-object v0, p0, Lzc/i;->d:Lgc/d;

    instance-of v1, v0, Led/h;

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    check-cast v0, Led/h;

    goto :goto_b

    :cond_a
    move-object v0, v2

    :goto_b
    if-eqz v0, :cond_10

    iget-object v0, v0, Led/h;->d:Lzc/y;

    goto :goto_11

    :cond_10
    move-object v0, v2

    :goto_11
    if-ne v0, p1, :cond_15

    const/4 p1, 0x4

    goto :goto_17

    :cond_15
    iget p1, p0, Lzc/p0;->c:I

    :goto_17
    invoke-virtual {p0, p2, p1, v2}, Lzc/i;->A(Ljava/lang/Object;ILpc/l;)V

    return-void
.end method

.method public final D(Lpc/l;Ljava/lang/Object;)Led/z;
    .registers 8

    sget-object v0, Lzc/j;->a:Led/z;

    :goto_2
    sget-object v1, Lzc/i;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lzc/v1;

    if-eqz v3, :cond_2c

    move-object v3, v2

    check-cast v3, Lzc/v1;

    iget v4, p0, Lzc/p0;->c:I

    invoke-static {v3, p2, v4, p1}, Lzc/i;->C(Lzc/v1;Ljava/lang/Object;ILpc/l;)Ljava/lang/Object;

    move-result-object v3

    :cond_15
    invoke-virtual {v1, p0, v2, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_25

    invoke-virtual {p0}, Lzc/i;->w()Z

    move-result p1

    if-nez p1, :cond_24

    invoke-virtual {p0}, Lzc/i;->n()V

    :cond_24
    return-object v0

    :cond_25
    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eq v4, v2, :cond_15

    goto :goto_2

    :cond_2c
    const/4 p1, 0x0

    return-object p1
.end method

.method public final a(Ljava/lang/Object;Ljava/util/concurrent/CancellationException;)V
    .registers 9

    :goto_0
    sget-object p1, Lzc/i;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v0, v1, Lzc/v1;

    if-nez v0, :cond_5f

    instance-of v0, v1, Lzc/s;

    if-eqz v0, :cond_f

    goto :goto_56

    :cond_f
    instance-of v0, v1, Lzc/r;

    if-eqz v0, :cond_46

    move-object v0, v1

    check-cast v0, Lzc/r;

    iget-object v2, v0, Lzc/r;->e:Ljava/lang/Throwable;

    if-nez v2, :cond_3e

    const/4 v2, 0x0

    const/16 v3, 0xf

    invoke-static {v0, v2, p2, v3}, Lzc/r;->a(Lzc/r;Lzc/g;Ljava/lang/Throwable;I)Lzc/r;

    move-result-object v2

    :cond_21
    invoke-virtual {p1, p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_36

    iget-object p1, v0, Lzc/r;->b:Lzc/g;

    if-eqz p1, :cond_2e

    invoke-virtual {p0, p1, p2}, Lzc/i;->h(Lzc/g;Ljava/lang/Throwable;)V

    :cond_2e
    iget-object p1, v0, Lzc/r;->c:Lpc/l;

    if-eqz p1, :cond_56

    invoke-virtual {p0, p1, p2}, Lzc/i;->i(Lpc/l;Ljava/lang/Throwable;)V

    return-void

    :cond_36
    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, v1, :cond_21

    move-object v4, p2

    goto :goto_5d

    :cond_3e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Must be called at most once"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_46
    new-instance v0, Lzc/r;

    const/4 v3, 0x0

    const/16 v5, 0xe

    const/4 v2, 0x0

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, Lzc/r;-><init>(Ljava/lang/Object;Lzc/g;Lpc/l;Ljava/lang/Throwable;I)V

    :cond_50
    invoke-virtual {p1, p0, v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_57

    :cond_56
    :goto_56
    return-void

    :cond_57
    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eq p2, v1, :cond_50

    :goto_5d
    move-object p2, v4

    goto :goto_0

    :cond_5f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Not completed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final b(Led/x;I)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Led/x<",
            "*>;I)V"
        }
    .end annotation

    :cond_0
    sget-object v0, Lzc/i;->f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v1

    const v2, 0x1fffffff

    and-int v3, v1, v2

    if-ne v3, v2, :cond_1c

    shr-int/lit8 v2, v1, 0x1d

    shl-int/lit8 v2, v2, 0x1d

    add-int/2addr v2, p2

    invoke-virtual {v0, p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lzc/i;->v(Lzc/v1;)V

    return-void

    :cond_1c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "invokeOnCancellation should be called at most once"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final c()Lgc/d;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lgc/d<",
            "TT;>;"
        }
    .end annotation

    iget-object v0, p0, Lzc/i;->d:Lgc/d;

    return-object v0
.end method

.method public final d(Ljava/lang/Object;)Ljava/lang/Throwable;
    .registers 2

    invoke-super {p0, p1}, Lzc/p0;->d(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_7

    return-object p1

    :cond_7
    const/4 p1, 0x0

    return-object p1
.end method

.method public final e(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    instance-of v0, p1, Lzc/r;

    if-eqz v0, :cond_8

    check-cast p1, Lzc/r;

    iget-object p1, p1, Lzc/r;->a:Ljava/lang/Object;

    :cond_8
    return-object p1
.end method

.method public final g()Ljava/lang/Object;
    .registers 2

    sget-object v0, Lzc/i;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final getCallerFrame()Lic/d;
    .registers 3

    iget-object v0, p0, Lzc/i;->d:Lgc/d;

    instance-of v1, v0, Lic/d;

    if-eqz v1, :cond_9

    check-cast v0, Lic/d;

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getContext()Lgc/f;
    .registers 2

    iget-object v0, p0, Lzc/i;->e:Lgc/f;

    return-object v0
.end method

.method public final h(Lzc/g;Ljava/lang/Throwable;)V
    .registers 5

    :try_start_0
    invoke-interface {p1, p2}, Lzc/g;->a(Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    return-void

    :catchall_4
    move-exception p1

    new-instance p2, Lzc/u;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Exception in invokeOnCancellation handler for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object p1, p0, Lzc/i;->e:Lgc/f;

    invoke-static {p1, p2}, Lzc/a0;->a(Lgc/f;Ljava/lang/Throwable;)V

    return-void
.end method

.method public final i(Lpc/l;Ljava/lang/Throwable;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Ljava/lang/Throwable;",
            "Lcc/r;",
            ">;",
            "Ljava/lang/Throwable;",
            ")V"
        }
    .end annotation

    :try_start_0
    invoke-interface {p1, p2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    return-void

    :catchall_4
    move-exception p1

    new-instance p2, Lzc/u;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Exception in resume onCancellation handler for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object p1, p0, Lzc/i;->e:Lgc/f;

    invoke-static {p1, p2}, Lzc/a0;->a(Lgc/f;Ljava/lang/Throwable;)V

    return-void
.end method

.method public final isActive()Z
    .registers 2

    sget-object v0, Lzc/i;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lzc/v1;

    return v0
.end method

.method public final j(Led/x;Ljava/lang/Throwable;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Led/x<",
            "*>;",
            "Ljava/lang/Throwable;",
            ")V"
        }
    .end annotation

    iget-object p2, p0, Lzc/i;->e:Lgc/f;

    sget-object v0, Lzc/i;->f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v0

    const v1, 0x1fffffff

    and-int/2addr v0, v1

    if-eq v0, v1, :cond_2a

    :try_start_e
    invoke-virtual {p1, v0, p2}, Led/x;->h(ILgc/f;)V
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_12

    return-void

    :catchall_12
    move-exception p1

    new-instance v0, Lzc/u;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Exception in invokeOnCancellation handler for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {p2, v0}, Lzc/a0;->a(Lgc/f;Ljava/lang/Throwable;)V

    return-void

    :cond_2a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "The index for Segment.onCancellation(..) is broken"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final k(Lpc/l;Ljava/lang/Object;)V
    .registers 4

    iget v0, p0, Lzc/p0;->c:I

    invoke-virtual {p0, p2, v0, p1}, Lzc/i;->A(Ljava/lang/Object;ILpc/l;)V

    return-void
.end method

.method public final l(Lpc/l;Ljava/lang/Object;)Led/z;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lzc/i;->D(Lpc/l;Ljava/lang/Object;)Led/z;

    move-result-object p1

    return-object p1
.end method

.method public final m(Ljava/lang/Throwable;)Z
    .registers 8

    :goto_0
    sget-object v0, Lzc/i;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lzc/v1;

    const/4 v3, 0x0

    if-nez v2, :cond_c

    return v3

    :cond_c
    new-instance v2, Lzc/k;

    instance-of v4, v1, Lzc/g;

    const/4 v5, 0x1

    if-nez v4, :cond_17

    instance-of v4, v1, Led/x;

    if-eqz v4, :cond_18

    :cond_17
    const/4 v3, 0x1

    :cond_18
    invoke-direct {v2, p0, p1, v3}, Lzc/k;-><init>(Lzc/i;Ljava/lang/Throwable;Z)V

    :cond_1b
    invoke-virtual {v0, p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_46

    move-object v0, v1

    check-cast v0, Lzc/v1;

    instance-of v2, v0, Lzc/g;

    if-eqz v2, :cond_2e

    check-cast v1, Lzc/g;

    invoke-virtual {p0, v1, p1}, Lzc/i;->h(Lzc/g;Ljava/lang/Throwable;)V

    goto :goto_37

    :cond_2e
    instance-of v0, v0, Led/x;

    if-eqz v0, :cond_37

    check-cast v1, Led/x;

    invoke-virtual {p0, v1, p1}, Lzc/i;->j(Led/x;Ljava/lang/Throwable;)V

    :cond_37
    :goto_37
    invoke-virtual {p0}, Lzc/i;->w()Z

    move-result p1

    if-nez p1, :cond_40

    invoke-virtual {p0}, Lzc/i;->n()V

    :cond_40
    iget p1, p0, Lzc/p0;->c:I

    invoke-virtual {p0, p1}, Lzc/i;->p(I)V

    return v5

    :cond_46
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, v1, :cond_1b

    goto :goto_0
.end method

.method public final n()V
    .registers 3

    sget-object v0, Lzc/i;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lzc/s0;

    if-nez v1, :cond_b

    return-void

    :cond_b
    invoke-interface {v1}, Lzc/s0;->d()V

    sget-object v1, Lzc/u1;->a:Lzc/u1;

    invoke-virtual {v0, p0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public final o(Ljava/lang/Object;)V
    .registers 2

    iget p1, p0, Lzc/p0;->c:I

    invoke-virtual {p0, p1}, Lzc/i;->p(I)V

    return-void
.end method

.method public final p(I)V
    .registers 9

    :cond_0
    sget-object v0, Lzc/i;->f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v1

    shr-int/lit8 v2, v1, 0x1d

    if-eqz v2, :cond_7d

    const/4 v0, 0x1

    if-ne v2, v0, :cond_75

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-ne p1, v1, :cond_13

    const/4 v1, 0x1

    goto :goto_14

    :cond_13
    const/4 v1, 0x0

    :goto_14
    iget-object v3, p0, Lzc/i;->d:Lgc/d;

    if-nez v1, :cond_71

    instance-of v4, v3, Led/h;

    if-eqz v4, :cond_71

    const/4 v4, 0x2

    if-eq p1, v0, :cond_24

    if-ne p1, v4, :cond_22

    goto :goto_24

    :cond_22
    const/4 p1, 0x0

    goto :goto_25

    :cond_24
    :goto_24
    const/4 p1, 0x1

    :goto_25
    iget v5, p0, Lzc/p0;->c:I

    if-eq v5, v0, :cond_2b

    if-ne v5, v4, :cond_2c

    :cond_2b
    const/4 v2, 0x1

    :cond_2c
    if-ne p1, v2, :cond_71

    move-object p1, v3

    check-cast p1, Led/h;

    iget-object v1, p1, Led/h;->d:Lzc/y;

    iget-object p1, p1, Led/h;->e:Lic/c;

    invoke-interface {p1}, Lgc/d;->getContext()Lgc/f;

    move-result-object p1

    invoke-virtual {v1}, Lzc/y;->R()Z

    move-result v2

    if-eqz v2, :cond_43

    invoke-virtual {v1, p1, p0}, Lzc/y;->P(Lgc/f;Ljava/lang/Runnable;)V

    return-void

    :cond_43
    invoke-static {}, Lzc/c2;->a()Lzc/w0;

    move-result-object p1

    iget-wide v1, p1, Lzc/w0;->a:J

    const-wide v4, 0x100000000L

    cmp-long v6, v1, v4

    if-ltz v6, :cond_56

    invoke-virtual {p1, p0}, Lzc/w0;->U(Lzc/p0;)V

    return-void

    :cond_56
    invoke-virtual {p1, v0}, Lzc/w0;->V(Z)V

    :try_start_59
    invoke-static {p0, v3, v0}, Lcd/f;->q(Lzc/i;Lgc/d;Z)V

    :cond_5c
    invoke-virtual {p1}, Lzc/w0;->X()Z

    move-result v1
    :try_end_60
    .catchall {:try_start_59 .. :try_end_60} :catchall_66

    if-nez v1, :cond_5c

    :goto_62
    invoke-virtual {p1, v0}, Lzc/w0;->T(Z)V

    goto :goto_8a

    :catchall_66
    move-exception v1

    const/4 v2, 0x0

    :try_start_68
    invoke-virtual {p0, v1, v2}, Lzc/p0;->f(Ljava/lang/Throwable;Ljava/lang/Throwable;)V
    :try_end_6b
    .catchall {:try_start_68 .. :try_end_6b} :catchall_6c

    goto :goto_62

    :catchall_6c
    move-exception v1

    invoke-virtual {p1, v0}, Lzc/w0;->T(Z)V

    throw v1

    :cond_71
    invoke-static {p0, v3, v1}, Lcd/f;->q(Lzc/i;Lgc/d;Z)V

    return-void

    :cond_75
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Already resumed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7d
    const v2, 0x1fffffff

    and-int/2addr v2, v1

    const/high16 v3, 0x40000000    # 2.0f

    add-int/2addr v3, v2

    invoke-virtual {v0, p0, v1, v3}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_8a
    return-void
.end method

.method public q(Lzc/p1;)Ljava/lang/Throwable;
    .registers 2

    invoke-virtual {p1}, Lzc/p1;->q()Ljava/util/concurrent/CancellationException;

    move-result-object p1

    return-object p1
.end method

.method public final r()Ljava/lang/Object;
    .registers 6

    invoke-virtual {p0}, Lzc/i;->w()Z

    move-result v0

    :cond_4
    sget-object v1, Lzc/i;->f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v2

    shr-int/lit8 v3, v2, 0x1d

    if-eqz v3, :cond_54

    const/4 v1, 0x2

    if-ne v3, v1, :cond_4c

    if-eqz v0, :cond_16

    invoke-virtual {p0}, Lzc/i;->z()V

    :cond_16
    sget-object v0, Lzc/i;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Lzc/s;

    if-nez v2, :cond_47

    iget v2, p0, Lzc/p0;->c:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_27

    if-ne v2, v1, :cond_42

    :cond_27
    iget-object v1, p0, Lzc/i;->e:Lgc/f;

    sget-object v2, Lzc/j1$a;->a:Lzc/j1$a;

    invoke-interface {v1, v2}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v1

    check-cast v1, Lzc/j1;

    if-eqz v1, :cond_42

    invoke-interface {v1}, Lzc/j1;->isActive()Z

    move-result v2

    if-eqz v2, :cond_3a

    goto :goto_42

    :cond_3a
    invoke-interface {v1}, Lzc/j1;->q()Ljava/util/concurrent/CancellationException;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lzc/i;->a(Ljava/lang/Object;Ljava/util/concurrent/CancellationException;)V

    throw v1

    :cond_42
    :goto_42
    invoke-virtual {p0, v0}, Lzc/i;->e(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_47
    check-cast v0, Lzc/s;

    iget-object v0, v0, Lzc/s;->a:Ljava/lang/Throwable;

    throw v0

    :cond_4c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Already suspended"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_54
    const v3, 0x1fffffff

    and-int/2addr v3, v2

    const/high16 v4, 0x20000000

    add-int/2addr v4, v3

    invoke-virtual {v1, p0, v2, v4}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v1

    if-eqz v1, :cond_4

    sget-object v1, Lzc/i;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lzc/s0;

    if-nez v1, :cond_6e

    invoke-virtual {p0}, Lzc/i;->t()Lzc/s0;

    :cond_6e
    if-eqz v0, :cond_73

    invoke-virtual {p0}, Lzc/i;->z()V

    :cond_73
    sget-object v0, Lhc/a;->a:Lhc/a;

    return-object v0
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
    iget v0, p0, Lzc/p0;->c:I

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lzc/i;->A(Ljava/lang/Object;ILpc/l;)V

    return-void
.end method

.method public final s()V
    .registers 3

    invoke-virtual {p0}, Lzc/i;->t()Lzc/s0;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_1b

    :cond_7
    sget-object v1, Lzc/i;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Lzc/v1;

    if-nez v1, :cond_1b

    invoke-interface {v0}, Lzc/s0;->d()V

    sget-object v0, Lzc/i;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    sget-object v1, Lzc/u1;->a:Lzc/u1;

    invoke-virtual {v0, p0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_1b
    :goto_1b
    return-void
.end method

.method public final t()Lzc/s0;
    .registers 6

    iget-object v0, p0, Lzc/i;->e:Lgc/f;

    sget-object v1, Lzc/j1$a;->a:Lzc/j1$a;

    invoke-interface {v0, v1}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v0

    check-cast v0, Lzc/j1;

    const/4 v1, 0x0

    if-nez v0, :cond_e

    return-object v1

    :cond_e
    new-instance v2, Lzc/l;

    invoke-direct {v2, p0}, Lzc/l;-><init>(Lzc/i;)V

    const/4 v3, 0x2

    const/4 v4, 0x1

    invoke-static {v0, v4, v2, v3}, La1/h;->n(Lzc/j1;ZLzc/o1;I)Lzc/s0;

    move-result-object v0

    :cond_19
    sget-object v2, Lzc/i;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v2, p0, v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_22

    goto :goto_28

    :cond_22
    invoke-virtual {v2, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_19

    :goto_28
    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lzc/i;->y()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lzc/i;->d:Lgc/d;

    invoke-static {v1}, Lzc/g0;->e(Lgc/d;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "){"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lzc/i;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lzc/v1;

    if-eqz v2, :cond_2c

    const-string v1, "Active"

    goto :goto_35

    :cond_2c
    instance-of v1, v1, Lzc/k;

    if-eqz v1, :cond_33

    const-string v1, "Cancelled"

    goto :goto_35

    :cond_33
    const-string v1, "Completed"

    :goto_35
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lzc/g0;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final u(Lpc/l;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Ljava/lang/Throwable;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Lzc/g$a;

    invoke-direct {v0, p1}, Lzc/g$a;-><init>(Lpc/l;)V

    invoke-virtual {p0, v0}, Lzc/i;->v(Lzc/v1;)V

    return-void
.end method

.method public final v(Lzc/v1;)V
    .registers 11

    :cond_0
    :goto_0
    sget-object v0, Lzc/i;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    instance-of v1, v2, Lzc/b;

    if-eqz v1, :cond_19

    :cond_a
    invoke-virtual {v0, p0, v2, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    goto/16 :goto_ab

    :cond_12
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eq v1, v2, :cond_a

    goto :goto_0

    :cond_19
    instance-of v1, v2, Lzc/g;

    const/4 v7, 0x1

    if-eqz v1, :cond_20

    const/4 v1, 0x1

    goto :goto_22

    :cond_20
    instance-of v1, v2, Led/x;

    :goto_22
    const/4 v3, 0x0

    if-nez v1, :cond_ac

    instance-of v1, v2, Lzc/s;

    const/4 v8, 0x0

    if-eqz v1, :cond_4f

    move-object v0, v2

    check-cast v0, Lzc/s;

    sget-object v1, Lzc/s;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v1, v0, v8, v7}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v1

    if-eqz v1, :cond_4b

    instance-of v1, v2, Lzc/k;

    if-eqz v1, :cond_ab

    iget-object v0, v0, Lzc/s;->a:Ljava/lang/Throwable;

    instance-of v1, p1, Lzc/g;

    if-eqz v1, :cond_45

    check-cast p1, Lzc/g;

    invoke-virtual {p0, p1, v0}, Lzc/i;->h(Lzc/g;Ljava/lang/Throwable;)V

    return-void

    :cond_45
    check-cast p1, Led/x;

    invoke-virtual {p0, p1, v0}, Lzc/i;->j(Led/x;Ljava/lang/Throwable;)V

    return-void

    :cond_4b
    invoke-static {p1, v2}, Lzc/i;->x(Ljava/lang/Object;Ljava/lang/Object;)V

    throw v3

    :cond_4f
    instance-of v1, v2, Lzc/r;

    if-eqz v1, :cond_8a

    move-object v1, v2

    check-cast v1, Lzc/r;

    iget-object v4, v1, Lzc/r;->b:Lzc/g;

    if-nez v4, :cond_86

    instance-of v4, p1, Led/x;

    if-eqz v4, :cond_5f

    return-void

    :cond_5f
    move-object v4, p1

    check-cast v4, Lzc/g;

    iget-object v5, v1, Lzc/r;->e:Ljava/lang/Throwable;

    if-eqz v5, :cond_68

    const/4 v6, 0x1

    goto :goto_69

    :cond_68
    const/4 v6, 0x0

    :goto_69
    if-eqz v6, :cond_6f

    invoke-virtual {p0, v4, v5}, Lzc/i;->h(Lzc/g;Ljava/lang/Throwable;)V

    return-void

    :cond_6f
    const/16 v5, 0x1d

    invoke-static {v1, v4, v3, v5}, Lzc/r;->a(Lzc/r;Lzc/g;Ljava/lang/Throwable;I)Lzc/r;

    move-result-object v1

    :cond_75
    invoke-virtual {v0, p0, v2, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7c

    goto :goto_83

    :cond_7c
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, v2, :cond_75

    const/4 v7, 0x0

    :goto_83
    if-eqz v7, :cond_0

    goto :goto_ab

    :cond_86
    invoke-static {p1, v2}, Lzc/i;->x(Ljava/lang/Object;Ljava/lang/Object;)V

    throw v3

    :cond_8a
    instance-of v1, p1, Led/x;

    if-eqz v1, :cond_8f

    return-void

    :cond_8f
    move-object v3, p1

    check-cast v3, Lzc/g;

    new-instance v1, Lzc/r;

    const/4 v5, 0x0

    const/16 v6, 0x1c

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v6}, Lzc/r;-><init>(Ljava/lang/Object;Lzc/g;Lpc/l;Ljava/lang/Throwable;I)V

    :cond_9b
    invoke-virtual {v0, p0, v2, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a2

    goto :goto_a9

    :cond_a2
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, v2, :cond_9b

    const/4 v7, 0x0

    :goto_a9
    if-eqz v7, :cond_0

    :cond_ab
    :goto_ab
    return-void

    :cond_ac
    invoke-static {p1, v2}, Lzc/i;->x(Ljava/lang/Object;Ljava/lang/Object;)V

    throw v3
.end method

.method public final w()Z
    .registers 3

    iget v0, p0, Lzc/p0;->c:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_16

    iget-object v0, p0, Lzc/i;->d:Lgc/d;

    check-cast v0, Led/h;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Led/h;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method public y()Ljava/lang/String;
    .registers 2

    const-string v0, "CancellableContinuation"

    return-object v0
.end method

.method public final z()V
    .registers 6

    iget-object v0, p0, Lzc/i;->d:Lgc/d;

    instance-of v1, v0, Led/h;

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    check-cast v0, Led/h;

    goto :goto_b

    :cond_a
    move-object v0, v2

    :goto_b
    if-eqz v0, :cond_63

    sget-object v1, Led/h;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    :goto_f
    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Led/i;->b:Led/z;

    if-ne v3, v4, :cond_25

    :cond_17
    invoke-virtual {v1, v0, v4, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1e

    goto :goto_32

    :cond_1e
    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, v4, :cond_17

    goto :goto_f

    :cond_25
    instance-of v4, v3, Ljava/lang/Throwable;

    if-eqz v4, :cond_4b

    :goto_29
    invoke-virtual {v1, v0, v3, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3c

    move-object v2, v3

    check-cast v2, Ljava/lang/Throwable;

    :goto_32
    if-nez v2, :cond_35

    goto :goto_63

    :cond_35
    invoke-virtual {p0}, Lzc/i;->n()V

    invoke-virtual {p0, v2}, Lzc/i;->m(Ljava/lang/Throwable;)Z

    return-void

    :cond_3c
    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v3, :cond_43

    goto :goto_29

    :cond_43
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Failed requirement."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4b
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Inconsistent state "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_63
    :goto_63
    return-void
.end method
