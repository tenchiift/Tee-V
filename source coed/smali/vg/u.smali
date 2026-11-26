###### Class vg.u (vg.u)
.class public final Lvg/u;
.super Log/m;


# virtual methods
.method public final F()Ljava/util/List;
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lng/e;",
            ">;"
        }
    .end annotation

    sget-object v1, Ldc/u;->a:Ldc/u;

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const/4 v3, 0x0

    :try_start_5
    sget-object v0, Lbg/f;->a:Lbg/f;

    const-wide v4, 0x26f100000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0x3e

    invoke-static {v0, v3, v3, v4}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object v4
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_16} :catch_249

    if-nez v4, :cond_19

    goto :goto_24

    :cond_19
    :try_start_19
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONObject;->names()Lorg/json/JSONArray;

    move-result-object v5

    if-nez v5, :cond_25

    :goto_24
    return-object v1

    :cond_25
    new-instance v6, Ljava/util/ArrayList;

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    const/4 v9, 0x0

    :goto_33
    if-ge v9, v7, :cond_248

    invoke-virtual {v5, v9}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    if-nez v10, :cond_48

    move-object/from16 v18, v0

    move/from16 v16, v9

    const/4 v15, 0x0

    move-object v9, v1

    move-object v1, v4

    goto/16 :goto_22a

    :cond_48
    new-instance v11, Lng/e;

    invoke-direct {v11}, Lng/e;-><init>()V

    const-wide v12, 0x271100000000L

    invoke-static {v12, v13, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v13, p0

    iget-object v14, v13, Log/m;->a:Log/a0$a;

    if-eqz v14, :cond_61

    goto :goto_62

    :cond_61
    move-object v14, v3

    :goto_62
    iget-wide v14, v14, Log/a0$a;->b:J
    :try_end_64
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_64} :catch_243

    const-wide v16, 0x178deca7ee0L

    cmp-long v18, v14, v16

    if-gez v18, :cond_8f

    const-wide v14, 0x271700000000L

    :try_start_72
    invoke-static {v14, v15, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move/from16 v16, v9

    const-wide v8, 0x272400000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v11, v12, v14}, Lng/e;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_87
    .catch Ljava/lang/Exception; {:try_start_72 .. :try_end_87} :catch_8a

    move-object v14, v3

    move-object v9, v4

    goto :goto_ab

    :catch_8a
    move-exception v0

    move-object v9, v1

    move-object v3, v4

    goto/16 :goto_24c

    :cond_8f
    move/from16 v16, v9

    const-wide v8, 0x273300000000L

    :try_start_96
    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8
    :try_end_9e
    .catch Ljava/lang/Exception; {:try_start_96 .. :try_end_9e} :catch_243

    move-object v9, v4

    const-wide v3, 0x274000000000L

    :try_start_a4
    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v14, 0x0

    invoke-virtual {v11, v14, v8}, Lng/e;->w(Ljava/lang/String;Ljava/lang/String;)V

    :goto_ab
    iput-object v12, v11, Lng/e;->b:Ljava/lang/String;

    iput-object v12, v11, Lng/e;->h:Ljava/lang/String;

    const-wide v3, 0x274f00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v14, 0x275c00000000L

    invoke-static {v14, v15, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object v3, v11, Lng/e;->c:Ljava/lang/String;

    const-wide v14, 0x276b00000000L

    invoke-static {v14, v15, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "http://myott.tv/images/"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_e4
    .catch Ljava/lang/Exception; {:try_start_a4 .. :try_end_e4} :catch_23b

    if-eqz v3, :cond_10f

    :try_start_e6
    invoke-static {v3}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_ed

    goto :goto_10f

    :cond_ed
    const-string v12, "://"

    const/4 v15, 0x0

    invoke-static {v3, v12, v15}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-nez v4, :cond_f7

    goto :goto_10f

    :cond_f7
    const-string v4, "http"

    invoke-static {v3, v4, v15}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_100

    goto :goto_10f

    :cond_100
    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_107

    goto :goto_10f

    :cond_107
    iput-object v3, v11, Lng/e;->e:Ljava/lang/String;
    :try_end_109
    .catch Ljava/lang/Exception; {:try_start_e6 .. :try_end_109} :catch_10a

    goto :goto_10f

    :catch_10a
    move-exception v0

    move-object v3, v9

    move-object v9, v1

    goto/16 :goto_24c

    :cond_10f
    :goto_10f
    const-wide v3, 0x276f00000000L

    :try_start_114
    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    new-instance v4, Lng/c;

    sget-object v12, Log/i;->e:Log/i;
    :try_end_120
    .catch Ljava/lang/Exception; {:try_start_114 .. :try_end_120} :catch_23b

    move-object v14, v9

    const-wide v8, 0x277800000000L

    :try_start_126
    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8
    :try_end_12e
    .catch Ljava/lang/Exception; {:try_start_126 .. :try_end_12e} :catch_238

    move-object/from16 v18, v0

    move-object v9, v1

    const-wide v0, 0x277e00000000L

    :try_start_136
    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x278d00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_146
    .catch Ljava/lang/Exception; {:try_start_136 .. :try_end_146} :catch_234

    move-object v1, v14

    const-wide v13, 0x279200000000L

    :try_start_14c
    invoke-static {v13, v14, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {v4, v12, v8, v0}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v4, v11, Lng/e;->f:Lng/c;

    iget-object v0, v4, Lng/c;->c:Ljava/lang/String;

    if-eqz v0, :cond_210

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v3

    packed-switch v3, :pswitch_data_272

    goto/16 :goto_210

    :pswitch_161
    const-wide v13, 0x27b100000000L

    invoke-static {v13, v14, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_172

    goto/16 :goto_210

    :cond_172
    sget-object v12, Log/i;->m:Log/i;

    goto/16 :goto_210

    :catch_176
    move-exception v0

    :goto_177
    move-object v3, v1

    goto/16 :goto_24c

    :pswitch_17a
    const-wide v13, 0x27af00000000L

    invoke-static {v13, v14, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18b

    goto/16 :goto_210

    :cond_18b
    sget-object v12, Log/i;->l:Log/i;

    goto/16 :goto_210

    :pswitch_18f
    const-wide v13, 0x27ad00000000L

    invoke-static {v13, v14, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a0

    goto/16 :goto_210

    :cond_1a0
    sget-object v12, Log/i;->i:Log/i;

    goto/16 :goto_210

    :pswitch_1a4
    const-wide v13, 0x27ab00000000L

    invoke-static {v13, v14, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b4

    goto :goto_210

    :cond_1b4
    sget-object v12, Log/i;->h:Log/i;

    goto :goto_210

    :pswitch_1b7
    const-wide v13, 0x27a900000000L

    invoke-static {v13, v14, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_210

    :pswitch_1c5
    const-wide v13, 0x27a700000000L

    invoke-static {v13, v14, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d5

    goto :goto_210

    :cond_1d5
    sget-object v12, Log/i;->g:Log/i;

    goto :goto_210

    :pswitch_1d8
    const-wide v13, 0x27a500000000L

    invoke-static {v13, v14, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e8

    goto :goto_210

    :cond_1e8
    sget-object v12, Log/i;->f:Log/i;

    goto :goto_210

    :pswitch_1eb
    const-wide v13, 0x27a300000000L

    invoke-static {v13, v14, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1fb

    goto :goto_210

    :cond_1fb
    sget-object v12, Log/i;->j:Log/i;

    goto :goto_210

    :pswitch_1fe
    const-wide v13, 0x27a100000000L

    invoke-static {v13, v14, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20e

    goto :goto_210

    :cond_20e
    sget-object v12, Log/i;->k:Log/i;

    :cond_210
    :goto_210
    iput-object v12, v4, Lng/c;->a:Log/i;

    const-wide v3, 0x27b300000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v15, 0x0

    invoke-virtual {v10, v0, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_224

    const/4 v4, 0x1

    goto :goto_225

    :cond_224
    const/4 v4, 0x0

    :goto_225
    iput-boolean v4, v11, Lng/e;->k:Z

    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_22a
    .catch Ljava/lang/Exception; {:try_start_14c .. :try_end_22a} :catch_176

    :goto_22a
    add-int/lit8 v0, v16, 0x1

    move-object v4, v1

    move-object v1, v9

    const/4 v3, 0x0

    move v9, v0

    move-object/from16 v0, v18

    goto/16 :goto_33

    :catch_234
    move-exception v0

    :goto_235
    move-object v1, v14

    goto/16 :goto_177

    :catch_238
    move-exception v0

    move-object v9, v1

    goto :goto_235

    :catch_23b
    move-exception v0

    move-object/from16 v19, v9

    move-object v9, v1

    move-object/from16 v1, v19

    goto/16 :goto_177

    :catch_243
    move-exception v0

    move-object v9, v1

    move-object v1, v4

    goto/16 :goto_177

    :cond_248
    return-object v6

    :catch_249
    move-exception v0

    move-object v9, v1

    const/4 v3, 0x0

    :goto_24c
    const-wide v4, 0x27b700000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " with json "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v9

    nop

    :pswitch_data_272
    .packed-switch 0x31
        :pswitch_1fe
        :pswitch_1eb
        :pswitch_1d8
        :pswitch_1c5
        :pswitch_1b7
        :pswitch_1a4
        :pswitch_18f
        :pswitch_17a
        :pswitch_161
    .end packed-switch
.end method

.method public final J()I
    .registers 2

    const/4 v0, 0x3

    return v0
.end method

.method public final d()D
    .registers 3

    const-wide/high16 v0, 0x4065000000000000L    # 168.0

    return-wide v0
.end method

.method public final f(Lng/e;)Ljava/lang/String;
    .registers 6

    const-wide v0, 0x27cd00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_f

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    iget-object v0, v0, Log/a0$a;->h:Ljava/lang/String;

    iget-object p1, p1, Lng/e;->b:Ljava/lang/String;

    const-string v1, "/"

    const-string v2, ".m3u8"

    const-string v3, "http://myott.tv/stream/"

    invoke-static {v3, v0, v1, p1, v2}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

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

    const-wide v0, 0x27d500000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x27db00000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final m(Lng/e;Lng/h;I)Ljava/lang/String;
    .registers 12

    const-wide v0, 0x27c000000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x27c800000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget v0, p2, Lng/h;->c:I

    int-to-long v0, v0

    int-to-long v2, p3

    add-long/2addr v0, v2

    invoke-virtual {p2}, Lng/h;->v()J

    move-result-wide p2

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    const-string v4, "/"

    const-string v5, "http://myott.tv/stream/"

    const/4 v6, 0x0

    cmp-long v7, p2, v2

    if-gez v7, :cond_44

    iget-object p2, p0, Log/m;->a:Log/a0$a;

    if-eqz p2, :cond_32

    move-object v6, p2

    :cond_32
    iget-object p2, v6, Log/a0$a;->h:Ljava/lang/String;

    iget-object p1, p1, Lng/e;->b:Ljava/lang/String;

    const-string p3, ".m3u8?archive="

    invoke-static {v5, p2, v4, p1, p3}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_44
    iget-object p2, p0, Log/m;->a:Log/a0$a;

    if-eqz p2, :cond_49

    move-object v6, p2

    :cond_49
    iget-object p2, v6, Log/a0$a;->h:Ljava/lang/String;

    iget-object p1, p1, Lng/e;->b:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v2, v6

    const/16 p3, 0x3e8

    int-to-long v6, p3

    div-long/2addr v2, v6

    long-to-int p3, v2

    const-string v2, ".m3u8?timeshift="

    invoke-static {v5, p2, v4, p1, v2}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, "&timenow="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final s()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
