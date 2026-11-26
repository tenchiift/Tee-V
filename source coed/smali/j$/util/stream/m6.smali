###### Class j$.util.stream.m6 (j$.util.stream.m6)
.class public final Lj$/util/stream/m6;
.super Lj$/util/stream/a6;


# instance fields
.field public d:[Ljava/lang/Object;

.field public e:I


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lj$/util/stream/m6;->d:[Ljava/lang/Object;

    iget v1, p0, Lj$/util/stream/m6;->e:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lj$/util/stream/m6;->e:I

    aput-object p1, v0, v1

    return-void
.end method

.method public final c(J)V
    .registers 6

    const-wide/32 v0, 0x7ffffff7

    cmp-long v2, p1, v0

    if-gez v2, :cond_d

    long-to-int p2, p1

    new-array p1, p2, [Ljava/lang/Object;

    iput-object p1, p0, Lj$/util/stream/m6;->d:[Ljava/lang/Object;

    return-void

    :cond_d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Stream size exceeds max array size"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final end()V
    .registers 5

    iget-object v0, p0, Lj$/util/stream/m6;->d:[Ljava/lang/Object;

    iget v1, p0, Lj$/util/stream/m6;->e:I

    iget-object v2, p0, Lj$/util/stream/a6;->b:Ljava/util/Comparator;

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;IILjava/util/Comparator;)V

    iget v0, p0, Lj$/util/stream/m6;->e:I

    int-to-long v0, v0

    iget-object v2, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-interface {v2, v0, v1}, Lj$/util/stream/m5;->c(J)V

    iget-boolean v0, p0, Lj$/util/stream/a6;->c:Z

    if-nez v0, :cond_24

    :goto_16
    iget v0, p0, Lj$/util/stream/m6;->e:I

    if-ge v3, v0, :cond_38

    iget-object v0, p0, Lj$/util/stream/m6;->d:[Ljava/lang/Object;

    aget-object v0, v0, v3

    invoke-interface {v2, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    :cond_24
    :goto_24
    iget v0, p0, Lj$/util/stream/m6;->e:I

    if-ge v3, v0, :cond_38

    invoke-interface {v2}, Lj$/util/stream/m5;->e()Z

    move-result v0

    if-nez v0, :cond_38

    iget-object v0, p0, Lj$/util/stream/m6;->d:[Ljava/lang/Object;

    aget-object v0, v0, v3

    invoke-interface {v2, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_24

    :cond_38
    invoke-interface {v2}, Lj$/util/stream/m5;->end()V

    const/4 v0, 0x0

    iput-object v0, p0, Lj$/util/stream/m6;->d:[Ljava/lang/Object;

    return-void
.end method
