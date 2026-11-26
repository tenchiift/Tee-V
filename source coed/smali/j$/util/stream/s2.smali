###### Class j$.util.stream.s2 (j$.util.stream.s2)
.class public final Lj$/util/stream/s2;
.super Lj$/util/stream/j2;


# virtual methods
.method public final forEach(Ljava/util/function/Consumer;)V
    .registers 3

    iget-object v0, p0, Lj$/util/stream/j2;->a:Lj$/util/stream/h2;

    invoke-interface {v0, p1}, Lj$/util/stream/h2;->forEach(Ljava/util/function/Consumer;)V

    iget-object v0, p0, Lj$/util/stream/j2;->b:Lj$/util/stream/h2;

    invoke-interface {v0, p1}, Lj$/util/stream/h2;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public final i(JJLjava/util/function/IntFunction;)Lj$/util/stream/h2;
    .registers 18

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_d

    iget-wide v0, p0, Lj$/util/stream/j2;->c:J

    cmp-long v2, p3, v0

    if-nez v2, :cond_d

    return-object p0

    :cond_d
    iget-object v0, p0, Lj$/util/stream/j2;->a:Lj$/util/stream/h2;

    invoke-interface {v0}, Lj$/util/stream/h2;->count()J

    move-result-wide v4

    cmp-long v0, p1, v4

    if-ltz v0, :cond_24

    sub-long v7, p1, v4

    sub-long v9, p3, v4

    iget-object v6, p0, Lj$/util/stream/j2;->b:Lj$/util/stream/h2;

    move-object/from16 v11, p5

    invoke-interface/range {v6 .. v11}, Lj$/util/stream/h2;->i(JJLjava/util/function/IntFunction;)Lj$/util/stream/h2;

    move-result-object p1

    return-object p1

    :cond_24
    cmp-long v0, p3, v4

    if-gtz v0, :cond_33

    iget-object v0, p0, Lj$/util/stream/j2;->a:Lj$/util/stream/h2;

    move-wide v1, p1

    move-wide v3, p3

    move-object/from16 v5, p5

    invoke-interface/range {v0 .. v5}, Lj$/util/stream/h2;->i(JJLjava/util/function/IntFunction;)Lj$/util/stream/h2;

    move-result-object p1

    return-object p1

    :cond_33
    sget-object v7, Lj$/util/stream/a7;->REFERENCE:Lj$/util/stream/a7;

    iget-object v1, p0, Lj$/util/stream/j2;->a:Lj$/util/stream/h2;

    move-wide v2, p1

    move-object/from16 v6, p5

    invoke-interface/range {v1 .. v6}, Lj$/util/stream/h2;->i(JJLjava/util/function/IntFunction;)Lj$/util/stream/h2;

    move-result-object p1

    const-wide/16 v1, 0x0

    sub-long v4, p3, v4

    iget-object v0, p0, Lj$/util/stream/j2;->b:Lj$/util/stream/h2;

    move-wide v3, v4

    move-object/from16 v5, p5

    invoke-interface/range {v0 .. v5}, Lj$/util/stream/h2;->i(JJLjava/util/function/IntFunction;)Lj$/util/stream/h2;

    move-result-object p2

    invoke-static {v7, p1, p2}, Lj$/util/stream/w3;->e0(Lj$/util/stream/a7;Lj$/util/stream/h2;Lj$/util/stream/h2;)Lj$/util/stream/j2;

    move-result-object p1

    return-object p1
.end method

.method public final k([Ljava/lang/Object;I)V
    .registers 5

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lj$/util/stream/j2;->a:Lj$/util/stream/h2;

    invoke-interface {v0, p1, p2}, Lj$/util/stream/h2;->k([Ljava/lang/Object;I)V

    invoke-interface {v0}, Lj$/util/stream/h2;->count()J

    move-result-wide v0

    long-to-int v1, v0

    add-int/2addr p2, v1

    iget-object v0, p0, Lj$/util/stream/j2;->b:Lj$/util/stream/h2;

    invoke-interface {v0, p1, p2}, Lj$/util/stream/h2;->k([Ljava/lang/Object;I)V

    return-void
.end method

.method public final m(Ljava/util/function/IntFunction;)[Ljava/lang/Object;
    .registers 7

    const-wide/32 v0, 0x7ffffff7

    iget-wide v2, p0, Lj$/util/stream/j2;->c:J

    cmp-long v4, v2, v0

    if-gez v4, :cond_15

    long-to-int v0, v2

    invoke-interface {p1, v0}, Ljava/util/function/IntFunction;->apply(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lj$/util/stream/s2;->k([Ljava/lang/Object;I)V

    return-object p1

    :cond_15
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Stream size exceeds max array size"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final spliterator()Lj$/util/Spliterator;
    .registers 2

    new-instance v0, Lj$/util/stream/j3;

    invoke-direct {v0, p0}, Lj$/util/stream/k3;-><init>(Lj$/util/stream/h2;)V

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 8

    const-wide/16 v0, 0x20

    const/4 v2, 0x1

    const/4 v3, 0x0

    iget-wide v4, p0, Lj$/util/stream/j2;->c:J

    cmp-long v6, v4, v0

    if-gez v6, :cond_1c

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Lj$/util/stream/j2;->a:Lj$/util/stream/h2;

    aput-object v1, v0, v3

    iget-object v1, p0, Lj$/util/stream/j2;->b:Lj$/util/stream/h2;

    aput-object v1, v0, v2

    const-string v1, "ConcNode[%s.%s]"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1c
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    aput-object v0, v1, v3

    const-string v0, "ConcNode[size=%d]"

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
