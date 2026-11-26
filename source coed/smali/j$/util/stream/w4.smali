###### Class j$.util.stream.w4 (j$.util.stream.w4)
.class public final Lj$/util/stream/w4;
.super Lj$/util/stream/x4;


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 6

    iget-wide v0, p0, Lj$/util/stream/x4;->b:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lj$/util/stream/x4;->b:J

    return-void
.end method

.method public final get()Ljava/lang/Object;
    .registers 3

    iget-wide v0, p0, Lj$/util/stream/x4;->b:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public final j(Lj$/util/stream/r4;)V
    .registers 6

    check-cast p1, Lj$/util/stream/x4;

    iget-wide v0, p0, Lj$/util/stream/x4;->b:J

    iget-wide v2, p1, Lj$/util/stream/x4;->b:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lj$/util/stream/x4;->b:J

    return-void
.end method
