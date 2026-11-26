###### Class vg.a0 (vg.a0)
.class public final Lvg/a0;
.super Lvg/x;


# instance fields
.field public u:Ljava/lang/String;


# virtual methods
.method public final E(Ljava/lang/String;)Z
    .registers 9

    invoke-virtual {p0}, Lvg/a0;->V()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_5
    sget-object v2, Lbg/f;->a:Lbg/f;

    iget-object v2, p0, Lvg/a0;->u:Ljava/lang/String;

    const/4 v3, 0x6

    invoke-static {v3, v2, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v2

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    const-wide v4, 0x512300000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v4, 0x512700000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v4, 0x513300000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x513500000000L

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5, v4}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v4, 0x513d00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, p1, v4}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v4, 0x513f00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v4, 0x514600000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4, p1}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, v2, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v2, 0x3e

    invoke-static {p1, v1, v1, v2}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_b9

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_73

    goto :goto_b9

    :cond_73
    const/16 v2, 0x7b

    invoke-static {p1, v2}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v2

    if-eqz v2, :cond_b9

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-wide v4, 0x515300000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v4, 0x515800000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz p1, :cond_b9

    if-eqz v2, :cond_b9

    iget-object v3, p0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_ac

    move-object v4, v3

    goto :goto_ad

    :cond_ac
    move-object v4, v1

    :goto_ad
    iput-object p1, v4, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v3, :cond_b2

    goto :goto_b3

    :cond_b2
    move-object v3, v1

    :goto_b3
    iput-object v2, v3, Log/a0$a;->g:Ljava/lang/String;
    :try_end_b5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_b5} :catch_b7

    const/4 p1, 0x1

    return p1

    :catch_b7
    move-exception p1

    goto :goto_ba

    :cond_b9
    :goto_b9
    return v0

    :goto_ba
    invoke-static {p1, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return v0
.end method

.method public final F()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lng/e;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lvg/a0;->V()V

    invoke-super {p0}, Lvg/x;->F()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final G(Ljh/j;Lah/d5$a;)Ljava/util/List;
    .registers 8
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

    const-wide v0, 0x511500000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lvg/a0;->u:Ljava/lang/String;

    const/4 v1, 0x6

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v0

    const-wide v3, 0x511900000000L

    invoke-static {v3, v4, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object p1, p0, Log/m;->a:Log/a0$a;

    if-eqz p1, :cond_24

    move-object v1, p1

    goto :goto_25

    :cond_24
    move-object v1, v2

    :goto_25
    iget-object v1, v1, Log/a0$a;->f:Ljava/lang/String;

    if-eqz p1, :cond_2a

    goto :goto_2b

    :cond_2a
    move-object p1, v2

    :goto_2b
    iget-object p1, p1, Log/a0$a;->g:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    new-instance p1, Ljh/a0;

    iget-object v1, p0, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_4b

    goto :goto_4c

    :cond_4b
    move-object v1, v2

    :goto_4c
    invoke-direct {p1, v1, p2}, Ljh/a0;-><init>(Log/a0$a;Lah/d5$a;)V

    invoke-virtual {p1, v0, v2}, Ljh/a0;->f(Lag/c0;Ljava/io/BufferedReader;)Ljava/util/ArrayList;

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

    if-eqz v0, :cond_7

    move-object v2, v0

    goto :goto_8

    :cond_7
    move-object v2, v1

    :goto_8
    iget-object v2, v2, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v2, :cond_56

    if-eqz v0, :cond_f

    goto :goto_10

    :cond_f
    move-object v0, v1

    :goto_10
    iget-object v0, v0, Log/a0$a;->g:Ljava/lang/String;

    if-nez v0, :cond_15

    goto :goto_56

    :cond_15
    iget-object v0, p0, Lvg/a0;->u:Ljava/lang/String;

    const/4 v2, 0x6

    invoke-static {v2, v0, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v0

    const-wide v2, 0x50c000000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v2, p0, Log/m;->a:Log/a0$a;

    if-eqz v2, :cond_30

    move-object v3, v2

    goto :goto_31

    :cond_30
    move-object v3, v1

    :goto_31
    iget-object v3, v3, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v2, :cond_36

    move-object v1, v2

    :cond_36
    iget-object v1, v1, Log/a0$a;->g:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, v0, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :cond_56
    :goto_56
    return-object v1
.end method

.method public final V()V
    .registers 7

    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Lbg/f;->a:Lbg/f;

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v2, 0x50cd00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {v3, v2, v0}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v2

    const-wide v3, 0x50dd00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v3, 0x50e100000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v3, 0x50ed00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x50f400000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4, v3}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v2, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v2}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x3e

    invoke-static {v2, v0, v0, v3}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_7e

    invoke-static {v2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_55

    goto :goto_7e

    :cond_55
    const/16 v3, 0x7b

    invoke-static {v2, v3}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v3

    if-eqz v3, :cond_7e

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-wide v4, 0x50fb00000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lvg/a0;->u:Ljava/lang/String;

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x510600000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object v2, p0, Lvg/a0;->u:Ljava/lang/String;
    :try_end_7b
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_7b} :catch_7c

    return-void

    :catch_7c
    move-exception v1

    goto :goto_7f

    :cond_7e
    :goto_7e
    return-void

    :goto_7f
    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
