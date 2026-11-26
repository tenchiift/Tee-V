###### Class vg.m (vg.m)
.class public final Lvg/m;
.super Lvg/x;


# instance fields
.field public final u:Ljava/lang/String;

.field public final v:Ljava/lang/String;

.field public final w:J

.field public final x:J


# direct methods
.method public constructor <init>()V
    .registers 10

    const-wide v0, 0x52ce00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x52df00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v3

    const/16 v5, 0xc

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v5

    const-wide v7, 0x52b600000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v7, 0x52c200000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v2, 0x0

    const/16 v7, 0xf

    invoke-direct {p0, v2, v2, v2, v7}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    iput-object v0, p0, Lvg/m;->u:Ljava/lang/String;

    iput-object v1, p0, Lvg/m;->v:Ljava/lang/String;

    iput-wide v3, p0, Lvg/m;->w:J

    iput-wide v5, p0, Lvg/m;->x:J

    return-void
.end method


# virtual methods
.method public final E(Ljava/lang/String;)Z
    .registers 9

    const-string v0, "https://"

    const/4 v1, 0x0

    if-nez p1, :cond_7

    goto/16 :goto_106

    :cond_7
    const/4 v2, 0x0

    :try_start_8
    iget-object v3, p0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_d

    goto :goto_e

    :cond_d
    move-object v3, v2

    :goto_e
    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    const-wide v5, 0x533b00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Log/a0$a;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_33

    invoke-virtual {p0}, Lvg/m;->W()Ljava/util/ArrayList;

    move-result-object v3

    sget-object v5, Lsc/d;->a:Lsc/d$a;

    invoke-static {v3, v5}, Ldc/s;->o0(Ljava/util/Collection;Lsc/d;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_33

    iget-object v3, p0, Lvg/m;->u:Ljava/lang/String;

    goto :goto_33

    :catch_30
    move-exception p1

    goto/16 :goto_107

    :cond_33
    :goto_33
    sget-object v5, Lbg/f;->a:Lbg/f;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/api/v2/iptv/integrations/pin-code?code="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&source=ottnavigator"

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-wide v5, 0x534000000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v5, 0x534700000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    const/16 v3, 0x3c

    invoke-static {p1, v0, v2, v3}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_106

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_74

    goto/16 :goto_106

    :cond_74
    const/16 v0, 0x7b

    invoke-static {p1, v0}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v0

    if-eqz v0, :cond_104

    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->j(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    const-wide v5, 0x535800000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v5, 0x535d00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v0, :cond_106

    if-eqz v3, :cond_106

    iget-object v5, p0, Log/m;->a:Log/a0$a;

    if-eqz v5, :cond_b2

    move-object v6, v5

    goto :goto_b3

    :cond_b2
    move-object v6, v2

    :goto_b3
    iput-object v0, v6, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v5, :cond_b8

    goto :goto_b9

    :cond_b8
    move-object v5, v2

    :goto_b9
    iput-object v3, v5, Log/a0$a;->g:Ljava/lang/String;

    const-wide v5, 0x536600000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_102

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_d1

    goto :goto_d2

    :cond_d1
    move-object v0, v2

    :goto_d2
    const-wide v5, 0x537200000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, p1}, Log/a0$a;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Log/m;->a:Log/a0$a;

    if-eqz p1, :cond_e3

    goto :goto_e4

    :cond_e3
    move-object p1, v2

    :goto_e4
    const-wide v5, 0x537700000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    const/16 v5, 0x3e8

    int-to-long v5, v5

    div-long/2addr v3, v5

    long-to-int v4, v3

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Log/a0$a;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_102
    const/4 p1, 0x1

    return p1

    :cond_104
    sget-object p1, Lag/g0;->c:Lcc/n;
    :try_end_106
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_106} :catch_30

    :cond_106
    :goto_106
    return v1

    :goto_107
    invoke-static {p1, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return v1
.end method

.method public final G(Ljh/j;Lah/d5$a;)Ljava/util/List;
    .registers 9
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

    const-wide v0, 0x533200000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p0}, Lvg/m;->X()V

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    goto :goto_14

    :cond_13
    move-object v0, v1

    :goto_14
    const-wide v2, 0x533600000000L

    invoke-static {v2, v3, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Log/a0$a;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_25

    iget-object p1, p0, Lvg/m;->u:Ljava/lang/String;

    :cond_25
    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_2b

    move-object v2, v0

    goto :goto_2c

    :cond_2b
    move-object v2, v1

    :goto_2c
    iget-object v2, v2, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v0, :cond_31

    goto :goto_32

    :cond_31
    move-object v0, v1

    :goto_32
    iget-object v0, v0, Log/a0$a;->g:Ljava/lang/String;

    const-string v3, "/api/v2/iptv/integrations/vod_json_list/"

    const-string v4, "-"

    const-string v5, "https://"

    invoke-static {v5, p1, v3, v2, v4}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "?list_type=players&ssl_on=false&source=ottnavigator"

    invoke-static {p1, v0, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljh/a0;

    iget-object v2, p0, Log/m;->a:Log/a0$a;

    if-eqz v2, :cond_4b

    goto :goto_4c

    :cond_4b
    move-object v2, v1

    :goto_4c
    invoke-direct {v0, v2, p2}, Ljh/a0;-><init>(Log/a0$a;Lah/d5$a;)V

    const/4 p2, 0x6

    invoke-static {p2, p1, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object p1

    invoke-virtual {v0, p1, v1}, Ljh/a0;->f(Lag/c0;Ljava/io/BufferedReader;)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1
.end method

.method public final R()Landroid/net/Uri;
    .registers 5

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move-object v2, v0

    goto :goto_8

    :cond_7
    move-object v2, v1

    :goto_8
    iget-object v2, v2, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v2, :cond_39

    if-eqz v0, :cond_f

    goto :goto_10

    :cond_f
    move-object v0, v1

    :goto_10
    iget-object v0, v0, Log/a0$a;->g:Ljava/lang/String;

    if-nez v0, :cond_15

    goto :goto_39

    :cond_15
    invoke-virtual {p0}, Lvg/m;->X()V

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_1d

    move-object v1, v0

    :cond_1d
    const-wide v2, 0x530900000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Log/a0$a;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_30

    iget-object v0, p0, Lvg/m;->u:Ljava/lang/String;

    :cond_30
    invoke-virtual {p0, v0}, Lvg/m;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :cond_39
    :goto_39
    return-object v1
.end method

.method public final T()Lc4/a0;
    .registers 7

    new-instance v0, Lc4/a0;

    const-wide v1, 0x537a00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x538300000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Lah/k1;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Lah/k1;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v0, v1, v2}, Lc4/a0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public final V(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move-object v2, v0

    goto :goto_8

    :cond_7
    move-object v2, v1

    :goto_8
    iget-object v2, v2, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v0, :cond_d

    goto :goto_e

    :cond_d
    move-object v0, v1

    :goto_e
    iget-object v0, v0, Log/a0$a;->g:Ljava/lang/String;

    const-string v1, "/api/v2/iptv/playlist/m3u8_ottn/"

    const-string v3, "-"

    const-string v4, "https://"

    invoke-static {v4, p1, v1, v2, v3}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "?ssl_on=false&filter=only_live"

    invoke-static {p1, v0, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final W()Ljava/util/ArrayList;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    iget-object v0, v1, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_7

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    const-wide v3, 0x530e00000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Log/a0$a;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_21

    const/16 v3, 0xa

    invoke-static {v3, v0}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_27

    :cond_21
    const-wide/16 v3, 0x0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    :cond_27
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    const-wide/16 v6, 0x3e8

    long-to-double v6, v6

    mul-double v3, v3, v6

    double-to-long v3, v3

    iget-wide v6, v1, Lvg/m;->x:J

    add-long/2addr v3, v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    const/4 v8, 0x1

    const/4 v9, 0x0

    cmp-long v0, v3, v6

    if-gez v0, :cond_44

    goto :goto_8c

    :cond_44
    iget-object v0, v1, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_49

    goto :goto_4a

    :cond_49
    const/4 v0, 0x0

    :goto_4a
    const-wide v3, 0x531500000000L

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Log/a0$a;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8c

    new-array v2, v8, [C

    const/16 v3, 0x2c

    aput-char v3, v2, v9

    const/4 v3, 0x6

    invoke-static {v0, v2, v3}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_73
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_73

    :cond_8b
    return-object v2

    :cond_8c
    :goto_8c
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Lbg/a;

    const-string v3, "https"

    invoke-direct {v0, v3}, Lbg/a;-><init>(Ljava/lang/String;)V

    new-instance v4, Lbg/a;

    const-string v7, "sec"

    invoke-direct {v4, v7}, Lbg/a;-><init>(Ljava/lang/String;)V

    new-instance v10, Lbg/a;

    const-string v11, "udp"

    invoke-direct {v10, v11}, Lbg/a;-><init>(Ljava/lang/String;)V

    const/4 v12, 0x3

    new-array v12, v12, [Lbg/a;

    aput-object v0, v12, v9

    aput-object v4, v12, v8

    const/4 v0, 0x2

    aput-object v10, v12, v0

    invoke-static {v12}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_bd
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_243

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lbg/a;

    iget-object v0, v0, Lbg/a;->a:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    iget-object v13, v1, Lvg/m;->v:Ljava/lang/String;

    sget-object v14, Ldc/u;->a:Ldc/u;

    if-eqz v12, :cond_19f

    const-string v0, "\""

    const-string v12, "https://cloudflare-dns.com/dns-query?name="

    :try_start_d9
    new-instance v15, Lokhttp3/Request$Builder;

    invoke-direct {v15}, Lokhttp3/Request$Builder;-><init>()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "&type=TXT"

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    const-string v12, "Accept"

    const-string v13, "application/dns-json"

    invoke-virtual {v2, v12, v13}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v2

    sget-object v12, Lbg/f;->j:Lcc/n;

    invoke-virtual {v12}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lokhttp3/OkHttpClient;

    invoke-virtual {v12, v2}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v2

    invoke-interface {v2}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v2
    :try_end_10f
    .catch Ljava/lang/Exception; {:try_start_d9 .. :try_end_10f} :catch_190

    :try_start_10f
    new-instance v12, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v13

    if-eqz v13, :cond_124

    invoke-virtual {v13}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_126

    goto :goto_124

    :catchall_11e
    move-exception v0

    move-object/from16 v17, v3

    move-object v3, v0

    goto/16 :goto_194

    :cond_124
    :goto_124
    const-string v13, ""

    :cond_126
    invoke-direct {v12, v13}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_129
    .catchall {:try_start_10f .. :try_end_129} :catchall_11e

    :try_start_129
    invoke-interface {v2}, Ljava/io/Closeable;->close()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const-string v13, "Answer"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    if-nez v12, :cond_13c

    :cond_139
    move-object/from16 v17, v3

    goto :goto_18d

    :cond_13c
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v13
    :try_end_140
    .catch Ljava/lang/Exception; {:try_start_129 .. :try_end_140} :catch_190

    const/4 v15, 0x0

    :goto_141
    if-ge v15, v13, :cond_139

    const/16 v16, 0x1

    :try_start_145
    invoke-virtual {v12, v15}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "type"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9
    :try_end_14f
    .catch Ljava/lang/Exception; {:try_start_145 .. :try_end_14f} :catch_189

    move-object/from16 v17, v3

    const/16 v3, 0x10

    if-ne v9, v3, :cond_182

    :try_start_155
    const-string v3, "data"

    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v8, 0x0

    invoke-static {v3, v0, v8}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_17d

    invoke-static {v3, v0, v8}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_17d

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v9
    :try_end_16c
    .catch Ljava/lang/Exception; {:try_start_155 .. :try_end_16c} :catch_17a

    add-int/lit8 v9, v9, -0x1

    const/4 v8, 0x1

    :try_start_16f
    invoke-virtual {v3, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_183

    :catch_177
    move-exception v0

    :goto_178
    const/4 v2, 0x0

    goto :goto_19a

    :catch_17a
    move-exception v0

    :goto_17b
    const/4 v8, 0x1

    goto :goto_178

    :cond_17d
    const/4 v8, 0x1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_181
    .catch Ljava/lang/Exception; {:try_start_16f .. :try_end_181} :catch_177

    goto :goto_183

    :cond_182
    const/4 v8, 0x1

    :goto_183
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v3, v17

    const/4 v9, 0x0

    goto :goto_141

    :catch_189
    move-exception v0

    move-object/from16 v17, v3

    goto :goto_17b

    :goto_18d
    move-object v14, v2

    goto/16 :goto_239

    :catch_190
    move-exception v0

    move-object/from16 v17, v3

    goto :goto_178

    :goto_194
    :try_start_194
    throw v3
    :try_end_195
    .catchall {:try_start_194 .. :try_end_195} :catchall_195

    :catchall_195
    move-exception v0

    :try_start_196
    invoke-static {v2, v3}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_19a
    .catch Ljava/lang/Exception; {:try_start_196 .. :try_end_19a} :catch_177

    :goto_19a
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto/16 :goto_239

    :cond_19f
    move-object/from16 v17, v3

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-class v3, Lle/y;

    if-eqz v2, :cond_1ee

    sget-object v0, Lje/a;->d:Lje/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v13}, Lde/a;->b(Ljava/lang/String;)Lde/a;

    move-result-object v2

    sget-object v9, Lle/u$b;->p:Ljava/util/HashMap;

    invoke-virtual {v9, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lle/u$b;

    new-instance v9, Lce/b;

    invoke-direct {v9, v2, v3}, Lce/b;-><init>(Lde/a;Lle/u$b;)V

    invoke-virtual {v0, v9}, Lje/a;->a(Lce/b;)Lje/d;

    move-result-object v0

    iget-object v2, v0, Lje/d;->b:Lce/a$c;

    sget-object v3, Lce/a$c;->b:Lce/a$c;

    if-ne v2, v3, :cond_239

    invoke-virtual {v0}, Lje/d;->a()Ljava/util/Set;

    move-result-object v0

    new-instance v14, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-direct {v14, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1da
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_239

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lle/y;

    invoke-virtual {v2}, Lle/y;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1da

    :cond_1ee
    invoke-virtual {v0, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_239

    sget-object v0, Lje/c;->b:Lje/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v13}, Lde/a;->b(Ljava/lang/String;)Lde/a;

    move-result-object v2

    sget-object v9, Lle/u$b;->p:Ljava/util/HashMap;

    invoke-virtual {v9, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lle/u$b;

    new-instance v9, Lce/b;

    invoke-direct {v9, v2, v3}, Lce/b;-><init>(Lde/a;Lle/u$b;)V

    invoke-virtual {v0, v9}, Lje/c;->a(Lce/b;)Lje/d;

    move-result-object v0

    iget-object v2, v0, Lje/d;->b:Lce/a$c;

    sget-object v3, Lce/a$c;->b:Lce/a$c;

    if-ne v2, v3, :cond_239

    invoke-virtual {v0}, Lje/d;->a()Ljava/util/Set;

    move-result-object v0

    new-instance v14, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-direct {v14, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_225
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_239

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lle/y;

    invoke-virtual {v2}, Lle/y;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_225

    :cond_239
    :goto_239
    check-cast v14, Ljava/util/Collection;

    invoke-virtual {v4, v14}, Ljava/util/AbstractCollection;->addAll(Ljava/util/Collection;)Z

    move-object/from16 v3, v17

    const/4 v9, 0x0

    goto/16 :goto_bd

    :cond_243
    invoke-static {v4}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_24d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_294

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :try_start_259
    sget-object v3, Lag/k;->a:Lcc/n;

    invoke-static {v0}, Lag/k;->f(Ljava/lang/String;)Landroid/util/JsonReader;

    move-result-object v3
    :try_end_25f
    .catch Ljava/lang/Exception; {:try_start_259 .. :try_end_25f} :catch_285

    :try_start_25f
    invoke-virtual {v3}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;
    :try_end_262
    .catch Ljava/io/EOFException; {:try_start_25f .. :try_end_262} :catch_27c
    .catchall {:try_start_25f .. :try_end_262} :catchall_288

    :try_start_262
    invoke-virtual {v3}, Landroid/util/JsonReader;->beginArray()V

    :goto_265
    invoke-virtual {v3}, Landroid/util/JsonReader;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_278

    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Lvg/l;

    invoke-direct {v0, v6, v3}, Lvg/l;-><init>(Ljava/util/ArrayList;Landroid/util/JsonReader;)V

    invoke-static {v3, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_265

    :cond_278
    invoke-virtual {v3}, Landroid/util/JsonReader;->endArray()V

    goto :goto_27e

    :catch_27c
    sget-object v0, Lag/g0;->c:Lcc/n;

    :goto_27e
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_280
    .catchall {:try_start_262 .. :try_end_280} :catchall_288

    :try_start_280
    invoke-virtual {v3}, Landroid/util/JsonReader;->close()V
    :try_end_283
    .catch Ljava/lang/Exception; {:try_start_280 .. :try_end_283} :catch_285

    const/4 v3, 0x0

    goto :goto_24d

    :catch_285
    move-exception v0

    const/4 v3, 0x0

    goto :goto_290

    :catchall_288
    move-exception v0

    move-object v4, v0

    :try_start_28a
    throw v4
    :try_end_28b
    .catchall {:try_start_28a .. :try_end_28b} :catchall_28b

    :catchall_28b
    move-exception v0

    :try_start_28c
    invoke-static {v3, v4}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_290
    .catch Ljava/lang/Exception; {:try_start_28c .. :try_end_290} :catch_285

    :goto_290
    invoke-static {v0, v3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_24d

    :cond_294
    const/4 v3, 0x0

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2e7

    iget-object v2, v1, Log/m;->a:Log/a0$a;

    if-eqz v2, :cond_2a0

    goto :goto_2a1

    :cond_2a0
    move-object v2, v3

    :goto_2a1
    const-wide v7, 0x531f00000000L

    invoke-static {v7, v8, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v7, 0x532900000000L

    invoke-static {v7, v8, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v10, 0x0

    const/16 v11, 0x3e

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v0, v4}, Log/a0$a;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_2c5

    move-object v2, v0

    goto :goto_2c6

    :cond_2c5
    move-object v2, v3

    :goto_2c6
    const-wide v3, 0x532b00000000L

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v3, v7

    const/16 v5, 0x3e8

    int-to-long v7, v5

    div-long/2addr v3, v7

    long-to-int v4, v3

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Log/a0$a;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Log/m;->A()V

    :cond_2e7
    return-object v6
.end method

.method public final X()V
    .registers 16

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_7

    :cond_6
    move-object v0, v1

    :goto_7
    const-wide v2, 0x52f500000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Log/a0$a;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Log/m;->a:Log/a0$a;

    if-eqz v2, :cond_1b

    goto :goto_1c

    :cond_1b
    move-object v2, v1

    :goto_1c
    const-wide v5, 0x52fa00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Log/a0$a;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_33

    const/16 v3, 0xa

    invoke-static {v3, v2}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-nez v2, :cond_39

    :cond_33
    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    :cond_39
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    const-wide/16 v5, 0x3e8

    long-to-double v5, v5

    mul-double v2, v2, v5

    double-to-long v2, v2

    iget-wide v5, p0, Lvg/m;->w:J

    add-long/2addr v2, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    cmp-long v7, v2, v5

    if-gez v7, :cond_e8

    invoke-virtual {p0, v1}, Lvg/m;->Y(Ljava/lang/String;)V

    invoke-virtual {p0}, Lvg/m;->W()Ljava/util/ArrayList;

    move-result-object v2

    invoke-static {v2}, Ldc/s;->y0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Collections;->shuffle(Ljava/util/List;)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_65
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    sget-object v5, Lbg/f;->a:Lbg/f;

    iget-object v5, p0, Log/m;->a:Log/a0$a;

    if-eqz v5, :cond_79

    move-object v6, v5

    goto :goto_7a

    :cond_79
    move-object v6, v1

    :goto_7a
    iget-object v6, v6, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v5, :cond_7f

    goto :goto_80

    :cond_7f
    move-object v5, v1

    :goto_80
    iget-object v5, v5, Log/a0$a;->g:Ljava/lang/String;

    const-string v7, "/api/v2/iptv/integrations/config/"

    const-string v8, "-"

    const-string v9, "https://"

    invoke-static {v9, v3, v7, v6, v8}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "?source=ottnavigator"

    invoke-static {v6, v5, v7}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x3e

    invoke-static {v5, v1, v1, v6}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lag/k;->a:Lcc/n;

    invoke-static {v5}, Lag/k;->j(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v5

    const-wide v6, 0x52fd00000000L

    invoke-static {v6, v7, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_ba

    invoke-virtual {v5, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_b6

    goto :goto_b7

    :cond_b6
    move-object v5, v1

    :goto_b7
    if-eqz v5, :cond_ba

    move-object v3, v5

    :cond_ba
    new-instance v5, Lkotlin/jvm/internal/w;

    invoke-direct {v5}, Lkotlin/jvm/internal/w;-><init>()V

    new-instance v6, Lkotlin/jvm/internal/w;

    invoke-direct {v6}, Lkotlin/jvm/internal/w;-><init>()V

    invoke-virtual {p0, v3}, Lvg/m;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v10, Lch/d;

    const/4 v8, 0x1

    invoke-direct {v10, v6, v8}, Lch/d;-><init>(Ljava/lang/Object;I)V

    new-instance v13, Lhh/e0;

    const/4 v8, 0x4

    invoke-direct {v13, v5, v8}, Lhh/e0;-><init>(Ljava/lang/Object;I)V

    const/16 v14, 0x36

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v7 .. v14}, Lbg/f;->p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V

    iget-boolean v5, v5, Lkotlin/jvm/internal/w;->a:Z

    if-nez v5, :cond_e5

    iget-boolean v5, v6, Lkotlin/jvm/internal/w;->a:Z

    if-eqz v5, :cond_65

    :cond_e5
    invoke-virtual {p0, v3}, Lvg/m;->Y(Ljava/lang/String;)V

    :cond_e8
    return-void
.end method

.method public final Y(Ljava/lang/String;)V
    .registers 8

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_7

    :cond_6
    move-object v0, v1

    :goto_7
    const-wide v2, 0x52ed00000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, p1}, Log/a0$a;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Log/m;->a:Log/a0$a;

    if-eqz p1, :cond_1a

    move-object v1, p1

    :cond_1a
    const-wide v2, 0x52f200000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    const/16 v0, 0x3e8

    int-to-long v4, v0

    div-long/2addr v2, v4

    long-to-int v0, v2

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Log/a0$a;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Log/m;->A()V

    return-void
.end method

.method public final t()Z
    .registers 4

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move-object v2, v0

    goto :goto_8

    :cond_7
    move-object v2, v1

    :goto_8
    iget-object v2, v2, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v2, :cond_16

    if-eqz v0, :cond_f

    goto :goto_10

    :cond_f
    move-object v0, v1

    :goto_10
    iget-object v0, v0, Log/a0$a;->g:Ljava/lang/String;

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method
