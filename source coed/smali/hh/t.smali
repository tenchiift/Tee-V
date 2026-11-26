###### Class hh.t (hh.t)
.class public final synthetic Lhh/t;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lhh/t;->a:I

    iput-object p1, p0, Lhh/t;->b:Ljava/lang/Object;

    iput-object p2, p0, Lhh/t;->c:Ljava/lang/Object;

    iput-object p3, p0, Lhh/t;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/ArrayList;Lkg/k;Lkg/c3;)V
    .registers 5

    const/4 v0, 0x2

    iput v0, p0, Lhh/t;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lhh/t;->b:Ljava/lang/Object;

    iput-object p2, p0, Lhh/t;->d:Ljava/lang/Object;

    iput-object p1, p0, Lhh/t;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lhh/t;->a:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_198

    iget-object v0, p0, Lhh/t;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lhh/t;->c:Ljava/lang/Object;

    check-cast v1, Lvh/r0;

    iget-object v3, v1, Lvh/r0;->b:Log/a0$a;

    iget-object v4, p0, Lhh/t;->d:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_21

    iget-object v0, v3, Log/a0$a;->m:Lag/z;

    invoke-virtual {v0, v4, v2}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_26

    :cond_21
    iget-object v3, v3, Log/a0$a;->m:Lag/z;

    invoke-virtual {v3, v4, v0}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_26
    invoke-static {v2}, Lvh/r0;->d(Lpc/a;)V

    invoke-virtual {v1}, Lvh/r0;->e()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_2f
    iget-object v0, p0, Lhh/t;->b:Ljava/lang/Object;

    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Lhh/t;->c:Ljava/lang/Object;

    check-cast v1, Lpc/a;

    iget-object v3, p0, Lhh/t;->d:Ljava/lang/Object;

    check-cast v3, Lpc/a;

    new-instance v4, Lvh/h0$c;

    invoke-direct {v4, v0, v1, v3}, Lvh/h0$c;-><init>(Landroid/app/Activity;Lpc/a;Lpc/a;)V

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v5, 0xc2900000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v5, 0xc3200000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v3

    if-nez v3, :cond_77

    sget-boolean v3, Lvh/m1;->a:Z

    const v3, 0x7f1301de

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0xc3c00000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v0, v3, v2}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    goto :goto_83

    :cond_77
    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v1, Lah/y0;

    const/16 v2, 0xd

    invoke-direct {v1, v4, v2}, Lah/y0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :goto_83
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_86
    iget-object v0, p0, Lhh/t;->b:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    iget-object v3, p0, Lhh/t;->c:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, p0, Lhh/t;->d:Ljava/lang/Object;

    check-cast v4, Ljava/util/HashMap;

    new-instance v5, Lpg/a;

    new-instance v6, Log/p;

    const/4 v7, 0x7

    invoke-direct {v6, v7}, Log/p;-><init>(I)V

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    sput-object v2, Lpg/p;->d:Ljava/lang/Integer;

    sget-object v6, Lcc/r;->a:Lcc/r;

    new-instance v6, Lc7/r$a;

    invoke-direct {v6}, Lc7/r$a;-><init>()V

    iput-object v3, v6, Lc7/r$a;->c:Ljava/lang/String;

    iput-boolean v1, v6, Lc7/r$a;->f:Z

    iget-object v1, v6, Lc7/r$a;->a:Lc7/u$d;

    monitor-enter v1

    :try_start_ad
    iput-object v2, v1, Lc7/u$d;->b:Ljava/util/Map;

    iget-object v2, v1, Lc7/u$d;->a:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->clear()V

    iget-object v2, v1, Lc7/u$d;->a:Ljava/util/HashMap;

    invoke-virtual {v2, v4}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V
    :try_end_b9
    .catchall {:try_start_ad .. :try_end_b9} :catchall_c9

    monitor-exit v1

    new-instance v1, Lpg/q;

    invoke-direct {v1, v5}, Lpg/q;-><init>(Lpg/a;)V

    iput-object v1, v6, Lc7/r$a;->b:Lpg/q;

    sget-object v1, Lcc/r;->a:Lcc/r;

    new-instance v1, Lc7/q;

    invoke-direct {v1, v0, v6}, Lc7/q;-><init>(Landroid/content/Context;Lc7/r$a;)V

    return-object v1

    :catchall_c9
    move-exception v0

    :try_start_ca
    monitor-exit v1
    :try_end_cb
    .catchall {:try_start_ca .. :try_end_cb} :catchall_c9

    throw v0

    :pswitch_cc
    iget-object v0, p0, Lhh/t;->b:Ljava/lang/Object;

    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Lhh/t;->c:Ljava/lang/Object;

    check-cast v1, Log/a0$a;

    iget-object v3, p0, Lhh/t;->d:Ljava/lang/Object;

    check-cast v3, Loh/h3;

    sget-object v4, Lstudio/scillarium/ottnavigator/EditProviderActivity;->m:Ljava/lang/ref/WeakReference;

    iget-object v4, v1, Log/a0$a;->l:Log/v;

    if-eqz v4, :cond_df

    move-object v2, v4

    :cond_df
    invoke-static {v0, v2, v1, v3}, Lstudio/scillarium/ottnavigator/EditProviderActivity$a;->a(Landroid/app/Activity;Log/v;Log/a0$a;Loh/h3;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_e5
    iget-object v0, p0, Lhh/t;->b:Ljava/lang/Object;

    check-cast v0, Lkg/c3;

    iget-object v3, p0, Lhh/t;->d:Ljava/lang/Object;

    check-cast v3, Lkg/k;

    iget-object v4, p0, Lhh/t;->c:Ljava/lang/Object;

    check-cast v4, Ljava/util/ArrayList;

    new-instance v5, Lsh/a3;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f130520

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xe

    const/4 v8, 0x0

    invoke-direct {v5, v6, v8, v2, v7}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v2, v0, Lkg/c3;->b:Ljava/lang/String;

    const/4 v6, 0x2

    invoke-static {v5, v2, v6}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    iget-object v2, v3, Lkg/k;->a:Landroid/app/Activity;

    new-instance v6, Lkg/s;

    invoke-direct {v6, v3, v1}, Lkg/s;-><init>(Lkg/k;I)V

    new-instance v1, Lkg/m1;

    invoke-direct {v1, v0, v4, v3, v8}, Lkg/m1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v5, v2, v6, v1}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_11e
    iget-object v0, p0, Lhh/t;->b:Ljava/lang/Object;

    check-cast v0, Lng/e;

    iget-object v1, p0, Lhh/t;->c:Ljava/lang/Object;

    check-cast v1, Ljg/j1;

    iget-object v2, p0, Lhh/t;->d:Ljava/lang/Object;

    check-cast v2, Lng/c;

    invoke-static {v0}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v3

    if-eqz v3, :cond_167

    invoke-virtual {v3, v0}, Log/m;->f(Lng/e;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_137

    goto :goto_167

    :cond_137
    sget-object v4, Lag/g0;->c:Lcc/n;

    const/4 v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v6, Ljg/j1$a;

    invoke-direct {v6, v1, v2, v0, v3}, Ljg/j1$a;-><init>(Ljg/j1;Lng/c;Lng/e;Ljava/lang/String;)V

    const-wide/16 v0, 0x0

    cmp-long v2, v4, v0

    if-gtz v2, :cond_159

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_164

    :cond_159
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v6, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_164
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_169

    :cond_167
    :goto_167
    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_169
    return-object v0

    :pswitch_16a
    iget-object v0, p0, Lhh/t;->b:Ljava/lang/Object;

    check-cast v0, Lag/m;

    iget-object v1, p0, Lhh/t;->c:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lhh/t;->d:Ljava/lang/Object;

    check-cast v2, Lhh/v;

    invoke-virtual {v0}, Lag/m;->c()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_17e

    const-string v3, ""

    :cond_17e
    invoke-virtual {v0}, Lag/m;->b()Ljava/util/ArrayList;

    move-result-object v4

    if-nez v4, :cond_186

    sget-object v4, Ldc/u;->a:Ldc/u;

    :cond_186
    invoke-virtual {v0}, Lag/m;->c()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Lhh/v$a;

    invoke-direct {v5, v2, v3, v4, v0}, Lhh/v$a;-><init>(Lhh/v;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_data_198
    .packed-switch 0x0
        :pswitch_16a
        :pswitch_11e
        :pswitch_e5
        :pswitch_cc
        :pswitch_86
        :pswitch_2f
    .end packed-switch
.end method
