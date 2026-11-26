###### Class j$.util.stream.z7 (j$.util.stream.z7)
.class public final Lj$/util/stream/z7;
.super Lj$/util/stream/b8;

# interfaces
.implements Lj$/util/Spliterator;
.implements Ljava/util/function/Consumer;


# instance fields
.field public f:Ljava/lang/Object;


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lj$/util/stream/z7;->f:Ljava/lang/Object;

    return-void
.end method

.method public final synthetic andThen(Ljava/util/function/Consumer;)Ljava/util/function/Consumer;
    .registers 2

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->c(Ljava/util/function/Consumer;Ljava/util/function/Consumer;)Lj$/util/concurrent/t;

    move-result-object p1

    return-object p1
.end method

.method public final b(Lj$/util/Spliterator;)Lj$/util/Spliterator;
    .registers 3

    new-instance v0, Lj$/util/stream/z7;

    invoke-direct {v0, p1, p0}, Lj$/util/stream/b8;-><init>(Lj$/util/Spliterator;Lj$/util/stream/b8;)V

    return-object v0
.end method

.method public final forEachRemaining(Ljava/util/function/Consumer;)V
    .registers 13

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    :cond_4
    invoke-virtual {p0}, Lj$/util/stream/b8;->f()Lj$/util/stream/a8;

    move-result-object v1

    sget-object v2, Lj$/util/stream/a8;->NO_MORE:Lj$/util/stream/a8;

    if-eq v1, v2, :cond_4b

    sget-object v2, Lj$/util/stream/a8;->MAYBE_MORE:Lj$/util/stream/a8;

    iget-object v3, p0, Lj$/util/stream/b8;->a:Lj$/util/Spliterator;

    if-ne v1, v2, :cond_48

    const/4 v1, 0x0

    iget v2, p0, Lj$/util/stream/b8;->c:I

    if-nez v0, :cond_1d

    new-instance v0, Lj$/util/stream/g7;

    invoke-direct {v0, v2}, Lj$/util/stream/g7;-><init>(I)V

    goto :goto_1f

    :cond_1d
    iput v1, v0, Lj$/util/stream/h7;->a:I

    :goto_1f
    const-wide/16 v4, 0x0

    move-wide v6, v4

    :cond_22
    invoke-interface {v3, v0}, Lj$/util/Spliterator;->tryAdvance(Ljava/util/function/Consumer;)Z

    move-result v8

    if-eqz v8, :cond_30

    const-wide/16 v8, 0x1

    add-long/2addr v6, v8

    int-to-long v8, v2

    cmp-long v10, v6, v8

    if-ltz v10, :cond_22

    :cond_30
    cmp-long v2, v6, v4

    if-nez v2, :cond_35

    goto :goto_4b

    :cond_35
    invoke-virtual {p0, v6, v7}, Lj$/util/stream/b8;->a(J)J

    move-result-wide v2

    :goto_39
    int-to-long v4, v1

    cmp-long v6, v4, v2

    if-gez v6, :cond_4

    iget-object v4, v0, Lj$/util/stream/g7;->b:[Ljava/lang/Object;

    aget-object v4, v4, v1

    invoke-interface {p1, v4}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_39

    :cond_48
    invoke-interface {v3, p1}, Lj$/util/Spliterator;->forEachRemaining(Ljava/util/function/Consumer;)V

    :cond_4b
    :goto_4b
    return-void
.end method

.method public final getComparator()Ljava/util/Comparator;
    .registers 2

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public final synthetic getExactSizeIfKnown()J
    .registers 3

    invoke-static {p0}, Lj$/util/e;->d(Lj$/util/Spliterator;)J

    move-result-wide v0

    return-wide v0
.end method

.method public final synthetic hasCharacteristics(I)Z
    .registers 2

    invoke-static {p0, p1}, Lj$/util/e;->e(Lj$/util/Spliterator;I)Z

    move-result p1

    return p1
.end method

.method public final tryAdvance(Ljava/util/function/Consumer;)Z
    .registers 7

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    invoke-virtual {p0}, Lj$/util/stream/b8;->f()Lj$/util/stream/a8;

    move-result-object v0

    sget-object v1, Lj$/util/stream/a8;->NO_MORE:Lj$/util/stream/a8;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_29

    iget-object v0, p0, Lj$/util/stream/b8;->a:Lj$/util/Spliterator;

    invoke-interface {v0, p0}, Lj$/util/Spliterator;->tryAdvance(Ljava/util/function/Consumer;)Z

    move-result v0

    if-nez v0, :cond_15

    return v2

    :cond_15
    const-wide/16 v0, 0x1

    invoke-virtual {p0, v0, v1}, Lj$/util/stream/b8;->a(J)J

    move-result-wide v2

    cmp-long v4, v2, v0

    if-nez v4, :cond_3

    iget-object v0, p0, Lj$/util/stream/z7;->f:Ljava/lang/Object;

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lj$/util/stream/z7;->f:Ljava/lang/Object;

    const/4 p1, 0x1

    return p1

    :cond_29
    return v2
.end method
