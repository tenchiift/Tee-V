###### Class j$.util.stream.r1 (j$.util.stream.r1)
.class public final Lj$/util/stream/r1;
.super Lj$/util/stream/t1;

# interfaces
.implements Lj$/util/stream/l5;


# virtual methods
.method public final accept(J)V
    .registers 4

    iget-boolean v0, p0, Lj$/util/stream/t1;->a:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    invoke-interface {v0, p1, p2}, Ljava/util/function/LongPredicate;->test(J)Z

    throw v0
.end method

.method public final bridge synthetic accept(Ljava/lang/Object;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/stream/w3;->I(Lj$/util/stream/l5;Ljava/lang/Object;)V

    return-void
.end method

.method public final synthetic andThen(Ljava/util/function/LongConsumer;)Ljava/util/function/LongConsumer;
    .registers 2

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->e(Ljava/util/function/LongConsumer;Ljava/util/function/LongConsumer;)Lj$/util/function/e;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic l(Ljava/lang/Long;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/stream/w3;->H(Lj$/util/stream/l5;Ljava/lang/Long;)V

    return-void
.end method
