###### Class q3.b (q3.b)
.class public final Lq3/b;
.super Ljava/lang/Object;

# interfaces
.implements Lt3/k;


# instance fields
.field public final a:Lea/d;

.field public final b:Landroid/net/ConnectivityManager;

.field public final c:Landroid/content/Context;

.field public final d:Ljava/net/URL;

.field public final e:La4/a;

.field public final f:La4/a;

.field public final g:I


# direct methods
.method public constructor <init>(Landroid/content/Context;La4/a;La4/a;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lv9/d;

    invoke-direct {v0}, Lv9/d;-><init>()V

    sget-object v1, Lr3/c;->a:Lr3/c;

    const-class v2, Lr3/o;

    invoke-virtual {v0, v2, v1}, Lv9/d;->a(Ljava/lang/Class;Lu9/d;)Lv9/d;

    const-class v2, Lr3/i;

    invoke-virtual {v0, v2, v1}, Lv9/d;->a(Ljava/lang/Class;Lu9/d;)Lv9/d;

    sget-object v1, Lr3/f;->a:Lr3/f;

    const-class v2, Lr3/r;

    invoke-virtual {v0, v2, v1}, Lv9/d;->a(Ljava/lang/Class;Lu9/d;)Lv9/d;

    const-class v2, Lr3/l;

    invoke-virtual {v0, v2, v1}, Lv9/d;->a(Ljava/lang/Class;Lu9/d;)Lv9/d;

    sget-object v1, Lr3/d;->a:Lr3/d;

    const-class v2, Lr3/p;

    invoke-virtual {v0, v2, v1}, Lv9/d;->a(Ljava/lang/Class;Lu9/d;)Lv9/d;

    const-class v2, Lr3/j;

    invoke-virtual {v0, v2, v1}, Lv9/d;->a(Ljava/lang/Class;Lu9/d;)Lv9/d;

    sget-object v1, Lr3/b;->a:Lr3/b;

    const-class v2, Lr3/a;

    invoke-virtual {v0, v2, v1}, Lv9/d;->a(Ljava/lang/Class;Lu9/d;)Lv9/d;

    const-class v2, Lr3/h;

    invoke-virtual {v0, v2, v1}, Lv9/d;->a(Ljava/lang/Class;Lu9/d;)Lv9/d;

    sget-object v1, Lr3/e;->a:Lr3/e;

    const-class v2, Lr3/q;

    invoke-virtual {v0, v2, v1}, Lv9/d;->a(Ljava/lang/Class;Lu9/d;)Lv9/d;

    const-class v2, Lr3/k;

    invoke-virtual {v0, v2, v1}, Lv9/d;->a(Ljava/lang/Class;Lu9/d;)Lv9/d;

    sget-object v1, Lr3/g;->a:Lr3/g;

    const-class v2, Lr3/s;

    invoke-virtual {v0, v2, v1}, Lv9/d;->a(Ljava/lang/Class;Lu9/d;)Lv9/d;

    const-class v2, Lr3/n;

    invoke-virtual {v0, v2, v1}, Lv9/d;->a(Ljava/lang/Class;Lu9/d;)Lv9/d;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lv9/d;->d:Z

    new-instance v1, Lea/d;

    invoke-direct {v1, v0}, Lea/d;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lq3/b;->a:Lea/d;

    iput-object p1, p0, Lq3/b;->c:Landroid/content/Context;

    const-string v0, "connectivity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    iput-object p1, p0, Lq3/b;->b:Landroid/net/ConnectivityManager;

    sget-object p1, Lq3/a;->c:Ljava/lang/String;

    invoke-static {p1}, Lq3/b;->c(Ljava/lang/String;)Ljava/net/URL;

    move-result-object p1

    iput-object p1, p0, Lq3/b;->d:Ljava/net/URL;

    iput-object p3, p0, Lq3/b;->e:La4/a;

    iput-object p2, p0, Lq3/b;->f:La4/a;

    const p1, 0x9c40

    iput p1, p0, Lq3/b;->g:I

    return-void
.end method

.method public static c(Ljava/lang/String;)Ljava/net/URL;
    .registers 4

    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_5} :catch_6

    return-object v0

    :catch_6
    move-exception v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid url: "

    invoke-static {v2, p0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method public final a(Lt3/a;)Lt3/b;
    .registers 36

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    sget-object v2, Lt3/f$a;->b:Lt3/f$a;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iget-object v4, v0, Lt3/a;->a:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_13
    if-ge v7, v5, :cond_3d

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Ls3/f;

    invoke-virtual {v8}, Ls3/f;->g()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_33

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v10, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_13

    :cond_33
    invoke-virtual {v3, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    invoke-interface {v9, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_3d
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v7, "TransportRuntime."

    const-string v8, "CctTransportBackend"

    const/4 v9, 0x0

    if-eqz v5, :cond_236

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/List;

    invoke-interface {v10, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ls3/f;

    sget-object v11, Lr3/t;->a:Lr3/t;

    iget-object v11, v1, Lq3/b;->f:La4/a;

    invoke-interface {v11}, La4/a;->a()J

    move-result-wide v13

    iget-object v11, v1, Lq3/b;->e:La4/a;

    invoke-interface {v11}, La4/a;->a()J

    move-result-wide v15

    const-string v11, "sdk-version"

    invoke-virtual {v10, v11}, Ls3/f;->f(Ljava/lang/String;)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const-string v11, "model"

    invoke-virtual {v10, v11}, Ls3/f;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    const-string v11, "hardware"

    invoke-virtual {v10, v11}, Ls3/f;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    const-string v11, "device"

    invoke-virtual {v10, v11}, Ls3/f;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    const-string v11, "product"

    invoke-virtual {v10, v11}, Ls3/f;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    const-string v11, "os-uild"

    invoke-virtual {v10, v11}, Ls3/f;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    const-string v11, "manufacturer"

    invoke-virtual {v10, v11}, Ls3/f;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    const-string v11, "fingerprint"

    invoke-virtual {v10, v11}, Ls3/f;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    const-string v11, "country"

    invoke-virtual {v10, v11}, Ls3/f;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    const-string v11, "locale"

    invoke-virtual {v10, v11}, Ls3/f;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    const-string v11, "mcc_mnc"

    invoke-virtual {v10, v11}, Ls3/f;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v28

    const-string v11, "application_build"

    invoke-virtual {v10, v11}, Ls3/f;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v29

    new-instance v17, Lr3/h;

    invoke-direct/range {v17 .. v29}, Lr3/h;-><init>(Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v10, v17

    new-instance v11, Lr3/j;

    invoke-direct {v11, v10}, Lr3/j;-><init>(Lr3/h;)V

    :try_start_cd
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10
    :try_end_db
    .catch Ljava/lang/NumberFormatException; {:try_start_cd .. :try_end_db} :catch_e0

    move-object/from16 v19, v9

    move-object/from16 v18, v10

    goto :goto_ea

    :catch_e0
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    move-object/from16 v18, v9

    move-object/from16 v19, v10

    :goto_ea
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_f9
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_225

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ls3/f;

    invoke-virtual {v10}, Ls3/f;->d()Ls3/e;

    move-result-object v12

    iget-object v6, v12, Ls3/e;->a:Lp3/b;

    iget-object v12, v12, Ls3/e;->b:[B

    move-object/from16 v22, v3

    new-instance v3, Lp3/b;

    move-object/from16 v17, v5

    const-string v5, "proto"

    invoke-direct {v3, v5}, Lp3/b;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Lp3/b;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_126

    new-instance v3, Lr3/k$a;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v12, v3, Lr3/k$a;->d:[B

    goto :goto_146

    :cond_126
    new-instance v3, Lp3/b;

    const-string v5, "json"

    invoke-direct {v3, v5}, Lp3/b;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Lp3/b;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20a

    new-instance v3, Ljava/lang/String;

    const-string v5, "UTF-8"

    invoke-static {v5}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v5

    invoke-direct {v3, v12, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v5, Lr3/k$a;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput-object v3, v5, Lr3/k$a;->e:Ljava/lang/String;

    move-object v3, v5

    :goto_146
    invoke-virtual {v10}, Ls3/f;->e()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    iput-object v5, v3, Lr3/k$a;->a:Ljava/lang/Long;

    invoke-virtual {v10}, Ls3/f;->h()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    iput-object v5, v3, Lr3/k$a;->c:Ljava/lang/Long;

    const-string v5, "tz-offset"

    invoke-virtual {v10}, Ls3/f;->b()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_16b

    const-wide/16 v5, 0x0

    goto :goto_173

    :cond_16b
    invoke-static {v5}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    :goto_173
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    iput-object v5, v3, Lr3/k$a;->f:Ljava/lang/Long;

    const-string v5, "net-type"

    invoke-virtual {v10, v5}, Ls3/f;->f(Ljava/lang/String;)I

    move-result v5

    sget-object v6, Lr3/s$b;->a:Landroid/util/SparseArray;

    invoke-virtual {v6, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lr3/s$b;

    const-string v6, "mobile-subtype"

    invoke-virtual {v10, v6}, Ls3/f;->f(Ljava/lang/String;)I

    move-result v6

    sget-object v12, Lr3/s$a;->a:Landroid/util/SparseArray;

    invoke-virtual {v12, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lr3/s$a;

    new-instance v12, Lr3/n;

    invoke-direct {v12, v5, v6}, Lr3/n;-><init>(Lr3/s$b;Lr3/s$a;)V

    iput-object v12, v3, Lr3/k$a;->g:Lr3/n;

    invoke-virtual {v10}, Ls3/f;->c()Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_1a8

    invoke-virtual {v10}, Ls3/f;->c()Ljava/lang/Integer;

    move-result-object v5

    iput-object v5, v3, Lr3/k$a;->b:Ljava/lang/Integer;

    :cond_1a8
    iget-object v5, v3, Lr3/k$a;->a:Ljava/lang/Long;

    if-nez v5, :cond_1af

    const-string v5, " eventTimeMs"

    goto :goto_1b1

    :cond_1af
    const-string v5, ""

    :goto_1b1
    iget-object v6, v3, Lr3/k$a;->c:Ljava/lang/Long;

    if-nez v6, :cond_1bb

    const-string v6, " eventUptimeMs"

    invoke-virtual {v5, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_1bb
    iget-object v6, v3, Lr3/k$a;->f:Ljava/lang/Long;

    if-nez v6, :cond_1c5

    const-string v6, " timezoneOffsetSeconds"

    invoke-static {v5, v6}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_1c5
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1fe

    new-instance v23, Lr3/k;

    iget-object v5, v3, Lr3/k$a;->a:Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v24

    iget-object v5, v3, Lr3/k$a;->b:Ljava/lang/Integer;

    iget-object v6, v3, Lr3/k$a;->c:Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v27

    iget-object v6, v3, Lr3/k$a;->d:[B

    iget-object v10, v3, Lr3/k$a;->e:Ljava/lang/String;

    iget-object v12, v3, Lr3/k$a;->f:Ljava/lang/Long;

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v31

    iget-object v3, v3, Lr3/k$a;->g:Lr3/n;

    move-object/from16 v33, v3

    move-object/from16 v26, v5

    move-object/from16 v29, v6

    move-object/from16 v30, v10

    invoke-direct/range {v23 .. v33}, Lr3/k;-><init>(JLjava/lang/Integer;J[BLjava/lang/String;JLr3/s;)V

    move-object/from16 v3, v23

    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1f7
    move-object/from16 v5, v17

    move-object/from16 v3, v22

    const/4 v6, 0x0

    goto/16 :goto_f9

    :cond_1fe
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Missing required properties:"

    invoke-virtual {v2, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_20a
    invoke-virtual {v7, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v10, "Received event of unsupported encoding "

    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ". Skipping..."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1f7

    :cond_225
    move-object/from16 v22, v3

    new-instance v12, Lr3/l;

    move-object/from16 v20, v9

    move-object/from16 v17, v11

    invoke-direct/range {v12 .. v20}, Lr3/l;-><init>(JJLr3/j;Ljava/lang/Integer;Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-virtual {v4, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v6, 0x0

    goto/16 :goto_4a

    :cond_236
    new-instance v3, Lr3/i;

    invoke-direct {v3, v4}, Lr3/i;-><init>(Ljava/util/ArrayList;)V

    iget-object v0, v0, Lt3/a;->b:[B

    sget-object v4, Lt3/f$a;->c:Lt3/f$a;

    const-wide/16 v5, -0x1

    iget-object v10, v1, Lq3/b;->d:Ljava/net/URL;

    if-eqz v0, :cond_25e

    :try_start_245
    invoke-static {v0}, Lq3/a;->a([B)Lq3/a;

    move-result-object v0

    iget-object v11, v0, Lq3/a;->b:Ljava/lang/String;

    if-eqz v11, :cond_24e

    goto :goto_24f

    :cond_24e
    move-object v11, v9

    :goto_24f
    iget-object v0, v0, Lq3/a;->a:Ljava/lang/String;

    if-eqz v0, :cond_25f

    invoke-static {v0}, Lq3/b;->c(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v10
    :try_end_257
    .catch Ljava/lang/IllegalArgumentException; {:try_start_245 .. :try_end_257} :catch_258

    goto :goto_25f

    :catch_258
    new-instance v0, Lt3/b;

    invoke-direct {v0, v4, v5, v6}, Lt3/b;-><init>(Lt3/f$a;J)V

    return-object v0

    :cond_25e
    move-object v11, v9

    :cond_25f
    :goto_25f
    :try_start_25f
    new-instance v0, Lq3/b$a;

    invoke-direct {v0, v10, v3, v11}, Lq3/b$a;-><init>(Ljava/net/URL;Lr3/i;Ljava/lang/String;)V

    new-instance v3, Lh3/r;

    invoke-direct {v3, v1}, Lh3/r;-><init>(Lq3/b;)V

    const/4 v10, 0x5

    :cond_26a
    invoke-virtual {v3, v0}, Lh3/r;->a(Lq3/b$a;)Lq3/b$b;

    move-result-object v11

    iget-object v12, v11, Lq3/b$b;->b:Ljava/net/URL;

    if-eqz v12, :cond_28d

    invoke-static {v8}, Lh3/k;->b(Ljava/lang/String;)Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Following redirect to: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    new-instance v13, Lq3/b$a;

    iget-object v14, v0, Lq3/b$a;->b:Lr3/i;

    iget-object v0, v0, Lq3/b$a;->c:Ljava/lang/String;

    invoke-direct {v13, v12, v14, v0}, Lq3/b$a;-><init>(Ljava/net/URL;Lr3/i;Ljava/lang/String;)V

    move-object v0, v13

    goto :goto_28e

    :cond_28d
    move-object v0, v9

    :goto_28e
    if-eqz v0, :cond_295

    add-int/lit8 v10, v10, -0x1

    const/4 v12, 0x1

    if-ge v10, v12, :cond_26a

    :cond_295
    iget v0, v11, Lq3/b$b;->a:I

    const/16 v3, 0xc8

    if-ne v0, v3, :cond_2a7

    iget-wide v3, v11, Lq3/b$b;->c:J

    new-instance v0, Lt3/b;

    sget-object v9, Lt3/f$a;->a:Lt3/f$a;

    invoke-direct {v0, v9, v3, v4}, Lt3/b;-><init>(Lt3/f$a;J)V

    return-object v0

    :catch_2a5
    move-exception v0

    goto :goto_2bc

    :cond_2a7
    const/16 v3, 0x1f4

    if-ge v0, v3, :cond_2b6

    const/16 v3, 0x194

    if-ne v0, v3, :cond_2b0

    goto :goto_2b6

    :cond_2b0
    new-instance v0, Lt3/b;

    invoke-direct {v0, v4, v5, v6}, Lt3/b;-><init>(Lt3/f$a;J)V

    return-object v0

    :cond_2b6
    :goto_2b6
    new-instance v0, Lt3/b;

    invoke-direct {v0, v2, v5, v6}, Lt3/b;-><init>(Lt3/f$a;J)V
    :try_end_2bb
    .catch Ljava/io/IOException; {:try_start_25f .. :try_end_2bb} :catch_2a5

    return-object v0

    :goto_2bc
    const-string v3, "Could not make request to the backend"

    invoke-virtual {v7, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v0, Lt3/b;

    invoke-direct {v0, v2, v5, v6}, Lt3/b;-><init>(Lt3/f$a;J)V

    return-object v0
.end method

.method public final b(Ls3/a;)Ls3/a;
    .registers 8

    iget-object v0, p0, Lq3/b;->b:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    invoke-virtual {p1}, Ls3/f;->i()Ls3/a$a;

    move-result-object p1

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    iget-object v2, p1, Ls3/a$a;->f:Ljava/util/HashMap;

    const-string v3, "Property \"autoMetadata\" has not been set"

    if-eqz v2, :cond_11a

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "sdk-version"

    invoke-virtual {v2, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "model"

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Ls3/f$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "hardware"

    sget-object v2, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Ls3/f$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "device"

    sget-object v2, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Ls3/f$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "product"

    sget-object v2, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Ls3/f$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "os-uild"

    sget-object v2, Landroid/os/Build;->ID:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Ls3/f$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "manufacturer"

    sget-object v2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Ls3/f$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "fingerprint"

    sget-object v2, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Ls3/f$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v1

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v1

    div-int/lit16 v1, v1, 0x3e8

    int-to-long v1, v1

    iget-object v4, p1, Ls3/a$a;->f:Ljava/util/HashMap;

    if-eqz v4, :cond_114

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "tz-offset"

    invoke-virtual {v4, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, -0x1

    if-nez v0, :cond_76

    sget-object v2, Lr3/s$b;->a:Landroid/util/SparseArray;

    const/4 v2, -0x1

    goto :goto_7a

    :cond_76
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v2

    :goto_7a
    iget-object v4, p1, Ls3/a$a;->f:Ljava/util/HashMap;

    if-eqz v4, :cond_10e

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v5, "net-type"

    invoke-virtual {v4, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x0

    if-nez v0, :cond_8e

    sget-object v0, Lr3/s$a;->a:Landroid/util/SparseArray;

    :cond_8c
    const/4 v0, 0x0

    goto :goto_a3

    :cond_8e
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getSubtype()I

    move-result v0

    if-ne v0, v1, :cond_99

    sget-object v0, Lr3/s$a;->a:Landroid/util/SparseArray;

    const/16 v0, 0x64

    goto :goto_a3

    :cond_99
    sget-object v4, Lr3/s$a;->a:Landroid/util/SparseArray;

    invoke-virtual {v4, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lr3/s$a;

    if-eqz v4, :cond_8c

    :goto_a3
    iget-object v4, p1, Ls3/a$a;->f:Ljava/util/HashMap;

    if-eqz v4, :cond_108

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v3, "mobile-subtype"

    invoke-virtual {v4, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v0

    const-string v3, "country"

    invoke-virtual {p1, v3, v0}, Ls3/f$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v3, "locale"

    invoke-virtual {p1, v3, v0}, Ls3/f$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "phone"

    iget-object v3, p0, Lq3/b;->c:Landroid/content/Context;

    invoke-virtual {v3, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v0

    const-string v4, "mcc_mnc"

    invoke-virtual {p1, v4, v0}, Ls3/f$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_dd
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget v1, v0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_eb
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_dd .. :try_end_eb} :catch_ec

    goto :goto_fa

    :catch_ec
    move-exception v0

    const-string v2, "TransportRuntime."

    const-string v3, "CctTransportBackend"

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Unable to find version code for package"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_fa
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "application_build"

    invoke-virtual {p1, v1, v0}, Ls3/f$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ls3/a$a;->b()Ls3/a;

    move-result-object p1

    return-object p1

    :cond_108
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_10e
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_114
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_11a
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class q3.b.a (q3.b$a)
.class public final Lq3/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/net/URL;

.field public final b:Lr3/i;

.field public final c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/net/URL;Lr3/i;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq3/b$a;->a:Ljava/net/URL;

    iput-object p2, p0, Lq3/b$a;->b:Lr3/i;

    iput-object p3, p0, Lq3/b$a;->c:Ljava/lang/String;

    return-void
.end method

###### Class q3.b.C0307b (q3.b$b)
.class public final Lq3/b$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:I

.field public final b:Ljava/net/URL;

.field public final c:J


# direct methods
.method public constructor <init>(ILjava/net/URL;J)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lq3/b$b;->a:I

    iput-object p2, p0, Lq3/b$b;->b:Ljava/net/URL;

    iput-wide p3, p0, Lq3/b$b;->c:J

    return-void
.end method
