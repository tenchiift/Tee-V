###### Class jh.w (jh.w)
.class public final synthetic Ljh/w;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Ljh/w;->a:I

    iput-object p1, p0, Ljh/w;->b:Ljava/lang/Object;

    iput-object p2, p0, Ljh/w;->c:Ljava/lang/Object;

    iput-object p3, p0, Ljh/w;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Lpc/a;Ljava/lang/String;I)V
    .registers 5

    iput p4, p0, Ljh/w;->a:I

    iput-object p1, p0, Ljh/w;->b:Ljava/lang/Object;

    iput-object p2, p0, Ljh/w;->d:Ljava/lang/Object;

    iput-object p3, p0, Ljh/w;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 27

    move-object/from16 v1, p0

    iget v0, v1, Ljh/w;->a:I

    const-wide/16 v2, 0x0

    const/4 v4, -0x1

    sget-object v5, Ldc/u;->a:Ldc/u;

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    iget-object v9, v1, Ljh/w;->d:Ljava/lang/Object;

    iget-object v10, v1, Ljh/w;->c:Ljava/lang/Object;

    iget-object v11, v1, Ljh/w;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_336

    check-cast v11, Lxg/c;

    iget-object v0, v11, Lxg/c;->b:Lfg/c;

    check-cast v10, Lah/c0;

    check-cast v9, Lsh/x;

    :try_start_1d
    iget-object v13, v0, Lfg/c;->a:Ljava/lang/String;

    iget v2, v0, Lfg/c;->f:I

    iget v3, v0, Lfg/c;->j:I

    iget v4, v0, Lfg/c;->k:I

    iget-object v12, v0, Lfg/c;->t:Ljava/lang/String;

    if-eqz v12, :cond_3b

    invoke-static {v12}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_3b

    invoke-static {v12}, Log/d0;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    move-object v15, v12

    goto :goto_3c

    :catchall_35
    move-exception v0

    goto/16 :goto_f3

    :catch_38
    move-exception v0

    goto/16 :goto_e9

    :cond_3b
    move-object v15, v7

    :goto_3c
    iget-object v0, v0, Lfg/c;->s:Ljava/lang/String;

    if-eqz v0, :cond_47

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v16, v0

    goto :goto_49

    :cond_47
    move-object/from16 v16, v7

    :goto_49
    invoke-virtual {v11}, Lxg/c;->c()Ljava/util/List;

    move-result-object v14

    if-lez v2, :cond_5a

    const-string v0, "year"

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    goto :goto_5b

    :cond_5a
    move-object v0, v7

    :goto_5b
    if-nez v15, :cond_61

    if-eqz v16, :cond_60

    goto :goto_61

    :cond_60
    const/4 v6, 0x0

    :cond_61
    :goto_61
    sget-object v2, Lxg/d;->a:Ljava/lang/String;

    if-lez v3, :cond_7b

    if-lez v4, :cond_7b

    new-instance v12, Lxg/d$b;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const/16 v19, 0x0

    const/16 v20, 0x3c0

    invoke-direct/range {v12 .. v20}, Lxg/d$b;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/util/Map;I)V

    move-object/from16 v19, v0

    goto :goto_88

    :cond_7b
    new-instance v12, Lxg/d$b;

    const/16 v18, 0x0

    const/16 v20, 0x1f0

    const/16 v17, 0x0

    move-object/from16 v19, v0

    invoke-direct/range {v12 .. v20}, Lxg/d$b;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/util/Map;I)V

    :goto_88
    invoke-static {v12}, Lxg/d;->c(Lxg/d$b;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_bf

    if-eqz v6, :cond_bf

    if-lez v3, :cond_ad

    if-lez v4, :cond_ad

    new-instance v12, Lxg/d$b;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const/16 v19, 0x0

    const/16 v20, 0x3cc

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-direct/range {v12 .. v20}, Lxg/d$b;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/util/Map;I)V

    goto :goto_bb

    :cond_ad
    new-instance v12, Lxg/d$b;

    const/16 v18, 0x0

    const/16 v20, 0x1fc

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-direct/range {v12 .. v20}, Lxg/d$b;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/util/Map;I)V

    :goto_bb
    invoke-static {v12}, Lxg/d;->c(Lxg/d$b;)Ljava/util/List;

    move-result-object v0

    :cond_bf
    check-cast v0, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_ce
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lxg/d$d;

    invoke-static {v3}, Lxg/c;->g(Lxg/d$d;)Lxg/c$a;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ce

    :cond_e2
    invoke-virtual {v10, v2}, Lah/c0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e5
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_e5} :catch_38
    .catchall {:try_start_1d .. :try_end_e5} :catchall_35

    :goto_e5
    invoke-virtual {v9}, Lsh/x;->b()V

    goto :goto_f0

    :goto_e9
    :try_start_e9
    invoke-static {v0, v7}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    invoke-virtual {v10, v5}, Lah/c0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ef
    .catchall {:try_start_e9 .. :try_end_ef} :catchall_35

    goto :goto_e5

    :goto_f0
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :goto_f3
    invoke-virtual {v9}, Lsh/x;->b()V

    throw v0

    :pswitch_f7
    check-cast v11, Lng/e;

    check-cast v9, Lng/a;

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v11}, Lng/e;->q()Lah/m1;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Lah/m1;->b()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_113
    :goto_113
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_12a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    invoke-static {v5, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_113

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_113

    :cond_12a
    invoke-virtual {v0, v3}, Lah/m1;->e(Ljava/util/List;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v0, v0, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v0}, Lah/v1$a;->a()V

    sget-object v0, Lah/e2;->e:Lah/i0;

    invoke-static {v0}, Lah/i0;->q(Lah/i0;)V

    invoke-virtual {v9}, Lng/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_14b
    check-cast v11, Ljh/j;

    check-cast v10, Loh/p1;

    check-cast v9, Lsh/x;

    iget-object v0, v11, Ljh/j;->b:Lng/j;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_174

    const/4 v5, 0x7

    if-eq v0, v5, :cond_16b

    const/4 v5, 0x4

    if-eq v0, v5, :cond_16b

    const/4 v5, 0x5

    if-eq v0, v5, :cond_16b

    const/16 v5, 0x9

    if-eq v0, v5, :cond_16b

    const/16 v5, 0xa

    if-eq v0, v5, :cond_16b

    goto :goto_181

    :cond_16b
    invoke-virtual {v10, v11, v8}, Loh/p1;->W(Ljh/j;Z)V

    invoke-virtual {v9}, Lsh/x;->b()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_1ad

    :cond_174
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->h:Lah/d5;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v7, v11}, Lah/d5;->n(Ljava/lang/String;Ljh/j;)Ljava/util/List;

    :goto_181
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v0, Loh/y1;

    invoke-direct {v0, v9, v11, v10}, Loh/y1;-><init>(Lsh/x;Ljh/j;Loh/p1;)V

    cmp-long v6, v4, v2

    if-gtz v6, :cond_1a0

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1ab

    :cond_1a0
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_1ab
    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_1ad
    return-object v0

    :pswitch_1ae
    check-cast v11, Loh/i1;

    check-cast v10, Lhh/v$b;

    check-cast v9, Lsh/x;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v4, v11, Loh/i1;->c:Lhh/v;

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    iget-object v13, v10, Lhh/v$b;->b:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->hashCode()I

    move-result v14

    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v14

    invoke-static {v14}, Lokhttp3/internal/Util;->toHexString(I)Ljava/lang/String;

    move-result-object v14

    const-string v15, "peek"

    move-wide/from16 v16, v2

    const-string v2, ".epg"

    invoke-static {v15, v14, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lhh/p;

    invoke-direct {v3, v8, v12, v4}, Lhh/p;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2, v3}, Lmg/t;->a(Ljava/lang/String;Lpc/l;)V

    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1e7

    goto/16 :goto_27c

    :cond_1e7
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v14, Lhh/o;

    invoke-direct {v14, v8}, Lhh/o;-><init>(Z)V

    new-instance v18, Lhh/z;

    iget-object v15, v10, Lhh/v$b;->b:Ljava/lang/String;

    const/16 v24, 0x0

    const/16 v25, 0xfc

    const/16 v19, 0x2

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v20, v15

    invoke-direct/range {v18 .. v25}, Lhh/z;-><init>(ILjava/lang/String;Ljava/util/List;ZLandroid/util/SparseArray;Ljava/lang/String;I)V

    sget-object v15, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-object/from16 v22, v18

    new-instance v18, Lhh/g0;

    new-instance v15, Lhh/o$a;

    invoke-direct {v15, v5, v6}, Lhh/o$a;-><init>(Ljava/util/List;Z)V

    new-instance v21, Lhh/x;

    invoke-direct/range {v21 .. v21}, Ljava/lang/Object;-><init>()V

    new-instance v5, Lhh/q;

    invoke-direct {v5, v8, v3, v4}, Lhh/q;-><init>(ILjava/io/Serializable;Ljava/lang/Object;)V

    new-instance v4, Lhh/r;

    invoke-direct {v4, v14, v3}, Lhh/r;-><init>(Lhh/o;Ljava/util/LinkedHashMap;)V

    move-object/from16 v24, v4

    move-object/from16 v23, v5

    move-object/from16 v19, v14

    move-object/from16 v20, v15

    invoke-direct/range {v18 .. v24}, Lhh/g0;-><init>(Lhh/o;Lhh/o$a;Lhh/m$a;Lhh/z;Lhh/q;Lhh/r;)V

    move-object/from16 v14, v18

    move-object/from16 v4, v19

    move-object/from16 v5, v22

    new-instance v15, Lhh/f;

    invoke-direct {v15, v13}, Lhh/f;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v14, v4, v5, v7}, Lhh/f;->b(Lhh/g0;Lhh/o;Lhh/z;Lhh/j;)I

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_24b
    :goto_24b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_266

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v13, v5

    check-cast v13, Lhh/v$a;

    iget-object v13, v13, Lhh/v$a;->b:Ljava/lang/Object;

    check-cast v13, Ljava/util/Collection;

    invoke-interface {v13}, Ljava/util/Collection;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_24b

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_24b

    :cond_266
    new-instance v3, Lhh/w;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-static {v4, v3}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-virtual {v12, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v3, Lhh/s;

    invoke-direct {v3, v8, v12}, Lhh/s;-><init>(ILjava/util/ArrayList;)V

    invoke-static {v2, v6, v3}, Lmg/t;->b(Ljava/lang/String;ZLpc/l;)V

    :goto_27c
    invoke-virtual {v9}, Lsh/x;->b()V

    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2b7

    sget-boolean v2, Lvh/m1;->a:Z

    iget-object v2, v11, Loh/i1;->a:Landroid/app/Activity;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v3, 0x7f130197

    invoke-static {v3, v2, v7}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v4, Loh/g1;

    invoke-direct {v4, v11}, Loh/g1;-><init>(Loh/i1;)V

    cmp-long v5, v2, v16

    if-gtz v5, :cond_2ac

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2b7

    :cond_2ac
    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Handler;

    invoke-virtual {v5, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2b7
    :goto_2b7
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v0, Loh/h1;

    invoke-direct {v0, v11, v12, v10}, Loh/h1;-><init>(Loh/i1;Ljava/util/ArrayList;Lhh/v$b;)V

    cmp-long v4, v2, v16

    if-gtz v4, :cond_2d2

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2dd

    :cond_2d2
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_2dd
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_2e0
    check-cast v11, Lng/c;

    check-cast v9, Lpc/a;

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v11}, Lng/c;->p()Lah/r;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v2, 0x724a00000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v10}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lah/r;->g:Ljava/lang/String;

    sget-object v0, Lcc/r;->a:Lcc/r;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Lah/v1;->m()V

    if-eqz v9, :cond_30e

    invoke-interface {v9}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_30e
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_311
    check-cast v11, Lkg/k;

    check-cast v10, Lkg/z0;

    check-cast v9, Lkg/z0;

    const/16 v0, 0x8

    invoke-static {v11, v10, v9, v7, v0}, Lkg/v0;->f(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_31f
    check-cast v11, Landroid/util/JsonReader;

    check-cast v10, Ljava/lang/String;

    check-cast v9, Ljh/a0;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v9, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v11, v10, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_data_336
    .packed-switch 0x0
        :pswitch_31f
        :pswitch_311
        :pswitch_2e0
        :pswitch_1ae
        :pswitch_14b
        :pswitch_f7
    .end packed-switch
.end method

###### Class hh.r (hh.r)
.class public final synthetic Lhh/r;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/r;


# instance fields
.field public final synthetic a:Lhh/o;

.field public final synthetic b:Ljava/util/LinkedHashMap;


# direct methods
.method public synthetic constructor <init>(Lhh/o;Ljava/util/LinkedHashMap;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhh/r;->a:Lhh/o;

    iput-object p2, p0, Lhh/r;->b:Ljava/util/LinkedHashMap;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    iget-object v0, p0, Lhh/r;->a:Lhh/o;

    iget-object v1, p0, Lhh/r;->b:Ljava/util/LinkedHashMap;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide p2

    check-cast p4, Ljava/lang/String;

    iget-wide v4, v0, Lhh/o;->b:J

    cmp-long v0, v2, v4

    if-gtz v0, :cond_36

    cmp-long v0, v4, p2

    if-gtz v0, :cond_36

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lhh/v$a;

    if-eqz p1, :cond_36

    sget-boolean p2, Lvh/j1;->a:Z

    invoke-static {v2, v3, p2}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object p2

    const-string p3, "["

    const-string v0, "]  "

    invoke-static {p3, p2, v0, p4}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lhh/v$a;->c:Ljava/lang/String;

    :cond_36
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
