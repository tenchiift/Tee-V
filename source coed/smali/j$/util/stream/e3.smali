###### Class j$.util.stream.e3 (j$.util.stream.e3)
.class public final Lj$/util/stream/e3;
.super Lj$/util/stream/r6;

# interfaces
.implements Lj$/util/stream/d2;
.implements Lj$/util/stream/x1;


# virtual methods
.method public final a(I)Lj$/util/stream/g2;
    .registers 2

    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public final bridge synthetic a(I)Lj$/util/stream/h2;
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/e3;->a(I)Lj$/util/stream/g2;

    const/4 p1, 0x0

    throw p1
.end method

.method public final synthetic accept(D)V
    .registers 3

    invoke-static {}, Lj$/util/stream/w3;->C()V

    const/4 p1, 0x0

    throw p1
.end method

.method public final synthetic accept(J)V
    .registers 3

    invoke-static {}, Lj$/util/stream/w3;->K()V

    const/4 p1, 0x0

    throw p1
.end method

.method public final bridge synthetic accept(Ljava/lang/Object;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/stream/w3;->G(Lj$/util/stream/k5;Ljava/lang/Object;)V

    return-void
.end method

.method public final synthetic andThen(Ljava/util/function/Consumer;)Ljava/util/function/Consumer;
    .registers 2

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->c(Ljava/util/function/Consumer;Ljava/util/function/Consumer;)Lj$/util/concurrent/t;

    move-result-object p1

    return-object p1
.end method

.method public final b()Ljava/lang/Object;
    .registers 2

    invoke-super {p0}, Lj$/util/stream/v6;->b()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0
.end method

.method public final build()Lj$/util/stream/d2;
    .registers 1

    return-object p0
.end method

.method public final build()Lj$/util/stream/h2;
    .registers 1

    return-object p0
.end method

.method public final c(J)V
    .registers 3

    invoke-virtual {p0}, Lj$/util/stream/v6;->clear()V

    invoke-virtual {p0, p1, p2}, Lj$/util/stream/v6;->s(J)V

    return-void
.end method

.method public final synthetic d(Ljava/lang/Integer;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/stream/w3;->F(Lj$/util/stream/k5;Ljava/lang/Integer;)V

    return-void
.end method

.method public final synthetic e()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final end()V
    .registers 1

    return-void
.end method

.method public final f(ILjava/lang/Object;)V
    .registers 3

    check-cast p2, [I

    invoke-super {p0, p1, p2}, Lj$/util/stream/v6;->f(ILjava/lang/Object;)V

    return-void
.end method

.method public final g(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/util/function/IntConsumer;

    invoke-super {p0, p1}, Lj$/util/stream/v6;->g(Ljava/lang/Object;)V

    return-void
.end method

.method public final synthetic i(JJLjava/util/function/IntFunction;)Lj$/util/stream/h2;
    .registers 6

    invoke-static {p0, p1, p2, p3, p4}, Lj$/util/stream/w3;->T(Lj$/util/stream/d2;JJ)Lj$/util/stream/d2;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic k([Ljava/lang/Object;I)V
    .registers 3

    check-cast p1, [Ljava/lang/Integer;

    invoke-static {p0, p1, p2}, Lj$/util/stream/w3;->N(Lj$/util/stream/d2;[Ljava/lang/Integer;I)V

    return-void
.end method

.method public final synthetic m(Ljava/util/function/IntFunction;)[Ljava/lang/Object;
    .registers 2

    invoke-static {p0, p1}, Lj$/util/stream/w3;->L(Lj$/util/stream/g2;Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic o()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final spliterator()Lj$/util/Spliterator;
    .registers 2

    invoke-super {p0}, Lj$/util/stream/r6;->v()Lj$/util/y0;

    move-result-object v0

    return-object v0
.end method

.method public final spliterator()Lj$/util/e1;
    .registers 2

    invoke-super {p0}, Lj$/util/stream/r6;->v()Lj$/util/y0;

    move-result-object v0

    return-object v0
.end method
