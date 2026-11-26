###### Class ag.a (ag.a)
.class public final synthetic Lag/a;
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

    iput p1, p0, Lag/a;->a:I

    iput-object p2, p0, Lag/a;->b:Ljava/lang/Object;

    iput-object p3, p0, Lag/a;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 13

    iget v0, p0, Lag/a;->a:I

    const/4 v1, 0x1

    const-wide/16 v2, 0x0

    const/4 v4, -0x1

    packed-switch v0, :pswitch_data_222

    iget-object v0, p0, Lag/a;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v2, p0, Lag/a;->c:Ljava/lang/Object;

    check-cast v2, Lah/u1;

    sget-object v3, Lwh/a;->a:Lwh/t0;

    if-eqz v3, :cond_68

    iget-object v3, v3, Lwh/t0;->a:Ljava/lang/String;

    if-nez v3, :cond_1a

    goto :goto_68

    :cond_1a
    new-instance v4, Lzf/a;

    sget-object v5, Lxa/j;->a:[Ljava/lang/String;

    const-wide v6, 0x2ab00000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x2b300000000L

    invoke-static {v7, v8, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x2b700000000L

    invoke-static {v8, v9, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcc/j;

    invoke-direct {v9, v8, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v10, 0x2bf00000000L

    invoke-static {v10, v11, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcc/j;

    invoke-direct {v5, v3, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x2

    new-array v0, v0, [Lcc/j;

    const/4 v3, 0x0

    aput-object v9, v0, v3

    aput-object v5, v0, v1

    invoke-static {v0}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v0

    const/4 v1, 0x4

    invoke-direct {v4, v6, v7, v1, v0}, Lzf/a;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/Map;)V

    new-instance v0, Lch/j;

    const/4 v1, 0x7

    invoke-direct {v0, v2, v1}, Lch/j;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v4}, Lwh/a;->a(Lpc/l;Lzf/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_6a

    :cond_68
    :goto_68
    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_6a
    return-object v0

    :pswitch_6b
    iget-object v0, p0, Lag/a;->b:Ljava/lang/Object;

    check-cast v0, Lvh/r0;

    iget-object v1, p0, Lag/a;->c:Ljava/lang/Object;

    check-cast v1, Lsh/x;

    iget-object v5, v0, Lvh/r0;->b:Log/a0$a;

    iget-object v5, v5, Log/a0$a;->j:Log/m;

    const/4 v6, 0x0

    if-eqz v5, :cond_7b

    goto :goto_7c

    :cond_7b
    move-object v5, v6

    :goto_7c
    invoke-virtual {v5}, Log/m;->F()Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_8b
    :goto_8b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_a5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lng/e;

    iget-object v8, v8, Lng/e;->f:Lng/c;

    if-eqz v8, :cond_9e

    iget-object v8, v8, Lng/c;->b:Ljava/lang/String;

    goto :goto_9f

    :cond_9e
    move-object v8, v6

    :goto_9f
    if-eqz v8, :cond_8b

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8b

    :cond_a5
    invoke-static {v7}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v5

    invoke-static {v5}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    new-instance v6, Lvh/r0$h;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    invoke-static {v5, v6}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v5

    invoke-virtual {v1}, Lsh/x;->b()V

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    new-instance v1, Lvh/r0$g;

    invoke-direct {v1, v5, v0}, Lvh/r0$g;-><init>(Ljava/util/List;Lvh/r0;)V

    cmp-long v0, v6, v2

    if-gtz v0, :cond_da

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_e5

    :cond_da
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_e5
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_e8
    iget-object v0, p0, Lag/a;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashSet;

    iget-object v1, p0, Lag/a;->c:Ljava/lang/Object;

    check-cast v1, Lsh/g2;

    invoke-virtual {v0}, Ljava/util/HashSet;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_11e

    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    sget-object v2, Lkg/f3;->e:Lcg/z;

    move-object v3, v0

    check-cast v3, Ljava/lang/Iterable;

    const/4 v7, 0x0

    const/16 v8, 0x3e

    const-string v4, ","

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-object v0, Lah/r0;->a:Lah/r0$b;

    invoke-static {}, Lah/r0;->d()V

    sget-object v0, Lah/k;->a:Lah/k;

    invoke-static {}, Lah/k;->a()V

    iget-object v0, v1, Lsh/g2;->b:Lpc/a;

    if-eqz v0, :cond_11e

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_11e
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_121
    iget-object v0, p0, Lag/a;->b:Ljava/lang/Object;

    check-cast v0, Lsh/q1;

    iget-object v1, p0, Lag/a;->c:Ljava/lang/Object;

    check-cast v1, Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object v2, Lsh/q1;->j:Lsh/q1$c;

    invoke-virtual {v0, v1}, Lsh/q1;->p(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_133
    iget-object v0, p0, Lag/a;->b:Ljava/lang/Object;

    check-cast v0, Lrg/g;

    iget-object v1, p0, Lag/a;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v5, v0, Log/i0;->a:Lnh/u;

    iget-wide v6, v5, Lnh/u;->f:J

    invoke-virtual {v5, v6, v7}, Lnh/u;->d(J)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_148

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_174

    :cond_148
    sget-object v6, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    new-instance v4, Lrg/h;

    invoke-direct {v4, v0, v5, v1}, Lrg/h;-><init>(Lrg/g;Ljava/lang/String;Ljava/lang/String;)V

    cmp-long v0, v6, v2

    if-gtz v0, :cond_167

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_172

    :cond_167
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_172
    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_174
    return-object v0

    :pswitch_175
    iget-object v0, p0, Lag/a;->b:Ljava/lang/Object;

    check-cast v0, Lqh/a;

    iget-object v1, p0, Lag/a;->c:Ljava/lang/Object;

    check-cast v1, Log/v;

    iget-object v0, v0, Lqh/a;->c:Lmg/s;

    invoke-virtual {v0, v1}, Lmg/s;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_185
    iget-object v0, p0, Lag/a;->b:Ljava/lang/Object;

    check-cast v0, Loh/i1;

    iget-object v1, p0, Lag/a;->c:Ljava/lang/Object;

    check-cast v1, Lhh/v$b;

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v6, Loh/i1$a;

    invoke-direct {v6, v0, v1}, Loh/i1$a;-><init>(Loh/i1;Lhh/v$b;)V

    cmp-long v0, v4, v2

    if-gtz v0, :cond_1ac

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1b7

    :cond_1ac
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v6, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_1b7
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1ba
    iget-object v0, p0, Lag/a;->b:Ljava/lang/Object;

    check-cast v0, Lpc/l;

    iget-object v1, p0, Lag/a;->c:Ljava/lang/Object;

    check-cast v1, Lng/c;

    invoke-interface {v0, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1c8
    iget-object v0, p0, Lag/a;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lag/a;->c:Ljava/lang/Object;

    check-cast v1, Llh/v;

    sget-object v2, Lkg/g3;->i:Lkg/g3$a;

    sget-object v3, Lkg/g3;->S1:Lkg/g3;

    invoke-static {v2, v3, v0}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    iget-object v0, v1, Llh/v;->h:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1ea

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    if-nez v0, :cond_1e4

    goto :goto_1ea

    :cond_1e4
    invoke-virtual {v1}, Llh/v;->h()V

    invoke-virtual {v1, v0}, Llh/v;->g(Lng/e;)V

    :cond_1ea
    :goto_1ea
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1ed
    iget-object v0, p0, Lag/a;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/f;

    iget-object v1, p0, Lag/a;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    iput-object v1, v0, Lstudio/scillarium/ottnavigator/f;->z:Ljava/lang/Integer;

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lag/g0;->a:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lstudio/scillarium/ottnavigator/f;->A:J

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_205
    iget-object v0, p0, Lag/a;->b:Ljava/lang/Object;

    check-cast v0, Landroid/app/Activity;

    iget-object v2, p0, Lag/a;->c:Ljava/lang/Object;

    check-cast v2, Lpc/a;

    invoke-static {v1, v0, v2}, Lah/x3;->h(ILandroid/app/Activity;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_213
    iget-object v0, p0, Lag/a;->b:Ljava/lang/Object;

    check-cast v0, Ljg/f;

    iget-object v1, p0, Lag/a;->c:Ljava/lang/Object;

    check-cast v1, Lag/c;

    new-instance v2, Lag/b;

    invoke-direct {v2, v0, v1}, Lag/b;-><init>(Ljg/f;Lag/c;)V

    return-object v2

    nop

    :pswitch_data_222
    .packed-switch 0x0
        :pswitch_213
        :pswitch_205
        :pswitch_1ed
        :pswitch_1c8
        :pswitch_1ba
        :pswitch_185
        :pswitch_175
        :pswitch_133
        :pswitch_121
        :pswitch_e8
        :pswitch_6b
    .end packed-switch
.end method
