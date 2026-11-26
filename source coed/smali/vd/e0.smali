###### Class vd.e0 (vd.e0)
.class public final Lvd/e0;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lvd/d0;

.field public static final b:I

.field public static final c:[Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lvd/d0;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lvd/d0;

    const/4 v6, 0x0

    new-array v1, v6, [B

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lvd/d0;-><init>([BIIZZ)V

    sput-object v0, Lvd/e0;->a:Lvd/d0;

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v0

    sput v0, Lvd/e0;->b:I

    new-array v1, v0, [Ljava/util/concurrent/atomic/AtomicReference;

    :goto_22
    if-ge v6, v0, :cond_2e

    new-instance v2, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v2}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    aput-object v2, v1, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_22

    :cond_2e
    sput-object v1, Lvd/e0;->c:[Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method public static final a(Lvd/d0;)V
    .registers 7

    iget-object v0, p0, Lvd/d0;->f:Lvd/d0;

    if-nez v0, :cond_47

    iget-object v0, p0, Lvd/d0;->g:Lvd/d0;

    if-nez v0, :cond_47

    iget-boolean v0, p0, Lvd/d0;->d:Z

    if-eqz v0, :cond_d

    goto :goto_2b

    :cond_d
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    sget v2, Lvd/e0;->b:I

    int-to-long v2, v2

    const-wide/16 v4, 0x1

    sub-long/2addr v2, v4

    and-long/2addr v0, v2

    long-to-int v1, v0

    sget-object v0, Lvd/e0;->c:[Ljava/util/concurrent/atomic/AtomicReference;

    aget-object v0, v0, v1

    sget-object v1, Lvd/e0;->a:Lvd/d0;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lvd/d0;

    if-ne v2, v1, :cond_2c

    :goto_2b
    return-void

    :cond_2c
    const/4 v1, 0x0

    if-eqz v2, :cond_32

    iget v3, v2, Lvd/d0;->c:I

    goto :goto_33

    :cond_32
    const/4 v3, 0x0

    :goto_33
    const/high16 v4, 0x10000

    if-lt v3, v4, :cond_3b

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void

    :cond_3b
    iput-object v2, p0, Lvd/d0;->f:Lvd/d0;

    iput v1, p0, Lvd/d0;->b:I

    add-int/lit16 v3, v3, 0x2000

    iput v3, p0, Lvd/d0;->c:I

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void

    :cond_47
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed requirement."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final b()Lvd/d0;
    .registers 6

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    sget v2, Lvd/e0;->b:I

    int-to-long v2, v2

    const-wide/16 v4, 0x1

    sub-long/2addr v2, v4

    and-long/2addr v0, v2

    long-to-int v1, v0

    sget-object v0, Lvd/e0;->c:[Ljava/util/concurrent/atomic/AtomicReference;

    aget-object v0, v0, v1

    sget-object v1, Lvd/e0;->a:Lvd/d0;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lvd/d0;

    if-ne v2, v1, :cond_24

    new-instance v0, Lvd/d0;

    invoke-direct {v0}, Lvd/d0;-><init>()V

    return-object v0

    :cond_24
    const/4 v1, 0x0

    if-nez v2, :cond_30

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    new-instance v0, Lvd/d0;

    invoke-direct {v0}, Lvd/d0;-><init>()V

    return-object v0

    :cond_30
    iget-object v3, v2, Lvd/d0;->f:Lvd/d0;

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    iput-object v1, v2, Lvd/d0;->f:Lvd/d0;

    const/4 v0, 0x0

    iput v0, v2, Lvd/d0;->c:I

    return-object v2
.end method
