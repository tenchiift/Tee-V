###### Class vg.r0 (vg.r0)
.class public final Lvg/r0;
.super Log/m;


# instance fields
.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Log/m;-><init>()V

    iput-object p1, p0, Lvg/r0;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final F()Ljava/util/List;
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lng/e;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    invoke-virtual {v1}, Log/m;->t()Z

    move-result v0

    sget-object v2, Ldc/u;->a:Ldc/u;

    if-nez v0, :cond_c

    goto/16 :goto_c4

    :cond_c
    iget-object v0, v1, Log/m;->a:Log/a0$a;

    const/4 v3, 0x0

    if-eqz v0, :cond_12

    goto :goto_13

    :cond_12
    move-object v0, v3

    :goto_13
    iget-object v0, v0, Log/a0$a;->h:Ljava/lang/String;

    if-nez v0, :cond_19

    goto/16 :goto_c4

    :cond_19
    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x6

    sget-object v8, Lxa/k;->a:[Ljava/lang/String;

    iget-object v9, v1, Lvg/r0;->b:Ljava/lang/String;

    if-eqz v9, :cond_60

    const-string v10, "http://api."

    invoke-virtual {v10, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9, v3}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v7

    const-wide v9, 0x4f6700000000L

    invoke-static {v9, v10, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcc/j;

    invoke-direct {v10, v9, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v11, 0x4f6b00000000L

    invoke-static {v11, v12, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v11, 0x4f7000000000L

    invoke-static {v11, v12, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v11, Lcc/j;

    invoke-direct {v11, v0, v9}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v0, v4, [Lcc/j;

    aput-object v10, v0, v6

    aput-object v11, v0, v5

    invoke-static {v0}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {v7, v0}, Lag/c0;->b(Ljava/util/Map;)V

    goto :goto_9f

    :cond_60
    const-wide v9, 0x4f7400000000L

    invoke-static {v9, v10, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9, v3}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v7

    const-wide v9, 0x4f9300000000L

    invoke-static {v9, v10, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcc/j;

    invoke-direct {v10, v9, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v11, 0x4f9700000000L

    invoke-static {v11, v12, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v11, 0x4f9f00000000L

    invoke-static {v11, v12, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v11, Lcc/j;

    invoke-direct {v11, v0, v9}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v0, v4, [Lcc/j;

    aput-object v10, v0, v6

    aput-object v11, v0, v5

    invoke-static {v0}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {v7, v0}, Lag/c0;->b(Ljava/util/Map;)V

    :goto_9f
    :try_start_9f
    new-instance v0, Ljava/util/ArrayList;

    const/16 v4, 0x1f4

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    const-wide v9, 0x4fa300000000L

    invoke-static {v9, v10, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v9, Lbg/f;->a:Lbg/f;

    iget-object v7, v7, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v7}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v7

    const/16 v9, 0x3e

    invoke-static {v7, v3, v3, v9}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_c5

    :goto_c4
    return-object v2

    :cond_c5
    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9, v7}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v7

    :goto_ce
    if-ge v6, v7, :cond_18c

    invoke-virtual {v9, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    const-wide v11, 0x4fac00000000L

    invoke-static {v11, v12, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x4faf00000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    const-wide v12, 0x4fb700000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-wide v13, 0x4fbc00000000L

    invoke-static {v13, v14, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-wide v14, 0x4fc500000000L

    invoke-static {v14, v15, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v16, v4

    const-wide v3, 0x4fc900000000L

    invoke-static {v3, v4, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_124
    .catch Ljava/lang/Exception; {:try_start_9f .. :try_end_124} :catch_189

    move-object v4, v2

    const-wide v1, 0x4fcd00000000L

    :try_start_12a
    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x4fcf00000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17e

    if-nez v13, :cond_144

    move-object v13, v5

    :cond_144
    move-object/from16 v1, v16

    invoke-virtual {v1, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lng/c;

    if-nez v2, :cond_16c

    sget-object v2, Lng/d;->f:Lng/d$a;

    invoke-static {v2, v13}, Lng/d$a;->b(Lng/d$a;Ljava/lang/String;)Lng/d;

    move-result-object v2

    if-eqz v2, :cond_162

    new-instance v3, Lng/c;

    iget-object v2, v2, Lng/d;->a:Log/i;

    invoke-direct {v3, v2, v13, v13}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    move-object v2, v3

    goto :goto_169

    :catch_15f
    move-exception v0

    :goto_160
    const/4 v15, 0x0

    goto :goto_18d

    :cond_162
    new-instance v2, Lng/c;

    sget-object v3, Log/i;->e:Log/i;

    invoke-direct {v2, v3, v13, v13}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    :goto_169
    invoke-virtual {v1, v13, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_16c
    new-instance v3, Lng/e;

    invoke-direct {v3}, Lng/e;-><init>()V

    invoke-virtual {v3, v11, v12}, Lng/e;->w(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v12, v3, Lng/e;->c:Ljava/lang/String;

    iput-object v2, v3, Lng/e;->f:Lng/c;

    iput-object v14, v3, Lng/e;->g:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_17d
    .catch Ljava/lang/Exception; {:try_start_12a .. :try_end_17d} :catch_15f

    goto :goto_180

    :cond_17e
    move-object/from16 v1, v16

    :goto_180
    add-int/lit8 v6, v6, 0x1

    move-object v2, v4

    const/4 v3, 0x0

    move-object v4, v1

    move-object/from16 v1, p0

    goto/16 :goto_ce

    :catch_189
    move-exception v0

    move-object v4, v2

    goto :goto_160

    :cond_18c
    return-object v0

    :goto_18d
    invoke-static {v0, v15}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-object v4
.end method

.method public final f(Lng/e;)Ljava/lang/String;
    .registers 5

    const-wide v0, 0x4fd100000000L    # 4.33587399967934E-310

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p1, Lng/e;->g:Ljava/lang/String;

    return-object p1
.end method
