###### Class pg.p (pg.p)
.class public final Lpg/p;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcc/n;

.field public static final b:Lcc/n;

.field public static volatile c:D

.field public static volatile d:Ljava/lang/Integer;

.field public static volatile e:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lfh/e;

    const/16 v1, 0xb

    invoke-direct {v0, v1}, Lfh/e;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lpg/p;->a:Lcc/n;

    new-instance v0, Lah/w;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lah/w;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lpg/p;->b:Lcc/n;

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lng/e;Ljava/lang/String;Ljava/lang/String;Ljh/j;Log/i0;I)Lg6/a;
    .registers 45

    move-object/from16 v1, p2

    move/from16 v0, p8

    and-int/lit8 v2, v0, 0x8

    if-eqz v2, :cond_a

    const/4 v2, 0x0

    goto :goto_c

    :cond_a
    move-object/from16 v2, p3

    :goto_c
    and-int/lit8 v4, v0, 0x10

    if-eqz v4, :cond_12

    const/4 v4, 0x0

    goto :goto_14

    :cond_12
    move-object/from16 v4, p4

    :goto_14
    and-int/lit8 v5, v0, 0x20

    if-eqz v5, :cond_1a

    const/4 v5, 0x0

    goto :goto_1c

    :cond_1a
    move-object/from16 v5, p5

    :goto_1c
    and-int/lit8 v6, v0, 0x40

    if-eqz v6, :cond_22

    const/4 v6, 0x0

    goto :goto_24

    :cond_22
    move-object/from16 v6, p6

    :goto_24
    const/16 v7, 0x80

    and-int/2addr v0, v7

    if-eqz v0, :cond_2b

    const/4 v8, 0x0

    goto :goto_2d

    :cond_2b
    move-object/from16 v8, p7

    :goto_2d
    const-string v9, "ts"

    const-string v10, "hls"

    const-string v11, "d-d"

    const-string v12, "kid"

    const-string v13, "keys"

    const-string v14, "kty"

    const-string v15, "clearkey"

    const-string v7, "Referer"

    const-string v3, "d-t"

    move-object/from16 p4, v9

    const-string v9, "d-u"

    move-object/from16 p5, v10

    const-string v10, "d-k"

    sget-object v0, Lag/g0;->c:Lcc/n;

    if-nez p1, :cond_50

    const-string v0, ""

    :goto_4d
    move-object/from16 p6, v11

    goto :goto_53

    :cond_50
    move-object/from16 v0, p1

    goto :goto_4d

    :goto_53
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v11

    :try_start_57
    invoke-static {}, Ljava/net/CookieHandler;->getDefault()Ljava/net/CookieHandler;

    move-result-object v0

    sget-object v17, Lpg/p;->a:Lcc/n;
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_5d} :catch_73

    move-object/from16 p7, v8

    :try_start_5f
    invoke-virtual/range {v17 .. v17}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v0, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_77

    invoke-virtual/range {v17 .. v17}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/CookieHandler;

    invoke-static {v0}, Ljava/net/CookieHandler;->setDefault(Ljava/net/CookieHandler;)V
    :try_end_72
    .catch Ljava/lang/Exception; {:try_start_5f .. :try_end_72} :catch_75

    goto :goto_77

    :catch_73
    move-object/from16 p7, v8

    :catch_75
    sget-object v0, Lag/g0;->c:Lcc/n;

    :cond_77
    :goto_77
    invoke-static {v2}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v0

    if-nez v0, :cond_81

    invoke-static {v6}, Log/a0;->b(Ljh/j;)Log/m;

    move-result-object v0

    :cond_81
    move-object v8, v0

    new-instance v0, Lqg/c;

    invoke-direct {v0, v1}, Lqg/c;-><init>(Ljava/lang/String;)V

    move-object/from16 p1, v0

    const-string v0, "?"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_94

    move-object/from16 v0, p1

    goto :goto_95

    :cond_94
    const/4 v0, 0x0

    :goto_95
    if-eqz v0, :cond_9a

    iget-object v0, v0, Lqg/c;->a:Ljava/lang/String;

    goto :goto_9b

    :cond_9a
    const/4 v0, 0x0

    :goto_9b
    if-nez v0, :cond_a1

    invoke-static {v11, v8, v2, v6}, Lug/c;->a(Landroid/net/Uri;Log/m;Lng/e;Ljh/j;)Ljava/lang/String;

    move-result-object v0

    :cond_a1
    move-object v1, v0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sget-object v17, Lag/k;->a:Lcc/n;

    if-eqz v8, :cond_c7

    move-object/from16 p1, v11

    iget-object v11, v8, Log/m;->a:Log/a0$a;

    if-eqz v11, :cond_b2

    goto :goto_b3

    :cond_b2
    const/4 v11, 0x0

    :goto_b3
    if-eqz v11, :cond_c4

    iget-object v11, v11, Log/a0$a;->m:Lag/z;

    if-eqz v11, :cond_c4

    move-object/from16 v17, v1

    const-string v1, "http"

    invoke-virtual {v11, v1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_cc

    :cond_c4
    move-object/from16 v17, v1

    goto :goto_cb

    :cond_c7
    move-object/from16 v17, v1

    move-object/from16 p1, v11

    :goto_cb
    const/4 v1, 0x0

    :goto_cc
    invoke-static {v1}, Lag/k;->j(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    if-nez v5, :cond_de

    if-eqz v8, :cond_dc

    invoke-virtual {v8, v2}, Log/m;->j(Lng/e;)Ljava/lang/String;

    move-result-object v1

    goto :goto_df

    :cond_dc
    const/4 v1, 0x0

    goto :goto_df

    :cond_de
    move-object v1, v5

    :goto_df
    if-eqz v1, :cond_e4

    invoke-virtual {v0, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_e4
    invoke-static {v2, v6, v0}, Lpg/p;->b(Lng/e;Ljh/j;Ljava/util/HashMap;)V

    const-string v1, "ExoPlayerLib/2.15.1"

    invoke-static {v8, v4, v0, v2, v1}, Lqg/e;->a(Log/m;Ljava/lang/String;Ljava/util/HashMap;Lng/e;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getUserInfo()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_11d

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_11d

    const-string v11, "UTF-8"

    invoke-static {v4, v11}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v11, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v11}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    move-object/from16 v18, v8

    const/4 v8, 0x0

    invoke-static {v4, v8}, Landroid/util/Base64;->encode([BI)[B

    move-result-object v4

    new-instance v8, Ljava/lang/String;

    invoke-direct {v8, v4, v11}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v4, "Authorization"

    const-string v11, "Basic "

    invoke-virtual {v11, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v4, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11f

    :cond_11d
    move-object/from16 v18, v8

    :goto_11f
    new-instance v4, Lhh/t;

    const/4 v8, 0x4

    move-object/from16 v11, p0

    invoke-direct {v4, v11, v1, v0, v8}, Lhh/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    new-instance v8, Lcc/n;

    invoke-direct {v8, v4}, Lcc/n;-><init>(Lpc/a;)V

    new-instance v0, Lag/e0;

    const/16 v4, 0xc

    invoke-direct {v0, v4}, Lag/e0;-><init>(I)V

    new-instance v4, Lcc/n;

    invoke-direct {v4, v0}, Lcc/n;-><init>(Lpc/a;)V

    sget-object v0, Lkg/g3;->l0:Lkg/g3;

    const/4 v11, 0x1

    invoke-virtual {v0, v11}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    const-string v11, "compat"

    invoke-static {v0, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_149

    const/4 v11, 0x0

    goto :goto_157

    :cond_149
    const-string v11, "max"

    invoke-static {v0, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_156

    const/16 v0, 0x9

    const/16 v11, 0x9

    goto :goto_157

    :cond_156
    const/4 v11, 0x1

    :goto_157
    if-eqz v2, :cond_15f

    invoke-virtual {v2, v3}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_167

    :cond_15f
    if-eqz v6, :cond_166

    invoke-virtual {v6, v3}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_167

    :cond_166
    const/4 v0, 0x0

    :cond_167
    :goto_167
    if-eqz v2, :cond_177

    invoke-virtual {v2, v10}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    if-nez v19, :cond_170

    goto :goto_177

    :cond_170
    :goto_170
    move-object/from16 v35, v19

    move-object/from16 v19, v4

    move-object/from16 v4, v35

    goto :goto_181

    :cond_177
    :goto_177
    if-eqz v6, :cond_17e

    invoke-virtual {v6, v10}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    goto :goto_170

    :cond_17e
    move-object/from16 v19, v4

    const/4 v4, 0x0

    :goto_181
    if-eqz v2, :cond_18d

    invoke-virtual {v2, v9}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    if-nez v20, :cond_18a

    goto :goto_18d

    :cond_18a
    :goto_18a
    move-object/from16 v21, v8

    goto :goto_198

    :cond_18d
    :goto_18d
    if-eqz v6, :cond_194

    invoke-virtual {v6, v9}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    goto :goto_18a

    :cond_194
    move-object/from16 v21, v8

    const/16 v20, 0x0

    :goto_198
    sget-object v8, Lh5/a;->b:Ljava/util/concurrent/atomic/AtomicReference;

    move-object/from16 v22, v1

    const/4 v1, 0x0

    invoke-virtual {v8, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    if-nez v0, :cond_1b3

    if-nez v4, :cond_1b3

    if-nez v20, :cond_1b3

    sget-object v0, Lcom/google/android/exoplayer2/drm/e;->a:Lcom/google/android/exoplayer2/drm/e$a;

    move-object/from16 v33, v3

    move-object/from16 v32, v9

    move/from16 v34, v11

    move-object/from16 v31, v15

    const/4 v1, 0x0

    goto/16 :goto_5bc

    :cond_1b3
    if-nez v0, :cond_1ba

    sget-object v0, Lc5/f;->d:Ljava/util/UUID;

    :goto_1b7
    move-object/from16 v24, v0

    goto :goto_1e4

    :cond_1ba
    const-string v8, "widevine"

    const/4 v1, 0x0

    invoke-static {v0, v8, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-eqz v8, :cond_1c6

    sget-object v0, Lc5/f;->d:Ljava/util/UUID;

    goto :goto_1b7

    :cond_1c6
    invoke-static {v0, v15, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-eqz v8, :cond_1cf

    sget-object v0, Lc5/f;->c:Ljava/util/UUID;

    goto :goto_1b7

    :cond_1cf
    const-string v8, "playready"

    invoke-static {v0, v8, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_1da

    sget-object v0, Lc5/f;->e:Ljava/util/UUID;

    goto :goto_1b7

    :cond_1da
    if-nez v20, :cond_1e1

    if-eqz v4, :cond_1e1

    sget-object v0, Lc5/f;->c:Ljava/util/UUID;

    goto :goto_1b7

    :cond_1e1
    sget-object v0, Lc5/f;->d:Ljava/util/UUID;

    goto :goto_1b7

    :goto_1e4
    if-nez v20, :cond_1e8

    if-nez v4, :cond_1f3

    :cond_1e8
    move-object/from16 v33, v3

    move-object/from16 v32, v9

    move/from16 v34, v11

    move-object/from16 v31, v15

    const/4 v1, 0x0

    goto/16 :goto_4a5

    :cond_1f3
    const/16 v8, 0x7b

    :try_start_1f5
    invoke-static {v4, v8}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v0

    if-eqz v0, :cond_23e

    const/16 v8, 0x7d

    invoke-static {v4, v8}, Lxc/n;->B(Ljava/lang/String;C)Z

    move-result v0

    if-eqz v0, :cond_23e

    filled-new-array {v14, v13, v12}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    instance-of v8, v0, Ljava/util/Collection;

    if-eqz v8, :cond_227

    move-object v8, v0

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_227

    goto :goto_241

    :catch_21b
    move-exception v0

    move-object/from16 v33, v3

    move-object/from16 v32, v9

    move/from16 v34, v11

    move-object/from16 v31, v15

    :goto_224
    const/4 v1, 0x0

    goto/16 :goto_4a2

    :cond_227
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_22b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_241

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v4, v8, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-nez v8, :cond_22b

    :cond_23e
    const/16 v1, 0x3a

    goto :goto_253

    :cond_241
    :goto_241
    sget-object v0, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    :goto_247
    move-object v0, v1

    move-object/from16 v33, v3

    move-object/from16 v32, v9

    move/from16 v34, v11

    move-object/from16 v31, v15

    :goto_250
    const/4 v1, 0x0

    goto/16 :goto_4a6

    :goto_253
    invoke-static {v4, v1}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v0

    if-nez v0, :cond_260

    sget-object v0, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    goto :goto_247

    :cond_260
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const/16 v8, 0x7b

    invoke-static {v4, v8}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v1
    :try_end_26b
    .catch Ljava/lang/Exception; {:try_start_1f5 .. :try_end_26b} :catch_21b

    if-eqz v1, :cond_2d3

    :try_start_26d
    sget-object v1, Lag/k;->a:Lcc/n;

    invoke-static {v4}, Lag/k;->f(Ljava/lang/String;)Landroid/util/JsonReader;

    move-result-object v1
    :try_end_273
    .catch Ljava/lang/Exception; {:try_start_26d .. :try_end_273} :catch_2cf

    :try_start_273
    invoke-virtual {v1}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v4
    :try_end_277
    .catch Ljava/io/EOFException; {:try_start_273 .. :try_end_277} :catch_2b4
    .catchall {:try_start_273 .. :try_end_277} :catchall_2b0

    :try_start_277
    sget-object v8, Landroid/util/JsonToken;->BEGIN_OBJECT:Landroid/util/JsonToken;

    if-eq v4, v8, :cond_283

    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Landroid/util/JsonReader;->skipValue()V

    move-object/from16 v31, v15

    goto :goto_2b8

    :cond_283
    invoke-virtual {v1}, Landroid/util/JsonReader;->beginObject()V

    :goto_286
    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2aa

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v8
    :try_end_294
    .catchall {:try_start_277 .. :try_end_294} :catchall_2b0

    move-object/from16 v31, v15

    :try_start_296
    sget-object v15, Landroid/util/JsonToken;->NULL:Landroid/util/JsonToken;

    if-ne v8, v15, :cond_2a0

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextNull()V

    :goto_29d
    move-object/from16 v15, v31

    goto :goto_286

    :cond_2a0
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v4, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lcc/r;->a:Lcc/r;

    goto :goto_29d

    :cond_2aa
    move-object/from16 v31, v15

    invoke-virtual {v1}, Landroid/util/JsonReader;->endObject()V

    goto :goto_2b8

    :catchall_2b0
    move-exception v0

    move-object/from16 v31, v15

    goto :goto_2c8

    :catch_2b4
    move-object/from16 v31, v15

    sget-object v4, Lag/g0;->c:Lcc/n;

    :goto_2b8
    sget-object v4, Lcc/r;->a:Lcc/r;
    :try_end_2ba
    .catchall {:try_start_296 .. :try_end_2ba} :catchall_2c7

    :try_start_2ba
    invoke-virtual {v1}, Landroid/util/JsonReader;->close()V
    :try_end_2bd
    .catch Ljava/lang/Exception; {:try_start_2ba .. :try_end_2bd} :catch_2be

    goto :goto_302

    :catch_2be
    move-exception v0

    :goto_2bf
    move-object/from16 v33, v3

    move-object/from16 v32, v9

    :goto_2c3
    move/from16 v34, v11

    goto/16 :goto_224

    :catchall_2c7
    move-exception v0

    :goto_2c8
    move-object v4, v0

    :try_start_2c9
    throw v4
    :try_end_2ca
    .catchall {:try_start_2c9 .. :try_end_2ca} :catchall_2ca

    :catchall_2ca
    move-exception v0

    :try_start_2cb
    invoke-static {v1, v4}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_2cf
    .catch Ljava/lang/Exception; {:try_start_2cb .. :try_end_2cf} :catch_2be

    :catch_2cf
    move-exception v0

    move-object/from16 v31, v15

    goto :goto_2bf

    :cond_2d3
    move-object/from16 v31, v15

    const/4 v1, 0x1

    :try_start_2d6
    new-array v8, v1, [C

    const/16 v1, 0x2c

    const/4 v15, 0x0

    aput-char v1, v8, v15
    :try_end_2dd
    .catch Ljava/lang/Exception; {:try_start_2d6 .. :try_end_2dd} :catch_49b

    const/4 v1, 0x6

    :try_start_2de
    invoke-static {v4, v8, v1}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2e8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_302

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/16 v8, 0x3a

    invoke-static {v4, v8}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v15

    invoke-static {v8, v4, v4}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v15, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2e8

    :cond_302
    :goto_302
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "{\"keys\":["

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v8

    invoke-direct {v4, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_31a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_470

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/CharSequence;
    :try_end_32c
    .catch Ljava/lang/Exception; {:try_start_2de .. :try_end_32c} :catch_2be

    move-object/from16 v25, v8

    const/4 v8, 0x2

    :try_start_32f
    invoke-static {v8, v8}, Lb5/i;->a(II)V

    invoke-interface {v15}, Ljava/lang/CharSequence;->length()I

    move-result v8

    div-int/lit8 v26, v8, 0x2

    rem-int/lit8 v27, v8, 0x2
    :try_end_33a
    .catch Ljava/lang/Exception; {:try_start_32f .. :try_end_33a} :catch_469

    if-nez v27, :cond_341

    const/16 v27, 0x0

    :goto_33e
    move-object/from16 v28, v0

    goto :goto_344

    :cond_341
    const/16 v27, 0x1

    goto :goto_33e

    :goto_344
    add-int v0, v26, v27

    move-object/from16 v32, v9

    :try_start_348
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9, v0}, Ljava/util/ArrayList;-><init>(I)V
    :try_end_34d
    .catch Ljava/lang/Exception; {:try_start_348 .. :try_end_34d} :catch_464

    const/4 v0, 0x0

    :goto_34e
    if-ltz v0, :cond_374

    if-ge v0, v8, :cond_374

    move-object/from16 v33, v3

    add-int/lit8 v3, v0, 0x2

    if-ltz v3, :cond_35e

    if-le v3, v8, :cond_35b

    goto :goto_35e

    :cond_35b
    move/from16 v26, v3

    goto :goto_361

    :cond_35e
    :goto_35e
    move/from16 v26, v3

    move v3, v8

    :goto_361
    :try_start_361
    invoke-interface {v15, v0, v3}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_36c
    .catch Ljava/lang/Exception; {:try_start_361 .. :try_end_36c} :catch_371

    move/from16 v0, v26

    move-object/from16 v3, v33

    goto :goto_34e

    :catch_371
    move-exception v0

    goto/16 :goto_2c3

    :cond_374
    move-object/from16 v33, v3

    :try_start_376
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v9}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v8, 0x0

    :goto_384
    if-ge v8, v3, :cond_3ab

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v26

    add-int/lit8 v8, v8, 0x1

    const/16 v27, 0x10

    move-object/from16 v15, v26

    check-cast v15, Ljava/lang/String;

    invoke-static/range {v27 .. v27}, La4/c;->e(I)V

    move/from16 v26, v3

    const/16 v3, 0x10

    invoke-static {v15, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v3, v26

    goto :goto_384

    :catch_3a8
    move-exception v0

    goto/16 :goto_2c3

    :cond_3ab
    invoke-static {v0}, Ldc/s;->u0(Ljava/util/ArrayList;)[B

    move-result-object v0

    const/16 v3, 0xb

    invoke-static {v0, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    invoke-interface/range {v25 .. v25}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;
    :try_end_3bb
    .catch Ljava/lang/Exception; {:try_start_376 .. :try_end_3bb} :catch_3a8

    const/4 v8, 0x2

    :try_start_3bc
    invoke-static {v8, v8}, Lb5/i;->a(II)V

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v8

    div-int/lit8 v9, v8, 0x2

    rem-int/lit8 v15, v8, 0x2

    if-nez v15, :cond_3cb

    const/4 v15, 0x0

    goto :goto_3cc

    :cond_3cb
    const/4 v15, 0x1

    :goto_3cc
    add-int/2addr v9, v15

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15, v9}, Ljava/util/ArrayList;-><init>(I)V
    :try_end_3d2
    .catch Ljava/lang/Exception; {:try_start_3bc .. :try_end_3d2} :catch_461

    const/4 v9, 0x0

    :goto_3d3
    if-ltz v9, :cond_3f7

    if-ge v9, v8, :cond_3f7

    move/from16 v34, v11

    add-int/lit8 v11, v9, 0x2

    if-ltz v11, :cond_3e4

    if-le v11, v8, :cond_3e0

    goto :goto_3e4

    :cond_3e0
    move/from16 v25, v8

    move v8, v11

    goto :goto_3e6

    :cond_3e4
    :goto_3e4
    move/from16 v25, v8

    :goto_3e6
    :try_start_3e6
    invoke-interface {v3, v9, v8}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v15, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v9, v11

    move/from16 v8, v25

    move/from16 v11, v34

    goto :goto_3d3

    :cond_3f7
    move/from16 v34, v11

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v15}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v8

    invoke-direct {v3, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x0

    :goto_407
    if-ge v9, v8, :cond_42c

    invoke-virtual {v15, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v9, v9, 0x1

    check-cast v11, Ljava/lang/String;

    const/16 v25, 0x10

    invoke-static/range {v25 .. v25}, La4/c;->e(I)V

    move/from16 v26, v8

    const/16 v8, 0x10

    invoke-static {v11, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v11

    int-to-byte v11, v11

    invoke-static {v11}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v11

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v8, v26

    goto :goto_407

    :catch_429
    move-exception v0

    goto/16 :goto_224

    :cond_42c
    invoke-static {v3}, Ldc/s;->u0(Ljava/util/ArrayList;)[B

    move-result-object v3

    const/16 v8, 0xb

    invoke-static {v3, v8}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "{\"kty\":\"oct\",\"k\":\""

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\",\"kid\":\""

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\"}"

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v28

    move-object/from16 v9, v32

    move-object/from16 v3, v33

    move/from16 v11, v34

    goto/16 :goto_31a

    :catch_461
    move-exception v0

    goto/16 :goto_2c3

    :catch_464
    move-exception v0

    move-object/from16 v33, v3

    goto/16 :goto_2c3

    :catch_469
    move-exception v0

    move-object/from16 v33, v3

    move-object/from16 v32, v9

    goto/16 :goto_2c3

    :cond_470
    move-object/from16 v33, v3

    move-object/from16 v32, v9

    move/from16 v34, v11

    const-string v26, ","

    const/16 v29, 0x0

    const/16 v30, 0x3e

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v25, v4

    invoke-static/range {v25 .. v30}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "],\"type\":\"temporary\"}"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1
    :try_end_498
    .catch Ljava/lang/Exception; {:try_start_3e6 .. :try_end_498} :catch_429

    move-object v0, v1

    goto/16 :goto_250

    :catch_49b
    move-exception v0

    move-object/from16 v33, v3

    move-object/from16 v32, v9

    goto/16 :goto_2c3

    :goto_4a2
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_4a5
    move-object v0, v1

    :goto_4a6
    if-eqz v0, :cond_4d5

    sget-object v3, Lh5/a;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v3, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    new-instance v26, Ljava/util/HashMap;

    invoke-direct/range {v26 .. v26}, Ljava/util/HashMap;-><init>()V

    sget-object v3, Lc5/f;->a:Ljava/util/UUID;

    new-instance v30, Lc7/s;

    invoke-direct/range {v30 .. v30}, Ljava/lang/Object;-><init>()V

    const/4 v8, 0x0

    new-array v3, v8, [I

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Lcom/google/android/exoplayer2/drm/k;

    invoke-direct {v4, v0}, Lcom/google/android/exoplayer2/drm/k;-><init>([B)V

    new-instance v23, Lcom/google/android/exoplayer2/drm/b;

    const/16 v27, 0x1

    const/16 v29, 0x1

    move-object/from16 v28, v3

    move-object/from16 v25, v4

    invoke-direct/range {v23 .. v30}, Lcom/google/android/exoplayer2/drm/b;-><init>(Ljava/util/UUID;Lcom/google/android/exoplayer2/drm/l;Ljava/util/HashMap;Z[IZLc7/s;)V

    :goto_4d1
    move-object/from16 v0, v23

    goto/16 :goto_5bc

    :cond_4d5
    if-nez v20, :cond_4d9

    const-string v20, "http://localhost/"

    :cond_4d9
    move-object/from16 v0, v20

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    if-eqz v5, :cond_4e5

    invoke-virtual {v3, v7, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4e5
    invoke-static {v2, v6, v3}, Lpg/p;->b(Lng/e;Ljh/j;Ljava/util/HashMap;)V

    const/16 v4, 0x7c

    invoke-static {v0, v4}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v5

    if-eqz v5, :cond_531

    invoke-static {v4, v0, v0}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v4}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x2

    new-array v4, v8, [C

    fill-array-data v4, :array_a6e

    invoke-static {v5, v4}, Lxc/n;->Y(Ljava/lang/String;[C)Lwc/t;

    move-result-object v4

    iget-object v5, v4, Lwc/t;->a:Lwc/h;

    invoke-interface {v5}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_508
    :goto_508
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_531

    iget-object v7, v4, Lwc/t;->b:Lpc/l;

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v7, v8}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const-string v8, "="

    const/4 v15, 0x0

    invoke-static {v7, v8, v15}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-eqz v8, :cond_508

    const/16 v8, 0x3d

    invoke-static {v7, v8}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v7, v7}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v9, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_508

    :cond_531
    sget-object v4, Lag/g0;->c:Lcc/n;

    new-instance v4, Lc7/r$a;

    invoke-direct {v4}, Lc7/r$a;-><init>()V

    new-instance v5, Lcom/google/android/exoplayer2/drm/j;

    invoke-direct {v5, v0, v4}, Lcom/google/android/exoplayer2/drm/j;-><init>(Ljava/lang/String;Lc7/r$a;)V

    invoke-virtual {v3}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_545
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_561

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v5, v8, v7}, Lcom/google/android/exoplayer2/drm/j;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_545

    :cond_561
    invoke-virtual {v3}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_569
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_585

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Ljava/util/Map$Entry;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const-string v8, "User-Agent"

    invoke-static {v7, v8}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_569

    goto :goto_586

    :cond_585
    move-object v3, v1

    :goto_586
    check-cast v3, Ljava/util/Map$Entry;

    if-eqz v3, :cond_592

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_594

    :cond_592
    move-object/from16 v0, v22

    :cond_594
    iput-object v0, v4, Lc7/r$a;->c:Ljava/lang/String;

    new-instance v0, Lpg/p$a;

    invoke-direct {v0, v5}, Lpg/p$a;-><init>(Lcom/google/android/exoplayer2/drm/j;)V

    new-instance v26, Ljava/util/HashMap;

    invoke-direct/range {v26 .. v26}, Ljava/util/HashMap;-><init>()V

    sget-object v3, Lc5/f;->a:Ljava/util/UUID;

    new-instance v30, Lc7/s;

    invoke-direct/range {v30 .. v30}, Ljava/lang/Object;-><init>()V

    const/4 v8, 0x0

    new-array v3, v8, [I

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v23, Lcom/google/android/exoplayer2/drm/b;

    const/16 v27, 0x0

    const/16 v29, 0x1

    move-object/from16 v25, v0

    move-object/from16 v28, v3

    invoke-direct/range {v23 .. v30}, Lcom/google/android/exoplayer2/drm/b;-><init>(Ljava/util/UUID;Lcom/google/android/exoplayer2/drm/l;Ljava/util/HashMap;Z[IZLc7/s;)V

    goto/16 :goto_4d1

    :goto_5bc
    if-eqz p7, :cond_5c5

    const-string v3, "unknown"

    move-object/from16 v4, p7

    iput-object v3, v4, Log/i0;->m:Ljava/lang/String;

    goto :goto_5c7

    :cond_5c5
    move-object/from16 v4, p7

    :goto_5c7
    move-object/from16 v3, p6

    if-eqz v2, :cond_5d4

    invoke-virtual {v2, v3}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_5d2

    goto :goto_5d4

    :cond_5d2
    move-object v3, v5

    goto :goto_5f0

    :cond_5d4
    :goto_5d4
    if-eqz v6, :cond_5db

    invoke-virtual {v6, v3}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_5dc

    :cond_5db
    move-object v3, v1

    :goto_5dc
    if-nez v3, :cond_5f0

    if-eqz v2, :cond_5e5

    invoke-virtual {v2, v10}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_5e6

    :cond_5e5
    move-object v3, v1

    :goto_5e6
    if-nez v3, :cond_5f0

    if-eqz v6, :cond_5ef

    invoke-virtual {v6, v10}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_5f0

    :cond_5ef
    move-object v3, v1

    :cond_5f0
    :goto_5f0
    const-string v5, "%02x"

    if-nez v3, :cond_5fb

    :goto_5f4
    move-object/from16 v5, p5

    move-object v3, v1

    :goto_5f7
    move-object/from16 v7, v17

    goto/16 :goto_748

    :cond_5fb
    const/16 v8, 0x7b

    invoke-static {v3, v8}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v7

    if-eqz v7, :cond_63a

    const/16 v8, 0x7d

    invoke-static {v3, v8}, Lxc/n;->B(Ljava/lang/String;C)Z

    move-result v7

    if-eqz v7, :cond_63a

    filled-new-array {v14, v13, v12}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    instance-of v8, v7, Ljava/util/Collection;

    if-eqz v8, :cond_623

    move-object v8, v7

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_623

    goto :goto_63e

    :cond_623
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_627
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_63e

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    const/4 v15, 0x0

    invoke-static {v3, v8, v15}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-nez v8, :cond_627

    :cond_63a
    const/16 v8, 0x3a

    goto/16 :goto_6bb

    :cond_63e
    :goto_63e
    sget-object v7, Lag/g0;->c:Lcc/n;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    sget-object v8, Lag/k;->a:Lcc/n;

    invoke-static {v3}, Lag/k;->f(Ljava/lang/String;)Landroid/util/JsonReader;

    move-result-object v3

    :try_start_64b
    new-instance v8, Lag/j;

    const/4 v9, 0x6

    invoke-direct {v8, v9, v3, v7}, Lag/j;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3, v8}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v8, Lcc/r;->a:Lcc/r;
    :try_end_656
    .catchall {:try_start_64b .. :try_end_656} :catchall_6b3

    invoke-virtual {v3}, Landroid/util/JsonReader;->close()V

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v8, 0x1

    if-eq v3, v8, :cond_661

    goto :goto_5f4

    :cond_661
    invoke-static {v7}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/16 v7, 0x2d

    const/16 v8, 0x2b

    invoke-virtual {v3, v7, v8}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    const/16 v7, 0x5f

    const/16 v8, 0x2f

    invoke-virtual {v3, v7, v8}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Ljava/lang/StringBuilder;

    const/16 v8, 0x80

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v8, 0x0

    :try_start_67f
    invoke-static {v3, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    array-length v8, v3

    const/4 v9, 0x0

    :goto_685
    if-ge v9, v8, :cond_6a1

    aget-byte v11, v3, v9

    invoke-static {v11}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v11

    const/4 v12, 0x1

    new-array v13, v12, [Ljava/lang/Object;

    const/4 v15, 0x0

    aput-object v11, v13, v15

    invoke-static {v13, v12}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v11

    invoke-static {v5, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_69e
    .catch Ljava/lang/Exception; {:try_start_67f .. :try_end_69e} :catch_6af

    add-int/lit8 v9, v9, 0x1

    goto :goto_685

    :cond_6a1
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lvh/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v5, Lag/g0;->c:Lcc/n;

    :goto_6ab
    move-object/from16 v5, p5

    goto/16 :goto_5f7

    :catch_6af
    sget-object v3, Lag/g0;->c:Lcc/n;

    goto/16 :goto_5f4

    :catchall_6b3
    move-exception v0

    move-object v1, v0

    :try_start_6b5
    throw v1
    :try_end_6b6
    .catchall {:try_start_6b5 .. :try_end_6b6} :catchall_6b6

    :catchall_6b6
    move-exception v0

    invoke-static {v3, v1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :goto_6bb
    invoke-static {v3, v8}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v7

    if-eqz v7, :cond_6d2

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-static {v3, v8}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0x20

    invoke-static {v5, v3}, Lxc/o;->s0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lvh/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_6ab

    :cond_6d2
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0x14

    if-gt v8, v7, :cond_744

    const/16 v8, 0x1f

    if-ge v7, v8, :cond_744

    const/4 v7, 0x0

    :goto_6df
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v7, v8, :cond_70c

    invoke-virtual {v3, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x41

    if-gt v9, v8, :cond_6f6

    const/16 v9, 0x5b

    if-ge v8, v9, :cond_6f6

    const/16 v9, 0x7b

    :goto_6f3
    const/16 v11, 0x3a

    goto :goto_709

    :cond_6f6
    const/16 v9, 0x61

    if-gt v9, v8, :cond_6ff

    const/16 v9, 0x7b

    if-ge v8, v9, :cond_701

    goto :goto_6f3

    :cond_6ff
    const/16 v9, 0x7b

    :cond_701
    const/16 v11, 0x30

    if-gt v11, v8, :cond_744

    const/16 v11, 0x3a

    if-ge v8, v11, :cond_744

    :goto_709
    add-int/lit8 v7, v7, 0x1

    goto :goto_6df

    :cond_70c
    sget-object v7, Lag/g0;->c:Lcc/n;

    new-instance v7, Ljava/lang/StringBuilder;

    const/16 v8, 0x80

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v8, 0x0

    invoke-static {v3, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    array-length v9, v3

    const/4 v11, 0x0

    :goto_71c
    if-ge v11, v9, :cond_738

    aget-byte v12, v3, v11

    invoke-static {v12}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v12

    const/4 v13, 0x1

    new-array v14, v13, [Ljava/lang/Object;

    aput-object v12, v14, v8

    invoke-static {v14, v13}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v8

    invoke-static {v5, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v11, v11, 0x1

    const/4 v8, 0x0

    goto :goto_71c

    :cond_738
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lvh/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v5, Lag/g0;->c:Lcc/n;

    goto/16 :goto_6ab

    :cond_744
    sget-object v3, Lag/g0;->c:Lcc/n;

    goto/16 :goto_5f4

    :goto_748
    invoke-virtual {v7, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_824

    if-eqz v4, :cond_752

    iput-object v5, v4, Log/i0;->m:Ljava/lang/String;

    :cond_752
    new-instance v4, Ll6/d;

    move/from16 v5, v34

    invoke-direct {v4, v5}, Ll6/d;-><init>(I)V

    move-object/from16 v5, v33

    if-eqz v2, :cond_763

    invoke-virtual {v2, v5}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_76c

    :cond_763
    if-eqz v6, :cond_76b

    invoke-virtual {v6, v5}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v7, v5

    goto :goto_76c

    :cond_76b
    move-object v7, v1

    :cond_76c
    :goto_76c
    if-eqz v2, :cond_774

    invoke-virtual {v2, v10}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_77c

    :cond_774
    if-eqz v6, :cond_77b

    invoke-virtual {v6, v10}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_77c

    :cond_77b
    move-object v5, v1

    :cond_77c
    :goto_77c
    move-object/from16 v8, v32

    if-eqz v2, :cond_789

    invoke-virtual {v2, v8}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_787

    goto :goto_789

    :cond_787
    move-object v1, v2

    goto :goto_78f

    :cond_789
    :goto_789
    if-eqz v6, :cond_78f

    invoke-virtual {v6, v8}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_78f
    :goto_78f
    if-eqz v7, :cond_79c

    move-object/from16 v2, v31

    const/4 v8, 0x0

    invoke-static {v7, v2, v8}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    const/4 v8, 0x1

    if-ne v2, v8, :cond_79c

    goto :goto_7a0

    :cond_79c
    if-nez v1, :cond_7ae

    if-eqz v5, :cond_7ae

    :goto_7a0
    if-eqz v3, :cond_7ae

    new-instance v1, Lpg/j;

    invoke-virtual/range {v21 .. v21}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc7/q;

    invoke-direct {v1, v2, v3}, Lpg/j;-><init>(Lc7/q;Ljava/lang/String;)V

    goto :goto_7b4

    :cond_7ae
    invoke-virtual/range {v21 .. v21}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc7/q;

    :goto_7b4
    new-instance v2, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;

    invoke-direct {v2, v1}, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;-><init>(Lc7/i$a;)V

    new-instance v1, Lcom/applovin/impl/sdk/nativeAd/c;

    invoke-direct {v1, v0}, Lcom/applovin/impl/sdk/nativeAd/c;-><init>(Ljava/lang/Object;)V

    iput-object v1, v2, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->f:Lh5/e;

    iput-object v4, v2, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->b:Ll6/h;

    invoke-static/range {p1 .. p1}, Lc5/t0;->b(Landroid/net/Uri;)Lc5/t0;

    move-result-object v0

    iget-object v5, v2, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->a:Ll6/c;

    iget-object v1, v0, Lc5/t0;->b:Lc5/t0$f;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v2, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->c:Lm6/a;

    iget-object v3, v0, Lc5/t0;->b:Lc5/t0$f;

    iget-object v4, v3, Lc5/t0$f;->c:Ljava/util/List;

    iget-object v3, v3, Lc5/t0$f;->c:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_7de

    iget-object v4, v2, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->i:Ljava/util/List;

    goto :goto_7df

    :cond_7de
    move-object v4, v3

    :goto_7df
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_7eb

    new-instance v6, Lm6/c;

    invoke-direct {v6, v1, v4}, Lm6/c;-><init>(Lm6/a;Ljava/util/List;)V

    move-object v1, v6

    :cond_7eb
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_802

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_802

    invoke-virtual {v0}, Lc5/t0;->a()Lc5/t0$b;

    move-result-object v0

    invoke-virtual {v0, v4}, Lc5/t0$b;->b(Ljava/util/List;)V

    invoke-virtual {v0}, Lc5/t0$b;->a()Lc5/t0;

    move-result-object v0

    :cond_802
    move-object v4, v0

    new-instance v3, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;

    iget-object v6, v2, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->b:Ll6/h;

    iget-object v7, v2, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->e:La1/h;

    iget-object v0, v2, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->f:Lh5/e;

    invoke-interface {v0, v4}, Lh5/e;->a(Lc5/t0;)Lcom/google/android/exoplayer2/drm/e;

    move-result-object v8

    iget-object v9, v2, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->g:Lc7/s;

    iget-object v0, v2, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->d:La0/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v10, Lm6/b;

    invoke-direct {v10, v5, v9, v1}, Lm6/b;-><init>(Ll6/c;Lc7/s;Lm6/h;)V

    iget-wide v11, v2, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->j:J

    iget v13, v2, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->h:I

    invoke-direct/range {v3 .. v13}, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;-><init>(Lc5/t0;Ll6/c;Ll6/h;La1/h;Lcom/google/android/exoplayer2/drm/e;Lc7/s;Lm6/b;JI)V

    goto/16 :goto_a57

    :cond_824
    move-object/from16 v1, p4

    move/from16 v5, v34

    const/4 v8, 0x0

    invoke-virtual {v7, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_878

    if-eqz v4, :cond_833

    iput-object v1, v4, Log/i0;->m:Ljava/lang/String;

    :cond_833
    new-instance v1, Ll5/f;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    if-eqz v18, :cond_849

    invoke-virtual/range {v18 .. v18}, Log/m;->s()Z

    move-result v2

    const/4 v8, 0x1

    if-ne v2, v8, :cond_849

    monitor-enter v1

    :try_start_842
    iput-boolean v8, v1, Ll5/f;->a:Z
    :try_end_844
    .catchall {:try_start_842 .. :try_end_844} :catchall_846

    monitor-exit v1

    goto :goto_849

    :catchall_846
    move-exception v0

    :try_start_847
    monitor-exit v1
    :try_end_848
    .catchall {:try_start_847 .. :try_end_848} :catchall_846

    throw v0

    :cond_849
    :goto_849
    invoke-virtual {v1, v5}, Ll5/f;->d(I)V

    invoke-virtual/range {v21 .. v21}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v26, v2

    check-cast v26, Lc7/q;

    new-instance v2, Lc5/b0;

    invoke-direct {v2, v1}, Lc5/b0;-><init>(Ljava/lang/Object;)V

    new-instance v29, Lc7/s;

    invoke-direct/range {v29 .. v29}, Ljava/lang/Object;-><init>()V

    invoke-static/range {p1 .. p1}, Lc5/t0;->b(Landroid/net/Uri;)Lc5/t0;

    move-result-object v1

    iget-object v3, v1, Lc5/t0;->b:Lc5/t0$f;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v24, Lg6/x;

    const/high16 v30, 0x100000

    move-object/from16 v28, v0

    move-object/from16 v25, v1

    move-object/from16 v27, v2

    invoke-direct/range {v24 .. v30}, Lg6/x;-><init>(Lc5/t0;Lc7/i$a;Lc5/b0;Lcom/google/android/exoplayer2/drm/e;Lc7/s;I)V

    :goto_874
    move-object/from16 v3, v24

    goto/16 :goto_a57

    :cond_878
    const-string v1, "mpd"

    invoke-virtual {v7, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_921

    new-instance v1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;

    invoke-virtual/range {v21 .. v21}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc7/q;

    invoke-direct {v1, v2}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;-><init>(Lc7/i$a;)V

    new-instance v2, Lcom/applovin/impl/sdk/nativeAd/c;

    invoke-direct {v2, v0}, Lcom/applovin/impl/sdk/nativeAd/c;-><init>(Ljava/lang/Object;)V

    iput-object v2, v1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;->c:Lh5/e;

    new-instance v0, Lpg/b;

    invoke-direct {v0, v3}, Lpg/b;-><init>(Ljava/lang/String;)V

    iput-object v0, v1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;->h:Lpg/b;

    invoke-static/range {p1 .. p1}, Lc5/t0;->b(Landroid/net/Uri;)Lc5/t0;

    move-result-object v0

    iget-wide v2, v1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;->f:J

    iget-object v4, v0, Lc5/t0;->b:Lc5/t0$f;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v5, v1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;->h:Lpg/b;

    if-nez v5, :cond_8ad

    new-instance v5, Lk6/d;

    invoke-direct {v5}, Lk6/d;-><init>()V

    :cond_8ad
    iget-object v6, v4, Lc5/t0$f;->c:Ljava/util/List;

    iget-object v4, v4, Lc5/t0$f;->c:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_8ba

    iget-object v6, v1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;->i:Ljava/util/List;

    goto :goto_8bb

    :cond_8ba
    move-object v6, v4

    :goto_8bb
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_8c8

    new-instance v7, Le6/c;

    invoke-direct {v7, v5, v6}, Le6/c;-><init>(Lc7/z$a;Ljava/util/List;)V

    move-object v12, v7

    goto :goto_8c9

    :cond_8c8
    move-object v12, v5

    :goto_8c9
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_8d7

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_8d7

    const/4 v4, 0x1

    goto :goto_8d8

    :cond_8d7
    const/4 v4, 0x0

    :goto_8d8
    iget-object v5, v0, Lc5/t0;->c:Lc5/t0$e;

    iget-wide v9, v5, Lc5/t0$e;->a:J

    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v5, v9, v13

    if-nez v5, :cond_8eb

    cmp-long v5, v2, v13

    if-eqz v5, :cond_8eb

    const/4 v11, 0x1

    goto :goto_8ec

    :cond_8eb
    const/4 v11, 0x0

    :goto_8ec
    if-nez v4, :cond_8f3

    if-eqz v11, :cond_8f1

    goto :goto_8f3

    :cond_8f1
    :goto_8f1
    move-object v10, v0

    goto :goto_905

    :cond_8f3
    :goto_8f3
    invoke-virtual {v0}, Lc5/t0;->a()Lc5/t0$b;

    move-result-object v0

    if-eqz v4, :cond_8fc

    invoke-virtual {v0, v6}, Lc5/t0$b;->b(Ljava/util/List;)V

    :cond_8fc
    if-eqz v11, :cond_900

    iput-wide v2, v0, Lc5/t0$b;->j:J

    :cond_900
    invoke-virtual {v0}, Lc5/t0$b;->a()Lc5/t0;

    move-result-object v0

    goto :goto_8f1

    :goto_905
    new-instance v9, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    iget-object v11, v1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;->b:Lc7/i$a;

    iget-object v13, v1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;->a:Lcom/google/android/exoplayer2/source/dash/c$a;

    iget-object v14, v1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;->d:La1/h;

    iget-object v0, v1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;->c:Lh5/e;

    invoke-interface {v0, v10}, Lh5/e;->a(Lc5/t0;)Lcom/google/android/exoplayer2/drm/e;

    move-result-object v15

    iget-object v0, v1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;->e:Lc7/s;

    iget-wide v1, v1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;->g:J

    move-object/from16 v16, v0

    move-wide/from16 v17, v1

    invoke-direct/range {v9 .. v18}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;-><init>(Lc5/t0;Lc7/i$a;Lc7/z$a;Lcom/google/android/exoplayer2/source/dash/c$a;La1/h;Lcom/google/android/exoplayer2/drm/e;Lc7/s;J)V

    move-object v3, v9

    goto/16 :goto_a57

    :cond_921
    const-string v1, "ss"

    invoke-virtual {v7, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9a0

    new-instance v1, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;

    invoke-virtual/range {v21 .. v21}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc7/q;

    invoke-direct {v1, v2}, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;-><init>(Lc7/i$a;)V

    new-instance v2, Lcom/applovin/impl/sdk/nativeAd/c;

    invoke-direct {v2, v0}, Lcom/applovin/impl/sdk/nativeAd/c;-><init>(Ljava/lang/Object;)V

    iput-object v2, v1, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;->d:Lh5/e;

    new-instance v0, Lpg/l;

    invoke-direct {v0, v3}, Lpg/l;-><init>(Ljava/lang/String;)V

    iput-object v0, v1, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;->g:Lpg/l;

    invoke-static/range {p1 .. p1}, Lc5/t0;->b(Landroid/net/Uri;)Lc5/t0;

    move-result-object v0

    iget-object v2, v0, Lc5/t0;->b:Lc5/t0$f;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v1, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;->g:Lpg/l;

    if-nez v3, :cond_954

    new-instance v3, Lq6/b;

    invoke-direct {v3}, Lq6/b;-><init>()V

    :cond_954
    iget-object v4, v2, Lc5/t0$f;->c:Ljava/util/List;

    iget-object v2, v2, Lc5/t0$f;->c:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_960

    move-object v4, v2

    goto :goto_962

    :cond_960
    iget-object v4, v1, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;->h:Ljava/util/List;

    :goto_962
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_96f

    new-instance v5, Le6/c;

    invoke-direct {v5, v3, v4}, Le6/c;-><init>(Lc7/z$a;Ljava/util/List;)V

    move-object v9, v5

    goto :goto_970

    :cond_96f
    move-object v9, v3

    :goto_970
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_987

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_987

    invoke-virtual {v0}, Lc5/t0;->a()Lc5/t0$b;

    move-result-object v0

    invoke-virtual {v0, v4}, Lc5/t0$b;->b(Ljava/util/List;)V

    invoke-virtual {v0}, Lc5/t0$b;->a()Lc5/t0;

    move-result-object v0

    :cond_987
    move-object v7, v0

    new-instance v6, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;

    iget-object v8, v1, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;->b:Lc7/i$a;

    iget-object v10, v1, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;->a:Lcom/google/android/exoplayer2/source/smoothstreaming/a$a;

    iget-object v11, v1, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;->c:La1/h;

    iget-object v0, v1, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;->d:Lh5/e;

    invoke-interface {v0, v7}, Lh5/e;->a(Lc5/t0;)Lcom/google/android/exoplayer2/drm/e;

    move-result-object v12

    iget-object v13, v1, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;->e:Lc7/s;

    iget-wide v14, v1, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;->f:J

    invoke-direct/range {v6 .. v15}, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;-><init>(Lc5/t0;Lc7/i$a;Lc7/z$a;Lcom/google/android/exoplayer2/source/smoothstreaming/a$a;La1/h;Lcom/google/android/exoplayer2/drm/e;Lc7/s;J)V

    move-object v3, v6

    goto/16 :goto_a57

    :cond_9a0
    const-string v1, "rtsp"

    invoke-virtual {v7, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9c8

    new-instance v0, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$Factory;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$Factory;-><init>()V

    move-object/from16 v1, v22

    iput-object v1, v0, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$Factory;->a:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lc5/t0;->b(Landroid/net/Uri;)Lc5/t0;

    move-result-object v1

    iget-object v2, v1, Lc5/t0;->b:Lc5/t0$f;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;

    new-instance v2, Lcom/google/android/exoplayer2/source/rtsp/l;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iget-object v0, v0, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$Factory;->a:Ljava/lang/String;

    invoke-direct {v3, v1, v2, v0}, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;-><init>(Lc5/t0;Lcom/google/android/exoplayer2/source/rtsp/l;Ljava/lang/String;)V

    goto/16 :goto_a57

    :cond_9c8
    const-string v1, "rtp"

    invoke-virtual {v7, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a11

    invoke-virtual/range {v19 .. v19}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc7/i$a;

    new-instance v1, Landroidx/transition/j;

    const/16 v8, 0xb

    invoke-direct {v1, v8}, Landroidx/transition/j;-><init>(I)V

    new-instance v2, Lc5/b0;

    invoke-direct {v2, v1}, Lc5/b0;-><init>(Ljava/lang/Object;)V

    new-instance v1, Lh5/c;

    invoke-direct {v1}, Lh5/c;-><init>()V

    new-instance v3, Lc7/s;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-static/range {p1 .. p1}, Lc5/t0;->b(Landroid/net/Uri;)Lc5/t0;

    move-result-object v4

    iget-object v5, v4, Lc5/t0;->b:Lc5/t0$f;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Lg6/x;

    invoke-virtual {v1, v4}, Lh5/c;->a(Lc5/t0;)Lcom/google/android/exoplayer2/drm/e;

    move-result-object v1

    const/high16 v6, 0x100000

    move-object/from16 p4, v0

    move-object/from16 p6, v1

    move-object/from16 p5, v2

    move-object/from16 p7, v3

    move-object/from16 p3, v4

    move-object/from16 p2, v5

    const/high16 p8, 0x100000

    invoke-direct/range {p2 .. p8}, Lg6/x;-><init>(Lc5/t0;Lc7/i$a;Lc5/b0;Lcom/google/android/exoplayer2/drm/e;Lc7/s;I)V

    move-object/from16 v3, p2

    goto :goto_a57

    :cond_a11
    const-string v1, "udp"

    invoke-virtual {v7, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a58

    new-instance v1, Ll5/f;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    if-eqz v18, :cond_a2a

    invoke-virtual/range {v18 .. v18}, Log/m;->s()Z

    move-result v2

    const/4 v8, 0x1

    if-ne v2, v8, :cond_a2a

    invoke-virtual {v1}, Ll5/f;->c()V

    :cond_a2a
    invoke-virtual {v1, v5}, Ll5/f;->d(I)V

    invoke-virtual/range {v19 .. v19}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v26, v2

    check-cast v26, Lc7/i$a;

    new-instance v2, Lc5/b0;

    invoke-direct {v2, v1}, Lc5/b0;-><init>(Ljava/lang/Object;)V

    new-instance v29, Lc7/s;

    invoke-direct/range {v29 .. v29}, Ljava/lang/Object;-><init>()V

    invoke-static/range {p1 .. p1}, Lc5/t0;->b(Landroid/net/Uri;)Lc5/t0;

    move-result-object v1

    iget-object v3, v1, Lc5/t0;->b:Lc5/t0$f;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v24, Lg6/x;

    const/high16 v30, 0x100000

    move-object/from16 v28, v0

    move-object/from16 v25, v1

    move-object/from16 v27, v2

    invoke-direct/range {v24 .. v30}, Lg6/x;-><init>(Lc5/t0;Lc7/i$a;Lc5/b0;Lcom/google/android/exoplayer2/drm/e;Lc7/s;I)V

    goto/16 :goto_874

    :goto_a57
    return-object v3

    :cond_a58
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static/range {p2 .. p2}, Lqg/c;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v7}, Lqg/c;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "sourceType "

    const-string v4, " "

    invoke-static {v3, v1, v4, v2}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :array_a6e
    .array-data 2
        0x26s
        0x7cs
    .end array-data
.end method

.method public static b(Lng/e;Ljh/j;Ljava/util/HashMap;)V
    .registers 7

    const-string v0, "http-h"

    if-eqz p0, :cond_a

    invoke-virtual {p0, v0}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_12

    :cond_a
    if-eqz p1, :cond_11

    invoke-virtual {p1, v0}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_12

    :cond_11
    const/4 p0, 0x0

    :cond_12
    :goto_12
    if-eqz p0, :cond_9a

    const/16 p1, 0x7b

    invoke-static {p0, p1}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result p1

    if-eqz p1, :cond_5a

    sget-object p1, Lag/k;->a:Lcc/n;

    invoke-static {p0}, Lag/k;->f(Ljava/lang/String;)Landroid/util/JsonReader;

    move-result-object p0

    :try_start_22
    invoke-virtual {p0}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object p1
    :try_end_26
    .catch Ljava/io/EOFException; {:try_start_22 .. :try_end_26} :catch_57

    sget-object v0, Landroid/util/JsonToken;->BEGIN_OBJECT:Landroid/util/JsonToken;

    if-eq p1, v0, :cond_30

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Landroid/util/JsonReader;->skipValue()V

    return-void

    :cond_30
    invoke-virtual {p0}, Landroid/util/JsonReader;->beginObject()V

    :goto_33
    invoke-virtual {p0}, Landroid/util/JsonReader;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_53

    invoke-virtual {p0}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v0

    sget-object v1, Landroid/util/JsonToken;->NULL:Landroid/util/JsonToken;

    if-ne v0, v1, :cond_49

    invoke-virtual {p0}, Landroid/util/JsonReader;->nextNull()V

    goto :goto_33

    :cond_49
    invoke-virtual {p0}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_33

    :cond_53
    invoke-virtual {p0}, Landroid/util/JsonReader;->endObject()V

    return-void

    :catch_57
    sget-object p0, Lag/g0;->c:Lcc/n;

    return-void

    :cond_5a
    const/4 p1, 0x1

    new-array v0, p1, [C

    const/16 v1, 0x26

    const/4 v2, 0x0

    aput-char v1, v0, v2

    const/4 v1, 0x6

    invoke-static {p0, v0, v1}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6d
    :goto_6d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/16 v1, 0x3d

    invoke-static {v0, v1}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v3

    if-eqz v3, :cond_6d

    new-array v3, p1, [C

    aput-char v1, v3, v2

    const/4 v1, 0x2

    invoke-static {v0, v3, v1}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p2, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6d

    :cond_9a
    return-void
.end method

###### Class pg.p.a (pg.p$a)
.class public final Lpg/p$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/drm/l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lcom/google/android/exoplayer2/drm/j;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/drm/j;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/p$a;->a:Lcom/google/android/exoplayer2/drm/j;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/UUID;Lcom/google/android/exoplayer2/drm/h$b;)[B
    .registers 4

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, p0, Lpg/p$a;->a:Lcom/google/android/exoplayer2/drm/j;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/exoplayer2/drm/j;->a(Ljava/util/UUID;Lcom/google/android/exoplayer2/drm/h$b;)[B

    move-result-object p1

    return-object p1
.end method

.method public final b(Ljava/util/UUID;Lcom/google/android/exoplayer2/drm/h$a;)[B
    .registers 4

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, p0, Lpg/p$a;->a:Lcom/google/android/exoplayer2/drm/j;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/exoplayer2/drm/j;->b(Ljava/util/UUID;Lcom/google/android/exoplayer2/drm/h$a;)[B

    move-result-object p1

    return-object p1
.end method
