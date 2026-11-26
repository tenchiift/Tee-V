###### Class zc.p1 (zc.p1)
.class public Lzc/p1;
.super Ljava/lang/Object;

# interfaces
.implements Lzc/j1;
.implements Lzc/w1;


# static fields
.field public static final synthetic a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

.field public static final synthetic b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;


# instance fields
.field private volatile synthetic _parentHandle$volatile:Ljava/lang/Object;

.field private volatile synthetic _state$volatile:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "_state$volatile"

    const-class v1, Lzc/p1;

    const-class v2, Ljava/lang/Object;

    invoke-static {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lzc/p1;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const-string v0, "_parentHandle$volatile"

    invoke-static {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lzc/p1;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    return-void
.end method

.method public constructor <init>(Z)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_8

    sget-object p1, Lzc/j;->h:Lzc/v0;

    goto :goto_a

    :cond_8
    sget-object p1, Lzc/j;->g:Lzc/v0;

    :goto_a
    iput-object p1, p0, Lzc/p1;->_state$volatile:Ljava/lang/Object;

    return-void
.end method

.method public static b0(Led/n;)Lzc/n;
    .registers 3

    :goto_0
    invoke-virtual {p0}, Led/n;->i()Z

    move-result v0

    if-eqz v0, :cond_24

    sget-object v0, Led/n;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p0}, Led/n;->e()Led/n;

    move-result-object v1

    if-nez v1, :cond_22

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Led/n;

    :goto_14
    invoke-virtual {p0}, Led/n;->i()Z

    move-result v1

    if-nez v1, :cond_1b

    goto :goto_0

    :cond_1b
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Led/n;

    goto :goto_14

    :cond_22
    move-object p0, v1

    goto :goto_0

    :cond_24
    invoke-virtual {p0}, Led/n;->h()Led/n;

    move-result-object p0

    invoke-virtual {p0}, Led/n;->i()Z

    move-result v0

    if-nez v0, :cond_24

    instance-of v0, p0, Lzc/n;

    if-eqz v0, :cond_35

    check-cast p0, Lzc/n;

    return-object p0

    :cond_35
    instance-of v0, p0, Lzc/s1;

    if-eqz v0, :cond_24

    const/4 p0, 0x0

    return-object p0
.end method

.method public static h0(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    instance-of v0, p0, Lzc/p1$c;

    if-eqz v0, :cond_18

    check-cast p0, Lzc/p1$c;

    invoke-virtual {p0}, Lzc/p1$c;->d()Z

    move-result v0

    if-eqz v0, :cond_f

    const-string p0, "Cancelling"

    return-object p0

    :cond_f
    invoke-virtual {p0}, Lzc/p1$c;->e()Z

    move-result p0

    if-eqz p0, :cond_24

    const-string p0, "Completing"

    return-object p0

    :cond_18
    instance-of v0, p0, Lzc/d1;

    if-eqz v0, :cond_2a

    check-cast p0, Lzc/d1;

    invoke-interface {p0}, Lzc/d1;->isActive()Z

    move-result p0

    if-eqz p0, :cond_27

    :cond_24
    const-string p0, "Active"

    return-object p0

    :cond_27
    const-string p0, "New"

    return-object p0

    :cond_2a
    instance-of p0, p0, Lzc/s;

    if-eqz p0, :cond_31

    const-string p0, "Cancelled"

    return-object p0

    :cond_31
    const-string p0, "Completed"

    return-object p0
.end method


# virtual methods
.method public final B(Lgc/d;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    :cond_0
    invoke-virtual {p0}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lzc/d1;

    if-nez v1, :cond_16

    instance-of p1, v0, Lzc/s;

    if-nez p1, :cond_11

    invoke-static {v0}, Lzc/j;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_11
    check-cast v0, Lzc/s;

    iget-object p1, v0, Lzc/s;->a:Ljava/lang/Throwable;

    throw p1

    :cond_16
    invoke-virtual {p0, v0}, Lzc/p1;->g0(Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_0

    new-instance v0, Lzc/p1$a;

    invoke-static {p1}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object p1

    invoke-direct {v0, p1, p0}, Lzc/p1$a;-><init>(Lgc/d;Lzc/p1;)V

    invoke-virtual {v0}, Lzc/i;->s()V

    new-instance p1, Lzc/x1;

    invoke-direct {p1, v0}, Lzc/x1;-><init>(Lzc/p1$a;)V

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-static {p0, v2, p1, v1}, La1/h;->n(Lzc/j1;ZLzc/o1;I)Lzc/s0;

    move-result-object p1

    new-instance v1, Lzc/t0;

    invoke-direct {v1, p1}, Lzc/t0;-><init>(Lzc/s0;)V

    invoke-virtual {v0, v1}, Lzc/i;->v(Lzc/v1;)V

    invoke-virtual {v0}, Lzc/i;->r()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final C(Ljava/lang/Object;)Z
    .registers 11

    sget-object v0, Lzc/j;->b:Led/z;

    invoke-virtual {p0}, Lzc/p1;->P()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_3a

    :cond_a
    invoke-virtual {p0}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lzc/d1;

    if-eqz v1, :cond_32

    instance-of v1, v0, Lzc/p1$c;

    if-eqz v1, :cond_20

    move-object v1, v0

    check-cast v1, Lzc/p1$c;

    invoke-virtual {v1}, Lzc/p1$c;->e()Z

    move-result v1

    if-eqz v1, :cond_20

    goto :goto_32

    :cond_20
    new-instance v1, Lzc/s;

    invoke-virtual {p0, p1}, Lzc/p1;->J(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v4

    invoke-direct {v1, v4, v2}, Lzc/s;-><init>(Ljava/lang/Throwable;Z)V

    invoke-virtual {p0, v0, v1}, Lzc/p1;->i0(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lzc/j;->d:Led/z;

    if-eq v0, v1, :cond_a

    goto :goto_34

    :cond_32
    :goto_32
    sget-object v0, Lzc/j;->b:Led/z;

    :goto_34
    sget-object v1, Lzc/j;->c:Led/z;

    if-ne v0, v1, :cond_3a

    goto/16 :goto_100

    :cond_3a
    sget-object v1, Lzc/j;->b:Led/z;

    if-ne v0, v1, :cond_f7

    const/4 v0, 0x0

    move-object v1, v0

    :cond_40
    :goto_40
    invoke-virtual {p0}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lzc/p1$c;

    if-eqz v5, :cond_93

    monitor-enter v4

    :try_start_49
    move-object v5, v4

    check-cast v5, Lzc/p1$c;

    sget-object v6, Lzc/p1$c;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v6, v5}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    sget-object v6, Lzc/j;->f:Led/z;

    if-ne v5, v6, :cond_58

    const/4 v5, 0x1

    goto :goto_59

    :cond_58
    const/4 v5, 0x0

    :goto_59
    if-eqz v5, :cond_63

    sget-object p1, Lzc/j;->e:Led/z;
    :try_end_5d
    .catchall {:try_start_49 .. :try_end_5d} :catchall_61

    monitor-exit v4

    :goto_5e
    move-object v0, p1

    goto/16 :goto_f7

    :catchall_61
    move-exception p1

    goto :goto_91

    :cond_63
    :try_start_63
    move-object v5, v4

    check-cast v5, Lzc/p1$c;

    invoke-virtual {v5}, Lzc/p1$c;->d()Z

    move-result v5

    if-nez p1, :cond_6e

    if-nez v5, :cond_7a

    :cond_6e
    if-nez v1, :cond_74

    invoke-virtual {p0, p1}, Lzc/p1;->J(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    :cond_74
    move-object p1, v4

    check-cast p1, Lzc/p1$c;

    invoke-virtual {p1, v1}, Lzc/p1$c;->a(Ljava/lang/Throwable;)V

    :cond_7a
    move-object p1, v4

    check-cast p1, Lzc/p1$c;

    invoke-virtual {p1}, Lzc/p1$c;->b()Ljava/lang/Throwable;

    move-result-object p1
    :try_end_81
    .catchall {:try_start_63 .. :try_end_81} :catchall_61

    if-nez v5, :cond_84

    move-object v0, p1

    :cond_84
    monitor-exit v4

    if-eqz v0, :cond_8e

    check-cast v4, Lzc/p1$c;

    iget-object p1, v4, Lzc/p1$c;->a:Lzc/s1;

    invoke-virtual {p0, p1, v0}, Lzc/p1;->c0(Lzc/s1;Ljava/lang/Throwable;)V

    :cond_8e
    sget-object p1, Lzc/j;->b:Led/z;

    goto :goto_5e

    :goto_91
    monitor-exit v4

    throw p1

    :cond_93
    instance-of v5, v4, Lzc/d1;

    if-eqz v5, :cond_f3

    if-nez v1, :cond_9d

    invoke-virtual {p0, p1}, Lzc/p1;->J(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    :cond_9d
    move-object v5, v4

    check-cast v5, Lzc/d1;

    invoke-interface {v5}, Lzc/d1;->isActive()Z

    move-result v6

    if-eqz v6, :cond_c8

    invoke-virtual {p0, v5}, Lzc/p1;->Q(Lzc/d1;)Lzc/s1;

    move-result-object v6

    if-nez v6, :cond_ad

    goto :goto_40

    :cond_ad
    new-instance v7, Lzc/p1$c;

    invoke-direct {v7, v6, v1}, Lzc/p1$c;-><init>(Lzc/s1;Ljava/lang/Throwable;)V

    sget-object v8, Lzc/p1;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    :cond_b4
    invoke-virtual {v8, p0, v5, v7}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c0

    invoke-virtual {p0, v6, v1}, Lzc/p1;->c0(Lzc/s1;Ljava/lang/Throwable;)V

    sget-object p1, Lzc/j;->b:Led/z;

    goto :goto_5e

    :cond_c0
    invoke-virtual {v8, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eq v4, v5, :cond_b4

    goto/16 :goto_40

    :cond_c8
    new-instance v5, Lzc/s;

    invoke-direct {v5, v1, v2}, Lzc/s;-><init>(Ljava/lang/Throwable;Z)V

    invoke-virtual {p0, v4, v5}, Lzc/p1;->i0(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    sget-object v6, Lzc/j;->b:Led/z;

    if-eq v5, v6, :cond_db

    sget-object v4, Lzc/j;->d:Led/z;

    if-eq v5, v4, :cond_40

    move-object v0, v5

    goto :goto_f7

    :cond_db
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot happen in "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_f3
    sget-object p1, Lzc/j;->e:Led/z;

    goto/16 :goto_5e

    :cond_f7
    :goto_f7
    sget-object p1, Lzc/j;->b:Led/z;

    if-ne v0, p1, :cond_fc

    goto :goto_100

    :cond_fc
    sget-object p1, Lzc/j;->c:Led/z;

    if-ne v0, p1, :cond_101

    :goto_100
    return v3

    :cond_101
    sget-object p1, Lzc/j;->e:Led/z;

    if-ne v0, p1, :cond_106

    return v2

    :cond_106
    invoke-virtual {p0, v0}, Lzc/p1;->y(Ljava/lang/Object;)V

    return v3
.end method

.method public D(Ljava/util/concurrent/CancellationException;)V
    .registers 2

    invoke-virtual {p0, p1}, Lzc/p1;->C(Ljava/lang/Object;)Z

    return-void
.end method

.method public final E(Ljava/lang/Throwable;)Z
    .registers 6

    invoke-virtual {p0}, Lzc/p1;->W()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    goto :goto_24

    :cond_8
    instance-of v0, p1, Ljava/util/concurrent/CancellationException;

    sget-object v2, Lzc/p1;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v2, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lzc/m;

    if-eqz v2, :cond_25

    sget-object v3, Lzc/u1;->a:Lzc/u1;

    if-ne v2, v3, :cond_19

    goto :goto_25

    :cond_19
    invoke-interface {v2, p1}, Lzc/m;->b(Ljava/lang/Throwable;)Z

    move-result p1

    if-nez p1, :cond_24

    if-eqz v0, :cond_22

    return v1

    :cond_22
    const/4 p1, 0x0

    return p1

    :cond_24
    :goto_24
    return v1

    :cond_25
    :goto_25
    return v0
.end method

.method public F()Ljava/lang/String;
    .registers 2

    const-string v0, "Job was cancelled"

    return-object v0
.end method

.method public H(Ljava/lang/Throwable;)Z
    .registers 4

    instance-of v0, p1, Ljava/util/concurrent/CancellationException;

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {p0, p1}, Lzc/p1;->C(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    invoke-virtual {p0}, Lzc/p1;->O()Z

    move-result p1

    if-eqz p1, :cond_13

    return v1

    :cond_13
    const/4 p1, 0x0

    return p1
.end method

.method public final I(Lzc/d1;Ljava/lang/Object;)V
    .registers 10

    sget-object v0, Lzc/p1;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lzc/m;

    if-eqz v1, :cond_12

    invoke-interface {v1}, Lzc/s0;->d()V

    sget-object v1, Lzc/u1;->a:Lzc/u1;

    invoke-virtual {v0, p0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_12
    instance-of v0, p2, Lzc/s;

    const/4 v1, 0x0

    if-eqz v0, :cond_1a

    check-cast p2, Lzc/s;

    goto :goto_1b

    :cond_1a
    move-object p2, v1

    :goto_1b
    if-eqz p2, :cond_20

    iget-object p2, p2, Lzc/s;->a:Ljava/lang/Throwable;

    goto :goto_21

    :cond_20
    move-object p2, v1

    :goto_21
    instance-of v0, p1, Lzc/o1;

    const-string v2, " for "

    const-string v3, "Exception in completion handler "

    if-eqz v0, :cond_4c

    :try_start_29
    move-object v0, p1

    check-cast v0, Lzc/o1;

    invoke-interface {v0, p2}, Lzc/f1;->a(Ljava/lang/Throwable;)V
    :try_end_2f
    .catchall {:try_start_29 .. :try_end_2f} :catchall_30

    return-void

    :catchall_30
    move-exception p2

    new-instance v0, Lzc/u;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v0}, Lzc/p1;->T(Lzc/u;)V

    goto :goto_93

    :cond_4c
    invoke-interface {p1}, Lzc/d1;->c()Lzc/s1;

    move-result-object p1

    if-eqz p1, :cond_93

    invoke-virtual {p1}, Led/n;->g()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Led/n;

    :goto_58
    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8e

    instance-of v4, v0, Lzc/o1;

    if-eqz v4, :cond_89

    move-object v4, v0

    check-cast v4, Lzc/o1;

    :try_start_65
    invoke-interface {v4, p2}, Lzc/f1;->a(Ljava/lang/Throwable;)V
    :try_end_68
    .catchall {:try_start_65 .. :try_end_68} :catchall_69

    goto :goto_89

    :catchall_69
    move-exception v5

    if-eqz v1, :cond_70

    invoke-static {v1, v5}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    goto :goto_89

    :cond_70
    new-instance v1, Lzc/u;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4, v5}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    sget-object v4, Lcc/r;->a:Lcc/r;

    :cond_89
    :goto_89
    invoke-virtual {v0}, Led/n;->h()Led/n;

    move-result-object v0

    goto :goto_58

    :cond_8e
    if-eqz v1, :cond_93

    invoke-virtual {p0, v1}, Lzc/p1;->T(Lzc/u;)V

    :cond_93
    :goto_93
    return-void
.end method

.method public final J(Ljava/lang/Object;)Ljava/lang/Throwable;
    .registers 4

    if-nez p1, :cond_4

    const/4 v0, 0x1

    goto :goto_6

    :cond_4
    instance-of v0, p1, Ljava/lang/Throwable;

    :goto_6
    if-eqz v0, :cond_17

    check-cast p1, Ljava/lang/Throwable;

    if-nez p1, :cond_16

    new-instance p1, Lzc/k1;

    invoke-virtual {p0}, Lzc/p1;->F()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1, p0}, Lzc/k1;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lzc/p1;)V

    :cond_16
    return-object p1

    :cond_17
    check-cast p1, Lzc/w1;

    invoke-interface {p1}, Lzc/w1;->v()Ljava/util/concurrent/CancellationException;

    move-result-object p1

    return-object p1
.end method

.method public final K(ZZLzc/n1;)Lzc/s0;
    .registers 5

    new-instance v0, Lzc/f1$a;

    invoke-direct {v0, p3}, Lzc/f1$a;-><init>(Lpc/l;)V

    invoke-virtual {p0, p1, p2, v0}, Lzc/p1;->V(ZZLzc/f1;)Lzc/s0;

    move-result-object p1

    return-object p1
.end method

.method public final M(Lzc/p1$c;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    instance-of v0, p2, Lzc/s;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    move-object v0, p2

    check-cast v0, Lzc/s;

    goto :goto_a

    :cond_9
    move-object v0, v1

    :goto_a
    if-eqz v0, :cond_e

    iget-object v1, v0, Lzc/s;->a:Ljava/lang/Throwable;

    :cond_e
    monitor-enter p1

    :try_start_f
    invoke-virtual {p1}, Lzc/p1$c;->d()Z

    invoke-virtual {p1, v1}, Lzc/p1$c;->f(Ljava/lang/Throwable;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lzc/p1;->N(Lzc/p1$c;Ljava/util/ArrayList;)Ljava/lang/Throwable;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_53

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-gt v5, v4, :cond_25

    goto :goto_53

    :cond_25
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    new-instance v6, Ljava/util/IdentityHashMap;

    invoke-direct {v6, v5}, Ljava/util/IdentityHashMap;-><init>(I)V

    invoke-static {v6}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v5

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x0

    :cond_37
    :goto_37
    if-ge v7, v6, :cond_53

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Ljava/lang/Throwable;

    if-eq v8, v2, :cond_37

    if-eq v8, v2, :cond_37

    instance-of v9, v8, Ljava/util/concurrent/CancellationException;

    if-nez v9, :cond_37

    invoke-interface {v5, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_37

    invoke-static {v2, v8}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V
    :try_end_52
    .catchall {:try_start_f .. :try_end_52} :catchall_9c

    goto :goto_37

    :cond_53
    :goto_53
    monitor-exit p1

    if-nez v2, :cond_57

    goto :goto_5f

    :cond_57
    if-ne v2, v1, :cond_5a

    goto :goto_5f

    :cond_5a
    new-instance p2, Lzc/s;

    invoke-direct {p2, v2, v3}, Lzc/s;-><init>(Ljava/lang/Throwable;Z)V

    :goto_5f
    if-eqz v2, :cond_78

    invoke-virtual {p0, v2}, Lzc/p1;->E(Ljava/lang/Throwable;)Z

    move-result v0

    if-nez v0, :cond_6d

    invoke-virtual {p0, v2}, Lzc/p1;->S(Ljava/lang/Throwable;)Z

    move-result v0

    if-eqz v0, :cond_78

    :cond_6d
    move-object v0, p2

    check-cast v0, Lzc/s;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lzc/s;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v1, v0, v3, v4}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    :cond_78
    invoke-virtual {p0, p2}, Lzc/p1;->d0(Ljava/lang/Object;)V

    sget-object v0, Lzc/p1;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    instance-of v1, p2, Lzc/d1;

    if-eqz v1, :cond_8a

    new-instance v1, Lzc/e1;

    move-object v2, p2

    check-cast v2, Lzc/d1;

    invoke-direct {v1, v2}, Lzc/e1;-><init>(Lzc/d1;)V

    goto :goto_8b

    :cond_8a
    move-object v1, p2

    :cond_8b
    :goto_8b
    invoke-virtual {v0, p0, p1, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_92

    goto :goto_98

    :cond_92
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eq v2, p1, :cond_8b

    :goto_98
    invoke-virtual {p0, p1, p2}, Lzc/p1;->I(Lzc/d1;Ljava/lang/Object;)V

    return-object p2

    :catchall_9c
    move-exception p2

    monitor-exit p1

    throw p2
.end method

.method public final N(Lzc/p1$c;Ljava/util/ArrayList;)Ljava/lang/Throwable;
    .registers 8

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    invoke-virtual {p1}, Lzc/p1$c;->d()Z

    move-result p1

    if-eqz p1, :cond_17

    new-instance p1, Lzc/k1;

    invoke-virtual {p0}, Lzc/p1;->F()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, v1, p0}, Lzc/k1;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lzc/p1;)V

    return-object p1

    :cond_17
    return-object v1

    :cond_18
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v0, 0x0

    const/4 v2, 0x0

    :cond_1e
    if-ge v2, p1, :cond_2e

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    move-object v4, v3

    check-cast v4, Ljava/lang/Throwable;

    instance-of v4, v4, Ljava/util/concurrent/CancellationException;

    if-nez v4, :cond_1e

    goto :goto_2f

    :cond_2e
    move-object v3, v1

    :goto_2f
    check-cast v3, Ljava/lang/Throwable;

    if-eqz v3, :cond_34

    return-object v3

    :cond_34
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Throwable;

    instance-of v2, p1, Lzc/e2;

    if-eqz v2, :cond_59

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    :cond_42
    if-ge v0, v2, :cond_54

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v0, v0, 0x1

    move-object v4, v3

    check-cast v4, Ljava/lang/Throwable;

    if-eq v4, p1, :cond_42

    instance-of v4, v4, Lzc/e2;

    if-eqz v4, :cond_42

    move-object v1, v3

    :cond_54
    check-cast v1, Ljava/lang/Throwable;

    if-eqz v1, :cond_59

    return-object v1

    :cond_59
    return-object p1
.end method

.method public O()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public P()Z
    .registers 2

    instance-of v0, p0, Lzc/p;

    return v0
.end method

.method public final Q(Lzc/d1;)Lzc/s1;
    .registers 5

    invoke-interface {p1}, Lzc/d1;->c()Lzc/s1;

    move-result-object v0

    if-nez v0, :cond_33

    instance-of v0, p1, Lzc/v0;

    if-eqz v0, :cond_10

    new-instance p1, Lzc/s1;

    invoke-direct {p1}, Led/l;-><init>()V

    return-object p1

    :cond_10
    instance-of v0, p1, Lzc/o1;

    if-eqz v0, :cond_1b

    check-cast p1, Lzc/o1;

    invoke-virtual {p0, p1}, Lzc/p1;->f0(Lzc/o1;)V

    const/4 p1, 0x0

    return-object p1

    :cond_1b
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "State should have list: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_33
    return-object v0
.end method

.method public final R()Ljava/lang/Object;
    .registers 3

    :goto_0
    sget-object v0, Lzc/p1;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Led/t;

    if-nez v1, :cond_b

    return-object v0

    :cond_b
    check-cast v0, Led/t;

    invoke-virtual {v0, p0}, Led/t;->a(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method public S(Ljava/lang/Throwable;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public T(Lzc/u;)V
    .registers 2

    throw p1
.end method

.method public final U(Lzc/j1;)V
    .registers 5

    sget-object v0, Lzc/p1;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    sget-object v1, Lzc/u1;->a:Lzc/u1;

    if-nez p1, :cond_a

    invoke-virtual {v0, p0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_a
    invoke-interface {p1}, Lzc/j1;->start()Z

    invoke-interface {p1, p0}, Lzc/j1;->s(Lzc/p1;)Lzc/m;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lzc/p1;->x()Z

    move-result v2

    if-eqz v2, :cond_20

    invoke-interface {p1}, Lzc/s0;->d()V

    invoke-virtual {v0, p0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_20
    return-void
.end method

.method public final V(ZZLzc/f1;)Lzc/s0;
    .registers 12

    const/4 v0, 0x0

    if-eqz p1, :cond_14

    instance-of v1, p3, Lzc/l1;

    if-eqz v1, :cond_b

    move-object v1, p3

    check-cast v1, Lzc/l1;

    goto :goto_c

    :cond_b
    move-object v1, v0

    :goto_c
    if-nez v1, :cond_25

    new-instance v1, Lzc/h1;

    invoke-direct {v1, p3}, Lzc/h1;-><init>(Lzc/f1;)V

    goto :goto_25

    :cond_14
    instance-of v1, p3, Lzc/o1;

    if-eqz v1, :cond_1c

    move-object v1, p3

    check-cast v1, Lzc/o1;

    goto :goto_1d

    :cond_1c
    move-object v1, v0

    :goto_1d
    if-eqz v1, :cond_20

    goto :goto_25

    :cond_20
    new-instance v1, Lzc/i1;

    invoke-direct {v1, p3}, Lzc/i1;-><init>(Lzc/f1;)V

    :cond_25
    :goto_25
    iput-object p0, v1, Lzc/o1;->d:Lzc/p1;

    :cond_27
    :goto_27
    invoke-virtual {p0}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lzc/v0;

    if-eqz v3, :cond_67

    move-object v3, v2

    check-cast v3, Lzc/v0;

    iget-boolean v4, v3, Lzc/v0;->a:Z

    if-eqz v4, :cond_47

    sget-object v4, Lzc/p1;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    :cond_38
    invoke-virtual {v4, p0, v2, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    goto/16 :goto_c1

    :cond_40
    invoke-virtual {v4, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, v2, :cond_38

    goto :goto_27

    :cond_47
    new-instance v2, Lzc/s1;

    invoke-direct {v2}, Led/l;-><init>()V

    iget-boolean v4, v3, Lzc/v0;->a:Z

    if-eqz v4, :cond_52

    move-object v4, v2

    goto :goto_57

    :cond_52
    new-instance v4, Lzc/c1;

    invoke-direct {v4, v2}, Lzc/c1;-><init>(Lzc/s1;)V

    :goto_57
    sget-object v5, Lzc/p1;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    :cond_59
    invoke-virtual {v5, p0, v3, v4}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_60

    goto :goto_27

    :cond_60
    invoke-virtual {v5, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eq v2, v3, :cond_59

    goto :goto_27

    :cond_67
    instance-of v3, v2, Lzc/d1;

    if-eqz v3, :cond_c2

    move-object v3, v2

    check-cast v3, Lzc/d1;

    invoke-interface {v3}, Lzc/d1;->c()Lzc/s1;

    move-result-object v4

    if-nez v4, :cond_7a

    check-cast v2, Lzc/o1;

    invoke-virtual {p0, v2}, Lzc/p1;->f0(Lzc/o1;)V

    goto :goto_27

    :cond_7a
    sget-object v5, Lzc/u1;->a:Lzc/u1;

    if-eqz p1, :cond_b2

    instance-of v6, v2, Lzc/p1$c;

    if-eqz v6, :cond_b2

    monitor-enter v2

    :try_start_83
    move-object v6, v2

    check-cast v6, Lzc/p1$c;

    invoke-virtual {v6}, Lzc/p1$c;->b()Ljava/lang/Throwable;

    move-result-object v6

    if-eqz v6, :cond_9c

    instance-of v7, p3, Lzc/n;

    if-eqz v7, :cond_ac

    move-object v7, v2

    check-cast v7, Lzc/p1$c;

    invoke-virtual {v7}, Lzc/p1$c;->e()Z

    move-result v7

    if-nez v7, :cond_ac

    goto :goto_9c

    :catchall_9a
    move-exception p1

    goto :goto_b0

    :cond_9c
    :goto_9c
    move-object v5, v2

    check-cast v5, Lzc/d1;

    invoke-virtual {p0, v5, v4, v1}, Lzc/p1;->t(Lzc/d1;Lzc/s1;Lzc/o1;)Z

    move-result v5
    :try_end_a3
    .catchall {:try_start_83 .. :try_end_a3} :catchall_9a

    if-nez v5, :cond_a7

    monitor-exit v2

    goto :goto_27

    :cond_a7
    if-nez v6, :cond_ab

    monitor-exit v2

    return-object v1

    :cond_ab
    move-object v5, v1

    :cond_ac
    :try_start_ac
    sget-object v7, Lcc/r;->a:Lcc/r;
    :try_end_ae
    .catchall {:try_start_ac .. :try_end_ae} :catchall_9a

    monitor-exit v2

    goto :goto_b3

    :goto_b0
    monitor-exit v2

    throw p1

    :cond_b2
    move-object v6, v0

    :goto_b3
    if-eqz v6, :cond_bb

    if-eqz p2, :cond_ba

    invoke-interface {p3, v6}, Lzc/f1;->a(Ljava/lang/Throwable;)V

    :cond_ba
    return-object v5

    :cond_bb
    invoke-virtual {p0, v3, v4, v1}, Lzc/p1;->t(Lzc/d1;Lzc/s1;Lzc/o1;)Z

    move-result v2

    if-eqz v2, :cond_27

    :goto_c1
    return-object v1

    :cond_c2
    if-eqz p2, :cond_d3

    instance-of p1, v2, Lzc/s;

    if-eqz p1, :cond_cb

    check-cast v2, Lzc/s;

    goto :goto_cc

    :cond_cb
    move-object v2, v0

    :goto_cc
    if-eqz v2, :cond_d0

    iget-object v0, v2, Lzc/s;->a:Ljava/lang/Throwable;

    :cond_d0
    invoke-interface {p3, v0}, Lzc/f1;->a(Ljava/lang/Throwable;)V

    :cond_d3
    sget-object p1, Lzc/u1;->a:Lzc/u1;

    return-object p1
.end method

.method public W()Z
    .registers 2

    instance-of v0, p0, Lzc/d;

    return v0
.end method

.method public final X(Lgc/d;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    :cond_0
    invoke-virtual {p0}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lzc/d1;

    if-nez v1, :cond_12

    invoke-interface {p1}, Lgc/d;->getContext()Lgc/f;

    move-result-object p1

    invoke-static {p1}, La1/h;->i(Lgc/f;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_12
    invoke-virtual {p0, v0}, Lzc/p1;->g0(Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_0

    new-instance v0, Lzc/i;

    invoke-static {p1}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object p1

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, Lzc/i;-><init>(ILgc/d;)V

    invoke-virtual {v0}, Lzc/i;->s()V

    new-instance p1, Lzc/y1;

    invoke-direct {p1, v0}, Lzc/y1;-><init>(Lzc/i;)V

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-static {p0, v2, p1, v1}, La1/h;->n(Lzc/j1;ZLzc/o1;I)Lzc/s0;

    move-result-object p1

    new-instance v1, Lzc/t0;

    invoke-direct {v1, p1}, Lzc/t0;-><init>(Lzc/s0;)V

    invoke-virtual {v0, v1}, Lzc/i;->v(Lzc/v1;)V

    invoke-virtual {v0}, Lzc/i;->r()Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_41

    goto :goto_43

    :cond_41
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_43
    if-ne p1, v0, :cond_46

    return-object p1

    :cond_46
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

.method public final Y(Ljava/lang/Object;)Z
    .registers 5

    :cond_0
    invoke-virtual {p0}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lzc/p1;->i0(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lzc/j;->b:Led/z;

    if-ne v0, v1, :cond_e

    const/4 p1, 0x0

    return p1

    :cond_e
    sget-object v1, Lzc/j;->c:Led/z;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_14

    return v2

    :cond_14
    sget-object v1, Lzc/j;->d:Led/z;

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, v0}, Lzc/p1;->y(Ljava/lang/Object;)V

    return v2
.end method

.method public final Z(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    :cond_0
    invoke-virtual {p0}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lzc/p1;->i0(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lzc/j;->b:Led/z;

    if-ne v0, v1, :cond_35

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Job "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " is already complete or completing, but is being completed with "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    instance-of v2, p1, Lzc/s;

    const/4 v3, 0x0

    if-eqz v2, :cond_2c

    check-cast p1, Lzc/s;

    goto :goto_2d

    :cond_2c
    move-object p1, v3

    :goto_2d
    if-eqz p1, :cond_31

    iget-object v3, p1, Lzc/s;->a:Ljava/lang/Throwable;

    :cond_31
    invoke-direct {v0, v1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_35
    sget-object v1, Lzc/j;->d:Led/z;

    if-eq v0, v1, :cond_0

    return-object v0
.end method

.method public a(Ljava/util/concurrent/CancellationException;)V
    .registers 4

    if-nez p1, :cond_c

    new-instance p1, Lzc/k1;

    invoke-virtual {p0}, Lzc/p1;->F()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1, p0}, Lzc/k1;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lzc/p1;)V

    :cond_c
    invoke-virtual {p0, p1}, Lzc/p1;->D(Ljava/util/concurrent/CancellationException;)V

    return-void
.end method

.method public a0()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final c0(Lzc/s1;Ljava/lang/Throwable;)V
    .registers 9

    invoke-virtual {p1}, Led/n;->g()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Led/n;

    const/4 v1, 0x0

    :goto_7
    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_41

    instance-of v2, v0, Lzc/l1;

    if-eqz v2, :cond_3c

    move-object v2, v0

    check-cast v2, Lzc/o1;

    :try_start_14
    invoke-interface {v2, p2}, Lzc/f1;->a(Ljava/lang/Throwable;)V
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_18

    goto :goto_3c

    :catchall_18
    move-exception v3

    if-eqz v1, :cond_1f

    invoke-static {v1, v3}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    goto :goto_3c

    :cond_1f
    new-instance v1, Lzc/u;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Exception in completion handler "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " for "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    sget-object v2, Lcc/r;->a:Lcc/r;

    :cond_3c
    :goto_3c
    invoke-virtual {v0}, Led/n;->h()Led/n;

    move-result-object v0

    goto :goto_7

    :cond_41
    if-eqz v1, :cond_46

    invoke-virtual {p0, v1}, Lzc/p1;->T(Lzc/u;)V

    :cond_46
    invoke-virtual {p0, p2}, Lzc/p1;->E(Ljava/lang/Throwable;)Z

    return-void
.end method

.method public d0(Ljava/lang/Object;)V
    .registers 2

    return-void
.end method

.method public e0()V
    .registers 1

    return-void
.end method

.method public final f0(Lzc/o1;)V
    .registers 5

    new-instance v0, Lzc/s1;

    invoke-direct {v0}, Led/l;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Led/n;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, v0, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Led/n;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, v0, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_12
    invoke-virtual {p1}, Led/n;->g()Ljava/lang/Object;

    move-result-object v2

    if-eq v2, p1, :cond_19

    goto :goto_22

    :cond_19
    invoke-virtual {v1, p1, p1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-virtual {v0, p1}, Led/n;->f(Led/n;)V

    :goto_22
    invoke-virtual {p1}, Led/n;->h()Led/n;

    move-result-object v2

    :cond_26
    sget-object v0, Lzc/p1;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0, p1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2f

    return-void

    :cond_2f
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p1, :cond_26

    return-void

    :cond_36
    invoke-virtual {v1, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eq v2, p1, :cond_19

    goto :goto_12
.end method

.method public final fold(Ljava/lang/Object;Lpc/p;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(TR;",
            "Lpc/p<",
            "-TR;-",
            "Lgc/f$b;",
            "+TR;>;)TR;"
        }
    .end annotation

    invoke-interface {p2, p1, p0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final g0(Ljava/lang/Object;)I
    .registers 6

    instance-of v0, p1, Lzc/v0;

    const/4 v1, 0x1

    sget-object v2, Lzc/p1;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    if-eqz v0, :cond_22

    move-object v0, p1

    check-cast v0, Lzc/v0;

    iget-boolean v0, v0, Lzc/v0;->a:Z

    if-eqz v0, :cond_f

    goto :goto_3d

    :cond_f
    sget-object v0, Lzc/j;->h:Lzc/v0;

    :cond_11
    invoke-virtual {v2, p0, p1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1b

    invoke-virtual {p0}, Lzc/p1;->e0()V

    return v1

    :cond_1b
    invoke-virtual {v2, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, p1, :cond_11

    goto :goto_3b

    :cond_22
    instance-of v0, p1, Lzc/c1;

    if-eqz v0, :cond_3d

    move-object v0, p1

    check-cast v0, Lzc/c1;

    iget-object v0, v0, Lzc/c1;->a:Lzc/s1;

    :cond_2b
    invoke-virtual {v2, p0, p1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_35

    invoke-virtual {p0}, Lzc/p1;->e0()V

    return v1

    :cond_35
    invoke-virtual {v2, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, p1, :cond_2b

    :goto_3b
    const/4 p1, -0x1

    return p1

    :cond_3d
    :goto_3d
    const/4 p1, 0x0

    return p1
.end method

.method public final get(Lgc/f$c;)Lgc/f$b;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Lgc/f$b;",
            ">(",
            "Lgc/f$c<",
            "TE;>;)TE;"
        }
    .end annotation

    invoke-static {p0, p1}, Lgc/f$b$a;->a(Lgc/f$b;Lgc/f$c;)Lgc/f$b;

    move-result-object p1

    return-object p1
.end method

.method public final getKey()Lgc/f$c;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lgc/f$c<",
            "*>;"
        }
    .end annotation

    sget-object v0, Lzc/j1$a;->a:Lzc/j1$a;

    return-object v0
.end method

.method public final getParent()Lzc/j1;
    .registers 2

    sget-object v0, Lzc/p1;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lzc/m;

    if-eqz v0, :cond_f

    invoke-interface {v0}, Lzc/m;->getParent()Lzc/j1;

    move-result-object v0

    return-object v0

    :cond_f
    const/4 v0, 0x0

    return-object v0
.end method

.method public i(Ljava/lang/Object;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")Z"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lzc/p1;->Y(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final i0(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    instance-of v0, p1, Lzc/d1;

    if-nez v0, :cond_7

    sget-object p1, Lzc/j;->b:Led/z;

    return-object p1

    :cond_7
    instance-of v0, p1, Lzc/v0;

    if-nez v0, :cond_f

    instance-of v0, p1, Lzc/o1;

    if-eqz v0, :cond_41

    :cond_f
    instance-of v0, p1, Lzc/n;

    if-nez v0, :cond_41

    instance-of v0, p2, Lzc/s;

    if-nez v0, :cond_41

    move-object v0, p1

    check-cast v0, Lzc/d1;

    sget-object v1, Lzc/p1;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    instance-of p1, p2, Lzc/d1;

    if-eqz p1, :cond_2a

    new-instance p1, Lzc/e1;

    move-object v2, p2

    check-cast v2, Lzc/d1;

    invoke-direct {p1, v2}, Lzc/e1;-><init>(Lzc/d1;)V

    move-object v2, p1

    goto :goto_2b

    :cond_2a
    move-object v2, p2

    :cond_2b
    :goto_2b
    invoke-virtual {v1, p0, v0, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_38

    invoke-virtual {p0, p2}, Lzc/p1;->d0(Ljava/lang/Object;)V

    invoke-virtual {p0, v0, p2}, Lzc/p1;->I(Lzc/d1;Ljava/lang/Object;)V

    return-object p2

    :cond_38
    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eq p1, v0, :cond_2b

    sget-object p1, Lzc/j;->d:Led/z;

    return-object p1

    :cond_41
    check-cast p1, Lzc/d1;

    invoke-virtual {p0, p1}, Lzc/p1;->Q(Lzc/d1;)Lzc/s1;

    move-result-object v0

    if-nez v0, :cond_4c

    sget-object p1, Lzc/j;->d:Led/z;

    return-object p1

    :cond_4c
    instance-of v1, p1, Lzc/p1$c;

    const/4 v2, 0x0

    if-eqz v1, :cond_55

    move-object v1, p1

    check-cast v1, Lzc/p1$c;

    goto :goto_56

    :cond_55
    move-object v1, v2

    :goto_56
    if-nez v1, :cond_5d

    new-instance v1, Lzc/p1$c;

    invoke-direct {v1, v0, v2}, Lzc/p1$c;-><init>(Lzc/s1;Ljava/lang/Throwable;)V

    :cond_5d
    new-instance v3, Lkotlin/jvm/internal/a0;

    invoke-direct {v3}, Lkotlin/jvm/internal/a0;-><init>()V

    monitor-enter v1

    :try_start_63
    invoke-virtual {v1}, Lzc/p1$c;->e()Z

    move-result v4

    if-eqz v4, :cond_70

    sget-object p1, Lzc/j;->b:Led/z;
    :try_end_6b
    .catchall {:try_start_63 .. :try_end_6b} :catchall_6d

    monitor-exit v1

    return-object p1

    :catchall_6d
    move-exception p1

    goto/16 :goto_e8

    :cond_70
    :try_start_70
    sget-object v4, Lzc/p1$c;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    const/4 v5, 0x1

    invoke-virtual {v4, v1, v5}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->set(Ljava/lang/Object;I)V

    if-eq v1, p1, :cond_8b

    sget-object v4, Lzc/p1;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    :cond_7a
    invoke-virtual {v4, p0, p1, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_81

    goto :goto_8b

    :cond_81
    invoke-virtual {v4, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eq v6, p1, :cond_7a

    sget-object p1, Lzc/j;->d:Led/z;
    :try_end_89
    .catchall {:try_start_70 .. :try_end_89} :catchall_6d

    monitor-exit v1

    return-object p1

    :cond_8b
    :goto_8b
    :try_start_8b
    invoke-virtual {v1}, Lzc/p1$c;->d()Z

    move-result v4

    instance-of v6, p2, Lzc/s;

    if-eqz v6, :cond_97

    move-object v6, p2

    check-cast v6, Lzc/s;

    goto :goto_98

    :cond_97
    move-object v6, v2

    :goto_98
    if-eqz v6, :cond_9f

    iget-object v6, v6, Lzc/s;->a:Ljava/lang/Throwable;

    invoke-virtual {v1, v6}, Lzc/p1$c;->a(Ljava/lang/Throwable;)V

    :cond_9f
    invoke-virtual {v1}, Lzc/p1$c;->b()Ljava/lang/Throwable;

    move-result-object v6

    if-nez v4, :cond_a6

    goto :goto_a7

    :cond_a6
    move-object v6, v2

    :goto_a7
    iput-object v6, v3, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    sget-object v3, Lcc/r;->a:Lcc/r;
    :try_end_ab
    .catchall {:try_start_8b .. :try_end_ab} :catchall_6d

    monitor-exit v1

    if-eqz v6, :cond_b1

    invoke-virtual {p0, v0, v6}, Lzc/p1;->c0(Lzc/s1;Ljava/lang/Throwable;)V

    :cond_b1
    instance-of v0, p1, Lzc/n;

    if-eqz v0, :cond_b9

    move-object v0, p1

    check-cast v0, Lzc/n;

    goto :goto_ba

    :cond_b9
    move-object v0, v2

    :goto_ba
    if-nez v0, :cond_c7

    invoke-interface {p1}, Lzc/d1;->c()Lzc/s1;

    move-result-object p1

    if-eqz p1, :cond_c8

    invoke-static {p1}, Lzc/p1;->b0(Led/n;)Lzc/n;

    move-result-object v2

    goto :goto_c8

    :cond_c7
    move-object v2, v0

    :cond_c8
    :goto_c8
    if-eqz v2, :cond_e3

    :cond_ca
    iget-object p1, v2, Lzc/n;->e:Lzc/p1;

    new-instance v0, Lzc/p1$b;

    invoke-direct {v0, p0, v1, v2, p2}, Lzc/p1$b;-><init>(Lzc/p1;Lzc/p1$c;Lzc/n;Ljava/lang/Object;)V

    const/4 v3, 0x0

    invoke-static {p1, v3, v0, v5}, La1/h;->n(Lzc/j1;ZLzc/o1;I)Lzc/s0;

    move-result-object p1

    sget-object v0, Lzc/u1;->a:Lzc/u1;

    if-eq p1, v0, :cond_dd

    sget-object p1, Lzc/j;->c:Led/z;

    return-object p1

    :cond_dd
    invoke-static {v2}, Lzc/p1;->b0(Led/n;)Lzc/n;

    move-result-object v2

    if-nez v2, :cond_ca

    :cond_e3
    invoke-virtual {p0, v1, p2}, Lzc/p1;->M(Lzc/p1$c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :goto_e8
    monitor-exit v1

    throw p1
.end method

.method public isActive()Z
    .registers 3

    invoke-virtual {p0}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lzc/d1;

    if-eqz v1, :cond_12

    check-cast v0, Lzc/d1;

    invoke-interface {v0}, Lzc/d1;->isActive()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public final isCancelled()Z
    .registers 3

    invoke-virtual {p0}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lzc/s;

    if-nez v1, :cond_17

    instance-of v1, v0, Lzc/p1$c;

    if-eqz v1, :cond_15

    check-cast v0, Lzc/p1$c;

    invoke-virtual {v0}, Lzc/p1$c;->d()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    return v0

    :cond_17
    :goto_17
    const/4 v0, 0x1

    return v0
.end method

.method public final minusKey(Lgc/f$c;)Lgc/f;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/f$c<",
            "*>;)",
            "Lgc/f;"
        }
    .end annotation

    invoke-static {p0, p1}, Lgc/f$b$a;->b(Lgc/f$b;Lgc/f$c;)Lgc/f;

    move-result-object p1

    return-object p1
.end method

.method public final plus(Lgc/f;)Lgc/f;
    .registers 2

    invoke-static {p0, p1}, Lgc/f$a;->a(Lgc/f;Lgc/f;)Lgc/f;

    move-result-object p1

    return-object p1
.end method

.method public final q()Ljava/util/concurrent/CancellationException;
    .registers 5

    invoke-virtual {p0}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lzc/p1$c;

    const-string v2, "Job is still new or active: "

    const/4 v3, 0x0

    if-eqz v1, :cond_4d

    check-cast v0, Lzc/p1$c;

    invoke-virtual {v0}, Lzc/p1$c;->b()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_37

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, " is cancelling"

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    instance-of v2, v0, Ljava/util/concurrent/CancellationException;

    if-eqz v2, :cond_28

    move-object v3, v0

    check-cast v3, Ljava/util/concurrent/CancellationException;

    :cond_28
    if-nez v3, :cond_36

    new-instance v2, Lzc/k1;

    if-nez v1, :cond_32

    invoke-virtual {p0}, Lzc/p1;->F()Ljava/lang/String;

    move-result-object v1

    :cond_32
    invoke-direct {v2, v1, v0, p0}, Lzc/k1;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lzc/p1;)V

    return-object v2

    :cond_36
    return-object v3

    :cond_37
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4d
    instance-of v1, v0, Lzc/d1;

    if-nez v1, :cond_81

    instance-of v1, v0, Lzc/s;

    if-eqz v1, :cond_6d

    check-cast v0, Lzc/s;

    iget-object v0, v0, Lzc/s;->a:Ljava/lang/Throwable;

    instance-of v1, v0, Ljava/util/concurrent/CancellationException;

    if-eqz v1, :cond_60

    move-object v3, v0

    check-cast v3, Ljava/util/concurrent/CancellationException;

    :cond_60
    if-nez v3, :cond_6c

    new-instance v1, Lzc/k1;

    invoke-virtual {p0}, Lzc/p1;->F()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0, p0}, Lzc/k1;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lzc/p1;)V

    return-object v1

    :cond_6c
    return-object v3

    :cond_6d
    new-instance v0, Lzc/k1;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, " has completed normally"

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v3, p0}, Lzc/k1;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lzc/p1;)V

    return-object v0

    :cond_81
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public r(Lgc/d;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lzc/p1;->B(Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final s(Lzc/p1;)Lzc/m;
    .registers 4

    new-instance v0, Lzc/n;

    invoke-direct {v0, p1}, Lzc/n;-><init>(Lzc/p1;)V

    const/4 p1, 0x2

    const/4 v1, 0x1

    invoke-static {p0, v1, v0, p1}, La1/h;->n(Lzc/j1;ZLzc/o1;I)Lzc/s0;

    move-result-object p1

    check-cast p1, Lzc/m;

    return-object p1
.end method

.method public final start()Z
    .registers 3

    :goto_0
    invoke-virtual {p0}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Lzc/p1;->g0(Ljava/lang/Object;)I

    move-result v0

    if-eqz v0, :cond_f

    const/4 v1, 0x1

    if-eq v0, v1, :cond_e

    goto :goto_0

    :cond_e
    return v1

    :cond_f
    const/4 v0, 0x0

    return v0
.end method

.method public final t(Lzc/d1;Lzc/s1;Lzc/o1;)Z
    .registers 7

    new-instance v0, Lzc/q1;

    invoke-direct {v0, p3, p0, p1}, Lzc/q1;-><init>(Lzc/o1;Lzc/p1;Lzc/d1;)V

    :goto_5
    sget-object p1, Led/n;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p2}, Led/n;->e()Led/n;

    move-result-object v1

    if-nez v1, :cond_21

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Led/n;

    :goto_13
    invoke-virtual {v1}, Led/n;->i()Z

    move-result v2

    if-nez v2, :cond_1a

    goto :goto_21

    :cond_1a
    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Led/n;

    goto :goto_13

    :cond_21
    :goto_21
    sget-object p1, Led/n;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p1, p3, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object p1, Led/n;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p1, p3, p2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object p2, v0, Led/n$a;->c:Lzc/s1;

    :cond_2d
    invoke-virtual {p1, v1, p2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3d

    invoke-virtual {v0, v1}, Led/b;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_3b

    const/4 p1, 0x1

    return p1

    :cond_3b
    const/4 p1, 0x0

    return p1

    :cond_3d
    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eq v2, p2, :cond_2d

    goto :goto_5
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lzc/p1;->a0()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x7b

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lzc/p1;->h0(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x7d

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lzc/g0;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final v()Ljava/util/concurrent/CancellationException;
    .registers 5

    invoke-virtual {p0}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lzc/p1$c;

    const/4 v2, 0x0

    if-eqz v1, :cond_11

    move-object v1, v0

    check-cast v1, Lzc/p1$c;

    invoke-virtual {v1}, Lzc/p1$c;->b()Ljava/lang/Throwable;

    move-result-object v1

    goto :goto_20

    :cond_11
    instance-of v1, v0, Lzc/s;

    if-eqz v1, :cond_1b

    move-object v1, v0

    check-cast v1, Lzc/s;

    iget-object v1, v1, Lzc/s;->a:Ljava/lang/Throwable;

    goto :goto_20

    :cond_1b
    instance-of v1, v0, Lzc/d1;

    if-nez v1, :cond_39

    move-object v1, v2

    :goto_20
    instance-of v3, v1, Ljava/util/concurrent/CancellationException;

    if-eqz v3, :cond_27

    move-object v2, v1

    check-cast v2, Ljava/util/concurrent/CancellationException;

    :cond_27
    if-nez v2, :cond_38

    new-instance v2, Lzc/k1;

    invoke-static {v0}, Lzc/p1;->h0(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "Parent job is "

    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0, v1, p0}, Lzc/k1;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lzc/p1;)V

    :cond_38
    return-object v2

    :cond_39
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Cannot be cancelling child in this state: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final w(Lpc/l;)Lzc/s0;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Ljava/lang/Throwable;",
            "Lcc/r;",
            ">;)",
            "Lzc/s0;"
        }
    .end annotation

    new-instance v0, Lzc/f1$a;

    invoke-direct {v0, p1}, Lzc/f1$a;-><init>(Lpc/l;)V

    const/4 p1, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v1, v0}, Lzc/p1;->V(ZZLzc/f1;)Lzc/s0;

    move-result-object p1

    return-object p1
.end method

.method public final x()Z
    .registers 2

    invoke-virtual {p0}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lzc/d1;

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public y(Ljava/lang/Object;)V
    .registers 2

    return-void
.end method

.method public z(Ljava/lang/Object;)V
    .registers 2

    invoke-virtual {p0, p1}, Lzc/p1;->y(Ljava/lang/Object;)V

    return-void
.end method

###### Class zc.p1.a (zc.p1$a)
.class public final Lzc/p1$a;
.super Lzc/i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lzc/i<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public final i:Lzc/p1;


# direct methods
.method public constructor <init>(Lgc/d;Lzc/p1;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "-TT;>;",
            "Lzc/p1;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Lzc/i;-><init>(ILgc/d;)V

    iput-object p2, p0, Lzc/p1$a;->i:Lzc/p1;

    return-void
.end method


# virtual methods
.method public final q(Lzc/p1;)Ljava/lang/Throwable;
    .registers 4

    iget-object v0, p0, Lzc/p1$a;->i:Lzc/p1;

    invoke-virtual {v0}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lzc/p1$c;

    if-eqz v1, :cond_14

    move-object v1, v0

    check-cast v1, Lzc/p1$c;

    invoke-virtual {v1}, Lzc/p1$c;->b()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_14

    return-object v1

    :cond_14
    instance-of v1, v0, Lzc/s;

    if-eqz v1, :cond_1d

    check-cast v0, Lzc/s;

    iget-object p1, v0, Lzc/s;->a:Ljava/lang/Throwable;

    return-object p1

    :cond_1d
    invoke-virtual {p1}, Lzc/p1;->q()Ljava/util/concurrent/CancellationException;

    move-result-object p1

    return-object p1
.end method

.method public final y()Ljava/lang/String;
    .registers 2

    const-string v0, "AwaitContinuation"

    return-object v0
.end method

###### Class zc.p1.b (zc.p1$b)
.class public final Lzc/p1$b;
.super Lzc/o1;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final e:Lzc/p1;

.field public final f:Lzc/p1$c;

.field public final g:Lzc/n;

.field public final h:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lzc/p1;Lzc/p1$c;Lzc/n;Ljava/lang/Object;)V
    .registers 5

    invoke-direct {p0}, Lzc/o1;-><init>()V

    iput-object p1, p0, Lzc/p1$b;->e:Lzc/p1;

    iput-object p2, p0, Lzc/p1$b;->f:Lzc/p1$c;

    iput-object p3, p0, Lzc/p1$b;->g:Lzc/n;

    iput-object p4, p0, Lzc/p1$b;->h:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Throwable;)V
    .registers 9

    sget-object p1, Lzc/p1;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    iget-object p1, p0, Lzc/p1$b;->e:Lzc/p1;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lzc/p1$b;->g:Lzc/n;

    invoke-static {v0}, Lzc/p1;->b0(Led/n;)Lzc/n;

    move-result-object v0

    iget-object v1, p0, Lzc/p1$b;->f:Lzc/p1$c;

    iget-object v2, p0, Lzc/p1$b;->h:Ljava/lang/Object;

    if-eqz v0, :cond_2b

    :cond_13
    iget-object v3, v0, Lzc/n;->e:Lzc/p1;

    new-instance v4, Lzc/p1$b;

    invoke-direct {v4, p1, v1, v0, v2}, Lzc/p1$b;-><init>(Lzc/p1;Lzc/p1$c;Lzc/n;Ljava/lang/Object;)V

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-static {v3, v5, v4, v6}, La1/h;->n(Lzc/j1;ZLzc/o1;I)Lzc/s0;

    move-result-object v3

    sget-object v4, Lzc/u1;->a:Lzc/u1;

    if-eq v3, v4, :cond_25

    return-void

    :cond_25
    invoke-static {v0}, Lzc/p1;->b0(Led/n;)Lzc/n;

    move-result-object v0

    if-nez v0, :cond_13

    :cond_2b
    invoke-virtual {p1, v1, v2}, Lzc/p1;->M(Lzc/p1$c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Lzc/p1;->y(Ljava/lang/Object;)V

    return-void
.end method

###### Class zc.p1.c (zc.p1$c)
.class public final Lzc/p1$c;
.super Ljava/lang/Object;

# interfaces
.implements Lzc/d1;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# static fields
.field public static final synthetic b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

.field public static final synthetic c:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

.field public static final synthetic d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;


# instance fields
.field private volatile synthetic _exceptionsHolder$volatile:Ljava/lang/Object;

.field private volatile synthetic _isCompleting$volatile:I

.field private volatile synthetic _rootCause$volatile:Ljava/lang/Object;

.field public final a:Lzc/s1;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "_isCompleting$volatile"

    const-class v1, Lzc/p1$c;

    invoke-static {v1, v0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    move-result-object v0

    sput-object v0, Lzc/p1$c;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    const-string v0, "_rootCause$volatile"

    const-class v2, Ljava/lang/Object;

    invoke-static {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lzc/p1$c;->c:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const-string v0, "_exceptionsHolder$volatile"

    invoke-static {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lzc/p1$c;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    return-void
.end method

.method public constructor <init>(Lzc/s1;Ljava/lang/Throwable;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lzc/p1$c;->a:Lzc/s1;

    const/4 p1, 0x0

    iput p1, p0, Lzc/p1$c;->_isCompleting$volatile:I

    iput-object p2, p0, Lzc/p1$c;->_rootCause$volatile:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Throwable;)V
    .registers 6

    invoke-virtual {p0}, Lzc/p1$c;->b()Ljava/lang/Throwable;

    move-result-object v0

    if-nez v0, :cond_c

    sget-object v0, Lzc/p1$c;->c:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_c
    if-ne p1, v0, :cond_f

    goto :goto_21

    :cond_f
    sget-object v0, Lzc/p1$c;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_1b

    invoke-virtual {v0, p0, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_1b
    instance-of v2, v1, Ljava/lang/Throwable;

    if-eqz v2, :cond_32

    if-ne p1, v1, :cond_22

    :goto_21
    return-void

    :cond_22
    new-instance v2, Ljava/util/ArrayList;

    const/4 v3, 0x4

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, p0, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_32
    instance-of v0, v1, Ljava/util/ArrayList;

    if-eqz v0, :cond_3c

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_3c
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "State is "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final b()Ljava/lang/Throwable;
    .registers 2

    sget-object v0, Lzc/p1$c;->c:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Throwable;

    return-object v0
.end method

.method public final c()Lzc/s1;
    .registers 2

    iget-object v0, p0, Lzc/p1$c;->a:Lzc/s1;

    return-object v0
.end method

.method public final d()Z
    .registers 2

    invoke-virtual {p0}, Lzc/p1$c;->b()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public final e()Z
    .registers 2

    sget-object v0, Lzc/p1$c;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final f(Ljava/lang/Throwable;)Ljava/util/ArrayList;
    .registers 6

    sget-object v0, Lzc/p1$c;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x4

    if-nez v1, :cond_f

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    goto :goto_23

    :cond_f
    instance-of v3, v1, Ljava/lang/Throwable;

    if-eqz v3, :cond_1d

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v1, v3

    goto :goto_23

    :cond_1d
    instance-of v2, v1, Ljava/util/ArrayList;

    if-eqz v2, :cond_3e

    check-cast v1, Ljava/util/ArrayList;

    :goto_23
    invoke-virtual {p0}, Lzc/p1$c;->b()Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_2d

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_2d
    if-eqz p1, :cond_38

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_38

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_38
    sget-object p1, Lzc/j;->f:Led/z;

    invoke-virtual {v0, p0, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :cond_3e
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "State is "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final isActive()Z
    .registers 2

    invoke-virtual {p0}, Lzc/p1$c;->b()Ljava/lang/Throwable;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Finishing[cancelling="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lzc/p1$c;->d()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", completing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lzc/p1$c;->e()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", rootCause="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lzc/p1$c;->b()Ljava/lang/Throwable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", exceptions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lzc/p1$c;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", list="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lzc/p1$c;->a:Lzc/s1;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
