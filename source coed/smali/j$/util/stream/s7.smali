###### Class j$.util.stream.s7 (j$.util.stream.s7)
.class public abstract Lj$/util/stream/s7;
.super Lj$/util/stream/u7;

# interfaces
.implements Lj$/util/e1;


# direct methods
.method public constructor <init>(Lj$/util/e1;JJ)V
    .registers 18

    invoke-interface {p1}, Lj$/util/Spliterator;->estimateSize()J

    move-result-wide v0

    move-wide/from16 v6, p4

    invoke-static {v0, v1, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    const-wide/16 v8, 0x0

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    invoke-direct/range {v2 .. v11}, Lj$/util/stream/u7;-><init>(Lj$/util/Spliterator;JJJJ)V

    return-void
.end method


# virtual methods
.method public abstract b()Ljava/lang/Object;
.end method

.method public final forEachRemaining(Ljava/lang/Object;)V
    .registers 9

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide v0, p0, Lj$/util/stream/u7;->e:J

    iget-wide v2, p0, Lj$/util/stream/u7;->a:J

    cmp-long v4, v2, v0

    if-ltz v4, :cond_c

    goto :goto_60

    :cond_c
    iget-wide v4, p0, Lj$/util/stream/u7;->d:J

    cmp-long v6, v4, v0

    if-ltz v6, :cond_13

    goto :goto_60

    :cond_13
    cmp-long v0, v4, v2

    if-ltz v0, :cond_32

    iget-object v0, p0, Lj$/util/stream/u7;->c:Lj$/util/Spliterator;

    check-cast v0, Lj$/util/e1;

    invoke-interface {v0}, Lj$/util/Spliterator;->estimateSize()J

    move-result-wide v0

    add-long/2addr v0, v4

    iget-wide v4, p0, Lj$/util/stream/u7;->b:J

    cmp-long v6, v0, v4

    if-gtz v6, :cond_32

    iget-object v0, p0, Lj$/util/stream/u7;->c:Lj$/util/Spliterator;

    check-cast v0, Lj$/util/e1;

    invoke-interface {v0, p1}, Lj$/util/e1;->forEachRemaining(Ljava/lang/Object;)V

    iget-wide v0, p0, Lj$/util/stream/u7;->e:J

    iput-wide v0, p0, Lj$/util/stream/u7;->d:J

    return-void

    :cond_32
    :goto_32
    iget-wide v0, p0, Lj$/util/stream/u7;->d:J

    const-wide/16 v4, 0x1

    cmp-long v6, v2, v0

    if-lez v6, :cond_4b

    iget-object v0, p0, Lj$/util/stream/u7;->c:Lj$/util/Spliterator;

    check-cast v0, Lj$/util/e1;

    invoke-virtual {p0}, Lj$/util/stream/s7;->b()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lj$/util/e1;->tryAdvance(Ljava/lang/Object;)Z

    iget-wide v0, p0, Lj$/util/stream/u7;->d:J

    add-long/2addr v0, v4

    iput-wide v0, p0, Lj$/util/stream/u7;->d:J

    goto :goto_32

    :cond_4b
    :goto_4b
    iget-wide v0, p0, Lj$/util/stream/u7;->d:J

    iget-wide v2, p0, Lj$/util/stream/u7;->e:J

    cmp-long v6, v0, v2

    if-gez v6, :cond_60

    iget-object v0, p0, Lj$/util/stream/u7;->c:Lj$/util/Spliterator;

    check-cast v0, Lj$/util/e1;

    invoke-interface {v0, p1}, Lj$/util/e1;->tryAdvance(Ljava/lang/Object;)Z

    iget-wide v0, p0, Lj$/util/stream/u7;->d:J

    add-long/2addr v0, v4

    iput-wide v0, p0, Lj$/util/stream/u7;->d:J

    goto :goto_4b

    :cond_60
    :goto_60
    return-void
.end method

.method public bridge synthetic forEachRemaining(Ljava/util/function/DoubleConsumer;)V
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/s7;->forEachRemaining(Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic forEachRemaining(Ljava/util/function/IntConsumer;)V
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/s7;->forEachRemaining(Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic forEachRemaining(Ljava/util/function/LongConsumer;)V
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/s7;->forEachRemaining(Ljava/lang/Object;)V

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

.method public final tryAdvance(Ljava/lang/Object;)Z
    .registers 9

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide v0, p0, Lj$/util/stream/u7;->e:J

    iget-wide v2, p0, Lj$/util/stream/u7;->a:J

    cmp-long v4, v2, v0

    if-ltz v4, :cond_c

    goto :goto_2b

    :cond_c
    :goto_c
    iget-wide v0, p0, Lj$/util/stream/u7;->d:J

    const-wide/16 v4, 0x1

    cmp-long v6, v2, v0

    if-lez v6, :cond_25

    iget-object v0, p0, Lj$/util/stream/u7;->c:Lj$/util/Spliterator;

    check-cast v0, Lj$/util/e1;

    invoke-virtual {p0}, Lj$/util/stream/s7;->b()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lj$/util/e1;->tryAdvance(Ljava/lang/Object;)Z

    iget-wide v0, p0, Lj$/util/stream/u7;->d:J

    add-long/2addr v0, v4

    iput-wide v0, p0, Lj$/util/stream/u7;->d:J

    goto :goto_c

    :cond_25
    iget-wide v2, p0, Lj$/util/stream/u7;->e:J

    cmp-long v6, v0, v2

    if-ltz v6, :cond_2d

    :goto_2b
    const/4 p1, 0x0

    return p1

    :cond_2d
    add-long/2addr v0, v4

    iput-wide v0, p0, Lj$/util/stream/u7;->d:J

    iget-object v0, p0, Lj$/util/stream/u7;->c:Lj$/util/Spliterator;

    check-cast v0, Lj$/util/e1;

    invoke-interface {v0, p1}, Lj$/util/e1;->tryAdvance(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic tryAdvance(Ljava/util/function/DoubleConsumer;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/s7;->tryAdvance(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic tryAdvance(Ljava/util/function/IntConsumer;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/s7;->tryAdvance(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic tryAdvance(Ljava/util/function/LongConsumer;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/s7;->tryAdvance(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
