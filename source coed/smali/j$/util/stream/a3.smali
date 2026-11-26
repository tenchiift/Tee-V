###### Class j$.util.stream.a3 (j$.util.stream.a3)
.class public abstract Lj$/util/stream/a3;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/stream/h2;


# virtual methods
.method public a(I)Lj$/util/stream/h2;
    .registers 2

    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public final count()J
    .registers 3

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final f(ILjava/lang/Object;)V
    .registers 3

    return-void
.end method

.method public final g(Ljava/lang/Object;)V
    .registers 2

    return-void
.end method

.method public synthetic i(JJLjava/util/function/IntFunction;)Lj$/util/stream/h2;
    .registers 6

    invoke-static/range {p0 .. p5}, Lj$/util/stream/w3;->V(Lj$/util/stream/h2;JJLjava/util/function/IntFunction;)Lj$/util/stream/h2;

    move-result-object p1

    return-object p1
.end method

.method public final m(Ljava/util/function/IntFunction;)[Ljava/lang/Object;
    .registers 3

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/function/IntFunction;->apply(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    return-object p1
.end method

.method public final synthetic o()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
