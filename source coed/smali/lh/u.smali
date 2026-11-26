###### Class lh.u (lh.u)
.class public final synthetic Llh/u;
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

    iput p4, p0, Llh/u;->a:I

    iput-object p1, p0, Llh/u;->b:Ljava/lang/Object;

    iput-object p2, p0, Llh/u;->c:Ljava/lang/Object;

    iput-object p3, p0, Llh/u;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 12

    iget v0, p0, Llh/u;->a:I

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const/4 v4, -0x1

    const/4 v5, 0x0

    iget-object v6, p0, Llh/u;->d:Ljava/lang/Object;

    iget-object v7, p0, Llh/u;->c:Ljava/lang/Object;

    iget-object v8, p0, Llh/u;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_150

    check-cast v8, Ljava/lang/String;

    check-cast v7, Ljava/lang/String;

    check-cast v6, Lmg/c;

    new-instance v0, Ljh/z;

    const/4 v1, 0x5

    invoke-direct {v0, v8, v7, v6, v1}, Ljh/z;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v0}, Lwh/a;->c(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_22
    move-object v9, v8

    check-cast v9, Landroid/app/Activity;

    move-object v5, v7

    check-cast v5, Lsh/x;

    move-object v10, v6

    check-cast v10, Lpc/a;

    invoke-virtual {v9}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    const/16 v0, 0x80

    invoke-virtual {v7, v0}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v6

    new-instance v8, Ljava/util/ArrayList;

    sget-object v0, Lstudio/scillarium/ottnavigator/a;->d:Landroidx/lifecycle/x;

    invoke-virtual {v0}, Landroidx/lifecycle/w;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_44

    check-cast v0, Ljava/util/Collection;

    goto :goto_46

    :cond_44
    sget-object v0, Ldc/u;->a:Ldc/u;

    :goto_46
    invoke-direct {v8, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v4, Lvh/p1;

    invoke-direct/range {v4 .. v10}, Lvh/p1;-><init>(Lsh/x;Ljava/util/List;Landroid/content/pm/PackageManager;Ljava/util/ArrayList;Landroid/app/Activity;Lpc/a;)V

    cmp-long v5, v0, v2

    if-gtz v5, :cond_68

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_73

    :cond_68
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v4, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_73
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_76
    check-cast v8, Landroid/util/JsonReader;

    check-cast v7, Ljava/lang/String;

    check-cast v6, Ljava/util/ArrayList;

    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Lcg/j;

    const/4 v1, 0x1

    invoke-direct {v0, v8, v7, v6, v1}, Lcg/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v8, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_8a
    check-cast v8, Luh/g;

    check-cast v7, Lsh/x;

    check-cast v6, Lng/e;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    iget-object v1, v8, Luh/g;->f:Luh/d;

    iget-object v1, v1, Luh/d;->d:Lng/c;

    const/16 v9, 0x3e

    invoke-static {v0, v1, v5, v9}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v0

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v1, Luh/f;

    invoke-direct {v1, v7, v8, v0, v6}, Luh/f;-><init>(Lsh/x;Luh/g;Ljava/util/List;Lng/e;)V

    cmp-long v0, v4, v2

    if-gtz v0, :cond_c0

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_cb

    :cond_c0
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_cb
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_ce
    check-cast v8, Landroid/app/Activity;

    check-cast v7, Lng/e;

    check-cast v6, Lng/a;

    invoke-static {v8, v7, v6}, Lph/a;->a(Landroid/app/Activity;Lng/e;Lng/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_da
    check-cast v8, Loh/i1;

    check-cast v7, Lhh/v$b;

    check-cast v6, Lhh/v$a;

    iget-object v0, v8, Loh/i1;->c:Lhh/v;

    iget-object v0, v0, Lhh/v;->a:Lng/e;

    invoke-virtual {v0}, Lng/e;->q()Lah/m1;

    move-result-object v0

    new-instance v2, Lhh/u;

    invoke-direct {v2, v5, v6, v7}, Lhh/u;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Lah/m1;->a(Lpc/l;)V

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v8, Loh/i1;->a:Landroid/app/Activity;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v2, 0x7f130305

    invoke-static {v2, v0, v1}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_ff
    check-cast v8, Lng/c;

    check-cast v7, Landroid/app/Activity;

    check-cast v6, Lpc/a;

    invoke-static {v8, v7, v6}, Loh/u;->e(Lng/c;Landroid/app/Activity;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_10b
    check-cast v8, Landroid/app/Activity;

    check-cast v7, Lmg/h;

    check-cast v6, Lmg/n;

    new-instance v0, Lsh/a3;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1303e5

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    invoke-direct {v0, v2, v5, v1, v3}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    new-instance v1, Lmg/e;

    invoke-direct {v1, v7, v8, v6, v5}, Lmg/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    new-instance v2, Lfh/f;

    const/4 v3, 0x4

    invoke-direct {v2, v7, v8, v6, v3}, Lfh/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v0, v8, v1, v2}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_135
    check-cast v8, Ljava/util/Map$Entry;

    check-cast v7, Llh/v;

    check-cast v6, Lsh/z0;

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v1, Lkg/g3;->T1:Lkg/g3;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    invoke-virtual {v7}, Llh/v;->f()V

    invoke-virtual {v7, v6}, Llh/v;->d(Lsh/z0;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_150
    .packed-switch 0x0
        :pswitch_135
        :pswitch_10b
        :pswitch_ff
        :pswitch_da
        :pswitch_ce
        :pswitch_8a
        :pswitch_76
        :pswitch_22
    .end packed-switch
.end method
