###### Class vg.f (vg.f)
.class public final Lvg/f;
.super Lvg/x;


# instance fields
.field public u:Ljava/lang/String;

.field public v:Ljava/lang/String;

.field public w:Ljava/lang/String;

.field public x:Ljava/lang/String;

.field public y:Z


# virtual methods
.method public final E(Ljava/lang/String;)Z
    .registers 9

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_9

    goto/16 :goto_90

    :cond_9
    sget-object v0, Lbg/f;->a:Lbg/f;

    invoke-virtual {p0}, Lvg/f;->V()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    const/4 v3, 0x0

    invoke-static {v2, v0, v3}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v0

    const-wide v4, 0x4d2700000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, v0, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x4d2c00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    const/16 v4, 0x76

    invoke-static {v0, v3, v4, p1}, Lbg/f;->c(Ljava/lang/String;Ljava/lang/String;ILjava/util/Map;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_90

    const-wide v4, 0x4d3100000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    const/4 v4, 0x1

    if-ne v0, v4, :cond_90

    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->i(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    const-wide v5, 0x4d3300000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_70

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_71

    :cond_70
    move-object v0, v3

    :goto_71
    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_90

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_7c

    move-object v3, v0

    :cond_7c
    const-wide v0, 0x4d3e00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v3, Log/a0$a;->h:Ljava/lang/String;

    return v4

    :cond_90
    :goto_90
    return v1
.end method

.method public final F()Ljava/util/List;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lng/e;",
            ">;"
        }
    .end annotation

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v2, 0x0

    if-eqz v0, :cond_8

    goto :goto_9

    :cond_8
    move-object v0, v2

    :goto_9
    iget-object v3, v0, Log/a0$a;->h:Ljava/lang/String;

    sget-object v0, Ldc/u;->a:Ldc/u;

    if-nez v3, :cond_10

    goto :goto_16

    :cond_10
    invoke-virtual {p0}, Lvg/f;->R()Landroid/net/Uri;

    move-result-object v4

    if-nez v4, :cond_17

    :goto_16
    return-object v0

    :cond_17
    :try_start_17
    sget-object v5, Lbg/f;->a:Lbg/f;

    invoke-virtual {p0}, Lvg/f;->V()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x6

    invoke-static {v6, v5, v2}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v5

    const-wide v6, 0x4c5900000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v6, 0x4c5e00000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v5, v5, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v5}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x4c6300000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v7

    new-instance v12, Lhh/d;

    const/4 v5, 0x4

    invoke-direct {v12, v5, p0, v3}, Lhh/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/16 v13, 0x3c

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v6 .. v13}, Lbg/f;->p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V

    iget-object v5, p0, Lvg/x;->m:Ljava/lang/Integer;

    if-eqz v5, :cond_aa

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    const/4 v6, 0x1

    if-gt v6, v5, :cond_aa

    sget-object v6, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    const/16 v8, 0x3e8

    int-to-long v8, v8

    div-long/2addr v6, v8

    long-to-int v7, v6

    if-ge v5, v7, :cond_aa

    iget-object v6, p0, Lvg/f;->w:Ljava/lang/String;

    if-nez v6, :cond_87

    const-wide v6, 0x4c7000000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_87

    :catch_85
    move-exception v0

    goto :goto_a7

    :cond_87
    :goto_87
    int-to-long v7, v5

    const-wide/16 v9, 0x3e8

    mul-long v7, v7, v9

    invoke-static {v7, v8}, Lvh/j1;->c(J)Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " expired on "

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lvg/f;->v:Ljava/lang/String;
    :try_end_a6
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_a6} :catch_85

    return-object v0

    :goto_a7
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_aa
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    :try_start_b4
    sget-object v6, Lbg/f;->a:Lbg/f;

    invoke-virtual {v4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x4c7800000000L

    invoke-static {v8, v9, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v8, 0x4c8600000000L

    invoke-static {v8, v9, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v8

    new-instance v13, Lvg/c;

    const/4 v1, 0x0

    invoke-direct {v13, v5, p0, v0, v1}, Lvg/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const/16 v14, 0x3c

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v7 .. v14}, Lbg/f;->p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V
    :try_end_de
    .catch Ljava/lang/Exception; {:try_start_b4 .. :try_end_de} :catch_df

    goto :goto_e3

    :catch_df
    move-exception v0

    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_e3
    return-object v5
.end method

.method public final G(Ljh/j;Lah/d5$a;)Ljava/util/List;
    .registers 14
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

    const-wide p1, 0x4d0200000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lvg/f;->u:Ljava/lang/String;

    if-nez p1, :cond_f

    goto :goto_13

    :cond_f
    iget-boolean p1, p0, Lvg/f;->y:Z

    if-nez p1, :cond_16

    :goto_13
    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1

    :cond_16
    new-instance p1, Ljh/g;

    invoke-direct {p1}, Ljh/g;-><init>()V

    invoke-virtual {p0}, Lvg/f;->V()Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x6

    const/4 v2, 0x0

    invoke-static {v1, p2, v2}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object p2

    const-wide v3, 0x4d0600000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v3, 0x4d0e00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const/4 v1, 0x0

    :try_start_3e
    sget-object v0, Lbg/f;->a:Lbg/f;

    iget-object p2, p2, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {p2}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v9, Ljh/e;

    invoke-direct {v9, p1, v1}, Ljh/e;-><init>(Ljava/lang/Object;I)V

    const/16 v10, 0x3e

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v3 .. v10}, Lbg/f;->p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_55} :catch_56

    goto :goto_5b

    :catch_56
    move-exception v0

    move-object p2, v0

    invoke-static {p2, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_5b
    iget-object p2, p1, Ljh/g;->a:Ljh/j;

    invoke-static {p2}, Ljh/g;->b(Ljh/j;)V

    iget-object v0, p1, Ljh/g;->b:Ljh/j;

    invoke-static {v0}, Ljh/g;->b(Ljh/j;)V

    const/4 v2, 0x2

    new-array v2, v2, [Ljh/j;

    aput-object p2, v2, v1

    const/4 p2, 0x1

    aput-object v0, v2, p2

    invoke-static {v2}, Ldc/l;->F([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p2

    iget-object p1, p1, Ljh/g;->c:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    :cond_83
    :goto_83
    if-ge v1, v0, :cond_9a

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    move-object v3, v2

    check-cast v3, Ljh/j;

    iget-object v3, v3, Ljh/j;->d:Lag/y;

    invoke-virtual {v3}, Lag/y;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_83

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_83

    :cond_9a
    return-object p1
.end method

.method public final R()Landroid/net/Uri;
    .registers 5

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
    invoke-virtual {p0}, Lvg/f;->V()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    invoke-static {v2, v0, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v0

    const-wide v1, 0x4c5100000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, v0, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public final V()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_5

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    iget-object v0, v0, Log/a0$a;->m:Lag/z;

    const-wide v1, 0x4d4900000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_20

    return-object v0

    :cond_20
    sget-object v0, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    const-wide v0, 0x4d4f00000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lstudio/scillarium/ottnavigator/a;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3b

    const-wide v0, 0x4d5200000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_3b
    const-wide v0, 0x4d6300000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final c()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final f(Lng/e;)Ljava/lang/String;
    .registers 7

    const-wide v0, 0x4cbf00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-super {p0, p1}, Lvg/x;->f(Lng/e;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_12

    return-object v0

    :cond_12
    iget-object v1, p0, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_17

    goto :goto_18

    :cond_17
    move-object v1, v0

    :goto_18
    iget-object v1, v1, Log/a0$a;->m:Lag/z;

    const-wide v3, 0x4cc700000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-wide v3, 0x4ccd00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_37

    return-object p1

    :cond_37
    const/4 v1, 0x6

    invoke-static {v1, p1, v0}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object p1

    const-wide v0, 0x4ccf00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x4cd400000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1, v0}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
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

    const-wide v0, 0x4c2900000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x4c2f00000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final m(Lng/e;Lng/h;I)Ljava/lang/String;
    .registers 7

    const-wide v0, 0x4cde00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x4ce600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-super {p0, p1, p2, p3}, Lvg/x;->m(Lng/e;Lng/h;I)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    if-nez p1, :cond_1a

    return-object p2

    :cond_1a
    iget-object p3, p0, Log/m;->a:Log/a0$a;

    if-eqz p3, :cond_1f

    goto :goto_20

    :cond_1f
    move-object p3, p2

    :goto_20
    iget-object p3, p3, Log/a0$a;->m:Lag/z;

    const-wide v0, 0x4ceb00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    const-wide v0, 0x4cf100000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3f

    return-object p1

    :cond_3f
    const/4 p3, 0x6

    invoke-static {p3, p1, p2}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object p1

    const-wide p2, 0x4cf300000000L

    invoke-static {p2, p3, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-wide v0, 0x4cf800000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3, p2}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final n()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final o()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final q(Ljh/j;)Ljava/lang/String;
    .registers 7

    const-wide v0, 0x4d1900000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p1, Ljh/j;->j:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_10

    return-object v1

    :cond_10
    const-wide v3, 0x4d1d00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v0, v3, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_21

    return-object v0

    :cond_21
    iget-object v0, p0, Lvg/f;->u:Ljava/lang/String;

    if-eqz v0, :cond_52

    iget-object v0, p0, Lvg/f;->x:Ljava/lang/String;

    iget-object p1, p1, Ljh/j;->j:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x6

    invoke-static {v0, p1, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object p1

    const-wide v0, 0x4d2100000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lvg/f;->u:Ljava/lang/String;

    invoke-virtual {p1, v1, v0}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_52
    invoke-super {p0, p1}, Lvg/x;->q(Ljh/j;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final y()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lvg/f;->v:Ljava/lang/String;

    return-object v0
.end method

.method public final z(Lsh/h;Lvh/r0;Ljava/lang/String;)V
    .registers 7

    const-wide v0, 0x4c9300000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x4c9600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x4c9900000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x4ca100000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3f

    const-wide v0, 0x4ca900000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-wide v0, 0x4cb900000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p2, p1, p3, v0, v1}, Lvh/r0;->a(Lsh/h;Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_3f
    return-void
.end method
