###### Class i4.d (i4.d)
.class public final Li4/d;
.super Ljava/lang/Object;

# interfaces
.implements Li4/m;


# virtual methods
.method public final g(JIII[B)V
    .registers 7

    return-void
.end method

.method public final h(Lcom/google/android/exoplayer/MediaFormat;)V
    .registers 2

    return-void
.end method

.method public final i(ILb5/m;)V
    .registers 3

    invoke-virtual {p2, p1}, Lb5/m;->x(I)V

    return-void
.end method

.method public final j(Li4/b;IZ)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget p3, p1, Li4/b;->f:I

    invoke-static {p3, p2}, Ljava/lang/Math;->min(II)I

    move-result p3

    iget v0, p1, Li4/b;->f:I

    sub-int/2addr v0, p3

    iput v0, p1, Li4/b;->f:I

    const/4 v1, 0x0

    iput v1, p1, Li4/b;->e:I

    iget-object v2, p1, Li4/b;->d:[B

    invoke-static {v2, p3, v2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    if-nez p3, :cond_26

    const/16 p3, 0x1000

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    sget-object v1, Li4/b;->g:[B

    const/4 v2, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Li4/b;->d([BIIIZ)I

    move-result p3

    goto :goto_27

    :cond_26
    move-object v0, p1

    :goto_27
    const/4 p1, -0x1

    if-eq p3, p1, :cond_30

    iget-wide p1, v0, Li4/b;->c:J

    int-to-long v1, p3

    add-long/2addr p1, v1

    iput-wide p1, v0, Li4/b;->c:J

    :cond_30
    return p3
.end method
