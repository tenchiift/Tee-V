###### Class j$.util.stream.q1 (j$.util.stream.q1)
.class public final Lj$/util/stream/q1;
.super Lj$/util/stream/t1;

# interfaces
.implements Lj$/util/stream/k5;


# virtual methods
.method public final accept(I)V
    .registers 3

    iget-boolean v0, p0, Lj$/util/stream/t1;->a:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    invoke-interface {v0, p1}, Ljava/util/function/IntPredicate;->test(I)Z

    throw v0
.end method

.method public final bridge synthetic accept(Ljava/lang/Object;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/stream/w3;->G(Lj$/util/stream/k5;Ljava/lang/Object;)V

    return-void
.end method

.method public final synthetic andThen(Ljava/util/function/IntConsumer;)Ljava/util/function/IntConsumer;
    .registers 2

    invoke-static {p0, p1}, Lj$/util/function/IntConsumer$-CC;->$default$andThen(Ljava/util/function/IntConsumer;Ljava/util/function/IntConsumer;)Ljava/util/function/IntConsumer;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic d(Ljava/lang/Integer;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/stream/w3;->F(Lj$/util/stream/k5;Ljava/lang/Integer;)V

    return-void
.end method
