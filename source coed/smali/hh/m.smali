###### Class hh.m (hh.m)
.class public final Lhh/m;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lhh/o;


# direct methods
.method public constructor <init>(Lhh/o;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhh/m;->a:Lhh/o;

    const/4 p1, 0x0

    :try_start_6
    invoke-virtual {p0}, Lhh/m;->b()Z

    move-result v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_a} :catch_b

    goto :goto_32

    :catch_b
    move-exception v0

    iget-object v1, p0, Lhh/m;->a:Lhh/o;

    iget-object v1, v1, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "error with teleguide loading "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lhh/m;->a:Lhh/o;

    iget-object v1, v1, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-string v2, "FAIL"

    invoke-virtual {v1, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v0}, Log/b0;->b(Ljava/lang/Exception;)V

    const/4 v0, 0x0

    :goto_32
    if-eqz v0, :cond_3b

    const-string v0, "end_epg_load"

    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {v0, p1}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3b
    return-void
.end method

.method public static c(Lhh/z;Lhh/o;Lhh/k;I)V
    .registers 10

    iget-object v0, p0, Lhh/z;->f:Landroid/util/SparseArray;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    invoke-virtual {v0, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/List;

    goto :goto_d

    :cond_c
    move-object p3, v1

    :goto_d
    sget-object v0, Lag/g0;->c:Lcc/n;

    if-eqz p3, :cond_73

    check-cast p3, Ljava/lang/Iterable;

    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_17
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_73

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-wide v2, 0xad300000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0xad700000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v0, v2, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_3e

    goto :goto_44

    :cond_3e
    const-string v2, "http://"

    invoke-static {v2, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_44
    iget-object v2, p1, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Lhh/z;->a()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "loading fallback of epg source "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\u2026"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    sget-object v2, Lag/g0;->c:Lcc/n;

    new-instance v2, Lhh/f;

    invoke-direct {v2, v0}, Lhh/f;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lhh/k;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhh/g0;

    invoke-virtual {v2, v0, p1, p0, v1}, Lhh/f;->b(Lhh/g0;Lhh/o;Lhh/z;Lhh/j;)I

    move-result v0

    if-nez v0, :cond_17

    :cond_73
    return-void
.end method


# virtual methods
.method public final a(Lhh/o;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lhh/o;",
            "Ljava/util/List<",
            "Lhh/z;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lah/e2;->a:Lah/e2;

    check-cast p2, Ljava/lang/Iterable;

    new-instance v1, Ldc/r;

    invoke-direct {v1, p2}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance p2, Lhh/i;

    const/4 v2, 0x0

    invoke-direct {p2, v2, p1, p0}, Lhh/i;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    sget-object p1, Lkg/g3;->N0:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Lkg/g3;->l(Z)Z

    move-result p1

    if-eqz p1, :cond_19

    const/4 v2, 0x4

    :cond_19
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, p2, v2}, Lah/e2;->b(Lwc/h;Lpc/l;I)Lag/y;

    return-void
.end method

.method public final b()Z
    .registers 21

    move-object/from16 v0, p0

    iget-object v1, v0, Lhh/m;->a:Lhh/o;

    iget-object v1, v1, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    sget-boolean v4, Lvh/j1;->a:Z

    invoke-static {v2, v3, v4}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    invoke-static {v3, v4}, Lvh/j1;->c(J)Ljava/lang/String;

    move-result-object v3

    const-string v4, " ["

    const-string v5, "]"

    const-string v6, "EPG loading started at "

    invoke-static {v6, v2, v4, v3, v5}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->d:Lah/p2;

    const-string v2, "114"

    invoke-static {v1, v2}, Lah/p2;->h(Lah/p2;Ljava/lang/String;)J

    move-result-wide v3

    sget-object v1, Log/a0;->c:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    instance-of v5, v1, Ljava/util/Collection;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v5, :cond_50

    move-object v5, v1

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_50

    goto/16 :goto_d8

    :cond_50
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_54
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_d8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Log/a0$a;

    iget-object v5, v5, Log/a0$a;->l:Log/v;

    if-eqz v5, :cond_65

    goto :goto_66

    :cond_65
    move-object v5, v7

    :goto_66
    invoke-virtual {v5}, Log/v;->a()Z

    move-result v5

    if-nez v5, :cond_54

    sget v1, Ljg/a;->b:I

    and-int/2addr v1, v6

    if-ne v1, v6, :cond_d5

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v1, Lah/e2;->k:Z

    if-eqz v1, :cond_83

    const-wide/16 v9, 0x0

    cmp-long v1, v3, v9

    if-gtz v1, :cond_83

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_da

    :cond_83
    sget v1, Ljg/a;->b:I

    const/16 v5, 0x20

    and-int/2addr v1, v5

    if-ne v1, v5, :cond_8d

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_da

    :cond_8d
    sget-boolean v1, Lkg/a;->n:Z

    if-eqz v1, :cond_a2

    sget-object v1, Lkg/f3;->m0:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->a()Z

    move-result v1

    if-eqz v1, :cond_a2

    invoke-static {}, Lvh/q1;->a()Z

    move-result v1

    if-nez v1, :cond_a2

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_da

    :cond_a2
    sget-object v1, Lkg/f3;->V:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->a()Z

    move-result v1

    if-eqz v1, :cond_b3

    invoke-static {}, Lvh/p;->h()Z

    move-result v1

    if-nez v1, :cond_b3

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_da

    :cond_b3
    sget-object v1, Lag/g0;->c:Lcc/n;

    sget-object v1, Lkg/g3;->M0:Lkg/g3;

    invoke-virtual {v1, v8}, Lkg/g3;->t(Z)J

    move-result-wide v9

    long-to-int v1, v9

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v9

    add-long/2addr v9, v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sget-wide v13, Lag/g0;->a:J

    add-long/2addr v11, v13

    cmp-long v1, v9, v11

    if-gez v1, :cond_d3

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_da

    :cond_d3
    move-object v1, v7

    goto :goto_da

    :cond_d5
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_da

    :cond_d8
    :goto_d8
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_da
    const/4 v5, 0x4

    const/4 v9, 0x0

    if-eqz v1, :cond_e3

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_11d

    :cond_e3
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->f:Lah/v0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/v0;->i()Lah/v0$a;

    move-result-object v1

    if-eqz v1, :cond_11c

    iget-wide v10, v1, Lah/v0$a;->c:J

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v12

    add-long/2addr v12, v10

    cmp-long v1, v3, v12

    if-lez v1, :cond_11c

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/16 v1, 0x1e

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v10

    add-long/2addr v10, v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v12, Lag/g0;->a:J

    add-long/2addr v3, v12

    cmp-long v1, v10, v3

    if-gez v1, :cond_11c

    const/4 v1, 0x1

    goto :goto_11d

    :cond_11c
    const/4 v1, 0x0

    :goto_11d
    if-nez v1, :cond_129

    iget-object v1, v0, Lhh/m;->a:Lhh/o;

    iget-object v1, v1, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-string v2, "no need for update"

    invoke-virtual {v1, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    return v9

    :cond_129
    sget v1, Ljg/a;->b:I

    and-int/lit8 v1, v1, -0x21

    sget v3, Ljg/a;->b:I

    if-eq v1, v3, :cond_13d

    sput v1, Ljg/a;->b:I

    sget-object v1, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Lbg/d;

    invoke-direct {v1, v6}, Lbg/d;-><init>(I)V

    invoke-static {v1}, Lah/d1;->b(Lpc/l;)V

    :cond_13d
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    const/4 v3, 0x5

    invoke-static {v1, v3}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_154
    :goto_154
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_173

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lng/c;

    invoke-virtual {v11}, Lng/c;->p()Lah/r;

    move-result-object v11

    iget-object v11, v11, Lah/r;->c:Ljava/lang/Boolean;

    sget-object v12, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v11, v12}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_154

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_154

    :cond_173
    invoke-static {v4}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v1

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->e:Lah/i0;

    const/16 v10, 0x33

    invoke-static {v4, v7, v9, v10}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_18f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1c1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Lng/e;

    iget-object v13, v12, Lng/e;->f:Lng/c;

    invoke-static {v1, v13}, Ldc/s;->U(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1a5

    goto :goto_18f

    :cond_1a5
    const-string v13, "ext"

    invoke-virtual {v12, v13}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_1ae

    goto :goto_18f

    :cond_1ae
    invoke-virtual {v12}, Lng/e;->q()Lah/m1;

    move-result-object v12

    iget-object v12, v12, Lah/m1;->s:Ljava/lang/Boolean;

    sget-object v13, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v12, v13}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1bd

    goto :goto_18f

    :cond_1bd
    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_18f

    :cond_1c1
    new-instance v1, Lah/l0;

    invoke-direct {v1, v6}, Lah/l0;-><init>(I)V

    invoke-static {v10, v1}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    iget-object v4, v0, Lhh/m;->a:Lhh/o;

    new-instance v10, Landroid/util/SparseArray;

    invoke-direct {v10}, Landroid/util/SparseArray;-><init>()V

    move-object v11, v1

    check-cast v11, Ljava/lang/Iterable;

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_1d8
    :goto_1d8
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_1fc

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lng/e;

    iget v14, v13, Lng/e;->m:I

    if-eqz v14, :cond_1d8

    invoke-virtual {v10, v14}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/ArrayList;

    if-nez v15, :cond_1f8

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v10, v14, v15}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_1f8
    invoke-virtual {v15, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d8

    :cond_1fc
    invoke-virtual {v10}, Landroid/util/SparseArray;->size()I

    move-result v12

    const/4 v13, 0x0

    :goto_201
    if-ge v13, v12, :cond_222

    iget-object v14, v4, Lhh/o;->e:Landroid/util/SparseArray;

    invoke-virtual {v10, v13}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v15

    const/16 v16, 0x5

    new-instance v3, Lhh/o$a;

    invoke-virtual {v10, v13}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v17

    const/16 v18, 0x4

    move-object/from16 v5, v17

    check-cast v5, Ljava/util/List;

    invoke-direct {v3, v5, v8}, Lhh/o$a;-><init>(Ljava/util/List;Z)V

    invoke-virtual {v14, v15, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v13, v13, 0x1

    const/4 v3, 0x5

    const/4 v5, 0x4

    goto :goto_201

    :cond_222
    const/16 v16, 0x5

    const/16 v18, 0x4

    new-instance v3, Lhh/o$a;

    invoke-direct {v3, v1, v9}, Lhh/o$a;-><init>(Ljava/util/List;Z)V

    iput-object v3, v4, Lhh/o;->f:Lhh/o$a;

    iget-object v1, v0, Lhh/m;->a:Lhh/o;

    invoke-static {v1, v7}, Lhh/z$a;->b(Lhh/o;Log/a0$a;)Ljava/util/ArrayList;

    move-result-object v1

    iget-object v3, v0, Lhh/m;->a:Lhh/o;

    invoke-static {v1, v3, v8}, Lhh/z$a;->a(Ljava/util/ArrayList;Lhh/o;Z)Ljava/util/List;

    move-result-object v3

    iget-object v4, v0, Lhh/m;->a:Lhh/o;

    move-object v5, v3

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5, v1}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v5

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_246
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_2b0

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lng/e;

    invoke-virtual {v11}, Lng/e;->q()Lah/m1;

    move-result-object v12

    const-string v13, "epgl"

    iget-object v12, v12, Lah/m1;->u:Ljava/lang/Object;

    invoke-interface {v12, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-nez v12, :cond_264

    move-object v13, v7

    goto :goto_273

    :cond_264
    const/16 v13, 0x3a

    invoke-static {v12, v13}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v12, v12}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Lcc/j;

    invoke-direct {v13, v14, v12}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_273
    if-eqz v13, :cond_2ac

    iget-object v12, v13, Lcc/j;->a:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    iget-object v13, v13, Lcc/j;->b:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_284

    goto :goto_2ac

    :cond_284
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v14

    const/4 v15, 0x0

    :goto_289
    if-ge v15, v14, :cond_2ac

    invoke-virtual {v5, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v17

    add-int/lit8 v15, v15, 0x1

    const/16 v19, 0x0

    move-object/from16 v9, v17

    check-cast v9, Lhh/z;

    iget-object v9, v9, Lhh/z;->h:Ljava/lang/String;

    invoke-static {v12, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2aa

    iget-object v9, v4, Lhh/o;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v14, Lcc/o;

    invoke-direct {v14, v11, v12, v13}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v9, v14}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2ae

    :cond_2aa
    const/4 v9, 0x0

    goto :goto_289

    :cond_2ac
    :goto_2ac
    const/16 v19, 0x0

    :goto_2ae
    const/4 v9, 0x0

    goto :goto_246

    :cond_2b0
    const/16 v19, 0x0

    iget-object v4, v0, Lhh/m;->a:Lhh/o;

    iget-object v4, v4, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v9

    const-string v10, " provider + "

    const-string v11, " extra epg sources"

    const-string v12, "will process "

    invoke-static {v12, v5, v10, v9, v11}, Landroidx/mediarouter/media/x;->c(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    add-int/2addr v5, v4

    if-ge v5, v8, :cond_2e0

    iget-object v1, v0, Lhh/m;->a:Lhh/o;

    iget-object v1, v1, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-string v2, "Your playlist does not have any EPG source placed by your provider! Contact your provider, asking for an EPG source to configure, or setup a different EPG source."

    invoke-virtual {v1, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    return v19

    :cond_2e0
    iget-object v4, v0, Lhh/m;->a:Lhh/o;

    iget-boolean v4, v4, Lhh/o;->a:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    new-array v9, v6, [Ljava/lang/Object;

    const-string v10, "manual"

    aput-object v10, v9, v19

    aput-object v4, v9, v8

    const-string v4, "start_epg_load"

    invoke-static {v4, v9}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_309

    iget-object v4, v0, Lhh/m;->a:Lhh/o;

    iget-object v4, v4, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-string v9, "load from provider sources\u2026"

    invoke-virtual {v4, v9}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    iget-object v4, v0, Lhh/m;->a:Lhh/o;

    invoke-virtual {v0, v4, v1}, Lhh/m;->a(Lhh/o;Ljava/util/List;)V

    :cond_309
    move-object v1, v3

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_320

    iget-object v1, v0, Lhh/m;->a:Lhh/o;

    iget-object v1, v1, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-string v4, "load from extra sources\u2026"

    invoke-virtual {v1, v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, v0, Lhh/m;->a:Lhh/o;

    invoke-virtual {v0, v1, v3}, Lhh/m;->a(Lhh/o;Ljava/util/List;)V

    :cond_320
    iget-object v1, v0, Lhh/m;->a:Lhh/o;

    iget-object v1, v1, Lhh/o;->j:Lag/z;

    iget v3, v1, Lag/z;->a:I

    if-nez v3, :cond_32a

    const/4 v3, 0x1

    goto :goto_32b

    :cond_32a
    const/4 v3, 0x0

    :goto_32b
    if-nez v3, :cond_32e

    goto :goto_32f

    :cond_32e
    move-object v1, v7

    :goto_32f
    if-eqz v1, :cond_35c

    sget-object v3, Lcg/l;->e:Lcg/l;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3, v7}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v4

    if-nez v4, :cond_343

    new-instance v4, Lcg/w;

    const/16 v9, 0xf

    invoke-direct {v4, v7, v7, v7, v9}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    :cond_343
    iget-object v4, v4, Lcg/w;->c:Ljava/util/Map;

    new-instance v9, Ljava/util/LinkedHashMap;

    invoke-direct {v9, v4}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    new-instance v4, Lgh/h;

    invoke-direct {v4, v9, v8}, Lgh/h;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v4}, Lag/z;->c(Lpc/l;)V

    new-instance v1, Lcg/w;

    const/16 v4, 0xb

    invoke-direct {v1, v7, v9, v7, v4}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v3, v1}, Lcg/l;->a(Lcg/w;)V

    :cond_35c
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->d:Lah/p2;

    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v2, v9

    iget-object v4, v0, Lhh/m;->a:Lhh/o;

    iget-wide v9, v4, Lhh/o;->b:J

    sub-long/2addr v2, v9

    const/16 v9, 0x3e8

    int-to-long v10, v9

    div-long/2addr v2, v10

    iget-object v4, v4, Lhh/o;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    if-le v4, v9, :cond_3d5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sget-wide v14, Lag/g0;->a:J

    add-long/2addr v12, v14

    div-long/2addr v12, v10

    long-to-int v9, v12

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, "//"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v11, "/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "92"

    invoke-static {v10, v9}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v9, Log/a0;->c:Ljava/util/List;

    move-object v10, v9

    check-cast v10, Ljava/lang/Iterable;

    new-instance v14, Lch/a;

    invoke-direct {v14, v8}, Lch/a;-><init>(I)V

    const/16 v15, 0x1e

    const-string v11, ","

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v9

    const-string v10, "139"

    invoke-static {v10, v9}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3d5
    iget-object v9, v0, Lhh/m;->a:Lhh/o;

    iget-object v9, v9, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "all data saved, "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " records processed in "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v11, " seconds"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    sget-object v9, Lxa/k;->a:[Ljava/lang/String;

    const-wide v10, 0xbd6c00000000L

    invoke-static {v10, v11, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-wide v11, 0xbd7700000000L

    invoke-static {v11, v12, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-wide v12, 0xbd7f00000000L

    invoke-static {v12, v13, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    long-to-double v2, v2

    const-wide/high16 v13, 0x404e000000000000L    # 60.0

    div-double/2addr v2, v13

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-wide v13, 0xbd8700000000L

    invoke-static {v13, v14, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    div-int/lit16 v9, v4, 0x3e8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/4 v14, 0x6

    new-array v14, v14, [Ljava/lang/Object;

    aput-object v11, v14, v19

    aput-object v5, v14, v8

    aput-object v12, v14, v6

    const/4 v5, 0x3

    aput-object v2, v14, v5

    aput-object v3, v14, v18

    aput-object v13, v14, v16

    invoke-static {v10, v14}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, v0, Lhh/m;->a:Lhh/o;

    iget-boolean v2, v2, Lhh/o;->a:Z

    if-eqz v2, :cond_47b

    sget-boolean v2, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v2, :cond_47b

    sget-boolean v2, Lvh/m1;->a:Z

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1302d9

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "K"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2, v7}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :cond_47b
    if-lez v4, :cond_487

    iget-object v2, v0, Lhh/m;->a:Lhh/o;

    iget-object v2, v2, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-string v3, "OK"

    invoke-virtual {v2, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_490

    :cond_487
    iget-object v2, v0, Lhh/m;->a:Lhh/o;

    iget-object v2, v2, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-string v3, "EMPTY, no EPG data in your sources! Configure an EPG source from your IPTV provider!"

    invoke-virtual {v2, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :goto_490
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    new-instance v3, Lah/s;

    const/4 v6, 0x0

    invoke-direct {v3, v6}, Lah/s;-><init>(I)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v3}, Lah/e2;->e(Ljava/lang/Number;Lpc/a;)V

    if-lez v4, :cond_4af

    sget-object v1, Lah/k;->a:Lah/k;

    invoke-static {}, Lah/k;->a()V

    :cond_4af
    if-lez v4, :cond_4b9

    new-instance v1, Lhh/e;

    invoke-direct {v1, v7}, Lhh/e;-><init>(Lkg/r;)V

    invoke-virtual {v1, v6}, Lhh/e;->a(Z)V

    :cond_4b9
    if-lez v4, :cond_4c0

    sget-object v1, Lsh/p3;->v:Landroid/util/LruCache;

    invoke-static {}, Lsh/p3$a;->a()V

    :cond_4c0
    if-lez v4, :cond_4ca

    new-instance v1, Lah/s3;

    invoke-direct {v1, v5}, Lah/s3;-><init>(I)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    :cond_4ca
    sget-object v1, Lkg/g3;->O0:Lkg/g3;

    invoke-virtual {v1, v8}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_50e

    sget-object v1, Lhh/a;->a:Lcc/n;

    :try_start_4d4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lag/g0;->a:J

    add-long/2addr v1, v3

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v3

    sub-long/2addr v1, v3

    invoke-static {}, Lhh/a;->a()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_509

    array-length v4, v3

    const/4 v9, 0x0

    :goto_4f0
    if-ge v9, v4, :cond_507

    aget-object v5, v3, v9

    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    cmp-long v7, v10, v1

    if-gez v7, :cond_504

    invoke-virtual {v5}, Ljava/io/File;->length()J

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    add-int/lit8 v6, v6, 0x1

    :cond_504
    add-int/lit8 v9, v9, 0x1

    goto :goto_4f0

    :cond_507
    move v9, v6

    goto :goto_50a

    :cond_509
    const/4 v9, 0x0

    :goto_50a
    if-lez v9, :cond_50e

    sget-object v1, Lag/g0;->c:Lcc/n;
    :try_end_50e
    .catch Ljava/lang/Exception; {:try_start_4d4 .. :try_end_50e} :catch_50e

    :catch_50e
    :cond_50e
    return v8
.end method

###### Class hh.m.a (hh.m$a)
.class public interface abstract Lhh/m$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Ljava/util/List;Lng/e;)V
.end method
