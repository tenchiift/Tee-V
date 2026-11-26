###### Class p2.b (p2.b)
.class public final Lp2/b;
.super Ljava/lang/Object;


# instance fields
.field public a:Z

.field public b:Z

.field public c:Z

.field public d:Z


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lp2/b;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lp2/b;

    iget-boolean v1, p0, Lp2/b;->a:Z

    iget-boolean v3, p1, Lp2/b;->a:Z

    if-ne v1, v3, :cond_25

    iget-boolean v1, p0, Lp2/b;->b:Z

    iget-boolean v3, p1, Lp2/b;->b:Z

    if-ne v1, v3, :cond_25

    iget-boolean v1, p0, Lp2/b;->c:Z

    iget-boolean v3, p1, Lp2/b;->c:Z

    if-ne v1, v3, :cond_25

    iget-boolean v1, p0, Lp2/b;->d:Z

    iget-boolean p1, p1, Lp2/b;->d:Z

    if-ne v1, p1, :cond_25

    return v0

    :cond_25
    return v2
.end method

.method public final hashCode()I
    .registers 3

    iget-boolean v0, p0, Lp2/b;->a:Z

    iget-boolean v1, p0, Lp2/b;->b:Z

    if-eqz v1, :cond_8

    add-int/lit8 v0, v0, 0x10

    :cond_8
    iget-boolean v1, p0, Lp2/b;->c:Z

    if-eqz v1, :cond_e

    add-int/lit16 v0, v0, 0x100

    :cond_e
    iget-boolean v1, p0, Lp2/b;->d:Z

    if-eqz v1, :cond_14

    add-int/lit16 v0, v0, 0x1000

    :cond_14
    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 7

    iget-boolean v0, p0, Lp2/b;->a:Z

    iget-boolean v1, p0, Lp2/b;->b:Z

    iget-boolean v2, p0, Lp2/b;->c:Z

    iget-boolean v3, p0, Lp2/b;->d:Z

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "[ Connected="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " Validated="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " Metered="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " NotRoaming="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " ]"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
