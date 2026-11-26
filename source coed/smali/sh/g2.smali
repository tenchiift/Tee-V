###### Class sh.g2 (sh.g2)
.class public final Lsh/g2;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lpc/a;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/g2;->a:Landroid/app/Activity;

    iput-object p2, p0, Lsh/g2;->b:Lpc/a;

    invoke-virtual {p0}, Lsh/g2;->a()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 29

    move-object/from16 v0, p0

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    iget-object v2, v0, Lsh/g2;->a:Landroid/app/Activity;

    const/4 v3, 0x0

    if-nez v1, :cond_1a

    sget-boolean v1, Lvh/m1;->a:Z

    const v1, 0x7f1301de

    invoke-static {v1, v2, v3}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    return-void

    :cond_1a
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    const/16 v4, 0x33

    const/4 v5, 0x0

    invoke-static {v1, v3, v5, v4}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v1

    sget-object v4, Lah/e2;->d:Lah/p2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->f()[I

    move-result-object v4

    new-instance v6, Lsh/h;

    const v7, 0x7f130331

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x6

    invoke-direct {v6, v7, v3, v8}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v7, 0x7f130332

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    const v10, 0x7f13005c

    invoke-virtual {v9, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    sget-object v11, Log/a0;->c:Ljava/util/List;

    move-object v12, v11

    check-cast v12, Ljava/lang/Iterable;

    new-instance v11, Llh/m;

    const/4 v13, 0x7

    invoke-direct {v11, v13}, Llh/m;-><init>(I)V

    const/16 v17, 0x1e

    const/4 v14, 0x7

    const-string v13, " + "

    const/4 v15, 0x7

    const/4 v14, 0x0

    const/16 v16, 0x7

    const/4 v15, 0x0

    move-object/from16 v16, v11

    const/4 v11, 0x7

    invoke-static/range {v12 .. v17}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " "

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "\n"

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/16 v12, 0x6bc

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    array-length v12, v4

    if-nez v12, :cond_a2

    sget-object v12, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    move-object/from16 v17, v12

    goto :goto_a4

    :cond_a2
    move-object/from16 v17, v3

    :goto_a4
    new-instance v12, Lch/f;

    const/16 v14, 0xf

    invoke-direct {v12, v0, v14}, Lch/f;-><init>(Ljava/lang/Object;I)V

    const v23, 0xfbbc

    move-object v14, v8

    move-object v8, v9

    const/4 v9, 0x0

    const v15, 0x7f13005c

    const/4 v10, 0x0

    const/16 v16, 0x7

    const/4 v11, 0x0

    move-object/from16 v22, v12

    const/4 v12, 0x0

    move-object/from16 v18, v14

    const/4 v14, 0x0

    const v19, 0x7f13005c

    const/4 v15, 0x0

    const/16 v20, 0x7

    const/16 v16, 0x0

    move-object/from16 v21, v18

    const/16 v18, 0x0

    const v24, 0x7f13005c

    const/16 v19, 0x0

    const/16 v25, 0x7

    const/16 v20, 0x0

    move-object/from16 v26, v21

    const/16 v21, 0x0

    move-object/from16 v27, v3

    move-object/from16 v5, v26

    const v3, 0x7f13005c

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v7, Log/a0;->c:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x2

    if-le v7, v8, :cond_130

    const v7, 0x7f130334

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    invoke-virtual {v9, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/16 v9, 0x484

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    new-instance v9, Ldh/g;

    const/16 v10, 0xe

    invoke-direct {v9, v0, v10}, Ldh/g;-><init>(Ljava/lang/Object;I)V

    const v23, 0xffbe

    const/4 v10, 0x2

    const/4 v8, 0x0

    move-object/from16 v22, v9

    const/4 v9, 0x0

    const/4 v11, 0x2

    const/4 v10, 0x0

    const/4 v12, 0x2

    const/4 v11, 0x0

    const/4 v14, 0x2

    const/4 v12, 0x0

    const/4 v15, 0x2

    const/4 v14, 0x0

    const/16 v16, 0x2

    const/4 v15, 0x0

    const/16 v17, 0x2

    const/16 v16, 0x0

    const/16 v18, 0x2

    const/16 v17, 0x0

    const/16 v19, 0x2

    const/16 v18, 0x0

    const/16 v20, 0x2

    const/16 v19, 0x0

    const/16 v21, 0x2

    const/16 v20, 0x0

    const/16 v26, 0x2

    const/16 v21, 0x0

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_130
    sget-object v7, Log/a0;->c:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v26

    :goto_136
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1b4

    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Log/a0$a;

    iget-object v8, v7, Log/a0$a;->d:Ljava/lang/String;

    iget v9, v7, Log/a0$a;->a:I

    invoke-static {v9, v4}, Ldc/k;->s(I[I)Z

    move-result v9

    move-object v10, v1

    check-cast v10, Ljava/lang/Iterable;

    instance-of v11, v10, Ljava/util/Collection;

    if-eqz v11, :cond_15c

    move-object v11, v10

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_15c

    const/4 v11, 0x0

    goto :goto_17c

    :cond_15c
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const/4 v11, 0x0

    :cond_161
    :goto_161
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_17c

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lng/e;

    iget v12, v12, Lng/e;->m:I

    iget v13, v7, Log/a0$a;->a:I

    if-ne v12, v13, :cond_161

    add-int/lit8 v11, v11, 0x1

    if-ltz v11, :cond_178

    goto :goto_161

    :cond_178
    invoke-static {}, Ldc/l;->M()V

    throw v27

    :cond_17c
    :goto_17c
    sget-object v10, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    invoke-virtual {v10, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v11, v5, v10}, Landroidx/appcompat/widget/z;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    new-instance v9, Ljg/p0;

    const/4 v11, 0x7

    invoke-direct {v9, v11, v7, v0}, Ljg/p0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v23, 0xfbfc

    move-object/from16 v22, v9

    const/4 v9, 0x0

    move-object v7, v8

    move-object v8, v10

    const/4 v10, 0x0

    const/16 v16, 0x7

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v25, 0x7

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_136

    :cond_1b4
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v3, 0x7f130336

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Lsh/h;->i(Ljava/lang/String;)V

    const v1, 0x7f130330

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    sget-object v1, Lkg/f3;->d:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->a()Z

    move-result v1

    new-instance v9, Lsh/t1;

    const/4 v10, 0x2

    invoke-direct {v9, v10}, Lsh/t1;-><init>(I)V

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    new-instance v1, Lah/a3;

    const/16 v3, 0x10

    invoke-direct {v1, v3}, Lah/a3;-><init>(I)V

    const v23, 0xfbfa

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v22, v1

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-boolean v1, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v1, :cond_243

    sget-object v1, Lkg/g3;->S2:Lkg/g3;

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Lkg/g3;->l(Z)Z

    move-result v5

    if-eqz v5, :cond_243

    const v5, 0x7f130333

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v4}, Lkg/g3;->l(Z)Z

    move-result v1

    new-instance v9, Lch/j;

    const/4 v4, 0x5

    invoke-direct {v9, v0, v4}, Lch/j;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    new-instance v1, Lah/r1;

    invoke-direct {v1, v3}, Lah/r1;-><init>(I)V

    const v23, 0xfbfa

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v22, v1

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_243
    invoke-virtual {v6, v2}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method
