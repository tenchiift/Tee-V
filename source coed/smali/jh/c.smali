###### Class jh.c (jh.c)
.class public final Ljh/c;
.super Ljh/a;


# instance fields
.field public final a:Log/a0$a;

.field public final b:Z

.field public final c:I

.field public final d:I

.field public final e:Ljava/lang/String;


# direct methods
.method public constructor <init>(Log/a0$a;Z)V
    .registers 3

    invoke-direct {p0}, Ljh/a;-><init>()V

    iput-object p1, p0, Ljh/c;->a:Log/a0$a;

    iput-boolean p2, p0, Ljh/c;->b:Z

    const/4 p2, 0x1

    iput p2, p0, Ljh/c;->c:I

    iget p2, p1, Log/a0$a;->a:I

    iput p2, p0, Ljh/c;->d:I

    iget-object p1, p1, Log/a0$a;->d:Ljava/lang/String;

    iput-object p1, p0, Ljh/c;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()I
    .registers 2

    iget v0, p0, Ljh/c;->d:I

    return v0
.end method

.method public final b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljh/c;->e:Ljava/lang/String;

    return-object v0
.end method

.method public final c()I
    .registers 2

    iget v0, p0, Ljh/c;->c:I

    return v0
.end method

.method public final d(Lah/d5$a;)Ljava/util/ArrayList;
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lah/d5$a;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljh/j;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, v0, Ljh/c;->a:Log/a0$a;

    iget-boolean v3, v2, Log/a0$a;->k:Z

    if-nez v3, :cond_f

    goto/16 :goto_1ec

    :cond_f
    sget-object v3, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v2}, Lah/b3;->d(Log/a0$a;)Z

    move-result v3

    if-nez v3, :cond_19

    goto/16 :goto_1ec

    :cond_19
    new-instance v3, Lah/c1;

    const/4 v4, 0x5

    invoke-direct {v3, v0, v4}, Lah/c1;-><init>(Ljava/lang/Object;I)V

    new-instance v4, Lcc/n;

    invoke-direct {v4, v3}, Lcc/n;-><init>(Lpc/a;)V

    iget-object v3, v2, Log/a0$a;->j:Log/m;

    const/4 v5, 0x0

    if-eqz v3, :cond_2a

    goto :goto_2b

    :cond_2a
    move-object v3, v5

    :goto_2b
    invoke-virtual {v3}, Log/m;->c()Z

    move-result v3

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v3, :cond_3d

    sget-object v3, Lkg/g3;->V2:Lkg/g3;

    invoke-virtual {v3, v6}, Lkg/g3;->l(Z)Z

    move-result v3

    if-eqz v3, :cond_3d

    const/4 v3, 0x1

    goto :goto_3e

    :cond_3d
    const/4 v3, 0x0

    :goto_3e
    iget-boolean v8, v0, Ljh/c;->b:Z

    if-nez v8, :cond_83

    if-eqz v3, :cond_83

    sget-object v8, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lmg/t$d;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v9, Ljava/io/File;

    sget-object v10, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v10

    iget-object v8, v8, Lmg/t$d;->a:Lmg/t$d$a;

    iget-object v8, v8, Lmg/t$a;->a:Ljava/lang/String;

    invoke-direct {v9, v10, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    sget-object v10, Lkg/g3;->v4:Lkg/g3;

    invoke-virtual {v10, v6}, Lkg/g3;->t(Z)J

    move-result-wide v10

    long-to-int v11, v10

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v10}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v10

    add-long/2addr v10, v8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sget-wide v12, Lag/g0;->a:J

    add-long/2addr v8, v12

    cmp-long v12, v10, v8

    if-gez v12, :cond_82

    goto :goto_83

    :cond_82
    const/4 v6, 0x0

    :cond_83
    :goto_83
    sget-object v8, Ldc/u;->a:Ldc/u;

    if-nez v6, :cond_129

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lmg/t$d;

    iget-object v6, v6, Lmg/t$d;->a:Lmg/t$d$a;

    invoke-virtual {v6}, Lmg/t$a;->a()Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_9b

    goto/16 :goto_129

    :cond_9b
    new-instance v8, Ljava/util/ArrayList;

    const/16 v9, 0x64

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v9, Ljava/util/HashMap;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/HashMap;-><init>(I)V

    new-instance v10, Ljava/util/HashMap;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v11

    invoke-direct {v10, v11}, Ljava/util/HashMap;-><init>(I)V

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v11

    :goto_b8
    if-ge v7, v11, :cond_101

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v7, v7, 0x1

    check-cast v12, Lcc/j;

    iget-object v13, v12, Lcc/j;->a:Ljava/lang/Object;

    check-cast v13, Ljava/util/List;

    iget-object v12, v12, Lcc/j;->b:Ljava/lang/Object;

    check-cast v12, Ljh/j;

    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_d2

    move-object v14, v5

    goto :goto_d8

    :cond_d2
    invoke-virtual {v9, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljh/j;

    :goto_d8
    check-cast v13, Ljava/util/Collection;

    iget-object v15, v12, Ljh/j;->c:Lfg/c;

    iget-object v15, v15, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v13, v15}, Ldc/s;->m0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v13

    invoke-virtual {v9, v13, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez v14, :cond_eb

    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b8

    :cond_eb
    invoke-virtual {v10, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    if-nez v13, :cond_f9

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v10, v14, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_f9
    check-cast v13, Ljava/util/List;

    invoke-interface {v13, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput-object v14, v12, Ljh/j;->a:Ljh/j;

    goto :goto_b8

    :cond_101
    invoke-virtual {v10}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_109
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_129

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljh/j;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    iget-object v9, v9, Ljh/j;->d:Lag/y;

    check-cast v7, Ljava/util/Collection;

    invoke-virtual {v9, v7}, Lag/y;->addAll(Ljava/util/Collection;)Z

    goto :goto_109

    :cond_129
    :goto_129
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1bd

    iget-object v6, v2, Log/a0$a;->j:Log/m;

    if-eqz v6, :cond_136

    :goto_133
    move-object/from16 v7, p1

    goto :goto_138

    :cond_136
    move-object v6, v5

    goto :goto_133

    :goto_138
    invoke-virtual {v6, v5, v7}, Log/m;->G(Ljh/j;Lah/d5$a;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_144

    goto/16 :goto_1ec

    :cond_144
    invoke-static {v8}, Ljh/b0;->e(Ljava/util/List;)V

    invoke-static {v8}, Ljh/b0;->b(Ljava/util/List;)V

    if-eqz v3, :cond_1bd

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmg/t$d;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Ljava/util/ArrayList;

    const/16 v6, 0x3e8

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v6, Ljava/util/LinkedList;

    invoke-direct {v6}, Ljava/util/LinkedList;-><init>()V

    move-object v7, v8

    check-cast v7, Ljava/util/Collection;

    invoke-virtual {v6, v7}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    :goto_167
    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1a9

    invoke-virtual {v6}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljh/j;

    if-nez v7, :cond_176

    goto :goto_1a9

    :cond_176
    iget-object v9, v7, Ljh/j;->d:Lag/y;

    invoke-virtual {v6, v9}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v7}, Ljh/j;->l()Ljava/util/LinkedList;

    move-result-object v9

    new-instance v10, Ljava/util/ArrayList;

    invoke-static {v9}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v11

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_18c
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1a0

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljh/j;

    iget-object v11, v11, Ljh/j;->c:Lfg/c;

    iget-object v11, v11, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_18c

    :cond_1a0
    new-instance v9, Lcc/j;

    invoke-direct {v9, v10, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_167

    :cond_1a9
    :goto_1a9
    iget-object v3, v3, Lmg/t$d;->a:Lmg/t$d$a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Lah/z3;

    const/4 v7, 0x2

    invoke-direct {v6, v7, v3, v4}, Lah/z3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v3, Lgh/k;

    const/4 v4, 0x3

    invoke-direct {v3, v6, v4}, Lgh/k;-><init>(Ljava/lang/Object;I)V

    invoke-static {v3}, Lag/g0;->d(Lpc/a;)V

    :cond_1bd
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1c4

    goto :goto_1ec

    :cond_1c4
    new-instance v3, Ljh/j;

    sget-object v4, Lng/j;->f:Lng/j;

    invoke-direct {v3, v5, v4}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v4, v3, Ljh/j;->c:Lfg/c;

    iget-object v2, v2, Log/a0$a;->d:Ljava/lang/String;

    iput-object v2, v4, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1d8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1ec

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljh/j;

    iput-object v3, v4, Ljh/j;->a:Ljh/j;

    iget-object v5, v3, Ljh/j;->d:Lag/y;

    invoke-virtual {v5, v4}, Lag/y;->add(Ljava/lang/Object;)Z

    goto :goto_1d8

    :cond_1ec
    :goto_1ec
    return-object v1
.end method
