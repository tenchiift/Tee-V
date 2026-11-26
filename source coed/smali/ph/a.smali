###### Class ph.a (ph.a)
.class public final Lph/a;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/app/Activity;Lng/e;Lng/a;)V
    .registers 27

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    new-instance v3, Lsh/h;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f13047c

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x6

    const/4 v6, 0x0

    invoke-direct {v3, v4, v6, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-virtual {v1}, Lng/e;->q()Lah/m1;

    move-result-object v4

    invoke-virtual {v4}, Lah/m1;->b()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v1}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x2

    invoke-static {v3, v5, v6, v7}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    move-object v5, v4

    check-cast v5, Ljava/lang/Iterable;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_2f
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x5

    if-eqz v5, :cond_70

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    sget-object v14, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-instance v7, Ljh/w;

    invoke-direct {v7, v1, v2, v5, v6}, Ljh/w;-><init>(Ljava/lang/Object;Lpc/a;Ljava/lang/String;I)V

    const v20, 0xfbfe

    move-object v6, v4

    move-object v4, v5

    const/4 v5, 0x0

    move-object v8, v6

    const/4 v6, 0x0

    move-object/from16 v19, v7

    const/4 v7, 0x0

    move-object v9, v8

    const/4 v8, 0x0

    move-object v10, v9

    const/4 v9, 0x0

    move-object v11, v10

    const/4 v10, 0x0

    move-object v12, v11

    const/4 v11, 0x0

    move-object v13, v12

    const/4 v12, 0x0

    move-object v15, v13

    const/4 v13, 0x0

    move-object/from16 v16, v15

    const/4 v15, 0x0

    move-object/from16 v17, v16

    const/16 v16, 0x0

    move-object/from16 v18, v17

    const/16 v17, 0x0

    move-object/from16 v22, v18

    const/16 v18, 0x0

    move-object/from16 v0, v22

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v4, v0

    goto :goto_2f

    :cond_70
    move-object v0, v4

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->e:Lah/i0;

    iget-object v4, v4, Lah/i0;->b:Lah/i0$a;

    iget-object v4, v4, Lah/i0$a;->e:Ljava/lang/Object;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_85
    :goto_85
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Ljava/lang/String;

    invoke-interface {v0, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_85

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_85

    :cond_9c
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v4, 0x0

    :goto_a1
    if-ge v4, v0, :cond_e7

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v21, v4, 0x1

    move-object v4, v7

    check-cast v4, Ljava/lang/String;

    sget-object v14, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v7, Lah/x2;

    invoke-direct {v7, v1, v2, v4, v6}, Lah/x2;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v20, 0xfbfe

    move-object v8, v5

    const/4 v5, 0x0

    const/4 v9, 0x5

    const/4 v6, 0x0

    move-object/from16 v19, v7

    const/4 v7, 0x0

    move-object v10, v8

    const/4 v8, 0x0

    const/4 v11, 0x5

    const/4 v9, 0x0

    move-object v12, v10

    const/4 v10, 0x0

    const/4 v13, 0x5

    const/4 v11, 0x0

    move-object v15, v12

    const/4 v12, 0x0

    const/16 v16, 0x5

    const/4 v13, 0x0

    move-object/from16 v17, v15

    const/4 v15, 0x0

    const/16 v18, 0x5

    const/16 v16, 0x0

    move-object/from16 v22, v17

    const/16 v17, 0x0

    const/16 v23, 0x5

    const/16 v18, 0x0

    move/from16 v23, v0

    const/4 v0, 0x5

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move/from16 v4, v21

    move-object/from16 v5, v22

    move/from16 v0, v23

    const/4 v6, 0x5

    goto :goto_a1

    :cond_e7
    const/4 v0, 0x5

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f130026

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v7, Lgg/a;

    const/16 v5, 0x56

    invoke-direct {v7, v5}, Lgg/a;-><init>(I)V

    new-instance v5, Lkg/b0;

    move-object/from16 v6, p0

    invoke-direct {v5, v6, v1, v2, v0}, Lkg/b0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v18, 0xffde

    move-object v1, v3

    const/4 v3, 0x0

    move-object v2, v4

    const/4 v4, 0x0

    move-object/from16 v17, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 v0, p0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v3, v1

    invoke-virtual {v3, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method
