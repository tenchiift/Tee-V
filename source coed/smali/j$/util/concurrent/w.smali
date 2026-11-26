###### Class j$.util.concurrent.w (j$.util.concurrent.w)
.class public final Lj$/util/concurrent/w;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/v0;


# instance fields
.field public a:J

.field public final b:J

.field public final c:D

.field public final d:D


# direct methods
.method public constructor <init>(JJDD)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lj$/util/concurrent/w;->a:J

    iput-wide p3, p0, Lj$/util/concurrent/w;->b:J

    iput-wide p5, p0, Lj$/util/concurrent/w;->c:D

    iput-wide p7, p0, Lj$/util/concurrent/w;->d:D

    return-void
.end method


# virtual methods
.method public final a()Lj$/util/concurrent/w;
    .registers 10

    iget-wide v1, p0, Lj$/util/concurrent/w;->a:J

    iget-wide v3, p0, Lj$/util/concurrent/w;->b:J

    add-long/2addr v3, v1

    const/4 v0, 0x1

    ushr-long/2addr v3, v0

    cmp-long v0, v3, v1

    if-gtz v0, :cond_d

    const/4 v0, 0x0

    return-object v0

    :cond_d
    new-instance v0, Lj$/util/concurrent/w;

    iput-wide v3, p0, Lj$/util/concurrent/w;->a:J

    iget-wide v5, p0, Lj$/util/concurrent/w;->c:D

    iget-wide v7, p0, Lj$/util/concurrent/w;->d:D

    invoke-direct/range {v0 .. v8}, Lj$/util/concurrent/w;-><init>(JJDD)V

    return-object v0
.end method

.method public final characteristics()I
    .registers 2

    const/16 v0, 0x4540

    return v0
.end method

.method public final estimateSize()J
    .registers 5

    iget-wide v0, p0, Lj$/util/concurrent/w;->b:J

    iget-wide v2, p0, Lj$/util/concurrent/w;->a:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public final bridge synthetic forEachRemaining(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/util/function/DoubleConsumer;

    invoke-virtual {p0, p1}, Lj$/util/concurrent/w;->forEachRemaining(Ljava/util/function/DoubleConsumer;)V

    return-void
.end method

.method public final synthetic forEachRemaining(Ljava/util/function/Consumer;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/e;->a(Lj$/util/v0;Ljava/util/function/Consumer;)V

    return-void
.end method

.method public final forEachRemaining(Ljava/util/function/DoubleConsumer;)V
    .registers 11

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v0, p0, Lj$/util/concurrent/w;->a:J

    iget-wide v2, p0, Lj$/util/concurrent/w;->b:J

    cmp-long v4, v0, v2

    if-gez v4, :cond_23

    iput-wide v2, p0, Lj$/util/concurrent/w;->a:J

    invoke-static {}, Lj$/util/concurrent/ThreadLocalRandom;->current()Lj$/util/concurrent/ThreadLocalRandom;

    move-result-object v4

    :cond_11
    iget-wide v5, p0, Lj$/util/concurrent/w;->c:D

    iget-wide v7, p0, Lj$/util/concurrent/w;->d:D

    invoke-virtual {v4, v5, v6, v7, v8}, Lj$/util/concurrent/ThreadLocalRandom;->a(DD)D

    move-result-wide v5

    invoke-interface {p1, v5, v6}, Ljava/util/function/DoubleConsumer;->accept(D)V

    const-wide/16 v5, 0x1

    add-long/2addr v0, v5

    cmp-long v5, v0, v2

    if-ltz v5, :cond_11

    :cond_23
    return-void
.end method

.method public final getComparator()Ljava/util/Comparator;
    .registers 2

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public final synthetic getExactSizeIfKnown()J
    .registers 3

    invoke-static {p0}, Lj$/util/e;->d(Lj$/util/Spliterator;)J

    move-result-wide v0

    return-wide v0
.end method

.method public final synthetic hasCharacteristics(I)Z
    .registers 2

    invoke-static {p0, p1}, Lj$/util/e;->e(Lj$/util/Spliterator;I)Z

    move-result p1

    return p1
.end method

.method public final bridge synthetic tryAdvance(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Ljava/util/function/DoubleConsumer;

    invoke-virtual {p0, p1}, Lj$/util/concurrent/w;->tryAdvance(Ljava/util/function/DoubleConsumer;)Z

    move-result p1

    return p1
.end method

.method public final synthetic tryAdvance(Ljava/util/function/Consumer;)Z
    .registers 2

    invoke-static {p0, p1}, Lj$/util/e;->f(Lj$/util/v0;Ljava/util/function/Consumer;)Z

    move-result p1

    return p1
.end method

.method public final tryAdvance(Ljava/util/function/DoubleConsumer;)Z
    .registers 9

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v0, p0, Lj$/util/concurrent/w;->a:J

    iget-wide v2, p0, Lj$/util/concurrent/w;->b:J

    cmp-long v4, v0, v2

    if-gez v4, :cond_21

    invoke-static {}, Lj$/util/concurrent/ThreadLocalRandom;->current()Lj$/util/concurrent/ThreadLocalRandom;

    move-result-object v2

    iget-wide v3, p0, Lj$/util/concurrent/w;->c:D

    iget-wide v5, p0, Lj$/util/concurrent/w;->d:D

    invoke-virtual {v2, v3, v4, v5, v6}, Lj$/util/concurrent/ThreadLocalRandom;->a(DD)D

    move-result-wide v2

    invoke-interface {p1, v2, v3}, Ljava/util/function/DoubleConsumer;->accept(D)V

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lj$/util/concurrent/w;->a:J

    const/4 p1, 0x1

    return p1

    :cond_21
    const/4 p1, 0x0

    return p1
.end method

.method public final bridge synthetic trySplit()Lj$/util/Spliterator;
    .registers 2

    invoke-virtual {p0}, Lj$/util/concurrent/w;->a()Lj$/util/concurrent/w;

    move-result-object v0

    return-object v0
.end method

.method public final bridge synthetic trySplit()Lj$/util/e1;
    .registers 2

    invoke-virtual {p0}, Lj$/util/concurrent/w;->a()Lj$/util/concurrent/w;

    move-result-object v0

    return-object v0
.end method

.method public final bridge synthetic trySplit()Lj$/util/v0;
    .registers 2

    invoke-virtual {p0}, Lj$/util/concurrent/w;->a()Lj$/util/concurrent/w;

    move-result-object v0

    return-object v0
.end method
