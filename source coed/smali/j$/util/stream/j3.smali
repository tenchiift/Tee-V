###### Class j$.util.stream.j3 (j$.util.stream.j3)
.class public final Lj$/util/stream/j3;
.super Lj$/util/stream/k3;


# virtual methods
.method public final forEachRemaining(Ljava/util/function/Consumer;)V
    .registers 4

    iget-object v0, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    if-nez v0, :cond_5

    goto :goto_2a

    :cond_5
    iget-object v0, p0, Lj$/util/stream/k3;->d:Lj$/util/Spliterator;

    if-nez v0, :cond_23

    iget-object v0, p0, Lj$/util/stream/k3;->c:Lj$/util/Spliterator;

    if-nez v0, :cond_1f

    invoke-virtual {p0}, Lj$/util/stream/k3;->b()Ljava/util/Deque;

    move-result-object v0

    :goto_11
    invoke-static {v0}, Lj$/util/stream/k3;->a(Ljava/util/Deque;)Lj$/util/stream/h2;

    move-result-object v1

    if-eqz v1, :cond_1b

    invoke-interface {v1, p1}, Lj$/util/stream/h2;->forEach(Ljava/util/function/Consumer;)V

    goto :goto_11

    :cond_1b
    const/4 p1, 0x0

    iput-object p1, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    return-void

    :cond_1f
    invoke-interface {v0, p1}, Lj$/util/Spliterator;->forEachRemaining(Ljava/util/function/Consumer;)V

    return-void

    :cond_23
    :goto_23
    invoke-virtual {p0, p1}, Lj$/util/stream/j3;->tryAdvance(Ljava/util/function/Consumer;)Z

    move-result v0

    if-eqz v0, :cond_2a

    goto :goto_23

    :cond_2a
    :goto_2a
    return-void
.end method

.method public final tryAdvance(Ljava/util/function/Consumer;)Z
    .registers 4

    invoke-virtual {p0}, Lj$/util/stream/k3;->c()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    iget-object v0, p0, Lj$/util/stream/k3;->d:Lj$/util/Spliterator;

    invoke-interface {v0, p1}, Lj$/util/Spliterator;->tryAdvance(Ljava/util/function/Consumer;)Z

    move-result v0

    if-nez v0, :cond_2a

    iget-object v1, p0, Lj$/util/stream/k3;->c:Lj$/util/Spliterator;

    if-nez v1, :cond_27

    iget-object v1, p0, Lj$/util/stream/k3;->e:Ljava/util/Deque;

    invoke-static {v1}, Lj$/util/stream/k3;->a(Ljava/util/Deque;)Lj$/util/stream/h2;

    move-result-object v1

    if-eqz v1, :cond_27

    invoke-interface {v1}, Lj$/util/stream/h2;->spliterator()Lj$/util/Spliterator;

    move-result-object v0

    iput-object v0, p0, Lj$/util/stream/k3;->d:Lj$/util/Spliterator;

    invoke-interface {v0, p1}, Lj$/util/Spliterator;->tryAdvance(Ljava/util/function/Consumer;)Z

    move-result p1

    return p1

    :cond_27
    const/4 p1, 0x0

    iput-object p1, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    :cond_2a
    return v0
.end method
