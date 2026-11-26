###### Class vg.s (vg.s)
.class public final Lvg/s;
.super Lvg/x;


# virtual methods
.method public final G(Ljh/j;Lah/d5$a;)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljh/j;",
            "Lah/d5$a;",
            ")",
            "Ljava/util/List<",
            "Ljh/j;",
            ">;"
        }
    .end annotation

    const-wide v0, 0x479a00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x479e00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    const/4 v3, 0x0

    invoke-static {v1, v0, v3}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v0

    iget-object v1, p0, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_1e

    goto :goto_1f

    :cond_1e
    move-object v1, v3

    :goto_1f
    iget-object v1, v1, Log/a0$a;->f:Ljava/lang/String;

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v1, p0, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_29

    move-object v3, v1

    :cond_29
    iget-object v1, v3, Log/a0$a;->g:Ljava/lang/String;

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v3, 0x47b000000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, v0, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v0, Ljh/b;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    if-nez p1, :cond_58

    new-instance v1, Ljh/b;

    const/4 v6, 0x0

    const/16 v5, 0xc

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v6}, Ljh/b;-><init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v1, p2}, Ljh/b;->d(Lah/d5$a;)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1

    :cond_58
    invoke-static {p1, p2, v0}, Ljh/b$a;->b(Ljh/j;Lah/d5$a;Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final O()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final R()Landroid/net/Uri;
    .registers 6

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_7

    :cond_6
    move-object v0, v1

    :goto_7
    iget-object v0, v0, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v0, :cond_4a

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_4a

    :cond_12
    const-wide v2, 0x477f00000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {v3, v2, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v2

    iget-object v3, p0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_27

    goto :goto_28

    :cond_27
    move-object v3, v1

    :goto_28
    iget-object v3, v3, Log/a0$a;->f:Ljava/lang/String;

    invoke-static {v2, v3}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v3, p0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_32

    move-object v1, v3

    :cond_32
    iget-object v1, v1, Log/a0$a;->g:Ljava/lang/String;

    invoke-static {v2, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v3, 0x479100000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, v2, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :cond_4a
    :goto_4a
    return-object v1
.end method
