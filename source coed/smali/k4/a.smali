###### Class k4.a (k4.a)
.class public final Lk4/a;
.super Ljava/lang/Object;

# interfaces
.implements Lk4/c$a;


# instance fields
.field public final b:J

.field public final c:I

.field public final d:J


# direct methods
.method public constructor <init>(IJJ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p2, p0, Lk4/a;->b:J

    iput p1, p0, Lk4/a;->c:I

    const-wide/16 p1, -0x1

    cmp-long p3, p4, p1

    if-nez p3, :cond_e

    goto :goto_12

    :cond_e
    invoke-virtual {p0, p4, p5}, Lk4/a;->a(J)J

    move-result-wide p1

    :goto_12
    iput-wide p1, p0, Lk4/a;->d:J

    return-void
.end method


# virtual methods
.method public final a(J)J
    .registers 5

    iget-wide v0, p0, Lk4/a;->b:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    const-wide/32 v0, 0x7a1200

    mul-long p1, p1, v0

    iget v0, p0, Lk4/a;->c:I

    int-to-long v0, v0

    div-long/2addr p1, v0

    return-wide p1
.end method

.method public final c()Z
    .registers 6

    iget-wide v0, p0, Lk4/a;->d:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final d()J
    .registers 3

    iget-wide v0, p0, Lk4/a;->d:J

    return-wide v0
.end method

.method public final h(J)J
    .registers 8

    iget-wide v0, p0, Lk4/a;->d:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_b

    const-wide/16 p1, 0x0

    return-wide p1

    :cond_b
    iget v0, p0, Lk4/a;->c:I

    int-to-long v0, v0

    mul-long p1, p1, v0

    const-wide/32 v0, 0x7a1200

    div-long/2addr p1, v0

    iget-wide v0, p0, Lk4/a;->b:J

    add-long/2addr p1, v0

    return-wide p1
.end method
