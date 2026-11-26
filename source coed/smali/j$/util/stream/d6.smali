###### Class j$.util.stream.d6 (j$.util.stream.d6)
.class public final Lj$/util/stream/d6;
.super Lj$/util/stream/z5;


# instance fields
.field public c:Lj$/util/stream/t6;


# virtual methods
.method public final accept(J)V
    .registers 4

    iget-object v0, p0, Lj$/util/stream/d6;->c:Lj$/util/stream/t6;

    invoke-virtual {v0, p1, p2}, Lj$/util/stream/t6;->accept(J)V

    return-void
.end method

.method public final c(J)V
    .registers 6

    const-wide/32 v0, 0x7ffffff7

    cmp-long v2, p1, v0

    if-gez v2, :cond_1a

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    new-instance v0, Lj$/util/stream/t6;

    if-lez v2, :cond_14

    long-to-int p2, p1

    invoke-direct {v0, p2}, Lj$/util/stream/v6;-><init>(I)V

    goto :goto_17

    :cond_14
    invoke-direct {v0}, Lj$/util/stream/v6;-><init>()V

    :goto_17
    iput-object v0, p0, Lj$/util/stream/d6;->c:Lj$/util/stream/t6;

    return-void

    :cond_1a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Stream size exceeds max array size"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final end()V
    .registers 8

    iget-object v0, p0, Lj$/util/stream/d6;->c:Lj$/util/stream/t6;

    invoke-virtual {v0}, Lj$/util/stream/v6;->b()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    invoke-static {v0}, Ljava/util/Arrays;->sort([J)V

    array-length v1, v0

    int-to-long v1, v1

    iget-object v3, p0, Lj$/util/stream/h5;->a:Lj$/util/stream/m5;

    invoke-interface {v3, v1, v2}, Lj$/util/stream/m5;->c(J)V

    iget-boolean v1, p0, Lj$/util/stream/z5;->b:Z

    const/4 v2, 0x0

    if-nez v1, :cond_22

    array-length v1, v0

    :goto_18
    if-ge v2, v1, :cond_34

    aget-wide v4, v0, v2

    invoke-interface {v3, v4, v5}, Lj$/util/stream/m5;->accept(J)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    :cond_22
    array-length v1, v0

    :goto_23
    if-ge v2, v1, :cond_34

    aget-wide v4, v0, v2

    invoke-interface {v3}, Lj$/util/stream/m5;->e()Z

    move-result v6

    if-eqz v6, :cond_2e

    goto :goto_34

    :cond_2e
    invoke-interface {v3, v4, v5}, Lj$/util/stream/m5;->accept(J)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_23

    :cond_34
    :goto_34
    invoke-interface {v3}, Lj$/util/stream/m5;->end()V

    return-void
.end method
