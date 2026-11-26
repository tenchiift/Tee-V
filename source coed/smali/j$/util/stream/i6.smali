###### Class j$.util.stream.i6 (j$.util.stream.i6)
.class public final Lj$/util/stream/i6;
.super Lj$/util/stream/a6;


# instance fields
.field public d:Ljava/util/ArrayList;


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lj$/util/stream/i6;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final c(J)V
    .registers 6

    const-wide/32 v0, 0x7ffffff7

    cmp-long v2, p1, v0

    if-gez v2, :cond_1a

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    new-instance v0, Ljava/util/ArrayList;

    if-ltz v2, :cond_14

    long-to-int p2, p1

    invoke-direct {v0, p2}, Ljava/util/ArrayList;-><init>(I)V

    goto :goto_17

    :cond_14
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_17
    iput-object v0, p0, Lj$/util/stream/i6;->d:Ljava/util/ArrayList;

    return-void

    :cond_1a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Stream size exceeds max array size"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final end()V
    .registers 7

    iget-object v0, p0, Lj$/util/stream/i6;->d:Ljava/util/ArrayList;

    iget-object v1, p0, Lj$/util/stream/a6;->b:Ljava/util/Comparator;

    invoke-static {v0, v1}, Lj$/util/e;->r(Ljava/util/List;Ljava/util/Comparator;)V

    iget-object v0, p0, Lj$/util/stream/i6;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    int-to-long v0, v0

    iget-object v2, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-interface {v2, v0, v1}, Lj$/util/stream/m5;->c(J)V

    iget-boolean v0, p0, Lj$/util/stream/a6;->c:Z

    if-nez v0, :cond_27

    iget-object v0, p0, Lj$/util/stream/i6;->d:Ljava/util/ArrayList;

    invoke-static {v2}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lj$/util/q;

    const/16 v3, 0x8

    invoke-direct {v1, v3, v2}, Lj$/util/q;-><init>(ILjava/lang/Object;)V

    invoke-static {v0, v1}, Lj$/util/Collection$-EL;->a(Ljava/util/Collection;Ljava/util/function/Consumer;)V

    goto :goto_41

    :cond_27
    iget-object v0, p0, Lj$/util/stream/i6;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x0

    :goto_2e
    if-ge v3, v1, :cond_41

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    invoke-interface {v2}, Lj$/util/stream/m5;->e()Z

    move-result v5

    if-eqz v5, :cond_3d

    goto :goto_41

    :cond_3d
    invoke-interface {v2, v4}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_2e

    :cond_41
    :goto_41
    invoke-interface {v2}, Lj$/util/stream/m5;->end()V

    const/4 v0, 0x0

    iput-object v0, p0, Lj$/util/stream/i6;->d:Ljava/util/ArrayList;

    return-void
.end method
