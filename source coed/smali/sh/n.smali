###### Class sh.n (sh.n)
.class public final Lsh/n;
.super Lsh/d;


# instance fields
.field public final e:Ljava/lang/Object;

.field public final f:Lfg/c;

.field public final g:Z

.field public h:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;Lfg/c;Z)V
    .registers 5

    const/16 v0, 0x13

    invoke-direct {p0, v0}, Lsh/d;-><init>(I)V

    iput-object p1, p0, Lsh/n;->e:Ljava/lang/Object;

    iput-object p2, p0, Lsh/n;->f:Lfg/c;

    iput-boolean p3, p0, Lsh/n;->g:Z

    const p1, 0x7f0d0083

    iput p1, p0, Lsh/n;->h:I

    return-void
.end method


# virtual methods
.method public final h()I
    .registers 2

    iget v0, p0, Lsh/n;->h:I

    return v0
.end method

.method public final m(Landroid/app/Activity;)V
    .registers 12

    sget-boolean v0, Lvh/m1;->a:Z

    invoke-static {p1}, Lvh/m1;->y(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_d

    const v0, 0x7f0d0084

    iput v0, p0, Lsh/n;->h:I

    :cond_d
    invoke-super {p0, p1}, Lsh/d;->m(Landroid/app/Activity;)V

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    goto :goto_17

    :cond_16
    move-object v0, v1

    :goto_17
    const v2, 0x7f0a04ec

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v2, Loh/o2;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Loh/o2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_2c

    goto :goto_2d

    :cond_2c
    move-object v0, v1

    :goto_2d
    const v2, 0x7f0a0721

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iget-object v2, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v2, :cond_3b

    goto :goto_3c

    :cond_3b
    move-object v2, v1

    :goto_3c
    const v4, 0x7f0a0722

    invoke-virtual {v2, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iget-object v4, p0, Lsh/n;->e:Ljava/lang/Object;

    instance-of v5, v4, Ljh/j;

    const/16 v6, 0x8

    const/4 v7, 0x0

    if-eqz v5, :cond_5d

    sget-object v5, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->k()Z

    move-result v5

    if-eqz v5, :cond_5d

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v2, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_7b

    :cond_5d
    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v2, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v2, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->l:Landroid/view/View;

    if-eqz v0, :cond_6c

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    goto :goto_6d

    :cond_6c
    move-object v0, v1

    :goto_6d
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-virtual {v0, v7, v7, v7, v7}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    const/4 v5, -0x1

    iput v5, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iput v5, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-virtual {v2, v7}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setPosterAllowed(Z)V

    move-object v0, v2

    :goto_7b
    invoke-virtual {v0, v7}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setMaxPrevShows(I)V

    invoke-virtual {v0, v7}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setMaxNextShows(I)V

    invoke-virtual {v0, v7}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setWithHints(Z)V

    invoke-virtual {v0, v7}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setVideoPreviewAllowed(Z)V

    const/16 v2, 0xe

    invoke-static {v0, v4, v1, v2}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/Object;Lpc/a;I)V

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_91

    goto :goto_92

    :cond_91
    move-object v0, v1

    :goto_92
    const v2, 0x7f0a0720

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iget-object v2, p0, Lsh/n;->f:Lfg/c;

    if-eqz v0, :cond_fd

    if-eqz v2, :cond_a4

    iget-object v4, v2, Lfg/c;->p:Ljava/lang/String;

    goto :goto_a5

    :cond_a4
    move-object v4, v1

    :goto_a5
    if-eqz v4, :cond_fa

    sget-object v4, Lkg/g3;->w0:Lkg/g3;

    invoke-virtual {v4, v3}, Lkg/g3;->l(Z)Z

    move-result v4

    if-eqz v4, :cond_b0

    goto :goto_fa

    :cond_b0
    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    sget-boolean v4, Ljg/d;->a:Z

    if-eqz v4, :cond_c4

    invoke-static {}, Llh/b0;->b()Landroid/net/Uri;

    move-result-object v4

    if-eqz v4, :cond_c2

    invoke-virtual {v4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_c6

    :cond_c2
    move-object v4, v1

    goto :goto_c6

    :cond_c4
    iget-object v4, v2, Lfg/c;->p:Ljava/lang/String;

    :goto_c6
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v5

    new-instance v8, Lh3/g$a;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v4, v8, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v8, v0}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    invoke-virtual {v8, v3}, Lh3/g$a;->b(Z)V

    new-instance v0, Llh/c;

    invoke-direct {v0}, Llh/c;-><init>()V

    new-array v4, v3, [Lk3/b;

    aput-object v0, v4, v7

    invoke-static {v4}, Ldc/k;->C([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lm3/b;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v8, Lh3/g$a;->f:Ljava/util/List;

    invoke-virtual {v8}, Lh3/g$a;->a()Lh3/g;

    move-result-object v0

    invoke-interface {v5, v0}, Ly2/d;->a(Lh3/g;)Lh3/d;

    goto :goto_fd

    :cond_fa
    :goto_fa
    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_fd
    :goto_fd
    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_102

    goto :goto_103

    :cond_102
    move-object v0, v1

    :goto_103
    const v4, 0x7f0a071f

    invoke-virtual {v0, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-boolean v4, p0, Lsh/n;->g:Z

    if-eqz v4, :cond_1c9

    instance-of v4, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v4, :cond_1c5

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_117

    goto :goto_118

    :cond_117
    move-object v0, v1

    :goto_118
    const v4, 0x7f0a035a

    invoke-virtual {v0, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-array v4, v3, [Landroid/view/View;

    aput-object v0, v4, v7

    invoke-static {v4}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v4, Lcom/applovin/impl/mediation/debugger/ui/testmode/b;

    const/4 v5, 0x2

    invoke-direct {v4, p1, v5}, Lcom/applovin/impl/mediation/debugger/ui/testmode/b;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_134

    goto :goto_135

    :cond_134
    move-object v0, v1

    :goto_135
    const v4, 0x7f0a037b

    invoke-virtual {v0, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-array v4, v3, [Landroid/view/View;

    aput-object v0, v4, v7

    invoke-static {v4}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v4, Lcom/applovin/impl/mediation/debugger/ui/testmode/c;

    invoke-direct {v4, p1, v3}, Lcom/applovin/impl/mediation/debugger/ui/testmode/c;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_150

    goto :goto_151

    :cond_150
    move-object v0, v1

    :goto_151
    const v4, 0x7f0a0361

    invoke-virtual {v0, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-array v4, v3, [Landroid/view/View;

    aput-object v0, v4, v7

    invoke-static {v4}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v4, Lcom/applovin/impl/mediation/debugger/ui/testmode/d;

    const/4 v5, 0x4

    invoke-direct {v4, p1, v5}, Lcom/applovin/impl/mediation/debugger/ui/testmode/d;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_16d

    goto :goto_16e

    :cond_16d
    move-object v0, v1

    :goto_16e
    const v4, 0x7f0a036c

    invoke-virtual {v0, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v2, :cond_187

    new-array v4, v3, [Landroid/view/View;

    aput-object v0, v4, v7

    invoke-static {v4}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v4, Loh/q3;

    invoke-direct {v4, v3, p1, p0}, Loh/q3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_18a

    :cond_187
    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    :goto_18a
    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_18f

    goto :goto_190

    :cond_18f
    move-object v0, v1

    :goto_190
    const v4, 0x7f0a035e

    invoke-virtual {v0, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    if-nez v2, :cond_19f

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1cc

    :cond_19f
    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->e:Lah/i0;

    iget-object v2, v2, Lfg/c;->i:Ljava/lang/String;

    invoke-static {v4, v2}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v2

    if-nez v2, :cond_1b2

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1cc

    :cond_1b2
    new-array v4, v3, [Landroid/view/View;

    aput-object v0, v4, v7

    invoke-static {v4}, Lvh/m1;->a([Landroid/view/View;)V

    invoke-virtual {v0, v2}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    new-instance v4, Loh/x1;

    invoke-direct {v4, v3, v2, p1}, Loh/x1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1cc

    :cond_1c5
    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1cc

    :cond_1c9
    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    :goto_1cc
    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_1d1

    move-object v1, p1

    :cond_1d1
    invoke-virtual {v1}, Lsh/w4;->show()V

    return-void
.end method
