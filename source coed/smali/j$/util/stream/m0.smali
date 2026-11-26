###### Class j$.util.stream.m0 (j$.util.stream.m0)
.class public final Lj$/util/stream/m0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/function/IntFunction;
.implements Ljava/util/function/LongFunction;


# instance fields
.field public a:Ljava/util/function/IntFunction;


# virtual methods
.method public apply(I)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lj$/util/stream/m0;->a:Ljava/util/function/IntFunction;

    invoke-interface {v0, p1}, Ljava/util/function/IntFunction;->apply(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_a

    return-object v0

    :cond_a
    instance-of v1, p1, Lj$/util/stream/IntStream;

    if-eqz v1, :cond_15

    check-cast p1, Lj$/util/stream/IntStream;

    invoke-static {p1}, Lj$/util/stream/IntStream$Wrapper;->convert(Lj$/util/stream/IntStream;)Ljava/util/stream/IntStream;

    move-result-object p1

    return-object p1

    :cond_15
    instance-of v1, p1, Ljava/util/stream/IntStream;

    if-eqz v1, :cond_20

    check-cast p1, Ljava/util/stream/IntStream;

    invoke-static {p1}, Lj$/util/stream/IntStream$VivifiedWrapper;->convert(Ljava/util/stream/IntStream;)Lj$/util/stream/IntStream;

    move-result-object p1

    return-object p1

    :cond_20
    const-string v1, "java.util.stream.IntStream"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p1, v1}, Lj$/util/g;->a(Ljava/lang/Object;Ljava/lang/String;)V

    throw v0
.end method

.method public apply(J)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lj$/util/stream/m0;->a:Ljava/util/function/IntFunction;

    invoke-static {p1, p2, v0}, Lj$/util/stream/w3;->Y(JLjava/util/function/IntFunction;)Lj$/util/stream/z1;

    move-result-object p1

    return-object p1
.end method
