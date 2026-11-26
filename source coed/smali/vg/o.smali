###### Class vg.o (vg.o)
.class public final Lvg/o;
.super Lvg/x;


# virtual methods
.method public final F()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lng/e;",
            ">;"
        }
    .end annotation

    invoke-super {p0}, Lvg/x;->F()Ljava/util/List;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v2, :cond_1a

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lng/e;

    const/4 v5, 0x1

    iput-boolean v5, v4, Lng/e;->k:Z

    goto :goto_c

    :cond_1a
    return-object v0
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
    iget-object v0, v0, Log/a0$a;->h:Ljava/lang/String;

    if-nez v0, :cond_c

    return-object v1

    :cond_c
    const-wide v2, 0x474200000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {v3, v2, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v2

    const-wide v3, 0x474b00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v3, p0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_2d

    move-object v1, v3

    :cond_2d
    iget-object v1, v1, Log/a0$a;->h:Ljava/lang/String;

    invoke-static {v2, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v3, 0x474d00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, v2, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public final h(Lhh/o;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lhh/o;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-wide v0, 0x475a00000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Log/m;->a:Log/a0$a;

    if-eqz p1, :cond_f

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    iget-object p1, p1, Log/a0$a;->h:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://itv.live/epg/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/idgz"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final m(Lng/e;Lng/h;I)Ljava/lang/String;
    .registers 8

    const-wide v0, 0x476000000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x476800000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x476d00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p1, Lng/e;->g:Ljava/lang/String;

    iget p2, p2, Lng/h;->c:I

    int-to-long v0, p2

    int-to-long p2, p3

    add-long/2addr v0, p2

    if-nez p1, :cond_25

    const/4 p1, 0x0

    return-object p1

    :cond_25
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object p1

    const-wide p2, 0x477600000000L    # 3.88197909999187E-310

    invoke-static {p2, p3, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    const-wide p2, 0x477a00000000L

    invoke-static {p2, p3, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/16 p3, 0x2a30

    int-to-long v2, p3

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
