###### Class jh.h (jh.h)
.class public final synthetic Ljh/h;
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

    iput p5, p0, Ljh/h;->a:I

    iput-object p1, p0, Ljh/h;->b:Ljava/lang/Object;

    iput-object p2, p0, Ljh/h;->c:Ljava/lang/Object;

    iput-object p3, p0, Ljh/h;->d:Ljava/lang/Object;

    iput-object p4, p0, Ljh/h;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 18

    move-object/from16 v1, p0

    iget v0, v1, Ljh/h;->a:I

    const/4 v2, 0x0

    iget-object v3, v1, Ljh/h;->e:Ljava/lang/Object;

    iget-object v4, v1, Ljh/h;->d:Ljava/lang/Object;

    iget-object v5, v1, Ljh/h;->c:Ljava/lang/Object;

    iget-object v6, v1, Ljh/h;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_43c

    check-cast v6, Lzf/e;

    check-cast v5, Lzf/a;

    check-cast v4, Lpc/p;

    check-cast v3, Lpc/l;

    invoke-virtual {v6, v5, v4, v3}, Lzf/e;->a(Lzf/a;Lpc/p;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1e
    check-cast v6, Ljava/lang/String;

    check-cast v5, Ljava/lang/String;

    check-cast v4, Lvg/e1;

    check-cast v3, Lvh/r0;

    invoke-static {v6, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_50

    const-string v0, "auto"

    invoke-static {v6, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v5, "stt"

    if-eqz v0, :cond_42

    iget-object v0, v4, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_3b

    goto :goto_3c

    :cond_3b
    move-object v0, v2

    :goto_3c
    iget-object v0, v0, Log/a0$a;->m:Lag/z;

    invoke-virtual {v0, v5, v2}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_4d

    :cond_42
    iget-object v0, v4, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_47

    goto :goto_48

    :cond_47
    move-object v0, v2

    :goto_48
    iget-object v0, v0, Log/a0$a;->m:Lag/z;

    invoke-virtual {v0, v5, v6}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_4d
    invoke-static {v2}, Lvh/r0;->d(Lpc/a;)V

    :cond_50
    invoke-virtual {v3}, Lvh/r0;->e()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_56
    check-cast v6, Ljh/j;

    move-object v10, v5

    check-cast v10, Loh/d4;

    move-object v9, v4

    check-cast v9, Lsh/x;

    move-object v13, v3

    check-cast v13, Ljh/j;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v12, Lkotlin/jvm/internal/a0;

    invoke-direct {v12}, Lkotlin/jvm/internal/a0;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v12, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    iget-object v3, v6, Ljh/j;->d:Lag/y;

    invoke-virtual {v3}, Lag/y;->isEmpty()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_1ae

    iget-object v4, v6, Ljh/j;->b:Lng/j;

    sget-object v7, Lng/j;->d:Lng/j;

    if-ne v4, v7, :cond_90

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->h:Lah/d5;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v6}, Lah/d5;->n(Ljava/lang/String;Ljh/j;)Ljava/util/List;

    goto/16 :goto_1ae

    :cond_90
    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    const/4 v7, 0x0

    const/4 v8, 0x3

    sget-object v11, Ldc/u;->a:Ldc/u;

    packed-switch v4, :pswitch_data_44a

    :pswitch_9b
    goto/16 :goto_15e

    :pswitch_9d
    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->h:Lah/d5;

    iget-object v14, v6, Ljh/j;->b:Lng/j;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4, v2, v8}, Lah/d5;->r(Lah/d5;Lpc/l;I)Ljava/util/HashSet;

    move-result-object v4

    invoke-virtual {v14}, Ljava/lang/Enum;->ordinal()I

    move-result v8

    const/16 v14, 0x9

    if-eq v8, v14, :cond_fd

    const/16 v14, 0xa

    if-eq v8, v14, :cond_bd

    :cond_b9
    move-object/from16 v16, v2

    goto/16 :goto_15e

    :cond_bd
    new-instance v11, Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/HashSet;->size()I

    move-result v8

    const/16 v14, 0x1f4

    invoke-static {v14, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-direct {v11, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {}, Lj$/util/concurrent/ThreadLocalRandom;->current()Lj$/util/concurrent/ThreadLocalRandom;

    move-result-object v8

    invoke-virtual {v4}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_d4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_b9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    move-object/from16 v16, v2

    add-int/lit8 v2, v7, 0x1

    if-ltz v7, :cond_f9

    check-cast v15, Ljh/j;

    if-ge v7, v14, :cond_ec

    invoke-virtual {v11, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f5

    :cond_ec
    invoke-virtual {v8, v2}, Lj$/util/concurrent/ThreadLocalRandom;->nextInt(I)I

    move-result v7

    if-ge v7, v14, :cond_f5

    invoke-virtual {v11, v7, v15}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_f5
    :goto_f5
    move v7, v2

    move-object/from16 v2, v16

    goto :goto_d4

    :cond_f9
    invoke-static {}, Ldc/l;->N()V

    throw v16

    :cond_fd
    move-object/from16 v16, v2

    new-instance v2, Lah/k0;

    invoke-direct {v2, v5}, Lah/k0;-><init>(I)V

    invoke-static {v4, v2}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    const/16 v4, 0xfa

    invoke-static {v2, v4}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Ljava/util/Collection;

    goto :goto_15e

    :pswitch_114
    move-object/from16 v16, v2

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->h:Lah/d5;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Lah/g4;

    invoke-direct {v4, v7}, Lah/g4;-><init>(I)V

    invoke-static {v2, v4, v5}, Lah/d5;->r(Lah/d5;Lpc/l;I)Ljava/util/HashSet;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_15e

    :pswitch_132
    move-object/from16 v16, v2

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->h:Lah/d5;

    invoke-virtual {v2}, Lah/d5;->s()Ljava/util/ArrayList;

    move-result-object v11

    goto :goto_15e

    :pswitch_140
    move-object/from16 v16, v2

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->h:Lah/d5;

    move-object/from16 v4, v16

    invoke-static {v2, v4, v8}, Lah/d5;->r(Lah/d5;Lpc/l;I)Ljava/util/HashSet;

    move-result-object v11

    goto :goto_15e

    :pswitch_150
    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->h:Lah/d5;

    invoke-virtual {v2}, Lah/d5;->t()Ljava/util/List;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Ljava/util/Collection;

    :goto_15e
    move-object v2, v11

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_165
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_174

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljh/j;

    iput-object v6, v7, Ljh/j;->a:Ljh/j;

    goto :goto_165

    :cond_174
    iget-boolean v4, v10, Loh/d4;->r0:Z

    if-eqz v4, :cond_180

    iget-object v2, v12, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-interface {v2, v11}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_1ae

    :cond_180
    iget-object v4, v12, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_18d
    :goto_18d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1ab

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v11, v8

    check-cast v11, Ljh/j;

    sget-object v14, Lah/e2;->a:Lah/e2;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v14, Lah/e2;->h:Lah/d5;

    invoke-virtual {v14, v11}, Lah/d5;->z(Ljh/j;)Z

    move-result v11

    if-nez v11, :cond_18d

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_18d

    :cond_1ab
    invoke-interface {v4, v7}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_1ae
    :goto_1ae
    iget-boolean v2, v10, Loh/d4;->r0:Z

    if-eqz v2, :cond_1ba

    iget-object v2, v12, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_1eb

    :cond_1ba
    iget-object v2, v12, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_1c7
    :goto_1c7
    move-object v8, v7

    check-cast v8, Lag/y$a;

    invoke-virtual {v8}, Lag/y$a;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1e8

    invoke-virtual {v8}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v11, v8

    check-cast v11, Ljh/j;

    sget-object v14, Lah/e2;->a:Lah/e2;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v14, Lah/e2;->h:Lah/d5;

    invoke-virtual {v14, v11}, Lah/d5;->z(Ljh/j;)Z

    move-result v11

    if-nez v11, :cond_1c7

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1c7

    :cond_1e8
    invoke-interface {v2, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :goto_1eb
    iget-object v2, v12, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    const-wide/16 v14, 0x0

    if-nez v2, :cond_395

    new-instance v11, Ljava/util/LinkedHashSet;

    invoke-direct {v11}, Ljava/util/LinkedHashSet;-><init>()V

    iget-object v4, v10, Loh/d4;->b0:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v4, :cond_201

    goto :goto_202

    :cond_201
    const/4 v4, 0x0

    :goto_202
    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_22e

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    new-instance v2, Loh/d4$i;

    invoke-direct {v2, v10}, Loh/d4$i;-><init>(Loh/d4;)V

    cmp-long v4, v7, v14

    if-gtz v4, :cond_223

    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_22e

    :cond_223
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v2, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_22e
    :goto_22e
    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->h:Lah/d5;

    iget-object v4, v2, Lah/d5;->b:Ljh/j;

    invoke-virtual {v6, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2cd

    sget-object v4, Lkg/g3;->P0:Lkg/g3;

    invoke-virtual {v4, v5}, Lkg/g3;->t(Z)J

    move-result-wide v6

    long-to-int v4, v6

    if-ltz v4, :cond_251

    iget-object v4, v12, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    invoke-static {}, Lah/d5;->k()Ljh/j;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_251
    sget-object v4, Lkg/g3;->C3:Lkg/g3;

    invoke-virtual {v4, v5}, Lkg/g3;->t(Z)J

    move-result-wide v6

    long-to-int v4, v6

    if-nez v4, :cond_265

    iget-object v4, v12, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    invoke-static {}, Lah/d5;->m()Ljh/j;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_265
    iget-boolean v2, v2, Lah/d5;->f:Z

    if-eqz v2, :cond_274

    iget-object v2, v12, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-static {}, Lah/d5;->l()Ljh/j;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_274
    invoke-virtual {v3}, Lag/y;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_27b

    goto :goto_2cd

    :cond_27b
    invoke-virtual {v3}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_27f
    move-object v3, v2

    check-cast v3, Lag/y$a;

    invoke-virtual {v3}, Lag/y$a;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2cd

    invoke-virtual {v3}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljh/j;

    iget-object v4, v3, Ljh/j;->b:Lng/j;

    iget-boolean v4, v4, Lng/j;->a:Z

    if-eqz v4, :cond_295

    goto :goto_27f

    :cond_295
    iget v4, v3, Ljh/j;->e:I

    if-eqz v4, :cond_2a2

    invoke-static {v3}, Log/a0;->b(Ljh/j;)Log/m;

    move-result-object v3

    instance-of v3, v3, Lvg/m0;

    if-eqz v3, :cond_2a2

    goto :goto_27f

    :cond_2a2
    iget-object v2, v12, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->h:Lah/d5;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/d5;->g()Ljh/j;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v2, v12, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-static {}, Lah/d5;->j()Ljh/j;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v2, v12, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-static {}, Lah/d5;->i()Ljh/j;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2cd
    :goto_2cd
    sget-object v2, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->j()Z

    move-result v2

    if-eqz v2, :cond_2f0

    sget-object v2, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v2, :cond_2e1

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    goto :goto_2ed

    :cond_2e1
    sget-object v2, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v2, v5}, Lkg/g3;->l(Z)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    sput-object v3, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_2ed
    if-nez v2, :cond_2f0

    goto :goto_34c

    :cond_2f0
    iget-object v2, v12, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2fd
    :goto_2fd
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_345

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljh/j;

    iget-object v6, v5, Ljh/j;->o:Ljava/lang/Boolean;

    iget-object v5, v5, Ljh/j;->d:Lag/y;

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_317

    goto :goto_2fd

    :cond_317
    invoke-virtual {v5}, Lag/y;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_341

    invoke-virtual {v5}, Lag/y;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_324

    goto :goto_2fd

    :cond_324
    invoke-virtual {v5}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_328
    move-object v6, v5

    check-cast v6, Lag/y$a;

    invoke-virtual {v6}, Lag/y$a;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2fd

    invoke-virtual {v6}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljh/j;

    iget-object v6, v6, Ljh/j;->o:Ljava/lang/Boolean;

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_328

    :cond_341
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2fd

    :cond_345
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v2, v12, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :goto_34c
    iget-object v2, v10, Loh/d4;->o0:Ljh/c0;

    iget-object v4, v10, Loh/d4;->l0:Ljh/j;

    if-nez v4, :cond_353

    const/4 v4, 0x0

    :cond_353
    iget-object v3, v12, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-virtual {v2, v4, v3}, Ljh/c0;->a(Ljh/j;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v3, v12, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v2, v10, Loh/d4;->e0:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v2, :cond_36b

    const/4 v2, 0x0

    :cond_36b
    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    new-instance v8, Ljava/lang/ref/WeakReference;

    invoke-direct {v8, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v7, Loh/d4$j;

    invoke-direct/range {v7 .. v13}, Loh/d4$j;-><init>(Ljava/lang/ref/WeakReference;Lsh/x;Loh/d4;Ljava/util/LinkedHashSet;Lkotlin/jvm/internal/a0;Ljh/j;)V

    cmp-long v0, v3, v14

    if-gtz v0, :cond_389

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3c5

    :cond_389
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v7, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_3c5

    :cond_395
    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v2, v10, Loh/d4;->Z:Landroid/widget/TextView;

    if-nez v2, :cond_39c

    const/4 v2, 0x0

    :cond_39c
    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v2, Loh/d4$k;

    invoke-direct {v2, v0, v9, v10}, Loh/d4$k;-><init>(Ljava/lang/ref/WeakReference;Lsh/x;Loh/d4;)V

    cmp-long v0, v3, v14

    if-gtz v0, :cond_3ba

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3c5

    :cond_3ba
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_3c5
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_3c8
    check-cast v6, Landroid/net/Uri;

    check-cast v5, Loh/i2;

    check-cast v4, Ljava/io/File;

    check-cast v3, Ljava/lang/String;

    if-eqz v6, :cond_3de

    iget-object v0, v5, Loh/i2;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    :goto_3dc
    move-object v2, v0

    goto :goto_3e4

    :cond_3de
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    goto :goto_3dc

    :goto_3e4
    if-eqz v2, :cond_3f7

    :try_start_3e6
    invoke-virtual {v5, v2}, Loh/i2;->c(Ljava/io/InputStream;)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_3eb
    .catchall {:try_start_3e6 .. :try_end_3eb} :catchall_3ef

    invoke-interface {v2}, Ljava/io/Closeable;->close()V

    goto :goto_3f7

    :catchall_3ef
    move-exception v0

    move-object v3, v0

    :try_start_3f1
    throw v3
    :try_end_3f2
    .catchall {:try_start_3f1 .. :try_end_3f2} :catchall_3f2

    :catchall_3f2
    move-exception v0

    invoke-static {v2, v3}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_3f7
    :goto_3f7
    invoke-virtual {v5, v3}, Loh/i2;->d(Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_3fd
    check-cast v6, Lng/c;

    check-cast v5, Landroid/app/Activity;

    check-cast v4, Lpc/a;

    check-cast v3, Lpc/l;

    invoke-static {v6, v5, v4, v3}, Loh/u;->d(Lng/c;Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_40b
    check-cast v6, Landroid/util/JsonReader;

    move-object v0, v5

    check-cast v0, Ljava/util/ArrayList;

    move-object v5, v4

    check-cast v5, Ljava/util/ArrayList;

    check-cast v3, Lcom/google/android/gms/internal/cast/h;

    new-instance v7, Lkotlin/jvm/internal/a0;

    invoke-direct {v7}, Lkotlin/jvm/internal/a0;-><init>()V

    move-object v4, v6

    move-object v6, v3

    new-instance v3, Ljh/j;

    sget-object v2, Lng/j;->g:Lng/j;

    const/4 v8, 0x0

    invoke-direct {v3, v8, v2}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    sget-object v2, Lag/k;->a:Lcc/n;

    new-instance v2, Ljh/i;

    const/4 v8, 0x0

    invoke-direct/range {v2 .. v8}, Ljh/i;-><init>(Ljava/lang/Comparable;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v4, v2}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    iget-object v2, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance v4, Lcc/j;

    invoke-direct {v4, v3, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_43c
    .packed-switch 0x0
        :pswitch_40b
        :pswitch_3fd
        :pswitch_3c8
        :pswitch_56
        :pswitch_1e
    .end packed-switch

    :pswitch_data_44a
    .packed-switch 0x4
        :pswitch_150
        :pswitch_140
        :pswitch_132
        :pswitch_114
        :pswitch_9b
        :pswitch_9d
        :pswitch_9d
    .end packed-switch
.end method
