###### Class bg.e (bg.e)
.class public final synthetic Lbg/e;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lbg/e;->a:I

    iput-object p1, p0, Lbg/e;->b:Ljava/lang/Object;

    iput-object p2, p0, Lbg/e;->c:Ljava/lang/Object;

    iput-object p3, p0, Lbg/e;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lwh/e;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x4

    iput v0, p0, Lbg/e;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbg/e;->d:Ljava/lang/Object;

    iput-object p2, p0, Lbg/e;->b:Ljava/lang/Object;

    iput-object p3, p0, Lbg/e;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16

    iget v0, p0, Lbg/e;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_2f2

    iget-object v0, p0, Lbg/e;->d:Ljava/lang/Object;

    check-cast v0, Lwh/e;

    iget-object v1, p0, Lbg/e;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lbg/e;->c:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    const-wide v3, 0x8b900000000L

    sget-object v5, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, v2, p1}, Lwh/e;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_29
    iget-object v0, p0, Lbg/e;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v3, p0, Lbg/e;->c:Ljava/lang/Object;

    check-cast v3, Loh/s2;

    iget-object v4, p0, Lbg/e;->d:Ljava/lang/Object;

    check-cast v4, Log/o;

    check-cast p1, Ljava/lang/String;

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    const-wide v6, 0x6ed500000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_7c

    :cond_4e
    if-nez p1, :cond_64

    iget-object p1, v3, Loh/s2;->V:Loh/s2$a;

    if-nez p1, :cond_5d

    const-wide v6, 0x6ed700000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_5e

    :cond_5d
    move-object v1, p1

    :goto_5e
    iget-object p1, v1, Loh/s2$a;->m:Ljava/util/LinkedHashMap;

    invoke-interface {p1, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_77

    :cond_64
    iget-object v0, v3, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_71

    const-wide v6, 0x6ed900000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_72

    :cond_71
    move-object v1, v0

    :goto_72
    iget-object v0, v1, Loh/s2$a;->m:Ljava/util/LinkedHashMap;

    invoke-interface {v0, v4, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_77
    invoke-virtual {v3, v2}, Loh/s2;->X(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_7c
    return-object p1

    :pswitch_7d
    iget-object v0, p0, Lbg/e;->b:Ljava/lang/Object;

    check-cast v0, Lmg/n;

    iget-object v3, p0, Lbg/e;->c:Ljava/lang/Object;

    check-cast v3, Ljava/util/ArrayList;

    iget-object v4, p0, Lbg/e;->d:Ljava/lang/Object;

    check-cast v4, Lmg/r;

    check-cast p1, Lag/n;

    sget-object v5, Ldc/v;->a:Ldc/v;

    const-wide v6, 0x6b00000000L

    sget-object v8, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v6, v7, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-boolean v6, v0, Lmg/n;->c:Z

    const/4 v7, 0x0

    if-eqz v6, :cond_fe

    sget-object v6, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lkg/g3;->j:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Lkg/g3;

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    array-length v9, v6

    const/4 v10, 0x0

    :goto_b0
    if-ge v10, v9, :cond_d2

    aget-object v11, v6, v10

    iget-boolean v12, v11, Lkg/g3;->e:Z

    if-eqz v12, :cond_cf

    invoke-virtual {v11}, Lkg/g3;->x()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_cf

    invoke-virtual {v11}, Lkg/g3;->x()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11}, Lkg/g3;->v()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_cf

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_cf
    add-int/lit8 v10, v10, 0x1

    goto :goto_b0

    :cond_d2
    invoke-static {v8}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v6

    invoke-static {v6}, Ldc/a0;->c(I)I

    move-result v6

    const/16 v9, 0x10

    if-ge v6, v9, :cond_e0

    const/16 v6, 0x10

    :cond_e0
    new-instance v9, Ljava/util/LinkedHashMap;

    invoke-direct {v9, v6}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v10, 0x0

    :goto_ea
    if-ge v10, v6, :cond_ff

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Lkg/g3;

    iget-object v12, v11, Lkg/g3;->a:Ljava/lang/String;

    invoke-virtual {v11}, Lkg/g3;->x()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v9, v12, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_ea

    :cond_fe
    move-object v9, v5

    :cond_ff
    invoke-virtual {p1, v9}, Lag/n;->b(Ljava/util/Map;)V

    iget-boolean v6, v0, Lmg/n;->c:Z

    if-eqz v6, :cond_16f

    sget-object v6, Lah/e2;->a:Lah/e2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->d:Lah/p2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v12, "126"

    const-string v13, "127"

    const-string v8, "117"

    const-string v9, "118"

    const-string v10, "119"

    const-string v11, "125"

    filled-new-array/range {v8 .. v13}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lwc/m;->y([Ljava/lang/Object;)Lwc/h;

    move-result-object v6

    new-instance v8, Lah/t1;

    invoke-direct {v8, v2}, Lah/t1;-><init>(I)V

    invoke-static {v6, v8}, Lwc/q;->D(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v6

    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v9, Lwc/f$a;

    invoke-direct {v9, v6}, Lwc/f$a;-><init>(Lwc/f;)V

    :goto_137
    invoke-virtual {v9}, Lwc/f$a;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_14b

    invoke-virtual {v9}, Lwc/f$a;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcc/j;

    iget-object v10, v6, Lcc/j;->a:Ljava/lang/Object;

    iget-object v6, v6, Lcc/j;->b:Ljava/lang/Object;

    invoke-interface {v8, v10, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_137

    :cond_14b
    invoke-interface {v8}, Ljava/util/Map;->size()I

    move-result v6

    if-eqz v6, :cond_16f

    if-eq v6, v2, :cond_155

    move-object v5, v8

    goto :goto_16f

    :cond_155
    invoke-virtual {v8}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6, v5}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v5

    :cond_16f
    :goto_16f
    invoke-virtual {p1, v5}, Lag/n;->b(Ljava/util/Map;)V

    iget-boolean v5, v0, Lmg/n;->a:Z

    if-nez v5, :cond_178

    move-object v5, v1

    goto :goto_18f

    :cond_178
    invoke-virtual {v0}, Lmg/n;->a()Z

    move-result v5

    if-eqz v5, :cond_187

    sget-object v5, Log/a0;->a:Log/a0;

    sget-object v5, Log/a0;->b:Ljava/lang/Object;

    invoke-static {v5}, Log/a0;->q(Ljava/util/List;)Ljava/lang/String;

    move-result-object v5

    goto :goto_18f

    :cond_187
    sget-object v5, Log/a0;->a:Log/a0;

    sget-object v5, Log/a0;->c:Ljava/util/List;

    invoke-static {v5}, Log/a0;->q(Ljava/util/List;)Ljava/lang/String;

    move-result-object v5

    :goto_18f
    invoke-virtual {p1, v5}, Lag/n;->e(Ljava/lang/String;)V

    iget-boolean v5, v0, Lmg/n;->b:Z

    if-nez v5, :cond_197

    goto :goto_1c2

    :cond_197
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->h:Lah/d5;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    new-instance v6, Lorg/json/JSONArray;

    iget-object v8, v1, Lah/d5;->e:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-direct {v6, v8}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string v8, "hidden"

    invoke-virtual {v5, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v6, Lorg/json/JSONArray;

    iget-object v1, v1, Lah/d5;->g:Ljava/util/Set;

    invoke-direct {v6, v1}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string v1, "fav"

    invoke-virtual {v5, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1c2
    invoke-virtual {p1, v1}, Lag/n;->e(Ljava/lang/String;)V

    sget-object v1, Lcg/k;->a:Landroid/content/Context;

    invoke-virtual {v0}, Lmg/n;->a()Z

    move-result v1

    new-instance v5, Lcom/unity3d/services/core/configuration/b;

    invoke-direct {v5, v0, v4}, Lcom/unity3d/services/core/configuration/b;-><init>(Lmg/n;Lmg/r;)V

    new-instance v0, Ljava/io/StringWriter;

    const/16 v4, 0x1000

    invoke-direct {v0, v4}, Ljava/io/StringWriter;-><init>(I)V

    new-instance v4, Landroid/util/JsonWriter;

    invoke-direct {v4, v0}, Landroid/util/JsonWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v4}, Landroid/util/JsonWriter;->beginObject()Landroid/util/JsonWriter;

    sget-object v6, Lcg/l;->z:Ljc/a;

    new-instance v8, Ldc/r;

    invoke-direct {v8, v6}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v6, Lah/n5;

    invoke-direct {v6, v2}, Lah/n5;-><init>(I)V

    invoke-static {v8, v6}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v2

    new-instance v6, Lwc/f$a;

    invoke-direct {v6, v2}, Lwc/f$a;-><init>(Lwc/f;)V

    :cond_1f4
    invoke-virtual {v6}, Lwc/f$a;->hasNext()Z

    move-result v2

    const-string v8, "<none>"

    if-eqz v2, :cond_21f

    invoke-virtual {v6}, Lwc/f$a;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcg/l;

    new-instance v9, Lcg/b;

    invoke-direct {v9, v2, v5, v4, v7}, Lcg/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v9, v8}, Lcg/b;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean v2, v2, Lcg/l;->d:Z

    if-eqz v2, :cond_1f4

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v8, 0x0

    :goto_213
    if-ge v8, v2, :cond_1f4

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v9, v10}, Lcg/b;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_213

    :cond_21f
    sget-object v2, Lcg/z;->m:Lag/z;

    new-instance v2, Lcg/c;

    invoke-direct {v2, v1}, Lcg/c;-><init>(Z)V

    invoke-static {v2}, Lcg/z$a;->a(Lpc/l;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_230
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_25a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcg/z;

    new-instance v5, Lah/g;

    const/4 v6, 0x2

    invoke-direct {v5, v6, v2, v4}, Lah/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5, v8}, Lah/g;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean v2, v2, Lcg/z;->j:Z

    if-eqz v2, :cond_230

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v6, 0x0

    :goto_24e
    if-ge v6, v2, :cond_230

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v5, v9}, Lah/g;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_24e

    :cond_25a
    invoke-virtual {v4}, Landroid/util/JsonWriter;->endObject()Landroid/util/JsonWriter;

    invoke-virtual {v4}, Landroid/util/JsonWriter;->close()V

    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lag/n;->e(Ljava/lang/String;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_26a
    iget-object v0, p0, Lbg/e;->b:Ljava/lang/Object;

    check-cast v0, Lkg/z0;

    iget-object v2, p0, Lbg/e;->c:Ljava/lang/Object;

    check-cast v2, Lkg/k;

    iget-object v3, p0, Lbg/e;->d:Ljava/lang/Object;

    check-cast v3, Lkg/z0;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v4, v0, Lkg/z0;->i:Lcg/z;

    invoke-virtual {v4, p1}, Lcg/z;->e(Ljava/lang/Object;)V

    iget-object p1, v0, Lkg/z0;->o:Lpc/l;

    if-eqz p1, :cond_288

    invoke-interface {p1, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_288
    invoke-static {v2, v3, v0, v1}, Lkg/v0;->e(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_28e
    iget-object v0, p0, Lbg/e;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v3, p0, Lbg/e;->c:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, p0, Lbg/e;->d:Ljava/lang/Object;

    check-cast v4, Ljava/util/Map;

    check-cast p1, Lokhttp3/Request$Builder;

    if-eqz v0, :cond_2ab

    sget-object v1, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;

    invoke-virtual {v1, v3}, Lokhttp3/MediaType$Companion;->get(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v1

    sget-object v2, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    invoke-virtual {v2, v0, v1}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v0

    goto :goto_2eb

    :cond_2ab
    if-eqz v4, :cond_2e1

    new-instance v0, Lokhttp3/MultipartBody$Builder;

    invoke-direct {v0, v1, v2, v1}, Lokhttp3/MultipartBody$Builder;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/g;)V

    sget-object v1, Lokhttp3/MultipartBody;->FORM:Lokhttp3/MediaType;

    invoke-virtual {v0, v1}, Lokhttp3/MultipartBody$Builder;->setType(Lokhttp3/MediaType;)Lokhttp3/MultipartBody$Builder;

    move-result-object v0

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2c0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2dc

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    goto :goto_2c0

    :cond_2dc
    invoke-virtual {v0}, Lokhttp3/MultipartBody$Builder;->build()Lokhttp3/MultipartBody;

    move-result-object v0

    goto :goto_2eb

    :cond_2e1
    sget-object v0, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    const-string v1, ""

    sget-object v2, Lokhttp3/MultipartBody;->FORM:Lokhttp3/MediaType;

    invoke-virtual {v0, v1, v2}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v0

    :goto_2eb
    invoke-virtual {p1, v0}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_2f2
    .packed-switch 0x0
        :pswitch_28e
        :pswitch_26a
        :pswitch_7d
        :pswitch_29
    .end packed-switch
.end method

###### Class cg.c (cg.c)
.class public final synthetic Lcg/c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Z


# direct methods
.method public synthetic constructor <init>(Z)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcg/c;->a:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcg/z;

    iget-boolean v0, p1, Lcg/z;->b:Z

    if-nez v0, :cond_7

    goto :goto_f

    :cond_7
    iget-boolean v0, p0, Lcg/c;->a:Z

    if-nez v0, :cond_11

    iget-boolean p1, p1, Lcg/z;->l:Z

    if-eqz p1, :cond_11

    :goto_f
    const/4 p1, 0x0

    goto :goto_12

    :cond_11
    const/4 p1, 0x1

    :goto_12
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
