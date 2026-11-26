###### Class j$.util.stream.o2 (j$.util.stream.o2)
.class public final Lj$/util/stream/o2;
.super Lj$/util/stream/r2;

# interfaces
.implements Lj$/util/stream/b2;


# virtual methods
.method public final synthetic forEach(Ljava/util/function/Consumer;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/stream/w3;->P(Lj$/util/stream/b2;Ljava/util/function/Consumer;)V

    return-void
.end method

.method public final synthetic i(JJLjava/util/function/IntFunction;)Lj$/util/stream/h2;
    .registers 6

    invoke-static {p0, p1, p2, p3, p4}, Lj$/util/stream/w3;->S(Lj$/util/stream/b2;JJ)Lj$/util/stream/b2;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic k([Ljava/lang/Object;I)V
    .registers 3

    check-cast p1, [Ljava/lang/Double;

    invoke-static {p0, p1, p2}, Lj$/util/stream/w3;->M(Lj$/util/stream/b2;[Ljava/lang/Double;I)V

    return-void
.end method

.method public final newArray(I)Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [D

    return-object p1
.end method

.method public final spliterator()Lj$/util/Spliterator;
    .registers 2

    new-instance v0, Lj$/util/stream/f3;

    invoke-direct {v0, p0}, Lj$/util/stream/k3;-><init>(Lj$/util/stream/h2;)V

    return-object v0
.end method

.method public final spliterator()Lj$/util/e1;
    .registers 2

    new-instance v0, Lj$/util/stream/f3;

    invoke-direct {v0, p0}, Lj$/util/stream/k3;-><init>(Lj$/util/stream/h2;)V

    return-object v0
.end method
