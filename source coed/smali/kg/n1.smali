###### Class kg.n1 (kg.n1)
.class public final Lkg/n1;
.super Ljava/lang/Object;


# direct methods
.method public static final a(Lkg/k;)V
    .registers 26

    move-object/from16 v0, p0

    new-instance v1, Lsh/h;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130520

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ldh/h;

    const/4 v4, 0x4

    invoke-direct {v3, v0, v4}, Ldh/h;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v1, v2, v3, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v2, Lkg/g3;->o4:Lkg/g3;

    const/16 v3, 0x3b

    invoke-static {v2, v3}, Lkg/g3;->s(Lkg/g3;C)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_31
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_65

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/16 v5, 0x2c

    invoke-static {v5, v4, v4}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    invoke-static {v5, v4, v7}, Lxc/n;->j0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_58

    sget-object v4, Lvh/y0;->a:Lvh/y0;

    invoke-virtual {v4, v6}, Lvh/y0;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_58

    move-object v4, v6

    :cond_58
    new-instance v5, Lkg/c3;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput-object v4, v5, Lkg/c3;->a:Ljava/lang/String;

    iput-object v6, v5, Lkg/c3;->b:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_31

    :cond_65
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_71
    const/4 v7, 0x1

    if-ge v6, v3, :cond_cc

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v19, v6, 0x1

    add-int/lit8 v20, v5, 0x1

    if-ltz v5, :cond_c7

    check-cast v8, Lkg/c3;

    iget-object v6, v8, Lkg/c3;->a:Ljava/lang/String;

    move v9, v3

    iget-object v3, v8, Lkg/c3;->b:Ljava/lang/String;

    sget-boolean v10, Lvh/m1;->a:Z

    invoke-static {v5}, Lvh/m1;->s(I)I

    move-result v5

    new-instance v10, Lgg/a;

    invoke-direct {v10, v5}, Lgg/a;-><init>(I)V

    new-instance v5, Lag/i;

    invoke-direct {v5, v0, v8, v2, v7}, Lag/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v18, 0xffdc

    const/4 v7, 0x0

    const/4 v4, 0x0

    move-object/from16 v17, v5

    const/4 v5, 0x0

    move-object v8, v2

    move-object v2, v6

    const/4 v6, 0x0

    move-object v11, v8

    const/4 v8, 0x0

    move v12, v9

    const/4 v9, 0x0

    move-object v7, v10

    const/4 v13, 0x0

    const/4 v10, 0x0

    move-object v14, v11

    const/4 v11, 0x0

    move v15, v12

    const/4 v12, 0x0

    const/16 v16, 0x0

    const/4 v13, 0x0

    move-object/from16 v21, v14

    const/4 v14, 0x0

    move/from16 v22, v15

    const/4 v15, 0x0

    const/16 v23, 0x0

    const/16 v16, 0x0

    move-object/from16 v24, v21

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move/from16 v6, v19

    move/from16 v5, v20

    move/from16 v3, v22

    move-object/from16 v2, v24

    const/4 v4, 0x0

    goto :goto_71

    :cond_c7
    invoke-static {}, Ldc/l;->N()V

    const/4 v0, 0x0

    throw v0

    :cond_cc
    move-object/from16 v24, v2

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130033

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {v24 .. v24}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    xor-int/lit8 v6, v3, 0x1

    new-instance v7, Lgg/a;

    const/16 v3, 0x60

    invoke-direct {v7, v3}, Lgg/a;-><init>(I)V

    new-instance v3, Lkg/k1;

    move-object/from16 v8, v24

    const/4 v13, 0x0

    invoke-direct {v3, v13, v0, v8}, Lkg/k1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v18, 0xffce

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    iget-object v0, v0, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method
