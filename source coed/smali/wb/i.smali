###### Class wb.i (wb.i)
.class public final Lwb/i;
.super Lwb/j;


# virtual methods
.method public final a()B
    .registers 2

    const/4 v0, 0x6

    return v0
.end method

.method public final b()Z
    .registers 3

    iget-object v0, p0, Lwb/j;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    :cond_8
    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public final c()F
    .registers 3

    iget-object v0, p0, Lwb/j;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_16

    :cond_d
    :try_start_d
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0
    :try_end_15
    .catch Ljava/lang/NumberFormatException; {:try_start_d .. :try_end_15} :catch_16

    return v0

    :catch_16
    :cond_16
    :goto_16
    const/4 v0, 0x0

    return v0
.end method

.method public final d()I
    .registers 3

    iget-object v0, p0, Lwb/j;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_24

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_24

    :cond_d
    :try_start_d
    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-int v0, v0

    return v0

    :cond_1b
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_23
    .catch Ljava/lang/NumberFormatException; {:try_start_d .. :try_end_23} :catch_24

    return v0

    :catch_24
    :cond_24
    :goto_24
    const/4 v0, 0x0

    return v0
.end method

.method public final e()J
    .registers 3

    iget-object v0, p0, Lwb/j;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_24

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_24

    :cond_d
    :try_start_d
    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-long v0, v0

    return-wide v0

    :cond_1b
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_23
    .catch Ljava/lang/NumberFormatException; {:try_start_d .. :try_end_23} :catch_24

    return-wide v0

    :catch_24
    :cond_24
    :goto_24
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lwb/j;->b:Ljava/lang/Object;

    if-eqz v0, :cond_7

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_7
    const-string v0, ""

    return-object v0
.end method
