###### Class ah.t2 (ah.t2)
.class public final synthetic Lah/t2;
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

    iput p1, p0, Lah/t2;->a:I

    iput-object p2, p0, Lah/t2;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/t2;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 16

    iget v0, p0, Lah/t2;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_192

    iget-object v0, p0, Lah/t2;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lah/t2;->c:Ljava/lang/Object;

    check-cast v1, Lah/a1;

    sget-object v4, Lwh/a;->a:Lwh/t0;

    if-eqz v4, :cond_65

    iget-object v4, v4, Lwh/t0;->a:Ljava/lang/String;

    if-nez v4, :cond_19

    goto :goto_65

    :cond_19
    new-instance v5, Lzf/a;

    sget-object v6, Lxa/j;->a:[Ljava/lang/String;

    const-wide v7, 0x29000000000L

    invoke-static {v7, v8, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x29800000000L

    invoke-static {v8, v9, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-wide v9, 0x29c00000000L

    invoke-static {v9, v10, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcc/j;

    invoke-direct {v10, v9, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v11, 0x2a400000000L

    invoke-static {v11, v12, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcc/j;

    invoke-direct {v6, v4, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x2

    new-array v0, v0, [Lcc/j;

    aput-object v10, v0, v3

    aput-object v6, v0, v2

    invoke-static {v0}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v0

    const/4 v2, 0x4

    invoke-direct {v5, v7, v8, v2, v0}, Lzf/a;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/Map;)V

    new-instance v0, Lhh/a0;

    invoke-direct {v0, v1, v2}, Lhh/a0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v5}, Lwh/a;->a(Lpc/l;Lzf/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_67

    :cond_65
    :goto_65
    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_67
    return-object v0

    :pswitch_68
    iget-object v0, p0, Lah/t2;->b:Ljava/lang/Object;

    check-cast v0, Lpc/l;

    iget-object v1, p0, Lah/t2;->c:Ljava/lang/Object;

    check-cast v1, Lng/e;

    invoke-interface {v0, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_76
    iget-object v0, p0, Lah/t2;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iget-object v2, p0, Lah/t2;->c:Ljava/lang/Object;

    check-cast v2, Lng/e;

    sget v3, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->U:I

    invoke-virtual {v0, v2, v1, v1, v1}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->j(Lng/e;Lfg/c;Lng/h;Ljava/lang/Integer;)Z

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_86
    iget-object v0, p0, Lah/t2;->b:Ljava/lang/Object;

    check-cast v0, Loh/b0;

    iget-object v1, p0, Lah/t2;->c:Ljava/lang/Object;

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v0, v1}, Loh/b0;->q(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_94
    iget-object v0, p0, Lah/t2;->b:Ljava/lang/Object;

    check-cast v0, Lfg/c;

    iget-object v4, p0, Lah/t2;->c:Ljava/lang/Object;

    check-cast v4, Lnh/f0;

    new-instance v7, Lng/h;

    invoke-direct {v7, v0}, Lng/h;-><init>(Lfg/c;)V

    sget-object v0, Log/a0;->a:Log/a0;

    iget-object v0, v4, Lnh/f0;->b:Lnh/u;

    iget-object v0, v0, Lnh/u;->b:Lng/e;

    invoke-static {v0}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v0

    iget-object v5, v4, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v5, v5, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v5, :cond_b2

    goto :goto_b3

    :cond_b2
    move-object v5, v1

    :goto_b3
    iget-object v5, v5, Log/i0;->m:Ljava/lang/String;

    if-nez v5, :cond_b9

    const/4 v5, 0x0

    goto :goto_bf

    :cond_b9
    const-string v6, "ts"

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    :goto_bf
    if-eqz v5, :cond_12b

    if-eqz v0, :cond_ca

    invoke-virtual {v0}, Log/m;->L()Z

    move-result v0

    if-ne v0, v2, :cond_ca

    goto :goto_cb

    :cond_ca
    const/4 v2, 0x0

    :goto_cb
    if-eqz v2, :cond_12b

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, v4, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v4, Lnh/f0;->b:Lnh/u;

    move-object v8, v7

    iget-object v7, v2, Lnh/u;->b:Lng/e;

    iget-object v9, v2, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v2, :cond_de

    move-object v5, v2

    goto :goto_df

    :cond_de
    move-object v5, v1

    :goto_df
    if-eqz v2, :cond_e3

    move-object v3, v2

    goto :goto_e4

    :cond_e3
    move-object v3, v1

    :goto_e4
    iget v6, v3, Lnh/u;->c:I

    if-eqz v2, :cond_e9

    goto :goto_ea

    :cond_e9
    move-object v2, v1

    :goto_ea
    iget v10, v2, Lnh/u;->g:I

    const-wide/16 v11, 0x0

    invoke-virtual/range {v5 .. v12}, Lnh/u;->k(ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;IJ)Z

    const/16 v2, 0xc8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    iget-object v4, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v4, :cond_100

    goto :goto_101

    :cond_100
    move-object v4, v1

    :goto_101
    if-eqz v4, :cond_108

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_108
    new-instance v4, Ljg/m0;

    invoke-direct {v4, v1, v0}, Ljg/m0;-><init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/PlayerActivity;)V

    const-wide/16 v0, 0x0

    cmp-long v5, v2, v0

    if-gtz v5, :cond_11f

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_141

    :cond_11f
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_141

    :cond_12b
    move-object v8, v7

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v5, v4, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v4, Lnh/f0;->b:Lnh/u;

    move-object v7, v8

    iget-object v8, v0, Lnh/u;->b:Lng/e;

    iget-object v9, v0, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    const/4 v13, 0x0

    const/16 v14, 0x60

    const/4 v6, 0x1

    const/4 v10, 0x1

    const-wide/16 v11, 0x0

    invoke-static/range {v5 .. v14}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    :goto_141
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_144
    iget-object v0, p0, Lah/t2;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;

    iget-object v1, p0, Lah/t2;->c:Ljava/lang/Object;

    check-cast v1, Lkg/i3;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v2, v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;->b:Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Lkg/i3;->b(Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;)V

    invoke-virtual {v1}, Lkg/i3;->a()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_159
    iget-object v0, p0, Lah/t2;->b:Ljava/lang/Object;

    check-cast v0, Lkg/z0;

    iget-object v1, p0, Lah/t2;->c:Ljava/lang/Object;

    check-cast v1, Lkg/k;

    iget-object v0, v0, Lkg/z0;->r:Lpc/l;

    invoke-interface {v0, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_169
    iget-object v0, p0, Lah/t2;->b:Ljava/lang/Object;

    check-cast v0, Ldg/a;

    iget-object v1, p0, Lah/t2;->c:Ljava/lang/Object;

    check-cast v1, Landroidx/fragment/app/FragmentActivity;

    iget-object v2, v0, Ldg/a;->e:Ljava/lang/String;

    if-eqz v2, :cond_185

    new-instance v2, Lsh/e0;

    iget-object v4, v0, Ldg/a;->b:Ljava/lang/String;

    new-instance v5, Lah/u2;

    invoke-direct {v5, v3, v0, v1}, Lah/u2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v2, v4, v5}, Lsh/e0;-><init>(Ljava/lang/String;Lpc/l;)V

    invoke-virtual {v2, v1}, Lsh/e0;->m(Landroid/app/Activity;)V

    goto :goto_18f

    :cond_185
    sget-object v2, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v2, Lah/v2;

    invoke-direct {v2, v1, v3}, Lah/v2;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v2}, Lah/b3;->i(Ldg/a;Lpc/a;)V

    :goto_18f
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_192
    .packed-switch 0x0
        :pswitch_169
        :pswitch_159
        :pswitch_144
        :pswitch_94
        :pswitch_86
        :pswitch_76
        :pswitch_68
    .end packed-switch
.end method
