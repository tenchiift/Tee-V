###### Class ah.u1 (ah.u1)
.class public final synthetic Lah/u1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/u1;->a:I

    iput-object p1, p0, Lah/u1;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lah/u1;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    iget-object v4, p0, Lah/u1;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_18a

    check-cast v4, Lwh/f0;

    invoke-static {}, Lwh/p0;->b()V

    invoke-virtual {v4}, Lwh/f0;->invoke()Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_15
    check-cast v4, Lwh/k0;

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lwh/k0$a;

    invoke-direct {v2, v4}, Lwh/k0$a;-><init>(Lwh/k0;)V

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_39

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_44

    :cond_39
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_44
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_47
    check-cast v4, Lwh/e;

    invoke-virtual {v4}, Lwh/e;->b()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_4f
    check-cast v4, Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    :cond_5a
    :goto_5a
    if-ge v1, v2, :cond_6d

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v1, v1, 0x1

    move-object v5, v3

    check-cast v5, Lng/e;

    iget-boolean v5, v5, Lng/e;->k:Z

    if-eqz v5, :cond_5a

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5a

    :cond_6d
    return-object v0

    :pswitch_6e
    check-cast v4, Landroid/app/Activity;

    sget-boolean v0, Lvh/m1;->a:Z

    const-string v0, "Requesting new feature"

    invoke-static {v4, v0}, Lvh/m1;->k(Landroid/app/Activity;Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_7a
    check-cast v4, Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-wide v2, 0x1200000000L

    sget-object v4, Lxa/b;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0

    :pswitch_90
    check-cast v4, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    iput-boolean v3, v4, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->u:Z

    iget-object v0, v4, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->s:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-nez v0, :cond_99

    goto :goto_9a

    :cond_99
    move-object v2, v0

    :goto_9a
    sget v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    invoke-virtual {v2, v3}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_a2
    check-cast v4, Lqh/a;

    invoke-virtual {v4, v2}, Lqh/a;->a(Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_aa
    check-cast v4, Loh/d4;

    iget-object v0, v4, Loh/d4;->l0:Ljh/j;

    if-nez v0, :cond_b1

    move-object v0, v2

    :cond_b1
    const/4 v1, 0x6

    invoke-static {v4, v0, v2, v1}, Loh/d4;->V(Loh/d4;Ljh/j;Ljh/j;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_b8
    check-cast v4, Loh/p3;

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iget-object v1, v4, Loh/p3;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x7f040087

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v0, v0, Landroid/util/TypedValue;->data:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_d2
    check-cast v4, Lng/e;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4, v3}, Lah/v1;->i(Lng/e;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_e4
    check-cast v4, Lnh/d0;

    iget-object v0, v4, Lnh/d0;->a:Lnh/u;

    sget-object v1, Lkg/e3;->i:Lkg/e3;

    invoke-virtual {v0, v1}, Lnh/u;->j(Lkg/e3;)Z

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_f0
    check-cast v4, Lmg/h;

    iget-object v0, v4, Lmg/h;->e:Lpc/a;

    if-eqz v0, :cond_f9

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_f9
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_fc
    check-cast v4, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

    new-instance v0, Lkg/e1;

    invoke-direct {v0}, Lkg/e1;-><init>()V

    iget-object v1, v4, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->a:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0, v1, v2}, Lkg/z0;->a(Landroid/app/Activity;Lkg/z0;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_10b
    check-cast v4, Lkg/k;

    sget-object v0, Lah/x3;->a:Lcc/n;

    iget-object v0, v4, Lkg/k;->a:Landroid/app/Activity;

    new-instance v1, Lkg/r;

    invoke-direct {v1, v4, v3}, Lkg/r;-><init>(Lkg/k;I)V

    invoke-static {v0, v1}, Lah/x3;->f(Landroid/app/Activity;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_11c
    check-cast v4, Lstudio/scillarium/ottnavigator/f;

    invoke-virtual {v4, v1}, Lstudio/scillarium/ottnavigator/f;->g(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_124
    check-cast v4, Lstudio/scillarium/ottnavigator/b;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    :try_start_128
    invoke-static {v4}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v0

    invoke-interface {v0}, Ly2/d;->d()Lcoil/memory/MemoryCache;

    move-result-object v0

    if-eqz v0, :cond_138

    invoke-interface {v0}, Lcoil/memory/MemoryCache;->clear()V
    :try_end_135
    .catch Ljava/lang/Exception; {:try_start_128 .. :try_end_135} :catch_136

    goto :goto_138

    :catch_136
    sget-object v0, Lag/g0;->c:Lcc/n;

    :cond_138
    :goto_138
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_13b
    check-cast v4, Lfh/g$b;

    iget-object v0, v4, Lfh/g$b;->a:Ljava/lang/String;

    if-nez v0, :cond_144

    sget-object v0, Ldc/u;->a:Ldc/u;

    goto :goto_17f

    :cond_144
    sget-object v1, Llg/a;->a:Lag/x;

    sget-object v1, Lnl;->a:Lnl;

    invoke-virtual {v1, v0}, Lnl;->o(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v3, v4, Lfh/g$b;->b:Ljava/lang/String;

    if-nez v3, :cond_151

    goto :goto_155

    :cond_151
    invoke-virtual {v1, v3}, Lnl;->o(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_155
    const-string v1, "="

    const-string v3, " "

    if-nez v2, :cond_16f

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_17f

    :cond_16f
    invoke-static {v3, v0, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v2, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    :goto_17f
    return-object v0

    :pswitch_180
    check-cast v4, Lah/v1$a;

    iget-object v0, v4, Lah/v1$a;->b:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_18a
    .packed-switch 0x0
        :pswitch_180
        :pswitch_13b
        :pswitch_124
        :pswitch_11c
        :pswitch_10b
        :pswitch_fc
        :pswitch_f0
        :pswitch_e4
        :pswitch_d2
        :pswitch_b8
        :pswitch_aa
        :pswitch_a2
        :pswitch_90
        :pswitch_7a
        :pswitch_6e
        :pswitch_4f
        :pswitch_47
        :pswitch_15
    .end packed-switch
.end method
