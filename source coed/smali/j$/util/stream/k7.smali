###### Class j$.util.stream.k7 (j$.util.stream.k7)
.class public final Lj$/util/stream/k7;
.super Lj$/util/stream/b7;

# interfaces
.implements Lj$/util/v0;


# virtual methods
.method public final d()V
    .registers 4

    new-instance v0, Lj$/util/stream/p6;

    invoke-direct {v0}, Lj$/util/stream/v6;-><init>()V

    iput-object v0, p0, Lj$/util/stream/b7;->h:Lj$/util/stream/c;

    invoke-static {v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lj$/util/stream/j7;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Lj$/util/stream/j7;-><init>(Ljava/util/function/DoubleConsumer;I)V

    iget-object v0, p0, Lj$/util/stream/b7;->b:Lj$/util/stream/a;

    invoke-virtual {v0, v1}, Lj$/util/stream/a;->G0(Lj$/util/stream/m5;)Lj$/util/stream/m5;

    move-result-object v0

    iput-object v0, p0, Lj$/util/stream/b7;->e:Lj$/util/stream/m5;

    new-instance v0, Lj$/util/q;

    const/16 v1, 0xa

    invoke-direct {v0, v1, p0}, Lj$/util/q;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lj$/util/stream/b7;->f:Ljava/util/function/BooleanSupplier;

    return-void
.end method

.method public final e(Lj$/util/Spliterator;)Lj$/util/stream/b7;
    .registers 5

    new-instance v0, Lj$/util/stream/k7;

    iget-object v1, p0, Lj$/util/stream/b7;->b:Lj$/util/stream/a;

    iget-boolean v2, p0, Lj$/util/stream/b7;->a:Z

    invoke-direct {v0, v1, p1, v2}, Lj$/util/stream/b7;-><init>(Lj$/util/stream/a;Lj$/util/Spliterator;Z)V

    return-object v0
.end method

.method public final bridge synthetic forEachRemaining(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/util/function/DoubleConsumer;

    invoke-virtual {p0, p1}, Lj$/util/stream/k7;->forEachRemaining(Ljava/util/function/DoubleConsumer;)V

    return-void
.end method

.method public final synthetic forEachRemaining(Ljava/util/function/Consumer;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/e;->a(Lj$/util/v0;Ljava/util/function/Consumer;)V

    return-void
.end method

.method public final forEachRemaining(Ljava/util/function/DoubleConsumer;)V
    .registers 4

    iget-object v0, p0, Lj$/util/stream/b7;->h:Lj$/util/stream/c;

    if-nez v0, :cond_22

    iget-boolean v0, p0, Lj$/util/stream/b7;->i:Z

    if-nez v0, :cond_22

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lj$/util/stream/b7;->c()V

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/stream/j7;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lj$/util/stream/j7;-><init>(Ljava/util/function/DoubleConsumer;I)V

    iget-object p1, p0, Lj$/util/stream/b7;->d:Lj$/util/Spliterator;

    iget-object v1, p0, Lj$/util/stream/b7;->b:Lj$/util/stream/a;

    invoke-virtual {v1, p1, v0}, Lj$/util/stream/a;->F0(Lj$/util/Spliterator;Lj$/util/stream/m5;)Lj$/util/stream/m5;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lj$/util/stream/b7;->i:Z

    return-void

    :cond_22
    invoke-virtual {p0, p1}, Lj$/util/stream/k7;->tryAdvance(Ljava/util/function/DoubleConsumer;)Z

    move-result v0

    if-nez v0, :cond_22

    return-void
.end method

.method public final bridge synthetic tryAdvance(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Ljava/util/function/DoubleConsumer;

    invoke-virtual {p0, p1}, Lj$/util/stream/k7;->tryAdvance(Ljava/util/function/DoubleConsumer;)Z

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
    .registers 10

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lj$/util/stream/b7;->a()Z

    move-result v0

    if-eqz v0, :cond_32

    iget-object v1, p0, Lj$/util/stream/b7;->h:Lj$/util/stream/c;

    check-cast v1, Lj$/util/stream/p6;

    iget-wide v2, p0, Lj$/util/stream/b7;->g:J

    invoke-virtual {v1, v2, v3}, Lj$/util/stream/v6;->r(J)I

    move-result v4

    iget v5, v1, Lj$/util/stream/c;->c:I

    if-nez v5, :cond_21

    if-nez v4, :cond_21

    iget-object v1, v1, Lj$/util/stream/v6;->e:Ljava/lang/Object;

    check-cast v1, [D

    long-to-int v3, v2

    aget-wide v2, v1, v3

    goto :goto_2f

    :cond_21
    iget-object v5, v1, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    check-cast v5, [[D

    aget-object v5, v5, v4

    iget-object v1, v1, Lj$/util/stream/c;->d:[J

    aget-wide v6, v1, v4

    sub-long/2addr v2, v6

    long-to-int v1, v2

    aget-wide v2, v5, v1

    :goto_2f
    invoke-interface {p1, v2, v3}, Ljava/util/function/DoubleConsumer;->accept(D)V

    :cond_32
    return v0
.end method

.method public final trySplit()Lj$/util/Spliterator;
    .registers 2

    invoke-super {p0}, Lj$/util/stream/b7;->trySplit()Lj$/util/Spliterator;

    move-result-object v0

    check-cast v0, Lj$/util/v0;

    return-object v0
.end method

.method public final trySplit()Lj$/util/e1;
    .registers 2

    invoke-super {p0}, Lj$/util/stream/b7;->trySplit()Lj$/util/Spliterator;

    move-result-object v0

    check-cast v0, Lj$/util/v0;

    return-object v0
.end method

.method public final trySplit()Lj$/util/v0;
    .registers 2

    invoke-super {p0}, Lj$/util/stream/b7;->trySplit()Lj$/util/Spliterator;

    move-result-object v0

    check-cast v0, Lj$/util/v0;

    return-object v0
.end method
