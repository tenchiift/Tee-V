###### Class wd.e (wd.e)
.class public final Lwd/e;
.super Lvd/n;


# instance fields
.field public final a:J

.field public final b:Z

.field public c:J


# direct methods
.method public constructor <init>(Lvd/i0;JZ)V
    .registers 5

    invoke-direct {p0, p1}, Lvd/n;-><init>(Lvd/i0;)V

    iput-wide p2, p0, Lwd/e;->a:J

    iput-boolean p4, p0, Lwd/e;->b:Z

    return-void
.end method


# virtual methods
.method public final read(Lvd/e;J)J
    .registers 13

    iget-wide v0, p0, Lwd/e;->c:J

    const-wide/16 v2, -0x1

    const-wide/16 v4, 0x0

    iget-wide v6, p0, Lwd/e;->a:J

    cmp-long v8, v0, v6

    if-lez v8, :cond_e

    move-wide p2, v4

    goto :goto_1d

    :cond_e
    iget-boolean v8, p0, Lwd/e;->b:Z

    if-eqz v8, :cond_1d

    sub-long v0, v6, v0

    cmp-long v8, v0, v4

    if-nez v8, :cond_19

    return-wide v2

    :cond_19
    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    :cond_1d
    :goto_1d
    invoke-super {p0, p1, p2, p3}, Lvd/n;->read(Lvd/e;J)J

    move-result-wide p2

    cmp-long v0, p2, v2

    if-eqz v0, :cond_2a

    iget-wide v1, p0, Lwd/e;->c:J

    add-long/2addr v1, p2

    iput-wide v1, p0, Lwd/e;->c:J

    :cond_2a
    iget-wide v1, p0, Lwd/e;->c:J

    cmp-long v3, v1, v6

    if-gez v3, :cond_32

    if-eqz v0, :cond_34

    :cond_32
    if-lez v3, :cond_63

    :cond_34
    cmp-long v0, p2, v4

    if-lez v0, :cond_4c

    if-lez v3, :cond_4c

    iget-wide p2, p1, Lvd/e;->b:J

    sub-long/2addr v1, v6

    sub-long/2addr p2, v1

    new-instance v0, Lvd/e;

    invoke-direct {v0}, Lvd/e;-><init>()V

    invoke-virtual {v0, p1}, Lvd/e;->O(Lvd/i0;)J

    invoke-virtual {p1, v0, p2, p3}, Lvd/e;->write(Lvd/e;J)V

    invoke-virtual {v0}, Lvd/e;->a()V

    :cond_4c
    new-instance p1, Ljava/io/IOException;

    const-string p2, "expected "

    const-string p3, " bytes but got "

    invoke-static {p2, v6, v7, p3}, Lcom/applovin/impl/mediation/ads/d;->d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-wide v0, p0, Lwd/e;->c:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_63
    return-wide p2
.end method
