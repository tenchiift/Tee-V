###### Class j$.util.stream.t3 (j$.util.stream.t3)
.class public final Lj$/util/stream/t3;
.super Lj$/util/stream/w6;

# interfaces
.implements Lj$/util/stream/h2;
.implements Lj$/util/stream/z1;


# virtual methods
.method public final a(I)Lj$/util/stream/h2;
    .registers 2

    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public final synthetic accept(D)V
    .registers 3

    invoke-static {}, Lj$/util/stream/w3;->C()V

    const/4 p1, 0x0

    throw p1
.end method

.method public final synthetic accept(I)V
    .registers 2

    invoke-static {}, Lj$/util/stream/w3;->J()V

    const/4 p1, 0x0

    throw p1
.end method

.method public final synthetic accept(J)V
    .registers 3

    invoke-static {}, Lj$/util/stream/w3;->K()V

    const/4 p1, 0x0

    throw p1
.end method

.method public final build()Lj$/util/stream/h2;
    .registers 1

    return-object p0
.end method

.method public final c(J)V
    .registers 3

    invoke-virtual {p0}, Lj$/util/stream/w6;->clear()V

    invoke-virtual {p0, p1, p2}, Lj$/util/stream/w6;->p(J)V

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

.method public final synthetic i(JJLjava/util/function/IntFunction;)Lj$/util/stream/h2;
    .registers 6

    invoke-static/range {p0 .. p5}, Lj$/util/stream/w3;->V(Lj$/util/stream/h2;JJLjava/util/function/IntFunction;)Lj$/util/stream/h2;

    move-result-object p1

    return-object p1
.end method

.method public final k([Ljava/lang/Object;I)V
    .registers 10

    int-to-long v0, p2

    invoke-virtual {p0}, Lj$/util/stream/c;->count()J

    move-result-wide v2

    add-long/2addr v2, v0

    array-length v4, p1

    int-to-long v4, v4

    cmp-long v6, v2, v4

    if-gtz v6, :cond_3d

    cmp-long v4, v2, v0

    if-ltz v4, :cond_3d

    iget v0, p0, Lj$/util/stream/c;->c:I

    const/4 v1, 0x0

    if-nez v0, :cond_1d

    iget-object v0, p0, Lj$/util/stream/w6;->e:[Ljava/lang/Object;

    iget v2, p0, Lj$/util/stream/c;->b:I

    invoke-static {v0, v1, p1, p2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    :cond_1d
    const/4 v0, 0x0

    :goto_1e
    iget v2, p0, Lj$/util/stream/c;->c:I

    if-ge v0, v2, :cond_33

    iget-object v2, p0, Lj$/util/stream/w6;->f:[[Ljava/lang/Object;

    aget-object v2, v2, v0

    array-length v3, v2

    invoke-static {v2, v1, p1, p2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v2, p0, Lj$/util/stream/w6;->f:[[Ljava/lang/Object;

    aget-object v2, v2, v0

    array-length v2, v2

    add-int/2addr p2, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_1e

    :cond_33
    iget v0, p0, Lj$/util/stream/c;->b:I

    if-lez v0, :cond_3c

    iget-object v2, p0, Lj$/util/stream/w6;->e:[Ljava/lang/Object;

    invoke-static {v2, v1, p1, p2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_3c
    return-void

    :cond_3d
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    const-string p2, "does not fit"

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final m(Ljava/util/function/IntFunction;)[Ljava/lang/Object;
    .registers 7

    invoke-virtual {p0}, Lj$/util/stream/c;->count()J

    move-result-wide v0

    const-wide/32 v2, 0x7ffffff7

    cmp-long v4, v0, v2

    if-gez v4, :cond_17

    long-to-int v1, v0

    invoke-interface {p1, v1}, Ljava/util/function/IntFunction;->apply(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lj$/util/stream/t3;->k([Ljava/lang/Object;I)V

    return-object p1

    :cond_17
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Stream size exceeds max array size"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final synthetic o()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
