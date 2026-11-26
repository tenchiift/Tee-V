###### Class sh.f2 (sh.f2)
.class public final Lsh/f2;
.super Ljava/lang/Object;


# static fields
.field public static final a:Log/p;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Log/p;

    const/16 v1, 0xd

    invoke-direct {v0, v1}, Log/p;-><init>(I)V

    sput-object v0, Lsh/f2;->a:Log/p;

    return-void
.end method

.method public static a(Landroid/app/Activity;Lpc/a;Lah/u3;Z)V
    .registers 36

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/16 v3, 0x235

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v12, Lsh/h;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-direct {v12, v4, v4, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const-string v3, "search"

    sget-object v5, Lsh/f2;->a:Log/p;

    invoke-virtual {v5, v3}, Log/p;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    const/4 v6, 0x7

    if-eqz v3, :cond_5c

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v7, 0x7f130335

    invoke-virtual {v3, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    const/16 v3, 0x348

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    new-instance v3, Lag/h;

    invoke-direct {v3, v6, v0, v2}, Lag/h;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v29, 0xffbe

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v28, v3

    invoke-static/range {v12 .. v29}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_5c
    const-string v3, "live"

    invoke-virtual {v5, v3}, Log/p;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    const/16 v7, 0xf

    const v8, 0x7f13032f

    if-eqz v3, :cond_ca

    if-nez p3, :cond_ca

    instance-of v3, v0, Lstudio/scillarium/ottnavigator/MainActivity;

    if-eqz v3, :cond_79

    move-object v3, v0

    check-cast v3, Lstudio/scillarium/ottnavigator/MainActivity;

    goto :goto_7a

    :cond_79
    move-object v3, v4

    :goto_7a
    if-eqz v3, :cond_8d

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/MainActivity;->p()Lstudio/scillarium/ottnavigator/c;

    move-result-object v3

    if-eqz v3, :cond_8d

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/c;->c0:Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_8d

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/fragment/app/c;

    goto :goto_8e

    :cond_8d
    move-object v3, v4

    :goto_8e
    instance-of v3, v3, Ljg/j1;

    if-nez v3, :cond_ca

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    new-instance v3, Lgg/a;

    invoke-direct {v3, v7}, Lgg/a;-><init>(I)V

    new-instance v9, Lah/z0;

    const/16 v10, 0xb

    invoke-direct {v9, v10, v2, v0}, Lah/z0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v29, 0xffde

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v18, v3

    move-object/from16 v28, v9

    invoke-static/range {v12 .. v29}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_ca
    const-string v3, "qs"

    invoke-virtual {v5, v3}, Log/p;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    const/4 v10, 0x1

    const/4 v13, 0x0

    if-eqz v9, :cond_195

    if-eqz p3, :cond_195

    sget-object v9, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->h()Z

    move-result v9

    if-eqz v9, :cond_195

    sget-object v9, Lkg/g3;->S2:Lkg/g3;

    invoke-virtual {v9, v10}, Lkg/g3;->l(Z)Z

    move-result v9

    if-eqz v9, :cond_195

    sget-object v9, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    new-instance v14, Lgg/a;

    invoke-direct {v14, v7}, Lgg/a;-><init>(I)V

    new-instance v7, Lsh/e2;

    invoke-direct {v7, v1, v13}, Lsh/e2;-><init>(Lpc/a;I)V

    const v29, 0xffde

    move-object/from16 v18, v14

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v28, v7

    move-object v13, v9

    const/4 v7, 0x0

    invoke-static/range {v12 .. v29}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v9, Log/a0;->c:Ljava/util/List;

    check-cast v9, Ljava/lang/Iterable;

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    const/4 v13, 0x0

    :goto_12d
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_195

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v30, v13, 0x1

    if-ltz v13, :cond_18f

    check-cast v14, Log/a0$a;

    sget-object v15, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v15

    invoke-virtual {v15, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v31, v4

    iget-object v4, v14, Log/a0$a;->d:Ljava/lang/String;

    const-string v7, " ("

    const-string v8, ")"

    invoke-static {v15, v7, v4, v8}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-boolean v7, Lvh/m1;->a:Z

    invoke-static {v13}, Lvh/m1;->s(I)I

    move-result v7

    new-instance v8, Lgg/a;

    invoke-direct {v8, v7}, Lgg/a;-><init>(I)V

    new-instance v7, Lah/b1;

    invoke-direct {v7, v6, v14, v1}, Lah/b1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v29, 0xffce

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x1

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object v13, v4

    move-object/from16 v28, v7

    move-object/from16 v18, v8

    invoke-static/range {v12 .. v29}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move/from16 v13, v30

    move-object/from16 v4, v31

    const/4 v7, 0x0

    const v8, 0x7f13032f

    goto :goto_12d

    :cond_18f
    move-object/from16 v31, v4

    invoke-static {}, Ldc/l;->N()V

    throw v31

    :cond_195
    const-string v4, "archive"

    invoke-virtual {v5, v4}, Log/p;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_252

    sget-object v4, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->f()Z

    move-result v4

    if-eqz v4, :cond_252

    sget-object v4, Lkg/g3;->B1:Lkg/g3;

    invoke-virtual {v4, v10}, Lkg/g3;->l(Z)Z

    move-result v4

    if-eqz v4, :cond_252

    sget-object v4, Lkg/g3;->C3:Lkg/g3;

    invoke-virtual {v4, v10}, Lkg/g3;->t(Z)J

    move-result-wide v7

    long-to-int v4, v7

    if-ltz v4, :cond_1f4

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v7, 0x7f1300ad

    invoke-virtual {v4, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    const/16 v4, 0x151

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    new-instance v4, Loh/y2;

    invoke-direct {v4, v0, v2, v1}, Loh/y2;-><init>(Landroid/app/Activity;Lpc/a;Lpc/a;)V

    const v29, 0xffae

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x1

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v28, v4

    invoke-static/range {v12 .. v29}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_1f4
    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v7, 0x7f1300bd

    invoke-virtual {v4, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v7, Lsh/c2;

    invoke-direct {v7, v2, v0, v1, v10}, Lsh/c2;-><init>(Lpc/a;Landroid/app/Activity;Lpc/a;I)V

    const v21, 0xffae

    const/4 v8, 0x7

    const/4 v6, 0x0

    move-object/from16 v20, v7

    const/4 v7, 0x0

    const/4 v9, 0x7

    const/4 v8, 0x0

    const/4 v13, 0x7

    const/4 v9, 0x1

    const/4 v14, 0x1

    const/4 v10, 0x0

    move-object v15, v5

    move-object v5, v4

    move-object v4, v12

    const/4 v12, 0x0

    const/16 v16, 0x7

    const/4 v13, 0x0

    const/16 v17, 0x1

    const/4 v14, 0x0

    move-object/from16 v18, v15

    const/4 v15, 0x0

    const/16 v19, 0x7

    const/16 v16, 0x0

    const/16 v22, 0x1

    const/16 v17, 0x0

    move-object/from16 v23, v18

    const/16 v18, 0x0

    const/16 v24, 0x7

    const/16 v19, 0x0

    move-object/from16 v30, v3

    move-object/from16 v3, v23

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v12, v4

    const v4, 0x7f1300c0

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v4, Loh/r;

    invoke-direct {v4, v0, v2, v1}, Loh/r;-><init>(Landroid/app/Activity;Lpc/a;Lpc/a;)V

    move-object/from16 v20, v4

    move-object v4, v12

    const/4 v12, 0x0

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v12, v4

    goto :goto_255

    :cond_252
    move-object/from16 v30, v3

    move-object v3, v5

    :goto_255
    const-string v4, "recent"

    invoke-virtual {v3, v4}, Log/p;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_2a6

    sget-object v4, Lkg/g3;->f3:Lkg/g3;

    const/4 v14, 0x1

    invoke-virtual {v4, v14}, Lkg/g3;->t(Z)J

    move-result-wide v4

    long-to-int v5, v4

    if-ltz v5, :cond_2a6

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f1300be

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    const/16 v4, 0x2d9

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    new-instance v4, Lkg/s0;

    const/4 v5, 0x3

    invoke-direct {v4, v2, v0, v1, v5}, Lkg/s0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v29, 0xffae

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x1

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v28, v4

    invoke-static/range {v12 .. v29}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_2a6
    const-string v4, "js"

    invoke-virtual {v3, v4}, Log/p;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_2f0

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f1304de

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    new-instance v4, Lgg/a;

    const/16 v5, 0x60

    invoke-direct {v4, v5}, Lgg/a;-><init>(I)V

    new-instance v5, Lsh/c2;

    const/4 v7, 0x0

    invoke-direct {v5, v2, v0, v1, v7}, Lsh/c2;-><init>(Lpc/a;Landroid/app/Activity;Lpc/a;I)V

    const v29, 0xffce

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x1

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v18, v4

    move-object/from16 v28, v5

    invoke-static/range {v12 .. v29}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_2f0
    move-object/from16 v4, v30

    invoke-virtual {v3, v4}, Log/p;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_352

    sget-object v4, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->h()Z

    move-result v4

    if-eqz v4, :cond_352

    sget-object v4, Lkg/g3;->S2:Lkg/g3;

    const/4 v14, 0x1

    invoke-virtual {v4, v14}, Lkg/g3;->l(Z)Z

    move-result v4

    if-eqz v4, :cond_352

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v4

    if-eqz v4, :cond_352

    const v4, 0x7f130331

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    const/16 v4, 0x4e0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    new-instance v4, Ljg/y0;

    const/4 v8, 0x7

    invoke-direct {v4, v8, v0, v1}, Ljg/y0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v29, 0xffae

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x1

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v28, v4

    invoke-static/range {v12 .. v29}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_352
    const-string v1, "settings"

    invoke-virtual {v3, v1}, Log/p;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_3a7

    sget-object v1, Lkg/g3;->y0:Lkg/g3;

    const/4 v14, 0x1

    invoke-virtual {v1, v14}, Lkg/g3;->t(Z)J

    move-result-wide v3

    long-to-int v1, v3

    if-ltz v1, :cond_3a7

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v3, 0x7f130336

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    new-instance v1, Lgg/a;

    const/16 v3, 0x48

    invoke-direct {v1, v3}, Lgg/a;-><init>(I)V

    new-instance v3, Log/h0;

    const/16 v4, 0x8

    invoke-direct {v3, v4, v2, v0}, Log/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v29, 0xffde

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v18, v1

    move-object/from16 v28, v3

    invoke-static/range {v12 .. v29}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_3a7
    invoke-virtual {v12, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public static synthetic b(ILandroid/app/Activity;Lpc/a;)V
    .registers 4

    and-int/lit8 p0, p0, 0x2

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    move-object p2, v0

    :cond_6
    const/4 p0, 0x0

    invoke-static {p1, p2, v0, p0}, Lsh/f2;->a(Landroid/app/Activity;Lpc/a;Lah/u3;Z)V

    return-void
.end method

###### Class sh.c2 (sh.c2)
.class public final synthetic Lsh/c2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lpc/a;

.field public final synthetic c:Landroid/app/Activity;

.field public final synthetic d:Lpc/a;


# direct methods
.method public synthetic constructor <init>(Lpc/a;Landroid/app/Activity;Lpc/a;I)V
    .registers 5

    iput p4, p0, Lsh/c2;->a:I

    iput-object p1, p0, Lsh/c2;->b:Lpc/a;

    iput-object p2, p0, Lsh/c2;->c:Landroid/app/Activity;

    iput-object p3, p0, Lsh/c2;->d:Lpc/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lsh/c2;->a:I

    packed-switch v0, :pswitch_data_56

    iget-object v0, p0, Lsh/c2;->b:Lpc/a;

    if-eqz v0, :cond_c

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_c
    new-instance v0, Lsh/w;

    new-instance v1, Lth/a;

    new-instance v2, Lah/l4;

    const/4 v3, 0x6

    iget-object v4, p0, Lsh/c2;->c:Landroid/app/Activity;

    iget-object v5, p0, Lsh/c2;->d:Lpc/a;

    invoke-direct {v2, v3, v4, v5}, Lah/l4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v1, v4, v2}, Lth/a;-><init>(Landroid/app/Activity;Lah/l4;)V

    new-instance v2, Lah/j1;

    const/4 v3, 0x1

    invoke-direct {v2, v4, v3}, Lah/j1;-><init>(Ljava/lang/Object;I)V

    const/4 v3, 0x0

    const/4 v5, 0x4

    invoke-direct {v0, v1, v2, v3, v5}, Lsh/w;-><init>(Lth/o;Lpc/p;Lpc/l;I)V

    invoke-virtual {v0, v4}, Lsh/w;->m(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_2e
    iget-object v0, p0, Lsh/c2;->b:Lpc/a;

    if-eqz v0, :cond_35

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_35
    new-instance v0, Lsh/w;

    new-instance v1, Lth/h;

    new-instance v2, Lah/w3;

    const/4 v3, 0x1

    iget-object v4, p0, Lsh/c2;->c:Landroid/app/Activity;

    iget-object v5, p0, Lsh/c2;->d:Lpc/a;

    invoke-direct {v2, v3, v4, v5}, Lah/w3;-><init>(ILandroid/app/Activity;Lpc/a;)V

    invoke-direct {v1, v4, v2}, Lth/h;-><init>(Landroid/app/Activity;Lpc/a;)V

    new-instance v2, Lnh/k;

    const/4 v3, 0x2

    invoke-direct {v2, v4, v3}, Lnh/k;-><init>(Ljava/lang/Object;I)V

    const/4 v5, 0x0

    invoke-direct {v0, v1, v5, v2, v3}, Lsh/w;-><init>(Lth/o;Lpc/p;Lpc/l;I)V

    invoke-virtual {v0, v4}, Lsh/w;->m(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_56
    .packed-switch 0x0
        :pswitch_2e
    .end packed-switch
.end method
