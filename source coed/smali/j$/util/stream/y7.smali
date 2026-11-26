###### Class j$.util.stream.y7 (j$.util.stream.y7)
.class public abstract Lj$/util/stream/y7;
.super Lj$/util/stream/b8;

# interfaces
.implements Lj$/util/e1;


# virtual methods
.method public final forEachRemaining(Ljava/lang/Object;)V
    .registers 12

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    :goto_4
    invoke-virtual {p0}, Lj$/util/stream/b8;->f()Lj$/util/stream/a8;

    move-result-object v1

    sget-object v2, Lj$/util/stream/a8;->NO_MORE:Lj$/util/stream/a8;

    if-eq v1, v2, :cond_44

    sget-object v2, Lj$/util/stream/a8;->MAYBE_MORE:Lj$/util/stream/a8;

    iget-object v3, p0, Lj$/util/stream/b8;->a:Lj$/util/Spliterator;

    if-ne v1, v2, :cond_3f

    iget v1, p0, Lj$/util/stream/b8;->c:I

    if-nez v0, :cond_1b

    invoke-virtual {p0, v1}, Lj$/util/stream/y7;->i(I)Lj$/util/stream/f7;

    move-result-object v0

    goto :goto_1e

    :cond_1b
    const/4 v2, 0x0

    iput v2, v0, Lj$/util/stream/f7;->b:I

    :goto_1e
    const-wide/16 v4, 0x0

    move-wide v6, v4

    :cond_21
    move-object v2, v3

    check-cast v2, Lj$/util/e1;

    invoke-interface {v2, v0}, Lj$/util/e1;->tryAdvance(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32

    const-wide/16 v8, 0x1

    add-long/2addr v6, v8

    int-to-long v8, v1

    cmp-long v2, v6, v8

    if-ltz v2, :cond_21

    :cond_32
    cmp-long v1, v6, v4

    if-nez v1, :cond_37

    goto :goto_44

    :cond_37
    invoke-virtual {p0, v6, v7}, Lj$/util/stream/b8;->a(J)J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lj$/util/stream/f7;->a(Ljava/lang/Object;J)V

    goto :goto_4

    :cond_3f
    check-cast v3, Lj$/util/e1;

    invoke-interface {v3, p1}, Lj$/util/e1;->forEachRemaining(Ljava/lang/Object;)V

    :cond_44
    :goto_44
    return-void
.end method

.method public bridge synthetic forEachRemaining(Ljava/util/function/DoubleConsumer;)V
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/y7;->forEachRemaining(Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic forEachRemaining(Ljava/util/function/IntConsumer;)V
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/y7;->forEachRemaining(Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic forEachRemaining(Ljava/util/function/LongConsumer;)V
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/y7;->forEachRemaining(Ljava/lang/Object;)V

    return-void
.end method

.method public abstract g(Ljava/lang/Object;)V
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

.method public abstract i(I)Lj$/util/stream/f7;
.end method

.method public final tryAdvance(Ljava/lang/Object;)Z
    .registers 7

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    invoke-virtual {p0}, Lj$/util/stream/b8;->f()Lj$/util/stream/a8;

    move-result-object v0

    sget-object v1, Lj$/util/stream/a8;->NO_MORE:Lj$/util/stream/a8;

    if-eq v0, v1, :cond_25

    iget-object v0, p0, Lj$/util/stream/b8;->a:Lj$/util/Spliterator;

    check-cast v0, Lj$/util/e1;

    invoke-interface {v0, p0}, Lj$/util/e1;->tryAdvance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_25

    :cond_16
    const-wide/16 v0, 0x1

    invoke-virtual {p0, v0, v1}, Lj$/util/stream/b8;->a(J)J

    move-result-wide v2

    cmp-long v4, v2, v0

    if-nez v4, :cond_3

    invoke-virtual {p0, p1}, Lj$/util/stream/y7;->g(Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1

    :cond_25
    :goto_25
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic tryAdvance(Ljava/util/function/DoubleConsumer;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/y7;->tryAdvance(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic tryAdvance(Ljava/util/function/IntConsumer;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/y7;->tryAdvance(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic tryAdvance(Ljava/util/function/LongConsumer;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/y7;->tryAdvance(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
