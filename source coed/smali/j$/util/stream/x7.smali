###### Class j$.util.stream.x7 (j$.util.stream.x7)
.class public final Lj$/util/stream/x7;
.super Lj$/util/stream/y7;

# interfaces
.implements Lj$/util/b1;
.implements Ljava/util/function/LongConsumer;


# instance fields
.field public f:J


# virtual methods
.method public final accept(J)V
    .registers 3

    iput-wide p1, p0, Lj$/util/stream/x7;->f:J

    return-void
.end method

.method public final synthetic andThen(Ljava/util/function/LongConsumer;)Ljava/util/function/LongConsumer;
    .registers 2

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->e(Ljava/util/function/LongConsumer;Ljava/util/function/LongConsumer;)Lj$/util/function/e;

    move-result-object p1

    return-object p1
.end method

.method public final b(Lj$/util/Spliterator;)Lj$/util/Spliterator;
    .registers 3

    check-cast p1, Lj$/util/b1;

    new-instance v0, Lj$/util/stream/x7;

    invoke-direct {v0, p1, p0}, Lj$/util/stream/b8;-><init>(Lj$/util/Spliterator;Lj$/util/stream/b8;)V

    return-object v0
.end method

.method public final synthetic forEachRemaining(Ljava/util/function/Consumer;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/e;->c(Lj$/util/b1;Ljava/util/function/Consumer;)V

    return-void
.end method

.method public final g(Ljava/lang/Object;)V
    .registers 4

    check-cast p1, Ljava/util/function/LongConsumer;

    iget-wide v0, p0, Lj$/util/stream/x7;->f:J

    invoke-interface {p1, v0, v1}, Ljava/util/function/LongConsumer;->accept(J)V

    return-void
.end method

.method public final i(I)Lj$/util/stream/f7;
    .registers 3

    new-instance v0, Lj$/util/stream/e7;

    invoke-direct {v0, p1}, Lj$/util/stream/e7;-><init>(I)V

    return-object v0
.end method

.method public final synthetic tryAdvance(Ljava/util/function/Consumer;)Z
    .registers 2

    invoke-static {p0, p1}, Lj$/util/e;->h(Lj$/util/b1;Ljava/util/function/Consumer;)Z

    move-result p1

    return p1
.end method
