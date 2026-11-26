###### Class vg.b0 (vg.b0)
.class public final Lvg/b0;
.super Lvg/x;


# virtual methods
.method public final C(Lng/e;)Ljava/lang/String;
    .registers 4

    const-wide v0, 0x4abf00000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final R()Landroid/net/Uri;
    .registers 9

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move-object v2, v0

    goto :goto_8

    :cond_7
    move-object v2, v1

    :goto_8
    iget-object v2, v2, Log/a0$a;->f:Ljava/lang/String;

    if-nez v2, :cond_d

    goto :goto_15

    :cond_d
    if-eqz v0, :cond_10

    goto :goto_11

    :cond_10
    move-object v0, v1

    :goto_11
    iget-object v0, v0, Log/a0$a;->g:Ljava/lang/String;

    if-nez v0, :cond_16

    :goto_15
    return-object v1

    :cond_16
    const-wide v3, 0x4aa400000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x6

    invoke-static {v4, v3, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v1

    iget-object v3, v1, Lag/c0;->a:Landroid/net/Uri$Builder;

    const-wide v6, 0x4aae00000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/net/Uri$Builder;->appendEncodedPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    const-wide v6, 0x4ab000000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v6, 0x4ab200000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method
