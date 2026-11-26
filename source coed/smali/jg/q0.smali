###### Class jg.q0 (jg.q0)
.class public final synthetic Ljg/q0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Ljg/q0;->a:I

    iput-object p2, p0, Ljg/q0;->b:Ljava/lang/Object;

    iput-object p3, p0, Ljg/q0;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 29

    move-object/from16 v0, p0

    iget v1, v0, Ljg/q0;->a:I

    const/4 v2, 0x0

    const/4 v4, 0x2

    const/16 v5, 0xe

    const/4 v6, 0x0

    const/4 v7, 0x1

    iget-object v8, v0, Ljg/q0;->c:Ljava/lang/Object;

    iget-object v9, v0, Ljg/q0;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_306

    check-cast v9, Lwh/t0;

    check-cast v8, Lwh/e;

    iget-object v1, v8, Lwh/e;->a:Landroid/app/Activity;

    iget-boolean v2, v9, Lwh/t0;->d:Z

    sget-object v3, Lxa/j;->a:[Ljava/lang/String;

    if-eqz v2, :cond_3e

    sget-boolean v2, Lvh/m1;->a:Z

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v4, 0x7f13001d

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x7d400000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v3, 0x1388

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    goto :goto_70

    :cond_3e
    sget-object v2, Lwh/p0;->a:Lwh/s0;

    if-eqz v2, :cond_44

    move-object v4, v2

    goto :goto_45

    :cond_44
    move-object v4, v6

    :goto_45
    iget-object v4, v4, Lwh/s0;->d:Lah/j;

    if-eqz v4, :cond_4f

    invoke-virtual {v4, v1}, Lah/j;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_72

    :cond_4f
    if-eqz v2, :cond_52

    goto :goto_53

    :cond_52
    move-object v2, v6

    :goto_53
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v2, Lvh/m1;->a:Z

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v4, 0x7f1303a7

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x7e400000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v1, v2, v6}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :goto_70
    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_72
    return-object v1

    :pswitch_73
    check-cast v9, Lvh/r0;

    check-cast v8, Lag/a0;

    iget-object v1, v9, Lvh/r0;->a:Landroid/app/Activity;

    iget-object v2, v9, Lvh/r0;->b:Log/a0$a;

    iget-object v2, v2, Log/a0$a;->d:Ljava/lang/String;

    new-instance v3, Lah/i4;

    invoke-direct {v3, v9, v5}, Lah/i4;-><init>(Ljava/lang/Object;I)V

    new-instance v5, Lah/f1;

    invoke-direct {v5, v9, v4}, Lah/f1;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v8, v2, v3, v5}, Lhh/f0;->a(Landroid/app/Activity;Lag/a0;Ljava/lang/String;Lpc/a;Lpc/p;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_8d
    check-cast v9, Lsh/g4;

    iget-object v1, v9, Lsh/g4;->l:Lcc/n;

    move-object v11, v8

    check-cast v11, Landroid/app/Activity;

    iget-object v2, v9, Lsh/d;->b:Lsh/w4;

    if-eqz v2, :cond_99

    goto :goto_9a

    :cond_99
    move-object v2, v6

    :goto_9a
    const v4, 0x7f0a1297

    invoke-virtual {v2, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    sget-object v4, Lkg/g3;->f4:Lkg/g3;

    invoke-virtual {v4, v7}, Lkg/g3;->t(Z)J

    move-result-wide v12

    long-to-int v4, v12

    int-to-float v4, v4

    const/high16 v8, 0x42c80000    # 100.0f

    div-float/2addr v4, v8

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float/2addr v8, v4

    invoke-virtual {v2, v8}, Landroid/view/View;->setAlpha(F)V

    new-instance v2, Lkotlin/jvm/internal/w;

    invoke-direct {v2}, Lkotlin/jvm/internal/w;-><init>()V

    new-instance v4, Lkotlin/jvm/internal/a0;

    invoke-direct {v4}, Lkotlin/jvm/internal/a0;-><init>()V

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_141

    new-instance v8, Lah/p1;

    invoke-direct {v8, v2, v5}, Lah/p1;-><init>(Ljava/lang/Object;I)V

    iget-object v5, v9, Lsh/d;->b:Lsh/w4;

    if-eqz v5, :cond_d2

    goto :goto_d3

    :cond_d2
    move-object v5, v6

    :goto_d3
    const v10, 0x7f0a12a0

    invoke-virtual {v5, v10}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    move-object v12, v5

    check-cast v12, Landroidx/recyclerview/widget/RecyclerView;

    iget-object v5, v9, Lsh/d;->b:Lsh/w4;

    if-eqz v5, :cond_e2

    goto :goto_e3

    :cond_e2
    move-object v5, v6

    :goto_e3
    const v10, 0x7f0a1298    # 1.8353E38f

    invoke-virtual {v5, v10}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    move-object v13, v5

    check-cast v13, Landroid/widget/TextView;

    iget-object v5, v9, Lsh/d;->b:Lsh/w4;

    if-eqz v5, :cond_f2

    goto :goto_f3

    :cond_f2
    move-object v5, v6

    :goto_f3
    const v10, 0x7f0a12a1

    invoke-virtual {v5, v10}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    move-object v14, v5

    check-cast v14, Landroid/widget/FrameLayout;

    iget-object v5, v9, Lsh/d;->b:Lsh/w4;

    if-eqz v5, :cond_102

    goto :goto_103

    :cond_102
    move-object v5, v6

    :goto_103
    const v10, 0x7f0a1299

    invoke-virtual {v5, v10}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v15

    iget-object v5, v9, Lsh/d;->b:Lsh/w4;

    if-eqz v5, :cond_10f

    goto :goto_110

    :cond_10f
    move-object v5, v6

    :goto_110
    const v10, 0x7f0a0a25

    invoke-virtual {v5, v10}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_122

    new-instance v10, Lcom/google/android/material/datepicker/p;

    const/4 v6, 0x5

    invoke-direct {v10, v9, v6}, Lcom/google/android/material/datepicker/p;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v5, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_122
    new-instance v10, Loh/p3;

    invoke-virtual {v9, v11}, Lsh/g4;->o(Landroid/app/Activity;)Lng/c;

    move-result-object v16

    new-instance v5, Loh/q;

    invoke-direct {v5, v8, v9, v7}, Loh/q;-><init>(Lpc/a;Ljava/lang/Object;I)V

    new-instance v6, Lsh/d4;

    invoke-direct {v6, v8, v9}, Lsh/d4;-><init>(Lah/p1;Lsh/g4;)V

    new-instance v8, Ljg/t;

    invoke-direct {v8, v11, v7}, Ljg/t;-><init>(Landroid/app/Activity;I)V

    move-object/from16 v17, v5

    move-object/from16 v18, v6

    move-object/from16 v19, v8

    invoke-direct/range {v10 .. v19}, Loh/p3;-><init>(Landroid/app/Activity;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/FrameLayout;Landroid/view/View;Lng/c;Loh/q;Lsh/d4;Ljg/t;)V

    goto :goto_176

    :cond_141
    new-instance v12, Luh/i;

    iget-object v5, v9, Lsh/d;->b:Lsh/w4;

    if-eqz v5, :cond_148

    goto :goto_149

    :cond_148
    const/4 v5, 0x0

    :goto_149
    invoke-direct {v12, v5}, Luh/i;-><init>(Lsh/w4;)V

    iget-boolean v13, v9, Lsh/g4;->e:Z

    invoke-virtual {v9, v11}, Lsh/g4;->o(Landroid/app/Activity;)Lng/c;

    move-result-object v15

    iget-object v14, v9, Lsh/g4;->g:Lng/e;

    iget-boolean v5, v9, Lsh/g4;->k:Z

    new-instance v10, Luh/g;

    new-instance v6, Lsh/e4;

    invoke-direct {v6, v2, v9}, Lsh/e4;-><init>(Lkotlin/jvm/internal/w;Lsh/g4;)V

    new-instance v8, Lhh/q;

    invoke-direct {v8, v7, v2, v9}, Lhh/q;-><init>(ILjava/io/Serializable;Ljava/lang/Object;)V

    new-instance v7, Lah/s4;

    const/16 v3, 0x8

    invoke-direct {v7, v11, v3}, Lah/s4;-><init>(Ljava/lang/Object;I)V

    move/from16 v19, v5

    move-object/from16 v16, v6

    move-object/from16 v18, v7

    move-object/from16 v17, v8

    invoke-direct/range {v10 .. v19}, Luh/g;-><init>(Landroid/app/Activity;Luh/i;ZLng/e;Lng/c;Lsh/e4;Lhh/q;Lah/s4;Z)V

    iput-object v10, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :goto_176
    iget-boolean v3, v9, Lsh/g4;->e:Z

    if-nez v3, :cond_1aa

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_1aa

    iget-object v1, v9, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_18b

    goto :goto_18c

    :cond_18b
    const/4 v1, 0x0

    :goto_18c
    new-instance v3, Ldc/a;

    const/4 v5, 0x6

    invoke-direct {v3, v4, v5}, Ldc/a;-><init>(Ljava/lang/Object;I)V

    iget-object v4, v1, Lsh/w4;->a:Landroid/app/Activity;

    instance-of v5, v4, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    if-eqz v5, :cond_19b

    check-cast v4, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    goto :goto_19c

    :cond_19b
    const/4 v4, 0x0

    :goto_19c
    if-eqz v4, :cond_1a7

    iget v5, v1, Lsh/w4;->b:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->n(Ljava/lang/String;Lpc/l;)V

    :cond_1a7
    const/4 v3, 0x1

    iput-boolean v3, v1, Lsh/w4;->d:Z

    :cond_1aa
    iget-object v1, v9, Lsh/g4;->j:Lpc/a;

    if-eqz v1, :cond_1bc

    iget-object v1, v9, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_1b3

    goto :goto_1b4

    :cond_1b3
    const/4 v1, 0x0

    :goto_1b4
    new-instance v3, Lsh/f4;

    invoke-direct {v3, v2, v9}, Lsh/f4;-><init>(Lkotlin/jvm/internal/w;Lsh/g4;)V

    invoke-virtual {v1, v3}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    :cond_1bc
    iget-object v1, v9, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_1c2

    move-object v6, v1

    goto :goto_1c3

    :cond_1c2
    const/4 v6, 0x0

    :goto_1c3
    invoke-virtual {v6}, Lsh/w4;->show()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1c9
    check-cast v9, Lsh/a3;

    check-cast v8, Landroid/view/View;

    sget-object v1, Lcg/l;->i:Lcg/l;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x0

    invoke-static {v1, v3}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v1

    if-eqz v1, :cond_22d

    iget-object v1, v1, Lcg/w;->c:Ljava/util/Map;

    const-string v4, "list"

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_22d

    const-string v4, "^"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x6

    invoke-static {v1, v4, v2, v5}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1fb

    move-object v6, v1

    goto :goto_1fc

    :cond_1fb
    move-object v6, v3

    :goto_1fc
    if-eqz v6, :cond_22d

    iput-object v6, v9, Lsh/a3;->k:Ljava/util/List;

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lsh/a3$b;

    invoke-direct {v3, v8}, Lsh/a3$b;-><init>(Landroid/view/View;)V

    const-wide/16 v4, 0x0

    cmp-long v6, v1, v4

    if-gtz v6, :cond_222

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_22d

    :cond_222
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_22d
    :goto_22d
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_230
    check-cast v9, Llh/v;

    check-cast v8, Lsh/q1;

    new-instance v1, Lsh/w0;

    invoke-direct {v1, v8, v4}, Lsh/w0;-><init>(Lsh/q1;I)V

    sget-object v2, Lkg/g3;->S1:Lkg/g3;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    new-instance v10, Lsh/h;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f13049e

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lah/c5;

    const/4 v5, 0x4

    invoke-direct {v4, v1, v5}, Lah/c5;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v10, v3, v4, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lkg/g3;->q:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_26d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2c7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-nez v3, :cond_28f

    const-string v3, ""

    :goto_28d
    move-object v11, v3

    goto :goto_29a

    :cond_28f
    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_28d

    :goto_29a
    invoke-static {v2, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v21

    new-instance v3, Lag/a;

    const/4 v5, 0x3

    invoke-direct {v3, v5, v4, v9}, Lag/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v27, 0xfbfe

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v3

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_26d

    :cond_2c7
    iget-object v1, v9, Llh/v;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v10, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2cf
    check-cast v9, Loh/p1;

    check-cast v8, Ljh/j;

    invoke-virtual {v9, v8, v2}, Loh/p1;->W(Ljh/j;Z)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2d9
    check-cast v9, Lnh/a0$a;

    check-cast v8, Lnh/x;

    invoke-static {v9, v8}, Lnh/a0;->a(Lnh/a0$a;Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2e3
    check-cast v9, Lnh/l;

    check-cast v8, Ljava/lang/String;

    iget-object v1, v9, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v1, v8}, Lstudio/scillarium/ottnavigator/PlayerActivity;->s(Ljava/lang/String;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2ef
    check-cast v9, Lpc/l;

    check-cast v8, Lng/c;

    invoke-interface {v9, v8}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2f9
    check-cast v9, Lstudio/scillarium/ottnavigator/StudioActivity;

    check-cast v8, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    sget v1, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    invoke-virtual {v9, v8}, Lstudio/scillarium/ottnavigator/StudioActivity;->q(Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_306
    .packed-switch 0x0
        :pswitch_2f9
        :pswitch_2ef
        :pswitch_2e3
        :pswitch_2d9
        :pswitch_2cf
        :pswitch_230
        :pswitch_1c9
        :pswitch_8d
        :pswitch_73
    .end packed-switch
.end method

###### Class sh.f4 (sh.f4)
.class public final synthetic Lsh/f4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic a:Lkotlin/jvm/internal/w;

.field public final synthetic b:Lsh/g4;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/w;Lsh/g4;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/f4;->a:Lkotlin/jvm/internal/w;

    iput-object p2, p0, Lsh/f4;->b:Lsh/g4;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 2

    iget-object p1, p0, Lsh/f4;->a:Lkotlin/jvm/internal/w;

    iget-boolean p1, p1, Lkotlin/jvm/internal/w;->a:Z

    if-nez p1, :cond_d

    iget-object p1, p0, Lsh/f4;->b:Lsh/g4;

    iget-object p1, p1, Lsh/g4;->j:Lpc/a;

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_d
    return-void
.end method
