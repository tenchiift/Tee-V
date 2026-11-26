###### Class c4.f0 (c4.f0)
.class public final Lc4/f0;
.super Ljava/lang/Object;

# interfaces
.implements Lc4/n;


# instance fields
.field public a:Z

.field public b:J

.field public c:J


# virtual methods
.method public final getPositionUs()J
    .registers 7

    iget-boolean v0, p0, Lc4/f0;->a:Z

    if-eqz v0, :cond_10

    iget-wide v0, p0, Lc4/f0;->c:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    sub-long/2addr v2, v0

    return-wide v2

    :cond_10
    iget-wide v0, p0, Lc4/f0;->b:J

    return-wide v0
.end method
