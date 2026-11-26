###### Class gd.a (gd.a)
.class public final Lgd/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Executor;
.implements Ljava/io/Closeable;


# static fields
.field public static final synthetic h:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

.field public static final synthetic i:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

.field public static final synthetic j:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

.field public static final k:Led/z;


# instance fields
.field private volatile synthetic _isTerminated$volatile:I

.field public final a:I

.field public final b:I

.field public final c:J

.field private volatile synthetic controlState$volatile:J

.field public final d:Ljava/lang/String;

.field public final e:Lgd/d;

.field public final f:Lgd/d;

.field public final g:Led/v;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Led/v<",
            "Lgd/a$a;",
            ">;"
        }
    .end annotation
.end field

.field private volatile synthetic parkedWorkersStack$volatile:J


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "parkedWorkersStack$volatile"

    const-class v1, Lgd/a;

    invoke-static {v1, v0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-result-object v0

    sput-object v0, Lgd/a;->h:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    const-string v0, "controlState$volatile"

    invoke-static {v1, v0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-result-object v0

    sput-object v0, Lgd/a;->i:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    const-string v0, "_isTerminated$volatile"

    invoke-static {v1, v0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    move-result-object v0

    sput-object v0, Lgd/a;->j:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    new-instance v0, Led/z;

    const-string v1, "NOT_IN_STACK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lgd/a;->k:Led/z;

    return-void
.end method

.method public constructor <init>(IIJLjava/lang/String;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lgd/a;->a:I

    iput p2, p0, Lgd/a;->b:I

    iput-wide p3, p0, Lgd/a;->c:J

    iput-object p5, p0, Lgd/a;->d:Ljava/lang/String;

    const/4 p5, 0x1

    if-lt p1, p5, :cond_72

    const-string p5, "Max pool size "

    if-lt p2, p1, :cond_62

    const v0, 0x1ffffe

    if-gt p2, v0, :cond_52

    const-wide/16 v0, 0x0

    cmp-long p2, p3, v0

    if-lez p2, :cond_40

    new-instance p2, Lgd/d;

    invoke-direct {p2}, Led/o;-><init>()V

    iput-object p2, p0, Lgd/a;->e:Lgd/d;

    new-instance p2, Lgd/d;

    invoke-direct {p2}, Led/o;-><init>()V

    iput-object p2, p0, Lgd/a;->f:Lgd/d;

    new-instance p2, Led/v;

    add-int/lit8 p3, p1, 0x1

    mul-int/lit8 p3, p3, 0x2

    invoke-direct {p2, p3}, Led/v;-><init>(I)V

    iput-object p2, p0, Lgd/a;->g:Led/v;

    int-to-long p1, p1

    const/16 p3, 0x2a

    shl-long/2addr p1, p3

    iput-wide p1, p0, Lgd/a;->controlState$volatile:J

    const/4 p1, 0x0

    iput p1, p0, Lgd/a;->_isTerminated$volatile:I

    return-void

    :cond_40
    const-string p1, "Idle worker keep alive time "

    const-string p2, " must be positive"

    invoke-static {p1, p3, p4, p2}, Landroidx/appcompat/app/s;->e(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_52
    const-string p1, " should not exceed maximal supported number of threads 2097150"

    invoke-static {p2, p5, p1}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_62
    const-string p3, " should be greater than or equals to core pool size "

    invoke-static {p2, p5, p1, p3}, Landroidx/appcompat/widget/p;->a(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_72
    const-string p2, "Core pool size "

    const-string p3, " should be at least 1"

    invoke-static {p1, p2, p3}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public static synthetic d(Lgd/a;Ljava/lang/Runnable;I)V
    .registers 4

    sget-object v0, Lgd/i;->g:Lcom/unity3d/scar/adapter/common/a;

    and-int/lit8 p2, p2, 0x4

    if-eqz p2, :cond_8

    const/4 p2, 0x0

    goto :goto_9

    :cond_8
    const/4 p2, 0x1

    :goto_9
    invoke-virtual {p0, p1, v0, p2}, Lgd/a;->b(Ljava/lang/Runnable;Lcom/unity3d/scar/adapter/common/a;Z)V

    return-void
.end method


# virtual methods
.method public final a()I
    .registers 13

    iget-object v0, p0, Lgd/a;->g:Led/v;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lgd/a;->j:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v1
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_6d

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_f

    const/4 v1, 0x1

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    if-eqz v1, :cond_15

    monitor-exit v0

    const/4 v0, -0x1

    return v0

    :cond_15
    :try_start_15
    sget-object v1, Lgd/a;->i:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v4

    const-wide/32 v6, 0x1fffff

    and-long v8, v4, v6

    long-to-int v9, v8

    const-wide v10, 0x3ffffe00000L

    and-long/2addr v4, v10

    const/16 v8, 0x15

    shr-long/2addr v4, v8

    long-to-int v5, v4

    sub-int v4, v9, v5

    if-gez v4, :cond_30

    const/4 v4, 0x0

    :cond_30
    iget v5, p0, Lgd/a;->a:I
    :try_end_32
    .catchall {:try_start_15 .. :try_end_32} :catchall_6d

    if-lt v4, v5, :cond_36

    monitor-exit v0

    return v3

    :cond_36
    :try_start_36
    iget v5, p0, Lgd/a;->b:I
    :try_end_38
    .catchall {:try_start_36 .. :try_end_38} :catchall_6d

    if-lt v9, v5, :cond_3c

    monitor-exit v0

    return v3

    :cond_3c
    :try_start_3c
    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v8

    and-long/2addr v8, v6

    long-to-int v3, v8

    add-int/2addr v3, v2

    if-lez v3, :cond_6f

    iget-object v5, p0, Lgd/a;->g:Led/v;

    invoke-virtual {v5, v3}, Led/v;->b(I)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_6f

    new-instance v5, Lgd/a$a;

    invoke-direct {v5, p0, v3}, Lgd/a$a;-><init>(Lgd/a;I)V

    iget-object v8, p0, Lgd/a;->g:Led/v;

    invoke-virtual {v8, v3, v5}, Led/v;->c(ILgd/a$a;)V

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->incrementAndGet(Ljava/lang/Object;)J

    move-result-wide v8
    :try_end_5b
    .catchall {:try_start_3c .. :try_end_5b} :catchall_6d

    and-long/2addr v6, v8

    long-to-int v1, v6

    if-ne v3, v1, :cond_65

    add-int/2addr v4, v2

    monitor-exit v0

    invoke-virtual {v5}, Ljava/lang/Thread;->start()V

    return v4

    :cond_65
    :try_start_65
    const-string v1, "Failed requirement."

    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    :catchall_6d
    move-exception v1

    goto :goto_77

    :cond_6f
    const-string v1, "Failed requirement."

    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_77
    .catchall {:try_start_65 .. :try_end_77} :catchall_6d

    :goto_77
    monitor-exit v0

    throw v1
.end method

.method public final b(Ljava/lang/Runnable;Lcom/unity3d/scar/adapter/common/a;Z)V
    .registers 13

    sget-object v0, Lgd/i;->f:Lgd/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    instance-of v2, p1, Lgd/g;

    if-eqz v2, :cond_14

    check-cast p1, Lgd/g;

    iput-wide v0, p1, Lgd/g;->a:J

    iput-object p2, p1, Lgd/g;->b:Lcom/unity3d/scar/adapter/common/a;

    goto :goto_1a

    :cond_14
    new-instance v2, Lgd/h;

    invoke-direct {v2, p1, v0, v1, p2}, Lgd/h;-><init>(Ljava/lang/Runnable;JLcom/unity3d/scar/adapter/common/a;)V

    move-object p1, v2

    :goto_1a
    iget-object p2, p1, Lgd/g;->b:Lcom/unity3d/scar/adapter/common/a;

    invoke-virtual {p2}, Lcom/unity3d/scar/adapter/common/a;->b()I

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p2, v1, :cond_26

    const/4 p2, 0x1

    goto :goto_27

    :cond_26
    const/4 p2, 0x0

    :goto_27
    sget-object v2, Lgd/a;->i:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    if-eqz p2, :cond_33

    const-wide/32 v3, 0x200000

    invoke-virtual {v2, p0, v3, v4}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->addAndGet(Ljava/lang/Object;J)J

    move-result-wide v3

    goto :goto_35

    :cond_33
    const-wide/16 v3, 0x0

    :goto_35
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    instance-of v6, v5, Lgd/a$a;

    const/4 v7, 0x0

    if-eqz v6, :cond_41

    check-cast v5, Lgd/a$a;

    goto :goto_42

    :cond_41
    move-object v5, v7

    :goto_42
    if-eqz v5, :cond_4d

    iget-object v6, v5, Lgd/a$a;->h:Lgd/a;

    invoke-static {v6, p0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4d

    goto :goto_4e

    :cond_4d
    move-object v5, v7

    :goto_4e
    if-nez v5, :cond_51

    goto :goto_85

    :cond_51
    iget-object v6, v5, Lgd/a$a;->c:Lgd/a$b;

    sget-object v8, Lgd/a$b;->e:Lgd/a$b;

    if-ne v6, v8, :cond_58

    goto :goto_85

    :cond_58
    iget-object v6, p1, Lgd/g;->b:Lcom/unity3d/scar/adapter/common/a;

    invoke-virtual {v6}, Lcom/unity3d/scar/adapter/common/a;->b()I

    move-result v6

    if-nez v6, :cond_67

    iget-object v6, v5, Lgd/a$a;->c:Lgd/a$b;

    sget-object v8, Lgd/a$b;->b:Lgd/a$b;

    if-ne v6, v8, :cond_67

    goto :goto_85

    :cond_67
    iput-boolean v1, v5, Lgd/a$a;->g:Z

    iget-object v6, v5, Lgd/a$a;->a:Lgd/k;

    if-eqz p3, :cond_72

    invoke-virtual {v6, p1}, Lgd/k;->a(Lgd/g;)Lgd/g;

    move-result-object p1

    goto :goto_85

    :cond_72
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lgd/k;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v8, v6, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->getAndSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lgd/g;

    if-nez p1, :cond_81

    move-object p1, v7

    goto :goto_85

    :cond_81
    invoke-virtual {v6, p1}, Lgd/k;->a(Lgd/g;)Lgd/g;

    move-result-object p1

    :goto_85
    if-eqz p1, :cond_b2

    iget-object v6, p1, Lgd/g;->b:Lcom/unity3d/scar/adapter/common/a;

    invoke-virtual {v6}, Lcom/unity3d/scar/adapter/common/a;->b()I

    move-result v6

    if-ne v6, v1, :cond_96

    iget-object v6, p0, Lgd/a;->f:Lgd/d;

    invoke-virtual {v6, p1}, Led/o;->a(Ljava/lang/Runnable;)Z

    move-result p1

    goto :goto_9c

    :cond_96
    iget-object v6, p0, Lgd/a;->e:Lgd/d;

    invoke-virtual {v6, p1}, Led/o;->a(Ljava/lang/Runnable;)Z

    move-result p1

    :goto_9c
    if-eqz p1, :cond_9f

    goto :goto_b2

    :cond_9f
    new-instance p1, Ljava/util/concurrent/RejectedExecutionException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lgd/a;->d:Ljava/lang/String;

    const-string v0, " was terminated"

    invoke-static {p2, p3, v0}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/concurrent/RejectedExecutionException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_b2
    :goto_b2
    if-eqz p3, :cond_b7

    if-eqz v5, :cond_b7

    const/4 v0, 0x1

    :cond_b7
    if-eqz p2, :cond_ce

    if-eqz v0, :cond_bc

    goto :goto_e2

    :cond_bc
    invoke-virtual {p0}, Lgd/a;->m()Z

    move-result p1

    if-eqz p1, :cond_c3

    goto :goto_e2

    :cond_c3
    invoke-virtual {p0, v3, v4}, Lgd/a;->i(J)Z

    move-result p1

    if-eqz p1, :cond_ca

    goto :goto_e2

    :cond_ca
    invoke-virtual {p0}, Lgd/a;->m()Z

    return-void

    :cond_ce
    if-eqz v0, :cond_d1

    goto :goto_e2

    :cond_d1
    invoke-virtual {p0}, Lgd/a;->m()Z

    move-result p1

    if-eqz p1, :cond_d8

    goto :goto_e2

    :cond_d8
    invoke-virtual {v2, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lgd/a;->i(J)Z

    move-result p1

    if-eqz p1, :cond_e3

    :goto_e2
    return-void

    :cond_e3
    invoke-virtual {p0}, Lgd/a;->m()Z

    return-void
.end method

.method public final close()V
    .registers 9

    sget-object v0, Lgd/a;->j:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    instance-of v1, v0, Lgd/a$a;

    const/4 v3, 0x0

    if-eqz v1, :cond_17

    check-cast v0, Lgd/a$a;

    goto :goto_18

    :cond_17
    move-object v0, v3

    :goto_18
    if-eqz v0, :cond_23

    iget-object v1, v0, Lgd/a$a;->h:Lgd/a;

    invoke-static {v1, p0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    goto :goto_24

    :cond_23
    move-object v0, v3

    :goto_24
    iget-object v1, p0, Lgd/a;->g:Led/v;

    monitor-enter v1

    :try_start_27
    sget-object v4, Lgd/a;->i:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v4, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v4
    :try_end_2d
    .catchall {:try_start_27 .. :try_end_2d} :catchall_c0

    const-wide/32 v6, 0x1fffff

    and-long/2addr v4, v6

    long-to-int v5, v4

    monitor-exit v1

    if-gt v2, v5, :cond_75

    const/4 v1, 0x1

    :goto_36
    iget-object v4, p0, Lgd/a;->g:Led/v;

    invoke-virtual {v4, v1}, Led/v;->b(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lgd/a$a;

    if-eq v4, v0, :cond_70

    :goto_40
    invoke-virtual {v4}, Ljava/lang/Thread;->getState()Ljava/lang/Thread$State;

    move-result-object v6

    sget-object v7, Ljava/lang/Thread$State;->TERMINATED:Ljava/lang/Thread$State;

    if-eq v6, v7, :cond_51

    invoke-static {v4}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V

    const-wide/16 v6, 0x2710

    invoke-virtual {v4, v6, v7}, Ljava/lang/Thread;->join(J)V

    goto :goto_40

    :cond_51
    iget-object v4, v4, Lgd/a$a;->a:Lgd/k;

    iget-object v6, p0, Lgd/a;->f:Lgd/d;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lgd/k;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v7, v4, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->getAndSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lgd/g;

    if-eqz v7, :cond_65

    invoke-virtual {v6, v7}, Led/o;->a(Ljava/lang/Runnable;)Z

    :cond_65
    :goto_65
    invoke-virtual {v4}, Lgd/k;->b()Lgd/g;

    move-result-object v7

    if-nez v7, :cond_6c

    goto :goto_70

    :cond_6c
    invoke-virtual {v6, v7}, Led/o;->a(Ljava/lang/Runnable;)Z

    goto :goto_65

    :cond_70
    :goto_70
    if-eq v1, v5, :cond_75

    add-int/lit8 v1, v1, 0x1

    goto :goto_36

    :cond_75
    iget-object v1, p0, Lgd/a;->f:Lgd/d;

    invoke-virtual {v1}, Led/o;->b()V

    iget-object v1, p0, Lgd/a;->e:Lgd/d;

    invoke-virtual {v1}, Led/o;->b()V

    :goto_7f
    if-eqz v0, :cond_87

    invoke-virtual {v0, v2}, Lgd/a$a;->a(Z)Lgd/g;

    move-result-object v1

    if-nez v1, :cond_af

    :cond_87
    iget-object v1, p0, Lgd/a;->e:Lgd/d;

    invoke-virtual {v1}, Led/o;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lgd/g;

    if-nez v1, :cond_af

    iget-object v1, p0, Lgd/a;->f:Lgd/d;

    invoke-virtual {v1}, Led/o;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lgd/g;

    if-nez v1, :cond_af

    if-eqz v0, :cond_a2

    sget-object v1, Lgd/a$b;->e:Lgd/a$b;

    invoke-virtual {v0, v1}, Lgd/a$a;->h(Lgd/a$b;)Z

    :cond_a2
    sget-object v0, Lgd/a;->h:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->set(Ljava/lang/Object;J)V

    sget-object v0, Lgd/a;->i:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->set(Ljava/lang/Object;J)V

    return-void

    :cond_af
    :try_start_af
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_b2
    .catchall {:try_start_af .. :try_end_b2} :catchall_b3

    goto :goto_7f

    :catchall_b3
    move-exception v1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v4

    invoke-interface {v4, v3, v1}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    goto :goto_7f

    :catchall_c0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final execute(Ljava/lang/Runnable;)V
    .registers 3

    const/4 v0, 0x6

    invoke-static {p0, p1, v0}, Lgd/a;->d(Lgd/a;Ljava/lang/Runnable;I)V

    return-void
.end method

.method public final h(Lgd/a$a;II)V
    .registers 13

    :cond_0
    sget-object v0, Lgd/a;->h:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v3

    const-wide/32 v0, 0x1fffff

    and-long/2addr v0, v3

    long-to-int v1, v0

    const-wide/32 v5, 0x200000

    add-long/2addr v5, v3

    const-wide/32 v7, -0x200000

    and-long/2addr v5, v7

    if-ne v1, p2, :cond_36

    if-nez p3, :cond_35

    invoke-virtual {p1}, Lgd/a$a;->c()Ljava/lang/Object;

    move-result-object v0

    :goto_1b
    sget-object v1, Lgd/a;->k:Led/z;

    if-ne v0, v1, :cond_22

    const/4 v0, -0x1

    const/4 v1, -0x1

    goto :goto_36

    :cond_22
    if-nez v0, :cond_27

    const/4 v0, 0x0

    const/4 v1, 0x0

    goto :goto_36

    :cond_27
    check-cast v0, Lgd/a$a;

    invoke-virtual {v0}, Lgd/a$a;->b()I

    move-result v1

    if-eqz v1, :cond_30

    goto :goto_36

    :cond_30
    invoke-virtual {v0}, Lgd/a$a;->c()Ljava/lang/Object;

    move-result-object v0

    goto :goto_1b

    :cond_35
    move v1, p3

    :cond_36
    :goto_36
    if-ltz v1, :cond_0

    int-to-long v0, v1

    or-long/2addr v5, v0

    sget-object v1, Lgd/a;->h:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-object v2, p0

    invoke-virtual/range {v1 .. v6}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void
.end method

.method public final i(J)Z
    .registers 7

    const-wide/32 v0, 0x1fffff

    and-long/2addr v0, p1

    long-to-int v1, v0

    const-wide v2, 0x3ffffe00000L

    and-long/2addr p1, v2

    const/16 v0, 0x15

    shr-long/2addr p1, v0

    long-to-int p2, p1

    sub-int/2addr v1, p2

    const/4 p1, 0x0

    if-gez v1, :cond_14

    const/4 v1, 0x0

    :cond_14
    iget p2, p0, Lgd/a;->a:I

    if-ge v1, p2, :cond_27

    invoke-virtual {p0}, Lgd/a;->a()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_24

    if-le p2, v1, :cond_24

    invoke-virtual {p0}, Lgd/a;->a()I

    :cond_24
    if-lez v0, :cond_27

    return v1

    :cond_27
    return p1
.end method

.method public final m()Z
    .registers 11

    :cond_0
    sget-object v0, Lgd/a;->h:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v3

    const-wide/32 v0, 0x1fffff

    and-long/2addr v0, v3

    long-to-int v1, v0

    iget-object v0, p0, Lgd/a;->g:Led/v;

    invoke-virtual {v0, v1}, Led/v;->b(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgd/a$a;

    const/4 v7, -0x1

    const/4 v8, 0x0

    if-nez v0, :cond_19

    const/4 v0, 0x0

    goto :goto_47

    :cond_19
    const-wide/32 v1, 0x200000

    add-long/2addr v1, v3

    const-wide/32 v5, -0x200000

    and-long/2addr v1, v5

    invoke-virtual {v0}, Lgd/a$a;->c()Ljava/lang/Object;

    move-result-object v5

    :goto_25
    sget-object v9, Lgd/a;->k:Led/z;

    if-ne v5, v9, :cond_2b

    const/4 v6, -0x1

    goto :goto_37

    :cond_2b
    if-nez v5, :cond_2f

    const/4 v6, 0x0

    goto :goto_37

    :cond_2f
    check-cast v5, Lgd/a$a;

    invoke-virtual {v5}, Lgd/a$a;->b()I

    move-result v6

    if-eqz v6, :cond_57

    :goto_37
    if-ltz v6, :cond_0

    int-to-long v5, v6

    or-long/2addr v5, v1

    sget-object v1, Lgd/a;->h:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-object v2, p0

    invoke-virtual/range {v1 .. v6}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, v9}, Lgd/a$a;->g(Ljava/lang/Object;)V

    :goto_47
    if-nez v0, :cond_4a

    return v8

    :cond_4a
    sget-object v1, Lgd/a$a;->i:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v1, v0, v7, v8}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V

    const/4 v0, 0x1

    return v0

    :cond_57
    invoke-virtual {v5}, Lgd/a$a;->c()Ljava/lang/Object;

    move-result-object v5

    goto :goto_25
.end method

.method public final toString()Ljava/lang/String;
    .registers 15

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lgd/a;->g:Led/v;

    invoke-virtual {v1}, Led/v;->a()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    :goto_12
    if-ge v9, v2, :cond_ab

    invoke-virtual {v1, v9}, Led/v;->b(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lgd/a$a;

    if-nez v10, :cond_1e

    goto/16 :goto_a7

    :cond_1e
    iget-object v11, v10, Lgd/a$a;->a:Lgd/k;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v12, Lgd/k;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v12, v11}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-eqz v12, :cond_3a

    sget-object v12, Lgd/k;->c:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v12, v11}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v12

    sget-object v13, Lgd/k;->d:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v13, v11}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v11

    sub-int/2addr v12, v11

    add-int/2addr v12, v4

    goto :goto_47

    :cond_3a
    sget-object v12, Lgd/k;->c:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v12, v11}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v12

    sget-object v13, Lgd/k;->d:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v13, v11}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v11

    sub-int/2addr v12, v11

    :goto_47
    iget-object v10, v10, Lgd/a$a;->c:Lgd/a$b;

    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    move-result v10

    if-eqz v10, :cond_91

    if-eq v10, v4, :cond_7a

    const/4 v11, 0x2

    if-eq v10, v11, :cond_77

    const/4 v11, 0x3

    if-eq v10, v11, :cond_5e

    const/4 v11, 0x4

    if-eq v10, v11, :cond_5b

    goto :goto_a7

    :cond_5b
    add-int/lit8 v8, v8, 0x1

    goto :goto_a7

    :cond_5e
    add-int/lit8 v7, v7, 0x1

    if-lez v12, :cond_a7

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v11, 0x64

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a7

    :cond_77
    add-int/lit8 v6, v6, 0x1

    goto :goto_a7

    :cond_7a
    add-int/lit8 v5, v5, 0x1

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v11, 0x62

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a7

    :cond_91
    add-int/lit8 v3, v3, 0x1

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v11, 0x63

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a7
    :goto_a7
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_12

    :cond_ab
    sget-object v1, Lgd/a;->i:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, p0, Lgd/a;->d:Ljava/lang/String;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v9, 0x40

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lzc/g0;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "[Pool Size {core = "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lgd/a;->a:I

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ", max = "

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, p0, Lgd/a;->b:I

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "}, Worker States {CPU = "

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", blocking = "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", parked = "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", dormant = "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", terminated = "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "}, running workers queues = "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", global CPU queue size = "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lgd/a;->e:Lgd/d;

    invoke-virtual {v0}, Led/o;->c()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", global blocking queue size = "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lgd/a;->f:Lgd/d;

    invoke-virtual {v0}, Led/o;->c()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", Control State {created workers= "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/32 v5, 0x1fffff

    and-long/2addr v5, v1

    long-to-int v0, v5

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", blocking tasks = "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x3ffffe00000L

    and-long/2addr v5, v1

    const/16 v0, 0x15

    shr-long/2addr v5, v0

    long-to-int v0, v5

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", CPUs acquired = "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x7ffffc0000000000L

    and-long/2addr v1, v5

    const/16 v0, 0x2a

    shr-long v0, v1, v0

    long-to-int v1, v0

    sub-int/2addr v9, v1

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "}]"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class gd.a.C0233a (gd.a$a)
.class public final Lgd/a$a;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# static fields
.field public static final synthetic i:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;


# instance fields
.field public final a:Lgd/k;

.field public final b:Lkotlin/jvm/internal/a0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/a0<",
            "Lgd/g;",
            ">;"
        }
    .end annotation
.end field

.field public c:Lgd/a$b;

.field public d:J

.field public e:J

.field public f:I

.field public g:Z

.field public final synthetic h:Lgd/a;

.field private volatile indexInArray:I

.field private volatile nextParkedWorker:Ljava/lang/Object;

.field private volatile synthetic workerCtl$volatile:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-class v0, Lgd/a$a;

    const-string v1, "workerCtl$volatile"

    invoke-static {v0, v1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    move-result-object v0

    sput-object v0, Lgd/a$a;->i:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Lgd/a;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    iput-object p1, p0, Lgd/a$a;->h:Lgd/a;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/Thread;->setDaemon(Z)V

    const-class p1, Lgd/a;

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Thread;->setContextClassLoader(Ljava/lang/ClassLoader;)V

    new-instance p1, Lgd/k;

    invoke-direct {p1}, Lgd/k;-><init>()V

    iput-object p1, p0, Lgd/a$a;->a:Lgd/k;

    new-instance p1, Lkotlin/jvm/internal/a0;

    invoke-direct {p1}, Lkotlin/jvm/internal/a0;-><init>()V

    iput-object p1, p0, Lgd/a$a;->b:Lkotlin/jvm/internal/a0;

    sget-object p1, Lgd/a$b;->d:Lgd/a$b;

    iput-object p1, p0, Lgd/a$a;->c:Lgd/a$b;

    sget-object p1, Lgd/a;->k:Led/z;

    iput-object p1, p0, Lgd/a$a;->nextParkedWorker:Ljava/lang/Object;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    long-to-int p1, v0

    if-eqz p1, :cond_30

    goto :goto_32

    :cond_30
    const/16 p1, 0x2a

    :goto_32
    iput p1, p0, Lgd/a$a;->f:I

    invoke-virtual {p0, p2}, Lgd/a$a;->f(I)V

    return-void
.end method


# virtual methods
.method public final a(Z)Lgd/g;
    .registers 13

    iget-object v0, p0, Lgd/a$a;->c:Lgd/a$b;

    iget-object v2, p0, Lgd/a$a;->h:Lgd/a;

    const/4 v7, 0x0

    const/4 v8, 0x1

    iget-object v9, p0, Lgd/a$a;->a:Lgd/k;

    sget-object v10, Lgd/a$b;->a:Lgd/a$b;

    if-ne v0, v10, :cond_e

    goto/16 :goto_88

    :cond_e
    sget-object v0, Lgd/a;->i:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    :cond_10
    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v3

    const-wide v5, 0x7ffffc0000000000L

    and-long/2addr v5, v3

    const/16 v1, 0x2a

    shr-long/2addr v5, v1

    long-to-int v1, v5

    if-nez v1, :cond_77

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_23
    sget-object p1, Lgd/k;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p1, v9}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgd/g;

    if-nez v0, :cond_2e

    goto :goto_45

    :cond_2e
    iget-object v1, v0, Lgd/g;->b:Lcom/unity3d/scar/adapter/common/a;

    invoke-virtual {v1}, Lcom/unity3d/scar/adapter/common/a;->b()I

    move-result v1

    if-ne v1, v8, :cond_45

    :cond_36
    invoke-virtual {p1, v9, v0, v7}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3e

    move-object v7, v0

    goto :goto_65

    :cond_3e
    invoke-virtual {p1, v9}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eq v1, v0, :cond_36

    goto :goto_23

    :cond_45
    :goto_45
    sget-object p1, Lgd/k;->d:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {p1, v9}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result p1

    sget-object v0, Lgd/k;->c:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v0

    :cond_51
    if-eq p1, v0, :cond_65

    sget-object v1, Lgd/k;->e:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v1, v9}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v1

    if-nez v1, :cond_5c

    goto :goto_65

    :cond_5c
    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v9, v0, v8}, Lgd/k;->c(IZ)Lgd/g;

    move-result-object v1

    if-eqz v1, :cond_51

    move-object v7, v1

    :cond_65
    :goto_65
    if-nez v7, :cond_76

    iget-object p1, v2, Lgd/a;->f:Lgd/d;

    invoke-virtual {p1}, Led/o;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lgd/g;

    if-nez p1, :cond_75

    invoke-virtual {p0, v8}, Lgd/a$a;->i(I)Lgd/g;

    move-result-object p1

    :cond_75
    return-object p1

    :cond_76
    return-object v7

    :cond_77
    const-wide v5, 0x40000000000L

    sub-long v5, v3, v5

    sget-object v1, Lgd/a;->i:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual/range {v1 .. v6}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    move-result v1

    if-eqz v1, :cond_10

    iput-object v10, p0, Lgd/a$a;->c:Lgd/a$b;

    :goto_88
    if-eqz p1, :cond_bc

    iget p1, v2, Lgd/a;->a:I

    mul-int/lit8 p1, p1, 0x2

    invoke-virtual {p0, p1}, Lgd/a$a;->d(I)I

    move-result p1

    if-nez p1, :cond_95

    goto :goto_96

    :cond_95
    const/4 v8, 0x0

    :goto_96
    if-eqz v8, :cond_9f

    invoke-virtual {p0}, Lgd/a$a;->e()Lgd/g;

    move-result-object p1

    if-eqz p1, :cond_9f

    return-object p1

    :cond_9f
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lgd/k;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p1, v9, v7}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->getAndSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lgd/g;

    if-nez p1, :cond_b0

    invoke-virtual {v9}, Lgd/k;->b()Lgd/g;

    move-result-object p1

    :cond_b0
    if-eqz p1, :cond_b3

    return-object p1

    :cond_b3
    if-nez v8, :cond_c3

    invoke-virtual {p0}, Lgd/a$a;->e()Lgd/g;

    move-result-object p1

    if-eqz p1, :cond_c3

    return-object p1

    :cond_bc
    invoke-virtual {p0}, Lgd/a$a;->e()Lgd/g;

    move-result-object p1

    if-eqz p1, :cond_c3

    return-object p1

    :cond_c3
    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Lgd/a$a;->i(I)Lgd/g;

    move-result-object p1

    return-object p1
.end method

.method public final b()I
    .registers 2

    iget v0, p0, Lgd/a$a;->indexInArray:I

    return v0
.end method

.method public final c()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lgd/a$a;->nextParkedWorker:Ljava/lang/Object;

    return-object v0
.end method

.method public final d(I)I
    .registers 5

    iget v0, p0, Lgd/a$a;->f:I

    shl-int/lit8 v1, v0, 0xd

    xor-int/2addr v0, v1

    shr-int/lit8 v1, v0, 0x11

    xor-int/2addr v0, v1

    shl-int/lit8 v1, v0, 0x5

    xor-int/2addr v0, v1

    iput v0, p0, Lgd/a$a;->f:I

    add-int/lit8 v1, p1, -0x1

    and-int v2, v1, p1

    if-nez v2, :cond_16

    and-int p1, v0, v1

    return p1

    :cond_16
    const v1, 0x7fffffff

    and-int/2addr v0, v1

    rem-int/2addr v0, p1

    return v0
.end method

.method public final e()Lgd/g;
    .registers 3

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lgd/a$a;->d(I)I

    move-result v0

    iget-object v1, p0, Lgd/a$a;->h:Lgd/a;

    if-nez v0, :cond_1d

    iget-object v0, v1, Lgd/a;->e:Lgd/d;

    invoke-virtual {v0}, Led/o;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgd/g;

    if-eqz v0, :cond_14

    return-object v0

    :cond_14
    iget-object v0, v1, Lgd/a;->f:Lgd/d;

    invoke-virtual {v0}, Led/o;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgd/g;

    return-object v0

    :cond_1d
    iget-object v0, v1, Lgd/a;->f:Lgd/d;

    invoke-virtual {v0}, Led/o;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgd/g;

    if-eqz v0, :cond_28

    return-object v0

    :cond_28
    iget-object v0, v1, Lgd/a;->e:Lgd/d;

    invoke-virtual {v0}, Led/o;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgd/g;

    return-object v0
.end method

.method public final f(I)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lgd/a$a;->h:Lgd/a;

    iget-object v1, v1, Lgd/a;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-worker-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_16

    const-string v1, "TERMINATED"

    goto :goto_1a

    :cond_16
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    :goto_1a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    iput p1, p0, Lgd/a$a;->indexInArray:I

    return-void
.end method

.method public final g(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lgd/a$a;->nextParkedWorker:Ljava/lang/Object;

    return-void
.end method

.method public final h(Lgd/a$b;)Z
    .registers 8

    iget-object v0, p0, Lgd/a$a;->c:Lgd/a$b;

    sget-object v1, Lgd/a$b;->a:Lgd/a$b;

    if-ne v0, v1, :cond_8

    const/4 v1, 0x1

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    if-eqz v1, :cond_17

    sget-object v2, Lgd/a;->i:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    const-wide v3, 0x40000000000L

    iget-object v5, p0, Lgd/a$a;->h:Lgd/a;

    invoke-virtual {v2, v5, v3, v4}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->addAndGet(Ljava/lang/Object;J)J

    :cond_17
    if-eq v0, p1, :cond_1b

    iput-object p1, p0, Lgd/a$a;->c:Lgd/a$b;

    :cond_1b
    return v1
.end method

.method public final i(I)Lgd/g;
    .registers 27

    move-object/from16 v0, p0

    move/from16 v1, p1

    sget-object v2, Lgd/a;->i:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    iget-object v3, v0, Lgd/a$a;->h:Lgd/a;

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v4

    const-wide/32 v6, 0x1fffff

    and-long/2addr v4, v6

    long-to-int v2, v4

    const/4 v4, 0x0

    const/4 v5, 0x2

    if-ge v2, v5, :cond_16

    return-object v4

    :cond_16
    invoke-virtual {v0, v2}, Lgd/a$a;->d(I)I

    move-result v6

    const/4 v10, 0x0

    const-wide v11, 0x7fffffffffffffffL

    :goto_20
    if-ge v10, v2, :cond_f4

    const/4 v15, 0x1

    add-int/2addr v6, v15

    if-le v6, v2, :cond_27

    const/4 v6, 0x1

    :cond_27
    iget-object v5, v3, Lgd/a;->g:Led/v;

    invoke-virtual {v5, v6}, Led/v;->b(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lgd/a$a;

    if-eqz v5, :cond_e9

    if-eq v5, v0, :cond_e9

    iget-object v5, v5, Lgd/a$a;->a:Lgd/k;

    const/4 v7, 0x3

    if-ne v1, v7, :cond_44

    invoke-virtual {v5}, Lgd/k;->b()Lgd/g;

    move-result-object v7

    const-wide v16, 0x7fffffffffffffffL

    const-wide/16 v18, 0x0

    goto :goto_7a

    :cond_44
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lgd/k;->d:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v7, v5}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v7

    const-wide v16, 0x7fffffffffffffffL

    sget-object v8, Lgd/k;->c:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v8, v5}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v8

    if-ne v1, v15, :cond_5c

    const/4 v9, 0x1

    goto :goto_5d

    :cond_5c
    const/4 v9, 0x0

    :goto_5d
    if-eq v7, v8, :cond_77

    const-wide/16 v18, 0x0

    if-eqz v9, :cond_6d

    sget-object v13, Lgd/k;->e:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v13, v5}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v13

    if-nez v13, :cond_6d

    :goto_6b
    move-object v7, v4

    goto :goto_7a

    :cond_6d
    add-int/lit8 v13, v7, 0x1

    invoke-virtual {v5, v7, v9}, Lgd/k;->c(IZ)Lgd/g;

    move-result-object v7

    if-nez v7, :cond_7a

    move v7, v13

    goto :goto_5d

    :cond_77
    const-wide/16 v18, 0x0

    goto :goto_6b

    :cond_7a
    :goto_7a
    iget-object v13, v0, Lgd/a$a;->b:Lkotlin/jvm/internal/a0;

    if-eqz v7, :cond_86

    iput-object v7, v13, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object v5, v4

    const-wide/16 v7, -0x1

    const-wide/16 v20, -0x1

    goto :goto_cc

    :cond_86
    :goto_86
    sget-object v7, Lgd/k;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v7, v5}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lgd/g;

    if-nez v14, :cond_93

    const-wide/16 v20, -0x1

    goto :goto_a3

    :cond_93
    const-wide/16 v20, -0x1

    iget-object v8, v14, Lgd/g;->b:Lcom/unity3d/scar/adapter/common/a;

    invoke-virtual {v8}, Lcom/unity3d/scar/adapter/common/a;->b()I

    move-result v8

    if-ne v8, v15, :cond_9f

    const/4 v8, 0x1

    goto :goto_a0

    :cond_9f
    const/4 v8, 0x2

    :goto_a0
    and-int/2addr v8, v1

    if-nez v8, :cond_a7

    :goto_a3
    const-wide/16 v7, -0x2

    move-object v5, v4

    goto :goto_cc

    :cond_a7
    sget-object v8, Lgd/i;->f:Lgd/e;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    move-object/from16 v23, v5

    iget-wide v4, v14, Lgd/g;->a:J

    sub-long/2addr v8, v4

    sget-wide v4, Lgd/i;->b:J

    cmp-long v24, v8, v4

    if-gez v24, :cond_bf

    sub-long/2addr v4, v8

    move-wide v7, v4

    const/4 v5, 0x0

    goto :goto_cc

    :cond_bf
    move-object/from16 v4, v23

    :cond_c1
    const/4 v5, 0x0

    invoke-virtual {v7, v4, v14, v5}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e0

    iput-object v14, v13, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-wide/from16 v7, v20

    :goto_cc
    cmp-long v4, v7, v20

    if-nez v4, :cond_d7

    iget-object v1, v13, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v1, Lgd/g;

    iput-object v5, v13, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    return-object v1

    :cond_d7
    cmp-long v4, v7, v18

    if-lez v4, :cond_ee

    invoke-static {v11, v12, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    goto :goto_ee

    :cond_e0
    invoke-virtual {v7, v4}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eq v5, v14, :cond_c1

    move-object v5, v4

    const/4 v4, 0x0

    goto :goto_86

    :cond_e9
    const-wide v16, 0x7fffffffffffffffL

    :cond_ee
    :goto_ee
    add-int/lit8 v10, v10, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x2

    goto/16 :goto_20

    :cond_f4
    const-wide v16, 0x7fffffffffffffffL

    const-wide/16 v18, 0x0

    cmp-long v1, v11, v16

    if-eqz v1, :cond_100

    goto :goto_102

    :cond_100
    move-wide/from16 v11, v18

    :goto_102
    iput-wide v11, v0, Lgd/a$a;->e:J

    const/16 v22, 0x0

    return-object v22
.end method

.method public final run()V
    .registers 24

    move-object/from16 v1, p0

    const/4 v2, 0x0

    :cond_3
    :goto_3
    const/4 v0, 0x0

    :cond_4
    :goto_4
    iget-object v3, v1, Lgd/a$a;->h:Lgd/a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lgd/a;->j:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v4, v3}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v3

    if-eqz v3, :cond_13

    goto/16 :goto_19b

    :cond_13
    iget-object v3, v1, Lgd/a$a;->c:Lgd/a$b;

    sget-object v4, Lgd/a$b;->e:Lgd/a$b;

    if-eq v3, v4, :cond_19b

    iget-boolean v3, v1, Lgd/a$a;->g:Z

    invoke-virtual {v1, v3}, Lgd/a$a;->a(Z)Lgd/g;

    move-result-object v3

    const-wide/32 v5, -0x200000

    const-wide/16 v7, 0x0

    if-eqz v3, :cond_80

    iput-wide v7, v1, Lgd/a$a;->e:J

    sget-object v0, Lgd/a$b;->b:Lgd/a$b;

    iget-object v9, v1, Lgd/a$a;->h:Lgd/a;

    iget-object v10, v3, Lgd/g;->b:Lcom/unity3d/scar/adapter/common/a;

    invoke-virtual {v10}, Lcom/unity3d/scar/adapter/common/a;->b()I

    move-result v10

    iput-wide v7, v1, Lgd/a$a;->d:J

    iget-object v7, v1, Lgd/a$a;->c:Lgd/a$b;

    sget-object v8, Lgd/a$b;->c:Lgd/a$b;

    if-ne v7, v8, :cond_3c

    iput-object v0, v1, Lgd/a$a;->c:Lgd/a$b;

    :cond_3c
    if-nez v10, :cond_3f

    goto :goto_5c

    :cond_3f
    invoke-virtual {v1, v0}, Lgd/a$a;->h(Lgd/a$b;)Z

    move-result v0

    if-eqz v0, :cond_5c

    invoke-virtual {v9}, Lgd/a;->m()Z

    move-result v0

    if-eqz v0, :cond_4c

    goto :goto_5c

    :cond_4c
    sget-object v0, Lgd/a;->i:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v7

    invoke-virtual {v9, v7, v8}, Lgd/a;->i(J)Z

    move-result v0

    if-eqz v0, :cond_59

    goto :goto_5c

    :cond_59
    invoke-virtual {v9}, Lgd/a;->m()Z

    :cond_5c
    :goto_5c
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_5f
    invoke-interface {v3}, Ljava/lang/Runnable;->run()V
    :try_end_62
    .catchall {:try_start_5f .. :try_end_62} :catchall_63

    goto :goto_6f

    :catchall_63
    move-exception v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v7

    invoke-interface {v7, v3, v0}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :goto_6f
    if-nez v10, :cond_72

    goto :goto_3

    :cond_72
    sget-object v0, Lgd/a;->i:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v0, v9, v5, v6}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->addAndGet(Ljava/lang/Object;J)J

    iget-object v0, v1, Lgd/a$a;->c:Lgd/a$b;

    if-eq v0, v4, :cond_3

    sget-object v0, Lgd/a$b;->d:Lgd/a$b;

    iput-object v0, v1, Lgd/a$a;->c:Lgd/a$b;

    goto :goto_3

    :cond_80
    iput-boolean v2, v1, Lgd/a$a;->g:Z

    iget-wide v3, v1, Lgd/a$a;->e:J

    const/4 v9, 0x1

    cmp-long v10, v3, v7

    if-eqz v10, :cond_9f

    if-nez v0, :cond_8e

    const/4 v0, 0x1

    goto/16 :goto_4

    :cond_8e
    sget-object v0, Lgd/a$b;->c:Lgd/a$b;

    invoke-virtual {v1, v0}, Lgd/a$a;->h(Lgd/a$b;)Z

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    iget-wide v3, v1, Lgd/a$a;->e:J

    invoke-static {v3, v4}, Ljava/util/concurrent/locks/LockSupport;->parkNanos(J)V

    iput-wide v7, v1, Lgd/a$a;->e:J

    goto/16 :goto_3

    :cond_9f
    iget-object v3, v1, Lgd/a$a;->nextParkedWorker:Ljava/lang/Object;

    sget-object v4, Lgd/a;->k:Led/z;

    if-eq v3, v4, :cond_162

    sget-object v3, Lgd/a$a;->i:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    const/4 v4, -0x1

    invoke-virtual {v3, v1, v4}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->set(Ljava/lang/Object;I)V

    :cond_ab
    :goto_ab
    iget-object v3, v1, Lgd/a$a;->nextParkedWorker:Ljava/lang/Object;

    sget-object v5, Lgd/a;->k:Led/z;

    if-eq v3, v5, :cond_4

    sget-object v3, Lgd/a$a;->i:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v3, v1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v5

    if-ne v5, v4, :cond_4

    iget-object v5, v1, Lgd/a$a;->h:Lgd/a;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lgd/a;->j:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v6, v5}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v5

    if-eqz v5, :cond_c8

    goto/16 :goto_4

    :cond_c8
    iget-object v5, v1, Lgd/a$a;->c:Lgd/a$b;

    sget-object v12, Lgd/a$b;->e:Lgd/a$b;

    if-ne v5, v12, :cond_d0

    goto/16 :goto_4

    :cond_d0
    sget-object v5, Lgd/a$b;->c:Lgd/a$b;

    invoke-virtual {v1, v5}, Lgd/a$a;->h(Lgd/a$b;)Z

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    iget-wide v13, v1, Lgd/a$a;->d:J

    cmp-long v5, v13, v7

    if-nez v5, :cond_ed

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v13

    iget-object v5, v1, Lgd/a$a;->h:Lgd/a;

    const-wide/32 v15, 0x1fffff

    iget-wide v10, v5, Lgd/a;->c:J

    add-long/2addr v13, v10

    iput-wide v13, v1, Lgd/a$a;->d:J

    goto :goto_f0

    :cond_ed
    const-wide/32 v15, 0x1fffff

    :goto_f0
    iget-object v5, v1, Lgd/a$a;->h:Lgd/a;

    iget-wide v10, v5, Lgd/a;->c:J

    invoke-static {v10, v11}, Ljava/util/concurrent/locks/LockSupport;->parkNanos(J)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    iget-wide v13, v1, Lgd/a$a;->d:J

    sub-long/2addr v10, v13

    cmp-long v5, v10, v7

    if-ltz v5, :cond_ab

    iput-wide v7, v1, Lgd/a$a;->d:J

    iget-object v5, v1, Lgd/a$a;->h:Lgd/a;

    iget-object v10, v5, Lgd/a;->g:Led/v;

    monitor-enter v10

    :try_start_109
    invoke-virtual {v6, v5}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v6
    :try_end_10d
    .catchall {:try_start_109 .. :try_end_10d} :catchall_151

    if-eqz v6, :cond_111

    const/4 v6, 0x1

    goto :goto_112

    :cond_111
    const/4 v6, 0x0

    :goto_112
    if-eqz v6, :cond_116

    monitor-exit v10

    goto :goto_ab

    :cond_116
    :try_start_116
    sget-object v6, Lgd/a;->i:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v6, v5}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v13

    and-long/2addr v13, v15

    long-to-int v11, v13

    iget v13, v5, Lgd/a;->a:I
    :try_end_120
    .catchall {:try_start_116 .. :try_end_120} :catchall_151

    if-gt v11, v13, :cond_124

    monitor-exit v10

    goto :goto_ab

    :cond_124
    :try_start_124
    invoke-virtual {v3, v1, v4, v9}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v3
    :try_end_128
    .catchall {:try_start_124 .. :try_end_128} :catchall_151

    if-nez v3, :cond_12d

    monitor-exit v10

    goto/16 :goto_ab

    :cond_12d
    :try_start_12d
    iget v3, v1, Lgd/a$a;->indexInArray:I

    invoke-virtual {v1, v2}, Lgd/a$a;->f(I)V

    invoke-virtual {v5, v1, v3, v2}, Lgd/a;->h(Lgd/a$a;II)V

    invoke-virtual {v6, v5}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndDecrement(Ljava/lang/Object;)J

    move-result-wide v13

    and-long/2addr v13, v15

    long-to-int v6, v13

    if-eq v6, v3, :cond_153

    iget-object v11, v5, Lgd/a;->g:Led/v;

    invoke-virtual {v11, v6}, Led/v;->b(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lgd/a$a;

    iget-object v13, v5, Lgd/a;->g:Led/v;

    invoke-virtual {v13, v3, v11}, Led/v;->c(ILgd/a$a;)V

    invoke-virtual {v11, v3}, Lgd/a$a;->f(I)V

    invoke-virtual {v5, v11, v6, v3}, Lgd/a;->h(Lgd/a$a;II)V

    goto :goto_153

    :catchall_151
    move-exception v0

    goto :goto_160

    :cond_153
    :goto_153
    iget-object v3, v5, Lgd/a;->g:Led/v;

    const/4 v5, 0x0

    invoke-virtual {v3, v6, v5}, Led/v;->c(ILgd/a$a;)V

    sget-object v3, Lcc/r;->a:Lcc/r;
    :try_end_15b
    .catchall {:try_start_12d .. :try_end_15b} :catchall_151

    monitor-exit v10

    iput-object v12, v1, Lgd/a$a;->c:Lgd/a$b;

    goto/16 :goto_ab

    :goto_160
    monitor-exit v10

    throw v0

    :cond_162
    const-wide/32 v15, 0x1fffff

    iget-object v3, v1, Lgd/a$a;->h:Lgd/a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v7, v1, Lgd/a$a;->nextParkedWorker:Ljava/lang/Object;

    if-eq v7, v4, :cond_170

    goto/16 :goto_4

    :cond_170
    sget-object v4, Lgd/a;->h:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    :goto_172
    invoke-virtual {v4, v3}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v19

    and-long v7, v19, v15

    long-to-int v8, v7

    const-wide/32 v9, 0x200000

    add-long v9, v19, v9

    and-long/2addr v9, v5

    iget v7, v1, Lgd/a$a;->indexInArray:I

    iget-object v11, v3, Lgd/a;->g:Led/v;

    invoke-virtual {v11, v8}, Led/v;->b(I)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v1, Lgd/a$a;->nextParkedWorker:Ljava/lang/Object;

    sget-object v17, Lgd/a;->h:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    int-to-long v7, v7

    or-long v21, v9, v7

    move-object/from16 v18, v3

    invoke-virtual/range {v17 .. v22}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->compareAndSet(Ljava/lang/Object;JJ)Z

    move-result v3

    if-eqz v3, :cond_198

    goto/16 :goto_4

    :cond_198
    move-object/from16 v3, v18

    goto :goto_172

    :cond_19b
    :goto_19b
    sget-object v0, Lgd/a$b;->e:Lgd/a$b;

    invoke-virtual {v1, v0}, Lgd/a$a;->h(Lgd/a$b;)Z

    return-void
.end method

###### Class gd.a.b (gd.a$b)
.class public final enum Lgd/a$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lgd/a$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lgd/a$b;

.field public static final enum b:Lgd/a$b;

.field public static final enum c:Lgd/a$b;

.field public static final enum d:Lgd/a$b;

.field public static final enum e:Lgd/a$b;

.field public static final synthetic f:[Lgd/a$b;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    new-instance v0, Lgd/a$b;

    const-string v1, "CPU_ACQUIRED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lgd/a$b;->a:Lgd/a$b;

    new-instance v1, Lgd/a$b;

    const-string v3, "BLOCKING"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lgd/a$b;->b:Lgd/a$b;

    new-instance v3, Lgd/a$b;

    const-string v5, "PARKING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lgd/a$b;->c:Lgd/a$b;

    new-instance v5, Lgd/a$b;

    const-string v7, "DORMANT"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lgd/a$b;->d:Lgd/a$b;

    new-instance v7, Lgd/a$b;

    const-string v9, "TERMINATED"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lgd/a$b;->e:Lgd/a$b;

    const/4 v9, 0x5

    new-array v9, v9, [Lgd/a$b;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    sput-object v9, Lgd/a$b;->f:[Lgd/a$b;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lgd/a$b;
    .registers 2

    const-class v0, Lgd/a$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lgd/a$b;

    return-object p0
.end method

.method public static values()[Lgd/a$b;
    .registers 1

    sget-object v0, Lgd/a$b;->f:[Lgd/a$b;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lgd/a$b;

    return-object v0
.end method
