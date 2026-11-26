###### Class ah.r2 (ah.r2)
.class public final synthetic Lah/r2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/r2;->a:I

    iput-object p1, p0, Lah/r2;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lth/h;Ljava/lang/Object;)V
    .registers 3

    const/16 p1, 0x11

    iput p1, p0, Lah/r2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lah/r2;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 30

    move-object/from16 v0, p0

    iget v1, v0, Lah/r2;->a:I

    const/4 v2, 0x0

    const/4 v3, 0x4

    const-wide/16 v4, 0x0

    const/4 v6, -0x1

    const/16 v7, 0xa

    const/4 v8, 0x1

    const/4 v9, 0x0

    iget-object v10, v0, Lah/r2;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_30a

    check-cast v10, Lwh/k0;

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lwh/k0$e;

    invoke-direct {v3, v10}, Lwh/k0$e;-><init>(Lwh/k0;)V

    cmp-long v6, v1, v4

    if-gtz v6, :cond_33

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3e

    :cond_33
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_3e
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_41
    check-cast v10, Lvh/r0;

    new-instance v1, Lsh/x;

    iget-object v2, v10, Lvh/r0;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v2, Lag/a;

    invoke-direct {v2, v7, v10, v1}, Lag/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_55
    check-cast v10, Lkg/k;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :cond_6e

    new-instance v1, Lsh/x;

    iget-object v2, v10, Lkg/k;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v2, Lah/b5;

    const/16 v3, 0xc

    invoke-direct {v2, v3, v10, v1}, Lah/b5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    :cond_6e
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_71
    check-cast v10, Lng/e;

    iget-object v1, v10, Lng/e;->a:Ljava/lang/String;

    invoke-static {v1}, Lth/h;->g(Ljava/lang/String;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_7b
    check-cast v10, Lsh/q1;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->d:Lah/p2;

    iget-object v4, v10, Lsh/q1;->e:Lnh/u;

    iget-object v5, v4, Lnh/u;->b:Lng/e;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v5, v3}, Lah/p2;->n(Lng/e;Ljava/lang/Integer;)V

    iget-object v2, v4, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v4}, Lnh/u;->g()Z

    move-result v3

    iget-object v5, v4, Lnh/u;->b:Lng/e;

    iget-object v6, v4, Lnh/u;->d:Lng/h;

    sget-object v7, Lag/g0;->c:Lcc/n;

    new-instance v7, Lnh/r;

    invoke-direct {v7, v6, v5, v3, v2}, Lnh/r;-><init>(Lng/h;Lng/e;ZLandroid/app/Activity;)V

    invoke-static {v1, v7}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    iget-object v1, v4, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_ae
    check-cast v10, Landroidx/appcompat/app/w;

    const v1, 0x7f0a05a1

    invoke-virtual {v10, v1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v1

    return-object v1

    :pswitch_b8
    check-cast v10, Lqh/a;

    iget-object v1, v10, Lqh/a;->c:Lmg/s;

    sget-object v2, Log/a0;->a:Log/a0;

    const-wide v2, 0x790600000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v2

    invoke-virtual {v1, v2}, Lmg/s;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_d3
    check-cast v10, Loh/k4;

    new-instance v11, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13011d

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x6

    invoke-direct {v11, v1, v9, v2}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v1, 0x7f130535

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    sget-object v1, Lkg/g3;->y4:Lkg/g3;

    invoke-virtual {v1, v8}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    const-string v3, "yes"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v22

    new-instance v2, Lah/v2;

    const/16 v3, 0x8

    invoke-direct {v2, v10, v3}, Lah/v2;-><init>(Ljava/lang/Object;I)V

    const v28, 0xfbfe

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

    const/16 v26, 0x0

    move-object/from16 v27, v2

    invoke-static/range {v11 .. v28}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f13004d

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v8}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    const-string v3, "auto"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v22

    new-instance v2, Lch/f;

    invoke-direct {v2, v10, v7}, Lch/f;-><init>(Ljava/lang/Object;I)V

    move-object/from16 v27, v2

    invoke-static/range {v11 .. v28}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f13039e

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v8}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    const-string v2, "no"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v22

    new-instance v1, Ldh/h;

    invoke-direct {v1, v10, v7}, Ldh/h;-><init>(Ljava/lang/Object;I)V

    move-object/from16 v27, v1

    invoke-static/range {v11 .. v28}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    iget-object v1, v10, Loh/k4;->a:Loh/d4;

    invoke-virtual {v1}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v11, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_17b
    check-cast v10, Ljh/j;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->h:Lah/d5;

    new-instance v2, Lah/r4;

    invoke-direct {v2, v10, v3}, Lah/r4;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v2}, Lah/d5;->I(Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_18f
    check-cast v10, Log/a0$a;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->e:Lah/i0;

    invoke-virtual {v3, v10}, Lah/i0;->o(Log/a0$a;)V

    sget-object v3, Lah/e2;->h:Lah/d5;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Lah/l4;

    invoke-direct {v4, v2, v3, v10}, Lah/l4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1, v4}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    sget-object v1, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Llh/m;

    invoke-direct {v1, v10}, Llh/m;-><init>(Log/a0$a;)V

    invoke-static {v1}, Lah/d1;->b(Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1b5
    check-cast v10, Loh/s2;

    invoke-virtual {v10}, Loh/s2;->Z()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1bd
    check-cast v10, Lng/c;

    new-instance v1, Lcc/j;

    invoke-direct {v1, v10, v9}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :pswitch_1c5
    check-cast v10, Lng/e;

    invoke-virtual {v10}, Lng/e;->q()Lah/m1;

    move-result-object v1

    iget-object v2, v1, Lah/m1;->j:Ljava/lang/Boolean;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d6

    goto :goto_1f8

    :cond_1d6
    const-string v2, "p_k"

    invoke-virtual {v10, v2}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1e3

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, v1, Lah/m1;->j:Ljava/lang/Boolean;

    goto :goto_1e5

    :cond_1e3
    iput-object v9, v1, Lah/m1;->j:Ljava/lang/Boolean;

    :goto_1e5
    sget-object v1, Lcc/r;->a:Lcc/r;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v1, v1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v1}, Lah/v1$a;->a()V

    :goto_1f8
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1fb
    check-cast v10, Lnh/f0;

    iget-object v1, v10, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070547

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_210
    check-cast v10, Lnh/u;

    new-instance v1, Lnh/u$b;

    iget-object v2, v10, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-direct {v1, v2}, Lnh/u$b;-><init>(Landroid/app/Activity;)V

    return-object v1

    :pswitch_21a
    check-cast v10, Lmg/h;

    iget-object v1, v10, Lmg/h;->a:Landroid/app/Activity;

    new-instance v2, Lmg/n;

    const/4 v7, 0x0

    const/16 v8, 0x33

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x1

    invoke-direct/range {v2 .. v8}, Lmg/n;-><init>(ZZZZZI)V

    invoke-virtual {v10, v1, v2}, Lmg/h;->b(Landroid/app/Activity;Lmg/n;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_230
    check-cast v10, Lkotlin/jvm/internal/w;

    iget-boolean v1, v10, Lkotlin/jvm/internal/w;->a:Z

    xor-int/2addr v1, v8

    iput-boolean v1, v10, Lkotlin/jvm/internal/w;->a:Z

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_23a
    check-cast v10, Lstudio/scillarium/ottnavigator/i;

    iget-object v1, v10, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v1, :cond_243

    move-object v9, v1

    :cond_243
    iget-object v1, v9, Lstudio/scillarium/ottnavigator/f$a;->a:Ljava/lang/String;

    return-object v1

    :pswitch_246
    check-cast v10, Lstudio/scillarium/ottnavigator/PlayerActivity;

    new-instance v1, Llh/v;

    iget-object v2, v10, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v2, :cond_24f

    move-object v9, v2

    :cond_24f
    invoke-direct {v1, v9, v10}, Llh/v;-><init>(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V

    return-object v1

    :pswitch_253
    check-cast v10, Ljava/util/ArrayList;

    sget-object v1, Log/a0;->c:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_262
    :goto_262
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_27f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Log/a0$a;

    iget-object v5, v5, Log/a0$a;->l:Log/v;

    if-eqz v5, :cond_274

    goto :goto_275

    :cond_274
    move-object v5, v9

    :goto_275
    invoke-virtual {v5}, Log/v;->a()Z

    move-result v5

    if-nez v5, :cond_262

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_262

    :cond_27f
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v3}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_28d
    if-ge v5, v4, :cond_2a1

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Log/a0$a;

    iget v6, v6, Log/a0$a;->a:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_28d

    :cond_2a1
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v1

    :cond_2aa
    :goto_2aa
    if-ge v2, v1, :cond_2be

    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    check-cast v4, Lhh/z;

    iget-object v4, v4, Lhh/z;->c:Ljava/util/List;

    if-eqz v4, :cond_2aa

    check-cast v4, Ljava/util/Collection;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    goto :goto_2aa

    :cond_2be
    return-object v3

    :pswitch_2bf
    check-cast v10, Lpc/a;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Lah/v1;->l()V

    new-instance v1, Lah/e;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Lah/e;-><init>(I)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    sget-object v1, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Lah/f;

    invoke-direct {v1, v8}, Lah/f;-><init>(I)V

    invoke-static {v1}, Lah/d1;->b(Lpc/l;)V

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lah/b3$l;

    invoke-direct {v3, v10}, Lah/b3$l;-><init>(Lpc/a;)V

    cmp-long v6, v1, v4

    if-gtz v6, :cond_2fb

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_306

    :cond_2fb
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_306
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_30a
    .packed-switch 0x0
        :pswitch_2bf
        :pswitch_253
        :pswitch_246
        :pswitch_23a
        :pswitch_230
        :pswitch_21a
        :pswitch_210
        :pswitch_1fb
        :pswitch_1c5
        :pswitch_1bd
        :pswitch_1b5
        :pswitch_18f
        :pswitch_17b
        :pswitch_d3
        :pswitch_b8
        :pswitch_ae
        :pswitch_7b
        :pswitch_71
        :pswitch_55
        :pswitch_41
    .end packed-switch
.end method
