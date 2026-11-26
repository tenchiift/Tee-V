###### Class j$.util.concurrent.x (j$.util.concurrent.x)
.class public final Lj$/util/concurrent/x;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/y0;


# instance fields
.field public a:J

.field public final b:J

.field public final c:I

.field public final d:I


# direct methods
.method public constructor <init>(JJII)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lj$/util/concurrent/x;->a:J

    iput-wide p3, p0, Lj$/util/concurrent/x;->b:J

    iput p5, p0, Lj$/util/concurrent/x;->c:I

    iput p6, p0, Lj$/util/concurrent/x;->d:I

    return-void
.end method


# virtual methods
.method public final a()Lj$/util/concurrent/x;
    .registers 8

    iget-wide v1, p0, Lj$/util/concurrent/x;->a:J

    iget-wide v3, p0, Lj$/util/concurrent/x;->b:J

    add-long/2addr v3, v1

    const/4 v0, 0x1

    ushr-long/2addr v3, v0

    cmp-long v0, v3, v1

    if-gtz v0, :cond_d

    const/4 v0, 0x0

    return-object v0

    :cond_d
    new-instance v0, Lj$/util/concurrent/x;

    iput-wide v3, p0, Lj$/util/concurrent/x;->a:J

    iget v5, p0, Lj$/util/concurrent/x;->c:I

    iget v6, p0, Lj$/util/concurrent/x;->d:I

    invoke-direct/range {v0 .. v6}, Lj$/util/concurrent/x;-><init>(JJII)V

    return-object v0
.end method

.method public final characteristics()I
    .registers 2

    const/16 v0, 0x4540

    return v0
.end method

.method public final estimateSize()J
    .registers 5

    iget-wide v0, p0, Lj$/util/concurrent/x;->b:J

    iget-wide v2, p0, Lj$/util/concurrent/x;->a:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public final bridge synthetic forEachRemaining(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/util/function/IntConsumer;

    invoke-virtual {p0, p1}, Lj$/util/concurrent/x;->forEachRemaining(Ljava/util/function/IntConsumer;)V

    return-void
.end method

.method public final synthetic forEachRemaining(Ljava/util/function/Consumer;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/e;->b(Lj$/util/y0;Ljava/util/function/Consumer;)V

    return-void
.end method

.method public final forEachRemaining(Ljava/util/function/IntConsumer;)V
    .registers 9

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v0, p0, Lj$/util/concurrent/x;->a:J

    iget-wide v2, p0, Lj$/util/concurrent/x;->b:J

    cmp-long v4, v0, v2

    if-gez v4, :cond_23

    iput-wide v2, p0, Lj$/util/concurrent/x;->a:J

    invoke-static {}, Lj$/util/concurrent/ThreadLocalRandom;->current()Lj$/util/concurrent/ThreadLocalRandom;

    move-result-object v4

    :cond_11
    iget v5, p0, Lj$/util/concurrent/x;->c:I

    iget v6, p0, Lj$/util/concurrent/x;->d:I

    invoke-virtual {v4, v5, v6}, Lj$/util/concurrent/ThreadLocalRandom;->b(II)I

    move-result v5

    invoke-interface {p1, v5}, Ljava/util/function/IntConsumer;->accept(I)V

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

    check-cast p1, Ljava/util/function/IntConsumer;

    invoke-virtual {p0, p1}, Lj$/util/concurrent/x;->tryAdvance(Ljava/util/function/IntConsumer;)Z

    move-result p1

    return p1
.end method

.method public final synthetic tryAdvance(Ljava/util/function/Consumer;)Z
    .registers 2

    invoke-static {p0, p1}, Lj$/util/e;->g(Lj$/util/y0;Ljava/util/function/Consumer;)Z

    move-result p1

    return p1
.end method

.method public final tryAdvance(Ljava/util/function/IntConsumer;)Z
    .registers 7

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v0, p0, Lj$/util/concurrent/x;->a:J

    iget-wide v2, p0, Lj$/util/concurrent/x;->b:J

    cmp-long v4, v0, v2

    if-gez v4, :cond_21

    invoke-static {}, Lj$/util/concurrent/ThreadLocalRandom;->current()Lj$/util/concurrent/ThreadLocalRandom;

    move-result-object v2

    iget v3, p0, Lj$/util/concurrent/x;->c:I

    iget v4, p0, Lj$/util/concurrent/x;->d:I

    invoke-virtual {v2, v3, v4}, Lj$/util/concurrent/ThreadLocalRandom;->b(II)I

    move-result v2

    invoke-interface {p1, v2}, Ljava/util/function/IntConsumer;->accept(I)V

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lj$/util/concurrent/x;->a:J

    const/4 p1, 0x1

    return p1

    :cond_21
    const/4 p1, 0x0

    return p1
.end method

.method public final bridge synthetic trySplit()Lj$/util/Spliterator;
    .registers 2

    invoke-virtual {p0}, Lj$/util/concurrent/x;->a()Lj$/util/concurrent/x;

    move-result-object v0

    return-object v0
.end method

.method public final bridge synthetic trySplit()Lj$/util/e1;
    .registers 2

    invoke-virtual {p0}, Lj$/util/concurrent/x;->a()Lj$/util/concurrent/x;

    move-result-object v0

    return-object v0
.end method

.method public final bridge synthetic trySplit()Lj$/util/y0;
    .registers 2

    invoke-virtual {p0}, Lj$/util/concurrent/x;->a()Lj$/util/concurrent/x;

    move-result-object v0

    return-object v0
.end method
