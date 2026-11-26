###### Class j$.util.stream.b0 (j$.util.stream.b0)
.class public abstract Lj$/util/stream/b0;
.super Lj$/util/stream/a;

# interfaces
.implements Lj$/util/stream/e0;


# direct methods
.method public static U0(Lj$/util/Spliterator;)Lj$/util/v0;
    .registers 2

    instance-of v0, p0, Lj$/util/v0;

    if-eqz v0, :cond_7

    check-cast p0, Lj$/util/v0;

    return-object p0

    :cond_7
    sget-boolean p0, Lj$/util/stream/i8;->a:Z

    if-eqz p0, :cond_14

    const-class p0, Lj$/util/stream/a;

    const-string v0, "using DoubleStream.adapt(Spliterator<Double> s)"

    invoke-static {p0, v0}, Lj$/util/stream/i8;->a(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_14
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "DoubleStream.adapt(Spliterator<Double> s)"

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final B()Z
    .registers 2

    sget-object v0, Lj$/util/stream/u1;->NONE:Lj$/util/stream/u1;

    invoke-static {v0}, Lj$/util/stream/w3;->v0(Lj$/util/stream/u1;)Lj$/util/concurrent/t;

    move-result-object v0

    invoke-virtual {p0, v0}, Lj$/util/stream/a;->I0(Lj$/util/stream/g8;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final B0(JLjava/util/function/IntFunction;)Lj$/util/stream/z1;
    .registers 4

    invoke-static {p1, p2}, Lj$/util/stream/w3;->h0(J)Lj$/util/stream/w1;

    move-result-object p1

    return-object p1
.end method

.method public final K0(Lj$/util/stream/a;Lj$/util/Spliterator;ZLjava/util/function/IntFunction;)Lj$/util/stream/h2;
    .registers 5

    invoke-static {p1, p2, p3}, Lj$/util/stream/w3;->b0(Lj$/util/stream/w3;Lj$/util/Spliterator;Z)Lj$/util/stream/b2;

    move-result-object p1

    return-object p1
.end method

.method public final L0(Lj$/util/Spliterator;Lj$/util/stream/m5;)Z
    .registers 6

    invoke-static {p1}, Lj$/util/stream/b0;->U0(Lj$/util/Spliterator;)Lj$/util/v0;

    move-result-object p1

    instance-of v0, p2, Ljava/util/function/DoubleConsumer;

    if-eqz v0, :cond_c

    move-object v0, p2

    check-cast v0, Ljava/util/function/DoubleConsumer;

    goto :goto_19

    :cond_c
    sget-boolean v0, Lj$/util/stream/i8;->a:Z

    if-nez v0, :cond_26

    invoke-static {p2}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/f0;

    const/4 v1, 0x1

    invoke-direct {v0, p2, v1}, Lj$/util/f0;-><init>(Ljava/util/function/Consumer;I)V

    :cond_19
    :goto_19
    invoke-interface {p2}, Lj$/util/stream/m5;->e()Z

    move-result v1

    if-nez v1, :cond_25

    invoke-interface {p1, v0}, Lj$/util/v0;->tryAdvance(Ljava/util/function/DoubleConsumer;)Z

    move-result v2

    if-nez v2, :cond_19

    :cond_25
    return v1

    :cond_26
    const-class p1, Lj$/util/stream/a;

    const-string p2, "using DoubleStream.adapt(Sink<Double> s)"

    invoke-static {p1, p2}, Lj$/util/stream/i8;->a(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public final M0()Lj$/util/stream/a7;
    .registers 2

    sget-object v0, Lj$/util/stream/a7;->DOUBLE_VALUE:Lj$/util/stream/a7;

    return-object v0
.end method

.method public final T0(Lj$/util/stream/a;Ljava/util/function/Supplier;Z)Lj$/util/Spliterator;
    .registers 5

    new-instance v0, Lj$/util/stream/k7;

    invoke-direct {v0, p1, p2, p3}, Lj$/util/stream/b7;-><init>(Lj$/util/stream/a;Ljava/util/function/Supplier;Z)V

    return-object v0
.end method

.method public final a()Lj$/util/stream/e0;
    .registers 4

    sget v0, Lj$/util/stream/a9;->a:I

    const/4 v0, 0x0

    invoke-static {v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/stream/e6;

    sget v1, Lj$/util/stream/a9;->a:I

    const/4 v2, 0x1

    invoke-direct {v0, p0, v1, v2}, Lj$/util/stream/e6;-><init>(Lj$/util/stream/a;II)V

    return-object v0
.end method

.method public final average()Lj$/util/c0;
    .registers 8

    new-instance v0, Lj$/time/format/b;

    const/16 v1, 0x16

    invoke-direct {v0, v1}, Lj$/time/format/b;-><init>(I)V

    new-instance v1, Lj$/time/format/b;

    const/16 v2, 0x17

    invoke-direct {v1, v2}, Lj$/time/format/b;-><init>(I)V

    new-instance v2, Lj$/time/format/b;

    const/16 v3, 0x18

    invoke-direct {v2, v3}, Lj$/time/format/b;-><init>(I)V

    invoke-virtual {p0, v0, v1, v2}, Lj$/util/stream/b0;->collect(Ljava/util/function/Supplier;Ljava/util/function/ObjDoubleConsumer;Ljava/util/function/BiConsumer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [D

    const/4 v1, 0x2

    aget-wide v2, v0, v1

    const-wide/16 v4, 0x0

    cmpl-double v6, v2, v4

    if-lez v6, :cond_47

    sget-object v2, Lj$/util/stream/Collectors;->a:Ljava/util/Set;

    const/4 v2, 0x0

    aget-wide v2, v0, v2

    const/4 v4, 0x1

    aget-wide v5, v0, v4

    add-double/2addr v2, v5

    array-length v5, v0

    sub-int/2addr v5, v4

    aget-wide v4, v0, v5

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-eqz v6, :cond_3e

    invoke-static {v4, v5}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v6

    if-eqz v6, :cond_3e

    move-wide v2, v4

    :cond_3e
    aget-wide v4, v0, v1

    div-double/2addr v2, v4

    new-instance v0, Lj$/util/c0;

    invoke-direct {v0, v2, v3}, Lj$/util/c0;-><init>(D)V

    return-object v0

    :cond_47
    sget-object v0, Lj$/util/c0;->c:Lj$/util/c0;

    return-object v0
.end method

.method public final b()Lj$/util/stream/e0;
    .registers 4

    const/4 v0, 0x0

    invoke-static {v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/stream/t;

    sget v1, Lj$/util/stream/z6;->t:I

    const/4 v2, 0x2

    invoke-direct {v0, p0, v1, v2}, Lj$/util/stream/t;-><init>(Lj$/util/stream/a;II)V

    return-object v0
.end method

.method public final boxed()Lj$/util/stream/Stream;
    .registers 5

    new-instance v0, Lj$/time/format/b;

    const/16 v1, 0x1b

    invoke-direct {v0, v1}, Lj$/time/format/b;-><init>(I)V

    new-instance v1, Lj$/util/stream/s;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v1, p0, v3, v0, v2}, Lj$/util/stream/s;-><init>(Lj$/util/stream/a;ILjava/lang/Object;I)V

    return-object v1
.end method

.method public final c()Lj$/util/stream/e0;
    .registers 4

    sget v0, Lj$/util/stream/a9;->a:I

    const/4 v0, 0x0

    invoke-static {v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/stream/e6;

    sget v1, Lj$/util/stream/a9;->b:I

    const/4 v2, 0x2

    invoke-direct {v0, p0, v1, v2}, Lj$/util/stream/e6;-><init>(Lj$/util/stream/a;II)V

    return-object v0
.end method

.method public final collect(Ljava/util/function/Supplier;Ljava/util/function/ObjDoubleConsumer;Ljava/util/function/BiConsumer;)Ljava/lang/Object;
    .registers 10

    invoke-static {p3}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lj$/util/stream/p;

    const/4 v0, 0x0

    invoke-direct {v2, p3, v0}, Lj$/util/stream/p;-><init>(Ljava/util/function/BiConsumer;I)V

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p2}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/stream/b4;

    sget-object v1, Lj$/util/stream/a7;->DOUBLE_VALUE:Lj$/util/stream/a7;

    const/4 v5, 0x1

    move-object v4, p1

    move-object v3, p2

    invoke-direct/range {v0 .. v5}, Lj$/util/stream/b4;-><init>(Lj$/util/stream/a7;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p0, v0}, Lj$/util/stream/a;->I0(Lj$/util/stream/g8;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final count()J
    .registers 3

    new-instance v0, Lj$/util/stream/d4;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lj$/util/stream/d4;-><init>(I)V

    invoke-virtual {p0, v0}, Lj$/util/stream/a;->I0(Lj$/util/stream/g8;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public final d(Lj$/util/q;)Lj$/util/stream/e0;
    .registers 5

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/stream/x;

    sget v1, Lj$/util/stream/z6;->p:I

    sget v2, Lj$/util/stream/z6;->n:I

    or-int/2addr v1, v2

    sget v2, Lj$/util/stream/z6;->t:I

    or-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, p1, v2}, Lj$/util/stream/x;-><init>(Lj$/util/stream/a;ILjava/lang/Object;I)V

    return-object v0
.end method

.method public final distinct()Lj$/util/stream/e0;
    .registers 4

    invoke-virtual {p0}, Lj$/util/stream/b0;->boxed()Lj$/util/stream/Stream;

    move-result-object v0

    check-cast v0, Lj$/util/stream/e5;

    invoke-virtual {v0}, Lj$/util/stream/e5;->distinct()Lj$/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lj$/time/format/b;

    const/16 v2, 0x1c

    invoke-direct {v1, v2}, Lj$/time/format/b;-><init>(I)V

    invoke-interface {v0, v1}, Lj$/util/stream/Stream;->mapToDouble(Ljava/util/function/ToDoubleFunction;)Lj$/util/stream/e0;

    move-result-object v0

    return-object v0
.end method

.method public final e()Lj$/util/stream/e0;
    .registers 4

    const/4 v0, 0x0

    invoke-static {v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/stream/t;

    sget v1, Lj$/util/stream/z6;->p:I

    sget v2, Lj$/util/stream/z6;->n:I

    or-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lj$/util/stream/t;-><init>(Lj$/util/stream/a;II)V

    return-object v0
.end method

.method public final findAny()Lj$/util/c0;
    .registers 2

    sget-object v0, Lj$/util/stream/g0;->d:Lj$/util/stream/f0;

    invoke-virtual {p0, v0}, Lj$/util/stream/a;->I0(Lj$/util/stream/g8;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj$/util/c0;

    return-object v0
.end method

.method public final findFirst()Lj$/util/c0;
    .registers 2

    sget-object v0, Lj$/util/stream/g0;->c:Lj$/util/stream/f0;

    invoke-virtual {p0, v0}, Lj$/util/stream/a;->I0(Lj$/util/stream/g8;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj$/util/c0;

    return-object v0
.end method

.method public forEach(Ljava/util/function/DoubleConsumer;)V
    .registers 4

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/stream/n0;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lj$/util/stream/n0;-><init>(Ljava/util/function/DoubleConsumer;Z)V

    invoke-virtual {p0, v0}, Lj$/util/stream/a;->I0(Lj$/util/stream/g8;)Ljava/lang/Object;

    return-void
.end method

.method public forEachOrdered(Ljava/util/function/DoubleConsumer;)V
    .registers 4

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/stream/n0;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Lj$/util/stream/n0;-><init>(Ljava/util/function/DoubleConsumer;Z)V

    invoke-virtual {p0, v0}, Lj$/util/stream/a;->I0(Lj$/util/stream/g8;)Ljava/lang/Object;

    return-void
.end method

.method public final iterator()Lj$/util/i0;
    .registers 3

    invoke-virtual {p0}, Lj$/util/stream/b0;->spliterator()Lj$/util/v0;

    move-result-object v0

    invoke-static {v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lj$/util/j1;

    invoke-direct {v1, v0}, Lj$/util/j1;-><init>(Lj$/util/v0;)V

    return-object v1
.end method

.method public bridge synthetic iterator()Ljava/util/Iterator;
    .registers 2

    invoke-virtual {p0}, Lj$/util/stream/b0;->iterator()Lj$/util/i0;

    move-result-object v0

    return-object v0
.end method

.method public final limit(J)Lj$/util/stream/e0;
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_b

    invoke-static {p0, v0, v1, p1, p2}, Lj$/util/stream/w3;->w0(Lj$/util/stream/b0;JJ)Lj$/util/stream/u5;

    move-result-object p1

    return-object p1

    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final mapToObj(Ljava/util/function/DoubleFunction;)Lj$/util/stream/Stream;
    .registers 5

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    sget v0, Lj$/util/stream/z6;->p:I

    sget v1, Lj$/util/stream/z6;->n:I

    or-int/2addr v0, v1

    new-instance v1, Lj$/util/stream/s;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v0, p1, v2}, Lj$/util/stream/s;-><init>(Lj$/util/stream/a;ILjava/lang/Object;I)V

    return-object v1
.end method

.method public final max()Lj$/util/c0;
    .registers 3

    new-instance v0, Lj$/util/stream/q;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lj$/util/stream/q;-><init>(I)V

    invoke-virtual {p0, v0}, Lj$/util/stream/b0;->reduce(Ljava/util/function/DoubleBinaryOperator;)Lj$/util/c0;

    move-result-object v0

    return-object v0
.end method

.method public final min()Lj$/util/c0;
    .registers 3

    new-instance v0, Lj$/time/format/b;

    const/16 v1, 0x15

    invoke-direct {v0, v1}, Lj$/time/format/b;-><init>(I)V

    invoke-virtual {p0, v0}, Lj$/util/stream/b0;->reduce(Ljava/util/function/DoubleBinaryOperator;)Lj$/util/c0;

    move-result-object v0

    return-object v0
.end method

.method public final o()Z
    .registers 2

    sget-object v0, Lj$/util/stream/u1;->ANY:Lj$/util/stream/u1;

    invoke-static {v0}, Lj$/util/stream/w3;->v0(Lj$/util/stream/u1;)Lj$/util/concurrent/t;

    move-result-object v0

    invoke-virtual {p0, v0}, Lj$/util/stream/a;->I0(Lj$/util/stream/g8;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final peek(Ljava/util/function/DoubleConsumer;)Lj$/util/stream/e0;
    .registers 3

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/stream/x;

    invoke-direct {v0, p0, p1}, Lj$/util/stream/x;-><init>(Lj$/util/stream/b0;Ljava/util/function/DoubleConsumer;)V

    return-object v0
.end method

.method public final reduce(DLjava/util/function/DoubleBinaryOperator;)D
    .registers 6

    invoke-static {p3}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/stream/f4;

    sget-object v1, Lj$/util/stream/a7;->DOUBLE_VALUE:Lj$/util/stream/a7;

    invoke-direct {v0, v1, p3, p1, p2}, Lj$/util/stream/f4;-><init>(Lj$/util/stream/a7;Ljava/util/function/DoubleBinaryOperator;D)V

    invoke-virtual {p0, v0}, Lj$/util/stream/a;->I0(Lj$/util/stream/g8;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p1

    return-wide p1
.end method

.method public final reduce(Ljava/util/function/DoubleBinaryOperator;)Lj$/util/c0;
    .registers 5

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/stream/z3;

    sget-object v1, Lj$/util/stream/a7;->DOUBLE_VALUE:Lj$/util/stream/a7;

    const/4 v2, 0x1

    invoke-direct {v0, v1, p1, v2}, Lj$/util/stream/z3;-><init>(Lj$/util/stream/a7;Ljava/lang/Object;I)V

    invoke-virtual {p0, v0}, Lj$/util/stream/a;->I0(Lj$/util/stream/g8;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj$/util/c0;

    return-object p1
.end method

.method public final skip(J)Lj$/util/stream/e0;
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_10

    if-nez v2, :cond_9

    return-object p0

    :cond_9
    const-wide/16 v0, -0x1

    invoke-static {p0, p1, p2, v0, v1}, Lj$/util/stream/w3;->w0(Lj$/util/stream/b0;JJ)Lj$/util/stream/u5;

    move-result-object p1

    return-object p1

    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final sorted()Lj$/util/stream/e0;
    .registers 4

    new-instance v0, Lj$/util/stream/e6;

    sget v1, Lj$/util/stream/z6;->q:I

    sget v2, Lj$/util/stream/z6;->o:I

    or-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lj$/util/stream/e6;-><init>(Lj$/util/stream/a;II)V

    return-object v0
.end method

.method public final spliterator()Lj$/util/v0;
    .registers 2

    invoke-super {p0}, Lj$/util/stream/a;->spliterator()Lj$/util/Spliterator;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/b0;->U0(Lj$/util/Spliterator;)Lj$/util/v0;

    move-result-object v0

    return-object v0
.end method

.method public final sum()D
    .registers 7

    new-instance v0, Lj$/util/stream/q;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lj$/util/stream/q;-><init>(I)V

    new-instance v2, Lj$/util/stream/q;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Lj$/util/stream/q;-><init>(I)V

    new-instance v3, Lj$/time/format/b;

    const/16 v4, 0x14

    invoke-direct {v3, v4}, Lj$/time/format/b;-><init>(I)V

    invoke-virtual {p0, v0, v2, v3}, Lj$/util/stream/b0;->collect(Ljava/util/function/Supplier;Ljava/util/function/ObjDoubleConsumer;Ljava/util/function/BiConsumer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [D

    sget-object v2, Lj$/util/stream/Collectors;->a:Ljava/util/Set;

    const/4 v2, 0x0

    aget-wide v2, v0, v2

    aget-wide v4, v0, v1

    add-double/2addr v2, v4

    array-length v4, v0

    sub-int/2addr v4, v1

    aget-wide v4, v0, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_32

    invoke-static {v4, v5}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-eqz v0, :cond_32

    return-wide v4

    :cond_32
    return-wide v2
.end method

.method public final summaryStatistics()Lj$/util/x;
    .registers 5

    new-instance v0, Lj$/time/format/b;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Lj$/time/format/b;-><init>(I)V

    new-instance v1, Lj$/time/format/b;

    const/16 v2, 0x19

    invoke-direct {v1, v2}, Lj$/time/format/b;-><init>(I)V

    new-instance v2, Lj$/time/format/b;

    const/16 v3, 0x1a

    invoke-direct {v2, v3}, Lj$/time/format/b;-><init>(I)V

    invoke-virtual {p0, v0, v1, v2}, Lj$/util/stream/b0;->collect(Ljava/util/function/Supplier;Ljava/util/function/ObjDoubleConsumer;Ljava/util/function/BiConsumer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj$/util/x;

    return-object v0
.end method

.method public final t()Z
    .registers 2

    sget-object v0, Lj$/util/stream/u1;->ALL:Lj$/util/stream/u1;

    invoke-static {v0}, Lj$/util/stream/w3;->v0(Lj$/util/stream/u1;)Lj$/util/concurrent/t;

    move-result-object v0

    invoke-virtual {p0, v0}, Lj$/util/stream/a;->I0(Lj$/util/stream/g8;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final toArray()[D
    .registers 3

    new-instance v0, Lj$/time/format/b;

    const/16 v1, 0x1d

    invoke-direct {v0, v1}, Lj$/time/format/b;-><init>(I)V

    invoke-virtual {p0, v0}, Lj$/util/stream/a;->J0(Ljava/util/function/IntFunction;)Lj$/util/stream/h2;

    move-result-object v0

    check-cast v0, Lj$/util/stream/b2;

    invoke-static {v0}, Lj$/util/stream/w3;->n0(Lj$/util/stream/b2;)Lj$/util/stream/b2;

    move-result-object v0

    invoke-interface {v0}, Lj$/util/stream/g2;->b()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [D

    return-object v0
.end method

.method public final u()Lj$/util/stream/n1;
    .registers 4

    const/4 v0, 0x0

    invoke-static {v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/stream/v;

    sget v1, Lj$/util/stream/z6;->p:I

    sget v2, Lj$/util/stream/z6;->n:I

    or-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lj$/util/stream/v;-><init>(Lj$/util/stream/a;II)V

    return-object v0
.end method

.method public final z()Lj$/util/stream/IntStream;
    .registers 4

    const/4 v0, 0x0

    invoke-static {v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/stream/u;

    sget v1, Lj$/util/stream/z6;->p:I

    sget v2, Lj$/util/stream/z6;->n:I

    or-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lj$/util/stream/u;-><init>(Lj$/util/stream/a;II)V

    return-object v0
.end method
