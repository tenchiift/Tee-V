###### Class vg.j (vg.j)
.class public final Lvg/j;
.super Lvg/x;


# virtual methods
.method public final G(Ljh/j;Lah/d5$a;)Ljava/util/List;
    .registers 19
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

    move-object/from16 v1, p0

    sget-object v0, Ldc/u;->a:Ldc/u;

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const-wide v3, 0x523b00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    if-eqz p1, :cond_11

    return-object v0

    :cond_11
    iget-object v3, v1, Lvg/x;->s:Ljava/lang/String;

    if-nez v3, :cond_1e

    const-wide v3, 0x523f00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_1e
    const/4 v4, 0x4

    const/4 v5, 0x0

    invoke-static {v4, v3, v5}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v3

    const-wide v6, 0x524b00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v6, 0x525400000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v6, 0x525800000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v6, v1, Log/m;->a:Log/a0$a;

    if-eqz v6, :cond_4a

    goto :goto_4b

    :cond_4a
    move-object v6, v5

    :goto_4b
    iget-object v6, v6, Log/a0$a;->f:Ljava/lang/String;

    invoke-virtual {v3, v6, v4}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v6, 0x525e00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v4, v1, Log/m;->a:Log/a0$a;

    if-eqz v4, :cond_5e

    goto :goto_5f

    :cond_5e
    move-object v4, v5

    :goto_5f
    iget-object v4, v4, Log/a0$a;->g:Ljava/lang/String;

    invoke-virtual {v3, v4, v2}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lcom/google/android/gms/internal/cast/h;

    const/4 v4, 0x2

    invoke-direct {v2, v4}, Lcom/google/android/gms/internal/cast/h;-><init>(I)V

    new-instance v6, Lkotlin/jvm/internal/a0;

    invoke-direct {v6}, Lkotlin/jvm/internal/a0;-><init>()V

    iput-object v0, v6, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :try_start_71
    sget-object v0, Lbg/f;->a:Lbg/f;

    iget-object v0, v3, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v13, Lag/f;

    invoke-direct {v13, v4, v6, v2}, Lag/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x3e

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v7 .. v14}, Lbg/f;->p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V
    :try_end_88
    .catch Ljava/io/IOException; {:try_start_71 .. :try_end_88} :catch_8b
    .catch Ljava/lang/Exception; {:try_start_71 .. :try_end_88} :catch_89

    goto :goto_90

    :catch_89
    move-exception v0

    goto :goto_8d

    :catch_8b
    nop

    goto :goto_90

    :goto_8d
    invoke-static {v0, v5}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_90
    new-instance v0, Ljh/j;

    sget-object v2, Lng/j;->f:Lng/j;

    invoke-direct {v0, v5, v2}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v2, v0, Ljh/j;->d:Lag/y;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v4, "vod-video"

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/4 v4, 0x1

    const/4 v7, 0x0

    if-nez v3, :cond_d8

    const v3, 0x7f130527

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_d8

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v10

    if-eqz v10, :cond_d0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    invoke-static {v9, v10}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    goto :goto_d4

    :cond_d0
    invoke-static {v9}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v9

    :goto_d4
    invoke-static {v8, v9, v3, v4}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    :cond_d8
    invoke-virtual {v0, v3}, Ljh/j;->k(Ljava/lang/String;)V

    const/16 v3, 0x22f

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, v0, Ljh/j;->g:Ljava/lang/Integer;

    const-string v3, "_bt"

    const-string v8, "root_vod"

    invoke-virtual {v0, v3, v8}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-array v3, v4, [Ljh/j;

    aput-object v0, v3, v7

    invoke-static {v3}, Ldc/l;->J([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v3

    iget-object v4, v6, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Iterable;

    new-instance v8, Ljava/util/ArrayList;

    invoke-static {v4}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_103
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_117

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcc/j;

    iget-object v9, v9, Lcc/j;->a:Ljava/lang/Object;

    check-cast v9, Ljh/j;

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_103

    :cond_117
    invoke-virtual {v2, v8}, Lag/y;->addAll(Ljava/util/Collection;)Z

    iget v4, v2, Lag/y;->b:I

    if-lez v4, :cond_120

    move-object v4, v2

    goto :goto_121

    :cond_120
    move-object v4, v5

    :goto_121
    if-eqz v4, :cond_1c0

    invoke-static {v4}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v2}, Lag/y;->clear()V

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_135
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1c0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljh/j;

    iget-object v10, v9, Ljh/j;->c:Lfg/c;

    invoke-virtual {v10}, Lfg/c;->g()Ljava/util/List;

    move-result-object v10

    if-eqz v10, :cond_156

    move-object v11, v10

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_153

    goto :goto_154

    :cond_153
    move-object v10, v5

    :goto_154
    if-nez v10, :cond_167

    :cond_156
    sget-object v10, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    const v11, 0x7f130074

    invoke-virtual {v10, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    :cond_167
    check-cast v10, Ljava/lang/Iterable;

    invoke-static {v10}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v10

    check-cast v10, Ljava/lang/Iterable;

    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const/4 v11, 0x0

    :goto_174
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_135

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v13, v11, 0x1

    if-ltz v11, :cond_1bc

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v14

    if-nez v14, :cond_18c

    move-object v14, v12

    goto :goto_194

    :cond_18c
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    :goto_194
    invoke-virtual {v8, v14}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    if-nez v15, :cond_1aa

    new-instance v15, Ljh/j;

    sget-object v7, Lng/j;->f:Lng/j;

    invoke-direct {v15, v0, v7}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v2, v15}, Lag/y;->add(Ljava/lang/Object;)Z

    invoke-virtual {v15, v12}, Ljh/j;->k(Ljava/lang/String;)V

    invoke-interface {v8, v14, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1aa
    check-cast v15, Ljh/j;

    if-nez v11, :cond_1b6

    iput-object v15, v9, Ljh/j;->a:Ljh/j;

    iget-object v7, v15, Ljh/j;->d:Lag/y;

    invoke-virtual {v7, v9}, Lag/y;->add(Ljava/lang/Object;)Z

    goto :goto_1b9

    :cond_1b6
    invoke-static {v15, v9}, Ljh/b0;->a(Ljh/j;Ljh/j;)V

    :goto_1b9
    move v11, v13

    const/4 v7, 0x0

    goto :goto_174

    :cond_1bc
    invoke-static {}, Ldc/l;->N()V

    throw v5

    :cond_1c0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v2, v6, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1cd
    :goto_1cd
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_20f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcc/j;

    iget-object v6, v4, Lcc/j;->a:Ljava/lang/Object;

    check-cast v6, Ljh/j;

    iget-object v4, v4, Lcc/j;->b:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_1cd

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_1eb

    move-object v7, v4

    goto :goto_1f3

    :cond_1eb
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    :goto_1f3
    invoke-virtual {v0, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_209

    new-instance v8, Ljh/j;

    sget-object v9, Lng/j;->f:Lng/j;

    invoke-direct {v8, v5, v9}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v8, v4}, Ljh/j;->k(Ljava/lang/String;)V

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v0, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_209
    check-cast v8, Ljh/j;

    invoke-static {v8, v6}, Ljh/b0;->a(Ljh/j;Ljh/j;)V

    goto :goto_1cd

    :cond_20f
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v7, 0x0

    :cond_219
    :goto_219
    if-ge v7, v2, :cond_230

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v7, v7, 0x1

    move-object v5, v4

    check-cast v5, Ljh/j;

    iget-object v5, v5, Ljh/j;->d:Lag/y;

    invoke-virtual {v5}, Lag/y;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_219

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_219

    :cond_230
    return-object v0
.end method

.method public final J()I
    .registers 2

    const/4 v0, 0x2

    return v0
.end method

.method public final N()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-wide v0, 0x516100000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x516c00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v3, 0x517f00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x519300000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v3, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final O()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final R()Landroid/net/Uri;
    .registers 7

    const-wide v0, 0x51a900000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    const/4 v3, 0x0

    invoke-static {v1, v0, v3}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v0

    const-wide v4, 0x51b500000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v4, 0x51be00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v4, 0x51c100000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Log/m;->a:Log/a0$a;

    if-eqz v4, :cond_37

    goto :goto_38

    :cond_37
    move-object v4, v3

    :goto_38
    iget-object v4, v4, Log/a0$a;->f:Ljava/lang/String;

    invoke-virtual {v0, v4, v1}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v4, 0x51ca00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Log/m;->a:Log/a0$a;

    if-eqz v4, :cond_4b

    goto :goto_4c

    :cond_4b
    move-object v4, v3

    :goto_4c
    iget-object v4, v4, Log/a0$a;->g:Ljava/lang/String;

    invoke-virtual {v0, v4, v1}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v4, 0x51d300000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Log/m;->a:Log/a0$a;

    if-eqz v4, :cond_5f

    goto :goto_60

    :cond_5f
    move-object v4, v3

    :goto_60
    iget-object v4, v4, Log/a0$a;->f:Ljava/lang/String;

    invoke-virtual {v0, v4, v1}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v4, 0x51d900000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Log/m;->a:Log/a0$a;

    if-eqz v2, :cond_73

    move-object v3, v2

    :cond_73
    iget-object v2, v3, Log/a0$a;->g:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public final S(Lng/e;Ljava/util/Map;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lng/e;",
            "Ljava/util/Map<",
            "Lfh/g$b;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    const-wide v0, 0x51e200000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x51e500000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p1, Lng/e;->d:Ljava/lang/String;

    if-nez v0, :cond_82

    iget-object v0, p1, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1f

    goto :goto_37

    :cond_1f
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const-wide v3, 0x51ea00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x51fa00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_37
    const-wide v3, 0x520b00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-static {v0, v1, v3}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_77

    iget-object v0, p1, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_50

    goto :goto_68

    :cond_50
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const-wide v4, 0x521100000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x522100000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_68
    const-wide v4, 0x523200000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v3}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_82

    :cond_77
    iget-object v0, p1, Lng/e;->c:Ljava/lang/String;

    const/16 v1, 0x20

    invoke-static {v1, v0, v0}, Lxc/n;->j0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lng/e;->x(Ljava/lang/String;)V

    :cond_82
    invoke-super {p0, p1, p2}, Lvg/x;->S(Lng/e;Ljava/util/Map;)Z

    move-result p1

    return p1
.end method

.method public final n()Z
    .registers 2

    const/4 v0, 0x1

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
