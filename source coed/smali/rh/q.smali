###### Class rh.q (rh.q)
.class public final synthetic Lrh/q;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    iput p2, p0, Lrh/q;->a:I

    iput-object p3, p0, Lrh/q;->c:Ljava/lang/Object;

    iput p1, p0, Lrh/q;->b:I

    iput-object p4, p0, Lrh/q;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lsh/q1;ILpc/a;)V
    .registers 5

    const/4 v0, 0x1

    iput v0, p0, Lrh/q;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrh/q;->d:Ljava/lang/Object;

    iput p2, p0, Lrh/q;->b:I

    iput-object p3, p0, Lrh/q;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 21

    move-object/from16 v0, p0

    iget v1, v0, Lrh/q;->a:I

    packed-switch v1, :pswitch_data_1da

    iget-object v1, v0, Lrh/q;->c:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    iget v2, v0, Lrh/q;->b:I

    iget-object v3, v0, Lrh/q;->d:Ljava/lang/Object;

    check-cast v3, Lsh/o2;

    sget-object v4, Lvh/e1;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->d:Lah/p2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->f()[I

    move-result-object v4

    new-instance v5, Ljava/util/LinkedList;

    invoke-direct {v5}, Ljava/util/LinkedList;-><init>()V

    sget-object v6, Lah/e2;->h:Lah/d5;

    iget-object v6, v6, Lah/d5;->b:Ljh/j;

    iget-object v6, v6, Ljh/j;->d:Lag/y;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v6}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_35
    :goto_35
    move-object v8, v6

    check-cast v8, Lag/y$a;

    invoke-virtual {v8}, Lag/y$a;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4f

    invoke-virtual {v8}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Ljh/j;

    iget-object v9, v9, Ljh/j;->b:Lng/j;

    iget-boolean v9, v9, Lng/j;->a:Z

    if-nez v9, :cond_35

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_35

    :cond_4f
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_55
    if-ge v9, v6, :cond_63

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Ljh/j;

    invoke-virtual {v5, v10}, Ljava/util/LinkedList;->offer(Ljava/lang/Object;)Z

    goto :goto_55

    :cond_63
    sget-object v6, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->k()Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_88

    sget-object v6, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v6, :cond_78

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto :goto_84

    :cond_78
    sget-object v6, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v6, v7}, Lkg/g3;->l(Z)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    sput-object v9, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_84
    if-nez v6, :cond_88

    const/4 v6, 0x1

    goto :goto_89

    :cond_88
    const/4 v6, 0x0

    :goto_89
    sget-object v9, Lkg/f3;->x:Lcg/z;

    invoke-virtual {v9}, Lcg/z;->a()Z

    move-result v9

    :cond_8f
    invoke-virtual {v5}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljh/j;

    if-nez v10, :cond_99

    goto/16 :goto_145

    :cond_99
    sget-object v11, Lvh/e1;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v11}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v11

    if-ne v2, v11, :cond_145

    iget-object v11, v10, Ljh/j;->c:Lfg/c;

    iget-object v11, v11, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v11, v1}, Lvh/e1;->b(Ljava/lang/String;Ljava/util/List;)Z

    move-result v11

    if-nez v11, :cond_b5

    if-eqz v9, :cond_c3

    iget-object v11, v10, Ljh/j;->c:Lfg/c;

    invoke-static {v1, v11}, Lvh/e1;->c(Ljava/util/List;Lfg/c;)Z

    move-result v11

    if-eqz v11, :cond_c3

    :cond_b5
    invoke-virtual {v3, v10}, Lsh/o2;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Boolean;

    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    if-nez v11, :cond_c3

    goto/16 :goto_145

    :cond_c3
    iget-object v10, v10, Ljh/j;->d:Lag/y;

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v10}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_ce
    move-object v12, v10

    check-cast v12, Lag/y$a;

    invoke-virtual {v12}, Lag/y$a;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_132

    invoke-virtual {v12}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Ljh/j;

    iget-object v14, v13, Ljh/j;->b:Lng/j;

    iget-boolean v15, v14, Lng/j;->a:Z

    if-eqz v15, :cond_e5

    goto :goto_ce

    :cond_e5
    sget-object v15, Lng/j;->o:Lng/j;

    if-ne v14, v15, :cond_ea

    goto :goto_ce

    :cond_ea
    sget-object v14, Lah/e2;->a:Lah/e2;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v14, Lah/e2;->h:Lah/d5;

    invoke-virtual {v14, v13}, Lah/d5;->z(Ljh/j;)Z

    move-result v14

    if-eqz v14, :cond_f8

    goto :goto_ce

    :cond_f8
    iget v14, v13, Ljh/j;->e:I

    if-eqz v14, :cond_10b

    array-length v15, v4

    if-nez v15, :cond_101

    const/4 v15, 0x1

    goto :goto_102

    :cond_101
    const/4 v15, 0x0

    :goto_102
    if-nez v15, :cond_10b

    invoke-static {v14, v4}, Ldc/k;->s(I[I)Z

    move-result v14

    if-nez v14, :cond_10b

    goto :goto_ce

    :cond_10b
    iget-boolean v14, v13, Ljh/j;->n:Z

    if-eqz v14, :cond_110

    goto :goto_ce

    :cond_110
    iget-wide v14, v13, Ljh/j;->h:J

    sget-object v16, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    sget-wide v18, Lag/g0;->a:J

    add-long v16, v16, v18

    cmp-long v18, v14, v16

    if-gez v18, :cond_121

    goto :goto_ce

    :cond_121
    if-nez v6, :cond_12e

    iget-object v13, v13, Ljh/j;->o:Ljava/lang/Boolean;

    sget-object v14, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v13, v14}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_12e

    goto :goto_ce

    :cond_12e
    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ce

    :cond_132
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v12, 0x0

    :goto_137
    if-ge v12, v10, :cond_8f

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v12, v12, 0x1

    check-cast v13, Ljh/j;

    invoke-virtual {v5, v13}, Ljava/util/LinkedList;->offer(Ljava/lang/Object;)Z

    goto :goto_137

    :cond_145
    :goto_145
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_148
    iget-object v1, v0, Lrh/q;->d:Ljava/lang/Object;

    check-cast v1, Lsh/q1;

    iget v2, v0, Lrh/q;->b:I

    iget-object v3, v0, Lrh/q;->c:Ljava/lang/Object;

    check-cast v3, Lpc/a;

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->d:Lah/p2;

    iget-object v6, v1, Lsh/q1;->e:Lnh/u;

    iget-object v6, v6, Lnh/u;->b:Lng/e;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6}, Lng/e;->q()Lah/m1;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->h()Ljava/util/Map;

    move-result-object v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-nez v6, :cond_194

    invoke-static {}, Lkg/g3$a;->h()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    :cond_194
    iput-object v6, v5, Lah/m1;->n:Ljava/lang/String;

    sget-object v5, Lcc/r;->a:Lcc/r;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->i:Lah/v1;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lag/g0;->c:Lcc/n;

    iget-object v4, v4, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v4}, Lah/v1$a;->a()V

    iget-object v4, v1, Lsh/q1;->e:Lnh/u;

    iget-object v4, v4, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v4, :cond_1b0

    goto :goto_1b1

    :cond_1b0
    const/4 v4, 0x0

    :goto_1b1
    iput v2, v4, Log/i0;->n:I

    invoke-virtual {v4}, Log/i0;->a()V

    invoke-virtual {v1, v3}, Lsh/q1;->E(Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1bc
    iget-object v1, v0, Lrh/q;->c:Ljava/lang/Object;

    check-cast v1, Lpc/a;

    iget v2, v0, Lrh/q;->b:I

    iget-object v3, v0, Lrh/q;->d:Ljava/lang/Object;

    check-cast v3, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v1, :cond_1d4

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    if-ne v2, v3, :cond_1d6

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    goto :goto_1d6

    :cond_1d4
    sget v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->U:I

    :cond_1d6
    :goto_1d6
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_1da
    .packed-switch 0x0
        :pswitch_1bc
        :pswitch_148
    .end packed-switch
.end method
