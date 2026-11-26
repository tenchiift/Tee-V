###### Class j$.util.stream.t4 (j$.util.stream.t4)
.class public final Lj$/util/stream/t4;
.super Lj$/util/stream/x4;

# interfaces
.implements Lj$/util/stream/j5;


# virtual methods
.method public final accept(D)V
    .registers 5

    iget-wide p1, p0, Lj$/util/stream/x4;->b:J

    const-wide/16 v0, 0x1

    add-long/2addr p1, v0

    iput-wide p1, p0, Lj$/util/stream/x4;->b:J

    return-void
.end method

.method public final bridge synthetic accept(Ljava/lang/Object;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/stream/w3;->E(Lj$/util/stream/j5;Ljava/lang/Object;)V

    return-void
.end method

.method public final synthetic andThen(Ljava/util/function/DoubleConsumer;)Ljava/util/function/DoubleConsumer;
    .registers 2

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->d(Ljava/util/function/DoubleConsumer;Ljava/util/function/DoubleConsumer;)Lj$/util/function/b;

    move-result-object p1

    return-object p1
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

.method public final synthetic n(Ljava/lang/Double;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/stream/w3;->D(Lj$/util/stream/j5;Ljava/lang/Double;)V

    return-void
.end method
