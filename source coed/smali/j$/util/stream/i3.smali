###### Class j$.util.stream.i3 (j$.util.stream.i3)
.class public abstract Lj$/util/stream/i3;
.super Lj$/util/stream/k3;

# interfaces
.implements Lj$/util/e1;


# virtual methods
.method public final forEachRemaining(Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    if-nez v0, :cond_5

    goto :goto_2e

    :cond_5
    iget-object v0, p0, Lj$/util/stream/k3;->d:Lj$/util/Spliterator;

    if-nez v0, :cond_27

    iget-object v0, p0, Lj$/util/stream/k3;->c:Lj$/util/Spliterator;

    if-nez v0, :cond_21

    invoke-virtual {p0}, Lj$/util/stream/k3;->b()Ljava/util/Deque;

    move-result-object v0

    :goto_11
    invoke-static {v0}, Lj$/util/stream/k3;->a(Ljava/util/Deque;)Lj$/util/stream/h2;

    move-result-object v1

    check-cast v1, Lj$/util/stream/g2;

    if-eqz v1, :cond_1d

    invoke-interface {v1, p1}, Lj$/util/stream/g2;->g(Ljava/lang/Object;)V

    goto :goto_11

    :cond_1d
    const/4 p1, 0x0

    iput-object p1, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    return-void

    :cond_21
    check-cast v0, Lj$/util/e1;

    invoke-interface {v0, p1}, Lj$/util/e1;->forEachRemaining(Ljava/lang/Object;)V

    return-void

    :cond_27
    :goto_27
    invoke-virtual {p0, p1}, Lj$/util/stream/i3;->tryAdvance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    goto :goto_27

    :cond_2e
    :goto_2e
    return-void
.end method

.method public bridge synthetic forEachRemaining(Ljava/util/function/DoubleConsumer;)V
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/i3;->forEachRemaining(Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic forEachRemaining(Ljava/util/function/IntConsumer;)V
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/i3;->forEachRemaining(Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic forEachRemaining(Ljava/util/function/LongConsumer;)V
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/i3;->forEachRemaining(Ljava/lang/Object;)V

    return-void
.end method

.method public final tryAdvance(Ljava/lang/Object;)Z
    .registers 4

    invoke-virtual {p0}, Lj$/util/stream/k3;->c()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    iget-object v0, p0, Lj$/util/stream/k3;->d:Lj$/util/Spliterator;

    check-cast v0, Lj$/util/e1;

    invoke-interface {v0, p1}, Lj$/util/e1;->tryAdvance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2e

    iget-object v1, p0, Lj$/util/stream/k3;->c:Lj$/util/Spliterator;

    if-nez v1, :cond_2b

    iget-object v1, p0, Lj$/util/stream/k3;->e:Ljava/util/Deque;

    invoke-static {v1}, Lj$/util/stream/k3;->a(Ljava/util/Deque;)Lj$/util/stream/h2;

    move-result-object v1

    check-cast v1, Lj$/util/stream/g2;

    if-eqz v1, :cond_2b

    invoke-interface {v1}, Lj$/util/stream/g2;->spliterator()Lj$/util/e1;

    move-result-object v0

    iput-object v0, p0, Lj$/util/stream/k3;->d:Lj$/util/Spliterator;

    invoke-interface {v0, p1}, Lj$/util/e1;->tryAdvance(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_2b
    const/4 p1, 0x0

    iput-object p1, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    :cond_2e
    return v0
.end method

.method public bridge synthetic tryAdvance(Ljava/util/function/DoubleConsumer;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/i3;->tryAdvance(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic tryAdvance(Ljava/util/function/IntConsumer;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/i3;->tryAdvance(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic tryAdvance(Ljava/util/function/LongConsumer;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/i3;->tryAdvance(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
