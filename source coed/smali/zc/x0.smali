###### Class zc.x0 (zc.x0)
.class public abstract Lzc/x0;
.super Lzc/y0;

# interfaces
.implements Lzc/l0;


# static fields
.field public static final synthetic d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

.field public static final synthetic e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

.field public static final synthetic f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;


# instance fields
.field private volatile synthetic _delayed$volatile:Ljava/lang/Object;

.field private volatile synthetic _isCompleted$volatile:I

.field private volatile synthetic _queue$volatile:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "_queue$volatile"

    const-class v1, Lzc/x0;

    const-class v2, Ljava/lang/Object;

    invoke-static {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lzc/x0;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const-string v0, "_delayed$volatile"

    invoke-static {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lzc/x0;->e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const-string v0, "_isCompleted$volatile"

    invoke-static {v1, v0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    move-result-object v0

    sput-object v0, Lzc/x0;->f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lzc/w0;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lzc/x0;->_isCompleted$volatile:I

    return-void
.end method


# virtual methods
.method public final D(JLzc/i;)V
    .registers 7

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_7

    goto :goto_1b

    :cond_7
    const-wide v0, 0x8637bd05af6L

    cmp-long v2, p1, v0

    if-ltz v2, :cond_16

    const-wide v0, 0x7fffffffffffffffL

    goto :goto_1b

    :cond_16
    const-wide/32 v0, 0xf4240

    mul-long v0, v0, p1

    :goto_1b
    const-wide p1, 0x3fffffffffffffffL    # 1.9999999999999998

    cmp-long v2, v0, p1

    if-gez v2, :cond_39

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p1

    new-instance v2, Lzc/x0$a;

    add-long/2addr v0, p1

    invoke-direct {v2, p0, v0, v1, p3}, Lzc/x0$a;-><init>(Lzc/x0;JLzc/i;)V

    invoke-virtual {p0, p1, p2, v2}, Lzc/x0;->d0(JLzc/x0$c;)V

    new-instance p1, Lzc/t0;

    invoke-direct {p1, v2}, Lzc/t0;-><init>(Lzc/s0;)V

    invoke-virtual {p3, p1}, Lzc/i;->v(Lzc/v1;)V

    :cond_39
    return-void
.end method

.method public F(JLzc/f2;Lgc/f;)Lzc/s0;
    .registers 6

    sget-object v0, Lzc/i0;->a:Lzc/l0;

    invoke-interface {v0, p1, p2, p3, p4}, Lzc/l0;->F(JLzc/f2;Lgc/f;)Lzc/s0;

    move-result-object p1

    return-object p1
.end method

.method public final P(Lgc/f;Ljava/lang/Runnable;)V
    .registers 3

    invoke-virtual {p0, p2}, Lzc/x0;->a0(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final W()J
    .registers 12

    invoke-virtual {p0}, Lzc/w0;->X()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_a

    goto/16 :goto_f9

    :cond_a
    sget-object v0, Lzc/x0;->e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lzc/x0$d;

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v0, :cond_53

    sget-object v5, Led/c0;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v5, v0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v5

    if-nez v5, :cond_1f

    goto :goto_53

    :cond_1f
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    :cond_23
    monitor-enter v0

    :try_start_24
    iget-object v7, v0, Led/c0;->a:[Led/d0;

    if-eqz v7, :cond_2b

    aget-object v7, v7, v3
    :try_end_2a
    .catchall {:try_start_24 .. :try_end_2a} :catchall_40

    goto :goto_2c

    :cond_2b
    move-object v7, v4

    :goto_2c
    if-nez v7, :cond_31

    monitor-exit v0

    move-object v7, v4

    goto :goto_4c

    :cond_31
    :try_start_31
    check-cast v7, Lzc/x0$c;

    iget-wide v8, v7, Lzc/x0$c;->a:J

    sub-long v8, v5, v8

    cmp-long v10, v8, v1

    if-ltz v10, :cond_42

    invoke-virtual {p0, v7}, Lzc/x0;->b0(Ljava/lang/Runnable;)Z

    move-result v7

    goto :goto_43

    :catchall_40
    move-exception v1

    goto :goto_51

    :cond_42
    const/4 v7, 0x0

    :goto_43
    if-eqz v7, :cond_4a

    invoke-virtual {v0, v3}, Led/c0;->d(I)Led/d0;

    move-result-object v7
    :try_end_49
    .catchall {:try_start_31 .. :try_end_49} :catchall_40

    goto :goto_4b

    :cond_4a
    move-object v7, v4

    :goto_4b
    monitor-exit v0

    :goto_4c
    check-cast v7, Lzc/x0$c;

    if-nez v7, :cond_23

    goto :goto_53

    :goto_51
    monitor-exit v0

    throw v1

    :cond_53
    :goto_53
    sget-object v0, Lzc/x0;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    :goto_55
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_5c

    goto :goto_8f

    :cond_5c
    instance-of v6, v5, Led/p;

    if-eqz v6, :cond_81

    move-object v6, v5

    check-cast v6, Led/p;

    invoke-virtual {v6}, Led/p;->d()Ljava/lang/Object;

    move-result-object v7

    sget-object v8, Led/p;->g:Led/z;

    if-eq v7, v8, :cond_6f

    move-object v4, v7

    check-cast v4, Ljava/lang/Runnable;

    goto :goto_8f

    :cond_6f
    invoke-virtual {v6}, Led/p;->c()Led/p;

    move-result-object v6

    :cond_73
    invoke-virtual {v0, p0, v5, v6}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7a

    goto :goto_55

    :cond_7a
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-eq v7, v5, :cond_73

    goto :goto_55

    :cond_81
    sget-object v6, Lzc/z0;->b:Led/z;

    if-ne v5, v6, :cond_86

    goto :goto_8f

    :cond_86
    invoke-virtual {v0, p0, v5, v4}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_fc

    move-object v4, v5

    check-cast v4, Ljava/lang/Runnable;

    :goto_8f
    if-eqz v4, :cond_95

    invoke-interface {v4}, Ljava/lang/Runnable;->run()V

    return-wide v1

    :cond_95
    iget-object v0, p0, Lzc/w0;->c:Ldc/i;

    const-wide v4, 0x7fffffffffffffffL

    if-nez v0, :cond_a0

    :goto_9e
    move-wide v6, v4

    goto :goto_a8

    :cond_a0
    invoke-virtual {v0}, Ldc/i;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a7

    goto :goto_9e

    :cond_a7
    move-wide v6, v1

    :goto_a8
    cmp-long v0, v6, v1

    if-nez v0, :cond_ad

    goto :goto_f9

    :cond_ad
    sget-object v0, Lzc/x0;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_db

    instance-of v6, v0, Led/p;

    if-eqz v6, :cond_d6

    check-cast v0, Led/p;

    sget-object v6, Led/p;->f:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v6, v0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v6

    const-wide/32 v8, 0x3fffffff

    and-long/2addr v8, v6

    long-to-int v0, v8

    const-wide v8, 0xfffffffc0000000L

    and-long/2addr v6, v8

    const/16 v8, 0x1e

    shr-long/2addr v6, v8

    long-to-int v7, v6

    if-ne v0, v7, :cond_d3

    const/4 v3, 0x1

    :cond_d3
    if-nez v3, :cond_db

    goto :goto_f9

    :cond_d6
    sget-object v3, Lzc/z0;->b:Led/z;

    if-ne v0, v3, :cond_f9

    goto :goto_fb

    :cond_db
    sget-object v0, Lzc/x0;->e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lzc/x0$d;

    if-eqz v0, :cond_fb

    invoke-virtual {v0}, Led/c0;->b()Led/d0;

    move-result-object v0

    check-cast v0, Lzc/x0$c;

    if-nez v0, :cond_ee

    goto :goto_fb

    :cond_ee
    iget-wide v3, v0, Lzc/x0$c;->a:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    sub-long/2addr v3, v5

    cmp-long v0, v3, v1

    if-gez v0, :cond_fa

    :cond_f9
    :goto_f9
    return-wide v1

    :cond_fa
    return-wide v3

    :cond_fb
    :goto_fb
    return-wide v4

    :cond_fc
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eq v6, v5, :cond_86

    goto/16 :goto_55
.end method

.method public a0(Ljava/lang/Runnable;)V
    .registers 3

    invoke-virtual {p0, p1}, Lzc/x0;->b0(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Lzc/y0;->Y()Ljava/lang/Thread;

    move-result-object p1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    if-eq v0, p1, :cond_13

    invoke-static {p1}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V

    :cond_13
    return-void

    :cond_14
    sget-object v0, Lzc/h0;->g:Lzc/h0;

    invoke-virtual {v0, p1}, Lzc/h0;->a0(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final b0(Ljava/lang/Runnable;)Z
    .registers 8

    :goto_0
    sget-object v0, Lzc/x0;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lzc/x0;->f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v2, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_10

    return v3

    :cond_10
    const/4 v2, 0x1

    if-nez v1, :cond_22

    :cond_13
    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    goto :goto_62

    :cond_1b
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_13

    goto :goto_0

    :cond_22
    instance-of v4, v1, Led/p;

    if-eqz v4, :cond_47

    move-object v4, v1

    check-cast v4, Led/p;

    invoke-virtual {v4, p1}, Led/p;->a(Ljava/lang/Object;)I

    move-result v5

    if-eqz v5, :cond_62

    if-eq v5, v2, :cond_35

    const/4 v0, 0x2

    if-eq v5, v0, :cond_4b

    goto :goto_0

    :cond_35
    invoke-virtual {v4}, Led/p;->c()Led/p;

    move-result-object v3

    :cond_39
    invoke-virtual {v0, p0, v1, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_40

    goto :goto_0

    :cond_40
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eq v2, v1, :cond_39

    goto :goto_0

    :cond_47
    sget-object v4, Lzc/z0;->b:Led/z;

    if-ne v1, v4, :cond_4c

    :cond_4b
    return v3

    :cond_4c
    new-instance v3, Led/p;

    const/16 v4, 0x8

    invoke-direct {v3, v4, v2}, Led/p;-><init>(IZ)V

    move-object v4, v1

    check-cast v4, Ljava/lang/Runnable;

    invoke-virtual {v3, v4}, Led/p;->a(Ljava/lang/Object;)I

    invoke-virtual {v3, p1}, Led/p;->a(Ljava/lang/Object;)I

    :cond_5c
    invoke-virtual {v0, p0, v1, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_63

    :cond_62
    :goto_62
    return v2

    :cond_63
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eq v4, v1, :cond_5c

    goto :goto_0
.end method

.method public final c0()Z
    .registers 8

    iget-object v0, p0, Lzc/w0;->c:Ldc/i;

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ldc/i;->isEmpty()Z

    move-result v0

    goto :goto_b

    :cond_a
    const/4 v0, 0x1

    :goto_b
    const/4 v2, 0x0

    if-nez v0, :cond_f

    goto :goto_54

    :cond_f
    sget-object v0, Lzc/x0;->e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lzc/x0$d;

    if-eqz v0, :cond_27

    sget-object v3, Led/c0;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v3, v0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_23

    const/4 v0, 0x1

    goto :goto_24

    :cond_23
    const/4 v0, 0x0

    :goto_24
    if-nez v0, :cond_27

    goto :goto_54

    :cond_27
    sget-object v0, Lzc/x0;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_30

    goto :goto_53

    :cond_30
    instance-of v3, v0, Led/p;

    if-eqz v3, :cond_4f

    check-cast v0, Led/p;

    sget-object v3, Led/p;->f:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v3, v0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v3

    const-wide/32 v5, 0x3fffffff

    and-long/2addr v5, v3

    long-to-int v0, v5

    const-wide v5, 0xfffffffc0000000L

    and-long/2addr v3, v5

    const/16 v5, 0x1e

    shr-long/2addr v3, v5

    long-to-int v4, v3

    if-ne v0, v4, :cond_4e

    return v1

    :cond_4e
    return v2

    :cond_4f
    sget-object v3, Lzc/z0;->b:Led/z;

    if-ne v0, v3, :cond_54

    :goto_53
    return v1

    :cond_54
    :goto_54
    return v2
.end method

.method public final d0(JLzc/x0$c;)V
    .registers 9

    sget-object v0, Lzc/x0;->f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    sget-object v3, Lzc/x0;->e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_34

    :cond_e
    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lzc/x0$d;

    if-nez v0, :cond_30

    new-instance v4, Lzc/x0$d;

    invoke-direct {v4}, Led/c0;-><init>()V

    iput-wide p1, v4, Lzc/x0$d;->c:J

    :cond_1d
    invoke-virtual {v3, p0, v1, v4}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    goto :goto_2a

    :cond_24
    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1d

    :goto_2a
    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lzc/x0$d;

    :cond_30
    invoke-virtual {p3, p1, p2, v0, p0}, Lzc/x0$c;->e(JLzc/x0$d;Lzc/x0;)I

    move-result v0

    :goto_34
    if-eqz v0, :cond_48

    if-eq v0, v2, :cond_44

    const/4 p1, 0x2

    if-ne v0, p1, :cond_3c

    goto :goto_66

    :cond_3c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "unexpected result"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_44
    invoke-virtual {p0, p1, p2, p3}, Lzc/y0;->Z(JLzc/x0$c;)V

    return-void

    :cond_48
    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lzc/x0$d;

    if-eqz p1, :cond_57

    invoke-virtual {p1}, Led/c0;->b()Led/d0;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Lzc/x0$c;

    :cond_57
    if-ne v1, p3, :cond_66

    invoke-virtual {p0}, Lzc/y0;->Y()Ljava/lang/Thread;

    move-result-object p1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    if-eq p2, p1, :cond_66

    invoke-static {p1}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V

    :cond_66
    :goto_66
    return-void
.end method

.method public shutdown()V
    .registers 8

    sget-object v0, Lzc/c2;->a:Ljava/lang/ThreadLocal;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    sget-object v0, Lzc/x0;->f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    const/4 v2, 0x1

    invoke-virtual {v0, p0, v2}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->set(Ljava/lang/Object;I)V

    sget-object v0, Lzc/z0;->b:Led/z;

    sget-object v3, Lzc/x0;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    :goto_10
    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_24

    :cond_16
    invoke-virtual {v3, p0, v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1d

    goto :goto_44

    :cond_1d
    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_16

    goto :goto_10

    :cond_24
    instance-of v5, v4, Led/p;

    if-eqz v5, :cond_2e

    check-cast v4, Led/p;

    invoke-virtual {v4}, Led/p;->b()Z

    goto :goto_44

    :cond_2e
    if-ne v4, v0, :cond_31

    goto :goto_44

    :cond_31
    new-instance v5, Led/p;

    const/16 v6, 0x8

    invoke-direct {v5, v6, v2}, Led/p;-><init>(IZ)V

    move-object v6, v4

    check-cast v6, Ljava/lang/Runnable;

    invoke-virtual {v5, v6}, Led/p;->a(Ljava/lang/Object;)I

    :cond_3e
    invoke-virtual {v3, p0, v4, v5}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7b

    :cond_44
    :goto_44
    invoke-virtual {p0}, Lzc/x0;->W()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_44

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    :goto_52
    sget-object v0, Lzc/x0;->e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lzc/x0$d;

    if-eqz v0, :cond_7a

    monitor-enter v0

    :try_start_5d
    sget-object v4, Led/c0;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v4, v0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v4

    if-lez v4, :cond_6d

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Led/c0;->d(I)Led/d0;

    move-result-object v4
    :try_end_6a
    .catchall {:try_start_5d .. :try_end_6a} :catchall_6b

    goto :goto_6e

    :catchall_6b
    move-exception v1

    goto :goto_78

    :cond_6d
    move-object v4, v1

    :goto_6e
    monitor-exit v0

    check-cast v4, Lzc/x0$c;

    if-nez v4, :cond_74

    goto :goto_7a

    :cond_74
    invoke-virtual {p0, v2, v3, v4}, Lzc/y0;->Z(JLzc/x0$c;)V

    goto :goto_52

    :goto_78
    monitor-exit v0

    throw v1

    :cond_7a
    :goto_7a
    return-void

    :cond_7b
    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eq v6, v4, :cond_3e

    goto :goto_10
.end method

###### Class zc.x0.a (zc.x0$a)
.class public final Lzc/x0$a;
.super Lzc/x0$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final c:Lzc/i;

.field public final synthetic d:Lzc/x0;


# direct methods
.method public constructor <init>(Lzc/x0;JLzc/i;)V
    .registers 5

    iput-object p1, p0, Lzc/x0$a;->d:Lzc/x0;

    invoke-direct {p0, p2, p3}, Lzc/x0$c;-><init>(J)V

    iput-object p4, p0, Lzc/x0$a;->c:Lzc/i;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lzc/x0$a;->d:Lzc/x0;

    sget-object v1, Lcc/r;->a:Lcc/r;

    iget-object v2, p0, Lzc/x0$a;->c:Lzc/i;

    invoke-virtual {v2, v0, v1}, Lzc/i;->B(Lzc/y;Ljava/lang/Object;)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Lzc/x0$c;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lzc/x0$a;->c:Lzc/i;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class zc.x0.b (zc.x0$b)
.class public final Lzc/x0$b;
.super Lzc/x0$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final c:Lzc/f2;


# direct methods
.method public constructor <init>(JLzc/f2;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Lzc/x0$c;-><init>(J)V

    iput-object p3, p0, Lzc/x0$b;->c:Lzc/f2;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lzc/x0$b;->c:Lzc/f2;

    invoke-virtual {v0}, Lzc/f2;->run()V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Lzc/x0$c;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lzc/x0$b;->c:Lzc/f2;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class zc.x0.c (zc.x0$c)
.class public abstract Lzc/x0$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;
.implements Ljava/lang/Comparable;
.implements Lzc/s0;
.implements Led/d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Runnable;",
        "Ljava/lang/Comparable<",
        "Lzc/x0$c;",
        ">;",
        "Lzc/s0;",
        "Led/d0;"
    }
.end annotation


# instance fields
.field private volatile _heap:Ljava/lang/Object;

.field public a:J

.field public b:I


# direct methods
.method public constructor <init>(J)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lzc/x0$c;->a:J

    const/4 p1, -0x1

    iput p1, p0, Lzc/x0$c;->b:I

    return-void
.end method


# virtual methods
.method public final a(Lzc/x0$d;)V
    .registers 4

    iget-object v0, p0, Lzc/x0$c;->_heap:Ljava/lang/Object;

    sget-object v1, Lzc/z0;->a:Led/z;

    if-eq v0, v1, :cond_9

    iput-object p1, p0, Lzc/x0$c;->_heap:Ljava/lang/Object;

    return-void

    :cond_9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed requirement."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final c()Led/c0;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Led/c0<",
            "*>;"
        }
    .end annotation

    iget-object v0, p0, Lzc/x0$c;->_heap:Ljava/lang/Object;

    instance-of v1, v0, Led/c0;

    if-eqz v1, :cond_9

    check-cast v0, Led/c0;

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public final compareTo(Ljava/lang/Object;)I
    .registers 6

    check-cast p1, Lzc/x0$c;

    iget-wide v0, p0, Lzc/x0$c;->a:J

    iget-wide v2, p1, Lzc/x0$c;->a:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_f

    const/4 p1, 0x1

    return p1

    :cond_f
    if-gez p1, :cond_13

    const/4 p1, -0x1

    return p1

    :cond_13
    const/4 p1, 0x0

    return p1
.end method

.method public final d()V
    .registers 4

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lzc/x0$c;->_heap:Ljava/lang/Object;

    sget-object v1, Lzc/z0;->a:Led/z;
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_10

    if-ne v0, v1, :cond_9

    monitor-exit p0

    return-void

    :cond_9
    :try_start_9
    instance-of v2, v0, Lzc/x0$d;

    if-eqz v2, :cond_12

    check-cast v0, Lzc/x0$d;

    goto :goto_13

    :catchall_10
    move-exception v0

    goto :goto_1e

    :cond_12
    const/4 v0, 0x0

    :goto_13
    if-eqz v0, :cond_18

    invoke-virtual {v0, p0}, Led/c0;->c(Lzc/x0$c;)V

    :cond_18
    iput-object v1, p0, Lzc/x0$c;->_heap:Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_1c
    .catchall {:try_start_9 .. :try_end_1c} :catchall_10

    monitor-exit p0

    return-void

    :goto_1e
    monitor-exit p0

    throw v0
.end method

.method public final e(JLzc/x0$d;Lzc/x0;)I
    .registers 13

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lzc/x0$c;->_heap:Ljava/lang/Object;

    sget-object v1, Lzc/z0;->a:Led/z;
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_27

    if-ne v0, v1, :cond_a

    monitor-exit p0

    const/4 p1, 0x2

    return p1

    :cond_a
    :try_start_a
    monitor-enter p3
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_27

    :try_start_b
    iget-object v0, p3, Led/c0;->a:[Led/d0;

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    aget-object v0, v0, v1

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    check-cast v0, Lzc/x0$c;

    sget-object v2, Lzc/x0;->f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v2, p4}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result p4
    :try_end_1c
    .catchall {:try_start_b .. :try_end_1c} :catchall_30

    const/4 v2, 0x1

    if-eqz p4, :cond_21

    const/4 p4, 0x1

    goto :goto_22

    :cond_21
    const/4 p4, 0x0

    :goto_22
    if-eqz p4, :cond_29

    :try_start_24
    monitor-exit p3
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_27

    monitor-exit p0

    return v2

    :catchall_27
    move-exception p1

    goto :goto_59

    :cond_29
    const-wide/16 v2, 0x0

    if-nez v0, :cond_32

    :try_start_2d
    iput-wide p1, p3, Lzc/x0$d;->c:J

    goto :goto_46

    :catchall_30
    move-exception p1

    goto :goto_57

    :cond_32
    iget-wide v4, v0, Lzc/x0$c;->a:J

    sub-long v6, v4, p1

    cmp-long p4, v6, v2

    if-ltz p4, :cond_3b

    goto :goto_3c

    :cond_3b
    move-wide p1, v4

    :goto_3c
    iget-wide v4, p3, Lzc/x0$d;->c:J

    sub-long v4, p1, v4

    cmp-long p4, v4, v2

    if-lez p4, :cond_46

    iput-wide p1, p3, Lzc/x0$d;->c:J

    :cond_46
    :goto_46
    iget-wide p1, p0, Lzc/x0$c;->a:J

    iget-wide v4, p3, Lzc/x0$d;->c:J

    sub-long/2addr p1, v4

    cmp-long p4, p1, v2

    if-gez p4, :cond_51

    iput-wide v4, p0, Lzc/x0$c;->a:J

    :cond_51
    invoke-virtual {p3, p0}, Led/c0;->a(Lzc/x0$c;)V
    :try_end_54
    .catchall {:try_start_2d .. :try_end_54} :catchall_30

    :try_start_54
    monitor-exit p3
    :try_end_55
    .catchall {:try_start_54 .. :try_end_55} :catchall_27

    monitor-exit p0

    return v1

    :goto_57
    :try_start_57
    monitor-exit p3

    throw p1
    :try_end_59
    .catchall {:try_start_57 .. :try_end_59} :catchall_27

    :goto_59
    monitor-exit p0

    throw p1
.end method

.method public final setIndex(I)V
    .registers 2

    iput p1, p0, Lzc/x0$c;->b:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Delayed[nanos="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lzc/x0$c;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class zc.x0.d (zc.x0$d)
.class public final Lzc/x0$d;
.super Led/c0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Led/c0<",
        "Lzc/x0$c;",
        ">;"
    }
.end annotation


# instance fields
.field public c:J
