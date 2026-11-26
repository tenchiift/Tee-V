###### Class j$.util.stream.y2 (j$.util.stream.y2)
.class public final Lj$/util/stream/y2;
.super Lj$/util/stream/a3;

# interfaces
.implements Lj$/util/stream/f2;


# virtual methods
.method public final a(I)Lj$/util/stream/g2;
    .registers 2

    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public final bridge synthetic a(I)Lj$/util/stream/h2;
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/y2;->a(I)Lj$/util/stream/g2;

    const/4 p1, 0x0

    throw p1
.end method

.method public final bridge synthetic b()Ljava/lang/Object;
    .registers 2

    sget-object v0, Lj$/util/stream/w3;->f:[J

    return-object v0
.end method

.method public final synthetic forEach(Ljava/util/function/Consumer;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/stream/w3;->R(Lj$/util/stream/f2;Ljava/util/function/Consumer;)V

    return-void
.end method

.method public final synthetic i(JJLjava/util/function/IntFunction;)Lj$/util/stream/h2;
    .registers 6

    invoke-static {p0, p1, p2, p3, p4}, Lj$/util/stream/w3;->U(Lj$/util/stream/f2;JJ)Lj$/util/stream/f2;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic k([Ljava/lang/Object;I)V
    .registers 3

    check-cast p1, [Ljava/lang/Long;

    invoke-static {p0, p1, p2}, Lj$/util/stream/w3;->O(Lj$/util/stream/f2;[Ljava/lang/Long;I)V

    return-void
.end method

.method public final bridge synthetic spliterator()Lj$/util/Spliterator;
    .registers 2

    sget-object v0, Lj$/util/t1;->c:Lj$/util/o1;

    return-object v0
.end method

.method public final bridge synthetic spliterator()Lj$/util/e1;
    .registers 2

    sget-object v0, Lj$/util/t1;->c:Lj$/util/o1;

    return-object v0
.end method
