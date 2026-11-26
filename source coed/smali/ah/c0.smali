###### Class ah.c0 (ah.c0)
.class public final synthetic Lah/c0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/c0;->a:I

    iput-object p1, p0, Lah/c0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lah/c0;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_1a4

    iget-object v0, p0, Lah/c0;->b:Ljava/lang/Object;

    check-cast v0, Lxg/c;

    check-cast p1, Ljava/util/List;

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lxg/c$b;

    invoke-direct {v3, p1, v0}, Lxg/c$b;-><init>(Ljava/util/List;Lxg/c;)V

    const-wide/16 v4, 0x0

    cmp-long p1, v1, v4

    if-gtz p1, :cond_2f

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3a

    :cond_2f
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_3a
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_3d
    iget-object v0, p0, Lah/c0;->b:Ljava/lang/Object;

    check-cast v0, Lwh/k;

    check-cast p1, Ljava/lang/String;

    sget-object v3, Lwh/a;->a:Lwh/t0;

    invoke-static {p1}, Lwh/t0$c;->a(Ljava/lang/String;)Lwh/t0;

    move-result-object p1

    invoke-static {p1}, Lwh/a;->d(Lwh/t0;)V

    sget-object p1, Lwh/a;->a:Lwh/t0;

    if-eqz p1, :cond_51

    const/4 v1, 0x1

    :cond_51
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lwh/k;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_5b
    iget-object v0, p0, Lah/c0;->b:Ljava/lang/Object;

    check-cast v0, Lvg/h0;

    check-cast p1, Ljava/io/Reader;

    const-wide v3, 0x3d8f00000000L

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v1, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object p1

    :try_start_71
    new-instance v1, Lvg/d0;

    invoke-direct {v1, p1, v0, v2}, Lvg/d0;-><init>(Landroid/util/JsonReader;Lvg/h0;I)V

    invoke-static {p1, v1}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_7b
    .catchall {:try_start_71 .. :try_end_7b} :catchall_81

    invoke-virtual {p1}, Landroid/util/JsonReader;->close()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_81
    move-exception v0

    :try_start_82
    throw v0
    :try_end_83
    .catchall {:try_start_82 .. :try_end_83} :catchall_83

    :catchall_83
    move-exception v1

    invoke-static {p1, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    :pswitch_88
    iget-object v0, p0, Lah/c0;->b:Ljava/lang/Object;

    check-cast v0, Lsh/w4;

    check-cast p1, Llh/a;

    if-nez p1, :cond_91

    goto :goto_af

    :cond_91
    iget p1, p1, Llh/a;->a:I

    const/4 v1, 0x3

    if-ne p1, v1, :cond_af

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    iget-object v1, v0, Lsh/w4;->a:Landroid/app/Activity;

    if-eqz p1, :cond_af

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_ac

    invoke-virtual {v1}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result p1

    if-eqz p1, :cond_af

    :cond_ac
    :try_start_ac
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_af
    .catch Ljava/lang/Exception; {:try_start_ac .. :try_end_af} :catch_af

    :catch_af
    :cond_af
    :goto_af
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_b2
    iget-object v0, p0, Lah/c0;->b:Ljava/lang/Object;

    check-cast v0, Loh/a3;

    check-cast p1, Ljava/lang/String;

    const-wide v1, 0x766500000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v0, p1}, Loh/a3;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_c8
    iget-object v0, p0, Lah/c0;->b:Ljava/lang/Object;

    check-cast v0, Loh/s2;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_f5

    sget-boolean p1, Lvh/m1;->a:Z

    invoke-virtual {v0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1302dc

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x7ae600000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :cond_f5
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_f8
    iget-object v0, p0, Lah/c0;->b:Ljava/lang/Object;

    check-cast v0, Lng/e;

    check-cast p1, Lsh/h$c;

    iget-object v0, v0, Lng/e;->a:Ljava/lang/String;

    sget-object v1, Lkg/f3;->o:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p1, v0}, Lsh/h$c;->a(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_110
    iget-object v0, p0, Lah/c0;->b:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/w;

    check-cast p1, Lsh/h$c;

    iget-boolean v0, v0, Lkotlin/jvm/internal/w;->a:Z

    invoke-virtual {p1, v0}, Lsh/h$c;->a(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_11e
    iget-object v0, p0, Lah/c0;->b:Ljava/lang/Object;

    check-cast v0, Lcg/z;

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    sget v3, Ljg/a;->b:I

    const/4 v4, 0x2

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_178

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v3

    if-nez v3, :cond_137

    goto :goto_178

    :cond_137
    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->e:Lah/i0;

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v3

    if-nez v3, :cond_149

    goto :goto_178

    :cond_149
    if-nez p1, :cond_152

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_178

    goto :goto_15e

    :cond_152
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, v3, Lng/e;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_160

    :goto_15e
    const/4 v1, 0x1

    goto :goto_178

    :cond_160
    iget-object v0, v3, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getTitle()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getIcon()Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    move-result-object p1

    invoke-virtual {p1, v3}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    goto :goto_15e

    :cond_178
    :goto_178
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_17d
    iget-object v0, p0, Lah/c0;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/c;

    check-cast p1, Landroid/view/View;

    sget-object v1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c;->m0:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_194
    iget-object v0, p0, Lah/c0;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashSet;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_data_1a4
    .packed-switch 0x0
        :pswitch_194
        :pswitch_17d
        :pswitch_11e
        :pswitch_110
        :pswitch_f8
        :pswitch_c8
        :pswitch_b2
        :pswitch_88
        :pswitch_5b
        :pswitch_3d
    .end packed-switch
.end method
