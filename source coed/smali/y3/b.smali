###### Class y3.b (y3.b)
.class public final Ly3/b;
.super Ly3/d;


# instance fields
.field public final a:J

.field public final b:Ls3/i;

.field public final c:Ls3/f;


# direct methods
.method public constructor <init>(JLs3/i;Ls3/f;)V
    .registers 5

    invoke-direct {p0}, Ly3/d;-><init>()V

    iput-wide p1, p0, Ly3/b;->a:J

    if-eqz p3, :cond_16

    iput-object p3, p0, Ly3/b;->b:Ls3/i;

    if-eqz p4, :cond_e

    iput-object p4, p0, Ly3/b;->c:Ls3/f;

    return-void

    :cond_e
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Null event"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_16
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Null transportContext"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a()Ls3/f;
    .registers 2

    iget-object v0, p0, Ly3/b;->c:Ls3/f;

    return-object v0
.end method

.method public final b()J
    .registers 3

    iget-wide v0, p0, Ly3/b;->a:J

    return-wide v0
.end method

.method public final c()Ls3/i;
    .registers 2

    iget-object v0, p0, Ly3/b;->b:Ls3/i;

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 7

    if-ne p1, p0, :cond_3

    goto :goto_2b

    :cond_3
    instance-of v0, p1, Ly3/d;

    if-eqz v0, :cond_2d

    check-cast p1, Ly3/d;

    iget-wide v0, p0, Ly3/b;->a:J

    invoke-virtual {p1}, Ly3/d;->b()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_2d

    iget-object v0, p0, Ly3/b;->b:Ls3/i;

    invoke-virtual {p1}, Ly3/d;->c()Ls3/i;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Ly3/b;->c:Ls3/f;

    invoke-virtual {p1}, Ly3/d;->a()Ls3/f;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2d

    :goto_2b
    const/4 p1, 0x1

    return p1

    :cond_2d
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 6

    const/16 v0, 0x20

    iget-wide v1, p0, Ly3/b;->a:J

    ushr-long v3, v1, v0

    xor-long/2addr v1, v3

    long-to-int v0, v1

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int v0, v0, v1

    iget-object v2, p0, Ly3/b;->b:Ls3/i;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int v0, v0, v1

    iget-object v1, p0, Ly3/b;->c:Ls3/f;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PersistedEvent{id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Ly3/b;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", transportContext="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ly3/b;->b:Ls3/i;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", event="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ly3/b;->c:Ls3/f;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
