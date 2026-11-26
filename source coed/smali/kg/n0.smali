###### Class kg.n0 (kg.n0)
.class public final synthetic Lkg/n0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 6

    iput p5, p0, Lkg/n0;->a:I

    iput-object p1, p0, Lkg/n0;->c:Ljava/lang/Object;

    iput-object p2, p0, Lkg/n0;->b:Ljava/lang/Object;

    iput-object p3, p0, Lkg/n0;->d:Ljava/lang/Object;

    iput-object p4, p0, Lkg/n0;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkg/k;Lkg/z0;Lkg/z0;Lkg/z0;)V
    .registers 6

    const/4 v0, 0x1

    iput v0, p0, Lkg/n0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lkg/n0;->b:Ljava/lang/Object;

    iput-object p1, p0, Lkg/n0;->c:Ljava/lang/Object;

    iput-object p3, p0, Lkg/n0;->d:Ljava/lang/Object;

    iput-object p4, p0, Lkg/n0;->e:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 21

    move-object/from16 v0, p0

    iget v1, v0, Lkg/n0;->a:I

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, -0x1

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x1

    iget-object v9, v0, Lkg/n0;->e:Ljava/lang/Object;

    iget-object v10, v0, Lkg/n0;->d:Ljava/lang/Object;

    iget-object v11, v0, Lkg/n0;->b:Ljava/lang/Object;

    iget-object v12, v0, Lkg/n0;->c:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_344

    move-object v15, v12

    check-cast v15, Lng/c;

    move-object v14, v11

    check-cast v14, Lsh/x;

    move-object/from16 v16, v10

    check-cast v16, Luh/g;

    move-object/from16 v18, v9

    check-cast v18, Lng/e;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    const/16 v2, 0x3e

    invoke-static {v1, v15, v7, v2}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v17

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v13, Luh/g$a;

    invoke-direct/range {v13 .. v18}, Luh/g$a;-><init>(Lsh/x;Lng/c;Luh/g;Ljava/util/List;Lng/e;)V

    cmp-long v5, v1, v3

    if-gtz v5, :cond_50

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v13}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_5b

    :cond_50
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v13, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_5b
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_5e
    check-cast v12, Ljava/util/List;

    check-cast v11, Lth/c;

    check-cast v10, Lsh/x;

    invoke-static {v12}, Ldc/s;->j0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lth/c$c;

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    if-nez v1, :cond_78

    invoke-virtual {v11, v12}, Lth/c;->r(Ljava/util/ArrayList;)V

    move-wide/from16 v16, v3

    goto/16 :goto_2c9

    :cond_78
    iget-object v13, v1, Lth/c$c;->a:Lng/c;

    instance-of v14, v13, Lng/i;

    if-eqz v14, :cond_99

    move-object v15, v13

    check-cast v15, Lng/i;

    move-wide/from16 v16, v3

    iget-object v3, v15, Lng/i;->i:Lah/c;

    sget-object v4, Lah/c;->d:Lah/c;

    if-ne v3, v4, :cond_9b

    iget-object v1, v15, Lng/i;->k:Ljava/util/HashSet;

    if-eqz v1, :cond_8e

    goto :goto_90

    :cond_8e
    sget-object v1, Ldc/u;->a:Ldc/u;

    :goto_90
    invoke-static {v1, v2}, Lvh/c0;->f(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v1

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :cond_99
    move-wide/from16 v16, v3

    :cond_9b
    const/4 v3, 0x6

    if-eqz v14, :cond_29b

    check-cast v13, Lng/i;

    iget-object v1, v13, Lng/i;->i:Lah/c;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v4, 0x3

    packed-switch v1, :pswitch_data_350

    :pswitch_aa
    sget-object v1, Lag/g0;->c:Lcc/n;

    goto/16 :goto_2c9

    :pswitch_ae
    sget-object v1, Lah/k;->a:Lah/k;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sget-object v2, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->k()Z

    move-result v2

    if-eqz v2, :cond_d9

    sget-object v2, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v2, :cond_c9

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    goto :goto_d5

    :cond_c9
    sget-object v2, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v2, v8}, Lkg/g3;->l(Z)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    sput-object v3, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_d5
    if-nez v2, :cond_d9

    const/4 v2, 0x1

    goto :goto_da

    :cond_d9
    const/4 v2, 0x0

    :goto_da
    invoke-static {v8}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-static {v6}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    new-array v6, v6, [Ljava/lang/Byte;

    aput-object v3, v6, v7

    aput-object v4, v6, v8

    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lah/k5;->b(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_f6
    :goto_f6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_13f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcg/v$a;

    sget-object v6, Lah/e2;->a:Lah/e2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->e:Lah/i0;

    iget-object v4, v4, Lcg/v$a;->f:Lfg/c;

    iget-object v7, v4, Lfg/c;->i:Ljava/lang/String;

    invoke-static {v6, v7}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v6

    if-nez v6, :cond_114

    goto :goto_f6

    :cond_114
    if-nez v2, :cond_11c

    invoke-virtual {v6}, Lng/e;->r()Z

    move-result v7

    if-nez v7, :cond_f6

    :cond_11c
    iget-wide v7, v4, Lfg/c;->g:J

    invoke-virtual {v6}, Lng/e;->p()J

    move-result-wide v13

    cmp-long v6, v7, v13

    if-lez v6, :cond_f6

    iget-wide v6, v4, Lfg/c;->h:J

    sget-object v8, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-wide v18, Lag/g0;->a:J

    add-long v13, v13, v18

    cmp-long v8, v6, v13

    if-gez v8, :cond_f6

    new-instance v6, Lng/h;

    invoke-direct {v6, v4}, Lng/h;-><init>(Lfg/c;)V

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f6

    :cond_13f
    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_144
    sget-object v1, Lah/k;->a:Lah/k;

    invoke-virtual {v1}, Lah/k;->c()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_151
    invoke-static {v4}, Lth/c;->q(I)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_15a
    invoke-static {v6}, Lth/c;->q(I)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_163
    invoke-static {v8}, Lth/c;->q(I)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_16c
    invoke-static {v4}, Lth/c;->j(I)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_175
    invoke-static {v6}, Lth/c;->j(I)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_17e
    invoke-static {v8}, Lth/c;->j(I)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_187
    invoke-static {v4}, Lth/c;->p(I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_192
    invoke-static {v6}, Lth/c;->p(I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_19d
    invoke-static {v8}, Lth/c;->p(I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_1a8
    invoke-static {v4}, Lth/c;->l(I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_1b3
    invoke-static {v6}, Lth/c;->l(I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_1be
    invoke-static {v8}, Lth/c;->l(I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_1c9
    invoke-static {v4}, Lth/c;->s(I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_1d4
    invoke-static {v6}, Lth/c;->s(I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_1df
    invoke-static {v8}, Lth/c;->s(I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_1ea
    invoke-static {v4}, Lth/c;->o(I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_1f5
    invoke-static {v6}, Lth/c;->o(I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_200
    invoke-static {v8}, Lth/c;->o(I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2c9

    :pswitch_20b
    sget-object v1, Lah/k;->a:Lah/k;

    invoke-virtual {v1, v4}, Lah/k;->e(I)Lah/b;

    move-result-object v1

    iget-object v4, v1, Lah/b;->e:Ljava/util/AbstractMap;

    iget-object v6, v1, Lah/b;->d:Ljava/util/AbstractMap;

    iget-object v7, v1, Lah/b;->c:Ljava/util/AbstractMap;

    iget-object v1, v1, Lah/b;->b:Ljava/util/AbstractMap;

    new-instance v13, Lng/i;

    sget-object v14, Lah/c;->s:Lah/c;

    invoke-direct {v13, v14, v2, v3}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v13, Lkg/g3;->P0:Lkg/g3;

    invoke-virtual {v13, v8}, Lkg/g3;->t(Z)J

    move-result-wide v13

    long-to-int v8, v13

    if-ltz v8, :cond_236

    new-instance v8, Lng/i;

    sget-object v13, Lah/c;->v:Lah/c;

    invoke-direct {v8, v13, v2, v3}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-virtual {v12, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_236
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_24d

    new-instance v8, Lng/i;

    sget-object v13, Lah/c;->g:Lah/c;

    invoke-direct {v8, v13, v2, v3}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-virtual {v8, v1}, Lng/i;->q(Ljava/util/Collection;)V

    invoke-virtual {v12, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_24d
    invoke-interface {v7}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_264

    new-instance v1, Lng/i;

    sget-object v8, Lah/c;->j:Lah/c;

    invoke-direct {v1, v8, v2, v3}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-interface {v7}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v7

    invoke-virtual {v1, v7}, Lng/i;->q(Ljava/util/Collection;)V

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_264
    invoke-interface {v6}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_27b

    new-instance v1, Lng/i;

    sget-object v7, Lah/c;->m:Lah/c;

    invoke-direct {v1, v7, v2, v3}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-interface {v6}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-virtual {v1, v6}, Lng/i;->q(Ljava/util/Collection;)V

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_27b
    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2c9

    new-instance v1, Lng/i;

    sget-object v6, Lah/c;->p:Lah/c;

    invoke-direct {v1, v6, v2, v3}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-virtual {v1, v2}, Lng/i;->q(Ljava/util/Collection;)V

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2c9

    :pswitch_293
    invoke-static {v12}, Lth/c;->n(Ljava/util/ArrayList;)V

    goto :goto_2c9

    :pswitch_297
    invoke-static {v12}, Lth/c;->m(Ljava/util/ArrayList;)V

    goto :goto_2c9

    :cond_29b
    if-eqz v13, :cond_2b0

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    const/16 v2, 0x3c

    invoke-static {v1, v13, v8, v2}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_2c9

    :cond_2b0
    iget-object v1, v1, Lth/c$c;->b:Lng/e;

    if-eqz v1, :cond_2c7

    invoke-static {v1, v7, v3}, Lah/k;->b(Lng/e;ZI)Ljava/util/List;

    move-result-object v1

    new-instance v2, Log/p;

    const/16 v3, 0xf

    invoke-direct {v2, v3}, Log/p;-><init>(I)V

    invoke-static {v1, v2}, Lth/c;->g(Ljava/util/List;Lpc/l;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_2c9

    :cond_2c7
    sget-object v1, Lag/g0;->c:Lcc/n;

    :cond_2c9
    :goto_2c9
    invoke-virtual {v10}, Lsh/x;->b()V

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lth/g;

    invoke-direct {v3, v11, v12, v9}, Lth/g;-><init>(Lth/c;Ljava/util/ArrayList;Ljava/lang/Object;)V

    cmp-long v4, v1, v16

    if-gtz v4, :cond_2eb

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2f6

    :cond_2eb
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_2f6
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2f9
    check-cast v12, Landroid/app/Activity;

    check-cast v11, Llh/f;

    check-cast v10, Lcc/n;

    check-cast v9, Lpc/a;

    new-instance v1, Loh/i;

    invoke-direct {v1, v12, v11, v10, v9}, Loh/i;-><init>(Landroid/app/Activity;Llh/f;Lcc/n;Lpc/a;)V

    invoke-static {v12, v6, v8, v1}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_30c
    check-cast v11, Lkg/z0;

    check-cast v12, Lkg/k;

    check-cast v10, Lkg/z0;

    check-cast v9, Lkg/z0;

    iget-object v1, v11, Lkg/z0;->p:Lpc/l;

    if-eqz v1, :cond_323

    new-instance v2, Lkg/g0;

    invoke-direct {v2, v12, v10, v9, v8}, Lkg/g0;-><init>(Lkg/k;Lkg/z0;Lkg/z0;I)V

    iput-object v2, v12, Lkg/k;->j:Lpc/a;

    invoke-interface {v1, v12}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_333

    :cond_323
    iget-object v1, v11, Lkg/z0;->o:Lpc/l;

    if-eqz v1, :cond_32a

    invoke-interface {v1, v12}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_32a
    invoke-static {v12, v10, v2}, Lkg/v0;->d(Lkg/k;Lkg/z0;Lsh/h;)Z

    move-result v1

    if-nez v1, :cond_333

    invoke-static {v12, v10, v11, v2}, Lkg/v0;->e(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;)V

    :cond_333
    :goto_333
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_336
    check-cast v12, Lkg/k;

    check-cast v11, Lkg/z0;

    check-cast v10, Lkg/z0;

    check-cast v9, Lsh/h;

    invoke-static {v12, v11, v10, v9}, Lkg/v0;->e(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;)V

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v1

    :pswitch_data_344
    .packed-switch 0x0
        :pswitch_336
        :pswitch_30c
        :pswitch_2f9
        :pswitch_5e
    .end packed-switch

    :pswitch_data_350
    .packed-switch 0x0
        :pswitch_297
        :pswitch_293
        :pswitch_20b
        :pswitch_aa
        :pswitch_200
        :pswitch_1f5
        :pswitch_1ea
        :pswitch_1df
        :pswitch_1d4
        :pswitch_1c9
        :pswitch_1be
        :pswitch_1b3
        :pswitch_1a8
        :pswitch_19d
        :pswitch_192
        :pswitch_187
        :pswitch_17e
        :pswitch_175
        :pswitch_16c
        :pswitch_163
        :pswitch_15a
        :pswitch_151
        :pswitch_144
        :pswitch_ae
    .end packed-switch
.end method
