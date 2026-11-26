###### Class j$.util.stream.l6 (j$.util.stream.l6)
.class public final Lj$/util/stream/l6;
.super Lj$/util/stream/z5;


# instance fields
.field public c:[J

.field public d:I


# virtual methods
.method public final accept(J)V
    .registers 6

    iget-object v0, p0, Lj$/util/stream/l6;->c:[J

    iget v1, p0, Lj$/util/stream/l6;->d:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lj$/util/stream/l6;->d:I

    aput-wide p1, v0, v1

    return-void
.end method

.method public final c(J)V
    .registers 6

    const-wide/32 v0, 0x7ffffff7

    cmp-long v2, p1, v0

    if-gez v2, :cond_d

    long-to-int p2, p1

    new-array p1, p2, [J

    iput-object p1, p0, Lj$/util/stream/l6;->c:[J

    return-void

    :cond_d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Stream size exceeds max array size"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final end()V
    .registers 7

    iget-object v0, p0, Lj$/util/stream/l6;->c:[J

    iget v1, p0, Lj$/util/stream/l6;->d:I

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Ljava/util/Arrays;->sort([JII)V

    iget v0, p0, Lj$/util/stream/l6;->d:I

    int-to-long v0, v0

    iget-object v3, p0, Lj$/util/stream/h5;->a:Lj$/util/stream/m5;

    invoke-interface {v3, v0, v1}, Lj$/util/stream/m5;->c(J)V

    iget-boolean v0, p0, Lj$/util/stream/z5;->b:Z

    if-nez v0, :cond_22

    :goto_14
    iget v0, p0, Lj$/util/stream/l6;->d:I

    if-ge v2, v0, :cond_36

    iget-object v0, p0, Lj$/util/stream/l6;->c:[J

    aget-wide v4, v0, v2

    invoke-interface {v3, v4, v5}, Lj$/util/stream/m5;->accept(J)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :cond_22
    :goto_22
    iget v0, p0, Lj$/util/stream/l6;->d:I

    if-ge v2, v0, :cond_36

    invoke-interface {v3}, Lj$/util/stream/m5;->e()Z

    move-result v0

    if-nez v0, :cond_36

    iget-object v0, p0, Lj$/util/stream/l6;->c:[J

    aget-wide v4, v0, v2

    invoke-interface {v3, v4, v5}, Lj$/util/stream/m5;->accept(J)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_22

    :cond_36
    invoke-interface {v3}, Lj$/util/stream/m5;->end()V

    const/4 v0, 0x0

    iput-object v0, p0, Lj$/util/stream/l6;->c:[J

    return-void
.end method
