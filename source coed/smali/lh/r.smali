###### Class lh.r (lh.r)
.class public final synthetic Llh/r;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Llh/r;->a:I

    iput-object p2, p0, Llh/r;->b:Ljava/lang/Object;

    iput-object p3, p0, Llh/r;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 18

    move-object/from16 v0, p0

    iget v1, v0, Llh/r;->a:I

    const-wide/16 v2, 0x0

    const/4 v4, -0x1

    const/16 v5, 0xb

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    iget-object v10, v0, Llh/r;->c:Ljava/lang/Object;

    iget-object v11, v0, Llh/r;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_4ca

    check-cast v11, Ljava/util/List;

    check-cast v10, Lsh/o2;

    sget-object v1, Lvh/e1;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v2

    new-instance v3, Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-static {v7}, Lvh/c0;->e(Ljava/lang/Object;)Lvh/c0$a;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/concurrent/ConcurrentSkipListSet;-><init>(Ljava/util/Comparator;)V

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->e:Lah/i0;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/i0;->k()Ljava/util/List;

    move-result-object v4

    new-instance v5, Ljava/util/LinkedHashSet;

    invoke-direct {v5}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_95

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lng/c;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v7

    if-ne v2, v7, :cond_95

    sget-object v7, Lah/e2;->a:Lah/e2;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lah/e2;->e:Lah/i0;

    const/16 v8, 0x3e

    invoke-static {v7, v6, v9, v8}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_61
    :goto_61
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lng/e;

    invoke-virtual {v3, v7}, Ljava/util/concurrent/ConcurrentSkipListSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_61

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v8

    if-ne v2, v8, :cond_3e

    iget-object v8, v7, Lng/e;->c:Ljava/lang/String;

    invoke-static {v8, v11}, Lvh/e1;->b(Ljava/lang/String;Ljava/util/List;)Z

    move-result v8

    if-eqz v8, :cond_91

    invoke-virtual {v3, v7}, Ljava/util/concurrent/ConcurrentSkipListSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v10, v7}, Lsh/o2;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-nez v7, :cond_61

    goto :goto_a7

    :cond_91
    invoke-virtual {v5, v7}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    goto :goto_61

    :cond_95
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-static {v5}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    new-instance v5, Lvh/b1;

    invoke-direct {v5, v3, v2, v11, v10}, Lvh/b1;-><init>(Ljava/util/concurrent/ConcurrentSkipListSet;ILjava/util/List;Lsh/o2;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x2

    invoke-static {v4, v1, v5}, Lah/e2;->d(Ljava/util/List;ILpc/l;)V

    :goto_a7
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_aa
    check-cast v11, Lvg/x;

    check-cast v10, Ljava/util/LinkedHashMap;

    sget-object v1, Log/a0;->a:Log/a0;

    iget-object v2, v11, Log/m;->a:Log/a0$a;

    if-eqz v2, :cond_b5

    goto :goto_b6

    :cond_b5
    move-object v2, v7

    :goto_b6
    sget-object v3, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Log/a0;->n(Log/a0$a;Landroid/content/SharedPreferences;)Z

    invoke-interface {v10}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_ca
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_13c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    sget-object v4, Log/a0;->a:Log/a0;

    new-instance v5, Log/a0$a;

    invoke-direct {v5}, Log/a0$a;-><init>()V

    new-instance v11, Luc/f;

    const v12, 0x7fffffff

    invoke-direct {v11, v8, v12, v8}, Luc/d;-><init>(III)V

    sget-object v12, Lsc/d;->a:Lsc/d$a;

    invoke-static {v12, v11}, Luc/j;->t(Lsc/d;Luc/f;)I

    move-result v11

    iput v11, v5, Log/a0$a;->a:I

    const/16 v11, 0x1a

    invoke-static {v11}, Llg/a;->a(I)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v5, Log/a0$a;->c:Ljava/lang/String;

    iput-object v3, v5, Log/a0$a;->d:Ljava/lang/String;

    iput-object v2, v5, Log/a0$a;->e:Ljava/lang/String;

    invoke-interface {v10}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12c

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v2

    if-eqz v2, :cond_12a

    goto :goto_12c

    :cond_12a
    const/4 v2, 0x0

    goto :goto_12d

    :cond_12c
    :goto_12c
    const/4 v2, 0x1

    :goto_12d
    iput-boolean v2, v5, Log/a0$a;->k:Z

    sget-object v2, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-virtual {v4, v5, v2}, Log/a0;->o(Log/a0$a;Landroid/content/SharedPreferences;)V

    goto :goto_ca

    :cond_13c
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    invoke-static {v1, v7, v7, v6}, Lah/i0;->m(Lah/i0;Lhh/a0;Log/a0$a;I)Z

    sget-boolean v1, Lvh/m1;->a:Z

    invoke-interface {v10}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v11

    new-instance v15, Lcg/i;

    invoke-direct {v15, v8}, Lcg/i;-><init>(I)V

    const/16 v16, 0x1f

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v11 .. v16}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1, v7}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_160
    check-cast v11, Lsh/h2;

    check-cast v10, Landroid/app/Activity;

    iget-object v1, v11, Lsh/h2;->e:Ljava/util/ArrayList;

    invoke-virtual {v11, v10, v1}, Lsh/h2;->q(Landroid/app/Activity;Ljava/util/List;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_16c
    check-cast v11, Lsh/q1;

    check-cast v10, Landroid/app/Activity;

    invoke-virtual {v11, v10}, Lsh/q1;->p(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_176
    move-object v2, v11

    check-cast v2, Lng/e;

    move-object v3, v10

    check-cast v3, Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v6, 0x0

    const/16 v7, 0x1c

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Loh/c1;->b(Lng/e;Landroid/app/Activity;Lah/v;Lmg/s;Loh/n2;I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_187
    check-cast v11, Lsh/o0;

    check-cast v10, Lng/e;

    iget-object v1, v11, Lsh/o0;->a:Lnh/u;

    iget-object v2, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v1, Lnh/u;->b:Lng/e;

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-static {v2, v10, v3}, Lfh/i;->a(Landroid/app/Activity;Lng/e;Ljava/util/List;)Lng/e;

    move-result-object v2

    if-eqz v2, :cond_1a8

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->A:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llh/v;

    invoke-virtual {v1, v2}, Llh/v;->g(Lng/e;)V

    :cond_1a8
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1ab
    check-cast v11, Lsh/a;

    check-cast v10, Landroid/app/Activity;

    sget-object v1, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->e()Z

    move-result v1

    sget-object v2, Log/a0;->c:Ljava/util/List;

    iget-object v3, v11, Lsh/a;->e:Log/a0$a;

    iget-object v4, v11, Lsh/a;->g:Log/v;

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    iget-boolean v6, v3, Log/a0$a;->k:Z

    if-nez v6, :cond_1c7

    if-eqz v2, :cond_1c7

    const/4 v12, 0x1

    goto :goto_1c8

    :cond_1c7
    const/4 v12, 0x0

    :goto_1c8
    if-eqz v6, :cond_1ce

    if-nez v2, :cond_1ce

    const/4 v2, 0x1

    goto :goto_1cf

    :cond_1ce
    const/4 v2, 0x0

    :goto_1cf
    if-eqz v6, :cond_22a

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v6

    if-nez v6, :cond_22a

    sget-object v6, Log/a0;->c:Ljava/util/List;

    check-cast v6, Ljava/lang/Iterable;

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1ea
    :goto_1ea
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_201

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    move-object v15, v14

    check-cast v15, Log/a0$a;

    invoke-static {v15, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_1ea

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1ea

    :cond_201
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_207
    if-ge v15, v6, :cond_21e

    invoke-virtual {v13, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v15, v15, 0x1

    check-cast v14, Log/a0$a;

    iput-boolean v9, v14, Log/a0$a;->k:Z

    new-instance v8, Lah/u3;

    invoke-direct {v8, v14, v5}, Lah/u3;-><init>(Ljava/lang/Object;I)V

    invoke-static {v8}, Lag/g0;->d(Lpc/a;)V

    const/4 v8, 0x1

    const/4 v14, 0x1

    goto :goto_207

    :cond_21e
    if-eqz v14, :cond_22a

    sget-boolean v5, Lvh/m1;->a:Z

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v5, 0x7f1303ae

    invoke-static {v5, v10, v7}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    :cond_22a
    sget-object v5, Log/a0;->a:Log/a0;

    invoke-static {v3}, Log/a0;->m(Log/a0$a;)V

    sget-object v6, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Log/a0;->o(Log/a0$a;Landroid/content/SharedPreferences;)V

    if-eqz v12, :cond_254

    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->e:Lah/i0;

    invoke-virtual {v6, v3}, Lah/i0;->o(Log/a0$a;)V

    sget-object v6, Lah/e2;->h:Lah/d5;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v8, Lah/l4;

    invoke-direct {v8, v9, v6, v3}, Lah/l4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v5, v8}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :cond_254
    iget-boolean v5, v3, Log/a0$a;->k:Z

    if-eqz v5, :cond_2ba

    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->e:Lah/i0;

    iget-boolean v6, v11, Lsh/a;->f:Z

    if-eqz v6, :cond_264

    goto :goto_265

    :cond_264
    move-object v7, v3

    :goto_265
    new-instance v6, Lhh/a0;

    const/4 v8, 0x1

    invoke-direct {v6, v11, v8}, Lhh/a0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v5, v6, v7, v8}, Lah/i0;->m(Lah/i0;Lhh/a0;Log/a0$a;I)Z

    move-result v5

    if-nez v5, :cond_2ba

    invoke-virtual {v3}, Log/a0$a;->c()Z

    move-result v5

    if-eqz v5, :cond_2a3

    iget-object v5, v3, Log/a0$a;->d:Ljava/lang/String;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f130497

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "!"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v11, v5}, Lsh/a;->p(Ljava/lang/String;)V

    goto :goto_2ba

    :cond_2a3
    const v2, 0x7f1304b8

    invoke-virtual {v10, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Lsh/a;->p(Ljava/lang/String;)V

    if-nez v1, :cond_2b4

    iget-object v1, v4, Log/v;->a:Ljava/lang/String;

    invoke-static {v1, v9}, Log/b0;->i(Ljava/lang/String;Z)V

    :cond_2b4
    invoke-virtual {v11, v9}, Lsh/a;->o(Z)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_307

    :cond_2ba
    :goto_2ba
    if-eqz v2, :cond_2f5

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->h:Lah/d5;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Ljh/c;

    const/4 v8, 0x1

    invoke-direct {v6, v3, v8}, Ljh/c;-><init>(Log/a0$a;Z)V

    new-instance v7, Lah/b5;

    invoke-direct {v7, v9, v5, v6}, Lah/b5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2, v7}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    invoke-virtual {v3}, Log/a0$a;->c()Z

    move-result v2

    if-nez v2, :cond_2e2

    sget-object v2, Lah/e2;->f:Lah/v0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9}, Lah/v0;->n(Z)Lhh/o;

    :cond_2e2
    sget-object v2, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v2, Loh/r1;

    const/4 v8, 0x1

    invoke-direct {v2, v11, v8}, Loh/r1;-><init>(Ljava/lang/Object;I)V

    invoke-static {v2}, Lah/d1;->b(Lpc/l;)V

    if-nez v1, :cond_2f6

    iget-object v1, v4, Log/v;->a:Ljava/lang/String;

    invoke-static {v1, v8}, Log/b0;->i(Ljava/lang/String;Z)V

    goto :goto_2f6

    :cond_2f5
    const/4 v8, 0x1

    :cond_2f6
    :goto_2f6
    if-eqz v12, :cond_302

    sget-object v1, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Log/z;

    invoke-direct {v1, v11}, Log/z;-><init>(Lsh/a;)V

    invoke-static {v1}, Lah/d1;->b(Lpc/l;)V

    :cond_302
    invoke-virtual {v11, v8}, Lsh/a;->o(Z)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_307
    return-object v1

    :pswitch_308
    check-cast v11, Loh/p3;

    check-cast v10, Lng/c;

    sget-object v1, Lng/b;->a:Lcc/n;

    iget-object v1, v11, Loh/p3;->a:Landroid/app/Activity;

    new-instance v2, Lgh/h;

    const/4 v3, 0x7

    invoke-direct {v2, v11, v3}, Lgh/h;-><init>(Ljava/lang/Object;I)V

    new-instance v3, Lah/m2;

    invoke-direct {v3, v11, v5}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    const/4 v4, 0x4

    invoke-static {v4, v1, v10, v3, v2}, Lng/b;->a(ILandroid/app/Activity;Lng/c;Lpc/a;Lpc/l;)Z

    move-result v2

    if-nez v2, :cond_32f

    new-instance v2, Lsh/x;

    invoke-direct {v2, v1}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v1, Loh/m3;

    invoke-direct {v1, v10, v2, v11, v9}, Loh/m3;-><init>(Lng/c;Lsh/x;Loh/p3;Z)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    :cond_32f
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_332
    check-cast v11, Loh/b0;

    check-cast v10, Landroid/app/Activity;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    new-instance v3, Lch/h;

    invoke-direct {v3, v1, v6}, Lch/h;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v2, v7, v3}, Lah/i0;->i(Ljava/lang/Integer;Lpc/l;)V

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1300cb

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f13013a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "/"

    invoke-static {v2, v4, v3}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lah/i5;

    const/4 v8, 0x1

    invoke-direct {v3, v8}, Lah/i5;-><init>(I)V

    invoke-static {v1, v3}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v11, v10, v2, v1}, Loh/b0;->p(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_378
    check-cast v11, Lpc/a;

    check-cast v10, Lcc/n;

    invoke-virtual {v10}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_38d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3ab

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/e;

    sget-object v4, Lah/r0;->a:Lah/r0$b;

    invoke-static {v3}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object v4

    if-nez v4, :cond_3a5

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    :cond_3a5
    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v4, v2}, Ldc/p;->P(Ljava/lang/Iterable;Ljava/util/Collection;)V

    goto :goto_38d

    :cond_3ab
    invoke-static {v2}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v1

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->i:Lah/v1;

    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    iget-object v3, v2, Lah/v1;->b:Lag/z;

    check-cast v1, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3cb
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3dd

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lng/e;

    iget-object v5, v5, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3cb

    :cond_3dd
    invoke-virtual {v3, v4}, Lag/z;->h(Ljava/util/ArrayList;)V

    iget-object v1, v2, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v1}, Lah/v1$a;->a()V

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    iput-wide v3, v2, Lah/v1;->e:J

    if-eqz v11, :cond_3f5

    invoke-interface {v11}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_3f5
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_3f8
    check-cast v11, Lnh/u;

    check-cast v10, Lch/m;

    iget-object v1, v11, Lnh/u;->b:Lng/e;

    invoke-virtual {v11, v9}, Lnh/u;->m(Z)Lfg/c;

    move-result-object v1

    iget-object v5, v11, Lnh/u;->l:Lnh/h;

    iget-object v6, v5, Lnh/h;->a:Lfg/c;

    if-eqz v6, :cond_469

    if-nez v1, :cond_40b

    goto :goto_469

    :cond_40b
    iget-object v7, v6, Lfg/c;->a:Ljava/lang/String;

    iget-object v8, v1, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v7, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_416

    goto :goto_469

    :cond_416
    iget v7, v6, Lfg/c;->j:I

    iget v8, v1, Lfg/c;->j:I

    if-eq v7, v8, :cond_41d

    goto :goto_469

    :cond_41d
    iget v7, v6, Lfg/c;->k:I

    iget v8, v1, Lfg/c;->k:I

    if-eq v7, v8, :cond_424

    goto :goto_469

    :cond_424
    iget v7, v6, Lfg/c;->m:I

    iget v8, v1, Lfg/c;->m:I

    if-eq v7, v8, :cond_42b

    goto :goto_469

    :cond_42b
    iget-object v7, v6, Lfg/c;->l:Ljava/lang/String;

    iget-object v8, v1, Lfg/c;->l:Ljava/lang/String;

    invoke-static {v7, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_436

    goto :goto_469

    :cond_436
    iget v1, v5, Lnh/h;->b:I

    const/16 v16, 0x1

    add-int/lit8 v1, v1, 0x1

    iput v1, v5, Lnh/h;->b:I

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    new-instance v1, Lnh/g;

    invoke-direct {v1, v5, v11}, Lnh/g;-><init>(Lnh/h;Lnh/u;)V

    cmp-long v4, v6, v2

    if-gtz v4, :cond_45d

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_477

    :cond_45d
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v1, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_477

    :cond_469
    :goto_469
    new-instance v2, Lnh/h;

    invoke-direct {v2, v1}, Lnh/h;-><init>(Lfg/c;)V

    iput-object v2, v11, Lnh/u;->l:Lnh/h;

    if-eqz v1, :cond_477

    if-eqz v6, :cond_477

    invoke-virtual {v10, v1}, Lch/m;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_477
    :goto_477
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_47a
    check-cast v11, Llh/t;

    check-cast v10, Lpc/p;

    iget-object v1, v11, Llh/t;->e:Ljava/util/LinkedHashSet;

    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v5

    invoke-virtual {v1}, Ljava/util/AbstractCollection;->clear()V

    iget-object v7, v11, Llh/t;->b:Ljava/util/List;

    check-cast v7, Ljava/lang/Iterable;

    new-instance v8, Ldc/r;

    invoke-direct {v8, v7}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v7, Lah/k4;

    invoke-direct {v7, v5, v6}, Lah/k4;-><init>(Ljava/lang/Object;I)V

    invoke-static {v8, v7}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v5

    invoke-static {v1, v5}, Ldc/p;->Q(Ljava/util/HashSet;Lwc/f;)V

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v1, Llh/t$a;

    invoke-direct {v1, v11, v10}, Llh/t$a;-><init>(Llh/t;Lpc/p;)V

    cmp-long v6, v4, v2

    if-gtz v6, :cond_4bb

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4c6

    :cond_4bb
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_4c6
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_4ca
    .packed-switch 0x0
        :pswitch_47a
        :pswitch_3f8
        :pswitch_378
        :pswitch_332
        :pswitch_308
        :pswitch_1ab
        :pswitch_187
        :pswitch_176
        :pswitch_16c
        :pswitch_160
        :pswitch_aa
    .end packed-switch
.end method

###### Class vh.b1 (vh.b1)
.class public final synthetic Lvh/b1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Ljava/util/concurrent/ConcurrentSkipListSet;

.field public final synthetic b:I

.field public final synthetic c:Ljava/util/List;

.field public final synthetic d:Lsh/o2;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/ConcurrentSkipListSet;ILjava/util/List;Lsh/o2;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/b1;->a:Ljava/util/concurrent/ConcurrentSkipListSet;

    iput p2, p0, Lvh/b1;->b:I

    iput-object p3, p0, Lvh/b1;->c:Ljava/util/List;

    iput-object p4, p0, Lvh/b1;->d:Lsh/o2;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    move-object v1, p1

    check-cast v1, Lng/e;

    iget-object p1, p0, Lvh/b1;->a:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/ConcurrentSkipListSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_50

    :cond_c
    sget-object v0, Lvh/e1;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    iget v2, p0, Lvh/b1;->b:I

    if-eq v2, v0, :cond_17

    goto :goto_4e

    :cond_17
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const-wide/16 v3, 0x0

    const/4 v5, 0x6

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v0

    invoke-virtual {v0}, Lng/h;->x()Z

    move-result v2

    if-nez v2, :cond_2d

    goto :goto_2e

    :cond_2d
    const/4 v0, 0x0

    :goto_2e
    if-nez v0, :cond_31

    goto :goto_50

    :cond_31
    invoke-virtual {v0}, Lng/h;->k()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lvh/b1;->c:Ljava/util/List;

    invoke-static {v0, v2}, Lvh/e1;->b(Ljava/lang/String;Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_50

    invoke-virtual {p1, v1}, Ljava/util/concurrent/ConcurrentSkipListSet;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lvh/b1;->d:Lsh/o2;

    invoke-virtual {p1, v1}, Lsh/o2;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_50

    :goto_4e
    const/4 p1, 0x2

    goto :goto_51

    :cond_50
    :goto_50
    const/4 p1, 0x1

    :goto_51
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
