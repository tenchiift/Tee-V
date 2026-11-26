###### Class ag.a0 (ag.a0)
.class public final Lag/a0;
.super Ljava/lang/Object;


# instance fields
.field public final a:J


# direct methods
.method public synthetic constructor <init>(J)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lag/a0;->a:J

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    instance-of v0, p1, Lag/a0;

    if-nez v0, :cond_5

    goto :goto_f

    :cond_5
    check-cast p1, Lag/a0;

    iget-wide v0, p1, Lag/a0;->a:J

    iget-wide v2, p0, Lag/a0;->a:J

    cmp-long p1, v2, v0

    if-eqz p1, :cond_11

    :goto_f
    const/4 p1, 0x0

    return p1

    :cond_11
    const/4 p1, 0x1

    return p1
.end method

.method public final hashCode()I
    .registers 6

    const/16 v0, 0x20

    iget-wide v1, p0, Lag/a0;->a:J

    ushr-long v3, v1, v0

    xor-long/2addr v1, v3

    long-to-int v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    const-string v0, "Timeout(ms="

    const-string v1, ")"

    iget-wide v2, p0, Lag/a0;->a:J

    invoke-static {v0, v2, v3, v1}, Landroidx/appcompat/app/s;->e(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
