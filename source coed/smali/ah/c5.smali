###### Class ah.c5 (ah.c5)
.class public final synthetic Lah/c5;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/c5;->a:I

    iput-object p1, p0, Lah/c5;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 15

    iget v0, p0, Lah/c5;->a:I

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const/4 v4, -0x1

    const/4 v5, 0x5

    const/4 v6, 0x1

    const/4 v7, 0x0

    packed-switch v0, :pswitch_data_27a

    iget-object v0, p0, Lah/c5;->b:Ljava/lang/Object;

    check-cast v0, Lwh/e;

    invoke-virtual {v0}, Lwh/e;->b()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_16
    iget-object v0, p0, Lah/c5;->b:Ljava/lang/Object;

    check-cast v0, Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->A:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llh/v;

    invoke-virtual {v0}, Llh/v;->i()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_2a
    iget-object v0, p0, Lah/c5;->b:Ljava/lang/Object;

    check-cast v0, Lvg/e1;

    iget-object v0, v0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_33

    move-object v7, v0

    :cond_33
    iget-object v0, v7, Log/a0$a;->m:Lag/z;

    const-string v1, "pp:dur"

    invoke-virtual {v0, v1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lag/h0;->A(ILjava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_4a
    iget-object v0, p0, Lah/c5;->b:Ljava/lang/Object;

    check-cast v0, Lvg/g0;

    invoke-virtual {v0}, Lvg/g0;->h()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lvg/g0;->p(Lorg/json/JSONObject;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_58
    iget-object v0, p0, Lah/c5;->b:Ljava/lang/Object;

    check-cast v0, Luh/g;

    iget-object v0, v0, Luh/g;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07055a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    :pswitch_6e
    iget-object v0, p0, Lah/c5;->b:Ljava/lang/Object;

    check-cast v0, Lrg/g;

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v1, Lrg/g$d;

    invoke-direct {v1, v0}, Lrg/g$d;-><init>(Lrg/g;)V

    cmp-long v0, v4, v2

    if-gtz v0, :cond_91

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_9c

    :cond_91
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_9c
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_9f
    iget-object v0, p0, Lah/c5;->b:Ljava/lang/Object;

    check-cast v0, Lqh/a;

    sget-boolean v1, Lvh/m1;->a:Z

    iget-object v0, v0, Lqh/a;->a:Landroid/app/Activity;

    invoke-static {v0}, Lvh/m1;->A(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_ad
    iget-object v0, p0, Lah/c5;->b:Ljava/lang/Object;

    check-cast v0, Loh/k4;

    sget-object v1, Lkg/f3;->s:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->a()Z

    move-result v2

    xor-int/2addr v2, v6

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcg/z;->e(Ljava/lang/Object;)V

    iget-object v2, v0, Loh/k4;->a:Loh/d4;

    iget-object v2, v2, Loh/d4;->o0:Ljh/c0;

    invoke-virtual {v1}, Lcg/z;->a()Z

    move-result v1

    iput-boolean v1, v2, Ljh/c0;->b:Z

    iget-object v0, v0, Loh/k4;->a:Loh/d4;

    invoke-virtual {v0, v6}, Loh/d4;->X(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_d1
    iget-object v0, p0, Lah/c5;->b:Ljava/lang/Object;

    check-cast v0, Loh/s2;

    invoke-virtual {v0}, Loh/s2;->Z()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_db
    iget-object v0, p0, Lah/c5;->b:Ljava/lang/Object;

    check-cast v0, Loh/n1;

    iget-object v0, v0, Loh/n1;->d:Lpc/a;

    if-eqz v0, :cond_e6

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_e6
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_e9
    iget-object v0, p0, Lah/c5;->b:Ljava/lang/Object;

    check-cast v0, Loh/i1;

    iget-object v6, v0, Loh/i1;->b:Lng/e;

    sget-object v8, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v8

    if-nez v8, :cond_165

    sget-object v8, Lah/e2;->a:Lah/e2;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lah/e2;->e:Lah/i0;

    iget-object v9, v6, Lng/e;->f:Lng/c;

    const/16 v10, 0x36

    invoke-static {v8, v9, v1, v10}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v8

    check-cast v8, Ljava/lang/Iterable;

    instance-of v9, v8, Ljava/util/Collection;

    if-eqz v9, :cond_11a

    move-object v9, v8

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_11a

    goto :goto_156

    :cond_11a
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_11e
    :goto_11e
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_156

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lng/e;

    invoke-virtual {v6}, Lng/e;->q()Lah/m1;

    move-result-object v9

    const-string v10, "epgl"

    iget-object v9, v9, Lah/m1;->u:Ljava/lang/Object;

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_13c

    move-object v10, v7

    goto :goto_14b

    :cond_13c
    const/16 v10, 0x3a

    invoke-static {v9, v10}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v9, v9}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcc/j;

    invoke-direct {v10, v11, v9}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_14b
    if-eqz v10, :cond_11e

    add-int/lit8 v1, v1, 0x1

    if-ltz v1, :cond_152

    goto :goto_11e

    :cond_152
    invoke-static {}, Ldc/l;->M()V

    throw v7

    :cond_156
    :goto_156
    if-lt v1, v5, :cond_165

    sget-boolean v1, Lvh/m1;->a:Z

    iget-object v0, v0, Loh/i1;->a:Landroid/app/Activity;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v1, 0x7f1301de

    invoke-static {v1, v0, v7}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    goto :goto_18f

    :cond_165
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v1, Loh/e1;

    invoke-direct {v1, v0}, Loh/e1;-><init>(Loh/i1;)V

    cmp-long v0, v4, v2

    if-gtz v0, :cond_184

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_18f

    :cond_184
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_18f
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_192
    iget-object v0, p0, Lah/c5;->b:Ljava/lang/Object;

    check-cast v0, Landroid/app/Activity;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    iget-object v2, v1, Lah/v1;->b:Lag/z;

    invoke-virtual {v2}, Lag/z;->a()V

    iget-object v2, v1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v2}, Lah/v1$a;->a()V

    iget-object v2, v1, Lah/v1;->c:Lag/z;

    invoke-virtual {v2}, Lag/z;->a()V

    iget-object v2, v1, Lah/v1;->g:Lah/v1$a;

    invoke-virtual {v2}, Lah/v1$a;->a()V

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    iput-wide v2, v1, Lah/v1;->e:J

    sget-boolean v1, Lvh/m1;->a:Z

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v1, 0x7f1301df

    invoke-static {v1, v0, v7}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1c9
    iget-object v0, p0, Lah/c5;->b:Ljava/lang/Object;

    check-cast v0, Lsh/w0;

    invoke-virtual {v0}, Lsh/w0;->invoke()Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1d3
    iget-object v0, p0, Lah/c5;->b:Ljava/lang/Object;

    check-cast v0, Lkg/k;

    invoke-static {v0}, Lkg/d0;->b(Lkg/k;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1dd
    iget-object v0, p0, Lah/c5;->b:Ljava/lang/Object;

    move-object v9, v0

    check-cast v9, Lstudio/scillarium/ottnavigator/StudioActivity;

    sget v0, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    new-instance v8, Lsh/r2;

    new-instance v12, Lah/q;

    invoke-direct {v12, v6, v9, v7}, Lah/q;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/16 v13, 0x36

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v8 .. v13}, Lsh/r2;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lah/q;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1f5
    iget-object v0, p0, Lah/c5;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/b;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Landroid/app/Application;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_236

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x196b00000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    sget v0, Ljg/a;->b:I

    or-int/lit16 v0, v0, 0x2000

    sget v1, Ljg/a;->b:I

    if-eq v0, v1, :cond_22e

    sput v0, Ljg/a;->b:I

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lbg/d;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lbg/d;-><init>(I)V

    invoke-static {v0}, Lah/d1;->b(Lpc/l;)V

    :cond_22e
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/e2;->g()V

    :cond_236
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_239
    iget-object v0, p0, Lah/c5;->b:Ljava/lang/Object;

    check-cast v0, Ljh/j;

    invoke-static {}, Ljh/d0;->a()Ljava/util/ArrayList;

    move-result-object v2

    iget-object v0, v0, Ljh/j;->c:Lfg/c;

    invoke-virtual {v0}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    :cond_250
    :goto_250
    if-ge v1, v4, :cond_267

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v1, v1, 0x1

    move-object v6, v5

    check-cast v6, Ljh/d0$a;

    iget-object v6, v6, Ljh/d0$a;->a:Ljava/lang/String;

    invoke-static {v6, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_250

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_250

    :cond_267
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_277

    invoke-static {v3}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    invoke-static {v2}, Ljh/d0;->b(Ljava/util/ArrayList;)V

    :cond_277
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_27a
    .packed-switch 0x0
        :pswitch_239
        :pswitch_1f5
        :pswitch_1dd
        :pswitch_1d3
        :pswitch_1c9
        :pswitch_192
        :pswitch_e9
        :pswitch_db
        :pswitch_d1
        :pswitch_ad
        :pswitch_9f
        :pswitch_6e
        :pswitch_58
        :pswitch_4a
        :pswitch_2a
        :pswitch_16
    .end packed-switch
.end method
