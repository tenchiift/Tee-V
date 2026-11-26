###### Class jg.p (jg.p)
.class public final synthetic Ljg/p;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Llh/b;


# direct methods
.method public synthetic constructor <init>(Llh/b;I)V
    .registers 3

    iput p2, p0, Ljg/p;->a:I

    iput-object p1, p0, Ljg/p;->b:Llh/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 32

    move-object/from16 v0, p0

    move/from16 v1, p2

    iget v2, v0, Ljg/p;->a:I

    iget-object v3, v0, Ljg/p;->b:Llh/b;

    const/4 v4, 0x1

    const/4 v5, 0x0

    packed-switch v2, :pswitch_data_192

    check-cast v3, Loh/d4;

    invoke-virtual/range {p3 .. p3}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result v2

    if-eqz v2, :cond_17

    goto/16 :goto_115

    :cond_17
    invoke-virtual/range {p3 .. p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_115

    invoke-virtual/range {p3 .. p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    const/4 v6, 0x2

    if-lt v2, v6, :cond_2e

    const/16 v2, 0x13

    if-eq v1, v2, :cond_115

    const/16 v2, 0x14

    if-eq v1, v2, :cond_115

    goto/16 :goto_163

    :cond_2e
    invoke-virtual/range {p3 .. p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    const/16 v7, 0x16

    const/16 v8, 0x15

    const/4 v9, 0x0

    if-ne v2, v4, :cond_117

    sget-object v2, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v2, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6d

    iget-object v1, v3, Loh/d4;->f0:Lmh/p;

    if-nez v1, :cond_4a

    move-object v1, v9

    :cond_4a
    invoke-virtual {v1}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Ljh/j;

    if-eqz v11, :cond_163

    invoke-virtual {v3}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v10

    iget-object v1, v3, Loh/d4;->l0:Ljh/j;

    if-nez v1, :cond_5d

    move-object v12, v9

    goto :goto_5e

    :cond_5d
    move-object v12, v1

    :goto_5e
    new-instance v14, Lah/u1;

    const/16 v1, 0xa

    invoke-direct {v14, v3, v1}, Lah/u1;-><init>(Ljava/lang/Object;I)V

    const/16 v15, 0x8

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Loh/u3;->b(Landroid/app/Activity;Ljh/j;Ljh/j;ZLpc/a;I)V

    goto/16 :goto_163

    :cond_6d
    if-eq v1, v8, :cond_71

    if-ne v1, v7, :cond_115

    :cond_71
    iget-object v1, v3, Loh/d4;->l0:Ljh/j;

    if-nez v1, :cond_76

    move-object v1, v9

    :cond_76
    iget-object v1, v1, Ljh/j;->a:Ljh/j;

    if-eqz v1, :cond_115

    new-instance v10, Lsh/h;

    iget-object v2, v1, Ljh/j;->c:Lfg/c;

    iget-object v2, v2, Lfg/c;->a:Ljava/lang/String;

    invoke-direct {v10, v2, v9, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-virtual {v1}, Ljh/j;->d()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2, v9, v6}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    iget-object v1, v1, Ljh/j;->d:Lag/y;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_95
    :goto_95
    move-object v6, v1

    check-cast v6, Lag/y$a;

    invoke-virtual {v6}, Lag/y$a;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_c1

    invoke-virtual {v6}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljh/j;

    iget-object v8, v7, Ljh/j;->d:Lag/y;

    invoke-virtual {v8}, Lag/y;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_ae

    goto :goto_bd

    :cond_ae
    iget-object v7, v7, Ljh/j;->b:Lng/j;

    iget-boolean v8, v7, Lng/j;->a:Z

    if-eqz v8, :cond_b5

    goto :goto_bd

    :cond_b5
    sget-object v8, Lng/j;->f:Lng/j;

    if-eq v7, v8, :cond_bd

    sget-object v8, Lng/j;->d:Lng/j;

    if-ne v7, v8, :cond_95

    :cond_bd
    :goto_bd
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_95

    :cond_c1
    new-instance v1, Loh/f1;

    invoke-direct {v1, v4}, Loh/f1;-><init>(I)V

    invoke-static {v2, v1}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljh/j;

    iget-object v4, v2, Ljh/j;->c:Lfg/c;

    iget-object v11, v4, Lfg/c;->a:Ljava/lang/String;

    iget-object v4, v3, Loh/d4;->l0:Ljh/j;

    if-nez v4, :cond_e5

    move-object v4, v9

    :cond_e5
    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v22

    new-instance v4, Log/h0;

    const/4 v6, 0x5

    invoke-direct {v4, v6, v3, v2}, Log/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v27, 0xf7fe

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

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v4

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_d0

    :cond_10e
    invoke-virtual {v3}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v10, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    :cond_115
    :goto_115
    const/4 v4, 0x0

    goto :goto_163

    :cond_117
    sget-object v2, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_127

    invoke-virtual/range {p3 .. p3}, Landroid/view/KeyEvent;->startTracking()V

    goto :goto_115

    :cond_127
    if-eq v1, v8, :cond_15f

    if-ne v1, v7, :cond_12c

    goto :goto_15f

    :cond_12c
    const/16 v2, 0x52

    if-ne v1, v2, :cond_157

    iget-object v1, v3, Loh/d4;->f0:Lmh/p;

    if-nez v1, :cond_135

    move-object v1, v9

    :cond_135
    invoke-virtual {v1}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Ljh/j;

    if-eqz v11, :cond_163

    invoke-virtual {v3}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v10

    iget-object v1, v3, Loh/d4;->l0:Ljh/j;

    if-nez v1, :cond_148

    move-object v12, v9

    goto :goto_149

    :cond_148
    move-object v12, v1

    :goto_149
    new-instance v14, Lah/l5;

    const/16 v1, 0xe

    invoke-direct {v14, v3, v1}, Lah/l5;-><init>(Ljava/lang/Object;I)V

    const/16 v15, 0x8

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Loh/u3;->b(Landroid/app/Activity;Ljh/j;Ljh/j;ZLpc/a;I)V

    goto :goto_163

    :cond_157
    const/4 v2, 0x7

    if-gt v2, v1, :cond_115

    const/16 v2, 0x11

    if-ge v1, v2, :cond_115

    goto :goto_163

    :cond_15f
    :goto_15f
    invoke-virtual/range {p3 .. p3}, Landroid/view/KeyEvent;->startTracking()V

    goto :goto_115

    :cond_163
    :goto_163
    return v4

    :pswitch_164
    check-cast v3, Lstudio/scillarium/ottnavigator/c;

    sget-object v2, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    sget-object v2, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18f

    invoke-virtual/range {p3 .. p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_18f

    invoke-virtual/range {p3 .. p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    if-ne v1, v4, :cond_18f

    sget-object v1, Lah/x3;->a:Lcc/n;

    invoke-virtual {v3}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    new-instance v2, Ljg/s;

    invoke-direct {v2, v3, v5}, Ljg/s;-><init>(Lstudio/scillarium/ottnavigator/c;I)V

    invoke-static {v1, v2}, Lah/x3;->f(Landroid/app/Activity;Lpc/a;)V

    goto :goto_190

    :cond_18f
    const/4 v4, 0x0

    :goto_190
    return v4

    nop

    :pswitch_data_192
    .packed-switch 0x0
        :pswitch_164
    .end packed-switch
.end method
