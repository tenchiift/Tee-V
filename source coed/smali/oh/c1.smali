###### Class oh.c1 (oh.c1)
.class public final Loh/c1;
.super Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 34

    if-eqz p1, :cond_533

    sget-object v0, Lah/p0;->a:Ljava/lang/Boolean;

    const/4 v7, 0x1

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_18

    :cond_c
    sget-object v0, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v0, v7}, Lkg/g3;->l(Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_18
    if-eqz v0, :cond_1c

    goto/16 :goto_533

    :cond_1c
    invoke-virtual/range {p1 .. p1}, Lng/e;->r()Z

    move-result v0

    if-eqz v0, :cond_3e

    sget-object v0, Lah/x3;->a:Lcc/n;

    invoke-static {v7}, Lah/x3;->c(I)Z

    move-result v0

    if-eqz v0, :cond_3e

    new-instance v0, Loh/m0;

    move-object/from16 v2, p0

    move-object/from16 v1, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    invoke-direct/range {v0 .. v5}, Loh/m0;-><init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V

    move-object v6, v2

    invoke-static {v7, v6, v0}, Lah/x3;->e(ILandroid/app/Activity;Lpc/a;)V

    return-void

    :cond_3e
    move-object/from16 v6, p0

    move-object/from16 v1, p1

    move-object/from16 v8, p3

    new-instance v9, Lsh/h;

    iget-object v0, v1, Lng/e;->c:Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x6

    invoke-direct {v9, v0, v2, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v0, Lkg/g3;->y0:Lkg/g3;

    invoke-virtual {v0, v7}, Lkg/g3;->t(Z)J

    move-result-wide v4

    long-to-int v0, v4

    invoke-virtual {v1}, Lng/e;->q()Lah/m1;

    move-result-object v4

    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->i:Lah/v1;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lah/v1;->h(Lng/e;)Z

    move-result v27

    iget-object v10, v4, Lah/m1;->s:Ljava/lang/Boolean;

    sget-object v11, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v10, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    iget-object v12, v4, Lah/m1;->g:Ljava/lang/Boolean;

    invoke-static {v12, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v27, :cond_80

    const v13, 0x7f130139

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v9, v2, v13, v7}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    :cond_80
    if-eqz v10, :cond_8c

    const v10, 0x7f13013a

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9, v2, v10, v7}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    :cond_8c
    if-eqz v12, :cond_98

    const v10, 0x7f130138

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9, v2, v10, v7}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    :cond_98
    iget-object v4, v4, Lah/m1;->j:Ljava/lang/Boolean;

    invoke-static {v4, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_aa

    const v4, 0x7f13001f

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v9, v2, v4, v7}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    :cond_aa
    sget-object v4, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->h()Z

    move-result v4

    const/4 v10, 0x2

    if-eqz v4, :cond_d2

    if-ltz v0, :cond_d2

    sget-object v4, Lkg/g3;->s0:Lkg/g3;

    invoke-virtual {v4, v7}, Lkg/g3;->l(Z)Z

    move-result v4

    if-nez v4, :cond_d2

    invoke-static {v1}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v4

    if-eqz v4, :cond_d2

    iget-object v4, v4, Log/m;->a:Log/a0$a;

    if-eqz v4, :cond_c8

    goto :goto_c9

    :cond_c8
    move-object v4, v2

    :goto_c9
    if-eqz v4, :cond_d2

    iget-object v4, v4, Log/a0$a;->d:Ljava/lang/String;

    if-eqz v4, :cond_d2

    invoke-static {v9, v4, v2, v10}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    :cond_d2
    sget-object v4, Lkg/g3;->P0:Lkg/g3;

    invoke-virtual {v4, v7}, Lkg/g3;->t(Z)J

    move-result-wide v11

    long-to-int v4, v11

    if-ltz v4, :cond_152

    if-eqz v27, :cond_119

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v11, 0x7f130409

    invoke-virtual {v4, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v15, Lgg/a;

    const/16 v11, 0x63

    invoke-direct {v15, v11}, Lgg/a;-><init>(I)V

    new-instance v11, Lah/b5;

    const/16 v12, 0x8

    invoke-direct {v11, v12, v6, v1}, Lah/b5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v26, 0xffde

    move-object/from16 v25, v11

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object v10, v4

    const/4 v4, 0x2

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_153

    :cond_119
    const/4 v4, 0x2

    sget-object v10, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    const v11, 0x7f13040a

    invoke-virtual {v10, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    new-instance v15, Lgg/a;

    const/16 v11, 0x64

    invoke-direct {v15, v11}, Lgg/a;-><init>(I)V

    new-instance v11, Loh/l0;

    invoke-direct {v11, v6, v1}, Loh/l0;-><init>(Landroid/app/Activity;Lng/e;)V

    const v26, 0xffde

    move-object/from16 v25, v11

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_153

    :cond_152
    const/4 v4, 0x2

    :goto_153
    if-ltz v0, :cond_167

    iget-boolean v10, v1, Lng/e;->k:Z

    if-eqz v10, :cond_167

    sget-boolean v10, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v10, :cond_167

    instance-of v10, v6, Lstudio/scillarium/ottnavigator/MainActivity;

    if-nez v10, :cond_165

    instance-of v10, v6, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v10, :cond_167

    :cond_165
    move v10, v0

    goto :goto_16d

    :cond_167
    move/from16 v28, v0

    move-object v0, v5

    move-object v5, v2

    const/4 v2, 0x2

    goto :goto_1bd

    :goto_16d
    sget-object v0, Lah/e2;->e:Lah/i0;

    const/4 v11, 0x6

    const/4 v12, 0x2

    const-wide/16 v3, 0x0

    move-object v13, v5

    const/4 v5, 0x6

    move-object v14, v2

    const/4 v2, 0x0

    move/from16 v28, v10

    const/4 v10, 0x2

    invoke-static/range {v0 .. v5}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v0

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13041b

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    invoke-virtual {v0}, Lng/h;->r()Ljava/lang/String;

    move-result-object v11

    new-instance v15, Lgg/a;

    const/16 v4, 0x4f

    invoke-direct {v15, v4}, Lgg/a;-><init>(I)V

    new-instance v4, Ljh/z;

    invoke-direct {v4, v6, v1, v0, v10}, Ljh/z;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v26, 0xffdc

    const/4 v12, 0x0

    move-object v0, v13

    const/4 v13, 0x0

    move-object v5, v14

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object v10, v2

    move-object/from16 v25, v4

    const/4 v2, 0x2

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :goto_1bd
    if-ltz v28, :cond_200

    if-eqz v8, :cond_200

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v10, 0x7f13042a

    invoke-virtual {v4, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const v4, 0x7f13047b

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    invoke-virtual {v11, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/16 v4, 0x4bb

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    new-instance v4, Lkg/o0;

    invoke-direct {v4, v6, v8, v1, v2}, Lkg/o0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v26, 0xffac

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v25, v4

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_200
    const/4 v4, 0x4

    if-ltz v28, :cond_24b

    sget-object v10, Lkg/g3;->k0:Lkg/g3;

    invoke-virtual {v10}, Lkg/g3;->p()I

    move-result v10

    if-eq v10, v4, :cond_24b

    sget-object v10, Lah/e2;->d:Lah/p2;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lah/p2;->e(Lng/e;)I

    move-result v10

    if-ne v10, v4, :cond_24b

    sget-object v10, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    const v11, 0x7f13013b

    invoke-virtual {v10, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const/16 v11, 0x3ca

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    new-instance v11, Lah/w4;

    invoke-direct {v11, v7, v6, v1}, Lah/w4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v26, 0xffbe

    move-object/from16 v25, v11

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_24b
    if-ltz v28, :cond_2a2

    sget-object v10, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    const v11, 0x7f130134

    invoke-virtual {v10, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const v11, 0x7f130145

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v12

    invoke-virtual {v12, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/16 v12, 0x6ce

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    new-instance v24, Loh/i0;

    move-object/from16 v3, p2

    move-object v2, v1

    move-object v14, v5

    move-object v1, v6

    move-object v4, v8

    const/4 v8, 0x6

    const/4 v12, 0x4

    const/16 v26, 0x2

    move-object/from16 v5, p4

    move-object v6, v0

    move-object/from16 v0, v24

    invoke-direct/range {v0 .. v5}, Loh/i0;-><init>(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    move-object v1, v2

    const v25, 0xffbc

    move-object v8, v9

    move-object v9, v10

    move-object v10, v11

    const/4 v3, 0x6

    const/4 v11, 0x0

    const/4 v2, 0x4

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v5, v14

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object v0, v5

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_2a8

    :cond_2a2
    move-object v6, v0

    move-object v0, v5

    move-object v8, v9

    const/4 v2, 0x4

    const/16 v26, 0x2

    :goto_2a8
    if-ltz v28, :cond_2b5

    sget-boolean v4, Lvh/c0;->a:Z

    if-nez v4, :cond_2b5

    sget-boolean v4, Lvh/c0;->b:Z

    if-eqz v4, :cond_2b8

    if-nez v27, :cond_2b5

    goto :goto_2b8

    :cond_2b5
    move-object v5, v0

    const/4 v6, 0x4

    goto :goto_30a

    :cond_2b8
    :goto_2b8
    invoke-static {v6, v1, v0, v3}, Lah/v1;->j(Lah/v1;Lng/e;Lng/c;I)I

    move-result v3

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f13013c

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    if-lez v3, :cond_2d1

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    move-object v10, v4

    goto :goto_2d2

    :cond_2d1
    move-object v10, v0

    :goto_2d2
    const/16 v4, 0x39f

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    new-instance v24, Loh/j0;

    move v2, v3

    move-object v3, v1

    move v1, v2

    move-object/from16 v2, p0

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object v14, v0

    move-object/from16 v0, v24

    const/4 v12, 0x4

    invoke-direct/range {v0 .. v6}, Loh/j0;-><init>(ILandroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    move-object v1, v3

    const v25, 0xffac

    const/4 v11, 0x0

    const/4 v2, 0x4

    const/4 v12, 0x0

    const/4 v13, 0x1

    move-object v5, v14

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/4 v6, 0x4

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :goto_30a
    if-ltz v28, :cond_355

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f130146

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    iget-object v0, v1, Lng/e;->f:Lng/c;

    if-eqz v0, :cond_321

    iget-object v2, v0, Lng/c;->b:Ljava/lang/String;

    move-object v10, v2

    goto :goto_322

    :cond_321
    move-object v10, v5

    :goto_322
    const/16 v0, 0x251

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    new-instance v0, Loh/k0;

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v2, v1

    move-object v14, v5

    move-object/from16 v1, p0

    move-object/from16 v5, p4

    invoke-direct/range {v0 .. v5}, Loh/k0;-><init>(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    const v25, 0xffac

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x1

    move-object v5, v14

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v0

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_35a

    :cond_355
    move-object/from16 v3, p2

    move-object v2, v1

    move-object/from16 v1, p0

    :goto_35a
    if-lez v28, :cond_391

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v4, 0x7f130136

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    const/16 v0, 0x454

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    new-instance v0, Loh/r;

    invoke-direct {v0, v1, v2, v3}, Loh/r;-><init>(Landroid/app/Activity;Lng/e;Lpc/a;)V

    const v25, 0xffbe

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v0

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_391
    if-ltz v28, :cond_3e7

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v4, 0x7f13047c

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2}, Lng/e;->q()Lah/m1;

    move-result-object v0

    invoke-virtual {v0}, Lah/m1;->b()Ljava/util/List;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Ljava/lang/Iterable;

    const/4 v14, 0x0

    const/16 v15, 0x3e

    const-string v11, ", "

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_3be

    move-object v10, v0

    goto :goto_3bf

    :cond_3be
    move-object v10, v5

    :goto_3bf
    const/16 v0, 0x4f8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    new-instance v0, Ljh/z;

    const/4 v4, 0x3

    invoke-direct {v0, v1, v2, v3, v4}, Ljh/z;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v25, 0xffac

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v0

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_3e7
    if-ltz v28, :cond_424

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v4, 0x7f130490

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    const/16 v0, 0x4f0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    new-instance v0, Loh/w0;

    move-object/from16 v4, p3

    move-object v14, v5

    move-object/from16 v5, p4

    invoke-direct/range {v0 .. v5}, Loh/w0;-><init>(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    const v25, 0xffbe

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v5, v14

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v0

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_424
    if-ltz v28, :cond_47d

    sget-object v0, Lah/r0;->a:Lah/r0$b;

    invoke-static/range {p1 .. p1}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_47d

    invoke-static {v0, v5}, Lvh/c0;->f(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130476

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    const/16 v0, 0x18e

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    new-instance v0, Loh/a1;

    move-object/from16 v3, p0

    move-object/from16 v1, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    const/4 v12, 0x4

    invoke-direct/range {v0 .. v6}, Loh/a1;-><init>(Lng/e;Ljava/util/List;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V

    move-object v2, v1

    move-object v1, v3

    move-object v5, v6

    const v25, 0xffae

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v6, 0x4

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v0

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_483

    :cond_47d
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v5, p4

    :goto_483
    if-ltz v28, :cond_4d9

    sget-object v0, Lah/x3;->a:Lcc/n;

    invoke-static/range {v26 .. v26}, Lah/x3;->c(I)Z

    move-result v0

    if-eqz v0, :cond_495

    sget-object v0, Lkg/g3;->Y:Lkg/g3;

    invoke-virtual {v0, v7}, Lkg/g3;->l(Z)Z

    move-result v0

    if-nez v0, :cond_4d9

    :cond_495
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v3, 0x7f130051

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    iget-object v0, v2, Lng/e;->a:Ljava/lang/String;

    sget-object v3, Lkg/f3;->o:Lcg/z;

    invoke-virtual {v3}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    new-instance v11, Lah/c0;

    invoke-direct {v11, v2, v6}, Lah/c0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v19

    new-instance v0, Lah/d0;

    const/16 v3, 0x9

    invoke-direct {v0, v2, v3}, Lah/d0;-><init>(Ljava/lang/Object;I)V

    const v25, 0xfbea

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v0

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_4d9
    sget-object v0, Lkg/f3;->i:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lkg/f3;->j:Lcg/z;

    invoke-virtual {v3}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lkg/f3;->k:Lcg/z;

    invoke-virtual {v4}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v0, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f1304cc

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    iget-object v3, v2, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v19

    new-instance v0, Loh/t0;

    invoke-direct {v0, v1, v2, v7}, Loh/t0;-><init>(Landroid/app/Activity;Lng/e;I)V

    const v25, 0xfbee

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v0

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    if-eqz v5, :cond_530

    invoke-interface {v5, v8}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_530
    invoke-virtual {v8, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    :cond_533
    :goto_533
    return-void
.end method

.method public static synthetic b(Lng/e;Landroid/app/Activity;Lah/v;Lmg/s;Loh/n2;I)V
    .registers 8

    and-int/lit8 v0, p5, 0x4

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p2, v1

    :cond_6
    and-int/lit8 v0, p5, 0x8

    if-eqz v0, :cond_b

    move-object p3, v1

    :cond_b
    and-int/lit8 p5, p5, 0x10

    if-eqz p5, :cond_10

    move-object p4, v1

    :cond_10
    invoke-static {p1, p0, p2, p3, p4}, Loh/c1;->a(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    return-void
.end method

.method public static c(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 31

    move-object/from16 v3, p1

    if-eqz v3, :cond_153

    sget-object v0, Lah/p0;->a:Ljava/lang/Boolean;

    const/4 v7, 0x1

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_1a

    :cond_e
    sget-object v0, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v0, v7}, Lkg/g3;->l(Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_1a
    if-eqz v0, :cond_1e

    goto/16 :goto_153

    :cond_1e
    new-instance v8, Lsh/h;

    iget-object v6, v3, Lng/e;->c:Ljava/lang/String;

    new-instance v0, Loh/k0;

    move-object/from16 v2, p0

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object v1, v3

    move-object/from16 v3, p2

    invoke-direct/range {v0 .. v5}, Loh/k0;-><init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V

    move-object v3, v1

    const/4 v1, 0x4

    invoke-direct {v8, v6, v0, v1}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-virtual {v3}, Lng/e;->q()Lah/m1;

    move-result-object v0

    sget-boolean v1, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v1, :cond_73

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v4, 0x7f130304

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    const/16 v1, 0x776

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    new-instance v1, Loh/t0;

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Loh/t0;-><init>(Landroid/app/Activity;Lng/e;I)V

    const v25, 0xffbe

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v1

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_73
    sget-object v1, Lkg/f3;->n0:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->a()Z

    move-result v1

    if-eqz v1, :cond_100

    iget-object v1, v0, Lah/m1;->m:Ljava/lang/Integer;

    const/4 v4, 0x0

    if-eqz v1, :cond_b4

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-nez v5, :cond_87

    goto :goto_b4

    :cond_87
    new-instance v5, Luc/f;

    const/16 v6, -0xc

    const/16 v9, 0xc

    invoke-direct {v5, v6, v9, v7}, Luc/d;-><init>(III)V

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v5, v6}, Luc/f;->a(I)Z

    move-result v5

    if-eqz v5, :cond_a4

    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v5

    new-instance v1, Lag/a0;

    invoke-direct {v1, v5, v6}, Lag/a0;-><init>(J)V

    goto :goto_b5

    :cond_a4
    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    const-wide/16 v9, 0x3e8

    long-to-double v9, v9

    mul-double v5, v5, v9

    double-to-long v5, v5

    new-instance v1, Lag/a0;

    invoke-direct {v1, v5, v6}, Lag/a0;-><init>(J)V

    goto :goto_b5

    :cond_b4
    :goto_b4
    move-object v1, v4

    :goto_b5
    if-nez v1, :cond_b9

    :goto_b7
    move-object v10, v4

    goto :goto_c2

    :cond_b9
    sget-object v4, Lvh/n;->a:Lag/x;

    iget-wide v4, v1, Lag/a0;->a:J

    invoke-static {v4, v5}, Lvh/n;->a(J)Ljava/lang/String;

    move-result-object v4

    goto :goto_b7

    :goto_c2
    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const-string v4, " (TZ)"

    const v5, 0x7f130127

    invoke-static {v5, v4}, Lcom/applovin/impl/mediation/ads/d;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/16 v4, 0x953

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    new-instance v24, Loh/u0;

    move-object v4, v2

    move-object v2, v1

    move-object v1, v4

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object v11, v0

    move-object/from16 v0, v24

    invoke-direct/range {v0 .. v6}, Loh/u0;-><init>(Landroid/app/Activity;Lag/a0;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    const v25, 0xffac

    move-object v1, v11

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_101

    :cond_100
    move-object v1, v0

    :goto_101
    sget-boolean v0, Lkg/a;->a:Z

    if-eqz v0, :cond_14e

    sget-object v0, Lkg/g3;->e1:Lkg/g3;

    invoke-virtual {v0, v7}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130133

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    iget-object v10, v1, Lah/m1;->l:Ljava/lang/String;

    const/16 v2, 0x253

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    new-instance v24, Loh/v0;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object v7, v1

    move-object v1, v0

    move-object/from16 v0, v24

    invoke-direct/range {v0 .. v7}, Loh/v0;-><init>(Ljava/lang/String;Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;Lah/m1;)V

    const v25, 0xffbc

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_150

    :cond_14e
    move-object/from16 v2, p0

    :goto_150
    invoke-virtual {v8, v2}, Lsh/h;->g(Landroid/app/Activity;)V

    :cond_153
    :goto_153
    return-void
.end method

.method public static d(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 11

    new-instance v0, Loh/h0;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Loh/h0;-><init>(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object p0, Lkg/g3;->Y:Lkg/g3;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lkg/g3;->l(Z)Z

    move-result p0

    if-eqz p0, :cond_42

    sget-object p0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p0

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result p0

    if-eqz p0, :cond_42

    sget-object p0, Lah/x3;->a:Lcc/n;

    const/4 p0, 0x2

    invoke-static {p0}, Lah/x3;->c(I)Z

    move-result p2

    if-eqz p2, :cond_42

    sget-boolean p2, Lvh/m1;->a:Z

    const p2, 0x7f130185

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-static {v1, p2, p3}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    new-instance p2, Lng/a;

    invoke-direct {p2, v0, p1}, Lng/a;-><init>(Lpc/a;I)V

    invoke-static {v1, p0, p1, p2}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    return-void

    :cond_42
    invoke-virtual {v0}, Loh/h0;->invoke()Ljava/lang/Object;

    return-void
.end method

###### Class oh.c1.a (oh.c1$a)
.class public final Loh/c1$a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic d:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lng/e;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic e:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lsh/h;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lng/e;",
            "Landroid/app/Activity;",
            "Lpc/a<",
            "Lcc/r;",
            ">;",
            "Lpc/l<",
            "-",
            "Lng/e;",
            "Lcc/r;",
            ">;",
            "Lpc/l<",
            "-",
            "Lsh/h;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/c1$a;->a:Lng/e;

    iput-object p2, p0, Loh/c1$a;->b:Landroid/app/Activity;

    iput-object p3, p0, Loh/c1$a;->c:Lpc/a;

    iput-object p4, p0, Loh/c1$a;->d:Lpc/l;

    iput-object p5, p0, Loh/c1$a;->e:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Loh/c1$a;->a:Lng/e;

    invoke-virtual {v0}, Lng/e;->q()Lah/m1;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    iput-object v2, v1, Lah/m1;->l:Ljava/lang/String;

    sget-object v1, Lcc/r;->a:Lcc/r;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lag/g0;->c:Lcc/n;

    iget-object v1, v1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v1}, Lah/v1$a;->a()V

    const-string v1, "if"

    invoke-virtual {v0, v1, v2}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Loh/c1$a;->d:Lpc/l;

    iget-object v2, p0, Loh/c1$a;->e:Lpc/l;

    iget-object v3, p0, Loh/c1$a;->b:Landroid/app/Activity;

    iget-object v4, p0, Loh/c1$a;->c:Lpc/a;

    invoke-static {v3, v0, v4, v1, v2}, Loh/c1;->a(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class oh.c1.b (oh.c1$b)
.class public final Loh/c1$b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Lvh/y$a;

.field public final synthetic c:Landroid/app/Activity;

.field public final synthetic d:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic e:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lng/e;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic f:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lsh/h;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lng/e;Lvh/y$a;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lng/e;",
            "Lvh/y$a;",
            "Landroid/app/Activity;",
            "Lpc/a<",
            "Lcc/r;",
            ">;",
            "Lpc/l<",
            "-",
            "Lng/e;",
            "Lcc/r;",
            ">;",
            "Lpc/l<",
            "-",
            "Lsh/h;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/c1$b;->a:Lng/e;

    iput-object p2, p0, Loh/c1$b;->b:Lvh/y$a;

    iput-object p3, p0, Loh/c1$b;->c:Landroid/app/Activity;

    iput-object p4, p0, Loh/c1$b;->d:Lpc/a;

    iput-object p5, p0, Loh/c1$b;->e:Lpc/l;

    iput-object p6, p0, Loh/c1$b;->f:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Loh/c1$b;->a:Lng/e;

    invoke-virtual {v0}, Lng/e;->q()Lah/m1;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Loh/c1$b;->b:Lvh/y$a;

    iget-object v3, v2, Lvh/y$a;->a:Ljava/lang/String;

    iput-object v3, v1, Lah/m1;->l:Ljava/lang/String;

    sget-object v1, Lcc/r;->a:Lcc/r;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lag/g0;->c:Lcc/n;

    iget-object v1, v1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v1}, Lah/v1$a;->a()V

    iget-object v1, v2, Lvh/y$a;->c:Ljava/lang/String;

    if-nez v1, :cond_30

    iget-object v1, v2, Lvh/y$a;->d:Landroid/net/Uri;

    if-eqz v1, :cond_2f

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_30

    :cond_2f
    const/4 v1, 0x0

    :cond_30
    :goto_30
    const-string v2, "if"

    invoke-virtual {v0, v2, v1}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Loh/c1$b;->e:Lpc/l;

    iget-object v2, p0, Loh/c1$b;->f:Lpc/l;

    iget-object v3, p0, Loh/c1$b;->c:Landroid/app/Activity;

    iget-object v4, p0, Loh/c1$b;->d:Lpc/a;

    invoke-static {v3, v0, v4, v1, v2}, Loh/c1;->a(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class oh.c1.c (oh.c1$c)
.class public final Loh/c1$c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Lvh/y$a;

.field public final synthetic c:Landroid/app/Activity;

.field public final synthetic d:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic e:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lng/e;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic f:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lsh/h;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lng/e;Lvh/y$a;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lng/e;",
            "Lvh/y$a;",
            "Landroid/app/Activity;",
            "Lpc/a<",
            "Lcc/r;",
            ">;",
            "Lpc/l<",
            "-",
            "Lng/e;",
            "Lcc/r;",
            ">;",
            "Lpc/l<",
            "-",
            "Lsh/h;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/c1$c;->a:Lng/e;

    iput-object p2, p0, Loh/c1$c;->b:Lvh/y$a;

    iput-object p3, p0, Loh/c1$c;->c:Landroid/app/Activity;

    iput-object p4, p0, Loh/c1$c;->d:Lpc/a;

    iput-object p5, p0, Loh/c1$c;->e:Lpc/l;

    iput-object p6, p0, Loh/c1$c;->f:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Loh/c1$c;->a:Lng/e;

    invoke-virtual {v0}, Lng/e;->q()Lah/m1;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Loh/c1$c;->b:Lvh/y$a;

    iget-object v3, v2, Lvh/y$a;->a:Ljava/lang/String;

    iput-object v3, v1, Lah/m1;->l:Ljava/lang/String;

    sget-object v1, Lcc/r;->a:Lcc/r;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lag/g0;->c:Lcc/n;

    iget-object v1, v1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v1}, Lah/v1$a;->a()V

    iget-object v1, v2, Lvh/y$a;->c:Ljava/lang/String;

    if-nez v1, :cond_30

    iget-object v1, v2, Lvh/y$a;->d:Landroid/net/Uri;

    if-eqz v1, :cond_2f

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_30

    :cond_2f
    const/4 v1, 0x0

    :cond_30
    :goto_30
    const-string v2, "if"

    invoke-virtual {v0, v2, v1}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Loh/c1$c;->e:Lpc/l;

    iget-object v2, p0, Loh/c1$c;->f:Lpc/l;

    iget-object v3, p0, Loh/c1$c;->c:Landroid/app/Activity;

    iget-object v4, p0, Loh/c1$c;->d:Lpc/a;

    invoke-static {v3, v0, v4, v1, v2}, Loh/c1;->a(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class oh.c1.d (oh.c1$d)
.class public final Loh/c1$d;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic d:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lng/e;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic e:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lsh/h;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lng/e;",
            "Landroid/app/Activity;",
            "Lpc/a<",
            "Lcc/r;",
            ">;",
            "Lpc/l<",
            "-",
            "Lng/e;",
            "Lcc/r;",
            ">;",
            "Lpc/l<",
            "-",
            "Lsh/h;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/c1$d;->a:Lng/e;

    iput-object p2, p0, Loh/c1$d;->b:Landroid/app/Activity;

    iput-object p3, p0, Loh/c1$d;->c:Lpc/a;

    iput-object p4, p0, Loh/c1$d;->d:Lpc/l;

    iput-object p5, p0, Loh/c1$d;->e:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Loh/c1$d;->d:Lpc/l;

    iget-object v1, p0, Loh/c1$d;->e:Lpc/l;

    iget-object v2, p0, Loh/c1$d;->b:Landroid/app/Activity;

    iget-object v3, p0, Loh/c1$d;->a:Lng/e;

    iget-object v4, p0, Loh/c1$d;->c:Lpc/a;

    invoke-static {v2, v3, v4, v0, v1}, Loh/c1;->a(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class oh.c1.e (oh.c1$e)
.class public final Loh/c1$e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lpc/a;

.field public final synthetic d:Lpc/l;

.field public final synthetic e:Lpc/l;


# direct methods
.method public constructor <init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/c1$e;->a:Lng/e;

    iput-object p2, p0, Loh/c1$e;->b:Landroid/app/Activity;

    iput-object p3, p0, Loh/c1$e;->c:Lpc/a;

    iput-object p4, p0, Loh/c1$e;->d:Lpc/l;

    iput-object p5, p0, Loh/c1$e;->e:Lpc/l;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    :try_start_0
    iget-object v0, p0, Loh/c1$e;->a:Lng/e;

    iget-object v1, p0, Loh/c1$e;->b:Landroid/app/Activity;

    iget-object v2, p0, Loh/c1$e;->c:Lpc/a;

    iget-object v3, p0, Loh/c1$e;->d:Lpc/l;

    iget-object v4, p0, Loh/c1$e;->e:Lpc/l;

    invoke-static {v1, v0, v2, v3, v4}, Loh/c1;->a(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    return-void

    :catch_e
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class oh.c1.f (oh.c1$f)
.class public final Loh/c1$f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lah/m1;

.field public final synthetic b:Lng/e;

.field public final synthetic c:Ljava/util/List;

.field public final synthetic d:Landroid/app/Activity;

.field public final synthetic e:Lpc/a;

.field public final synthetic f:Lpc/l;

.field public final synthetic g:Lpc/l;


# direct methods
.method public constructor <init>(Lah/m1;Lng/e;Ljava/util/List;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/c1$f;->a:Lah/m1;

    iput-object p2, p0, Loh/c1$f;->b:Lng/e;

    iput-object p3, p0, Loh/c1$f;->c:Ljava/util/List;

    iput-object p4, p0, Loh/c1$f;->d:Landroid/app/Activity;

    iput-object p5, p0, Loh/c1$f;->e:Lpc/a;

    iput-object p6, p0, Loh/c1$f;->f:Lpc/l;

    iput-object p7, p0, Loh/c1$f;->g:Lpc/l;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 26

    move-object/from16 v1, p0

    const/4 v2, 0x0

    :try_start_3
    new-instance v3, Lsh/h;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v4, 0x7f130133

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Loh/c1$d;

    iget-object v5, v1, Loh/c1$f;->b:Lng/e;

    iget-object v6, v1, Loh/c1$f;->d:Landroid/app/Activity;

    iget-object v7, v1, Loh/c1$f;->e:Lpc/a;

    iget-object v8, v1, Loh/c1$f;->f:Lpc/l;

    iget-object v9, v1, Loh/c1$f;->g:Lpc/l;

    invoke-direct/range {v4 .. v9}, Loh/c1$d;-><init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V

    const/4 v5, 0x4

    invoke-direct {v3, v0, v4, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v0, v1, Loh/c1$f;->a:Lah/m1;

    iget-object v0, v0, Lah/m1;->l:Ljava/lang/String;
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_29} :catch_1ae

    if-eqz v0, :cond_6b

    :try_start_2b
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v4, 0x7f13045d

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v0, 0x1bf

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v19, Loh/c1$a;

    iget-object v12, v1, Loh/c1$f;->b:Lng/e;

    iget-object v13, v1, Loh/c1$f;->d:Landroid/app/Activity;

    iget-object v14, v1, Loh/c1$f;->e:Lpc/a;

    iget-object v15, v1, Loh/c1$f;->f:Lpc/l;

    iget-object v0, v1, Loh/c1$f;->g:Lpc/l;

    move-object/from16 v16, v0

    move-object/from16 v11, v19

    invoke-direct/range {v11 .. v16}, Loh/c1$a;-><init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V

    move-object/from16 v19, v11

    const v20, 0xffbe

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_67} :catch_68

    goto :goto_6b

    :catch_68
    move-exception v0

    goto/16 :goto_201

    :cond_6b
    :goto_6b
    :try_start_6b
    iget-object v0, v1, Loh/c1$f;->b:Lng/e;

    iget-object v0, v0, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_76

    goto :goto_7e

    :cond_76
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_7e
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_6b .. :try_end_82} :catch_1ae

    iget-object v5, v1, Loh/c1$f;->c:Ljava/util/List;

    const/4 v6, 0x3

    const/4 v7, 0x1

    if-lt v4, v6, :cond_1b1

    :try_start_88
    invoke-static {v6, v6}, Lb5/i;->a(II)V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    div-int/lit8 v6, v4, 0x3

    rem-int/lit8 v8, v4, 0x3

    const/4 v9, 0x0

    if-nez v8, :cond_98

    const/4 v8, 0x0

    goto :goto_99

    :cond_98
    const/4 v8, 0x1

    :goto_99
    add-int/2addr v6, v8

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8, v6}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v6, 0x0

    :goto_a0
    if-ltz v6, :cond_bb

    if-ge v6, v4, :cond_bb

    add-int/lit8 v10, v6, 0x3

    if-ltz v10, :cond_ad

    if-le v10, v4, :cond_ab

    goto :goto_ad

    :cond_ab
    move v11, v10

    goto :goto_ae

    :cond_ad
    :goto_ad
    move v11, v4

    :goto_ae
    invoke-virtual {v0, v6, v11}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v6, v10

    goto :goto_a0

    :cond_bb
    move-object v4, v5

    check-cast v4, Ljava/lang/Iterable;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_c7
    :goto_c7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10
    :try_end_cb
    .catch Ljava/lang/Exception; {:try_start_88 .. :try_end_cb} :catch_1ae

    if-eqz v10, :cond_10f

    :try_start_cd
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lvh/y$a;

    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_db

    const/4 v12, 0x0

    goto :goto_fc

    :cond_db
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    :cond_e1
    :goto_e1
    if-ge v13, v11, :cond_fc

    invoke-virtual {v8, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v13, v13, 0x1

    check-cast v14, Ljava/lang/String;

    iget-object v15, v10, Lvh/y$a;->a:Ljava/lang/String;

    invoke-static {v15, v14, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v14

    if-eqz v14, :cond_e1

    add-int/lit8 v12, v12, 0x1

    if-ltz v12, :cond_f8

    goto :goto_e1

    :cond_f8
    invoke-static {}, Ldc/l;->M()V

    throw v2

    :cond_fc
    :goto_fc
    if-lt v12, v7, :cond_108

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v12, Lcc/j;

    invoke-direct {v12, v10, v11}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_109

    :cond_108
    move-object v12, v2

    :goto_109
    if-eqz v12, :cond_c7

    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_10e
    .catch Ljava/lang/Exception; {:try_start_cd .. :try_end_10e} :catch_68

    goto :goto_c7

    :cond_10f
    :try_start_10f
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_116

    goto :goto_117

    :cond_116
    move-object v6, v2

    :goto_117
    if-eqz v6, :cond_1b1

    new-instance v4, Loh/c1$h;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    invoke-static {v6, v4}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    const/16 v6, 0x14

    invoke-static {v4, v6}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_130
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1b1

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcc/j;

    iget-object v6, v4, Lcc/j;->a:Ljava/lang/Object;

    move-object v11, v6

    check-cast v11, Lvh/y$a;

    iget-object v4, v4, Lcc/j;->b:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    iget-object v6, v11, Lvh/y$a;->a:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v9, v11, Lvh/y$a;->b:Ljava/lang/String;

    invoke-static {v0, v9, v7}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v16

    new-instance v19, Loh/c1$b;

    iget-object v10, v1, Loh/c1$f;->b:Lng/e;

    iget-object v12, v1, Loh/c1$f;->d:Landroid/app/Activity;

    iget-object v13, v1, Loh/c1$f;->e:Lpc/a;

    iget-object v14, v1, Loh/c1$f;->f:Lpc/l;

    iget-object v15, v1, Loh/c1$f;->g:Lpc/l;

    move-object/from16 v9, v19

    invoke-direct/range {v9 .. v15}, Loh/c1$b;-><init>(Lng/e;Lvh/y$a;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V

    move-object/from16 v19, v9

    const v20, 0xf7fc

    move-object v9, v5

    move-object v5, v4

    move-object v4, v6

    const/4 v6, 0x0

    const/4 v10, 0x1

    const/4 v7, 0x0

    move-object v11, v8

    const/4 v8, 0x0

    move-object v12, v9

    const/4 v9, 0x0

    const/4 v13, 0x1

    const/4 v10, 0x0

    move-object v14, v11

    const/4 v11, 0x0

    move-object v15, v12

    const/4 v12, 0x0

    const/16 v17, 0x1

    const/4 v13, 0x0

    move-object/from16 v18, v14

    const/4 v14, 0x0

    move-object/from16 v22, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v23, 0x1

    const/16 v17, 0x0

    move-object/from16 v24, v18

    const/16 v18, 0x0

    const/4 v2, 0x1

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v5, v22

    move-object/from16 v8, v24

    const/4 v2, 0x0

    const/4 v7, 0x1

    goto :goto_130

    :catch_1ae
    move-exception v0

    const/4 v2, 0x0

    goto :goto_201

    :cond_1b1
    move-object/from16 v22, v5

    const/4 v2, 0x1

    move-object/from16 v5, v22

    check-cast v5, Ljava/lang/Iterable;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_1bc
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1fb

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Lvh/y$a;

    iget-object v4, v7, Lvh/y$a;->a:Ljava/lang/String;

    iget-object v5, v7, Lvh/y$a;->b:Ljava/lang/String;

    invoke-static {v0, v5, v2}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v15

    new-instance v19, Loh/c1$c;

    iget-object v6, v1, Loh/c1$f;->b:Lng/e;

    iget-object v8, v1, Loh/c1$f;->d:Landroid/app/Activity;

    iget-object v9, v1, Loh/c1$f;->e:Lpc/a;

    iget-object v10, v1, Loh/c1$f;->f:Lpc/l;

    iget-object v11, v1, Loh/c1$f;->g:Lpc/l;

    move-object/from16 v5, v19

    invoke-direct/range {v5 .. v11}, Loh/c1$c;-><init>(Lng/e;Lvh/y$a;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V

    move-object/from16 v19, v5

    const v20, 0xf7fe

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_1bc

    :cond_1fb
    iget-object v0, v1, Loh/c1$f;->d:Landroid/app/Activity;

    invoke-virtual {v3, v0}, Lsh/h;->g(Landroid/app/Activity;)V
    :try_end_200
    .catch Ljava/lang/Exception; {:try_start_10f .. :try_end_200} :catch_1ae

    return-void

    :goto_201
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class oh.c1.g (oh.c1$g)
.class public final Loh/c1$g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Lvh/y$a;

    iget-object p1, p1, Lvh/y$a;->a:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    check-cast p2, Lvh/y$a;

    iget-object p2, p2, Lvh/y$a;->a:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class oh.c1.h (oh.c1$h)
.class public final Loh/c1$h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p2, Lcc/j;

    iget-object p2, p2, Lcc/j;->b:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Integer;

    check-cast p1, Lcc/j;

    iget-object p1, p1, Lcc/j;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-static {p2, p1}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class oh.a1 (oh.a1)
.class public final synthetic Loh/a1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Ljava/util/List;

.field public final synthetic c:Landroid/app/Activity;

.field public final synthetic d:Lpc/a;

.field public final synthetic e:Lpc/l;

.field public final synthetic f:Lpc/l;


# direct methods
.method public synthetic constructor <init>(Lng/e;Ljava/util/List;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/a1;->a:Lng/e;

    iput-object p2, p0, Loh/a1;->b:Ljava/util/List;

    iput-object p3, p0, Loh/a1;->c:Landroid/app/Activity;

    iput-object p4, p0, Loh/a1;->d:Lpc/a;

    iput-object p5, p0, Loh/a1;->e:Lpc/l;

    iput-object p6, p0, Loh/a1;->f:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 24

    move-object/from16 v0, p0

    new-instance v1, Lsh/h;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130476

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Loh/j;

    iget-object v4, v0, Loh/a1;->a:Lng/e;

    iget-object v5, v0, Loh/a1;->c:Landroid/app/Activity;

    iget-object v6, v0, Loh/a1;->d:Lpc/a;

    iget-object v7, v0, Loh/a1;->e:Lpc/l;

    iget-object v8, v0, Loh/a1;->f:Lpc/l;

    invoke-direct/range {v3 .. v8}, Loh/j;-><init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V

    const/4 v7, 0x4

    invoke-direct {v1, v2, v3, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-virtual {v4}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v7, 0x2

    invoke-static {v1, v2, v3, v7}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    iget-object v2, v0, Loh/a1;->b:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_35
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_86

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lng/e;

    invoke-virtual {v2}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v4}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v7

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    new-instance v14, Loh/l0;

    invoke-direct {v14, v2, v5}, Loh/l0;-><init>(Lng/e;Landroid/app/Activity;)V

    new-instance v7, Lcg/d;

    const/4 v8, 0x6

    invoke-direct {v7, v4, v2, v6, v8}, Lcg/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v18, 0xebfe

    move-object v2, v3

    const/4 v3, 0x0

    move-object v8, v4

    const/4 v4, 0x0

    move-object v9, v5

    const/4 v5, 0x0

    move-object v10, v6

    const/4 v6, 0x0

    move-object/from16 v17, v7

    const/4 v7, 0x0

    move-object v11, v8

    const/4 v8, 0x0

    move-object v13, v9

    const/4 v9, 0x0

    move-object v15, v10

    const/4 v10, 0x0

    move-object/from16 v16, v11

    const/4 v11, 0x0

    move-object/from16 v20, v13

    const/4 v13, 0x0

    move-object/from16 v21, v15

    const/4 v15, 0x0

    move-object/from16 v22, v16

    const/16 v16, 0x0

    move-object/from16 v0, v20

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v5, v0

    move-object/from16 v6, v21

    move-object/from16 v4, v22

    move-object/from16 v0, p0

    goto :goto_35

    :cond_86
    move-object v0, v5

    invoke-virtual {v1, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class oh.i0 (oh.i0)
.class public final synthetic Loh/i0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Lng/e;

.field public final synthetic c:Lpc/a;

.field public final synthetic d:Lpc/l;

.field public final synthetic e:Lpc/l;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/i0;->a:Landroid/app/Activity;

    iput-object p2, p0, Loh/i0;->b:Lng/e;

    iput-object p3, p0, Loh/i0;->c:Lpc/a;

    iput-object p4, p0, Loh/i0;->d:Lpc/l;

    iput-object p5, p0, Loh/i0;->e:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    new-instance v0, Loh/r0;

    const/4 v1, 0x0

    iget-object v2, p0, Loh/i0;->a:Landroid/app/Activity;

    iget-object v3, p0, Loh/i0;->b:Lng/e;

    iget-object v4, p0, Loh/i0;->c:Lpc/a;

    iget-object v5, p0, Loh/i0;->d:Lpc/l;

    iget-object v6, p0, Loh/i0;->e:Lpc/l;

    invoke-direct/range {v0 .. v6}, Loh/r0;-><init>(ILandroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object v1, Lkg/g3;->Y:Lkg/g3;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_48

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    if-eqz v1, :cond_48

    sget-object v1, Lah/x3;->a:Lcc/n;

    const/4 v1, 0x2

    invoke-static {v1}, Lah/x3;->c(I)Z

    move-result v4

    if-eqz v4, :cond_48

    sget-boolean v4, Lvh/m1;->a:Z

    const v4, 0x7f130185

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v2, v4, v5}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    new-instance v4, Lng/a;

    invoke-direct {v4, v0, v3}, Lng/a;-><init>(Lpc/a;I)V

    invoke-static {v2, v1, v3, v4}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    goto :goto_4b

    :cond_48
    invoke-virtual {v0}, Loh/r0;->invoke()Ljava/lang/Object;

    :goto_4b
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class oh.j0 (oh.j0)
.class public final synthetic Loh/j0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:I

.field public final synthetic c:Lng/e;

.field public final synthetic d:Lpc/a;

.field public final synthetic e:Lpc/l;

.field public final synthetic f:Lpc/l;


# direct methods
.method public synthetic constructor <init>(ILandroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Loh/j0;->a:Landroid/app/Activity;

    iput p1, p0, Loh/j0;->b:I

    iput-object p3, p0, Loh/j0;->c:Lng/e;

    iput-object p4, p0, Loh/j0;->d:Lpc/a;

    iput-object p5, p0, Loh/j0;->e:Lpc/l;

    iput-object p6, p0, Loh/j0;->f:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    new-instance v0, Loh/q0;

    iget v1, p0, Loh/j0;->b:I

    iget-object v2, p0, Loh/j0;->a:Landroid/app/Activity;

    iget-object v3, p0, Loh/j0;->c:Lng/e;

    iget-object v4, p0, Loh/j0;->d:Lpc/a;

    iget-object v5, p0, Loh/j0;->e:Lpc/l;

    iget-object v6, p0, Loh/j0;->f:Lpc/l;

    invoke-direct/range {v0 .. v6}, Loh/q0;-><init>(ILandroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object v1, Lkg/g3;->Y:Lkg/g3;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_49

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    if-eqz v1, :cond_49

    sget-object v1, Lah/x3;->a:Lcc/n;

    const/4 v1, 0x2

    invoke-static {v1}, Lah/x3;->c(I)Z

    move-result v4

    if-eqz v4, :cond_49

    sget-boolean v4, Lvh/m1;->a:Z

    const v4, 0x7f130185

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v2, v4, v5}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    new-instance v4, Lng/a;

    invoke-direct {v4, v0, v3}, Lng/a;-><init>(Lpc/a;I)V

    invoke-static {v2, v1, v3, v4}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    goto :goto_4c

    :cond_49
    invoke-virtual {v0}, Loh/q0;->invoke()Ljava/lang/Object;

    :goto_4c
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class oh.q0 (oh.q0)
.class public final synthetic Loh/q0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lng/e;

.field public final synthetic d:Lpc/a;

.field public final synthetic e:Lpc/l;

.field public final synthetic f:Lpc/l;


# direct methods
.method public synthetic constructor <init>(ILandroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Loh/q0;->a:I

    iput-object p2, p0, Loh/q0;->b:Landroid/app/Activity;

    iput-object p3, p0, Loh/q0;->c:Lng/e;

    iput-object p4, p0, Loh/q0;->d:Lpc/a;

    iput-object p5, p0, Loh/q0;->e:Lpc/l;

    iput-object p6, p0, Loh/q0;->f:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 12

    new-instance v0, Lsh/a3;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const-string v1, " (0, 1-9999)"

    const v2, 0x7f13013c

    invoke-static {v2, v1}, Lcom/applovin/impl/mediation/ads/d;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xc

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-direct {v0, v1, v3, v4, v2}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Loh/q0;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_30

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lsh/a3;->h:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lsh/a3;->i:Ljava/lang/String;

    :cond_30
    const-string v1, "123"

    iput-object v1, v0, Lsh/a3;->j:Ljava/lang/String;

    new-instance v5, Loh/s0;

    iget-object v6, p0, Loh/q0;->c:Lng/e;

    iget-object v7, p0, Loh/q0;->b:Landroid/app/Activity;

    iget-object v8, p0, Loh/q0;->d:Lpc/a;

    iget-object v9, p0, Loh/q0;->e:Lpc/l;

    iget-object v10, p0, Loh/q0;->f:Lpc/l;

    invoke-direct/range {v5 .. v10}, Loh/s0;-><init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V

    invoke-virtual {v0, v7, v4, v5}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class oh.s0 (oh.s0)
.class public final synthetic Loh/s0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lpc/a;

.field public final synthetic d:Lpc/l;

.field public final synthetic e:Lpc/l;


# direct methods
.method public synthetic constructor <init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/s0;->a:Lng/e;

    iput-object p2, p0, Loh/s0;->b:Landroid/app/Activity;

    iput-object p3, p0, Loh/s0;->c:Lpc/a;

    iput-object p4, p0, Loh/s0;->d:Lpc/l;

    iput-object p5, p0, Loh/s0;->e:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 31

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    const/16 v2, 0xa

    invoke-static {v2, v1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_15

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move v4, v1

    goto :goto_16

    :cond_15
    const/4 v4, 0x0

    :goto_16
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    iget-object v6, v0, Loh/s0;->a:Lng/e;

    iget-object v3, v6, Lng/e;->f:Lng/c;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4, v2, v3}, Lah/v1;->e(IZLng/c;)Lng/e;

    move-result-object v2

    iget-object v7, v0, Loh/s0;->b:Landroid/app/Activity;

    iget-object v8, v0, Loh/s0;->c:Lpc/a;

    iget-object v9, v0, Loh/s0;->d:Lpc/l;

    iget-object v10, v0, Loh/s0;->e:Lpc/l;

    if-eqz v2, :cond_db

    invoke-virtual {v2, v6}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_db

    new-instance v1, Lsh/h;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v5, 0x7f1303ab

    invoke-virtual {v3, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Loh/r0;

    move-object v11, v10

    move-object v10, v9

    move-object v9, v8

    move-object v8, v6

    const/4 v6, 0x1

    invoke-direct/range {v5 .. v11}, Loh/r0;-><init>(ILandroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    move-object v6, v8

    const/4 v8, 0x4

    invoke-direct {v1, v3, v5, v8}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v3, 0x7f13013c

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " = "

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    new-instance v3, Loh/y0;

    move-object v5, v7

    move-object v7, v9

    move-object v8, v10

    move-object v9, v11

    invoke-direct/range {v3 .. v9}, Loh/y0;-><init>(ILandroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    move-object v10, v7

    move-object v7, v5

    move-object v5, v9

    move-object v9, v10

    move-object v10, v8

    const v28, 0xfffc

    move-object v8, v13

    move-object v13, v14

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object v11, v1

    move-object/from16 v27, v3

    invoke-static/range {v11 .. v28}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const/high16 v1, 0x1040000

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v2}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    new-instance v27, Loh/h0;

    move-object v8, v9

    move-object v9, v10

    move-object v10, v5

    move-object/from16 v5, v27

    invoke-direct/range {v5 .. v10}, Loh/h0;-><init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V

    invoke-static/range {v11 .. v28}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v11, v7}, Lsh/h;->g(Landroid/app/Activity;)V

    goto :goto_e4

    :cond_db
    move-object v11, v10

    move-object v10, v9

    move-object v9, v8

    invoke-virtual {v1, v4, v6}, Lah/v1;->n(ILng/e;)V

    invoke-static {v7, v6, v9, v10, v11}, Loh/c1;->a(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    :goto_e4
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1
.end method

###### Class oh.y0 (oh.y0)
.class public final synthetic Loh/y0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:I

.field public final synthetic c:Landroid/app/Activity;

.field public final synthetic d:Lpc/a;

.field public final synthetic e:Lpc/l;

.field public final synthetic f:Lpc/l;


# direct methods
.method public synthetic constructor <init>(ILandroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Loh/y0;->a:Lng/e;

    iput p1, p0, Loh/y0;->b:I

    iput-object p2, p0, Loh/y0;->c:Landroid/app/Activity;

    iput-object p4, p0, Loh/y0;->d:Lpc/a;

    iput-object p5, p0, Loh/y0;->e:Lpc/l;

    iput-object p6, p0, Loh/y0;->f:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    iget v1, p0, Loh/y0;->b:I

    iget-object v2, p0, Loh/y0;->a:Lng/e;

    invoke-virtual {v0, v1, v2}, Lah/v1;->n(ILng/e;)V

    iget-object v0, p0, Loh/y0;->c:Landroid/app/Activity;

    iget-object v1, p0, Loh/y0;->d:Lpc/a;

    iget-object v3, p0, Loh/y0;->e:Lpc/l;

    iget-object v4, p0, Loh/y0;->f:Lpc/l;

    invoke-static {v0, v2, v1, v3, v4}, Loh/c1;->a(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class oh.m0 (oh.m0)
.class public final synthetic Loh/m0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lpc/a;

.field public final synthetic d:Lpc/l;

.field public final synthetic e:Lpc/l;


# direct methods
.method public synthetic constructor <init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/m0;->a:Lng/e;

    iput-object p2, p0, Loh/m0;->b:Landroid/app/Activity;

    iput-object p3, p0, Loh/m0;->c:Lpc/a;

    iput-object p4, p0, Loh/m0;->d:Lpc/l;

    iput-object p5, p0, Loh/m0;->e:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Loh/m0;->d:Lpc/l;

    iget-object v1, p0, Loh/m0;->e:Lpc/l;

    iget-object v2, p0, Loh/m0;->b:Landroid/app/Activity;

    iget-object v3, p0, Loh/m0;->a:Lng/e;

    iget-object v4, p0, Loh/m0;->c:Lpc/a;

    invoke-static {v2, v3, v4, v0, v1}, Loh/c1;->a(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class oh.u0 (oh.u0)
.class public final synthetic Loh/u0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Lag/a0;

.field public final synthetic c:Lng/e;

.field public final synthetic d:Lpc/a;

.field public final synthetic e:Lpc/l;

.field public final synthetic f:Lpc/l;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lag/a0;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/u0;->a:Landroid/app/Activity;

    iput-object p2, p0, Loh/u0;->b:Lag/a0;

    iput-object p3, p0, Loh/u0;->c:Lng/e;

    iput-object p4, p0, Loh/u0;->d:Lpc/a;

    iput-object p5, p0, Loh/u0;->e:Lpc/l;

    iput-object p6, p0, Loh/u0;->f:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    iget-object v1, p0, Loh/u0;->c:Lng/e;

    iget-object v6, v1, Lng/e;->c:Ljava/lang/String;

    new-instance v0, Loh/z0;

    iget-object v2, p0, Loh/u0;->a:Landroid/app/Activity;

    iget-object v3, p0, Loh/u0;->d:Lpc/a;

    iget-object v4, p0, Loh/u0;->e:Lpc/l;

    iget-object v5, p0, Loh/u0;->f:Lpc/l;

    invoke-direct/range {v0 .. v5}, Loh/z0;-><init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V

    move-object v7, v0

    new-instance v0, Loh/b1;

    invoke-direct/range {v0 .. v5}, Loh/b1;-><init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V

    iget-object v1, p0, Loh/u0;->b:Lag/a0;

    invoke-static {v2, v1, v6, v7, v0}, Lhh/f0;->a(Landroid/app/Activity;Lag/a0;Ljava/lang/String;Lpc/a;Lpc/p;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class oh.b1 (oh.b1)
.class public final synthetic Loh/b1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lpc/a;

.field public final synthetic d:Lpc/l;

.field public final synthetic e:Lpc/l;


# direct methods
.method public synthetic constructor <init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/b1;->a:Lng/e;

    iput-object p2, p0, Loh/b1;->b:Landroid/app/Activity;

    iput-object p3, p0, Loh/b1;->c:Lpc/a;

    iput-object p4, p0, Loh/b1;->d:Lpc/l;

    iput-object p5, p0, Loh/b1;->e:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v0, :cond_12

    if-nez v1, :cond_12

    const/4 p1, 0x0

    goto :goto_35

    :cond_12
    const-wide/16 v1, 0x3e8

    if-gez v0, :cond_26

    invoke-static {p1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v3

    invoke-static {p2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide p1

    sub-long/2addr v3, p1

    div-long/2addr v3, v1

    long-to-int p1, v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_35

    :cond_26
    invoke-static {p1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v3

    invoke-static {p2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide p1

    add-long/2addr p1, v3

    div-long/2addr p1, v1

    long-to-int p2, p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :goto_35
    sget-object p2, Lah/e2;->a:Lah/e2;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p2, Lah/e2;->f:Lah/v0;

    iget-object v0, p0, Loh/b1;->a:Lng/e;

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, p1}, Lah/v0;->e(Ljava/util/List;Ljava/lang/Integer;)V

    iget-object p1, p0, Loh/b1;->b:Landroid/app/Activity;

    iget-object p2, p0, Loh/b1;->c:Lpc/a;

    iget-object v1, p0, Loh/b1;->d:Lpc/l;

    iget-object v2, p0, Loh/b1;->e:Lpc/l;

    invoke-static {p1, v0, p2, v1, v2}, Loh/c1;->a(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class oh.z0 (oh.z0)
.class public final synthetic Loh/z0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lpc/a;

.field public final synthetic d:Lpc/l;

.field public final synthetic e:Lpc/l;


# direct methods
.method public synthetic constructor <init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/z0;->a:Lng/e;

    iput-object p2, p0, Loh/z0;->b:Landroid/app/Activity;

    iput-object p3, p0, Loh/z0;->c:Lpc/a;

    iput-object p4, p0, Loh/z0;->d:Lpc/l;

    iput-object p5, p0, Loh/z0;->e:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Loh/z0;->d:Lpc/l;

    iget-object v1, p0, Loh/z0;->e:Lpc/l;

    iget-object v2, p0, Loh/z0;->b:Landroid/app/Activity;

    iget-object v3, p0, Loh/z0;->a:Lng/e;

    iget-object v4, p0, Loh/z0;->c:Lpc/a;

    invoke-static {v2, v3, v4, v0, v1}, Loh/c1;->c(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class oh.v0 (oh.v0)
.class public final synthetic Loh/v0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lng/e;

.field public final synthetic d:Lpc/a;

.field public final synthetic e:Lpc/l;

.field public final synthetic f:Lpc/l;

.field public final synthetic g:Lah/m1;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;Lah/m1;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/v0;->a:Ljava/lang/String;

    iput-object p2, p0, Loh/v0;->b:Landroid/app/Activity;

    iput-object p3, p0, Loh/v0;->c:Lng/e;

    iput-object p4, p0, Loh/v0;->d:Lpc/a;

    iput-object p5, p0, Loh/v0;->e:Lpc/l;

    iput-object p6, p0, Loh/v0;->f:Lpc/l;

    iput-object p7, p0, Loh/v0;->g:Lah/m1;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v1, Loh/x0;

    iget-object v2, p0, Loh/v0;->a:Ljava/lang/String;

    iget-object v3, p0, Loh/v0;->b:Landroid/app/Activity;

    iget-object v4, p0, Loh/v0;->c:Lng/e;

    iget-object v5, p0, Loh/v0;->d:Lpc/a;

    iget-object v6, p0, Loh/v0;->e:Lpc/l;

    iget-object v7, p0, Loh/v0;->f:Lpc/l;

    iget-object v8, p0, Loh/v0;->g:Lah/m1;

    invoke-direct/range {v1 .. v8}, Loh/x0;-><init>(Ljava/lang/String;Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;Lah/m1;)V

    invoke-static {v0, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class oh.x0 (oh.x0)
.class public final synthetic Loh/x0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lng/e;

.field public final synthetic d:Lpc/a;

.field public final synthetic e:Lpc/l;

.field public final synthetic f:Lpc/l;

.field public final synthetic g:Lah/m1;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;Lah/m1;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/x0;->a:Ljava/lang/String;

    iput-object p2, p0, Loh/x0;->b:Landroid/app/Activity;

    iput-object p3, p0, Loh/x0;->c:Lng/e;

    iput-object p4, p0, Loh/x0;->d:Lpc/a;

    iput-object p5, p0, Loh/x0;->e:Lpc/l;

    iput-object p6, p0, Loh/x0;->f:Lpc/l;

    iput-object p7, p0, Loh/x0;->g:Lah/m1;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 14

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v3, p0, Loh/x0;->b:Landroid/app/Activity;

    iget-object v1, p0, Loh/x0;->a:Ljava/lang/String;

    invoke-static {v3, v1}, Lvh/y;->e(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Loh/c1$g;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-static {v1, v2}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v1

    iget-object v2, p0, Loh/x0;->c:Lng/e;

    iget-object v6, p0, Loh/x0;->d:Lpc/a;

    iget-object v5, p0, Loh/x0;->e:Lpc/l;

    iget-object v8, p0, Loh/x0;->f:Lpc/l;

    const-wide/16 v9, 0x0

    if-eqz v1, :cond_5e

    sget-boolean v1, Lvh/m1;->a:Z

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const/4 v1, 0x0

    const v4, 0x7f130197

    invoke-static {v4, v3, v1}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    new-instance v1, Loh/c1$e;

    move-object v4, v6

    move-object v6, v8

    invoke-direct/range {v1 .. v6}, Loh/c1$e;-><init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V

    cmp-long v0, v11, v9

    if-gtz v0, :cond_50

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_5b

    :cond_50
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1, v11, v12}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_5b
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_5e
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    new-instance v1, Loh/c1$f;

    move-object v7, v5

    move-object v5, v3

    move-object v3, v2

    iget-object v2, p0, Loh/x0;->g:Lah/m1;

    invoke-direct/range {v1 .. v8}, Loh/c1$f;-><init>(Lah/m1;Lng/e;Ljava/util/List;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V

    cmp-long v0, v11, v9

    if-gtz v0, :cond_7e

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_89

    :cond_7e
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1, v11, v12}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_89
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class oh.w0 (oh.w0)
.class public final synthetic Loh/w0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Lng/e;

.field public final synthetic c:Lpc/a;

.field public final synthetic d:Lpc/l;

.field public final synthetic e:Lpc/l;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/w0;->a:Landroid/app/Activity;

    iput-object p2, p0, Loh/w0;->b:Lng/e;

    iput-object p3, p0, Loh/w0;->c:Lpc/a;

    iput-object p4, p0, Loh/w0;->d:Lpc/l;

    iput-object p5, p0, Loh/w0;->e:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    new-instance v0, Loh/n0;

    iget-object v1, p0, Loh/w0;->b:Lng/e;

    iget-object v2, p0, Loh/w0;->a:Landroid/app/Activity;

    iget-object v3, p0, Loh/w0;->c:Lpc/a;

    iget-object v4, p0, Loh/w0;->d:Lpc/l;

    iget-object v5, p0, Loh/w0;->e:Lpc/l;

    invoke-direct/range {v0 .. v5}, Loh/n0;-><init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object v1, Lkg/g3;->Y:Lkg/g3;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_47

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    if-eqz v1, :cond_47

    sget-object v1, Lah/x3;->a:Lcc/n;

    const/4 v1, 0x2

    invoke-static {v1}, Lah/x3;->c(I)Z

    move-result v4

    if-eqz v4, :cond_47

    sget-boolean v4, Lvh/m1;->a:Z

    const v4, 0x7f130185

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v2, v4, v5}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    new-instance v4, Lng/a;

    invoke-direct {v4, v0, v3}, Lng/a;-><init>(Lpc/a;I)V

    invoke-static {v2, v1, v3, v4}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    goto :goto_4a

    :cond_47
    invoke-virtual {v0}, Loh/n0;->invoke()Ljava/lang/Object;

    :goto_4a
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class oh.n0 (oh.n0)
.class public final synthetic Loh/n0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lpc/a;

.field public final synthetic d:Lpc/l;

.field public final synthetic e:Lpc/l;


# direct methods
.method public synthetic constructor <init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/n0;->a:Lng/e;

    iput-object p2, p0, Loh/n0;->b:Landroid/app/Activity;

    iput-object p3, p0, Loh/n0;->c:Lpc/a;

    iput-object p4, p0, Loh/n0;->d:Lpc/l;

    iput-object p5, p0, Loh/n0;->e:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Loh/n0;->d:Lpc/l;

    iget-object v1, p0, Loh/n0;->e:Lpc/l;

    iget-object v2, p0, Loh/n0;->b:Landroid/app/Activity;

    iget-object v3, p0, Loh/n0;->a:Lng/e;

    iget-object v4, p0, Loh/n0;->c:Lpc/a;

    invoke-static {v2, v3, v4, v0, v1}, Loh/c1;->c(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
