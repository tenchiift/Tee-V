###### Class r5.a (r5.a)
.class public final Lr5/a;
.super Ll5/d;

# interfaces
.implements Lr5/e;


# virtual methods
.method public final a(J)J
    .registers 7

    const-wide/16 v0, 0x0

    iget-wide v2, p0, Ll5/d;->b:J

    sub-long/2addr p1, v2

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    const-wide/32 v0, 0x7a1200

    mul-long p1, p1, v0

    iget v0, p0, Ll5/d;->e:I

    int-to-long v0, v0

    div-long/2addr p1, v0

    return-wide p1
.end method

.method public final h()J
    .registers 3

    const-wide/16 v0, -0x1

    return-wide v0
.end method
