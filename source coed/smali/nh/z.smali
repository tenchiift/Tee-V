###### Class nh.z (nh.z)
.class public final Lnh/z;
.super Ljava/lang/Object;


# static fields
.field public static a:J


# direct methods
.method public static a(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IZ)Z
    .registers 39

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v4, p3

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v3, Lah/e2;->c:Z

    const/4 v8, 0x1

    if-eqz v3, :cond_13

    sget-object v0, Lag/g0;->c:Lcc/n;

    return v8

    :cond_13
    const/4 v9, 0x0

    if-ne v2, v8, :cond_74

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v3

    if-nez v3, :cond_74

    sget-object v3, Lag/g0;->c:Lcc/n;

    if-eqz p2, :cond_2b

    invoke-virtual/range {p2 .. p2}, Lng/h;->u()J

    move-result-wide v5

    goto :goto_32

    :cond_2b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v10, Lag/g0;->a:J

    add-long/2addr v5, v10

    :goto_32
    const-wide/32 v10, 0x36ee80

    long-to-double v10, v10

    const/16 v3, 0x48

    int-to-double v12, v3

    mul-double v10, v10, v12

    double-to-long v10, v10

    add-long/2addr v5, v10

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    sget-wide v12, Lag/g0;->a:J

    add-long/2addr v10, v12

    cmp-long v3, v5, v10

    if-gez v3, :cond_74

    const-wide v2, 0x180a00000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lkg/v0;->d:Lwh/n0;

    if-eqz v0, :cond_5a

    invoke-virtual {v0, v1}, Lwh/n0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return v8

    :cond_5a
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->b()Ldh/j;

    move-result-object v0

    invoke-virtual {v0}, Ldh/j;->b()I

    sget-object v0, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    sget-boolean v0, Lvh/m1;->a:Z

    const v0, 0x7f1301de

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v9}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return v8

    :cond_74
    sget-object v3, Lag/g0;->c:Lcc/n;

    sget-wide v5, Lnh/z;->a:J

    const-wide/32 v10, 0xea60

    long-to-double v10, v10

    int-to-double v12, v8

    mul-double v10, v10, v12

    double-to-long v10, v10

    add-long/2addr v5, v10

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    sget-wide v12, Lag/g0;->a:J

    add-long/2addr v10, v12

    const/4 v12, 0x0

    cmp-long v3, v5, v10

    if-gez v3, :cond_106

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v3

    if-eqz v3, :cond_106

    sget-object v3, Lkg/g3;->z:Lkg/g3;

    invoke-virtual {v3, v8}, Lkg/g3;->l(Z)Z

    move-result v3

    if-eqz v3, :cond_106

    if-eq v2, v8, :cond_106

    iget-object v3, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v3, :cond_a8

    goto :goto_a9

    :cond_a8
    move-object v3, v9

    :goto_a9
    iget-object v3, v3, Lnh/u;->b:Lng/e;

    invoke-static {v4, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_106

    iget-object v3, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v3, :cond_b6

    goto :goto_b7

    :cond_b6
    move-object v3, v9

    :goto_b7
    invoke-virtual {v3}, Lnh/u;->e()Z

    move-result v3

    if-eqz v3, :cond_106

    const v0, 0x7f130044

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v0, :cond_cd

    goto :goto_ce

    :cond_cd
    move-object v0, v9

    :goto_ce
    invoke-virtual {v0, v12}, Lnh/u;->m(Z)Lfg/c;

    move-result-object v0

    if-eqz v0, :cond_d8

    invoke-virtual {v0}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v9

    :cond_d8
    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    const-wide/16 v10, 0x3e8

    long-to-double v10, v10

    mul-double v5, v5, v10

    double-to-long v5, v5

    new-instance v10, Lag/a0;

    invoke-direct {v10, v5, v6}, Lag/a0;-><init>(J)V

    new-instance v0, Lnh/v;

    move-object/from16 v3, p2

    move-object/from16 v5, p4

    move/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Lnh/v;-><init>(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;I)V

    move-object v1, v7

    const/16 v7, 0x28

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v6, v0

    move-object v2, v9

    move-object v4, v10

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v7}, Lsh/h$a;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lag/a0;Lag/a0;Lpc/a;Lpc/a;I)V

    return v8

    :cond_106
    invoke-virtual/range {p3 .. p3}, Lng/e;->u()Z

    move-result v1

    if-eqz v1, :cond_121

    new-instance v0, Lnh/w;

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Lnh/w;-><init>(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;I)V

    invoke-static {v1, v8, v8, v0}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    return v8

    :cond_121
    move-object/from16 v1, p0

    move-object/from16 v4, p3

    const-string v2, "ext"

    invoke-virtual {v4, v2}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_141

    sget-object v2, Lkg/g3;->j1:Lkg/g3;

    invoke-virtual {v2, v8}, Lkg/g3;->l(Z)Z

    move-result v2

    const/4 v10, 0x4

    if-nez v2, :cond_145

    sget-object v2, Lah/e2;->d:Lah/p2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4}, Lah/p2;->e(Lng/e;)I

    move-result v2

    if-ne v2, v10, :cond_145

    :cond_141
    move-object/from16 v3, p2

    goto/16 :goto_33c

    :cond_145
    iget-boolean v0, v4, Lng/e;->k:Z

    if-eqz v0, :cond_33b

    if-nez p1, :cond_33b

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v0

    if-eqz v0, :cond_33b

    sget-object v0, Lnh/a0;->a:Ljava/util/ArrayList;

    sget-object v0, Lnh/a0;->a:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    :cond_165
    :goto_165
    if-ge v5, v3, :cond_19b

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    move-object v7, v6

    check-cast v7, Lnh/a0$a;

    iget-object v11, v7, Lnh/a0$a;->a:Lfg/c;

    iget-object v11, v11, Lfg/c;->i:Ljava/lang/String;

    iget-object v13, v4, Lng/e;->a:Ljava/lang/String;

    invoke-static {v11, v13}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_165

    sget-object v11, Lag/g0;->c:Lcc/n;

    iget-wide v13, v7, Lnh/a0$a;->c:J

    const/4 v7, 0x6

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v15

    add-long/2addr v15, v13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-wide v17, Lag/g0;->a:J

    add-long v13, v13, v17

    cmp-long v7, v15, v13

    if-gez v7, :cond_197

    goto :goto_165

    :cond_197
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_165

    :cond_19b
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1a7

    move-object v2, v9

    goto :goto_1cc

    :cond_1a7
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1b2

    goto :goto_1cc

    :cond_1b2
    move-object v3, v2

    check-cast v3, Lnh/a0$a;

    iget-wide v5, v3, Lnh/a0$a;->c:J

    :goto_1b7
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lnh/a0$a;

    iget-wide v13, v7, Lnh/a0$a;->c:J

    cmp-long v7, v5, v13

    if-gez v7, :cond_1c6

    move-object v2, v3

    move-wide v5, v13

    :cond_1c6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_337

    :goto_1cc
    move-object v3, v2

    check-cast v3, Lnh/a0$a;

    if-eqz v3, :cond_1d3

    sget-object v0, Lag/g0;->c:Lcc/n;

    :cond_1d3
    if-eqz v3, :cond_33b

    sget-object v0, Lag/g0;->c:Lcc/n;

    sget-object v0, Lnh/a0;->a:Ljava/util/ArrayList;

    new-instance v0, Lnh/x;

    const/4 v5, 0x0

    move-object v2, v4

    move-object/from16 v4, p4

    invoke-direct/range {v0 .. v5}, Lnh/x;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    move-object v13, v0

    move-object v11, v3

    new-instance v0, Lnh/y;

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    invoke-direct/range {v0 .. v7}, Lnh/y;-><init>(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IZ)V

    sget-object v2, Lkg/g3;->M1:Lkg/g3;

    invoke-virtual {v2, v8}, Lkg/g3;->l(Z)Z

    move-result v2

    if-nez v2, :cond_201

    goto/16 :goto_33b

    :cond_201
    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    iget-object v3, v11, Lnh/a0$a;->a:Lfg/c;

    iget-object v3, v3, Lfg/c;->i:Ljava/lang/String;

    invoke-static {v2, v3}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v3

    new-instance v4, Lng/h;

    iget-object v5, v11, Lnh/a0$a;->a:Lfg/c;

    invoke-direct {v4, v5}, Lng/h;-><init>(Lfg/c;)V

    if-eqz v3, :cond_22c

    const-wide/16 v5, 0x0

    const/4 v7, 0x6

    const/4 v12, 0x0

    move-object/from16 p1, v2

    move-object/from16 p2, v3

    move-wide/from16 p4, v5

    const/16 p3, 0x0

    const/16 p6, 0x6

    invoke-static/range {p1 .. p6}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v2

    goto :goto_22d

    :cond_22c
    move-object v2, v9

    :goto_22d
    new-instance v14, Lsh/h;

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v6, 0x7f1303fe

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljg/p0;

    const/4 v7, 0x2

    invoke-direct {v6, v7, v11, v0}, Ljg/p0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v14, v5, v6, v10}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    if-eqz v3, :cond_24c

    invoke-virtual {v3}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v3

    goto :goto_24d

    :cond_24c
    move-object v3, v9

    :goto_24d
    invoke-static {v14, v3, v9, v7}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    const v3, 0x7f1303ff

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v4}, Lng/h;->u()J

    move-result-wide v5

    sget-boolean v3, Lvh/j1;->a:Z

    invoke-static {v5, v6, v3}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4}, Lng/h;->v()J

    move-result-wide v5

    sget-boolean v7, Lvh/j1;->a:Z

    invoke-static {v5, v6, v7}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Lng/h;->r()Ljava/lang/String;

    move-result-object v4

    const-string v6, "["

    const-string v7, "-"

    const-string v10, "] "

    invoke-static {v6, v3, v7, v5, v10}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    const/16 v3, 0x2d9

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    new-instance v3, Ljg/q0;

    const/4 v4, 0x3

    invoke-direct {v3, v4, v11, v13}, Ljg/q0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v31, 0xffbc

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    move-object/from16 v30, v3

    invoke-static/range {v14 .. v31}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v3, 0x7f130400

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v15

    if-nez v2, :cond_2c0

    :goto_2bd
    move-object/from16 v16, v9

    goto :goto_2e4

    :cond_2c0
    invoke-virtual {v2}, Lng/h;->u()J

    move-result-wide v12

    sget-boolean v3, Lvh/j1;->a:Z

    invoke-static {v12, v13, v3}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lng/h;->v()J

    move-result-wide v12

    sget-boolean v5, Lvh/j1;->a:Z

    invoke-static {v12, v13, v5}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lng/h;->r()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v3, v7, v5, v10}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_2bd

    :goto_2e4
    new-instance v2, Lgg/a;

    const/16 v3, 0xf

    invoke-direct {v2, v3}, Lgg/a;-><init>(I)V

    new-instance v5, Lag/h;

    invoke-direct {v5, v4, v11, v0}, Lag/h;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v31, 0xffdc

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    move-object/from16 v20, v2

    move-object/from16 v30, v5

    invoke-static/range {v14 .. v31}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f13017f

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v15

    new-instance v2, Lgg/a;

    invoke-direct {v2, v3}, Lgg/a;-><init>(I)V

    new-instance v3, Lah/z3;

    invoke-direct {v3, v4, v11, v0}, Lah/z3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v31, 0xffde

    const/16 v16, 0x0

    move-object/from16 v20, v2

    move-object/from16 v30, v3

    invoke-static/range {v14 .. v31}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v14, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return v8

    :cond_337
    move-object/from16 v3, p2

    goto/16 :goto_1b7

    :cond_33b
    :goto_33b
    return v12

    :goto_33c
    if-nez p1, :cond_33f

    const/4 v12, 0x1

    :cond_33f
    new-instance v2, Lnh/r;

    invoke-direct {v2, v3, v4, v12, v1}, Lnh/r;-><init>(Lng/h;Lng/e;ZLandroid/app/Activity;)V

    invoke-static {v0, v2}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return v8
.end method

###### Class nh.v (nh.v)
.class public final synthetic Lnh/v;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/PlayerActivity;

.field public final synthetic b:I

.field public final synthetic c:Lng/h;

.field public final synthetic d:Lng/e;

.field public final synthetic e:Lstudio/scillarium/ottnavigator/ui/Bread;

.field public final synthetic f:I


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;I)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/v;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iput p2, p0, Lnh/v;->b:I

    iput-object p3, p0, Lnh/v;->c:Lng/h;

    iput-object p4, p0, Lnh/v;->d:Lng/e;

    iput-object p5, p0, Lnh/v;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    iput p6, p0, Lnh/v;->f:I

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 13

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    sput-wide v0, Lnh/z;->a:J

    const/4 v10, 0x0

    const/16 v11, 0x60

    iget-object v2, p0, Lnh/v;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget v3, p0, Lnh/v;->b:I

    iget-object v4, p0, Lnh/v;->c:Lng/h;

    iget-object v5, p0, Lnh/v;->d:Lng/e;

    iget-object v6, p0, Lnh/v;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    iget v7, p0, Lnh/v;->f:I

    const-wide/16 v8, 0x0

    invoke-static/range {v2 .. v11}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class nh.w (nh.w)
.class public final synthetic Lnh/w;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/PlayerActivity;

.field public final synthetic b:I

.field public final synthetic c:Lng/h;

.field public final synthetic d:Lng/e;

.field public final synthetic e:Lstudio/scillarium/ottnavigator/ui/Bread;

.field public final synthetic f:I


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;I)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/w;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iput p2, p0, Lnh/w;->b:I

    iput-object p3, p0, Lnh/w;->c:Lng/h;

    iput-object p4, p0, Lnh/w;->d:Lng/e;

    iput-object p5, p0, Lnh/w;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    iput p6, p0, Lnh/w;->f:I

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 11

    const/4 v8, 0x0

    const/16 v9, 0x60

    iget-object v0, p0, Lnh/w;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget v1, p0, Lnh/w;->b:I

    iget-object v2, p0, Lnh/w;->c:Lng/h;

    iget-object v3, p0, Lnh/w;->d:Lng/e;

    iget-object v4, p0, Lnh/w;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    iget v5, p0, Lnh/w;->f:I

    const-wide/16 v6, 0x0

    invoke-static/range {v0 .. v9}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class nh.y (nh.y)
.class public final synthetic Lnh/y;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/PlayerActivity;

.field public final synthetic b:I

.field public final synthetic c:Lng/h;

.field public final synthetic d:Lng/e;

.field public final synthetic e:Lstudio/scillarium/ottnavigator/ui/Bread;

.field public final synthetic f:I

.field public final synthetic g:Z


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IZ)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/y;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iput p2, p0, Lnh/y;->b:I

    iput-object p3, p0, Lnh/y;->c:Lng/h;

    iput-object p4, p0, Lnh/y;->d:Lng/e;

    iput-object p5, p0, Lnh/y;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    iput p6, p0, Lnh/y;->f:I

    iput-boolean p7, p0, Lnh/y;->g:Z

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 12

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide/16 v7, 0x0

    const/16 v10, 0x20

    iget-object v1, p0, Lnh/y;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget v2, p0, Lnh/y;->b:I

    iget-object v3, p0, Lnh/y;->c:Lng/h;

    iget-object v4, p0, Lnh/y;->d:Lng/e;

    iget-object v5, p0, Lnh/y;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    iget v6, p0, Lnh/y;->f:I

    iget-boolean v9, p0, Lnh/y;->g:Z

    invoke-static/range {v1 .. v10}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
