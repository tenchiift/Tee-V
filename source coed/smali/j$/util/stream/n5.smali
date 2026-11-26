###### Class j$.util.stream.n5 (j$.util.stream.n5)
.class public final Lj$/util/stream/n5;
.super Lj$/util/stream/i5;


# instance fields
.field public b:J

.field public c:J

.field public final synthetic d:Lj$/util/stream/o5;


# direct methods
.method public constructor <init>(Lj$/util/stream/o5;Lj$/util/stream/m5;)V
    .registers 6

    iput-object p1, p0, Lj$/util/stream/n5;->d:Lj$/util/stream/o5;

    invoke-direct {p0, p2}, Lj$/util/stream/i5;-><init>(Lj$/util/stream/m5;)V

    iget-wide v0, p1, Lj$/util/stream/o5;->s:J

    iput-wide v0, p0, Lj$/util/stream/n5;->b:J

    iget-wide p1, p1, Lj$/util/stream/o5;->t:J

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_12

    goto :goto_17

    :cond_12
    const-wide p1, 0x7fffffffffffffffL

    :goto_17
    iput-wide p1, p0, Lj$/util/stream/n5;->c:J

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 9

    iget-wide v0, p0, Lj$/util/stream/n5;->b:J

    const-wide/16 v2, 0x1

    const-wide/16 v4, 0x0

    cmp-long v6, v0, v4

    if-nez v6, :cond_19

    iget-wide v0, p0, Lj$/util/stream/n5;->c:J

    cmp-long v6, v0, v4

    if-lez v6, :cond_18

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lj$/util/stream/n5;->c:J

    iget-object v0, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_18
    return-void

    :cond_19
    sub-long/2addr v0, v2

    iput-wide v0, p0, Lj$/util/stream/n5;->b:J

    return-void
.end method

.method public final c(J)V
    .registers 10

    iget-object v0, p0, Lj$/util/stream/n5;->d:Lj$/util/stream/o5;

    iget-wide v3, v0, Lj$/util/stream/o5;->s:J

    iget-wide v5, p0, Lj$/util/stream/n5;->c:J

    move-wide v1, p1

    invoke-static/range {v1 .. v6}, Lj$/util/stream/w3;->W(JJJ)J

    move-result-wide p1

    iget-object v0, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-interface {v0, p1, p2}, Lj$/util/stream/m5;->c(J)V

    return-void
.end method

.method public final e()Z
    .registers 6

    iget-wide v0, p0, Lj$/util/stream/n5;->c:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_13

    iget-object v0, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-interface {v0}, Lj$/util/stream/m5;->e()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    return v0

    :cond_13
    :goto_13
    const/4 v0, 0x1

    return v0
.end method
