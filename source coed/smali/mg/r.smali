###### Class mg.r (mg.r)
.class public final Lmg/r;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ljava/util/Map;)Ljava/lang/String;
    .registers 10

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    if-eqz v0, :cond_12

    const-wide v2, 0x2100000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_12
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    invoke-direct {v0, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2a
    :goto_2a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-wide v6, 0x2400000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    const-wide v6, 0x4900000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_63

    goto :goto_bc

    :cond_63
    const-wide v6, 0x4d00000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x0

    invoke-virtual {v5, v3, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    const/16 v6, 0xa

    if-ge v3, v6, :cond_82

    const-wide v6, 0x5100000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    goto :goto_bc

    :cond_82
    const/16 v7, 0x64

    if-ge v3, v7, :cond_97

    const-wide v7, 0x5500000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    div-int/lit8 v3, v3, 0xa

    mul-int/lit8 v3, v3, 0xa

    invoke-virtual {v5, v7, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_bc

    :cond_97
    const/16 v6, 0x3e8

    if-ge v3, v6, :cond_ac

    const-wide v6, 0x5900000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    div-int/lit8 v3, v3, 0x32

    mul-int/lit8 v3, v3, 0x32

    invoke-virtual {v5, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_bc

    :cond_ac
    const-wide v6, 0x5d00000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    div-int/lit16 v3, v3, 0xfa

    mul-int/lit16 v3, v3, 0xfa

    invoke-virtual {v5, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :goto_bc
    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide v6, 0x2700000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_d6

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_d6
    check-cast v6, Ljava/util/List;

    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2a

    invoke-interface {v2, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_2a

    :cond_e6
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_131

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_116
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_126

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_116

    :cond_126
    invoke-virtual {v2, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v5, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-virtual {p0, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_f3

    :cond_131
    invoke-virtual {p0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p0

    const-wide v2, 0x3500000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public final b(Ljava/lang/String;Lmg/o;Ljava/lang/String;)I
    .registers 14

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    const-wide v1, 0x700000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0xc00000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1b

    goto/16 :goto_19a

    :cond_1b
    sget-object v1, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_26
    :goto_26
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ldg/a;

    iget-boolean v5, v5, Ldg/a;->f:Z

    if-nez v5, :cond_26

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_26

    :cond_3b
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v3}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_4a
    if-ge v6, v4, :cond_5e

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Ldg/a;

    iget v7, v7, Ldg/a;->a:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4a

    :cond_5e
    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v3, Lah/e2;->c:Z

    if-nez v3, :cond_19a

    sget-boolean v3, Lah/e2;->k:Z

    if-eqz v3, :cond_6d

    goto/16 :goto_19a

    :cond_6d
    const/16 v3, 0x3e

    invoke-static {p1, v3}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lxc/o;->p0(Ljava/lang/CharSequence;)C

    move-result v6

    add-int/lit8 v6, v6, -0x30

    invoke-static {v2, v4}, Lxc/o;->o0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v7, 0x70

    invoke-static {v4, v7}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v7

    const/16 v8, 0x77

    invoke-static {v4, v8}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v8

    const/16 v9, 0x65

    invoke-static {v4, v9}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v4

    sget-boolean v9, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eq v8, v9, :cond_96

    sget-object p1, Lag/g0;->c:Lcc/n;

    return v2

    :cond_96
    :try_start_96
    invoke-static {v3, p1, p1}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/16 v3, 0xb

    invoke-static {p1, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1
    :try_end_a0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_96 .. :try_end_a0} :catch_198

    const/4 v3, 0x2

    if-eqz v7, :cond_b9

    iget-object v7, p2, Lmg/o;->e:Ljava/lang/String;

    if-eqz v7, :cond_b8

    :try_start_a7
    invoke-static {v7, p1}, Lvh/m;->a(Ljava/lang/String;[B)[B

    move-result-object p1
    :try_end_ab
    .catch Ljava/security/GeneralSecurityException; {:try_start_a7 .. :try_end_ab} :catch_ac

    goto :goto_b9

    :catch_ac
    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide p1, 0x1300000000L

    invoke-static {p1, p2}, Lxa/k;->a(J)Ljava/lang/String;

    const/4 p1, 0x3

    return p1

    :cond_b8
    return v3

    :cond_b9
    :goto_b9
    if-nez p1, :cond_bd

    goto/16 :goto_19a

    :cond_bd
    new-instance v7, Ljava/io/BufferedInputStream;

    new-instance v8, Ljava/io/ByteArrayInputStream;

    invoke-direct {v8, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v7, v8}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-static {v7}, Lag/w;->w(Ljava/io/BufferedInputStream;)Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_19a

    invoke-static {p1}, Landroidx/lifecycle/s;->n(Ljava/io/InputStream;)[B

    move-result-object p1

    new-instance v7, Lmg/p;

    invoke-direct {v7, p2, v1, v6, p0}, Lmg/p;-><init>(Lmg/o;Ljava/util/ArrayList;ILmg/r;)V

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-static {v1}, Loe/g;->b(Ljava/io/InputStream;)Loe/m;

    move-result-object p1

    :try_start_df
    new-instance v1, Lag/m;

    invoke-direct {v1, p1}, Lag/m;-><init>(Loe/m;)V

    invoke-virtual {v7, v1}, Lmg/p;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e7
    .catchall {:try_start_df .. :try_end_e7} :catchall_191

    invoke-virtual {p1}, Loe/m;->close()V

    new-instance p1, Lah/a4;

    invoke-direct {p1}, Lah/a4;-><init>()V

    invoke-virtual {p1}, Lah/a4;->b()V

    sget-object p1, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {}, Lah/b3;->c()V

    iget-boolean p1, p2, Lmg/o;->b:Z

    const/4 v1, 0x0

    if-eqz p1, :cond_118

    sget-object p1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->d()V

    sget-object p1, Lah/e2;->d:Lah/p2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Lah/p2;->k(Z)V

    sget-boolean p1, Lvh/m1;->a:Z

    sget-object p1, Lvh/m1;->d:Landroid/util/LruCache;

    invoke-virtual {p1}, Landroid/util/LruCache;->evictAll()V

    sget-object p1, Lvh/j1;->n:[Ljava/lang/String;

    invoke-static {p1, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_118
    iget-boolean p1, p2, Lmg/o;->c:Z

    if-eqz p1, :cond_121

    sget-object p1, Lah/e2;->i:Lah/v1;

    invoke-virtual {p1}, Lah/v1;->l()V

    :cond_121
    iget-boolean p1, p2, Lmg/o;->a:Z

    if-eqz p1, :cond_156

    sget p1, Ljg/a;->b:I

    or-int/lit8 p1, p1, 0x20

    sget p2, Ljg/a;->b:I

    if-eq p1, p2, :cond_139

    sput p1, Ljg/a;->b:I

    sget-object p1, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance p1, Lbg/d;

    invoke-direct {p1, v3}, Lbg/d;-><init>(I)V

    invoke-static {p1}, Lah/d1;->b(Lpc/l;)V

    :cond_139
    sget-object p1, Lah/e2;->d:Lah/p2;

    const-wide v2, 0x1a00000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2, v1}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    const-wide p1, 0x1e00000000L

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    :cond_156
    sget-object p1, Lah/b3;->b:Ldg/a;

    new-instance p2, Lah/q2;

    invoke-direct {p2, v5}, Lah/q2;-><init>(I)V

    invoke-static {p1, p2}, Lah/b3;->i(Ldg/a;Lpc/a;)V

    if-eqz v4, :cond_190

    if-eqz p3, :cond_190

    new-instance p1, Lch/o;

    invoke-direct {p1}, Lch/o;-><init>()V

    const-wide p1, 0x833f00000000L

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide p1, 0x834400000000L

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v2, 0x835200000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p3}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p2

    new-instance p3, Lzf/a;

    invoke-direct {p3, v1, p1, p2, v5}, Lzf/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    const/4 p1, 0x6

    invoke-static {p3, v1, p1}, Lch/o;->b(Lzf/a;Lpc/l;I)V

    :cond_190
    return v5

    :catchall_191
    move-exception p2

    :try_start_192
    throw p2
    :try_end_193
    .catchall {:try_start_192 .. :try_end_193} :catchall_193

    :catchall_193
    move-exception p3

    invoke-static {p1, p2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p3

    :catch_198
    sget-object p1, Lag/g0;->c:Lcc/n;

    :cond_19a
    :goto_19a
    return v2
.end method

.method public final c(Lmg/n;)Ljava/lang/String;
    .registers 11

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    const-wide/16 v1, 0x0

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-boolean v1, p1, Lmg/n;->a:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_37

    sget-object v1, Log/a0;->a:Log/a0;

    sget-object v1, Log/a0;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Iterable;

    instance-of v3, v1, Ljava/util/Collection;

    if-eqz v3, :cond_21

    move-object v3, v1

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_21

    goto/16 :goto_158

    :cond_21
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_25
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_158

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Log/a0$a;

    invoke-virtual {v3}, Log/a0$a;->b()Z

    move-result v3

    if-nez v3, :cond_25

    :cond_37
    sget-object v1, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_42
    :goto_42
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_57

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ldg/a;

    iget-boolean v5, v5, Ldg/a;->f:Z

    if-nez v5, :cond_42

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_42

    :cond_57
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v3}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_65
    if-ge v5, v4, :cond_79

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Ldg/a;

    iget v6, v6, Ldg/a;->a:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_65

    :cond_79
    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v3, Lah/e2;->c:Z

    if-nez v3, :cond_158

    sget-boolean v3, Lah/e2;->k:Z

    if-eqz v3, :cond_88

    goto/16 :goto_158

    :cond_88
    new-instance v3, Lbg/e;

    const/4 v4, 0x2

    invoke-direct {v3, p1, v1, p0, v4}, Lbg/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {}, Loe/g;->a()Loe/a;

    move-result-object v1

    :try_start_92
    new-instance v4, Lag/n;

    invoke-direct {v4, v1}, Lag/n;-><init>(Loe/i;)V

    invoke-virtual {v3, v4}, Lbg/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1}, Loe/a;->F()[B

    move-result-object v3
    :try_end_9e
    .catchall {:try_start_92 .. :try_end_9e} :catchall_151

    invoke-virtual {v1}, Loe/i;->close()V

    array-length v1, v3

    const/16 v4, 0x8

    if-ge v1, v4, :cond_a8

    goto/16 :goto_158

    :cond_a8
    sget-boolean v1, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v1, :cond_b3

    array-length v1, v3

    const/16 v4, 0x40

    if-ge v1, v4, :cond_b3

    goto/16 :goto_158

    :cond_b3
    sget-object v1, Lag/v;->a:Lag/v;

    invoke-static {v1, v3}, Lag/w;->m(Lk7/c;[B)[B

    move-result-object v1

    iget-object v3, p1, Lmg/n;->e:Ljava/lang/String;

    if-eqz v3, :cond_11e

    sget-object v4, Lvh/m;->a:Lcc/n;

    const-wide v4, 0x4d100000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0x4d600000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :try_start_cf
    invoke-static {v3}, Lvh/m;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljavax/crypto/spec/SecretKeySpec;

    sget-object v5, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    const-wide v7, 0x4e500000000L

    invoke-static {v7, v8, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v7, 0x4f300000000L

    invoke-static {v7, v8, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v6, v7}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    const-wide v5, 0x4f700000000L

    invoke-static {v5, v6, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {v0, v3}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    sget-object v3, Lvh/m;->a:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v3

    const/4 v5, 0x1

    invoke-virtual {v3, v5, v4, v0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    invoke-virtual {v3, v1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v0
    :try_end_114
    .catch Ljava/lang/Exception; {:try_start_cf .. :try_end_114} :catch_116

    move-object v1, v0

    goto :goto_11b

    :catch_116
    move-exception v0

    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    move-object v1, v2

    :goto_11b
    if-nez v1, :cond_11e

    goto :goto_158

    :cond_11e
    const/16 v0, 0xb

    invoke-static {v1, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x5

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    iget-object v2, p1, Lmg/n;->e:Ljava/lang/String;

    if-eqz v2, :cond_138

    const/16 v2, 0x70

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_138
    sget-boolean v2, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v2, :cond_141

    const/16 v2, 0x77

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_141
    iget-boolean p1, p1, Lmg/n;->f:Z

    if-eqz p1, :cond_14a

    const/16 p1, 0x65

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_14a
    const-string p1, "1>"

    invoke-static {v1, p1, v0}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catchall_151
    move-exception p1

    :try_start_152
    throw p1
    :try_end_153
    .catchall {:try_start_152 .. :try_end_153} :catchall_153

    :catchall_153
    move-exception v0

    invoke-static {v1, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_158
    :goto_158
    return-object v2
.end method

###### Class mg.p (mg.p)
.class public final synthetic Lmg/p;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lmg/o;

.field public final synthetic b:Ljava/util/ArrayList;

.field public final synthetic c:I

.field public final synthetic d:Lmg/r;


# direct methods
.method public synthetic constructor <init>(Lmg/o;Ljava/util/ArrayList;ILmg/r;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/p;->a:Lmg/o;

    iput-object p2, p0, Lmg/p;->b:Ljava/util/ArrayList;

    iput p3, p0, Lmg/p;->c:I

    iput-object p4, p0, Lmg/p;->d:Lmg/r;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 18

    move-object/from16 v1, p0

    iget-object v2, v1, Lmg/p;->a:Lmg/o;

    iget-object v3, v1, Lmg/p;->b:Ljava/util/ArrayList;

    iget v4, v1, Lmg/p;->c:I

    iget-object v5, v1, Lmg/p;->d:Lmg/r;

    move-object/from16 v6, p1

    check-cast v6, Lag/m;

    const-wide v7, 0x7c00000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v7, v8, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, v6, Lag/m;->a:Loe/m;

    invoke-virtual {v0}, Loe/m;->d()Loe/b;

    move-result-object v7

    sget-object v8, Loe/b;->f:Loe/b;

    const-string v11, ""

    if-ne v7, v8, :cond_29

    invoke-virtual {v0}, Loe/m;->D()V

    const/4 v7, 0x0

    goto :goto_49

    :cond_29
    invoke-virtual {v0}, Loe/m;->A()I

    move-result v0

    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7, v0}, Ljava/util/LinkedHashMap;-><init>(I)V

    const/4 v8, 0x0

    :goto_33
    if-ge v8, v0, :cond_49

    invoke-virtual {v6}, Lag/m;->c()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_3c

    move-object v12, v11

    :cond_3c
    invoke-virtual {v6}, Lag/m;->c()Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_43

    move-object v13, v11

    :cond_43
    invoke-interface {v7, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v8, v8, 0x1

    goto :goto_33

    :cond_49
    :goto_49
    if-eqz v7, :cond_105

    iget-boolean v0, v2, Lmg/o;->b:Z

    if-eqz v0, :cond_50

    goto :goto_51

    :cond_50
    const/4 v7, 0x0

    :goto_51
    if-eqz v7, :cond_105

    new-instance v0, Lah/l;

    const/16 v8, 0xa

    invoke-direct {v0, v8}, Lah/l;-><init>(I)V

    new-instance v8, Lcc/n;

    invoke-direct {v8, v0}, Lcc/n;-><init>(Lpc/a;)V

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lkg/g3;->j:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lkg/g3;

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    array-length v13, v0

    const/4 v14, 0x0

    :goto_73
    if-ge v14, v13, :cond_99

    aget-object v15, v0, v14

    iget-boolean v9, v15, Lkg/g3;->e:Z

    if-eqz v9, :cond_96

    iget-object v9, v15, Lkg/g3;->a:Ljava/lang/String;

    invoke-interface {v7, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_96

    iget-object v9, v15, Lkg/g3;->a:Ljava/lang/String;

    invoke-interface {v7, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v15}, Lkg/g3;->x()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_96

    invoke-virtual {v12, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_96
    add-int/lit8 v14, v14, 0x1

    goto :goto_73

    :cond_99
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v0, 0x0

    :goto_9e
    if-ge v0, v9, :cond_f2

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v13, v0, 0x1

    check-cast v10, Lkg/g3;

    :try_start_a8
    iget-object v0, v10, Lkg/g3;->a:Ljava/lang/String;

    invoke-interface {v7, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_b4

    :cond_b2
    :goto_b2
    const/4 v1, 0x0

    goto :goto_ee

    :cond_b4
    iget-boolean v14, v10, Lkg/g3;->h:Z

    if-eqz v14, :cond_cb

    invoke-virtual {v8}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/content/SharedPreferences$Editor;

    iget-object v15, v10, Lkg/g3;->a:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-interface {v14, v15, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_d6

    :catch_c8
    move-exception v0

    const/4 v1, 0x0

    goto :goto_eb

    :cond_cb
    invoke-virtual {v8}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/SharedPreferences$Editor;

    iget-object v14, v10, Lkg/g3;->a:Ljava/lang/String;

    invoke-interface {v1, v14, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :goto_d6
    sget-object v1, Lkg/g3;->m1:Lkg/g3;

    if-ne v10, v1, :cond_b2

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b2

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const/4 v10, 0x1

    invoke-static {v1, v0, v10}, Lvh/z;->a(Landroid/content/Context;Ljava/lang/String;Z)Landroid/content/Context;
    :try_end_ea
    .catch Ljava/lang/Exception; {:try_start_a8 .. :try_end_ea} :catch_c8

    goto :goto_b2

    :goto_eb
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_ee
    move-object/from16 v1, p0

    move v0, v13

    goto :goto_9e

    :cond_f2
    const/4 v1, 0x0

    invoke-virtual {v8}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->d()V

    goto :goto_106

    :cond_105
    const/4 v1, 0x0

    :goto_106
    iget-object v0, v6, Lag/m;->a:Loe/m;

    invoke-virtual {v0}, Loe/m;->d()Loe/b;

    move-result-object v7

    sget-object v8, Loe/b;->f:Loe/b;

    if-ne v7, v8, :cond_115

    invoke-virtual {v0}, Loe/m;->D()V

    move-object v7, v1

    goto :goto_135

    :cond_115
    invoke-virtual {v0}, Loe/m;->A()I

    move-result v0

    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7, v0}, Ljava/util/LinkedHashMap;-><init>(I)V

    const/4 v8, 0x0

    :goto_11f
    if-ge v8, v0, :cond_135

    invoke-virtual {v6}, Lag/m;->c()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_128

    move-object v9, v11

    :cond_128
    invoke-virtual {v6}, Lag/m;->c()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_12f

    move-object v10, v11

    :cond_12f
    invoke-interface {v7, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v8, v8, 0x1

    goto :goto_11f

    :cond_135
    :goto_135
    if-eqz v7, :cond_16d

    iget-boolean v0, v2, Lmg/o;->b:Z

    if-eqz v0, :cond_13c

    goto :goto_13d

    :cond_13c
    move-object v7, v1

    :goto_13d
    if-eqz v7, :cond_16d

    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_147
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_16d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    sget-object v8, Lah/e2;->a:Lah/e2;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lah/e2;->d:Lah/p2;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9, v7}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_147

    :cond_16d
    invoke-virtual {v6}, Lag/m;->c()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_21c

    iget-boolean v7, v2, Lmg/o;->a:Z

    if-eqz v7, :cond_17e

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_17e

    goto :goto_17f

    :cond_17e
    move-object v0, v1

    :goto_17f
    if-eqz v0, :cond_21c

    iget-boolean v7, v2, Lmg/o;->d:Z

    if-eqz v7, :cond_20b

    sget-object v7, Log/a0;->a:Log/a0;

    invoke-static {v0}, Log/a0;->c(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_21c

    sget-object v7, Log/a0;->b:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Iterable;

    new-instance v8, Ljava/util/ArrayList;

    invoke-static {v7}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1a2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-string v10, "/"

    if-eqz v9, :cond_1ca

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Log/a0$a;

    iget-object v11, v9, Log/a0$a;->c:Ljava/lang/String;

    iget-object v9, v9, Log/a0$a;->e:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1a2

    :cond_1ca
    invoke-static {v8}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v7

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x0

    :cond_1d3
    :goto_1d3
    if-ge v9, v8, :cond_21c

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v9, v9, 0x1

    check-cast v11, Log/a0$a;

    iget-object v12, v11, Log/a0$a;->c:Ljava/lang/String;

    iget-object v13, v11, Log/a0$a;->e:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v7, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1d3

    sget-object v12, Log/a0;->a:Log/a0;

    invoke-static {v11}, Log/a0;->m(Log/a0$a;)V

    sget-object v13, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object v13

    invoke-virtual {v12, v11, v13}, Log/a0;->o(Log/a0$a;Landroid/content/SharedPreferences;)V

    goto :goto_1d3

    :cond_20b
    sget-object v7, Log/a0;->a:Log/a0;

    sget-object v8, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object v8

    invoke-static {v8, v0}, Log/a0;->k(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Log/a0;->i(Landroid/content/SharedPreferences;)V

    :cond_21c
    invoke-virtual {v6}, Lag/m;->c()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_287

    iget-boolean v7, v2, Lmg/o;->c:Z

    if-eqz v7, :cond_227

    goto :goto_228

    :cond_227
    move-object v0, v1

    :goto_228
    if-eqz v0, :cond_287

    sget-object v7, Lah/e2;->a:Lah/e2;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lah/e2;->h:Lah/d5;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_23b

    goto :goto_287

    :cond_23b
    iget-object v8, v7, Lah/d5;->e:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v8}, Ljava/util/concurrent/ConcurrentSkipListSet;->clear()V

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "hidden"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_260

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v9

    const/4 v10, 0x0

    :goto_252
    if-ge v10, v9, :cond_260

    iget-object v11, v7, Lah/d5;->e:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v0, v10}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/util/concurrent/ConcurrentSkipListSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    goto :goto_252

    :cond_260
    const-string v0, "fav"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_287

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v9

    const/4 v10, 0x0

    :goto_272
    if-ge v10, v9, :cond_27e

    invoke-virtual {v0, v10}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    goto :goto_272

    :cond_27e
    invoke-static {v8}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, v7, Lah/d5;->g:Ljava/util/Set;

    invoke-static {v0}, Lah/a;->h(Ljava/util/Set;)V

    :cond_287
    :goto_287
    invoke-virtual {v6}, Lag/m;->c()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_32d

    iget-boolean v2, v2, Lmg/o;->c:Z

    if-eqz v2, :cond_292

    goto :goto_293

    :cond_292
    move-object v0, v1

    :goto_293
    if-eqz v0, :cond_32d

    sget-object v1, Lcg/k;->a:Landroid/content/Context;

    new-instance v1, Lmg/q;

    invoke-direct {v1, v4, v5}, Lmg/q;-><init>(ILmg/r;)V

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcg/l;->z:Ljc/a;

    new-instance v4, Ldc/r;

    invoke-direct {v4, v0}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v0, Lcg/i;

    const/4 v5, 0x0

    invoke-direct {v0, v5}, Lcg/i;-><init>(I)V

    invoke-static {v4, v0}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v0

    new-instance v4, Lwc/f$a;

    invoke-direct {v4, v0}, Lwc/f$a;-><init>(Lwc/f;)V

    :goto_2b7
    invoke-virtual {v4}, Lwc/f$a;->hasNext()Z

    move-result v0

    const-string v6, "<none>"

    if-eqz v0, :cond_2e4

    invoke-virtual {v4}, Lwc/f$a;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcg/l;

    new-instance v7, Lcg/j;

    invoke-direct {v7, v2, v0, v1, v5}, Lcg/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v7, v6}, Lcg/j;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean v0, v0, Lcg/l;->d:Z

    if-eqz v0, :cond_2e2

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v5, 0x0

    :goto_2d6
    if-ge v5, v0, :cond_2e2

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v7, v6}, Lcg/j;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2d6

    :cond_2e2
    const/4 v5, 0x0

    goto :goto_2b7

    :cond_2e4
    sget-object v0, Lcg/z;->m:Lag/z;

    new-instance v0, Lah/s1;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lah/s1;-><init>(I)V

    invoke-static {v0}, Lcg/z$a;->a(Lpc/l;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2f6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_320

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcg/z;

    new-instance v4, Lcg/a;

    const/4 v5, 0x0

    invoke-direct {v4, v5, v2, v1}, Lcg/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v6}, Lcg/a;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean v1, v1, Lcg/z;->j:Z

    if-eqz v1, :cond_2f6

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v7, 0x0

    :goto_314
    if-ge v7, v1, :cond_2f6

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v4, v8}, Lcg/a;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_314

    :cond_320
    sget-object v0, Lcg/k;->b:Lcg/k$a;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    sget-object v0, Lcg/k;->c:Lag/z;

    invoke-virtual {v0}, Lag/z;->a()V

    sget-object v10, Lcc/r;->a:Lcc/r;

    goto :goto_32e

    :cond_32d
    move-object v10, v1

    :goto_32e
    return-object v10
.end method
