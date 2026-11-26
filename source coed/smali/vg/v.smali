###### Class vg.v (vg.v)
.class public final Lvg/v;
.super Log/m;


# instance fields
.field public b:Z

.field public c:I

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;


# virtual methods
.method public final F()Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lng/e;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Lbg/f;->a:Lbg/f;

    iget-object v1, p0, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_8

    goto :goto_9

    :cond_8
    move-object v1, v0

    :goto_9
    iget-object v1, v1, Log/a0$a;->e:Ljava/lang/String;

    if-nez v1, :cond_16

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    return-object v1

    :catch_13
    move-exception v1

    goto/16 :goto_c4

    :cond_16
    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const-wide v3, 0xad300000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0xad700000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_31

    goto :goto_3f

    :cond_31
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "http://"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_3f
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_75

    invoke-virtual {v1}, Landroid/net/Uri;->getFragment()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_75

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_60

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v4, 0x2

    if-ge v2, v4, :cond_75

    :cond_60
    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v1

    const-string v2, "ottplayer"

    invoke-virtual {v1, v2}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    const-string v2, "playlist.m3u"

    invoke-virtual {v1, v2}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    goto :goto_76

    :cond_75
    move-object v1, v0

    :goto_76
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x3e

    invoke-static {v1, v0, v0, v2}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_88

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    return-object v1

    :cond_88
    const-string v2, "#EXTM3U"

    invoke-static {v1, v2, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_96

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    return-object v1

    :cond_96
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Lfh/g;

    new-instance v5, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/StringReader;

    invoke-direct {v6, v1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    new-instance v1, Lgh/f;

    new-instance v6, Lch/m;

    const/16 v7, 0x8

    invoke-direct {v6, p0, v7}, Lch/m;-><init>(Ljava/lang/Object;I)V

    new-instance v7, Loh/m;

    const/4 v8, 0x1

    invoke-direct {v7, p0, v2, v3, v8}, Loh/m;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/io/Serializable;I)V

    const/16 v2, 0xa

    invoke-direct {v1, v6, v7, v2}, Lgh/f;-><init>(Lch/m;Lpc/p;I)V

    invoke-direct {v4, v5, v1}, Lfh/g;-><init>(Ljava/io/BufferedReader;Lgh/f;)V
    :try_end_c3
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_c3} :catch_13

    return-object v3

    :goto_c4
    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public final H(Ljava/util/List;Lhh/o;Lhh/n;)V
    .registers 25

    move-object/from16 v0, p0

    iget-object v1, v0, Lvg/v;->d:Ljava/lang/String;

    if-nez v1, :cond_8

    goto/16 :goto_10c

    :cond_8
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v3, p1

    check-cast v3, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1a
    :goto_1a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lng/e;

    iget-object v6, v6, Lng/e;->h:Ljava/lang/String;

    if-eqz v6, :cond_1a

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    :cond_2f
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_35
    if-ge v6, v3, :cond_10c

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Lng/e;

    iget-object v8, v0, Log/m;->a:Log/a0$a;

    const/4 v9, 0x0

    if-eqz v8, :cond_45

    goto :goto_46

    :cond_45
    move-object v8, v9

    :goto_46
    iget-boolean v8, v8, Log/a0$a;->k:Z

    if-nez v8, :cond_4c

    goto/16 :goto_10c

    :cond_4c
    :try_start_4c
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    sget-object v8, Lbg/f;->a:Lbg/f;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    invoke-virtual {v8}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v8

    const-string v10, "channel"

    invoke-virtual {v8, v10}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v8

    iget-object v10, v7, Lng/e;->h:Ljava/lang/String;

    invoke-virtual {v8, v10}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v8

    invoke-virtual {v8}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v8

    const/16 v10, 0x3e

    invoke-static {v8, v9, v9, v10}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_72

    goto :goto_35

    :cond_72
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v8

    :goto_7b
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10
    :try_end_7f
    .catch Ljava/lang/Exception; {:try_start_4c .. :try_end_7f} :catch_105

    if-eqz v10, :cond_f1

    :try_start_81
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    if-nez v10, :cond_8e

    goto :goto_7b

    :cond_8e
    const-string v11, "name"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_97

    goto :goto_7b

    :cond_97
    const-string v12, "time"

    invoke-virtual {v10, v12, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    const-string v13, "time_to"

    invoke-virtual {v10, v13, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_81 .. :try_end_a3} :catch_e9

    if-nez v13, :cond_b5

    :try_start_a5
    const-string v13, "duration"

    invoke-virtual {v10, v13, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13
    :try_end_ab
    .catch Ljava/lang/Exception; {:try_start_a5 .. :try_end_ab} :catch_ad

    add-int/2addr v13, v12

    goto :goto_b5

    :catch_ad
    nop

    move-object/from16 v0, p3

    move-object/from16 v20, v1

    move/from16 p2, v6

    goto :goto_fa

    :cond_b5
    :goto_b5
    :try_start_b5
    const-string v14, "descr"

    invoke-virtual {v10, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v12, :cond_ee

    if-nez v13, :cond_c0

    goto :goto_7b

    :cond_c0
    new-instance v14, Lfg/c;
    :try_end_c2
    .catch Ljava/lang/Exception; {:try_start_b5 .. :try_end_c2} :catch_e9

    move/from16 p2, v6

    int-to-long v5, v12

    const/16 v12, 0x3e8

    move-object/from16 v20, v1

    int-to-long v0, v12

    mul-long v15, v5, v0

    int-to-long v5, v13

    mul-long v17, v5, v0

    :try_start_cf
    iget-object v0, v7, Lng/e;->a:Ljava/lang/String;

    move-object/from16 v19, v0

    invoke-direct/range {v14 .. v19}, Lfg/c;-><init>(JJLjava/lang/String;)V

    iput-object v11, v14, Lfg/c;->a:Ljava/lang/String;

    iput-object v10, v14, Lfg/c;->b:Ljava/lang/String;

    invoke-virtual {v2, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_dd
    .catch Ljava/lang/Exception; {:try_start_cf .. :try_end_dd} :catch_e5

    move-object/from16 v0, p0

    move/from16 v6, p2

    move-object/from16 v1, v20

    const/4 v5, 0x0

    goto :goto_7b

    :catch_e5
    :goto_e5
    nop

    move-object/from16 v0, p3

    goto :goto_fa

    :catch_e9
    move-object/from16 v20, v1

    move/from16 p2, v6

    goto :goto_e5

    :cond_ee
    move-object/from16 v0, p0

    goto :goto_7b

    :cond_f1
    move-object/from16 v0, p3

    move-object/from16 v20, v1

    move/from16 p2, v6

    :try_start_f7
    invoke-virtual {v0, v2, v7}, Lhh/n;->a(Ljava/util/List;Lng/e;)V
    :try_end_fa
    .catch Ljava/lang/Exception; {:try_start_f7 .. :try_end_fa} :catch_103

    :goto_fa
    move-object/from16 v0, p0

    move/from16 v6, p2

    move-object/from16 v1, v20

    const/4 v5, 0x0

    goto/16 :goto_35

    :catch_103
    :goto_103
    nop

    goto :goto_fa

    :catch_105
    move-object/from16 v0, p3

    move-object/from16 v20, v1

    move/from16 p2, v6

    goto :goto_103

    :cond_10c
    :goto_10c
    return-void
.end method

.method public final d()D
    .registers 3

    iget v0, p0, Lvg/v;->c:I

    int-to-double v0, v0

    return-wide v0
.end method

.method public final f(Lng/e;)Ljava/lang/String;
    .registers 5

    iget-object p1, p1, Lng/e;->g:Ljava/lang/String;

    const/4 v0, 0x0

    if-eqz p1, :cond_18

    iget-object v1, p0, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_a

    move-object v0, v1

    :cond_a
    iget-object v0, v0, Log/a0$a;->h:Ljava/lang/String;

    if-nez v0, :cond_10

    const-string v0, ""

    :cond_10
    const/4 v1, 0x1

    const-string v2, "{KEY}"

    invoke-static {p1, v2, v0, v1}, Lxc/l;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_18
    return-object v0
.end method

.method public final h(Lhh/o;)Ljava/util/List;
    .registers 2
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

    iget-object p1, p0, Lvg/v;->f:Ljava/lang/String;

    if-nez p1, :cond_7

    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1

    :cond_7
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final m(Lng/e;Lng/h;I)Ljava/lang/String;
    .registers 10

    iget-object p1, p1, Lng/e;->g:Ljava/lang/String;

    const/4 v0, 0x0

    if-eqz p1, :cond_17

    iget-object v1, p0, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_a

    move-object v0, v1

    :cond_a
    iget-object v0, v0, Log/a0$a;->h:Ljava/lang/String;

    if-nez v0, :cond_10

    const-string v0, ""

    :cond_10
    const/4 v1, 0x1

    const-string v2, "{KEY}"

    invoke-static {p1, v2, v0, v1}, Lxc/l;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    :cond_17
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object p1

    iget v0, p2, Lng/h;->c:I

    int-to-long v0, v0

    int-to-long v2, p3

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p3

    const-string v0, "archive"

    invoke-virtual {p1, v0, p3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    iget p3, p2, Lng/h;->c:I

    int-to-long v0, p3

    add-long/2addr v0, v2

    invoke-virtual {p2}, Lng/h;->q()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/16 p3, 0x78

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p3}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    long-to-int p3, v2

    const/16 v2, 0xb4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v2

    div-long/2addr v2, v4

    long-to-int v3, v2

    int-to-long v4, p3

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide p2

    invoke-static {v4, v5, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    int-to-long v2, v3

    invoke-static {p2, p3, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    add-long/2addr p2, v0

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    const-string p3, "archive_end"

    invoke-virtual {p1, p3, p2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final r()Z
    .registers 2

    iget-object v0, p0, Lvg/v;->d:Ljava/lang/String;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final s()Z
    .registers 2

    iget-boolean v0, p0, Lvg/v;->b:Z

    return v0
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
    iget-object v2, v2, Log/a0$a;->e:Ljava/lang/String;

    if-eqz v2, :cond_16

    if-eqz v0, :cond_f

    goto :goto_10

    :cond_f
    move-object v0, v1

    :goto_10
    iget-object v0, v0, Log/a0$a;->h:Ljava/lang/String;

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method public final x()I
    .registers 2

    const/4 v0, 0x3

    return v0
.end method
