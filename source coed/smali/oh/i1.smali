###### Class oh.i1 (oh.i1)
.class public final Loh/i1;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Lng/e;

.field public final c:Lhh/v;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lng/e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/i1;->a:Landroid/app/Activity;

    iput-object p2, p0, Loh/i1;->b:Lng/e;

    new-instance p1, Lhh/v;

    invoke-direct {p1, p2}, Lhh/v;-><init>(Lng/e;)V

    iput-object p1, p0, Loh/i1;->c:Lhh/v;

    new-instance p1, Lah/c5;

    const/4 p2, 0x6

    invoke-direct {p1, p0, p2}, Lah/c5;-><init>(Ljava/lang/Object;I)V

    invoke-static {p1}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/ArrayList;Lhh/v$b;Ljava/lang/String;)V
    .registers 32

    move-object/from16 v1, p0

    move-object/from16 v6, p3

    new-instance v7, Lsh/h;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f130067

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ldh/g;

    const/4 v3, 0x7

    invoke-direct {v2, v1, v3}, Ldh/g;-><init>(Ljava/lang/Object;I)V

    const/4 v3, 0x4

    invoke-direct {v7, v0, v2, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v0, v1, Loh/i1;->b:Lng/e;

    iget-object v0, v0, Lng/e;->c:Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v8, 0x2

    invoke-static {v7, v0, v2, v8}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    const v0, 0x7f1300cc

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    new-instance v13, Lgg/a;

    const/16 v0, 0x1b

    invoke-direct {v13, v0}, Lgg/a;-><init>(I)V

    new-instance v0, Lkg/b0;

    const/4 v4, 0x4

    const/4 v5, 0x0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    invoke-direct/range {v0 .. v5}, Lkg/b0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V

    move-object/from16 v23, v0

    move-object v0, v1

    move-object v1, v3

    const v24, 0xffdc

    move-object v8, v9

    const/4 v3, 0x2

    const-string v9, "A..Z"

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-static/range {v7 .. v24}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v4, 0x7f1300d2

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Lsh/h;->i(Ljava/lang/String;)V

    new-instance v4, Loh/t;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Loh/t;-><init>(I)V

    invoke-static {v2, v4}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    const/16 v5, 0x14

    invoke-static {v4, v5}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_8f
    :goto_8f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, 0x0

    if-eqz v8, :cond_d8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v10, v8

    check-cast v10, Lhh/v$a;

    invoke-virtual {v10}, Lhh/v$a;->a()D

    move-result-wide v11

    const-wide v13, 0x3fd3333333333333L    # 0.3

    cmpl-double v15, v11, v13

    if-ltz v15, :cond_8f

    if-eqz v6, :cond_d4

    iget-object v10, v10, Lhh/v$a;->b:Ljava/lang/Object;

    check-cast v10, Ljava/lang/Iterable;

    instance-of v11, v10, Ljava/util/Collection;

    if-eqz v11, :cond_be

    move-object v11, v10

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_be

    goto :goto_8f

    :cond_be
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_c2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_8f

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {v11, v6, v9}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v11

    if-eqz v11, :cond_c2

    :cond_d4
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8f

    :cond_d8
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v8, 0x0

    :goto_dd
    if-ge v8, v4, :cond_14b

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v25, v8, 0x1

    check-cast v10, Lhh/v$a;

    invoke-virtual {v10}, Lhh/v$a;->a()D

    move-result-wide v11

    const/16 v8, 0x64

    int-to-double v13, v8

    mul-double v11, v11, v13

    invoke-static {v11, v12}, La4/b;->l(D)I

    move-result v8

    iget-object v11, v10, Lhh/v$a;->b:Ljava/lang/Object;

    move-object v12, v11

    check-cast v12, Ljava/lang/Iterable;

    const/16 v16, 0x0

    const/16 v17, 0x3f

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v11

    const-string v12, "%  "

    invoke-static {v8, v12, v11}, Landroidx/appcompat/widget/z;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v11, 0x0

    iget-object v9, v10, Lhh/v$a;->c:Ljava/lang/String;

    new-instance v12, Llh/u;

    const/4 v13, 0x3

    invoke-direct {v12, v0, v1, v10, v13}, Llh/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v24, 0xfffc

    const/4 v10, 0x0

    const/4 v13, 0x0

    const/4 v11, 0x0

    move-object/from16 v23, v12

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v21, 0x0

    const/16 v26, 0x0

    const/16 v22, 0x0

    move/from16 v27, v4

    const/4 v4, 0x0

    invoke-static/range {v7 .. v24}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move/from16 v8, v25

    move/from16 v4, v27

    const/4 v9, 0x0

    goto :goto_dd

    :cond_14b
    const/4 v4, 0x0

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v8, 0x7f1300b4

    invoke-virtual {v5, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Lsh/h;->i(Ljava/lang/String;)V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x0

    :cond_166
    if-ge v9, v8, :cond_195

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Lhh/v$a;

    iget-object v11, v10, Lhh/v$a;->b:Ljava/lang/Object;

    check-cast v11, Ljava/lang/Iterable;

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_178
    :goto_178
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_166

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-eqz v6, :cond_18c

    invoke-static {v12, v6, v4}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v13

    if-eqz v13, :cond_178

    :cond_18c
    new-instance v13, Lcc/j;

    invoke-direct {v13, v12, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_178

    :cond_195
    new-instance v2, Lgh/m;

    invoke-direct {v2, v3}, Lgh/m;-><init>(I)V

    invoke-static {v5, v2}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_1a4
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1e4

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcc/j;

    iget-object v3, v2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v2, v2, Lcc/j;->b:Ljava/lang/Object;

    check-cast v2, Lhh/v$a;

    iget-object v5, v2, Lhh/v$a;->c:Ljava/lang/String;

    new-instance v6, Loh/d1;

    invoke-direct {v6, v0, v1, v2, v4}, Loh/d1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v17, 0xfffc

    move-object v1, v3

    const/4 v3, 0x0

    const/4 v11, 0x0

    const/4 v4, 0x0

    move-object v2, v5

    const/4 v5, 0x0

    move-object/from16 v16, v6

    const/4 v6, 0x0

    move-object v0, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v13, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/4 v14, 0x0

    const/16 v19, 0x0

    const/4 v15, 0x0

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v1, p2

    move-object v7, v0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    goto :goto_1a4

    :cond_1e4
    move-object v1, v0

    iget-object v0, v1, Loh/i1;->a:Landroid/app/Activity;

    invoke-virtual {v7, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final b()V
    .registers 25

    move-object/from16 v0, p0

    sget-object v1, Log/a0;->a:Log/a0;

    iget-object v1, v0, Loh/i1;->c:Lhh/v;

    iget-object v1, v1, Lhh/v;->a:Lng/e;

    invoke-static {v1}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-nez v1, :cond_14

    sget-object v1, Ldc/u;->a:Ldc/u;

    goto/16 :goto_eb

    :cond_14
    new-instance v4, Lhh/o;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lhh/o;-><init>(Z)V

    iget-object v1, v1, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_1f

    goto :goto_20

    :cond_1f
    move-object v1, v3

    :goto_20
    invoke-static {v4, v1}, Lhh/z$a;->b(Lhh/o;Log/a0$a;)Ljava/util/ArrayList;

    move-result-object v1

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    :goto_2e
    if-ge v8, v7, :cond_5b

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    move-object v10, v9

    check-cast v10, Lhh/z;

    iget v11, v10, Lhh/z;->a:I

    const/4 v12, 0x3

    if-ne v11, v12, :cond_3f

    goto :goto_2e

    :cond_3f
    iget-object v11, v10, Lhh/z;->c:Ljava/util/List;

    check-cast v11, Ljava/util/Collection;

    if-eqz v11, :cond_4e

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_4c

    goto :goto_4e

    :cond_4c
    const/4 v11, 0x0

    goto :goto_4f

    :cond_4e
    :goto_4e
    const/4 v11, 0x1

    :goto_4f
    if-eqz v11, :cond_52

    goto :goto_2e

    :cond_52
    iget-object v10, v10, Lhh/z;->b:Ljava/lang/String;

    if-nez v10, :cond_57

    goto :goto_2e

    :cond_57
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2e

    :cond_5b
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    invoke-static {v6}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_6f
    const-string v11, "://"

    if-ge v10, v8, :cond_ab

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v13, v9, 0x1

    if-ltz v9, :cond_a7

    check-cast v12, Lhh/z;

    iget v9, v12, Lhh/z;->a:I

    iget-object v12, v12, Lhh/z;->b:Ljava/lang/String;

    const-string v14, "Provider "

    if-ne v9, v2, :cond_91

    new-instance v9, Lhh/v$b;

    invoke-static {v13, v14}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v9, v11, v12}, Lhh/v$b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a2

    :cond_91
    new-instance v9, Lhh/v$b;

    if-eqz v12, :cond_9a

    invoke-static {v12, v11}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    goto :goto_9b

    :cond_9a
    move-object v11, v3

    :goto_9b
    invoke-static {v14, v11}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v9, v11, v12}, Lhh/v$b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :goto_a2
    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v9, v13

    goto :goto_6f

    :cond_a7
    invoke-static {}, Ldc/l;->N()V

    throw v3

    :cond_ab
    invoke-interface {v1, v7}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    invoke-static {v6, v4, v5}, Lhh/z$a;->a(Ljava/util/ArrayList;Lhh/o;Z)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v4}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_c1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_e8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lhh/z;

    new-instance v7, Lhh/v$b;

    iget-object v8, v6, Lhh/z;->b:Ljava/lang/String;

    if-eqz v8, :cond_d8

    invoke-static {v8, v11}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_d9

    :cond_d8
    move-object v8, v3

    :goto_d9
    const-string v9, "Global "

    invoke-static {v9, v8}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iget-object v6, v6, Lhh/z;->b:Ljava/lang/String;

    invoke-direct {v7, v8, v6}, Lhh/v$b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c1

    :cond_e8
    invoke-interface {v1, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :goto_eb
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    iget-object v5, v0, Loh/i1;->a:Landroid/app/Activity;

    if-eqz v4, :cond_fe

    sget-boolean v1, Lvh/m1;->a:Z

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v1, 0x7f130197

    invoke-static {v1, v5, v3}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    return-void

    :cond_fe
    new-instance v6, Lsh/h;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v7, 0x7f130067

    invoke-virtual {v4, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x6

    invoke-direct {v6, v4, v3, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v4, v0, Loh/i1;->b:Lng/e;

    iget-object v4, v4, Lng/e;->c:Ljava/lang/String;

    invoke-static {v6, v4, v3, v2}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_14f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lhh/v$b;

    iget-object v7, v2, Lhh/v$b;->a:Ljava/lang/String;

    new-instance v3, Lag/a;

    const/4 v4, 0x5

    invoke-direct {v3, v4, v0, v2}, Lag/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v23, 0xfffe

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v22, v3

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_11e

    :cond_14f
    invoke-virtual {v6, v5}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

###### Class oh.i1.a (oh.i1$a)
.class public final Loh/i1$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Loh/i1;

.field public final synthetic b:Lhh/v$b;


# direct methods
.method public constructor <init>(Loh/i1;Lhh/v$b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/i1$a;->a:Loh/i1;

    iput-object p2, p0, Loh/i1$a;->b:Lhh/v$b;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    :try_start_0
    iget-object v0, p0, Loh/i1$a;->a:Loh/i1;

    iget-object v1, p0, Loh/i1$a;->b:Lhh/v$b;

    new-instance v2, Lsh/x;

    iget-object v3, v0, Loh/i1;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v3, Ljh/w;

    const/4 v4, 0x3

    invoke-direct {v3, v0, v1, v2, v4}, Ljh/w;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v3}, Lag/g0;->d(Lpc/a;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_14} :catch_15

    return-void

    :catch_15
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
