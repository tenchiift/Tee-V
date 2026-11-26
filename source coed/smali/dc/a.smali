###### Class dc.a (dc.a)
.class public final synthetic Ldc/a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Ldc/a;->a:I

    iput-object p1, p0, Ldc/a;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    iget v0, p0, Ldc/a;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_20e

    iget-object v0, p0, Ldc/a;->b:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/a0;

    check-cast p1, Llh/a;

    sget-object v3, Lag/g0;->c:Lcc/n;

    iget p1, p1, Llh/a;->a:I

    if-ne p1, v4, :cond_aa

    sget-object p1, Lcg/l;->f:Lcg/l;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object p1

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->e:Lah/i0;

    if-eqz p1, :cond_34

    iget-object v4, p1, Lcg/w;->c:Ljava/util/Map;

    if-eqz v4, :cond_34

    const-string v5, "channel"

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    goto :goto_35

    :cond_34
    move-object v4, v1

    :goto_35
    invoke-static {v3, v4}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v4

    if-eqz p1, :cond_48

    iget-object p1, p1, Lcg/w;->c:Ljava/util/Map;

    if-eqz p1, :cond_48

    const-string v5, "category"

    invoke-interface {p1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_49

    :cond_48
    move-object p1, v1

    :goto_49
    invoke-static {v3, p1, v1, v2}, Lah/i0;->g(Lah/i0;Ljava/lang/String;Ljava/lang/String;I)Lng/c;

    move-result-object p1

    if-nez p1, :cond_55

    if-eqz v4, :cond_54

    iget-object p1, v4, Lng/e;->f:Lng/c;

    goto :goto_55

    :cond_54
    move-object p1, v1

    :cond_55
    :goto_55
    iget-object v0, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Luh/g;

    if-eqz v0, :cond_aa

    iput-object v1, v0, Luh/g;->m:Lng/e;

    iget-object v1, v0, Luh/g;->f:Luh/d;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v2, v5

    const/16 v5, 0x1e

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v6

    div-long/2addr v2, v6

    invoke-static {v5}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v6

    mul-long v6, v6, v2

    iput-wide v6, v1, Luh/d;->e:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v2, v6

    invoke-static {v5}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v6

    div-long/2addr v2, v6

    invoke-static {v5}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v5

    mul-long v5, v5, v2

    const/16 v2, 0x168

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v2

    add-long/2addr v2, v5

    iput-wide v2, v1, Luh/d;->f:J

    invoke-virtual {v0}, Luh/g;->d()V

    if-eqz p1, :cond_a1

    invoke-virtual {v0, p1, v4}, Luh/g;->h(Lng/c;Lng/e;)V

    goto :goto_aa

    :cond_a1
    iget-object p1, v1, Luh/d;->d:Lng/c;

    if-eqz p1, :cond_aa

    iget-object v1, v1, Luh/d;->c:Lng/e;

    invoke-virtual {v0, p1, v1}, Luh/g;->h(Lng/c;Lng/e;)V

    :cond_aa
    :goto_aa
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_ad
    iget-object v0, p0, Ldc/a;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v2, :cond_bc

    move-object v2, v1

    :cond_bc
    invoke-virtual {v2}, Lnh/u;->c()J

    move-result-wide v4

    long-to-float v2, v4

    mul-float v2, v2, p1

    float-to-long v4, v2

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v2, :cond_c9

    move-object v2, v1

    :cond_c9
    invoke-virtual {v2}, Lnh/u;->h()Z

    move-result v2

    if-eqz v2, :cond_103

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v2, :cond_d4

    move-object v2, v1

    :cond_d4
    iget-object v2, v2, Lnh/u;->y:Log/i0$b;

    if-eqz v2, :cond_db

    iget-wide v2, v2, Log/i0$b;->a:J

    goto :goto_dd

    :cond_db
    const-wide/16 v2, 0x0

    :goto_dd
    sget-object v6, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    sub-long/2addr v6, v2

    add-long/2addr v6, v4

    invoke-static {v6, v7}, Lvh/j1;->e(J)Ljava/lang/String;

    move-result-object v2

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g:Lcom/ramotion/fluidslider/FluidSlider;

    if-nez v0, :cond_f1

    goto :goto_f2

    :cond_f1
    move-object v1, v0

    :goto_f2
    const v0, 0x3f7ae148    # 0.98f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_ff

    const-string p1, "\u00ab "

    invoke-static {p1, v2}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_ff
    invoke-virtual {v1, v2}, Lcom/ramotion/fluidslider/FluidSlider;->setBubbleText(Ljava/lang/String;)V

    goto :goto_11e

    :cond_103
    invoke-static {v4, v5}, Lvh/j1;->h(J)Ljava/lang/String;

    move-result-object p1

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g:Lcom/ramotion/fluidslider/FluidSlider;

    if-nez v0, :cond_10c

    goto :goto_10d

    :cond_10c
    move-object v1, v0

    :goto_10d
    const-string v0, "0:"

    invoke-static {p1, v0, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_11b

    const/16 v0, 0x3a

    invoke-static {v0, p1, p1}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_11b
    invoke-virtual {v1, p1}, Lcom/ramotion/fluidslider/FluidSlider;->setBubbleText(Ljava/lang/String;)V

    :goto_11e
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_121
    iget-object v0, p0, Ldc/a;->b:Ljava/lang/Object;

    check-cast v0, Loh/p1$c;

    check-cast p1, Ljh/j;

    iget-object v1, v0, Loh/p1$c;->m:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    new-instance v2, Ljg/p0;

    const/4 v3, 0x5

    invoke-direct {v2, v3, v0, p1}, Ljg/p0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/4 v3, 0x6

    invoke-static {v1, p1, v2, v3}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/Object;Lpc/a;I)V

    iget-object v1, v0, Loh/p1$c;->l:Landroid/widget/TextView;

    iget-object v2, v0, Loh/p1$c;->j:Lmh/p;

    iget-object v3, v2, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v3, :cond_140

    invoke-virtual {v3}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getSelectedPosition()I

    move-result v3

    goto :goto_141

    :cond_140
    const/4 v3, -0x1

    :goto_141
    add-int/2addr v3, v4

    iget-object v2, v2, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " / "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p1}, Loh/p1$c;->a(Ljh/j;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_165
    iget-object v0, p0, Ldc/a;->b:Ljava/lang/Object;

    check-cast v0, Lng/c;

    check-cast p1, Lsh/h$c;

    const-wide v1, 0x722200000000L    # 6.20004730204233E-310

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v0}, Lng/c;->p()Lah/r;

    move-result-object v0

    iget-object v0, v0, Lah/r;->h:Ljava/lang/Boolean;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p1, v0}, Lsh/h$c;->a(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_187
    iget-object v0, p0, Ldc/a;->b:Ljava/lang/Object;

    check-cast v0, Lcg/z;

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v0

    sget v1, Ljg/a;->b:I

    and-int/2addr v1, v2

    if-ne v1, v2, :cond_1ea

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    if-nez v1, :cond_1a3

    goto :goto_1ea

    :cond_1a3
    sget-object v1, Lkg/g3;->L1:Lkg/g3;

    invoke-virtual {v1, v4}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_1ac

    goto :goto_1ea

    :cond_1ac
    if-nez p1, :cond_1b1

    if-eqz v0, :cond_1ea

    goto :goto_1c9

    :cond_1b1
    if-nez v0, :cond_1b4

    goto :goto_1ea

    :cond_1b4
    sget-object v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->f:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;

    invoke-static {v1, v0}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;->a(Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;Ljava/lang/String;)Lng/c;

    move-result-object v0

    if-nez v0, :cond_1bd

    goto :goto_1ea

    :cond_1bd
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    iget-object v2, v0, Lng/c;->c:Ljava/lang/String;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1cb

    :goto_1c9
    const/4 v3, 0x1

    goto :goto_1ea

    :cond_1cb
    iget-object v1, v0, Lng/c;->c:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getTitle()Landroid/widget/TextView;

    move-result-object v1

    iget-object v2, v0, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lng/c;->a:Log/i;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getIcon()Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    move-result-object p1

    iget-object v0, v0, Lng/c;->a:Log/i;

    iget v0, v0, Log/i;->b:I

    invoke-virtual {p1, v0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->a(I)V

    goto :goto_1c9

    :cond_1ea
    :goto_1ea
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_1ef
    iget-object v0, p0, Ldc/a;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedList;

    check-cast p1, Ljh/j;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1fd

    const/4 v3, 0x1

    goto :goto_200

    :cond_1fd
    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    :goto_200
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_205
    iget-object v0, p0, Ldc/a;->b:Ljava/lang/Object;

    check-cast v0, Ldc/b;

    invoke-static {v0, p1}, Ldc/b;->a(Ldc/b;Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1

    :pswitch_data_20e
    .packed-switch 0x0
        :pswitch_205
        :pswitch_1ef
        :pswitch_187
        :pswitch_165
        :pswitch_121
        :pswitch_ad
    .end packed-switch
.end method
