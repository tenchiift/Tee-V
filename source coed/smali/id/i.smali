###### Class id.i (id.i)
.class public Lid/i;
.super Ljava/lang/Object;

# interfaces
.implements Lid/h;


# static fields
.field public static final synthetic c:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

.field public static final synthetic d:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

.field public static final synthetic e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

.field public static final synthetic f:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

.field public static final synthetic g:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;


# instance fields
.field private volatile synthetic _availablePermits$volatile:I

.field public final a:I

.field public final b:Lid/j;

.field private volatile synthetic deqIdx$volatile:J

.field private volatile synthetic enqIdx$volatile:J

.field private volatile synthetic head$volatile:Ljava/lang/Object;

.field private volatile synthetic tail$volatile:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "head$volatile"

    const-class v1, Lid/i;

    const-class v2, Ljava/lang/Object;

    invoke-static {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lid/i;->c:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const-string v0, "deqIdx$volatile"

    invoke-static {v1, v0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-result-object v0

    sput-object v0, Lid/i;->d:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    const-string v0, "tail$volatile"

    invoke-static {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lid/i;->e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const-string v0, "enqIdx$volatile"

    invoke-static {v1, v0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    move-result-object v0

    sput-object v0, Lid/i;->f:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    const-string v0, "_availablePermits$volatile"

    invoke-static {v1, v0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    move-result-object v0

    sput-object v0, Lid/i;->g:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    return-void
.end method

.method public constructor <init>(I)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lid/i;->a:I

    if-lez p1, :cond_30

    if-ltz p1, :cond_20

    new-instance v0, Lid/m;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const-wide/16 v3, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lid/m;-><init>(JLid/m;I)V

    iput-object v0, p0, Lid/i;->head$volatile:Ljava/lang/Object;

    iput-object v0, p0, Lid/i;->tail$volatile:Ljava/lang/Object;

    iput p1, p0, Lid/i;->_availablePermits$volatile:I

    new-instance p1, Lid/j;

    invoke-direct {p1, p0}, Lid/j;-><init>(Lid/i;)V

    iput-object p1, p0, Lid/i;->b:Lid/j;

    return-void

    :cond_20
    const-string v0, "The number of acquired permits should be in 0.."

    invoke-static {p1, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_30
    const-string v0, "Semaphore should have at least 1 permit, but had "

    invoke-static {p1, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final a(Lz2/b$c;)Ljava/lang/Object;
    .registers 5

    :cond_0
    sget-object v0, Lid/i;->g:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->getAndDecrement(Ljava/lang/Object;)I

    move-result v1

    iget v2, p0, Lid/i;->a:I

    if-gt v1, v2, :cond_0

    if-lez v1, :cond_f

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_f
    invoke-static {p1}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object p1

    invoke-static {p1}, Lcc/f;->e(Lgc/d;)Lzc/i;

    move-result-object p1

    :try_start_17
    invoke-virtual {p0, p1}, Lid/i;->d(Lzc/k2;)Z

    move-result v1

    if-nez v1, :cond_33

    :cond_1d
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->getAndDecrement(Ljava/lang/Object;)I

    move-result v1

    if-gt v1, v2, :cond_1d

    if-lez v1, :cond_2d

    sget-object v0, Lcc/r;->a:Lcc/r;

    iget-object v1, p0, Lid/i;->b:Lid/j;

    invoke-virtual {p1, v1, v0}, Lzc/i;->k(Lpc/l;Ljava/lang/Object;)V

    goto :goto_33

    :cond_2d
    invoke-virtual {p0, p1}, Lid/i;->d(Lzc/k2;)Z

    move-result v1
    :try_end_31
    .catchall {:try_start_17 .. :try_end_31} :catchall_44

    if-eqz v1, :cond_1d

    :cond_33
    :goto_33
    invoke-virtual {p1}, Lzc/i;->r()Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_3c

    goto :goto_3e

    :cond_3c
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_3e
    if-ne p1, v0, :cond_41

    return-object p1

    :cond_41
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_44
    move-exception v0

    invoke-virtual {p1}, Lzc/i;->z()V

    throw v0
.end method

.method public final d(Lzc/k2;)Z
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lid/i;->e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lid/m;

    sget-object v4, Lid/i;->f:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v4, v0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v4

    sget-object v6, Lid/i$a;->a:Lid/i$a;

    sget v7, Lid/l;->f:I

    int-to-long v7, v7

    div-long v7, v4, v7

    :goto_19
    invoke-static {v3, v7, v8, v6}, Led/c;->a(Led/x;JLpc/p;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9}, Lcc/f;->g(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5d

    invoke-static {v9}, Lcc/f;->f(Ljava/lang/Object;)Led/x;

    move-result-object v10

    :cond_27
    :goto_27
    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Led/x;

    iget-wide v12, v11, Led/x;->c:J

    iget-wide v14, v10, Led/x;->c:J

    cmp-long v16, v12, v14

    if-ltz v16, :cond_36

    goto :goto_5d

    :cond_36
    invoke-virtual {v10}, Led/x;->j()Z

    move-result v12

    if-nez v12, :cond_3d

    goto :goto_19

    :cond_3d
    invoke-virtual {v2, v0, v11, v10}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4d

    invoke-virtual {v11}, Led/x;->f()Z

    move-result v2

    if-eqz v2, :cond_5d

    invoke-virtual {v11}, Led/d;->e()V

    goto :goto_5d

    :cond_4d
    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-eq v12, v11, :cond_3d

    invoke-virtual {v10}, Led/x;->f()Z

    move-result v11

    if-eqz v11, :cond_27

    invoke-virtual {v10}, Led/d;->e()V

    goto :goto_27

    :cond_5d
    :goto_5d
    invoke-static {v9}, Lcc/f;->f(Ljava/lang/Object;)Led/x;

    move-result-object v2

    check-cast v2, Lid/m;

    iget-object v3, v2, Lid/m;->e:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    sget v6, Lid/l;->f:I

    int-to-long v6, v6

    rem-long/2addr v4, v6

    long-to-int v5, v4

    :cond_6a
    const/4 v4, 0x0

    invoke-virtual {v3, v5, v4, v1}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->compareAndSet(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    const/4 v6, 0x1

    if-eqz v4, :cond_76

    invoke-interface {v1, v2, v5}, Lzc/k2;->b(Led/x;I)V

    return v6

    :cond_76
    invoke-virtual {v3, v5}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_6a

    sget-object v4, Lid/l;->b:Led/z;

    sget-object v7, Lid/l;->c:Led/z;

    :cond_80
    invoke-virtual {v3, v5, v4, v7}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->compareAndSet(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_90

    check-cast v1, Lzc/h;

    sget-object v2, Lcc/r;->a:Lcc/r;

    iget-object v3, v0, Lid/i;->b:Lid/j;

    invoke-interface {v1, v3, v2}, Lzc/h;->k(Lpc/l;Ljava/lang/Object;)V

    return v6

    :cond_90
    invoke-virtual {v3, v5}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eq v2, v4, :cond_80

    const/4 v1, 0x0

    return v1
.end method

.method public final release()V
    .registers 16

    :cond_0
    sget-object v0, Lid/i;->g:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->getAndIncrement(Ljava/lang/Object;)I

    move-result v1

    iget v2, p0, Lid/i;->a:I

    if-ge v1, v2, :cond_ee

    if-ltz v1, :cond_e

    goto/16 :goto_d5

    :cond_e
    sget-object v0, Lid/i;->c:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lid/m;

    sget-object v2, Lid/i;->d:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v2, p0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v2

    sget v4, Lid/l;->f:I

    int-to-long v4, v4

    div-long v4, v2, v4

    sget-object v6, Lid/k;->a:Lid/k;

    :goto_23
    invoke-static {v1, v4, v5, v6}, Led/c;->a(Led/x;JLpc/p;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lcc/f;->g(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_67

    invoke-static {v7}, Lcc/f;->f(Ljava/lang/Object;)Led/x;

    move-result-object v8

    :cond_31
    :goto_31
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Led/x;

    iget-wide v10, v9, Led/x;->c:J

    iget-wide v12, v8, Led/x;->c:J

    cmp-long v14, v10, v12

    if-ltz v14, :cond_40

    goto :goto_67

    :cond_40
    invoke-virtual {v8}, Led/x;->j()Z

    move-result v10

    if-nez v10, :cond_47

    goto :goto_23

    :cond_47
    invoke-virtual {v0, p0, v9, v8}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_57

    invoke-virtual {v9}, Led/x;->f()Z

    move-result v0

    if-eqz v0, :cond_67

    invoke-virtual {v9}, Led/d;->e()V

    goto :goto_67

    :cond_57
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-eq v10, v9, :cond_47

    invoke-virtual {v8}, Led/x;->f()Z

    move-result v9

    if-eqz v9, :cond_31

    invoke-virtual {v8}, Led/d;->e()V

    goto :goto_31

    :cond_67
    :goto_67
    invoke-static {v7}, Lcc/f;->f(Ljava/lang/Object;)Led/x;

    move-result-object v0

    check-cast v0, Lid/m;

    invoke-virtual {v0}, Led/d;->b()V

    iget-object v1, v0, Lid/m;->e:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    iget-wide v6, v0, Led/x;->c:J

    const/4 v0, 0x0

    cmp-long v8, v6, v4

    if-lez v8, :cond_7a

    goto :goto_d3

    :cond_7a
    sget v4, Lid/l;->f:I

    int-to-long v4, v4

    rem-long/2addr v2, v4

    long-to-int v3, v2

    sget-object v2, Lid/l;->b:Led/z;

    invoke-virtual {v1, v3, v2}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->getAndSet(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const/4 v4, 0x1

    if-nez v2, :cond_ae

    sget v2, Lid/l;->a:I

    const/4 v5, 0x0

    :goto_8b
    if-ge v5, v2, :cond_9a

    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    sget-object v7, Lid/l;->c:Led/z;

    if-ne v6, v7, :cond_97

    :goto_95
    const/4 v0, 0x1

    goto :goto_d3

    :cond_97
    add-int/lit8 v5, v5, 0x1

    goto :goto_8b

    :cond_9a
    sget-object v5, Lid/l;->b:Led/z;

    sget-object v6, Lid/l;->d:Led/z;

    :cond_9e
    invoke-virtual {v1, v3, v5, v6}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->compareAndSet(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a6

    const/4 v0, 0x1

    goto :goto_ac

    :cond_a6
    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eq v2, v5, :cond_9e

    :goto_ac
    xor-int/2addr v0, v4

    goto :goto_d3

    :cond_ae
    sget-object v1, Lid/l;->e:Led/z;

    if-ne v2, v1, :cond_b3

    goto :goto_d3

    :cond_b3
    instance-of v1, v2, Lzc/h;

    if-eqz v1, :cond_c7

    check-cast v2, Lzc/h;

    sget-object v1, Lcc/r;->a:Lcc/r;

    iget-object v3, p0, Lid/i;->b:Lid/j;

    invoke-interface {v2, v3, v1}, Lzc/h;->l(Lpc/l;Ljava/lang/Object;)Led/z;

    move-result-object v1

    if-eqz v1, :cond_d3

    invoke-interface {v2, v1}, Lzc/h;->o(Ljava/lang/Object;)V

    goto :goto_95

    :cond_c7
    instance-of v0, v2, Lhd/b;

    if-eqz v0, :cond_d6

    check-cast v2, Lhd/b;

    sget-object v0, Lcc/r;->a:Lcc/r;

    invoke-interface {v2, p0, v0}, Lhd/b;->c(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    :cond_d3
    :goto_d3
    if-eqz v0, :cond_0

    :goto_d5
    return-void

    :cond_d6
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "unexpected: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_ee
    :goto_ee
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v1

    if-le v1, v2, :cond_fb

    invoke-virtual {v0, p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v1

    if-nez v1, :cond_fb

    goto :goto_ee

    :cond_fb
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "The number of released permits cannot be greater than "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class id.i.a (id.i$a)
.class public final synthetic Lid/i$a;
.super Lkotlin/jvm/internal/k;

# interfaces
.implements Lpc/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lpc/p<",
        "Ljava/lang/Long;",
        "Lid/m;",
        "Lid/m;",
        ">;"
    }
.end annotation


# static fields
.field public static final a:Lid/i$a;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lid/i$a;

    const-string v4, "createSegment(JLkotlinx/coroutines/sync/SemaphoreSegment;)Lkotlinx/coroutines/sync/SemaphoreSegment;"

    const/4 v5, 0x1

    const/4 v1, 0x2

    const-class v2, Lid/l;

    const-string v3, "createSegment"

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/k;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sput-object v0, Lid/i$a;->a:Lid/i$a;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    check-cast p2, Lid/m;

    sget p1, Lid/l;->a:I

    new-instance p1, Lid/m;

    const/4 v2, 0x0

    invoke-direct {p1, v0, v1, p2, v2}, Lid/m;-><init>(JLid/m;I)V

    return-object p1
.end method
