###### Class n4.m (n4.m)
.class public final Ln4/m;
.super Ljava/lang/Object;


# instance fields
.field public final a:J

.field public b:J

.field public volatile c:J


# direct methods
.method public constructor <init>(J)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Ln4/m;->a:J

    const-wide/high16 p1, -0x8000000000000000L

    iput-wide p1, p0, Ln4/m;->c:J

    return-void
.end method


# virtual methods
.method public final a(J)J
    .registers 12

    iget-wide v0, p0, Ln4/m;->c:J

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v4, v0, v2

    if-eqz v4, :cond_37

    iget-wide v0, p0, Ln4/m;->c:J

    const-wide v4, 0x100000000L

    add-long/2addr v0, v4

    const-wide v4, 0x200000000L

    div-long/2addr v0, v4

    const-wide/16 v6, 0x1

    sub-long v6, v0, v6

    mul-long v6, v6, v4

    add-long/2addr v6, p1

    mul-long v0, v0, v4

    add-long/2addr v0, p1

    iget-wide p1, p0, Ln4/m;->c:J

    sub-long p1, v6, p1

    invoke-static {p1, p2}, Ljava/lang/Math;->abs(J)J

    move-result-wide p1

    iget-wide v4, p0, Ln4/m;->c:J

    sub-long v4, v0, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    cmp-long v8, p1, v4

    if-gez v8, :cond_36

    move-wide p1, v6

    goto :goto_37

    :cond_36
    move-wide p1, v0

    :cond_37
    :goto_37
    const-wide/32 v0, 0xf4240

    mul-long v0, v0, p1

    const-wide/32 v4, 0x15f90

    div-long/2addr v0, v4

    iget-wide v4, p0, Ln4/m;->a:J

    const-wide v6, 0x7fffffffffffffffL

    cmp-long v8, v4, v6

    if-eqz v8, :cond_56

    iget-wide v4, p0, Ln4/m;->c:J

    cmp-long v6, v4, v2

    if-nez v6, :cond_56

    iget-wide v2, p0, Ln4/m;->a:J

    sub-long/2addr v2, v0

    iput-wide v2, p0, Ln4/m;->b:J

    :cond_56
    iput-wide p1, p0, Ln4/m;->c:J

    iget-wide p1, p0, Ln4/m;->b:J

    add-long/2addr v0, p1

    return-wide v0
.end method
