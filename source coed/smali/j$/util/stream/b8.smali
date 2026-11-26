###### Class j$.util.stream.b8 (j$.util.stream.b8)
.class public abstract Lj$/util/stream/b8;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lj$/util/Spliterator;

.field public final b:Z

.field public final c:I

.field public final d:J

.field public final e:Ljava/util/concurrent/atomic/AtomicLong;


# direct methods
.method public constructor <init>(Lj$/util/Spliterator;JJ)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/util/stream/b8;->a:Lj$/util/Spliterator;

    const-wide/16 v0, 0x0

    cmp-long p1, p4, v0

    if-gez p1, :cond_d

    const/4 v2, 0x1

    goto :goto_e

    :cond_d
    const/4 v2, 0x0

    :goto_e
    iput-boolean v2, p0, Lj$/util/stream/b8;->b:Z

    if-ltz p1, :cond_13

    move-wide v0, p4

    :cond_13
    iput-wide v0, p0, Lj$/util/stream/b8;->d:J

    const/16 v0, 0x80

    iput v0, p0, Lj$/util/stream/b8;->c:I

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    if-ltz p1, :cond_1e

    add-long/2addr p2, p4

    :cond_1e
    invoke-direct {v0, p2, p3}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v0, p0, Lj$/util/stream/b8;->e:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method public constructor <init>(Lj$/util/Spliterator;Lj$/util/stream/b8;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/util/stream/b8;->a:Lj$/util/Spliterator;

    iget-boolean p1, p2, Lj$/util/stream/b8;->b:Z

    iput-boolean p1, p0, Lj$/util/stream/b8;->b:Z

    iget-object p1, p2, Lj$/util/stream/b8;->e:Ljava/util/concurrent/atomic/AtomicLong;

    iput-object p1, p0, Lj$/util/stream/b8;->e:Ljava/util/concurrent/atomic/AtomicLong;

    iget-wide v0, p2, Lj$/util/stream/b8;->d:J

    iput-wide v0, p0, Lj$/util/stream/b8;->d:J

    iget p1, p2, Lj$/util/stream/b8;->c:I

    iput p1, p0, Lj$/util/stream/b8;->c:I

    return-void
.end method


# virtual methods
.method public final a(J)J
    .registers 13

    :cond_0
    iget-object v0, p0, Lj$/util/stream/b8;->e:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    iget-boolean v2, p0, Lj$/util/stream/b8;->b:Z

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-nez v5, :cond_12

    if-eqz v2, :cond_11

    return-wide p1

    :cond_11
    return-wide v3

    :cond_12
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    cmp-long v7, v5, v3

    if-lez v7, :cond_24

    iget-object v7, p0, Lj$/util/stream/b8;->e:Ljava/util/concurrent/atomic/AtomicLong;

    sub-long v8, v0, v5

    invoke-virtual {v7, v0, v1, v8, v9}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    move-result v7

    if-eqz v7, :cond_0

    :cond_24
    if-eqz v2, :cond_2c

    sub-long/2addr p1, v5

    invoke-static {p1, p2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    return-wide p1

    :cond_2c
    iget-wide p1, p0, Lj$/util/stream/b8;->d:J

    cmp-long v2, v0, p1

    if-lez v2, :cond_39

    sub-long/2addr v0, p1

    sub-long/2addr v5, v0

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    return-wide p1

    :cond_39
    return-wide v5
.end method

.method public abstract b(Lj$/util/Spliterator;)Lj$/util/Spliterator;
.end method

.method public final characteristics()I
    .registers 2

    iget-object v0, p0, Lj$/util/stream/b8;->a:Lj$/util/Spliterator;

    invoke-interface {v0}, Lj$/util/Spliterator;->characteristics()I

    move-result v0

    and-int/lit16 v0, v0, -0x4051

    return v0
.end method

.method public final estimateSize()J
    .registers 3

    iget-object v0, p0, Lj$/util/stream/b8;->a:Lj$/util/Spliterator;

    invoke-interface {v0}, Lj$/util/Spliterator;->estimateSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public final f()Lj$/util/stream/a8;
    .registers 6

    iget-object v0, p0, Lj$/util/stream/b8;->e:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_f

    sget-object v0, Lj$/util/stream/a8;->MAYBE_MORE:Lj$/util/stream/a8;

    return-object v0

    :cond_f
    iget-boolean v0, p0, Lj$/util/stream/b8;->b:Z

    if-eqz v0, :cond_16

    sget-object v0, Lj$/util/stream/a8;->UNLIMITED:Lj$/util/stream/a8;

    return-object v0

    :cond_16
    sget-object v0, Lj$/util/stream/a8;->NO_MORE:Lj$/util/stream/a8;

    return-object v0
.end method

.method public final trySplit()Lj$/util/Spliterator;
    .registers 6

    iget-object v0, p0, Lj$/util/stream/b8;->e:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_d

    goto :goto_15

    :cond_d
    iget-object v0, p0, Lj$/util/stream/b8;->a:Lj$/util/Spliterator;

    invoke-interface {v0}, Lj$/util/Spliterator;->trySplit()Lj$/util/Spliterator;

    move-result-object v0

    if-nez v0, :cond_17

    :goto_15
    const/4 v0, 0x0

    return-object v0

    :cond_17
    invoke-virtual {p0, v0}, Lj$/util/stream/b8;->b(Lj$/util/Spliterator;)Lj$/util/Spliterator;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic trySplit()Lj$/util/b1;
    .registers 2

    invoke-virtual {p0}, Lj$/util/stream/b8;->trySplit()Lj$/util/Spliterator;

    move-result-object v0

    check-cast v0, Lj$/util/b1;

    return-object v0
.end method

.method public bridge synthetic trySplit()Lj$/util/e1;
    .registers 2

    invoke-virtual {p0}, Lj$/util/stream/b8;->trySplit()Lj$/util/Spliterator;

    move-result-object v0

    check-cast v0, Lj$/util/e1;

    return-object v0
.end method

.method public bridge synthetic trySplit()Lj$/util/v0;
    .registers 2

    invoke-virtual {p0}, Lj$/util/stream/b8;->trySplit()Lj$/util/Spliterator;

    move-result-object v0

    check-cast v0, Lj$/util/v0;

    return-object v0
.end method

.method public bridge synthetic trySplit()Lj$/util/y0;
    .registers 2

    invoke-virtual {p0}, Lj$/util/stream/b8;->trySplit()Lj$/util/Spliterator;

    move-result-object v0

    check-cast v0, Lj$/util/y0;

    return-object v0
.end method
