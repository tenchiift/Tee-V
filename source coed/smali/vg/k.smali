###### Class vg.k (vg.k)
.class public final Lvg/k;
.super Log/m;


# instance fields
.field public final b:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Log/m;-><init>()V

    const/16 v0, 0xa

    iput v0, p0, Lvg/k;->b:I

    return-void
.end method

.method public static N(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .registers 6

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    if-eqz p2, :cond_e

    const-wide v1, 0x24a600000000L

    :goto_9
    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_14

    :cond_e
    const-wide v1, 0x24a800000000L

    goto :goto_9

    :goto_14
    if-eqz p0, :cond_1d

    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_26

    :cond_1d
    const-wide v1, 0x24a900000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_26
    const-string v0, "://"

    const-string v1, "goodgame.ru"

    const-string v2, "http"

    invoke-static {v2, p2, v0, p0, v1}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static O(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    and-int/lit8 v0, p0, 0x2

    if-eqz v0, :cond_5

    const/4 p1, 0x0

    :cond_5
    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_14

    const-wide v0, 0x24aa00000000L    # 1.9917052494E-310

    sget-object p0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :cond_14
    const/4 p0, 0x1

    invoke-static {p1, p2, p0}, Lvg/k;->N(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static P(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_35

    const-wide v0, 0x266800000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1f

    const-string v0, "http:"

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1f
    const-wide v3, 0x266b00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_34

    const-string v0, "http://goodgame.ru"

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_34
    return-object p0

    :cond_35
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public final F()Ljava/util/List;
    .registers 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lng/e;",
            ">;"
        }
    .end annotation

    new-instance v1, Ljava/util/HashMap;

    const/16 v0, 0xa

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    new-instance v2, Ljava/util/LinkedHashMap;

    const/16 v0, 0x64

    invoke-direct {v2, v0}, Ljava/util/LinkedHashMap;-><init>(I)V

    new-instance v0, Luc/f;

    const/4 v3, 0x1

    const/4 v4, 0x4

    invoke-direct {v0, v3, v4, v3}, Luc/d;-><init>(III)V

    invoke-virtual {v0}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_19
    move-object v0, v5

    check-cast v0, Luc/e;

    iget-boolean v0, v0, Luc/e;->c:Z

    if-eqz v0, :cond_6a4

    move-object v0, v5

    check-cast v0, Luc/e;

    invoke-virtual {v0}, Luc/e;->nextInt()I

    move-result v0

    const/16 v6, 0x8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v7, "/v2/streams?page="

    const/4 v8, 0x0

    :try_start_30
    sget-object v9, Lkg/g3;->i:Lkg/g3$a;
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_32} :catch_68d

    :try_start_32
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->j()Z

    move-result v9
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_39} :catch_693

    sget-object v10, Lxa/k;->a:[Ljava/lang/String;

    if-eqz v9, :cond_68

    :try_start_3d
    sget-object v9, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v9, :cond_46

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    goto :goto_52

    :cond_46
    sget-object v9, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v9, v3}, Lkg/g3;->l(Z)Z

    move-result v9

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    sput-object v11, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_52
    if-eqz v9, :cond_55

    goto :goto_68

    :cond_55
    const-wide v11, 0x24ad00000000L

    invoke-static {v11, v12, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_5e} :catch_5f

    goto :goto_71

    :catch_5f
    move-exception v0

    move-object v3, v1

    move-object v14, v2

    move-object/from16 v21, v5

    move-object v1, v8

    :goto_65
    const/4 v7, 0x4

    goto/16 :goto_699

    :cond_68
    :goto_68
    const-wide v11, 0x24ab00000000L

    :try_start_6d
    invoke-static {v11, v12, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :goto_71
    sget-object v11, Lbg/f;->a:Lbg/f;

    const-wide v11, 0x24af00000000L

    invoke-static {v11, v12, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "&adult="

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x0

    invoke-static {v11, v7, v9}, Lvg/k;->N(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v7

    const-wide v11, 0x24b400000000L

    invoke-static {v11, v12, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x24bb00000000L

    invoke-static {v12, v13, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v11

    const/16 v12, 0x3c

    invoke-static {v7, v11, v8, v12}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7
    :try_end_b5
    .catch Ljava/lang/Exception; {:try_start_6d .. :try_end_b5} :catch_68d

    if-eqz v7, :cond_c9

    const-wide v11, 0x24cc00000000L

    :try_start_bc
    invoke-static {v11, v12, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v7, v11, v9}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v11
    :try_end_c4
    .catch Ljava/lang/Exception; {:try_start_bc .. :try_end_c4} :catch_5f

    if-nez v11, :cond_c7

    goto :goto_c9

    :cond_c7
    move-object v12, v1

    goto :goto_131

    :cond_c9
    :goto_c9
    const-wide v11, 0x24ce00000000L    # 1.9993444342475E-310

    :try_start_ce
    invoke-static {v11, v12, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v11, 0x2

    invoke-static {v11, v8, v7}, Lvg/k;->O(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-wide v12, 0x24e600000000L

    invoke-static {v12, v13, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-wide v13, 0x24ea00000000L

    invoke-static {v13, v14, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13
    :try_end_e9
    .catch Ljava/lang/Exception; {:try_start_ce .. :try_end_e9} :catch_68d

    :try_start_e9
    new-instance v14, Lcc/j;

    invoke-direct {v14, v12, v13}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_ee
    .catch Ljava/lang/Exception; {:try_start_e9 .. :try_end_ee} :catch_693

    const-wide v12, 0x24f200000000L

    :try_start_f3
    invoke-static {v12, v13, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0
    :try_end_fb
    .catch Ljava/lang/Exception; {:try_start_f3 .. :try_end_fb} :catch_68d

    :try_start_fb
    new-instance v13, Lcc/j;

    invoke-direct {v13, v12, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_100
    .catch Ljava/lang/Exception; {:try_start_fb .. :try_end_100} :catch_693

    const/4 v0, 0x2

    const-wide v11, 0x24f700000000L

    :try_start_106
    invoke-static {v11, v12, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11
    :try_end_10a
    .catch Ljava/lang/Exception; {:try_start_106 .. :try_end_10a} :catch_68d

    move-object v12, v1

    const/4 v15, 0x2

    const-wide v0, 0x24fe00000000L

    :try_start_111
    invoke-static {v0, v1, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_115
    .catch Ljava/lang/Exception; {:try_start_111 .. :try_end_115} :catch_682

    :try_start_115
    new-instance v1, Lcc/j;

    invoke-direct {v1, v11, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x3

    new-array v0, v0, [Lcc/j;

    aput-object v14, v0, v9

    aput-object v13, v0, v3

    aput-object v1, v0, v15
    :try_end_123
    .catch Ljava/lang/Exception; {:try_start_115 .. :try_end_123} :catch_687

    :try_start_123
    invoke-static {v0}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v0

    const/16 v1, 0x76

    invoke-static {v7, v8, v1, v0}, Lbg/f;->c(Ljava/lang/String;Ljava/lang/String;ILjava/util/Map;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :goto_131
    if-nez v7, :cond_13a

    :cond_133
    :goto_133
    move-object v14, v2

    move-object/from16 v21, v5

    move-object v3, v12

    const/4 v7, 0x4

    goto/16 :goto_69c

    :cond_13a
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-wide v13, 0x250100000000L

    invoke-static {v13, v14, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1
    :try_end_14c
    .catch Ljava/lang/Exception; {:try_start_123 .. :try_end_14c} :catch_682

    if-eqz v1, :cond_164

    const-wide v13, 0x250900000000L

    :try_start_153
    invoke-static {v13, v14, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_15b
    .catch Ljava/lang/Exception; {:try_start_153 .. :try_end_15b} :catch_15c

    goto :goto_191

    :catch_15c
    move-exception v0

    move-object v14, v2

    move-object/from16 v21, v5

    :goto_160
    move-object v1, v8

    move-object v3, v12

    goto/16 :goto_65

    :cond_164
    const-wide v13, 0x251100000000L

    :try_start_169
    invoke-static {v13, v14, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1
    :try_end_171
    .catch Ljava/lang/Exception; {:try_start_169 .. :try_end_171} :catch_682

    if-eqz v1, :cond_190

    const-wide v13, 0x251b00000000L

    :try_start_178
    invoke-static {v13, v14, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_190

    const-wide v13, 0x252500000000L

    invoke-static {v13, v14, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_18f
    .catch Ljava/lang/Exception; {:try_start_178 .. :try_end_18f} :catch_15c

    goto :goto_191

    :cond_190
    move-object v0, v8

    :goto_191
    if-nez v0, :cond_194

    goto :goto_133

    :cond_194
    :try_start_194
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v7, 0x0

    :goto_199
    if-ge v7, v1, :cond_133

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    const-wide v13, 0x252d00000000L

    invoke-static {v13, v14, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    const-wide v14, 0x253600000000L

    invoke-static {v14, v15, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v14
    :try_end_1b9
    .catch Ljava/lang/Exception; {:try_start_194 .. :try_end_1b9} :catch_682

    if-eqz v14, :cond_1c9

    const-wide v14, 0x254200000000L

    :try_start_1c0
    invoke-static {v14, v15, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    goto :goto_1f1

    :cond_1c9
    if-eqz v13, :cond_1f0

    const-wide v14, 0x254e00000000L

    invoke-static {v14, v15, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-nez v14, :cond_1f1

    const-wide v14, 0x255700000000L

    invoke-static {v14, v15, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14
    :try_end_1ef
    .catch Ljava/lang/Exception; {:try_start_1c0 .. :try_end_1ef} :catch_15c

    goto :goto_1f1

    :cond_1f0
    move-object v14, v8

    :cond_1f1
    :goto_1f1
    :try_start_1f1
    invoke-static {v14}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-nez v14, :cond_1f9

    goto/16 :goto_133

    :cond_1f9
    invoke-interface {v2, v14}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v15
    :try_end_1fd
    .catch Ljava/lang/Exception; {:try_start_1f1 .. :try_end_1fd} :catch_682

    if-nez v15, :cond_666

    move-object/from16 v21, v5

    const-wide v4, 0x255a00000000L

    :try_start_206
    invoke-static {v4, v5, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4
    :try_end_20e
    .catch Ljava/lang/Exception; {:try_start_206 .. :try_end_20e} :catch_662

    if-eqz v4, :cond_222

    const-wide v4, 0x255e00000000L

    :try_start_215
    invoke-static {v4, v5, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_21d
    .catch Ljava/lang/Exception; {:try_start_215 .. :try_end_21d} :catch_21e

    goto :goto_22f

    :catch_21e
    move-exception v0

    move-object v14, v2

    goto/16 :goto_160

    :cond_222
    const-wide v4, 0x256200000000L

    :try_start_227
    invoke-static {v4, v5, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_22f
    new-instance v5, Lng/e;

    invoke-direct {v5}, Lng/e;-><init>()V

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "goodgame-"

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8, v4}, Lng/e;->w(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v4, v5, Lng/e;->c:Ljava/lang/String;

    const-string v8, "ref"

    move-object/from16 v22, v4

    const-wide v3, 0x256800000000L

    invoke-static {v3, v4, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v8, v3}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-wide v3, 0x256c00000000L

    invoke-static {v3, v4, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_26f
    .catch Ljava/lang/Exception; {:try_start_227 .. :try_end_26f} :catch_662

    const-string v8, "http"

    const-wide/16 v17, 0x3e8

    const-string v15, "://"

    const-string v4, ".m3u8"

    const-string v9, "/hls/"

    if-eqz v3, :cond_41a

    move-object/from16 v23, v0

    move/from16 v24, v1

    const-wide v0, 0x257400000000L

    :try_start_284
    invoke-static {v0, v1, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v6

    move/from16 v25, v7

    const-wide v6, 0x257a00000000L

    invoke-static {v6, v7, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_2a0
    .catch Ljava/lang/Exception; {:try_start_284 .. :try_end_2a0} :catch_415

    if-eqz v6, :cond_2c8

    :try_start_2a2
    invoke-static {v6}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_2a9

    goto :goto_2c8

    :cond_2a9
    const/4 v7, 0x0

    invoke-static {v6, v15, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v13

    if-nez v13, :cond_2b1

    goto :goto_2c8

    :cond_2b1
    invoke-static {v6, v8, v7}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-nez v8, :cond_2b8

    goto :goto_2c8

    :cond_2b8
    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_2bf

    goto :goto_2c8

    :cond_2bf
    iput-object v6, v5, Lng/e;->e:Ljava/lang/String;
    :try_end_2c1
    .catch Ljava/lang/Exception; {:try_start_2a2 .. :try_end_2c1} :catch_2c2

    goto :goto_2c8

    :catch_2c2
    move-exception v0

    move-object v14, v2

    move-object v3, v12

    :goto_2c5
    const/4 v1, 0x0

    goto/16 :goto_65

    :cond_2c8
    :goto_2c8
    const-wide v6, 0x257e00000000L

    :try_start_2cd
    invoke-static {v6, v7, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v7, v22

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x258400000000L

    invoke-static {v7, v8, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v11, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7
    :try_end_2e8
    .catch Ljava/lang/Exception; {:try_start_2cd .. :try_end_2e8} :catch_415

    move-object/from16 v22, v12

    const-wide v12, 0x259600000000L

    :try_start_2ef
    invoke-static {v12, v13, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2fa

    goto :goto_2fb

    :cond_2fa
    const/4 v7, 0x0

    :goto_2fb
    if-nez v7, :cond_315

    sget-object v7, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v12, Lag/g0;->a:J

    add-long/2addr v7, v12

    const/16 v12, 0x3e8

    int-to-long v12, v12

    div-long/2addr v7, v12

    long-to-int v8, v7

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_315

    :catch_310
    move-exception v0

    :goto_311
    move-object v14, v2

    :goto_312
    move-object/from16 v3, v22

    goto :goto_2c5

    :cond_315
    :goto_315
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    int-to-long v7, v7

    mul-long v16, v7, v17

    const-wide v7, 0x259800000000L

    invoke-static {v7, v8, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_33b

    invoke-static {v7}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :cond_33b
    new-instance v15, Lfg/c;

    sget-object v8, Lag/g0;->c:Lcc/n;

    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v12

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    sget-wide v26, Lag/g0;->a:J

    add-long v18, v18, v26

    add-long v18, v18, v12

    move-object/from16 v20, v14

    invoke-direct/range {v15 .. v20}, Lfg/c;-><init>(JJLjava/lang/String;)V

    move-object/from16 v12, v20

    iput-object v7, v15, Lfg/c;->b:Ljava/lang/String;

    iput-object v6, v15, Lfg/c;->a:Ljava/lang/String;
    :try_end_358
    .catch Ljava/lang/Exception; {:try_start_2ef .. :try_end_358} :catch_310

    if-eqz v0, :cond_380

    const-wide v6, 0x25a400000000L

    :try_start_35f
    invoke-static {v6, v7, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-static {v0, v6, v7}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6
    :try_end_368
    .catch Ljava/lang/Exception; {:try_start_35f .. :try_end_368} :catch_37d

    const/4 v14, 0x1

    if-ne v6, v14, :cond_381

    :try_start_36b
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "http:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_381

    :catch_37d
    move-exception v0

    const/4 v14, 0x1

    goto :goto_311

    :cond_380
    const/4 v14, 0x1

    :cond_381
    :goto_381
    iput-object v0, v15, Lfg/c;->p:Ljava/lang/String;

    const-wide v6, 0x25a700000000L

    invoke-static {v6, v7, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_396

    :cond_392
    move-object/from16 v16, v15

    const/4 v6, 0x0

    goto :goto_3d1

    :cond_396
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lez v6, :cond_392

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v7

    const/4 v8, 0x0

    :goto_3a6
    if-ge v8, v7, :cond_3cf

    invoke-virtual {v0, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    if-eqz v13, :cond_3c7

    move-object/from16 v16, v15

    const-wide v14, 0x25ad00000000L

    invoke-static {v14, v15, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_3c3

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    :cond_3c3
    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3c9

    :cond_3c7
    move-object/from16 v16, v15

    :goto_3c9
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v15, v16

    const/4 v14, 0x1

    goto :goto_3a6

    :cond_3cf
    move-object/from16 v16, v15

    :goto_3d1
    invoke-static {v6}, Lhh/b;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    move-object/from16 v15, v16

    iput-object v0, v15, Lfg/c;->c:Ljava/util/List;

    invoke-static {v15}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v5, Lng/e;->q:Ljava/util/List;

    const-wide v6, 0x25b300000000L

    invoke-static {v6, v7, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x0

    const/4 v7, 0x4

    invoke-static {v7, v0, v6}, Lvg/k;->O(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v6, 0x25b700000000L

    invoke-static {v6, v7, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_410
    .catch Ljava/lang/Exception; {:try_start_36b .. :try_end_410} :catch_310

    move-object v6, v1

    move-object v14, v2

    :goto_412
    const/4 v7, 0x4

    goto/16 :goto_588

    :catch_415
    move-exception v0

    move-object/from16 v22, v12

    goto/16 :goto_311

    :cond_41a
    move-object/from16 v23, v0

    move/from16 v24, v1

    move/from16 v25, v7

    move-object/from16 v7, v22

    move-object/from16 v22, v12

    move-object v12, v14

    const-wide v0, 0x25c500000000L

    :try_start_42a
    invoke-static {v0, v1, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0
    :try_end_432
    .catch Ljava/lang/Exception; {:try_start_42a .. :try_end_432} :catch_65f

    if-eqz v0, :cond_563

    const-wide v0, 0x25cd00000000L

    :try_start_439
    invoke-static {v0, v1, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_441
    .catch Ljava/lang/Exception; {:try_start_439 .. :try_end_441} :catch_310

    if-eqz v13, :cond_455

    move-object v14, v2

    const-wide v1, 0x25d700000000L

    :try_start_449
    invoke-static {v1, v2, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_457

    :catch_452
    move-exception v0

    goto/16 :goto_312

    :cond_455
    move-object v14, v2

    const/4 v1, 0x0

    :goto_457
    invoke-static {v1}, Lvg/k;->P(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_47c

    invoke-static {v1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_464

    goto :goto_47c

    :cond_464
    const/4 v2, 0x0

    invoke-static {v1, v15, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v13

    if-nez v13, :cond_46c

    goto :goto_47c

    :cond_46c
    invoke-static {v1, v8, v2}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-nez v8, :cond_473

    goto :goto_47c

    :cond_473
    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_47a

    goto :goto_47c

    :cond_47a
    iput-object v1, v5, Lng/e;->e:Ljava/lang/String;

    :cond_47c
    :goto_47c
    const-wide v1, 0x25de00000000L

    invoke-static {v1, v2, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v20, v12

    const-wide v12, 0x25e400000000L

    invoke-static {v12, v13, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_49f

    goto :goto_4a0

    :cond_49f
    const/4 v1, 0x0

    :goto_4a0
    if-nez v1, :cond_4b4

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v12, Lag/g0;->a:J

    add-long/2addr v1, v12

    const/16 v12, 0x3e8

    int-to-long v12, v12

    div-long/2addr v1, v12

    long-to-int v2, v1

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    :cond_4b4
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    int-to-long v1, v1

    mul-long v16, v1, v17

    new-instance v15, Lfg/c;

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v6}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sget-wide v18, Lag/g0;->a:J

    add-long v12, v12, v18

    add-long v18, v12, v1

    invoke-direct/range {v15 .. v20}, Lfg/c;-><init>(JJLjava/lang/String;)V

    move-object/from16 v12, v20

    if-eqz v0, :cond_4e2

    const-wide v1, 0x25e600000000L

    invoke-static {v1, v2, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4e3

    :cond_4e2
    const/4 v0, 0x0

    :goto_4e3
    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4fe

    const-wide v0, 0x25ec00000000L

    invoke-static {v0, v1, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x25f900000000L

    invoke-static {v1, v2, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :cond_4fe
    iput-object v0, v15, Lfg/c;->a:Ljava/lang/String;

    const-wide v0, 0x260800000000L

    invoke-static {v0, v1, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_524

    const-wide v0, 0x261000000000L

    invoke-static {v0, v1, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_524
    invoke-static {v0}, Lvg/k;->P(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v15, Lfg/c;->p:Ljava/lang/String;

    invoke-static {v15}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v5, Lng/e;->q:Ljava/util/List;

    const-wide v0, 0x261700000000L

    invoke-static {v0, v1, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v7, 0x4

    invoke-static {v7, v0, v1}, Lvg/k;->O(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x261b00000000L    # 2.0700068940866E-310

    invoke-static {v1, v2, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_561
    .catch Ljava/lang/Exception; {:try_start_449 .. :try_end_561} :catch_452

    goto/16 :goto_412

    :cond_563
    move-object v14, v2

    const-wide v0, 0x262500000000L

    :try_start_569
    invoke-static {v0, v1, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_56d
    .catch Ljava/lang/Exception; {:try_start_569 .. :try_end_56d} :catch_659

    const/4 v1, 0x0

    const/4 v7, 0x4

    :try_start_56f
    invoke-static {v7, v0, v1}, Lvg/k;->O(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_588
    iput-object v0, v5, Lng/e;->g:Ljava/lang/String;

    const-wide v0, 0x262900000000L

    invoke-static {v0, v1, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5b2

    const-wide v0, 0x262e00000000L

    invoke-static {v0, v1, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    goto :goto_5e8

    :catch_5ac
    move-exception v0

    move-object/from16 v3, v22

    :goto_5af
    const/4 v1, 0x0

    goto/16 :goto_699

    :cond_5b2
    if-eqz v3, :cond_5e6

    const-wide v0, 0x263300000000L

    invoke-static {v0, v1, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_5e6

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_5e6

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_5de

    const-wide v3, 0x263900000000L

    invoke-static {v3, v4, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5df

    :cond_5de
    const/4 v0, 0x0

    :goto_5df
    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5e8

    :goto_5e4
    const/4 v0, 0x0

    goto :goto_5e8

    :cond_5e6
    const/4 v2, 0x0

    goto :goto_5e4

    :goto_5e8
    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_61c

    if-eqz v0, :cond_61c

    const-wide v3, 0x263f00000000L

    invoke-static {v3, v4, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_601
    .catch Ljava/lang/Exception; {:try_start_56f .. :try_end_601} :catch_5ac

    if-nez v3, :cond_61c

    move-object/from16 v3, v22

    :try_start_605
    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_618

    new-instance v4, Lng/c;

    sget-object v8, Log/i;->n:Log/i;

    invoke-direct {v4, v8, v1, v0}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_618

    :catch_616
    move-exception v0

    goto :goto_5af

    :cond_618
    :goto_618
    move-object v0, v4

    check-cast v0, Lng/c;

    goto :goto_61f

    :cond_61c
    move-object/from16 v3, v22

    const/4 v0, 0x0

    :goto_61f
    if-nez v0, :cond_653

    const-wide v0, 0x264400000000L

    invoke-static {v0, v1, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_650

    new-instance v1, Lng/c;

    sget-object v4, Log/i;->e:Log/i;

    const-wide v8, 0x265000000000L

    invoke-static {v8, v9, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8
    :try_end_63d
    .catch Ljava/lang/Exception; {:try_start_605 .. :try_end_63d} :catch_616

    move-object/from16 v22, v3

    const-wide v2, 0x265c00000000L

    :try_start_644
    invoke-static {v2, v3, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v4, v8, v2}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_64b
    .catch Ljava/lang/Exception; {:try_start_644 .. :try_end_64b} :catch_5ac

    move-object/from16 v3, v22

    :try_start_64d
    invoke-virtual {v3, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_650
    move-object v0, v1

    check-cast v0, Lng/c;

    :cond_653
    iput-object v0, v5, Lng/e;->f:Lng/c;

    invoke-interface {v14, v12, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_658
    .catch Ljava/lang/Exception; {:try_start_64d .. :try_end_658} :catch_616

    goto :goto_671

    :catch_659
    move-exception v0

    :goto_65a
    move-object/from16 v3, v22

    :goto_65c
    const/4 v7, 0x4

    goto/16 :goto_5af

    :catch_65f
    move-exception v0

    move-object v14, v2

    goto :goto_65a

    :catch_662
    move-exception v0

    move-object v14, v2

    :goto_664
    move-object v3, v12

    goto :goto_65c

    :cond_666
    move-object/from16 v23, v0

    move/from16 v24, v1

    move-object v14, v2

    move-object/from16 v21, v5

    move/from16 v25, v7

    move-object v3, v12

    const/4 v7, 0x4

    :goto_671
    add-int/lit8 v0, v25, 0x1

    move v7, v0

    move-object v12, v3

    move-object v2, v14

    move-object/from16 v5, v21

    move-object/from16 v0, v23

    move/from16 v1, v24

    const/4 v3, 0x1

    const/4 v4, 0x4

    const/4 v8, 0x0

    const/4 v9, 0x0

    goto/16 :goto_199

    :catch_682
    move-exception v0

    move-object v14, v2

    move-object/from16 v21, v5

    goto :goto_664

    :catch_687
    move-exception v0

    move-object v14, v2

    move-object/from16 v21, v5

    move-object v3, v12

    goto :goto_65c

    :catch_68d
    move-exception v0

    move-object v3, v1

    move-object v14, v2

    move-object/from16 v21, v5

    goto :goto_65c

    :catch_693
    move-exception v0

    move-object v3, v1

    move-object v14, v2

    move-object/from16 v21, v5

    goto :goto_65c

    :goto_699
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_69c
    move-object v1, v3

    move-object v2, v14

    move-object/from16 v5, v21

    const/4 v3, 0x1

    const/4 v4, 0x4

    goto/16 :goto_19

    :cond_6a4
    move-object v14, v2

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {v14}, Ljava/util/Map;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v14}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6b6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6cc

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lng/e;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6b6

    :cond_6cc
    return-object v0
.end method

.method public final G(Ljh/j;Lah/d5$a;)Ljava/util/List;
    .registers 20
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

    const-wide v0, 0x267500000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v1, Luc/f;

    const/4 v3, 0x4

    const/4 v4, 0x1

    invoke-direct {v1, v4, v3, v4}, Luc/d;-><init>(III)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v1}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_23
    move-object v5, v1

    check-cast v5, Luc/e;

    iget-boolean v5, v5, Luc/e;->c:Z

    const/4 v6, 0x2

    const/4 v7, 0x0

    if-eqz v5, :cond_49

    move-object v5, v1

    check-cast v5, Luc/e;

    invoke-virtual {v5}, Luc/e;->nextInt()I

    move-result v5

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "/ajax/clips/?tab=clips.new&page="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v7, v5}, Lvg/k;->O(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_23

    :cond_49
    const-wide v8, 0x267900000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v7, v1}, Lvg/k;->O(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Ldc/s;->m0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_60
    if-ge v6, v3, :cond_1c6

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v6, v6, 0x1

    check-cast v8, Ljava/lang/String;

    sget-object v9, Lbg/f;->a:Lbg/f;

    const-wide v9, 0x269900000000L

    invoke-static {v9, v10, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-wide v10, 0x26a000000000L

    invoke-static {v10, v11, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v9

    const/16 v10, 0x3c

    invoke-static {v8, v9, v7, v10}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_1c6

    const-wide v9, 0x26b100000000L

    invoke-static {v9, v10, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9, v5}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-ne v9, v4, :cond_1c6

    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-wide v10, 0x26b300000000L

    invoke-static {v10, v11, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    if-eqz v8, :cond_1c3

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v9

    const/4 v10, 0x0

    :goto_b6
    if-ge v10, v9, :cond_1c3

    invoke-virtual {v8, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    const-wide v12, 0x26b800000000L

    invoke-static {v12, v13, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_d8

    :goto_cf
    move-object v15, v7

    move-object/from16 p2, v8

    move/from16 v16, v9

    const/4 v8, 0x1

    move v9, v6

    goto/16 :goto_1b7

    :cond_d8
    const-wide v13, 0x26be00000000L

    invoke-static {v13, v14, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-wide v14, 0x26c300000000L

    invoke-static {v14, v15, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-nez v14, :cond_fd

    goto :goto_cf

    :cond_fd
    move-object/from16 p2, v8

    const-wide v7, 0x26cc00000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v11, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-wide v4, 0x26d300000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_134

    const-wide v4, 0x26dd00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_134
    move v5, v9

    const-wide v8, 0x26e500000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_14a

    move/from16 v16, v5

    move v9, v6

    const/4 v8, 0x1

    const/4 v15, 0x0

    goto :goto_1b7

    :cond_14a
    move/from16 v16, v5

    move v9, v6

    const-wide v5, 0x26e900000000L    # 2.1137200073805E-310

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v15, 0x0

    invoke-virtual {v11, v5, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v0, v14}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_17a

    new-instance v6, Ljh/j;

    sget-object v11, Lng/j;->f:Lng/j;

    const/4 v15, 0x0

    invoke-direct {v6, v15, v11}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v6, v14}, Ljh/j;->k(Ljava/lang/String;)V

    if-eqz v7, :cond_176

    iget-object v11, v6, Ljh/j;->c:Lfg/c;

    invoke-static {v7}, Lvg/k;->P(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v11, Lfg/c;->p:Ljava/lang/String;

    :cond_176
    invoke-interface {v0, v14, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_17b

    :cond_17a
    const/4 v15, 0x0

    :goto_17b
    check-cast v6, Ljh/j;

    new-instance v7, Ljh/j;

    sget-object v11, Lng/j;->g:Lng/j;

    invoke-direct {v7, v6, v11}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v7, v12}, Ljh/j;->k(Ljava/lang/String;)V

    if-eqz v13, :cond_191

    iget-object v11, v7, Ljh/j;->c:Lfg/c;

    invoke-static {v13}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v12

    iput-object v12, v11, Lfg/c;->c:Ljava/util/List;

    :cond_191
    iget-object v11, v7, Ljh/j;->c:Lfg/c;

    iput-object v4, v11, Lfg/c;->p:Ljava/lang/String;

    iput-object v8, v7, Ljh/j;->j:Ljava/lang/String;

    if-lez v5, :cond_1b1

    iput v5, v11, Lfg/c;->r:I

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    int-to-long v11, v5

    const-wide/16 v13, 0x3e8

    mul-long v11, v11, v13

    invoke-virtual {v4, v11, v12}, Ljava/util/Calendar;->setTimeInMillis(J)V

    iget-object v5, v7, Ljh/j;->c:Lfg/c;

    const/4 v8, 0x1

    invoke-virtual {v4, v8}, Ljava/util/Calendar;->get(I)I

    move-result v4

    iput v4, v5, Lfg/c;->f:I

    goto :goto_1b2

    :cond_1b1
    const/4 v8, 0x1

    :goto_1b2
    iget-object v4, v6, Ljh/j;->d:Lag/y;

    invoke-virtual {v4, v7}, Lag/y;->add(Ljava/lang/Object;)Z

    :goto_1b7
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v8, p2

    move v6, v9

    move-object v7, v15

    move/from16 v9, v16

    const/4 v4, 0x1

    const/4 v5, 0x0

    goto/16 :goto_b6

    :cond_1c3
    move v9, v6

    goto/16 :goto_60

    :cond_1c6
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Lvg/k$a;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-static {v0, v1}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final J()I
    .registers 2

    const/16 v0, 0x9

    return v0
.end method

.method public final e()I
    .registers 2

    iget v0, p0, Lvg/k;->b:I

    return v0
.end method

.method public final f(Lng/e;)Ljava/lang/String;
    .registers 5

    const-wide v0, 0x266d00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p1, Lng/e;->g:Ljava/lang/String;

    return-object p1
.end method

.method public final p(Lng/e;)Ljava/lang/String;
    .registers 4

    const-wide v0, 0x245700000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final t()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class vg.k.a (vg.k$a)
.class public final Lvg/k$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Ljh/j;

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget-object p1, p1, Lfg/c;->a:Ljava/lang/String;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    if-nez v0, :cond_f

    goto :goto_27

    :cond_f
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-wide v2, 0x3ef000000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-wide v2, 0x3f0000000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_27
    check-cast p2, Ljh/j;

    iget-object p2, p2, Ljh/j;->c:Lfg/c;

    iget-object p2, p2, Lfg/c;->a:Ljava/lang/String;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_34

    goto :goto_4c

    :cond_34
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-wide v2, 0x3f1100000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    const-wide v2, 0x3f2100000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_4c
    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method
