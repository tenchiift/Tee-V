###### Class oh.u3 (oh.u3)
.class public final Loh/u3;
.super Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(Landroid/app/Activity;Ljh/j;Ljh/j;ZLpc/a;)V
    .registers 57

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/16 v3, 0x6f0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iget-object v3, v1, Ljh/j;->b:Lng/j;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    const/4 v4, 0x5

    const/16 v5, 0xc

    const/4 v6, 0x6

    const/16 v7, 0x64

    const/16 v8, 0x63

    const/4 v10, 0x0

    const v12, 0x7f130409

    const v13, 0x7f13040a

    const/4 v14, 0x2

    const/4 v15, 0x1

    if-eqz v3, :cond_1c8

    if-eq v3, v15, :cond_1c8

    if-eq v3, v14, :cond_1c8

    const/4 v14, 0x3

    if-eq v3, v14, :cond_32

    const/4 v2, 0x4

    if-eq v3, v2, :cond_1c8

    sget-object v0, Lag/g0;->c:Lcc/n;

    return-void

    :cond_32
    new-instance v3, Lsh/h;

    iget-object v9, v1, Ljh/j;->c:Lfg/c;

    iget-object v9, v9, Lfg/c;->a:Ljava/lang/String;

    invoke-direct {v3, v9, v10, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v9, 0x7f1303f9

    invoke-virtual {v6, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v17

    const/16 v6, 0x409

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    new-instance v6, Lah/m4;

    invoke-direct {v6, v4, v0, v1}, Lah/m4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v33, 0xffbe

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    move-object/from16 v16, v3

    move-object/from16 v32, v6

    invoke-static/range {v16 .. v33}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v3, 0x7f130479

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v17

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v18

    const/16 v3, 0x410

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    new-instance v3, Lah/x0;

    invoke-direct {v3, v14, v0, v1}, Lah/x0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v33, 0xffbc

    move-object/from16 v32, v3

    invoke-static/range {v16 .. v33}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v3, Lkg/g3;->P0:Lkg/g3;

    invoke-virtual {v3, v15}, Lkg/g3;->t(Z)J

    move-result-wide v3

    long-to-int v4, v3

    const/16 v3, 0xa

    if-gez v4, :cond_aa

    goto/16 :goto_149

    :cond_aa
    if-eqz p3, :cond_ae

    goto/16 :goto_149

    :cond_ae
    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->h:Lah/d5;

    iget-object v4, v4, Lah/d5;->g:Ljava/util/Set;

    iget-object v6, v1, Ljh/j;->c:Lfg/c;

    iget-object v6, v6, Lfg/c;->a:Ljava/lang/String;

    invoke-interface {v4, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_fa

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    new-instance v4, Lgg/a;

    invoke-direct {v4, v8}, Lgg/a;-><init>(I)V

    new-instance v6, Lah/y0;

    invoke-direct {v6, v1, v3}, Lah/y0;-><init>(Ljava/lang/Object;I)V

    const v29, 0xffce

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v12, v16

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

    move-object/from16 v28, v6

    invoke-static/range {v12 .. v29}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :goto_f7
    move-object/from16 v16, v12

    goto :goto_149

    :cond_fa
    new-instance v4, Lah/l5;

    const/16 v6, 0xd

    invoke-direct {v4, v1, v6}, Lah/l5;-><init>(Ljava/lang/Object;I)V

    new-instance v6, Lcc/n;

    invoke-direct {v6, v4}, Lcc/n;-><init>(Lpc/a;)V

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-nez v4, :cond_149

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    new-instance v4, Lgg/a;

    invoke-direct {v4, v7}, Lgg/a;-><init>(I)V

    new-instance v6, Lah/a1;

    invoke-direct {v6, v1, v5}, Lah/a1;-><init>(Ljava/lang/Object;I)V

    const v29, 0xffce

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v12, v16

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

    move-object/from16 v28, v6

    invoke-static/range {v12 .. v29}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_f7

    :cond_149
    :goto_149
    if-eqz v2, :cond_188

    iget-object v4, v2, Ljh/j;->b:Lng/j;

    sget-object v6, Lng/j;->h:Lng/j;

    if-ne v4, v6, :cond_188

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v6, 0x7f130145

    invoke-virtual {v4, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lah/r2;

    invoke-direct {v6, v1, v5}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    const v21, 0xffae

    move-object/from16 v20, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v5, v10

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v17, v5

    move-object v5, v4

    move-object/from16 v4, v16

    const/16 v16, 0x0

    move-object/from16 v18, v17

    const/16 v17, 0x0

    move-object/from16 v19, v18

    const/16 v18, 0x0

    move-object/from16 v22, v19

    const/16 v19, 0x0

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v16, v4

    :cond_188
    if-eqz v2, :cond_18d

    iget-object v10, v2, Ljh/j;->b:Lng/j;

    goto :goto_18e

    :cond_18d
    const/4 v10, 0x0

    :goto_18e
    sget-object v2, Lng/j;->h:Lng/j;

    if-eq v10, v2, :cond_1c2

    const v2, 0x7f1304cb

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x68c

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v4, Lah/c1;

    invoke-direct {v4, v1, v3}, Lah/c1;-><init>(Ljava/lang/Object;I)V

    const v18, 0xffae

    const/4 v3, 0x0

    move-object/from16 v17, v4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v1, v16

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v12, v1

    goto :goto_1c4

    :cond_1c2
    move-object/from16 v12, v16

    :goto_1c4
    invoke-virtual {v12, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void

    :cond_1c8
    new-instance v2, Lsh/h;

    iget-object v3, v1, Ljh/j;->c:Lfg/c;

    iget-object v3, v3, Lfg/c;->a:Ljava/lang/String;

    const/4 v9, 0x0

    invoke-direct {v2, v3, v9, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    if-eqz p3, :cond_1dc

    invoke-virtual {v1}, Ljh/j;->d()Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x2

    invoke-static {v2, v3, v9, v6}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    :cond_1dc
    iget-object v3, v1, Ljh/j;->b:Lng/j;

    sget-object v6, Lng/j;->e:Lng/j;

    if-eq v3, v6, :cond_26f

    sget-object v10, Lng/j;->h:Lng/j;

    if-eq v3, v10, :cond_26f

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->h:Lah/d5;

    invoke-virtual {v3, v1}, Lah/d5;->z(Ljh/j;)Z

    move-result v3

    if-eqz v3, :cond_230

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v10, 0x7f130137

    invoke-virtual {v3, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v35

    const/16 v3, 0x6cf

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v41

    new-instance v3, Lah/d0;

    invoke-direct {v3, v1, v5}, Lah/d0;-><init>(Ljava/lang/Object;I)V

    const v51, 0xffae

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x1

    const/16 v40, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    move-object/from16 v34, v2

    move-object/from16 v50, v3

    invoke-static/range {v34 .. v51}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_271

    :cond_230
    move-object/from16 v34, v2

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130145

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v35

    const/16 v2, 0x6ce

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v41

    new-instance v2, Loh/r;

    move-object/from16 v3, p4

    invoke-direct {v2, v1, v3, v0}, Loh/r;-><init>(Ljh/j;Lpc/a;Landroid/app/Activity;)V

    const v51, 0xffae

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x1

    const/16 v40, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    move-object/from16 v50, v2

    invoke-static/range {v34 .. v51}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_271

    :cond_26f
    move-object/from16 v34, v2

    :goto_271
    sget-object v2, Lkg/g3;->P0:Lkg/g3;

    invoke-virtual {v2, v15}, Lkg/g3;->t(Z)J

    move-result-wide v9

    long-to-int v3, v9

    const/16 v9, 0x8

    if-ltz v3, :cond_3a5

    if-eqz p3, :cond_305

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->h:Lah/d5;

    iget-object v2, v2, Lah/d5;->g:Ljava/util/Set;

    iget-object v3, v1, Ljh/j;->c:Lfg/c;

    iget-object v3, v3, Lfg/c;->a:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2cb

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v35

    new-instance v2, Lgg/a;

    invoke-direct {v2, v8}, Lgg/a;-><init>(I)V

    new-instance v3, Lah/j4;

    invoke-direct {v3, v15, v1}, Lah/j4;-><init>(ILjh/j;)V

    const v51, 0xffce

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x1

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    move-object/from16 v40, v2

    move-object/from16 v50, v3

    invoke-static/range {v34 .. v51}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto/16 :goto_3a5

    :cond_2cb
    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v35

    new-instance v2, Lgg/a;

    invoke-direct {v2, v7}, Lgg/a;-><init>(I)V

    new-instance v3, Ldh/g;

    invoke-direct {v3, v1, v9}, Ldh/g;-><init>(Ljava/lang/Object;I)V

    const v51, 0xffce

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x1

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    move-object/from16 v40, v2

    move-object/from16 v50, v3

    invoke-static/range {v34 .. v51}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto/16 :goto_3a5

    :cond_305
    invoke-virtual {v1}, Ljh/j;->l()Ljava/util/LinkedList;

    move-result-object v3

    invoke-static {v15, v3}, Ldc/s;->e0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljh/j;

    if-eqz v3, :cond_314

    iget-object v10, v3, Ljh/j;->b:Lng/j;

    goto :goto_315

    :cond_314
    const/4 v10, 0x0

    :goto_315
    const/4 v3, 0x0

    if-eqz v10, :cond_31d

    iget-boolean v5, v10, Lng/j;->a:Z

    if-ne v5, v15, :cond_31d

    const/4 v3, 0x1

    :cond_31d
    sget-object v5, Lng/j;->j:Lng/j;

    if-eq v10, v5, :cond_323

    if-nez v3, :cond_3a5

    :cond_323
    invoke-virtual {v2, v15}, Lkg/g3;->t(Z)J

    move-result-wide v2

    long-to-int v3, v2

    if-ltz v3, :cond_3a5

    iget-object v2, v1, Ljh/j;->b:Lng/j;

    if-ne v2, v6, :cond_36b

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v35

    new-instance v2, Lgg/a;

    const/16 v3, 0x4e

    invoke-direct {v2, v3}, Lgg/a;-><init>(I)V

    new-instance v3, Ldh/h;

    const/16 v4, 0x9

    invoke-direct {v3, v1, v4}, Ldh/h;-><init>(Ljava/lang/Object;I)V

    const v51, 0xffce

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x1

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    move-object/from16 v40, v2

    move-object/from16 v50, v3

    invoke-static/range {v34 .. v51}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_3a5

    :cond_36b
    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v35

    new-instance v2, Lgg/a;

    const/16 v3, 0x4d

    invoke-direct {v2, v3}, Lgg/a;-><init>(I)V

    new-instance v3, Ldh/i;

    invoke-direct {v3, v1, v4}, Ldh/i;-><init>(Ljava/lang/Object;I)V

    const v51, 0xffce

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x1

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    move-object/from16 v40, v2

    move-object/from16 v50, v3

    invoke-static/range {v34 .. v51}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_3a5
    :goto_3a5
    iget-object v2, v1, Ljh/j;->b:Lng/j;

    sget-object v3, Lng/j;->h:Lng/j;

    if-ne v2, v3, :cond_3f1

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130153

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->h:Lah/d5;

    iget-object v2, v2, Lah/d5;->c:Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const-string v3, "["

    const-string v4, "]"

    invoke-static {v2, v3, v4}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v2, Lah/a3;

    const/16 v3, 0xe

    invoke-direct {v2, v3}, Lah/a3;-><init>(I)V

    const v21, 0xffac

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v3, 0x8

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v20, v2

    move-object/from16 v4, v34

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_3f3

    :cond_3f1
    const/16 v3, 0x8

    :goto_3f3
    iget-object v2, v1, Ljh/j;->b:Lng/j;

    iget-boolean v2, v2, Lng/j;->a:Z

    if-nez v2, :cond_453

    sget-object v2, Lkg/f3;->l:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lkg/f3;->m:Lcg/z;

    invoke-virtual {v4}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lkg/f3;->n:Lcg/z;

    invoke-virtual {v5}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v2, v4, v5}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1}, Ljh/j;->d()Ljava/lang/String;

    move-result-object v1

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f1304cc

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v35

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v45

    new-instance v2, Lah/z3;

    invoke-direct {v2, v3, v1, v0}, Lah/z3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v51, 0xfbee

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x1

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    move-object/from16 v50, v2

    invoke-static/range {v34 .. v51}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_453
    move-object/from16 v4, v34

    invoke-virtual {v4, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public static synthetic b(Landroid/app/Activity;Ljh/j;Ljh/j;ZLpc/a;I)V
    .registers 8

    and-int/lit8 v0, p5, 0x4

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p2, v1

    :cond_6
    and-int/lit8 v0, p5, 0x8

    if-eqz v0, :cond_b

    const/4 p3, 0x0

    :cond_b
    and-int/lit8 p5, p5, 0x10

    if-eqz p5, :cond_10

    move-object p4, v1

    :cond_10
    invoke-static {p0, p1, p2, p3, p4}, Loh/u3;->a(Landroid/app/Activity;Ljh/j;Ljh/j;ZLpc/a;)V

    return-void
.end method

.method public static c(Ljh/j;Lpc/l;)Z
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    iget-object p0, p0, Ljh/j;->a:Ljh/j;

    invoke-static {p0, p1}, Loh/u3;->c(Ljh/j;Lpc/l;)Z

    move-result p0

    return p0
.end method
