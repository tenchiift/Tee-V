###### Class qh.a (qh.a)
.class public final Lqh/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Loh/h3;

.field public final c:Lmg/s;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Loh/h3;Lmg/s;)V
    .registers 7

    const-wide v0, 0x77c300000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x77c700000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x77ce00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqh/a;->a:Landroid/app/Activity;

    iput-object p2, p0, Lqh/a;->b:Loh/h3;

    iput-object p3, p0, Lqh/a;->c:Lmg/s;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .registers 32

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    sget-boolean v3, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v3, :cond_b

    return-void

    :cond_b
    new-instance v4, Lsh/h;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v5, 0x7f13005f

    invoke-virtual {v3, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v5, 0x77da00000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x6

    invoke-direct {v4, v3, v5, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/4 v3, 0x2

    if-eqz v1, :cond_2d

    invoke-static {v4, v1, v5, v3}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    :cond_2d
    new-instance v1, Lfh/e;

    const/16 v7, 0xc

    invoke-direct {v1, v7}, Lfh/e;-><init>(I)V

    new-instance v8, Lcc/n;

    invoke-direct {v8, v1}, Lcc/n;-><init>(Lpc/a;)V

    new-instance v1, Lgh/j;

    invoke-direct {v1, v7}, Lgh/j;-><init>(I)V

    new-instance v9, Lcc/n;

    invoke-direct {v9, v1}, Lcc/n;-><init>(Lpc/a;)V

    sget-boolean v1, Lkg/a;->a:Z

    new-instance v1, Lbg/c;

    invoke-direct {v1, v7}, Lbg/c;-><init>(I)V

    new-instance v10, Lcc/n;

    invoke-direct {v10, v1}, Lcc/n;-><init>(Lpc/a;)V

    sget-object v1, Lvh/g;->a:Ljava/lang/Object;

    sget-object v1, Lvh/g;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Iterable;

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5e
    :goto_5e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_7d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Lvh/g$a;

    invoke-virtual {v10}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/Set;

    iget-object v13, v13, Lvh/g$a;->a:Ljava/lang/String;

    invoke-interface {v14, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_5e

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5e

    :cond_7d
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v22, 0x0

    const/4 v10, 0x0

    :goto_84
    if-ge v10, v1, :cond_e2

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v23, v10, 0x1

    check-cast v12, Lvh/g$a;

    move-object v10, v5

    iget-object v5, v12, Lvh/g$a;->a:Ljava/lang/String;

    const/16 v13, 0x161

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    new-instance v14, Lah/l4;

    const/4 v15, 0x5

    invoke-direct {v14, v15, v0, v12}, Lah/l4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v21, 0xffae

    const/4 v12, 0x6

    const/4 v6, 0x0

    const/16 v15, 0xc

    const/4 v7, 0x0

    move-object/from16 v16, v8

    const/4 v8, 0x0

    move-object/from16 v17, v9

    const/4 v9, 0x1

    move-object/from16 v18, v10

    const/4 v10, 0x0

    const/16 v19, 0x6

    const/4 v12, 0x0

    move-object/from16 v20, v11

    move-object v11, v13

    const/4 v13, 0x0

    move-object/from16 v24, v20

    move-object/from16 v20, v14

    const/4 v14, 0x0

    const/16 v25, 0xc

    const/4 v15, 0x0

    move-object/from16 v26, v16

    const/16 v16, 0x0

    move-object/from16 v27, v17

    const/16 v17, 0x0

    move-object/from16 v28, v18

    const/16 v18, 0x0

    const/16 v29, 0x6

    const/16 v19, 0x0

    const/4 v3, 0x6

    const/16 v25, 0x2

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move/from16 v10, v23

    move-object/from16 v11, v24

    move-object/from16 v8, v26

    move-object/from16 v9, v27

    move-object/from16 v5, v28

    const/4 v3, 0x2

    const/4 v6, 0x6

    const/16 v7, 0xc

    goto :goto_84

    :cond_e2
    move-object/from16 v28, v5

    move-object/from16 v26, v8

    move-object/from16 v27, v9

    const/4 v3, 0x6

    const/16 v25, 0x2

    invoke-virtual/range {v26 .. v26}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_fc
    :goto_fc
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_11e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v8, v6

    check-cast v8, Log/v;

    iget-object v8, v8, Log/v;->k:Lpc/a;

    if-eqz v8, :cond_fc

    invoke-interface {v8}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-ne v8, v7, :cond_fc

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_fc

    :cond_11e
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v6, 0x0

    :goto_123
    const v8, 0x7f13044c

    if-ge v6, v1, :cond_182

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v23, v6, 0x1

    check-cast v9, Log/v;

    move-object v6, v5

    invoke-virtual {v9}, Log/v;->b()Ljava/lang/String;

    move-result-object v5

    sget-object v10, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    invoke-virtual {v10, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    const-wide v10, 0x77ea00000000L

    invoke-static {v10, v11, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v10, 0x145

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v10, Lag/a;

    invoke-direct {v10, v3, v0, v9}, Lag/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v21, 0xffbc

    const/4 v9, 0x1

    const/4 v7, 0x0

    move-object v12, v6

    move-object v6, v8

    const/4 v8, 0x0

    const/4 v13, 0x1

    const/4 v9, 0x0

    move-object/from16 v20, v10

    const/4 v10, 0x0

    move-object v14, v12

    const/4 v12, 0x0

    const/4 v15, 0x1

    const/4 v13, 0x0

    move-object/from16 v16, v14

    const/4 v14, 0x0

    const/16 v17, 0x1

    const/4 v15, 0x0

    move-object/from16 v18, v16

    const/16 v16, 0x0

    const/16 v19, 0x1

    const/16 v17, 0x0

    move-object/from16 v24, v18

    const/16 v18, 0x0

    const/16 v29, 0x1

    const/16 v19, 0x0

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move/from16 v6, v23

    move-object/from16 v5, v24

    const/4 v7, 0x1

    goto :goto_123

    :cond_182
    const/16 v29, 0x1

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v3, 0x7f13044e

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x77fa00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v6, 0x780900000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v1, 0x213

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v1, Lag/d;

    move-object/from16 v3, v26

    invoke-direct {v1, v0, v3}, Lag/d;-><init>(Lqh/a;Lcc/n;)V

    new-instance v7, Ldh/g;

    const/16 v9, 0xa

    invoke-direct {v7, v0, v9}, Ldh/g;-><init>(Ljava/lang/Object;I)V

    const v21, 0xefbc    # 8.6E-41f

    move-object/from16 v20, v7

    const/4 v7, 0x0

    const v10, 0x7f13044c

    const/4 v8, 0x0

    const/16 v12, 0xa

    const/4 v9, 0x0

    const v13, 0x7f13044c

    const/4 v10, 0x0

    const/16 v14, 0xa

    const/4 v12, 0x0

    const v15, 0x7f13044c

    const/4 v13, 0x0

    const/16 v16, 0xa

    const/4 v14, 0x0

    const v17, 0x7f13044c

    const/4 v15, 0x0

    const/16 v18, 0xa

    const/16 v16, 0x0

    const/16 v19, 0xa

    const/16 v18, 0x0

    const/16 v23, 0xa

    const/16 v19, 0x0

    move-object/from16 v17, v1

    const v1, 0x7f13044c

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v5, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->k()Z

    move-result v5

    const/16 v6, 0xb

    const/4 v7, 0x4

    if-eqz v5, :cond_27d

    sget-object v5, Lag/g0;->c:Lcc/n;

    sget-object v5, Lkg/f3;->c:Lcg/z;

    invoke-virtual {v5}, Lcg/z;->d()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v8

    const-wide/16 v10, 0x3e8

    long-to-double v10, v10

    mul-double v8, v8, v10

    double-to-long v8, v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v10

    add-long/2addr v10, v8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sget-wide v12, Lag/g0;->a:J

    add-long/2addr v8, v12

    cmp-long v5, v10, v8

    if-gez v5, :cond_21f

    goto :goto_22e

    :cond_21f
    invoke-virtual/range {v27 .. v27}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_22c

    goto :goto_22e

    :cond_22c
    const/16 v22, 0x1

    :goto_22e
    const v5, 0x7f130525

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v8, 0x783300000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    xor-int/lit8 v9, v22, 0x1

    const/16 v8, 0x432

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v8, Ldh/h;

    invoke-direct {v8, v0, v6}, Ldh/h;-><init>(Ljava/lang/Object;I)V

    const v21, 0xffae

    const/16 v10, 0xb

    const/4 v6, 0x0

    const/4 v12, 0x4

    const/4 v7, 0x0

    move-object/from16 v20, v8

    const/4 v8, 0x0

    const/16 v13, 0xb

    const/4 v10, 0x0

    const/4 v14, 0x4

    const/4 v12, 0x0

    const/16 v15, 0xb

    const/4 v13, 0x0

    const/16 v16, 0x4

    const/4 v14, 0x0

    const/16 v17, 0xb

    const/4 v15, 0x0

    const/16 v18, 0x4

    const/16 v16, 0x0

    const/16 v19, 0xb

    const/16 v17, 0x0

    const/16 v22, 0x4

    const/16 v18, 0x0

    const/16 v24, 0xb

    const/16 v19, 0x0

    const/16 v1, 0xb

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_27f

    :cond_27d
    const/16 v1, 0xb

    :goto_27f
    sget-boolean v5, Lkg/a;->a:Z

    invoke-virtual/range {v27 .. v27}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_2d2

    invoke-virtual/range {v27 .. v27}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-nez v5, :cond_2d2

    const v5, 0x7f130024

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x784300000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v6, 0x39f

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v6, Ldh/i;

    const/16 v7, 0x8

    invoke-direct {v6, v0, v7}, Ldh/i;-><init>(Ljava/lang/Object;I)V

    const v21, 0xffbe

    move-object/from16 v20, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_2d2
    const v5, 0x7f13044d

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x785300000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v4, v5}, Lsh/h;->i(Ljava/lang/String;)V

    sget-object v5, Lvh/f1;->e:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    new-instance v10, Lgg/a;

    const/16 v6, 0x5c

    invoke-direct {v10, v6}, Lgg/a;-><init>(I)V

    new-instance v6, Lah/p1;

    invoke-direct {v6, v0, v1}, Lah/p1;-><init>(Ljava/lang/Object;I)V

    const v21, 0xffde

    move-object/from16 v20, v6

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

    const/16 v19, 0x0

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v1, Lvh/f1;->g:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Ljava/lang/CharSequence;

    const/16 v1, 0x8b7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v1, Lah/r2;

    const/16 v6, 0xe

    invoke-direct {v1, v0, v6}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    const v21, 0xffbe

    const/16 v7, 0xe

    const/4 v6, 0x0

    const/16 v8, 0xe

    const/4 v7, 0x0

    const/16 v9, 0xe

    const/4 v8, 0x0

    const/16 v10, 0xe

    const/4 v9, 0x0

    const/16 v12, 0xe

    const/4 v10, 0x0

    const/16 v13, 0xe

    const/4 v12, 0x0

    const/16 v14, 0xe

    const/4 v13, 0x0

    const/16 v15, 0xe

    const/4 v14, 0x0

    const/16 v16, 0xe

    const/4 v15, 0x0

    const/16 v17, 0xe

    const/16 v16, 0x0

    const/16 v18, 0xe

    const/16 v17, 0x0

    const/16 v19, 0xe

    const/16 v18, 0x0

    const/16 v20, 0xe

    const/16 v19, 0x0

    move-object/from16 v20, v1

    const/16 v1, 0xe

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v5, Lvh/f1;->v:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    new-instance v10, Lgg/a;

    const/16 v6, 0xf

    invoke-direct {v10, v6}, Lgg/a;-><init>(I)V

    new-instance v6, Lah/c1;

    const/16 v15, 0xc

    invoke-direct {v6, v0, v15}, Lah/c1;-><init>(Ljava/lang/Object;I)V

    const v21, 0xffde

    move-object/from16 v20, v6

    const/4 v6, 0x0

    const/4 v11, 0x0

    const/4 v15, 0x0

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v5, 0x7f130491

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x786300000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v4, v5}, Lsh/h;->i(Ljava/lang/String;)V

    sget-object v5, Lfh/m;->a:Ljava/lang/Integer;

    if-nez v5, :cond_456

    sget-boolean v5, Lstudio/scillarium/ottnavigator/a;->g:Z

    if-nez v5, :cond_456

    sget-object v5, Lvh/z;->b:Ljava/lang/String;

    if-eqz v5, :cond_3a4

    goto :goto_3d1

    :cond_3a4
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-static {v5}, Ls1/a;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    sget-object v6, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    const-string v7, "ui-lang"

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-nez v6, :cond_3c0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v6

    :cond_3c0
    sget-object v7, Lkg/g3;->m1:Lkg/g3;

    iget-object v7, v7, Lkg/g3;->a:Ljava/lang/String;

    invoke-interface {v5, v7, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_3cf

    move-object v5, v6

    :cond_3cf
    sput-object v5, Lvh/z;->b:Ljava/lang/String;

    :goto_3d1
    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3e2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_40f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Log/v;

    iget-boolean v9, v8, Log/v;->m:Z

    if-eqz v9, :cond_3f5

    const/4 v10, 0x2

    goto :goto_40c

    :cond_3f5
    iget v9, v8, Log/v;->d:I

    and-int/lit8 v9, v9, 0x2

    const/4 v10, 0x2

    if-ne v9, v10, :cond_3fd

    goto :goto_40c

    :cond_3fd
    iget-object v8, v8, Log/v;->o:[Ljava/lang/String;

    array-length v9, v8

    if-nez v9, :cond_403

    goto :goto_409

    :cond_403
    invoke-static {v8, v5}, Ldc/k;->y([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v8

    if-ltz v8, :cond_40c

    :goto_409
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_40c
    :goto_40c
    const/16 v25, 0x2

    goto :goto_3e2

    :cond_40f
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_417

    move-object v5, v6

    goto :goto_419

    :cond_417
    move-object/from16 v5, v28

    :goto_419
    if-eqz v5, :cond_456

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v15, 0x7f13044c

    invoke-virtual {v3, v15}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v6, 0x787300000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v6, 0x34e

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v6, Lah/z4;

    const/4 v14, 0x4

    invoke-direct {v6, v14, v0, v5}, Lah/z4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v21, 0xffbe

    move-object/from16 v20, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object v5, v3

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_456
    sget-boolean v3, Lkg/v0$a;->a:Z

    if-eqz v3, :cond_4a5

    sget-boolean v3, Lstudio/scillarium/ottnavigator/a;->g:Z

    if-nez v3, :cond_4a5

    invoke-virtual/range {v27 .. v27}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_4a5

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v5, 0x7f130062

    invoke-virtual {v3, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x788300000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v3, 0xd7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v3, Lah/i4;

    const/16 v14, 0xa

    invoke-direct {v3, v0, v14}, Lah/i4;-><init>(Ljava/lang/Object;I)V

    const v21, 0xffbe

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v20, v3

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_4a5
    sget-boolean v3, Lkg/a;->a:Z

    if-eqz v3, :cond_4e2

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v5, 0x7f13044f

    invoke-virtual {v3, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x789300000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v3, 0x3e1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v3, Lah/f0;

    invoke-direct {v3, v0, v1}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    const v21, 0xffbe

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v20, v3

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_4e2
    const-wide v5, 0x78a200000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v1, 0x48a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v1, Lah/u3;

    const/16 v14, 0xa

    invoke-direct {v1, v0, v14}, Lah/u3;-><init>(Ljava/lang/Object;I)V

    const v21, 0xffbe

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v20, v1

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-boolean v1, Lvh/m1;->a:Z

    invoke-static {}, Lvh/m1;->n()Z

    move-result v1

    if-eqz v1, :cond_554

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v3, 0x7f13043c

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x78af00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v1, 0x624

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v1, Lah/c5;

    const/16 v14, 0xa

    invoke-direct {v1, v0, v14}, Lah/c5;-><init>(Ljava/lang/Object;I)V

    const v21, 0xffbe

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v20, v1

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_554
    iget-object v1, v0, Lqh/a;->a:Landroid/app/Activity;

    invoke-virtual {v4, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

###### Class qh.a.C0321a (qh.a$a)
.class public final Lqh/a$a;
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
.field public final synthetic a:Lqh/a;


# direct methods
.method public constructor <init>(Lqh/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqh/a$a;->a:Lqh/a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lqh/a$a;->a:Lqh/a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lqh/a;->a(Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class qh.a.b (qh.a$b)
.class public final Lqh/a$b;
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
.field public final synthetic a:Lqh/a;


# direct methods
.method public constructor <init>(Lqh/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqh/a$b;->a:Lqh/a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lqh/a$b;->a:Lqh/a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lqh/a;->a(Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class qh.a.c (qh.a$c)
.class public final Lqh/a$c;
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
.field public final synthetic a:Lqh/a;


# direct methods
.method public constructor <init>(Lqh/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqh/a$c;->a:Lqh/a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lqh/a$c;->a:Lqh/a;

    iget-object v0, v0, Lqh/a;->b:Loh/h3;

    invoke-virtual {v0}, Loh/h3;->r()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class qh.a.d (qh.a$d)
.class public final Lqh/a$d;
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
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Log/v;

    invoke-virtual {p1}, Log/v;->b()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    if-nez v0, :cond_f

    goto :goto_27

    :cond_f
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-wide v2, 0x794100000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-wide v2, 0x795100000000L    # 6.59028232800085E-310

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_27
    check-cast p2, Log/v;

    invoke-virtual {p2}, Log/v;->b()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_34

    goto :goto_4c

    :cond_34
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-wide v2, 0x796200000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    const-wide v2, 0x797200000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_4c
    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class qh.a.e (qh.a$e)
.class public final Lqh/a$e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lqh/a;


# direct methods
.method public constructor <init>(Lqh/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqh/a$e;->a:Lqh/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lqh/a$e;->a:Lqh/a;

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Lsh/o;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f13032b

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    const-wide v5, 0x798400000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Lqh/a$a;

    invoke-direct {v4, v0}, Lqh/a$a;-><init>(Lqh/a;)V

    invoke-direct {v2, v1, v3, v4}, Lsh/o;-><init>(Ljava/lang/String;Ljava/lang/String;Lpc/a;)V

    iget-object v0, v0, Lqh/a;->a:Landroid/app/Activity;

    invoke-virtual {v2, v0}, Lsh/o;->m(Landroid/app/Activity;)V
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_29} :catch_2a

    return-void

    :catch_2a
    move-exception v0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class qh.a.f (qh.a$f)
.class public final Lqh/a$f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lqh/a;


# direct methods
.method public constructor <init>(Lqh/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqh/a$f;->a:Lqh/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lqh/a$f;->a:Lqh/a;

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Lsh/o;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f13032b

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    const-wide v5, 0x793200000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Lqh/a$b;

    invoke-direct {v4, v0}, Lqh/a$b;-><init>(Lqh/a;)V

    invoke-direct {v2, v1, v3, v4}, Lsh/o;-><init>(Ljava/lang/String;Ljava/lang/String;Lpc/a;)V

    iget-object v0, v0, Lqh/a;->a:Landroid/app/Activity;

    invoke-virtual {v2, v0}, Lsh/o;->m(Landroid/app/Activity;)V
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_29} :catch_2a

    return-void

    :catch_2a
    move-exception v0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class qh.a.g (qh.a$g)
.class public final Lqh/a$g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Log/a0$a;

.field public final synthetic b:Log/v;

.field public final synthetic c:Lqh/a;


# direct methods
.method public constructor <init>(Log/a0$a;Log/v;Lqh/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqh/a$g;->a:Log/a0$a;

    iput-object p2, p0, Lqh/a$g;->b:Log/v;

    iput-object p3, p0, Lqh/a$g;->c:Lqh/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Lqh/a$g;->c:Lqh/a;

    :try_start_2
    new-instance v1, Lsh/a;

    iget-object v2, p0, Lqh/a$g;->a:Log/a0$a;

    iget-object v3, p0, Lqh/a$g;->b:Log/v;

    new-instance v4, Lqh/a$c;

    invoke-direct {v4, v0}, Lqh/a$c;-><init>(Lqh/a;)V

    const/4 v5, 0x2

    invoke-direct {v1, v2, v3, v4, v5}, Lsh/a;-><init>(Log/a0$a;Log/v;Lpc/a;I)V

    iget-object v0, v0, Lqh/a;->a:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Lsh/a;->m(Landroid/app/Activity;)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class qh.a.h (qh.a$h)
.class public final Lqh/a$h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lqh/a;


# direct methods
.method public constructor <init>(Lqh/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqh/a$h;->a:Lqh/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Lmg/h;

    iget-object v2, p0, Lqh/a$h;->a:Lqh/a;

    iget-object v2, v2, Lqh/a;->a:Landroid/app/Activity;

    const/16 v3, 0x1c

    invoke-direct {v1, v2, v0, v0, v3}, Lmg/h;-><init>(Landroid/app/Activity;Ljava/lang/String;Lpc/a;I)V

    invoke-virtual {v1}, Lmg/h;->e()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_f} :catch_10

    return-void

    :catch_10
    move-exception v1

    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
