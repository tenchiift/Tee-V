###### Class uh.g (uh.g)
.class public final Luh/g;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Luh/i;

.field public final c:Lsh/e4;

.field public final d:Lhh/q;

.field public final e:Lah/s4;

.field public final f:Luh/d;

.field public final g:Lcc/n;

.field public final h:Z

.field public final i:Z

.field public final j:Z

.field public final k:Lcc/n;

.field public final l:Lcc/n;

.field public m:Lng/e;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Luh/i;ZLng/e;Lng/c;Lsh/e4;Lhh/q;Lah/s4;Z)V
    .registers 16

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Luh/g;->a:Landroid/app/Activity;

    iput-object p2, p0, Luh/g;->b:Luh/i;

    iput-object p6, p0, Luh/g;->c:Lsh/e4;

    iput-object p7, p0, Luh/g;->d:Lhh/q;

    iput-object p8, p0, Luh/g;->e:Lah/s4;

    new-instance v0, Luh/d;

    sget-object p6, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p6

    sget-wide v1, Lag/g0;->a:J

    add-long/2addr p6, v1

    const/16 p8, 0x1e

    invoke-static {p8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p8

    invoke-static {p8}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v1

    div-long/2addr p6, v1

    invoke-static {p8}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v1

    mul-long v2, v1, p6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p6

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr p6, v4

    invoke-static {p8}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v4

    div-long/2addr p6, v4

    invoke-static {p8}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v4

    mul-long v4, v4, p6

    const/16 p6, 0x168

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    invoke-static {p6}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide p6

    add-long/2addr v4, p6

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Luh/d;-><init>(Landroid/app/Activity;JJ)V

    iput-object v0, p0, Luh/g;->f:Luh/d;

    new-instance p1, Lah/c5;

    const/16 p6, 0xc

    invoke-direct {p1, p0, p6}, Lah/c5;-><init>(Ljava/lang/Object;I)V

    new-instance p6, Lcc/n;

    invoke-direct {p6, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p6, p0, Luh/g;->g:Lcc/n;

    sget-object p1, Lkg/g3;->j4:Lkg/g3;

    const/4 p6, 0x1

    invoke-virtual {p1, p6}, Lkg/g3;->l(Z)Z

    move-result p1

    iput-boolean p1, p0, Luh/g;->j:Z

    new-instance p1, Lah/p1;

    const/16 p7, 0xf

    invoke-direct {p1, p0, p7}, Lah/p1;-><init>(Ljava/lang/Object;I)V

    new-instance p7, Lcc/n;

    invoke-direct {p7, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p7, p0, Luh/g;->k:Lcc/n;

    new-instance p1, Lah/s;

    const/16 p7, 0x10

    invoke-direct {p1, p7}, Lah/s;-><init>(I)V

    new-instance p7, Lcc/n;

    invoke-direct {p7, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p7, p0, Luh/g;->l:Lcc/n;

    iget-object p1, p2, Luh/i;->a:Landroid/app/Dialog;

    new-instance p7, Luh/e;

    invoke-direct {p7, p0}, Luh/e;-><init>(Luh/g;)V

    invoke-virtual {p1, p7}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    iget-object p1, p2, Luh/i;->k:Landroid/view/View;

    new-instance p7, Lcom/google/android/material/datepicker/q;

    const/4 p8, 0x6

    invoke-direct {p7, p0, p8}, Lcom/google/android/material/datepicker/q;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, p7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p2, Luh/i;->l:Landroid/view/View;

    new-instance p7, Lcom/applovin/impl/e9;

    const/4 p8, 0x4

    invoke-direct {p7, p0, p8}, Lcom/applovin/impl/e9;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, p7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p2, Luh/i;->m:Landroid/widget/TextView;

    new-instance p7, Loh/y3;

    invoke-direct {p7, p0, p8}, Loh/y3;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, p7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p2, Luh/i;->n:Landroid/view/View;

    new-instance p7, Lcom/google/android/material/textfield/a;

    const/4 p8, 0x5

    invoke-direct {p7, p0, p8}, Lcom/google/android/material/textfield/a;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, p7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p2, Luh/i;->o:Landroid/view/View;

    new-instance p7, Loh/o2;

    const/4 v0, 0x2

    invoke-direct {p7, p0, v0}, Loh/o2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, p7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p2, Luh/i;->e:Ljava/util/ArrayList;

    iget-object p7, p2, Luh/i;->f:Luh/c;

    invoke-static {p1, p7}, Ldc/s;->m0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    iget-object p2, p2, Luh/i;->g:Ljava/util/ArrayList;

    invoke-static {p2, p1}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 p7, 0x0

    const/4 v1, 0x0

    :goto_d3
    if-ge v1, p2, :cond_e7

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Luh/b;

    new-instance v3, Lgh/h;

    const/16 v4, 0xa

    invoke-direct {v3, p0, v4}, Lgh/h;-><init>(Ljava/lang/Object;I)V

    iput-object v3, v2, Luh/b;->g:Lpc/l;

    goto :goto_d3

    :cond_e7
    sget-object p1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p1

    if-eqz p1, :cond_10e

    iget-object p1, p0, Luh/g;->b:Luh/i;

    iget-object p1, p1, Luh/i;->k:Landroid/view/View;

    const p2, 0x3f4ccccd    # 0.8f

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    iget-object p1, p0, Luh/g;->b:Luh/i;

    iget-object p1, p1, Luh/i;->l:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    iget-object p1, p0, Luh/g;->b:Luh/i;

    iget-object p1, p1, Luh/i;->n:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    iget-object p1, p0, Luh/g;->b:Luh/i;

    iget-object p1, p1, Luh/i;->o:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    :cond_10e
    iget-object p1, p0, Luh/g;->b:Luh/i;

    iget-object p1, p1, Luh/i;->f:Luh/c;

    iget-object p1, p1, Luh/b;->a:Landroid/view/View;

    new-instance p2, Loh/q2;

    invoke-direct {p2, p0, v0}, Loh/q2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Luh/g;->b:Luh/i;

    iget-object p1, p1, Luh/i;->f:Luh/c;

    iget-object p1, p1, Luh/b;->a:Landroid/view/View;

    invoke-virtual {p1, p7}, Landroid/view/View;->setFocusable(Z)V

    iget-object p1, p0, Luh/g;->b:Luh/i;

    iget-object p1, p1, Luh/i;->e:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v1, 0x0

    :goto_12e
    const/4 v2, 0x3

    if-ge v1, p2, :cond_149

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v1, v1, 0x1

    check-cast v3, Luh/b;

    iget-object v4, v3, Luh/b;->a:Landroid/view/View;

    new-instance v5, Ljg/v1;

    invoke-direct {v5, v2, v3, p0}, Ljg/v1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v3, Luh/b;->a:Landroid/view/View;

    invoke-virtual {v2, p7}, Landroid/view/View;->setFocusable(Z)V

    goto :goto_12e

    :cond_149
    iget-object p1, p0, Luh/g;->b:Luh/i;

    iget-object p1, p1, Luh/i;->g:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v1, 0x0

    :goto_152
    if-ge v1, p2, :cond_16c

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v1, v1, 0x1

    check-cast v3, Luh/b;

    iget-object v4, v3, Luh/b;->a:Landroid/view/View;

    new-instance v5, Lsh/g0;

    invoke-direct {v5, v2, v3, p0}, Lsh/g0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v3, v3, Luh/b;->a:Landroid/view/View;

    invoke-virtual {v3, p7}, Landroid/view/View;->setFocusable(Z)V

    goto :goto_152

    :cond_16c
    iget-object p1, p0, Luh/g;->b:Luh/i;

    iget-object p1, p1, Luh/i;->c:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    sget-object p2, Lkg/g3;->g4:Lkg/g3;

    invoke-virtual {p2, p6}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object p2

    const-string v1, "top"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/16 v2, 0x8

    const/16 v3, 0x78

    const/16 v4, 0xdc

    if-eqz v1, :cond_1b2

    iput-boolean p6, p0, Luh/g;->h:Z

    sget-boolean p2, Lvh/m1;->a:Z

    iget-boolean p2, p0, Luh/g;->j:Z

    if-eqz p2, :cond_194

    const/16 v3, 0xdc

    :cond_194
    invoke-static {v3}, Lvh/m1;->m(I)I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput p7, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object p2, p0, Luh/g;->b:Luh/i;

    iget-object p2, p2, Luh/i;->j:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x30

    iput v1, p2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget-object v1, p0, Luh/g;->b:Luh/i;

    iget-object v1, v1, Luh/i;->j:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    invoke-virtual {v1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1ed

    :cond_1b2
    const-string v1, "bottom"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1e2

    iput-boolean p6, p0, Luh/g;->i:Z

    iput p7, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    sget-boolean p2, Lvh/m1;->a:Z

    iget-boolean p2, p0, Luh/g;->j:Z

    if-eqz p2, :cond_1c6

    const/16 v3, 0xdc

    :cond_1c6
    invoke-static {v3}, Lvh/m1;->m(I)I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object p2, p0, Luh/g;->b:Luh/i;

    iget-object p2, p2, Luh/i;->j:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x50

    iput v1, p2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget-object v1, p0, Luh/g;->b:Luh/i;

    iget-object v1, v1, Luh/i;->j:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    invoke-virtual {v1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1ed

    :cond_1e2
    iget-object p2, p0, Luh/g;->b:Luh/i;

    iget-object p2, p2, Luh/i;->j:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    invoke-virtual {p2, v2}, Landroid/view/View;->setVisibility(I)V

    iput p7, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput p7, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    :goto_1ed
    iget-object p2, p0, Luh/g;->b:Luh/i;

    iget-object p2, p2, Luh/i;->c:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-boolean p1, p0, Luh/g;->j:Z

    if-eqz p1, :cond_216

    iget-object p1, p0, Luh/g;->b:Luh/i;

    iget-object p1, p1, Luh/i;->j:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    sget-boolean p2, Lvh/m1;->a:Z

    invoke-static {v4}, Lvh/m1;->m(I)I

    move-result p2

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object p2, p0, Luh/g;->b:Luh/i;

    iget-object p2, p2, Luh/i;->j:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    invoke-virtual {p2, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Luh/g;->b:Luh/i;

    iget-object p1, p1, Luh/i;->j:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    invoke-virtual {p1, p6}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setLargePreview(Z)V

    :cond_216
    iget-boolean p1, p0, Luh/g;->h:Z

    if-nez p1, :cond_21e

    iget-boolean p1, p0, Luh/g;->i:Z

    if-eqz p1, :cond_235

    :cond_21e
    iget-object p1, p0, Luh/g;->b:Luh/i;

    iget-object p1, p1, Luh/i;->j:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    invoke-static {p1, p3, v0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->h(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;ZI)V

    iget-object p1, p0, Luh/g;->b:Luh/i;

    iget-object p1, p1, Luh/i;->j:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    invoke-virtual {p1, p7}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->c(Z)V

    if-nez p9, :cond_235

    iget-object p1, p0, Luh/g;->b:Luh/i;

    iget-object p1, p1, Luh/i;->j:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    invoke-virtual {p1, p7}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setValidateNumOfConnectionsForPreview(Z)V

    :cond_235
    iget-object p1, p0, Luh/g;->b:Luh/i;

    iget-object p1, p1, Luh/i;->f:Luh/c;

    new-instance p2, Lch/g;

    invoke-direct {p2, p0, v2}, Lch/g;-><init>(Ljava/lang/Object;I)V

    iput-object p2, p1, Luh/c;->m:Lch/g;

    invoke-virtual {p0}, Luh/g;->d()V

    iget-object p1, p0, Luh/g;->f:Luh/d;

    iput-object p5, p1, Luh/d;->d:Lng/c;

    iget-object p1, p0, Luh/g;->b:Luh/i;

    iget-object p1, p1, Luh/i;->m:Landroid/widget/TextView;

    if-eqz p5, :cond_250

    iget-object p2, p5, Lng/c;->b:Ljava/lang/String;

    goto :goto_251

    :cond_250
    const/4 p2, 0x0

    :goto_251
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object p1, Ldc/u;->a:Ldc/u;

    invoke-virtual {p0, p1, p4}, Luh/g;->g(Ljava/util/List;Lng/e;)V

    new-instance p1, Lsh/x;

    iget-object p2, p0, Luh/g;->a:Landroid/app/Activity;

    invoke-direct {p1, p2}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance p2, Llh/u;

    invoke-direct {p2, p0, p1, p4, p8}, Llh/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {p2}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 13

    iget-object v0, p0, Luh/g;->b:Luh/i;

    iget-object v1, v0, Luh/i;->f:Luh/c;

    iget-object v2, v1, Luh/b;->f:Lng/e;

    if-nez v2, :cond_a

    goto/16 :goto_92

    :cond_a
    iget-object v3, p0, Luh/g;->l:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_28

    iget-object v3, p0, Luh/g;->m:Lng/e;

    invoke-static {v3, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_28

    iput-object v2, p0, Luh/g;->m:Lng/e;

    iget-object v0, v0, Luh/i;->j:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    invoke-static {v0, v2}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->i(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Lng/e;)V

    return-void

    :cond_28
    iget-object v0, v1, Luh/c;->n:Lng/h;

    iget-object v1, p0, Luh/g;->c:Lsh/e4;

    iget-object v3, p0, Luh/g;->f:Luh/d;

    if-nez v0, :cond_3a

    iget-object v0, v3, Luh/d;->d:Lng/c;

    if-nez v0, :cond_36

    iget-object v0, v2, Lng/e;->f:Lng/c;

    :cond_36
    invoke-virtual {v1, v2, v0}, Lsh/e4;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_3a
    invoke-virtual {v0}, Lng/h;->u()J

    move-result-wide v4

    invoke-virtual {v0}, Lng/h;->v()J

    move-result-wide v6

    sget-object v8, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sget-wide v10, Lag/g0;->a:J

    add-long/2addr v8, v10

    cmp-long v10, v4, v8

    if-gtz v10, :cond_5d

    cmp-long v4, v8, v6

    if-gtz v4, :cond_5d

    iget-object v0, v3, Luh/d;->d:Lng/c;

    if-nez v0, :cond_59

    iget-object v0, v2, Lng/e;->f:Lng/c;

    :cond_59
    invoke-virtual {v1, v2, v0}, Lsh/e4;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_5d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    invoke-virtual {v0}, Lng/h;->v()J

    move-result-wide v6

    cmp-long v1, v4, v6

    if-lez v1, :cond_93

    sget-object v1, Lah/r0;->a:Lah/r0$b;

    iget-object v1, p0, Luh/g;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Lng/h;->A()Lfg/c;

    move-result-object v0

    invoke-static {v1, v2, v0}, Lah/r0;->b(Landroid/app/Activity;Lng/e;Lfg/c;)Lcc/j;

    move-result-object v0

    if-eqz v0, :cond_92

    iget-object v1, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v1, Lfg/c;

    iget-object v0, v0, Lcc/j;->b:Ljava/lang/Object;

    check-cast v0, Lng/e;

    new-instance v2, Lng/h;

    invoke-direct {v2, v1}, Lng/h;-><init>(Lfg/c;)V

    iget-object v1, v3, Luh/d;->d:Lng/c;

    if-nez v1, :cond_8d

    iget-object v1, v0, Lng/e;->f:Lng/c;

    :cond_8d
    iget-object v3, p0, Luh/g;->d:Lhh/q;

    invoke-virtual {v3, v2, v0, v1}, Lhh/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_92
    :goto_92
    return-void

    :cond_93
    iget-object v1, p0, Luh/g;->e:Lah/s4;

    invoke-virtual {v1, v0}, Lah/s4;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final b()V
    .registers 23

    move-object/from16 v0, p0

    new-instance v1, Lsh/h;

    iget-object v2, v0, Luh/g;->f:Luh/d;

    iget-object v3, v2, Luh/d;->d:Lng/c;

    const/4 v4, 0x0

    if-eqz v3, :cond_e

    iget-object v3, v3, Lng/c;->b:Ljava/lang/String;

    goto :goto_f

    :cond_e
    move-object v3, v4

    :goto_f
    const/4 v5, 0x6

    invoke-direct {v1, v3, v4, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->e:Lah/i0;

    const/4 v5, 0x7

    invoke-static {v3, v5}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_23
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8a

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/c;

    iget-object v5, v3, Lng/c;->b:Ljava/lang/String;

    iget-object v6, v3, Lng/c;->c:Ljava/lang/String;

    iget-object v7, v2, Luh/d;->d:Lng/c;

    if-eqz v7, :cond_3a

    iget-object v7, v7, Lng/c;->c:Ljava/lang/String;

    goto :goto_3b

    :cond_3a
    move-object v7, v4

    :goto_3b
    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    iget-object v7, v2, Luh/d;->d:Lng/c;

    if-eqz v7, :cond_46

    iget-object v7, v7, Lng/c;->c:Ljava/lang/String;

    goto :goto_47

    :cond_46
    move-object v7, v4

    :goto_47
    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_51

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    move-object v12, v6

    goto :goto_52

    :cond_51
    move-object v12, v4

    :goto_52
    iget-object v6, v3, Lng/c;->a:Log/i;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v6, v6, Log/i;->b:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v6, Lah/b5;

    const/16 v7, 0xb

    invoke-direct {v6, v7, v0, v3}, Lah/b5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v18, 0xf39e

    const/4 v3, 0x0

    move-object v7, v4

    const/4 v4, 0x0

    move-object v9, v2

    move-object v2, v5

    const/4 v5, 0x0

    move-object/from16 v17, v6

    const/4 v6, 0x0

    move-object v10, v7

    const/4 v7, 0x0

    move-object v11, v9

    const/4 v9, 0x0

    move-object v14, v10

    const/4 v10, 0x0

    move-object v15, v11

    const/4 v11, 0x0

    move-object/from16 v16, v14

    const/4 v14, 0x0

    move-object/from16 v20, v15

    const/4 v15, 0x0

    move-object/from16 v21, v16

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v2, v20

    move-object/from16 v4, v21

    goto :goto_23

    :cond_8a
    iget-object v2, v0, Luh/g;->a:Landroid/app/Activity;

    invoke-virtual {v1, v2}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final c()V
    .registers 8

    iget-object v0, p0, Luh/g;->f:Luh/d;

    iget-object v1, v0, Luh/d;->g:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    iget-object v1, v0, Luh/d;->c:Lng/e;

    if-nez v1, :cond_c

    goto :goto_6f

    :cond_c
    iget-object v2, v0, Luh/d;->b:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    iget-object v3, p0, Luh/g;->k:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    sub-int v3, v2, v3

    :goto_20
    iget-object v4, p0, Luh/g;->b:Luh/i;

    if-ge v3, v2, :cond_40

    if-ltz v3, :cond_3d

    iget-object v4, v4, Luh/i;->e:Ljava/util/ArrayList;

    sub-int v5, v2, v3

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Luh/b;

    iget-object v5, v0, Luh/d;->b:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lng/e;

    invoke-virtual {v4, v5, v0}, Luh/b;->a(Lng/e;Luh/d;)V

    :cond_3d
    add-int/lit8 v3, v3, 0x1

    goto :goto_20

    :cond_40
    iget-object v3, v4, Luh/i;->f:Luh/c;

    invoke-virtual {v3, v1, v0}, Luh/b;->a(Lng/e;Luh/d;)V

    add-int/lit8 v1, v2, 0x1

    add-int/lit8 v3, v2, 0x9

    if-gt v1, v3, :cond_6f

    :goto_4b
    iget-object v5, v0, Luh/d;->b:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-le v5, v1, :cond_6a

    iget-object v5, v4, Luh/i;->g:Ljava/util/ArrayList;

    sub-int v6, v1, v2

    add-int/lit8 v6, v6, -0x1

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Luh/b;

    iget-object v6, v0, Luh/d;->b:Ljava/util/List;

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lng/e;

    invoke-virtual {v5, v6, v0}, Luh/b;->a(Lng/e;Luh/d;)V

    :cond_6a
    if-eq v1, v3, :cond_6f

    add-int/lit8 v1, v1, 0x1

    goto :goto_4b

    :cond_6f
    :goto_6f
    return-void
.end method

.method public final d()V
    .registers 15

    iget-object v0, p0, Luh/g;->f:Luh/d;

    iget-object v0, v0, Luh/d;->h:La7/b;

    iget-object v1, p0, Luh/g;->b:Luh/i;

    iget-object v1, v1, Luh/i;->d:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_16
    const-string v7, "time_head"

    if-ge v6, v4, :cond_38

    invoke-virtual {v1, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    iget-object v9, v0, La7/b;->a:Ljava/lang/Object;

    check-cast v9, Ljava/util/HashMap;

    invoke-virtual {v9, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_30

    new-instance v10, Ljava/util/LinkedList;

    invoke-direct {v10}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {v9, v7, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_30
    check-cast v10, Ljava/util/LinkedList;

    invoke-virtual {v10, v8}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_16

    :cond_38
    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    const/4 v0, 0x0

    :goto_3c
    const/16 v1, 0xd

    if-ge v0, v1, :cond_c3

    iget-object v1, p0, Luh/g;->f:Luh/d;

    iget-object v1, v1, Luh/d;->h:La7/b;

    iget-object v1, v1, La7/b;->a:Ljava/lang/Object;

    check-cast v1, Ljava/util/HashMap;

    invoke-virtual {v1, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/LinkedList;

    if-eqz v1, :cond_5e

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_57

    goto :goto_5e

    :cond_57
    invoke-virtual {v1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_87

    :cond_5e
    :goto_5e
    new-instance v1, Landroid/widget/TextView;

    iget-object v4, p0, Luh/g;->a:Landroid/app/Activity;

    invoke-direct {v1, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const v4, 0x3f4ccccd    # 0.8f

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextScaleX(F)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setAlpha(F)V

    sget-object v4, Lvh/m1;->b:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Typeface;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v4, 0x800003

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    :goto_87
    check-cast v1, Landroid/widget/TextView;

    iget-object v4, p0, Luh/g;->f:Luh/d;

    iget-wide v8, v4, Luh/d;->e:J

    int-to-long v10, v0

    const/16 v4, 0x1e

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v12

    mul-long v12, v12, v10

    add-long/2addr v12, v8

    sget-boolean v4, Lvh/j1;->a:Z

    invoke-static {v12, v13, v4}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v4, p0, Luh/g;->b:Luh/i;

    iget-object v4, v4, Luh/i;->d:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v8, p0, Luh/g;->f:Luh/d;

    iget-object v8, v8, Luh/d;->i:Lcc/n;

    invoke-virtual {v8}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    const/4 v9, -0x2

    invoke-direct {v6, v8, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_3c

    :cond_c3
    iget-object v0, p0, Luh/g;->b:Luh/i;

    iget-object v0, v0, Luh/i;->b:Landroid/widget/TextView;

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v1, v6

    iget-object v4, p0, Luh/g;->f:Luh/d;

    iget-wide v6, v4, Luh/d;->e:J

    invoke-static {v3}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v8

    add-long/2addr v8, v6

    cmp-long v4, v1, v8

    if-gtz v4, :cond_100

    cmp-long v4, v6, v1

    if-gtz v4, :cond_100

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v1, v6

    invoke-static {v1, v2}, Lvh/j1;->m(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    sget-boolean v2, Lvh/j1;->a:Z

    invoke-static {v6, v7, v2}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v2

    const-string v4, " "

    invoke-static {v1, v4, v2}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_108

    :cond_100
    iget-object v1, p0, Luh/g;->f:Luh/d;

    iget-wide v1, v1, Luh/d;->e:J

    invoke-static {v1, v2}, Lvh/j1;->m(J)Ljava/lang/String;

    move-result-object v1

    :goto_108
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v0, v6

    iget-object v2, p0, Luh/g;->f:Luh/d;

    iget-wide v6, v2, Luh/d;->e:J

    sub-long/2addr v0, v6

    invoke-static {v3}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v2

    div-long/2addr v0, v2

    const-wide/16 v2, 0x1

    cmp-long v4, v2, v0

    if-gtz v4, :cond_19e

    const-wide/16 v2, 0x79

    cmp-long v4, v0, v2

    if-gez v4, :cond_19e

    iget-object v2, p0, Luh/g;->b:Luh/i;

    iget-object v2, v2, Luh/i;->h:Landroid/view/View;

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, p0, Luh/g;->b:Luh/i;

    iget-object v2, v2, Luh/i;->i:Landroid/view/View;

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, p0, Luh/g;->b:Luh/i;

    iget-object v2, v2, Luh/i;->h:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v3, p0, Luh/g;->g:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    iget-object v4, p0, Luh/g;->f:Luh/d;

    iget-object v4, v4, Luh/d;->j:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    mul-long v4, v4, v0

    long-to-float v4, v4

    add-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iget-object v3, p0, Luh/g;->b:Luh/i;

    iget-object v3, v3, Luh/i;->h:Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Luh/g;->b:Luh/i;

    iget-object v2, v2, Luh/i;->i:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v3, p0, Luh/g;->g:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iget-object v3, p0, Luh/g;->f:Luh/d;

    iget-object v3, v3, Luh/d;->j:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    mul-long v3, v3, v0

    long-to-int v0, v3

    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iget-object v0, p0, Luh/g;->b:Luh/i;

    iget-object v0, v0, Luh/i;->i:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_19e
    iget-object v0, p0, Luh/g;->b:Luh/i;

    iget-object v0, v0, Luh/i;->h:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Luh/g;->b:Luh/i;

    iget-object v0, v0, Luh/i;->i:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final e()V
    .registers 7

    iget-object v0, p0, Luh/g;->f:Luh/d;

    iget-wide v1, v0, Luh/d;->e:J

    const/16 v3, 0x1e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v4

    sub-long/2addr v1, v4

    iput-wide v1, v0, Luh/d;->e:J

    iget-wide v1, v0, Luh/d;->f:J

    invoke-static {v3}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v3

    sub-long/2addr v1, v3

    iput-wide v1, v0, Luh/d;->f:J

    invoke-virtual {p0}, Luh/g;->d()V

    invoke-virtual {p0}, Luh/g;->c()V

    return-void
.end method

.method public final f()V
    .registers 7

    iget-object v0, p0, Luh/g;->f:Luh/d;

    iget-wide v1, v0, Luh/d;->e:J

    const/16 v3, 0x1e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v4

    add-long/2addr v4, v1

    iput-wide v4, v0, Luh/d;->e:J

    iget-wide v1, v0, Luh/d;->f:J

    invoke-static {v3}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v3

    add-long/2addr v3, v1

    iput-wide v3, v0, Luh/d;->f:J

    invoke-virtual {p0}, Luh/g;->d()V

    invoke-virtual {p0}, Luh/g;->c()V

    return-void
.end method

.method public final g(Ljava/util/List;Lng/e;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lng/e;",
            ">;",
            "Lng/e;",
            ")V"
        }
    .end annotation

    iget-object v0, p0, Luh/g;->f:Luh/d;

    iget-object v1, v0, Luh/d;->g:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    iget-object v1, p0, Luh/g;->b:Luh/i;

    iget-object v2, v1, Luh/i;->e:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_11
    const/16 v6, 0x8

    if-ge v5, v3, :cond_23

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v5, v5, 0x1

    check-cast v7, Luh/b;

    iget-object v7, v7, Luh/b;->a:Landroid/view/View;

    invoke-virtual {v7, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_11

    :cond_23
    iget-object v2, v1, Luh/i;->f:Luh/c;

    iget-object v2, v2, Luh/b;->a:Landroid/view/View;

    invoke-virtual {v2, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, v1, Luh/i;->g:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_30
    if-ge v4, v2, :cond_40

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v4, v4, 0x1

    check-cast v3, Luh/b;

    iget-object v3, v3, Luh/b;->a:Landroid/view/View;

    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_30

    :cond_40
    move-object v1, p1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_47
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lng/e;

    invoke-static {v3, p2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47

    goto :goto_5c

    :cond_5b
    const/4 v2, 0x0

    :goto_5c
    check-cast v2, Lng/e;

    if-nez v2, :cond_6a

    invoke-static {p1}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Lng/e;

    if-nez v2, :cond_6a

    return-void

    :cond_6a
    iput-object p1, v0, Luh/d;->b:Ljava/util/List;

    iput-object v2, v0, Luh/d;->c:Lng/e;

    invoke-virtual {p0}, Luh/g;->c()V

    return-void
.end method

.method public final h(Lng/c;Lng/e;)V
    .registers 9

    new-instance v2, Lsh/x;

    iget-object v0, p0, Luh/g;->a:Landroid/app/Activity;

    invoke-direct {v2, v0}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v0, Lkg/n0;

    const/4 v5, 0x4

    move-object v3, p0

    move-object v1, p1

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, Lkg/n0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method

.method public final i()V
    .registers 5

    iget-object v0, p0, Luh/g;->f:Luh/d;

    iget-object v1, v0, Luh/d;->b:Ljava/util/List;

    iget-object v2, v0, Luh/d;->c:Lng/e;

    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, -0x1

    if-eq v1, v3, :cond_14

    if-lez v1, :cond_14

    goto :goto_15

    :cond_14
    const/4 v2, 0x0

    :goto_15
    if-eqz v2, :cond_28

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget-object v0, v0, Luh/d;->b:Ljava/util/List;

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lng/e;

    invoke-virtual {p0, v0, v1}, Luh/g;->g(Ljava/util/List;Lng/e;)V

    :cond_28
    return-void
.end method

.method public final j()V
    .registers 12

    iget-object v0, p0, Luh/g;->f:Luh/d;

    iget-object v1, v0, Luh/d;->b:Ljava/util/List;

    iget-object v2, v0, Luh/d;->c:Lng/e;

    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eq v1, v3, :cond_1d

    iget-object v3, v0, Luh/d;->b:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v1, v3, :cond_1d

    goto :goto_1e

    :cond_1d
    move-object v2, v4

    :goto_1e
    if-eqz v2, :cond_9a

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget-object v2, p0, Luh/g;->b:Luh/i;

    iget-object v3, v2, Luh/i;->e:Ljava/util/ArrayList;

    const/4 v5, 0x0

    if-eqz v3, :cond_33

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_33

    const/4 v7, 0x0

    goto :goto_56

    :cond_33
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    :cond_39
    :goto_39
    if-ge v8, v6, :cond_56

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Luh/b;

    sget-boolean v10, Lvh/m1;->a:Z

    iget-object v9, v9, Luh/b;->a:Landroid/view/View;

    invoke-static {v9}, Lvh/m1;->q(Landroid/view/View;)Z

    move-result v9

    if-eqz v9, :cond_39

    add-int/lit8 v7, v7, 0x1

    if-ltz v7, :cond_52

    goto :goto_39

    :cond_52
    invoke-static {}, Ldc/l;->M()V

    throw v4

    :cond_56
    :goto_56
    iget-object v2, v2, Luh/i;->g:Ljava/util/ArrayList;

    if-eqz v2, :cond_61

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_61

    goto :goto_83

    :cond_61
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v6, 0x0

    :cond_66
    :goto_66
    if-ge v6, v3, :cond_83

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v6, v6, 0x1

    check-cast v8, Luh/b;

    sget-boolean v9, Lvh/m1;->a:Z

    iget-object v8, v8, Luh/b;->a:Landroid/view/View;

    invoke-static {v8}, Lvh/m1;->q(Landroid/view/View;)Z

    move-result v8

    if-eqz v8, :cond_66

    add-int/lit8 v5, v5, 0x1

    if-ltz v5, :cond_7f

    goto :goto_66

    :cond_7f
    invoke-static {}, Ldc/l;->M()V

    throw v4

    :cond_83
    :goto_83
    add-int/2addr v7, v5

    iget-object v0, v0, Luh/d;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    add-int/2addr v1, v7

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lng/e;

    invoke-virtual {p0, v0, v1}, Luh/g;->g(Ljava/util/List;Lng/e;)V

    :cond_9a
    return-void
.end method

.method public final k()V
    .registers 5

    iget-object v0, p0, Luh/g;->f:Luh/d;

    iget-object v1, v0, Luh/d;->b:Ljava/util/List;

    iget-object v2, v0, Luh/d;->c:Lng/e;

    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, -0x1

    if-eq v1, v3, :cond_1c

    iget-object v3, v0, Luh/d;->b:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v1, v3, :cond_1c

    goto :goto_1d

    :cond_1c
    const/4 v2, 0x0

    :goto_1d
    if-eqz v2, :cond_30

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget-object v0, v0, Luh/d;->b:Ljava/util/List;

    add-int/lit8 v1, v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lng/e;

    invoke-virtual {p0, v0, v1}, Luh/g;->g(Ljava/util/List;Lng/e;)V

    :cond_30
    return-void
.end method

.method public final l()V
    .registers 12

    iget-object v0, p0, Luh/g;->f:Luh/d;

    iget-object v1, v0, Luh/d;->b:Ljava/util/List;

    iget-object v2, v0, Luh/d;->c:Lng/e;

    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    if-lez v1, :cond_12

    goto :goto_13

    :cond_12
    move-object v2, v3

    :goto_13
    if-eqz v2, :cond_8b

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget-object v2, p0, Luh/g;->b:Luh/i;

    iget-object v4, v2, Luh/i;->e:Ljava/util/ArrayList;

    const/4 v5, 0x0

    if-eqz v4, :cond_28

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_28

    const/4 v7, 0x0

    goto :goto_4b

    :cond_28
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    :cond_2e
    :goto_2e
    if-ge v8, v6, :cond_4b

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Luh/b;

    sget-boolean v10, Lvh/m1;->a:Z

    iget-object v9, v9, Luh/b;->a:Landroid/view/View;

    invoke-static {v9}, Lvh/m1;->q(Landroid/view/View;)Z

    move-result v9

    if-eqz v9, :cond_2e

    add-int/lit8 v7, v7, 0x1

    if-ltz v7, :cond_47

    goto :goto_2e

    :cond_47
    invoke-static {}, Ldc/l;->M()V

    throw v3

    :cond_4b
    :goto_4b
    iget-object v2, v2, Luh/i;->g:Ljava/util/ArrayList;

    if-eqz v2, :cond_57

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_57

    const/4 v6, 0x0

    goto :goto_7a

    :cond_57
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v6, 0x0

    const/4 v8, 0x0

    :cond_5d
    :goto_5d
    if-ge v8, v4, :cond_7a

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Luh/b;

    sget-boolean v10, Lvh/m1;->a:Z

    iget-object v9, v9, Luh/b;->a:Landroid/view/View;

    invoke-static {v9}, Lvh/m1;->q(Landroid/view/View;)Z

    move-result v9

    if-eqz v9, :cond_5d

    add-int/lit8 v6, v6, 0x1

    if-ltz v6, :cond_76

    goto :goto_5d

    :cond_76
    invoke-static {}, Ldc/l;->M()V

    throw v3

    :cond_7a
    :goto_7a
    add-int/2addr v7, v6

    iget-object v0, v0, Luh/d;->b:Ljava/util/List;

    sub-int/2addr v1, v7

    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lng/e;

    invoke-virtual {p0, v0, v1}, Luh/g;->g(Ljava/util/List;Lng/e;)V

    :cond_8b
    return-void
.end method

###### Class uh.g.a (uh.g$a)
.class public final Luh/g$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/x;

.field public final synthetic b:Lng/c;

.field public final synthetic c:Luh/g;

.field public final synthetic d:Ljava/util/List;

.field public final synthetic e:Lng/e;


# direct methods
.method public constructor <init>(Lsh/x;Lng/c;Luh/g;Ljava/util/List;Lng/e;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Luh/g$a;->a:Lsh/x;

    iput-object p2, p0, Luh/g$a;->b:Lng/c;

    iput-object p3, p0, Luh/g$a;->c:Luh/g;

    iput-object p4, p0, Luh/g$a;->d:Ljava/util/List;

    iput-object p5, p0, Luh/g$a;->e:Lng/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Luh/g$a;->c:Luh/g;

    iget-object v1, p0, Luh/g$a;->b:Lng/c;

    :try_start_4
    iget-object v2, p0, Luh/g$a;->a:Lsh/x;

    invoke-virtual {v2}, Lsh/x;->b()V

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->d:Lah/p2;

    const-string v3, "117"

    iget-object v4, v1, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3, v4}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, v0, Luh/g;->f:Luh/d;

    iput-object v1, v2, Luh/d;->d:Lng/c;

    iget-object v2, v0, Luh/g;->b:Luh/i;

    iget-object v2, v2, Luh/i;->m:Landroid/widget/TextView;

    iget-object v1, v1, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Luh/g$a;->d:Ljava/util/List;

    iget-object v2, p0, Luh/g$a;->e:Lng/e;

    invoke-virtual {v0, v1, v2}, Luh/g;->g(Ljava/util/List;Lng/e;)V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class uh.e (uh.e)
.class public final synthetic Luh/e;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# instance fields
.field public final synthetic a:Luh/g;


# direct methods
.method public synthetic constructor <init>(Luh/g;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Luh/e;->a:Luh/g;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .registers 16

    invoke-virtual {p3}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result p1

    if-eqz p1, :cond_8

    goto/16 :goto_bd

    :cond_8
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    iget-object v0, p0, Luh/e;->a:Luh/g;

    const/16 v1, 0x16

    const/16 v2, 0x15

    const/16 v3, 0x13

    const/16 v4, 0x14

    const/4 v5, 0x1

    if-eqz p1, :cond_6f

    if-eq p1, v5, :cond_1d

    goto/16 :goto_bd

    :cond_1d
    if-ne p2, v4, :cond_23

    invoke-virtual {v0}, Luh/g;->k()V

    return v5

    :cond_23
    if-ne p2, v3, :cond_29

    invoke-virtual {v0}, Luh/g;->i()V

    return v5

    :cond_29
    if-ne p2, v2, :cond_2f

    invoke-virtual {v0}, Luh/g;->e()V

    return v5

    :cond_2f
    if-ne p2, v1, :cond_35

    invoke-virtual {v0}, Luh/g;->f()V

    return v5

    :cond_35
    const/16 p1, 0x52

    if-ne p2, p1, :cond_3d

    invoke-virtual {v0}, Luh/g;->b()V

    return v5

    :cond_3d
    const/16 p1, 0x113

    if-eq p2, p1, :cond_6b

    const/16 p1, 0x59

    if-eq p2, p1, :cond_6b

    const/16 p1, 0x5c

    if-ne p2, p1, :cond_4a

    goto :goto_6b

    :cond_4a
    const/16 p1, 0x112

    if-eq p2, p1, :cond_67

    const/16 p1, 0x5a

    if-eq p2, p1, :cond_67

    const/16 p1, 0x5d

    if-ne p2, p1, :cond_57

    goto :goto_67

    :cond_57
    sget-object p1, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_bd

    invoke-virtual {v0}, Luh/g;->a()V

    return v5

    :cond_67
    :goto_67
    invoke-virtual {v0}, Luh/g;->j()V

    return v5

    :cond_6b
    :goto_6b
    invoke-virtual {v0}, Luh/g;->l()V

    return v5

    :cond_6f
    if-eq p2, v2, :cond_bf

    if-ne p2, v1, :cond_74

    goto :goto_bf

    :cond_74
    if-ne p2, v4, :cond_80

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-lez p1, :cond_c8

    invoke-virtual {v0}, Luh/g;->k()V

    return v5

    :cond_80
    if-ne p2, v3, :cond_8c

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-lez p1, :cond_c8

    invoke-virtual {v0}, Luh/g;->i()V

    return v5

    :cond_8c
    sget-object p1, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_ad

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-ne p1, v5, :cond_c8

    iget-object p1, v0, Luh/g;->f:Luh/d;

    iget-object v6, p1, Luh/d;->c:Lng/e;

    iget-object v7, p1, Luh/d;->a:Landroid/app/Activity;

    const/4 v10, 0x0

    const/16 v11, 0x1c

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Loh/c1;->b(Lng/e;Landroid/app/Activity;Lah/v;Lmg/s;Loh/n2;I)V

    return v5

    :cond_ad
    const/16 p1, 0xa6

    if-ne p2, p1, :cond_b5

    invoke-virtual {v0}, Luh/g;->l()V

    return v5

    :cond_b5
    const/16 p1, 0xa7

    if-ne p2, p1, :cond_bd

    invoke-virtual {v0}, Luh/g;->j()V

    return v5

    :cond_bd
    :goto_bd
    const/4 p1, 0x0

    return p1

    :cond_bf
    :goto_bf
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-ne p1, v5, :cond_c8

    invoke-virtual {v0}, Luh/g;->b()V

    :cond_c8
    return v5
.end method
