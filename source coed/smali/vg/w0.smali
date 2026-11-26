###### Class vg.w0 (vg.w0)
.class public final Lvg/w0;
.super Log/m;


# instance fields
.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public final d:Lvg/v0;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-wide v0, 0x4f5f00000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Log/m;-><init>()V

    new-instance v0, Lvg/v0;

    invoke-direct {v0, p0}, Lvg/v0;-><init>(Lvg/w0;)V

    iput-object v0, p0, Lvg/w0;->d:Lvg/v0;

    return-void
.end method

.method public static O(Lvg/w0;Ljh/j;Ljava/lang/String;I)Ljava/util/List;
    .registers 12

    and-int/lit8 v0, p3, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p1, v1

    :cond_6
    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_b

    move-object p2, v1

    :cond_b
    sget-object p3, Lxa/k;->a:[Ljava/lang/String;

    if-eqz p2, :cond_16

    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {p2}, Lag/k;->i(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    goto :goto_3d

    :cond_16
    if-eqz p1, :cond_1ac

    iget-object p2, p1, Ljh/j;->l:Ljava/lang/String;

    if-nez p2, :cond_1e

    goto/16 :goto_1ac

    :cond_1e
    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {p2}, Lag/k;->i(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    const-wide v2, 0x4ed300000000L

    invoke-static {v2, v3, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_38

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_39

    :cond_38
    move-object p2, v1

    :goto_39
    invoke-static {p2}, Lag/k;->i(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    :goto_3d
    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_44

    goto :goto_45

    :cond_44
    move-object p2, v1

    :goto_45
    if-nez p2, :cond_49

    goto/16 :goto_1ac

    :cond_49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-wide v2, 0x4ed700000000L

    invoke-static {v2, v3, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v2, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v6, 0x4ede00000000L

    invoke-static {v6, v7, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0xc8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v6, Lcc/j;

    invoke-direct {v6, v2, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x2

    new-array v2, v2, [Lcc/j;

    aput-object v5, v2, v3

    const/4 v4, 0x1

    aput-object v6, v2, v4

    invoke-static {v2}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v2

    invoke-static {p2, v2}, Ldc/b0;->i(Ljava/util/Map;Ljava/util/Map;)Ljava/util/LinkedHashMap;

    move-result-object p2

    invoke-virtual {p0, p2}, Lvg/w0;->N(Ljava/util/Map;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_8d

    goto/16 :goto_1ac

    :cond_8d
    const-wide v4, 0x4ee400000000L

    invoke-static {v4, v5, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_1ab

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-lez p2, :cond_a3

    goto :goto_a4

    :cond_a3
    move-object p0, v1

    :goto_a4
    if-eqz p0, :cond_1ab

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p2

    invoke-static {v3, p2}, Luc/j;->w(II)Luc/f;

    move-result-object p2

    invoke-virtual {p2}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_b2
    :goto_b2
    move-object v2, p2

    check-cast v2, Luc/e;

    iget-boolean v2, v2, Luc/e;->c:Z

    if-eqz v2, :cond_1ab

    move-object v2, p2

    check-cast v2, Luc/e;

    invoke-virtual {v2}, Luc/e;->nextInt()I

    move-result v2

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-wide v3, 0x4eea00000000L

    invoke-static {v3, v4, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x4eef00000000L

    invoke-static {v4, v5, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    const-wide v5, 0x4ef600000000L

    invoke-static {v5, v6, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v4, :cond_ef

    if-eqz v3, :cond_b2

    :cond_ef
    new-instance v5, Ljh/j;

    if-eqz v4, :cond_f6

    sget-object v4, Lng/j;->g:Lng/j;

    goto :goto_f8

    :cond_f6
    sget-object v4, Lng/j;->d:Lng/j;

    :goto_f8
    invoke-direct {v5, p1, v4}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    const-wide v6, 0x4f0200000000L

    invoke-static {v6, v7, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v6, 0x4f0800000000L

    invoke-static {v6, v7, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljh/j;->k(Ljava/lang/String;)V

    iget-object v4, v5, Ljh/j;->c:Lfg/c;

    const-wide v6, 0x4f1700000000L

    invoke-static {v6, v7, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v4, Lfg/c;->p:Ljava/lang/String;

    const-wide v6, 0x4f1b00000000L

    invoke-static {v6, v7, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Ljh/j;->j:Ljava/lang/String;

    iget-object v4, v5, Ljh/j;->c:Lfg/c;

    const-wide v6, 0x4f1f00000000L

    invoke-static {v6, v7, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    iput v6, v4, Lfg/c;->f:I

    if-eqz v3, :cond_180

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-wide v6, 0x4f2400000000L

    invoke-static {v6, v7, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v6, Lag/k;->a:Lcc/n;

    const-wide v6, 0x4f2800000000L    # 4.30001227081203E-310

    invoke-static {v6, v7, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_172

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_173

    :cond_172
    move-object v6, v1

    :goto_173
    invoke-static {v6}, Lag/k;->i(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Ljh/j;->l:Ljava/lang/String;

    :cond_180
    iget-object v3, v5, Ljh/j;->c:Lfg/c;

    const-wide v6, 0x4f3000000000L

    invoke-static {v6, v7, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lfg/c;->b:Ljava/lang/String;

    iget-object v3, v5, Ljh/j;->c:Lfg/c;

    const-wide v6, 0x4f3c00000000L

    invoke-static {v6, v7, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lfg/c;->o:I

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_b2

    :cond_1ab
    return-object v0

    :cond_1ac
    :goto_1ac
    sget-object p0, Ldc/u;->a:Ldc/u;

    return-object p0
.end method


# virtual methods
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

    sget-object v0, Ldc/u;->a:Ldc/u;

    return-object v0
.end method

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

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-wide v2, 0x4e2100000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v2, 0x0

    sget-object v3, Ldc/u;->a:Ldc/u;

    if-nez v1, :cond_2a6

    sget-object v1, Ldc/v;->a:Ldc/v;

    invoke-virtual {v0, v1}, Lvg/w0;->N(Ljava/util/Map;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_1d

    goto/16 :goto_2aa

    :cond_1d
    const-wide v5, 0x4e4800000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_76

    const-wide v5, 0x4e4d00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    const-wide v6, 0x4e5200000000L

    invoke-static {v6, v7, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_76

    move-object/from16 v5, p2

    iget-object v2, v5, Lah/d5$a;->a:Ljava/util/concurrent/ConcurrentLinkedQueue;

    const-wide v5, 0x4e5800000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_64

    const-wide v5, 0x4e6400000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_64
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "error "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    return-object v3

    :cond_76
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const-wide v5, 0x4e6c00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_90

    iput-object v5, v0, Lvg/w0;->b:Ljava/lang/String;

    :cond_90
    const-wide v5, 0x4e7000000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    const/4 v6, 0x0

    if-eqz v5, :cond_129

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    invoke-static {v6, v7}, Luc/j;->w(II)Luc/f;

    move-result-object v7

    invoke-virtual {v7}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_ac
    move-object v8, v7

    check-cast v8, Luc/e;

    iget-boolean v8, v8, Luc/e;->c:Z

    if-eqz v8, :cond_129

    move-object v8, v7

    check-cast v8, Luc/e;

    invoke-virtual {v8}, Luc/e;->nextInt()I

    move-result v8

    invoke-virtual {v5, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-wide v9, 0x4e7600000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_d2

    goto :goto_ac

    :cond_d2
    const-wide v10, 0x4e7c00000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_e2

    goto :goto_ac

    :cond_e2
    const-wide v10, 0x4e8400000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    const-wide v10, 0x4e8b00000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    new-instance v10, Ljh/j;

    sget-object v11, Lng/j;->d:Lng/j;

    invoke-direct {v10, v2, v11}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v10, v9}, Ljh/j;->k(Ljava/lang/String;)V

    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    const-wide v11, 0x4e9100000000L

    invoke-static {v11, v12, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    sget-object v12, Lag/k;->a:Lcc/n;

    invoke-virtual {v8}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lag/k;->i(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v8

    invoke-virtual {v9, v11, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v9}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v10, Ljh/j;->l:Ljava/lang/String;

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ac

    :cond_129
    const-wide v7, 0x4e9500000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_2a4

    const-wide v7, 0x4e9e00000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    if-eqz v5, :cond_276

    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v8

    invoke-static {v6, v8}, Luc/j;->w(II)Luc/f;

    move-result-object v8

    invoke-virtual {v8}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_158
    move-object v9, v8

    check-cast v9, Luc/e;

    iget-boolean v9, v9, Luc/e;->c:Z

    if-eqz v9, :cond_1f9

    move-object v9, v8

    check-cast v9, Luc/e;

    invoke-virtual {v9}, Luc/e;->nextInt()I

    move-result v9

    new-instance v10, Ljava/util/LinkedHashMap;

    invoke-direct {v10}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v5, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    const-wide v11, 0x4ea600000000L

    invoke-static {v11, v12, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_185

    move-object/from16 p1, v3

    goto :goto_1f4

    :cond_185
    const-wide v12, 0x4eac00000000L

    invoke-static {v12, v13, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    if-eqz v9, :cond_1e9

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v12

    invoke-static {v6, v12}, Luc/j;->w(II)Luc/f;

    move-result-object v12

    invoke-virtual {v12}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_1a0
    move-object v13, v12

    check-cast v13, Luc/e;

    iget-boolean v13, v13, Luc/e;->c:Z

    if-eqz v13, :cond_1e9

    move-object v13, v12

    check-cast v13, Luc/e;

    invoke-virtual {v13}, Luc/e;->nextInt()I

    move-result v13

    invoke-virtual {v9, v13}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    const-wide v14, 0x4eb200000000L

    invoke-static {v14, v15, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move-object/from16 p1, v3

    const-wide v2, 0x4eb800000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1d9

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1da

    :cond_1d9
    const/4 v2, 0x0

    :goto_1da
    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v14, :cond_1e5

    if-eqz v2, :cond_1e5

    invoke-interface {v10, v14, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1e5
    move-object/from16 v3, p1

    const/4 v2, 0x0

    goto :goto_1a0

    :cond_1e9
    move-object/from16 p1, v3

    invoke-interface {v10}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1f4

    invoke-interface {v7, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1f4
    :goto_1f4
    move-object/from16 v3, p1

    const/4 v2, 0x0

    goto/16 :goto_158

    :cond_1f9
    move-object/from16 p1, v3

    invoke-virtual {v7}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_203
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_273

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    new-instance v6, Ljh/j;

    sget-object v7, Lng/j;->f:Lng/j;

    const/4 v15, 0x0

    invoke-direct {v6, v15, v7}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v6, v5}, Ljh/j;->k(Ljava/lang/String;)V

    move-object/from16 v5, p1

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_233
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_270

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    new-instance v8, Ljh/j;

    sget-object v9, Lng/j;->d:Lng/j;

    invoke-direct {v8, v6, v9}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljh/j;->k(Ljava/lang/String;)V

    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    const-wide v10, 0x4ec000000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v9, v10, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v9}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v8, Ljh/j;->l:Ljava/lang/String;

    iget-object v7, v6, Ljh/j;->d:Lag/y;

    invoke-virtual {v7, v8}, Lag/y;->add(Ljava/lang/Object;)Z

    goto :goto_233

    :cond_270
    move-object/from16 p1, v5

    goto :goto_203

    :cond_273
    move-object/from16 v5, p1

    goto :goto_277

    :cond_276
    move-object v5, v3

    :goto_277
    const-wide v2, 0x4ec400000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_2a5

    const-wide v2, 0x4ecb00000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_29a

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_29b

    :cond_29a
    const/4 v2, 0x0

    :goto_29b
    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2a5

    iput-object v1, v0, Lvg/w0;->c:Ljava/lang/String;

    return-object v5

    :cond_2a4
    move-object v5, v3

    :cond_2a5
    return-object v5

    :cond_2a6
    iget-object v2, v1, Ljh/j;->l:Ljava/lang/String;

    if-nez v2, :cond_2ab

    :goto_2aa
    return-object v3

    :cond_2ab
    const/4 v2, 0x4

    const/4 v15, 0x0

    invoke-static {v0, v1, v15, v2}, Lvg/w0;->O(Lvg/w0;Ljh/j;Ljava/lang/String;I)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method public final N(Ljava/util/Map;)Lorg/json/JSONObject;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lorg/json/JSONObject;"
        }
    .end annotation

    iget-object v0, p0, Lvg/w0;->b:Ljava/lang/String;

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v0, :cond_24

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_c

    goto :goto_d

    :cond_c
    move-object v0, v2

    :goto_d
    iget-object v0, v0, Log/a0$a;->e:Ljava/lang/String;

    if-eqz v0, :cond_1f

    const-wide v3, 0x4e1f00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_20

    :cond_1f
    move-object v0, v2

    :goto_20
    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_24
    if-nez v0, :cond_28

    goto/16 :goto_f7

    :cond_28
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-wide v4, 0x4e2500000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Log/m;->a:Log/a0$a;

    if-eqz v5, :cond_3b

    goto :goto_3c

    :cond_3b
    move-object v5, v2

    :goto_3c
    iget-object v5, v5, Log/a0$a;->e:Ljava/lang/String;

    if-eqz v5, :cond_5d

    const-wide v6, 0x4e1700000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_5d

    const-wide v6, 0x4e1d00000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_5e

    :cond_5d
    move-object v5, v2

    :goto_5e
    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x4e2900000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x4e2d00000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_82
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_bc

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    instance-of v6, v4, Ljava/lang/Integer;

    if-eqz v6, :cond_a6

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_82

    :cond_a6
    instance-of v6, v4, Ljava/lang/Long;

    if-eqz v6, :cond_b4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    invoke-virtual {v3, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    goto :goto_82

    :cond_b4
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_82

    :cond_bc
    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide v4, 0x4e3600000000L

    invoke-static {v4, v5}, Lxa/k;->a(J)Ljava/lang/String;

    sget-object p1, Lbg/f;->a:Lbg/f;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v3, 0x7a

    invoke-static {v0, p1, v3, v2}, Lbg/f;->c(Ljava/lang/String;Ljava/lang/String;ILjava/util/Map;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v3, 0x4e3e00000000L

    invoke-static {v3, v4}, Lxa/k;->a(J)Ljava/lang/String;

    if-eqz p1, :cond_f7

    const-wide v3, 0x4e4600000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_f1

    goto :goto_f7

    :cond_f1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_f7
    :goto_f7
    return-object v2
.end method

.method public final f(Lng/e;)Ljava/lang/String;
    .registers 4

    const-wide v0, 0x4e0f00000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 p1, 0x0

    return-object p1
.end method

.method public final k()Lpc/r;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lpc/r<",
            "Ljava/lang/Integer;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Ljh/j;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lvg/w0;->d:Lvg/v0;

    return-object v0
.end method

###### Class vg.v0 (vg.v0)
.class public final synthetic Lvg/v0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/r;


# instance fields
.field public final synthetic a:Lvg/w0;


# direct methods
.method public synthetic constructor <init>(Lvg/w0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/v0;->a:Lvg/w0;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Ljava/util/concurrent/atomic/AtomicInteger;

    check-cast p3, Ljava/lang/String;

    check-cast p4, Ljava/lang/Integer;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide p1, 0x4f4500000000L

    sget-object p4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {p1, p2, p4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide p1, 0x4f5100000000L

    invoke-static {p1, p2, p4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lvg/v0;->a:Lvg/w0;

    iget-object p2, p1, Lvg/w0;->c:Ljava/lang/String;

    if-nez p2, :cond_29

    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1

    :cond_29
    const-wide v0, 0x4f5300000000L

    invoke-static {v0, v1, p4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    const/4 v0, 0x1

    invoke-static {p2, p4, p3, v0}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x3

    const/4 p4, 0x0

    invoke-static {p1, p4, p2, p3}, Lvg/w0;->O(Lvg/w0;Ljh/j;Ljava/lang/String;I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
