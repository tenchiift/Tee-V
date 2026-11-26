###### Class jg.y0 (jg.y0)
.class public final synthetic Ljg/y0;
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

    iput p1, p0, Ljg/y0;->a:I

    iput-object p2, p0, Ljg/y0;->b:Ljava/lang/Object;

    iput-object p3, p0, Ljg/y0;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 16

    iget v0, p0, Ljg/y0;->a:I

    const/4 v1, 0x2

    const-wide/16 v2, 0x0

    const/4 v4, -0x1

    const/4 v5, 0x0

    iget-object v6, p0, Ljg/y0;->c:Ljava/lang/Object;

    iget-object v7, p0, Ljg/y0;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_2bc

    check-cast v7, Lng/e;

    check-cast v6, Lsh/k3;

    if-nez v7, :cond_30

    iget-object v0, v6, Lsh/k3;->f:Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmh/p;

    if-eqz v0, :cond_27

    invoke-virtual {v0}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object v0

    goto :goto_28

    :cond_27
    move-object v0, v5

    :goto_28
    instance-of v1, v0, Lng/e;

    if-eqz v1, :cond_31

    move-object v5, v0

    check-cast v5, Lng/e;

    goto :goto_31

    :cond_30
    move-object v5, v7

    :cond_31
    :goto_31
    iget-object v0, v6, Lsh/k3;->b:Lsh/p3;

    invoke-virtual {v0, v5}, Lsh/p3;->f(Lng/e;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v6, v0, v5}, Lsh/k3;->c(Ljava/util/List;Lng/e;)Ljava/lang/Object;

    move-result-object v1

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v7, Lsh/k3$f;

    invoke-direct {v7, v6, v0, v1}, Lsh/k3$f;-><init>(Lsh/k3;Ljava/util/List;Ljava/lang/Object;)V

    cmp-long v0, v4, v2

    if-gtz v0, :cond_5a

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_65

    :cond_5a
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v7, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_65
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_68
    check-cast v7, Lng/e;

    check-cast v6, Lsh/h2;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v7}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v1

    if-eqz v1, :cond_fa

    invoke-virtual {v1, v7}, Log/m;->f(Lng/e;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_7e

    goto/16 :goto_fa

    :cond_7e
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    new-instance v4, Lsh/k2;

    invoke-direct {v4, v6, v1, v7}, Lsh/k2;-><init>(Lsh/h2;Ljava/lang/String;Lng/e;)V

    cmp-long v1, v8, v2

    if-gtz v1, :cond_99

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_a4

    :cond_99
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v4, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_a4
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->f:Lah/v0;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sget-wide v10, Lag/g0;->a:J

    add-long/2addr v8, v10

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v8, v9, v7}, Lah/v0;->f(JLng/e;)Lfg/c;

    move-result-object v1

    if-eqz v1, :cond_f7

    iget-object v4, v6, Lsh/h2;->g:Lsh/h2$a;

    if-nez v4, :cond_ca

    const-wide v7, 0x7f5400000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v4, v5

    :cond_ca
    iget-object v4, v4, Lsh/h2$a;->h:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    if-eqz v4, :cond_d7

    new-instance v5, Ljava/lang/ref/WeakReference;

    invoke-direct {v5, v4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_d7
    new-instance v0, Lsh/l2;

    invoke-direct {v0, v5, v6, v1}, Lsh/l2;-><init>(Ljava/lang/ref/WeakReference;Lsh/h2;Lfg/c;)V

    cmp-long v1, v7, v2

    if-gtz v1, :cond_ec

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_f7

    :cond_ec
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_f7
    :goto_f7
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_fc

    :cond_fa
    :goto_fa
    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_fc
    return-object v0

    :pswitch_fd
    check-cast v7, Landroid/app/Activity;

    check-cast v6, Lpc/a;

    new-instance v0, Lsh/g2;

    new-instance v1, Lah/q1;

    const/16 v2, 0x9

    invoke-direct {v1, v6, v2}, Lah/q1;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v0, v7, v1}, Lsh/g2;-><init>(Landroid/app/Activity;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_110
    check-cast v7, Lsh/q1;

    check-cast v6, Landroid/app/Activity;

    invoke-virtual {v7, v6}, Lsh/q1;->p(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_11a
    check-cast v7, Loh/n1;

    check-cast v6, Lcc/n;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    iget-object v1, v7, Loh/n1;->b:Lng/c;

    const/16 v2, 0x32

    const/4 v3, 0x0

    invoke-static {v0, v1, v3, v2}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_139
    :goto_139
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_162

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lng/e;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    array-length v5, v5

    if-nez v5, :cond_150

    goto :goto_15e

    :cond_150
    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    iget v4, v4, Lng/e;->m:I

    invoke-static {v4, v5}, Ldc/k;->s(I[I)Z

    move-result v4

    if-eqz v4, :cond_139

    :goto_15e
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_139

    :cond_162
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x0

    :goto_170
    if-ge v4, v2, :cond_182

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lng/e;

    invoke-virtual {v5}, Lng/e;->q()Lah/m1;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_170

    :cond_182
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :cond_186
    :goto_186
    if-ge v3, v1, :cond_1b2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, v3, 0x1

    check-cast v2, Lah/m1;

    iget-object v4, v2, Lah/m1;->s:Ljava/lang/Boolean;

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_186

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v4, v2, Lah/m1;->s:Ljava/lang/Boolean;

    sget-object v2, Lcc/r;->a:Lcc/r;

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->i:Lah/v1;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lag/g0;->c:Lcc/n;

    iget-object v2, v2, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v2}, Lah/v1$a;->a()V

    goto :goto_186

    :cond_1b2
    new-instance v8, Loh/n1;

    iget-object v9, v7, Loh/n1;->a:Landroid/app/Activity;

    iget-object v10, v7, Loh/n1;->b:Lng/c;

    iget-object v12, v7, Loh/n1;->d:Lpc/a;

    const/4 v13, 0x0

    const/16 v14, 0x20

    const/4 v11, 0x0

    invoke-direct/range {v8 .. v14}, Loh/n1;-><init>(Landroid/app/Activity;Lng/c;Ljava/lang/Object;Lpc/a;Ljh/r;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1c4
    check-cast v7, Lng/h;

    check-cast v6, Lnh/f0;

    invoke-virtual {v7}, Lng/h;->v()J

    move-result-wide v2

    invoke-virtual {v7}, Lng/h;->p()J

    move-result-wide v8

    int-to-long v0, v1

    div-long/2addr v8, v0

    sub-long/2addr v2, v8

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->f:Lah/v0;

    iget-object v1, v6, Lnh/f0;->b:Lnh/u;

    iget-object v4, v6, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v8, v1, Lnh/u;->b:Lng/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x1

    invoke-static {v8, v2, v3, v0}, Lah/v0;->g(Lng/e;JZ)Lfg/c;

    move-result-object v0

    sget-object v2, Lag/g0;->c:Lcc/n;

    if-nez v0, :cond_209

    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v0, v1, Lnh/u;->b:Lng/e;

    invoke-virtual {v7}, Lng/h;->v()J

    move-result-wide v1

    invoke-static {v1, v2, v0}, Lvh/h0;->a(JLng/e;)Lng/h;

    move-result-object v0

    iget-object v1, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->L:Lnh/m;

    if-eqz v1, :cond_1fd

    move-object v5, v1

    :cond_1fd
    new-instance v1, Lah/b5;

    const/4 v2, 0x5

    invoke-direct {v1, v2, v6, v0}, Lah/b5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v5, v1}, Lnh/m;->a(Lnh/m;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_219

    :cond_209
    iget-object v1, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->L:Lnh/m;

    if-eqz v1, :cond_20e

    move-object v5, v1

    :cond_20e
    new-instance v1, Lah/t2;

    const/4 v2, 0x3

    invoke-direct {v1, v2, v0, v6}, Lah/t2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v5, v1}, Lnh/m;->a(Lnh/m;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_219
    return-object v0

    :pswitch_21a
    check-cast v7, Log/m;

    check-cast v6, Landroid/app/Activity;

    new-instance v0, Lsh/a;

    iget-object v1, v7, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_225

    goto :goto_226

    :cond_225
    move-object v1, v5

    :goto_226
    const/16 v2, 0xe

    invoke-direct {v0, v1, v5, v5, v2}, Lsh/a;-><init>(Log/a0$a;Log/v;Lpc/a;I)V

    invoke-virtual {v0, v6}, Lsh/a;->m(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_231
    check-cast v7, Llh/t;

    iget-object v0, v7, Llh/t;->e:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, v6}, Ljava/util/AbstractCollection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23f

    invoke-virtual {v0, v6}, Ljava/util/AbstractCollection;->remove(Ljava/lang/Object;)Z

    goto :goto_242

    :cond_23f
    invoke-virtual {v0, v6}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    :goto_242
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_245
    check-cast v7, Lstudio/scillarium/ottnavigator/i;

    check-cast v6, Lsh/x;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, v7, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v1, :cond_255

    move-object v5, v1

    :cond_255
    iget-object v1, v5, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    if-nez v1, :cond_25c

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_2b1

    :cond_25c
    iget-object v5, v1, Ljh/j;->a:Ljh/j;

    if-eqz v5, :cond_285

    iget-object v5, v5, Ljh/j;->d:Lag/y;

    if-eqz v5, :cond_285

    invoke-virtual {v5}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_268
    :goto_268
    move-object v8, v5

    check-cast v8, Lag/y$a;

    invoke-virtual {v8}, Lag/y$a;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_285

    invoke-virtual {v8}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljh/j;

    iget-object v9, v8, Ljh/j;->c:Lfg/c;

    iget v9, v9, Lfg/c;->j:I

    iget-object v10, v1, Ljh/j;->c:Lfg/c;

    iget v10, v10, Lfg/c;->j:I

    if-ne v9, v10, :cond_268

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_268

    :cond_285
    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v8, Ljg/y1;

    invoke-direct {v8, v6, v0, v7, v1}, Ljg/y1;-><init>(Lsh/x;Ljava/util/ArrayList;Lstudio/scillarium/ottnavigator/i;Ljh/j;)V

    cmp-long v0, v4, v2

    if-gtz v0, :cond_2a4

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2af

    :cond_2a4
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v8, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_2af
    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_2b1
    return-object v0

    :pswitch_2b2
    check-cast v7, Lstudio/scillarium/ottnavigator/StudioActivity;

    check-cast v6, Ljava/lang/String;

    invoke-static {v7, v6}, Lstudio/scillarium/ottnavigator/StudioActivity;->u(Lstudio/scillarium/ottnavigator/StudioActivity;Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_2bc
    .packed-switch 0x0
        :pswitch_2b2
        :pswitch_245
        :pswitch_231
        :pswitch_21a
        :pswitch_1c4
        :pswitch_11a
        :pswitch_110
        :pswitch_fd
        :pswitch_68
    .end packed-switch
.end method
