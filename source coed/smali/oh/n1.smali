###### Class oh.n1 (oh.n1)
.class public final Loh/n1;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Lng/c;

.field public final c:Ljava/lang/Object;

.field public final d:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lsh/h;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Lcc/n;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lng/c;Ljava/lang/Object;Lpc/a;Ljh/r;I)V
    .registers 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    and-int/lit8 v2, p6, 0x2

    const/4 v3, 0x0

    if-eqz v2, :cond_b

    move-object v2, v3

    goto :goto_d

    :cond_b
    move-object/from16 v2, p2

    :goto_d
    and-int/lit8 v4, p6, 0x4

    if-eqz v4, :cond_13

    move-object v4, v3

    goto :goto_15

    :cond_13
    move-object/from16 v4, p3

    :goto_15
    and-int/lit8 v5, p6, 0x10

    if-eqz v5, :cond_1b

    const/4 v5, 0x0

    goto :goto_1c

    :cond_1b
    const/4 v5, 0x1

    :goto_1c
    and-int/lit8 v6, p6, 0x20

    if-eqz v6, :cond_22

    move-object v6, v3

    goto :goto_24

    :cond_22
    move-object/from16 v6, p5

    :goto_24
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Loh/n1;->a:Landroid/app/Activity;

    iput-object v2, v0, Loh/n1;->b:Lng/c;

    iput-object v4, v0, Loh/n1;->c:Ljava/lang/Object;

    move-object/from16 v4, p4

    iput-object v4, v0, Loh/n1;->d:Lpc/a;

    iput-object v6, v0, Loh/n1;->e:Lpc/l;

    if-eqz v5, :cond_65

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Loh/m1;

    invoke-direct {v3, v0}, Loh/m1;-><init>(Loh/n1;)V

    const-wide/16 v4, 0x0

    cmp-long v6, v1, v4

    if-gtz v6, :cond_58

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_f7

    :cond_58
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_f7

    :cond_65
    new-instance v5, Lsh/h;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v7, 0x7f13030a

    invoke-virtual {v4, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x6

    invoke-direct {v5, v4, v3, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    if-eqz v2, :cond_7d

    iget-object v2, v2, Lng/c;->b:Ljava/lang/String;

    goto :goto_7e

    :cond_7d
    move-object v2, v3

    :goto_7e
    const/4 v4, 0x2

    invoke-static {v5, v2, v3, v4}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    if-eqz v6, :cond_87

    invoke-virtual {v6, v5}, Ljh/r;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_87
    const v2, 0x7f130535

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v11, Lgg/a;

    const/16 v2, 0x14

    invoke-direct {v11, v2}, Lgg/a;-><init>(I)V

    new-instance v2, Lah/c1;

    const/16 v3, 0x9

    invoke-direct {v2, v0, v3}, Lah/c1;-><init>(Ljava/lang/Object;I)V

    const v22, 0xffde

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

    const/16 v20, 0x0

    move-object/from16 v21, v2

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f13039e

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v11, Lgg/a;

    const/16 v2, 0x57

    invoke-direct {v11, v2}, Lgg/a;-><init>(I)V

    const/16 v2, 0xa

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    const-wide/16 v7, 0x3e8

    long-to-double v7, v7

    mul-double v2, v2, v7

    double-to-long v2, v2

    new-instance v4, Lag/a0;

    invoke-direct {v4, v2, v3}, Lag/a0;-><init>(J)V

    new-instance v2, Lgh/j;

    const/16 v3, 0xb

    invoke-direct {v2, v3}, Lgh/j;-><init>(I)V

    const v22, 0xbfde

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v21, v2

    move-object/from16 v19, v4

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v5, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    :goto_f7
    new-instance v1, Lch/f;

    const/16 v2, 0x8

    invoke-direct {v1, v0, v2}, Lch/f;-><init>(Ljava/lang/Object;I)V

    new-instance v2, Lcc/n;

    invoke-direct {v2, v1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v2, v0, Loh/n1;->f:Lcc/n;

    return-void
.end method

.method public static a(Loh/n1;)V
    .registers 44

    move-object/from16 v0, p0

    iget-object v1, v0, Loh/n1;->b:Lng/c;

    iget-object v2, v0, Loh/n1;->c:Ljava/lang/Object;

    const/16 v3, 0x43

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v3, 0x4b

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    iget-object v3, v0, Loh/n1;->f:Lcc/n;

    new-instance v4, Lah/l;

    const/16 v5, 0xe

    invoke-direct {v4, v5}, Lah/l;-><init>(I)V

    new-instance v5, Lcc/n;

    invoke-direct {v5, v4}, Lcc/n;-><init>(Lpc/a;)V

    instance-of v4, v2, Ljh/j;

    if-eqz v4, :cond_8d

    move-object v1, v2

    check-cast v1, Ljh/j;

    iget-object v1, v1, Ljh/j;->a:Ljh/j;

    if-eqz v1, :cond_30

    iget-object v1, v1, Ljh/j;->d:Lag/y;

    if-eqz v1, :cond_30

    goto :goto_32

    :cond_30
    sget-object v1, Ldc/u;->a:Ldc/u;

    :goto_32
    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_38
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_89

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljh/j;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lsh/h;

    iget-object v5, v4, Ljh/j;->c:Lfg/c;

    iget-object v7, v5, Lfg/c;->a:Ljava/lang/String;

    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->h:Lah/d5;

    invoke-virtual {v5, v4}, Lah/d5;->z(Ljh/j;)Z

    move-result v5

    xor-int/lit8 v5, v5, 0x1

    invoke-virtual {v2, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v18

    new-instance v9, Lch/h;

    const/4 v8, 0x4

    invoke-direct {v9, v4, v8}, Lch/h;-><init>(Ljava/lang/Object;I)V

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    new-instance v5, Lah/p1;

    const/16 v8, 0x8

    invoke-direct {v5, v4, v8}, Lah/p1;-><init>(Ljava/lang/Object;I)V

    const v23, 0xf3fa

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v22, v5

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_38

    :cond_89
    move-object/from16 v24, v3

    goto/16 :goto_257

    :cond_8d
    const/4 v4, 0x7

    const/4 v6, 0x5

    const v7, 0x7f130306

    const v8, 0x7f130308

    if-nez v1, :cond_16e

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    new-instance v1, Lah/z3;

    invoke-direct {v1, v4, v0, v5}, Lah/z3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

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

    move-object/from16 v28, v1

    invoke-static/range {v12 .. v29}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lsh/h;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v1, Lgh/k;

    invoke-direct {v1, v0, v6}, Lgh/k;-><init>(Ljava/lang/Object;I)V

    const v21, 0xffae

    const/4 v7, 0x5

    const/4 v6, 0x0

    const/4 v8, 0x5

    const/4 v7, 0x0

    const/4 v9, 0x5

    const/4 v8, 0x0

    const/4 v10, 0x5

    const/4 v9, 0x1

    const/4 v12, 0x5

    const/4 v10, 0x0

    const/4 v13, 0x5

    const/4 v12, 0x0

    const/4 v14, 0x5

    const/4 v13, 0x0

    const/4 v15, 0x5

    const/4 v14, 0x0

    const/16 v16, 0x5

    const/4 v15, 0x0

    const/16 v17, 0x5

    const/16 v16, 0x0

    const/16 v18, 0x5

    const/16 v17, 0x0

    const/16 v19, 0x5

    const/16 v18, 0x0

    const/16 v20, 0x5

    const/16 v19, 0x0

    move-object/from16 v20, v1

    const/4 v1, 0x5

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->e:Lah/i0;

    invoke-static {v4, v1}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_11e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_89

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lng/c;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lsh/h;

    iget-object v8, v5, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v5}, Lng/c;->p()Lah/r;

    move-result-object v6

    iget-object v6, v6, Lah/r;->c:Ljava/lang/Boolean;

    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v6, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    xor-int/lit8 v6, v6, 0x1

    invoke-virtual {v5, v2}, Lng/c;->equals(Ljava/lang/Object;)Z

    move-result v19

    new-instance v10, Lah/s4;

    invoke-direct {v10, v5, v1}, Lah/s4;-><init>(Ljava/lang/Object;I)V

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v18

    new-instance v6, Lah/d0;

    const/16 v9, 0xa

    invoke-direct {v6, v5, v9}, Lah/d0;-><init>(Ljava/lang/Object;I)V

    const v24, 0xf3fa

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v23, v6

    invoke-static/range {v7 .. v24}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_11e

    :cond_16e
    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v9

    move-object v12, v9

    check-cast v12, Lsh/h;

    sget-object v9, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    new-instance v8, Ljg/y0;

    invoke-direct {v8, v6, v0, v5}, Ljg/y0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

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

    move-object/from16 v28, v8

    invoke-static/range {v12 .. v29}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lsh/h;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lah/f0;

    const/16 v9, 0x9

    invoke-direct {v8, v0, v9}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    const v21, 0xffae

    const/4 v9, 0x5

    const/4 v6, 0x0

    move-object v4, v5

    move-object v5, v7

    const/4 v10, 0x7

    const/4 v7, 0x0

    move-object/from16 v20, v8

    const/4 v8, 0x0

    const/4 v12, 0x5

    const/4 v9, 0x1

    const/4 v13, 0x7

    const/4 v10, 0x0

    const/4 v14, 0x5

    const/4 v12, 0x0

    const/4 v15, 0x7

    const/4 v13, 0x0

    const/16 v16, 0x5

    const/4 v14, 0x0

    const/16 v17, 0x7

    const/4 v15, 0x0

    const/16 v18, 0x5

    const/16 v16, 0x0

    const/16 v19, 0x7

    const/16 v17, 0x0

    const/16 v22, 0x5

    const/16 v18, 0x0

    const/16 v23, 0x7

    const/16 v19, 0x0

    move-object/from16 v24, v3

    const/4 v3, 0x5

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->e:Lah/i0;

    const/4 v5, 0x0

    const/16 v6, 0x32

    invoke-static {v4, v1, v5, v6}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1fd
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_257

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lng/e;

    invoke-virtual/range {v24 .. v24}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v25, v5

    check-cast v25, Lsh/h;

    invoke-virtual {v4}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v26

    invoke-virtual {v4}, Lng/e;->q()Lah/m1;

    move-result-object v5

    iget-object v5, v5, Lah/m1;->s:Ljava/lang/Boolean;

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    xor-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v2}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v37

    new-instance v6, Lah/k4;

    invoke-direct {v6, v4, v3}, Lah/k4;-><init>(Ljava/lang/Object;I)V

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v36

    new-instance v5, Ldh/h;

    const/4 v15, 0x7

    invoke-direct {v5, v4, v15}, Ldh/h;-><init>(Ljava/lang/Object;I)V

    const v42, 0xf3fa

    const/16 v27, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    move-object/from16 v41, v5

    move-object/from16 v28, v6

    invoke-static/range {v25 .. v42}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_1fd

    :cond_257
    :goto_257
    invoke-virtual/range {v24 .. v24}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lsh/h;

    iget-object v0, v0, Loh/n1;->a:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method
