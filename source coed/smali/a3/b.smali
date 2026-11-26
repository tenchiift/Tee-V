###### Class a3.b (a3.b)
.class public final synthetic La3/b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, La3/b;->a:I

    iput-object p1, p0, La3/b;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    iget v0, p0, La3/b;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v0, :pswitch_data_1da

    iget-object v0, p0, La3/b;->b:Ljava/lang/Object;

    check-cast v0, Lkg/k;

    check-cast p1, Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_17

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_68

    :cond_17
    iget-object v4, v0, Lkg/k;->a:Landroid/app/Activity;

    iget-object v5, v0, Lkg/k;->a:Landroid/app/Activity;

    :try_start_1b
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v4, p1, v3}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_22} :catch_23

    goto :goto_24

    :catch_23
    nop

    :goto_24
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Lvh/y;->e(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/16 v4, 0xa

    if-lt v3, v4, :cond_5c

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v3, Lkg/g3;->e1:Lkg/g3;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v3, p1}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    const/16 p1, 0x1f4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object v1, Lah/e2;->a:Lah/e2;

    new-instance v3, Lah/s;

    invoke-direct {v3, v2}, Lah/s;-><init>(I)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v3}, Lah/e2;->e(Ljava/lang/Number;Lpc/a;)V

    iget-object p1, v0, Lkg/k;->j:Lpc/a;

    if-eqz p1, :cond_59

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_59
    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_68

    :cond_5c
    sget-boolean p1, Lvh/m1;->a:Z

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const p1, 0x7f130197

    invoke-static {p1, v5, v1}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_68
    return-object p1

    :pswitch_69
    iget-object v0, p0, La3/b;->b:Ljava/lang/Object;

    check-cast v0, Landroid/util/JsonWriter;

    check-cast p1, Lag/z$a;

    iget-object v1, p1, Lag/z$a;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object p1, p1, Lag/z$a;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_81
    iget-object v0, p0, La3/b;->b:Ljava/lang/Object;

    check-cast v0, Lnh/o;

    iget-object v0, v0, Lnh/o;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v1}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_97

    const v2, 0x7f130420

    goto :goto_9a

    :cond_97
    const v2, 0x7f13041c

    :goto_9a
    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f130421

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    int-to-long v5, p1

    invoke-static {v5, v6, v4}, Lvh/j1;->g(JLandroid/content/res/Resources;)Ljava/lang/String;

    move-result-object p1

    const-string v4, " "

    const-string v5, ". "

    invoke-static {v3, v4, p1, v5, v2}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_c6
    iget-object v0, p0, La3/b;->b:Ljava/lang/Object;

    check-cast v0, Lcg/z;

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    sget v1, Ljg/a;->b:I

    const/16 v4, 0x80

    and-int/2addr v1, v4

    if-ne v1, v4, :cond_14b

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    if-nez v1, :cond_e0

    goto :goto_14b

    :cond_e0
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->h:Lah/d5;

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lah/d5;->o(Ljava/lang/String;)Ljh/j;

    move-result-object v1

    if-nez v1, :cond_f2

    goto :goto_14b

    :cond_f2
    if-nez p1, :cond_fb

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_14b

    goto :goto_139

    :cond_fb
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1}, Ljh/j;->d()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10a

    goto :goto_139

    :cond_10a
    invoke-virtual {v1}, Ljh/j;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getTitle()Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, v1, Ljh/j;->c:Lfg/c;

    iget-object v2, v2, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v1, Ljh/j;->g:Ljava/lang/Integer;

    if-nez v0, :cond_128

    sget-object v0, Lstudio/scillarium/ottnavigator/c$b;->j:Lstudio/scillarium/ottnavigator/c$b;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c$b;->a:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    :cond_128
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_13b

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getIcon()Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    move-result-object p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->a(I)V

    :cond_139
    :goto_139
    const/4 v2, 0x1

    goto :goto_14b

    :cond_13b
    instance-of v1, v0, Lgg/a;

    if-eqz v1, :cond_139

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getIcon()Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    move-result-object p1

    check-cast v0, Lgg/a;

    iget v0, v0, Lgg/a;->a:I

    invoke-virtual {p1, v0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->d(I)V

    goto :goto_139

    :cond_14b
    :goto_14b
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_150
    iget-object v0, p0, La3/b;->b:Ljava/lang/Object;

    check-cast v0, Lag/a;

    check-cast p1, Ljava/lang/String;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/String;

    sget-object v5, Lah/x3;->c:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ljava/lang/String;

    sget-object v7, Lah/x3;->a:Lcc/n;

    sget-object v7, Lah/x3;->d:Lcc/n;

    invoke-virtual {v7}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_173

    goto :goto_174

    :cond_173
    move-object v5, v1

    :goto_174
    aput-object v5, v4, v2

    sget-object v5, Lah/x3;->a:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ljava/lang/String;

    sget-object v7, Lah/x3;->b:Lcc/n;

    invoke-virtual {v7}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_18e

    move-object v1, v5

    :cond_18e
    aput-object v1, v4, v3

    invoke-static {v4}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_19b

    goto :goto_1ca

    :cond_19b
    sget-object p1, Lag/g0;->c:Lcc/n;

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance p1, Lah/y3;

    invoke-direct {p1, v0}, Lah/y3;-><init>(Lag/a;)V

    const-wide/16 v4, 0x0

    cmp-long v0, v1, v4

    if-gtz v0, :cond_1be

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_1bc
    const/4 v2, 0x1

    goto :goto_1ca

    :cond_1be
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1bc

    :goto_1ca
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_1cf
    iget-object v0, p0, La3/b;->b:Ljava/lang/Object;

    check-cast v0, La3/d;

    check-cast p1, Ljava/io/IOException;

    iput-boolean v3, v0, La3/d;->k:Z

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_1da
    .packed-switch 0x0
        :pswitch_1cf
        :pswitch_150
        :pswitch_c6
        :pswitch_81
        :pswitch_69
    .end packed-switch
.end method
