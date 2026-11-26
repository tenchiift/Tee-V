###### Class studio.scillarium.ottnavigator.ui.views.PlayerHud (studio.scillarium.ottnavigator.ui.views.PlayerHud)
.class public final Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;
.super Landroid/widget/FrameLayout;


# static fields
.field public static final synthetic v:I


# instance fields
.field public a:Landroid/widget/TextView;

.field public b:Landroid/widget/TextView;

.field public c:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

.field public d:Landroid/widget/TextView;

.field public e:Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;

.field public f:Landroid/view/View;

.field public g:Lcom/ramotion/fluidslider/FluidSlider;

.field public h:Landroid/view/View;

.field public i:Landroid/view/View;

.field public j:Landroid/view/View;

.field public k:Landroid/view/View;

.field public l:Landroid/view/View;

.field public m:Landroid/widget/TextView;

.field public n:Landroid/widget/TextView;

.field public o:Landroid/widget/TextView;

.field public p:Lstudio/scillarium/ottnavigator/ui/views/CurrentShowView;

.field public q:Lstudio/scillarium/ottnavigator/ui/CastProxy;

.field public final r:Z

.field public s:Lstudio/scillarium/ottnavigator/PlayerActivity;

.field public t:Lnh/u;

.field public u:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    sget-object p1, Lah/p0;->a:Ljava/lang/Boolean;

    const/4 p2, 0x1

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_1a

    :cond_e
    sget-object p1, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {p1, p2}, Lkg/g3;->l(Z)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_1a
    if-nez p1, :cond_25

    sget-object p1, Lkg/g3;->y0:Lkg/g3;

    invoke-virtual {p1, p2}, Lkg/g3;->t(Z)J

    move-result-wide v1

    long-to-int p1, v1

    if-gez p1, :cond_26

    :cond_25
    const/4 v0, 0x1

    :cond_26
    iput-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->r:Z

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->c()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->c()V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->s:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v1, 0x0

    if-nez v0, :cond_c

    move-object v0, v1

    :cond_c
    iget-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v2, :cond_11

    move-object v2, v1

    :cond_11
    invoke-virtual {p0, v2, v0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->b(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->e()V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v0, :cond_1c

    goto :goto_1d

    :cond_1c
    move-object v1, v0

    :goto_1d
    iget-object v0, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    return-void
.end method

.method public final b(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V
    .registers 5

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->s:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->e:Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;

    if-eqz v0, :cond_a

    iput-object p1, v0, Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;->d:Lnh/u;

    :cond_a
    iget-wide v0, p1, Lnh/u;->f:J

    invoke-virtual {p0, v0, v1}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g(J)V

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->q:Lstudio/scillarium/ottnavigator/ui/CastProxy;

    invoke-static {p2, p1}, Log/j;->b(Landroid/app/Activity;Lstudio/scillarium/ottnavigator/ui/CastProxy;)V

    const-wide/16 p1, 0x0

    invoke-virtual {p0, p1, p2}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->d(J)V

    return-void
.end method

.method public final c()V
    .registers 14

    sget-object v0, Lkg/g3;->c1:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->t(Z)J

    move-result-wide v2

    long-to-int v0, v2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    packed-switch v0, :pswitch_data_25e

    :pswitch_13
    const v3, 0x7f0d0185

    goto :goto_2a

    :pswitch_17
    const v3, 0x7f0d0189

    goto :goto_2a

    :pswitch_1b
    const v3, 0x7f0d0188

    goto :goto_2a

    :pswitch_1f
    const v3, 0x7f0d0187

    goto :goto_2a

    :pswitch_23
    const v3, 0x7f0d0186

    goto :goto_2a

    :pswitch_27
    const v3, 0x7f0d0184

    :goto_2a
    const/4 v4, 0x0

    invoke-virtual {v2, v3, p0, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f0a121a

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->a:Landroid/widget/TextView;

    const v3, 0x7f0a0e7d

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->o:Landroid/widget/TextView;

    const v3, 0x7f0a05fa

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->b:Landroid/widget/TextView;

    const v3, 0x7f0a0470

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->c:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    const v3, 0x7f0a114b

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->d:Landroid/widget/TextView;

    sget-object v3, Lkg/g3;->w3:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v3

    const-string v5, "num"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const/4 v5, 0x0

    if-eqz v3, :cond_8a

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->d:Landroid/widget/TextView;

    if-nez v3, :cond_7a

    move-object v3, v5

    :cond_7a
    sget-boolean v6, Lvh/m1;->a:Z

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    const v7, 0x7f0402b6

    invoke-static {v7, v6}, Lvh/m1;->d(ILandroid/content/Context;)F

    move-result v6

    invoke-virtual {v3, v4, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_8a
    const v3, 0x7f0a05f4

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lstudio/scillarium/ottnavigator/ui/views/CurrentShowView;

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->p:Lstudio/scillarium/ottnavigator/ui/views/CurrentShowView;

    const v3, 0x7f0a0854

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->e:Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;

    const v3, 0x7f0a10e8

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->f:Landroid/view/View;

    const v3, 0x7f0a0ffc

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/ramotion/fluidslider/FluidSlider;

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g:Lcom/ramotion/fluidslider/FluidSlider;

    invoke-virtual {v3, v4}, Landroid/view/View;->setFocusable(Z)V

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g:Lcom/ramotion/fluidslider/FluidSlider;

    if-nez v3, :cond_bc

    move-object v3, v5

    :cond_bc
    new-instance v6, Ldc/a;

    const/4 v7, 0x5

    invoke-direct {v6, p0, v7}, Ldc/a;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v6}, Lcom/ramotion/fluidslider/FluidSlider;->setPositionListener(Lpc/l;)V

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g:Lcom/ramotion/fluidslider/FluidSlider;

    if-nez v3, :cond_ca

    move-object v3, v5

    :cond_ca
    new-instance v6, Lah/u1;

    const/16 v7, 0xc

    invoke-direct {v6, p0, v7}, Lah/u1;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v6}, Lcom/ramotion/fluidslider/FluidSlider;->setBeginTrackingListener(Lpc/a;)V

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g:Lcom/ramotion/fluidslider/FluidSlider;

    if-nez v3, :cond_d9

    move-object v3, v5

    :cond_d9
    new-instance v6, Lah/y0;

    const/16 v7, 0xb

    invoke-direct {v6, p0, v7}, Lah/y0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v6}, Lcom/ramotion/fluidslider/FluidSlider;->setEndTrackingListener(Lpc/a;)V

    const v3, 0x7f0a12f9

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->k:Landroid/view/View;

    const/4 v6, 0x6

    const/16 v7, 0x8

    if-eq v0, v6, :cond_f4

    if-eq v0, v7, :cond_f4

    goto :goto_102

    :cond_f4
    if-eqz v3, :cond_102

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    if-eqz v3, :cond_102

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v6, 0x30

    iput v6, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    :cond_102
    :goto_102
    const v3, 0x7f0a12f8

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->l:Landroid/view/View;

    sget-object v3, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v3

    const/4 v6, 0x2

    const/4 v8, 0x4

    if-eqz v3, :cond_15f

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->l:Landroid/view/View;

    iget-object v9, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->k:Landroid/view/View;

    new-array v10, v6, [Landroid/view/View;

    aput-object v3, v10, v4

    aput-object v9, v10, v1

    invoke-static {v10}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_129
    :goto_129
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_15f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    if-eqz v9, :cond_129

    new-instance v10, Lcom/google/android/material/datepicker/q;

    invoke-direct {v10, p0, v6}, Lcom/google/android/material/datepicker/q;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v9, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v9, v4}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    instance-of v11, v10, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v11, :cond_14d

    check-cast v10, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_14e

    :cond_14d
    move-object v10, v5

    :goto_14e
    if-eqz v10, :cond_129

    iget v11, v10, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    sget-boolean v12, Lvh/m1;->a:Z

    invoke-static {v8}, Lvh/m1;->m(I)I

    move-result v12

    add-int/2addr v12, v11

    iput v12, v10, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {v9, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_129

    :cond_15f
    const v3, 0x7f0a0477

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->m:Landroid/widget/TextView;

    const v3, 0x7f0a0476

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->n:Landroid/widget/TextView;

    const v3, 0x7f0a1309

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->h:Landroid/view/View;

    if-eqz v3, :cond_188

    new-instance v9, Lcom/applovin/impl/e9;

    invoke-direct {v9, p0, v1}, Lcom/applovin/impl/e9;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_188
    const v3, 0x7f0a1308

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->i:Landroid/view/View;

    if-eqz v3, :cond_19b

    new-instance v9, Loh/y3;

    invoke-direct {v9, p0, v1}, Loh/y3;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_19b
    const v3, 0x7f0a03a0

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->j:Landroid/view/View;

    const/4 v9, 0x3

    if-eqz v3, :cond_1af

    new-instance v10, Lcom/google/android/material/textfield/a;

    invoke-direct {v10, p0, v9}, Lcom/google/android/material/textfield/a;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1af
    iget-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->j:Landroid/view/View;

    if-eqz v3, :cond_1bb

    new-instance v10, Lrh/h;

    invoke-direct {v10, p0}, Lrh/h;-><init>(Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;)V

    invoke-virtual {v3, v10}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_1bb
    const v3, 0x7f0a0a4e

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lstudio/scillarium/ottnavigator/ui/CastProxy;

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->q:Lstudio/scillarium/ottnavigator/ui/CastProxy;

    sget-object v3, Lkg/g3;->d4:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->l(Z)Z

    move-result v3

    if-eqz v3, :cond_252

    if-eq v0, v1, :cond_1f9

    if-eq v0, v6, :cond_1e1

    if-eq v0, v9, :cond_1e1

    if-eq v0, v8, :cond_1d8

    goto/16 :goto_252

    :cond_1d8
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->l:Landroid/view/View;

    if-eqz v0, :cond_252

    invoke-virtual {v0, v4}, Landroid/view/View;->setBackgroundColor(I)V

    goto/16 :goto_252

    :cond_1e1
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->k:Landroid/view/View;

    if-eqz v0, :cond_1e8

    invoke-virtual {v0, v4}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_1e8
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->c:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    if-eqz v0, :cond_1ef

    invoke-virtual {v0, v4}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_1ef
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->d:Landroid/widget/TextView;

    if-nez v0, :cond_1f4

    goto :goto_1f5

    :cond_1f4
    move-object v5, v0

    :goto_1f5
    invoke-virtual {v5, v4}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_252

    :cond_1f9
    sget-object v0, Lkg/g3;->q3:Lkg/g3;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lkg/g3;->p:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-virtual {v0, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcc/j;

    if-eqz v0, :cond_220

    iget-object v0, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    goto :goto_221

    :cond_220
    const/4 v0, 0x0

    :goto_221
    if-eqz v0, :cond_22c

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->b:Landroid/widget/TextView;

    if-nez v0, :cond_228

    move-object v0, v5

    :cond_228
    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    goto :goto_234

    :cond_22c
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->b:Landroid/widget/TextView;

    if-nez v0, :cond_231

    move-object v0, v5

    :cond_231
    invoke-virtual {v0, v4}, Landroid/view/View;->setBackgroundColor(I)V

    :goto_234
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->c:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    if-eqz v0, :cond_23b

    invoke-virtual {v0, v4}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_23b
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->d:Landroid/widget/TextView;

    if-nez v0, :cond_240

    goto :goto_241

    :cond_240
    move-object v5, v0

    :goto_241
    invoke-virtual {v5, v4}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->k:Landroid/view/View;

    if-eqz v0, :cond_24b

    invoke-virtual {v0, v4}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_24b
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->l:Landroid/view/View;

    if-eqz v0, :cond_252

    invoke-virtual {v0, v4}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_252
    :goto_252
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x11

    const/4 v3, -0x1

    invoke-direct {v0, v3, v3, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p0, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :pswitch_data_25e
    .packed-switch 0x1
        :pswitch_27
        :pswitch_13
        :pswitch_23
        :pswitch_1f
        :pswitch_1b
        :pswitch_1b
        :pswitch_17
        :pswitch_17
    .end packed-switch
.end method

.method public final d(J)V
    .registers 17

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v0, Lah/e2;->k:Z

    if-eqz v0, :cond_11

    const-wide/16 v0, 0x3e8

    cmp-long v2, p1, v0

    if-lez v2, :cond_11

    goto/16 :goto_2d3

    :cond_11
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->b:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-nez v0, :cond_17

    move-object v0, v1

    :cond_17
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    sget-boolean v4, Lvh/j1;->a:Z

    invoke-static {v2, v3, v4}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->getShown()Z

    move-result v0

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-eqz v0, :cond_6e

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->r:Z

    if-nez v0, :cond_6e

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v0, :cond_3a

    move-object v0, v1

    :cond_3a
    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_41

    goto :goto_42

    :cond_41
    move-object v0, v1

    :goto_42
    invoke-virtual {v0}, Log/i0;->I()Lqg/a;

    move-result-object v0

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->s:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-nez v4, :cond_4b

    move-object v4, v1

    :cond_4b
    invoke-virtual {v0, v4}, Lqg/a;->a(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_5e

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->d:Landroid/widget/TextView;

    if-nez v0, :cond_5a

    move-object v0, v1

    :cond_5a
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_6e

    :cond_5e
    iget-object v4, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->d:Landroid/widget/TextView;

    if-nez v4, :cond_63

    move-object v4, v1

    :cond_63
    invoke-virtual {v4, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->d:Landroid/widget/TextView;

    if-nez v4, :cond_6b

    move-object v4, v1

    :cond_6b
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_6e
    :goto_6e
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v0, :cond_74

    move-object v4, v1

    goto :goto_75

    :cond_74
    move-object v4, v0

    :goto_75
    iget-object v4, v4, Lnh/u;->d:Lng/h;

    iget-object v5, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->m:Landroid/widget/TextView;

    const-string v6, ""

    const-string v7, "\n"

    if-nez v5, :cond_9e

    sget-boolean v5, Lvh/m1;->a:Z

    if-nez v0, :cond_85

    move-object v5, v1

    goto :goto_86

    :cond_85
    move-object v5, v0

    :goto_86
    iget-object v5, v5, Lnh/u;->b:Lng/e;

    if-nez v0, :cond_8b

    move-object v0, v1

    :cond_8b
    iget-object v0, v0, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v0, :cond_94

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/Bread;->G()Lng/c;

    move-result-object v0

    goto :goto_95

    :cond_94
    move-object v0, v1

    :goto_95
    invoke-static {v0, v5}, Lvh/m1;->g(Lng/c;Lng/e;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v7}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_9f

    :cond_9e
    move-object v0, v6

    :goto_9f
    sget-boolean v5, Ljg/d;->a:Z

    const/16 v8, 0x8

    if-eqz v5, :cond_10a

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->a:Landroid/widget/TextView;

    if-nez v0, :cond_aa

    move-object v0, v1

    :cond_aa
    if-eqz v4, :cond_b1

    invoke-static {}, Ljg/d;->a()Ljava/lang/String;

    move-result-object v4

    goto :goto_105

    :cond_b1
    sget-object v4, Lvh/b0;->a:Lcc/n;

    new-instance v4, Luc/f;

    const/4 v5, 0x2

    const/4 v7, 0x1

    invoke-direct {v4, v5, v2, v7}, Luc/d;-><init>(III)V

    sget-object v9, Lsc/d;->a:Lsc/d$a;

    invoke-static {v9, v4}, Luc/j;->t(Lsc/d;Luc/f;)I

    move-result v4

    invoke-static {v4, v5}, Lvh/b0;->c(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lvh/b0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_105

    invoke-virtual {v4, v3}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v10

    if-eqz v10, :cond_105

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v9}, Ljava/lang/Character;->toTitleCase(C)C

    move-result v11

    invoke-static {v9}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v9

    if-eq v11, v9, :cond_ef

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_fa

    :cond_ef
    invoke-virtual {v4, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_fa
    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_105
    :goto_105
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1ed

    :cond_10a
    if-eqz v4, :cond_1de

    invoke-virtual {v4}, Lng/h;->k()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v5, v4, Lng/h;->j:Ljava/lang/String;

    if-eqz v5, :cond_11e

    const-string v9, " \u2014 "

    invoke-static {v0, v9, v5}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_11e
    iget v5, v4, Lng/h;->h:I

    const v9, 0x7f1303fd

    const v10, 0x7f1303fc

    const-string v11, " "

    if-lez v5, :cond_165

    iget v12, v4, Lng/h;->i:I

    if-lez v12, :cond_165

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    iget v10, v4, Lng/h;->h:I

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v12

    invoke-virtual {v12, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    iget v12, v4, Lng/h;->i:I

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1aa

    :cond_165
    if-lez v5, :cond_186

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    iget v9, v4, Lng/h;->h:I

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1aa

    :cond_186
    iget v5, v4, Lng/h;->i:I

    if-lez v5, :cond_1a9

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    iget v9, v4, Lng/h;->i:I

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1aa

    :cond_1a9
    move-object v5, v6

    :goto_1aa
    invoke-static {v0, v5}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v5, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->a:Landroid/widget/TextView;

    if-nez v5, :cond_1b3

    move-object v5, v1

    :cond_1b3
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->o:Landroid/widget/TextView;

    if-eqz v0, :cond_1bd

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_1bd
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->o:Landroid/widget/TextView;

    if-eqz v0, :cond_1ed

    iget-object v5, v4, Lng/h;->k:Lfg/c;

    if-eqz v5, :cond_1cb

    invoke-virtual {v5}, Lfg/c;->i()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_1d2

    :cond_1cb
    iget-object v4, v4, Lng/h;->e:Ljava/lang/String;

    if-nez v4, :cond_1d1

    move-object v5, v6

    goto :goto_1d2

    :cond_1d1
    move-object v5, v4

    :cond_1d2
    :goto_1d2
    const/16 v4, 0xa

    const/16 v7, 0x20

    invoke-virtual {v5, v4, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1ed

    :cond_1de
    iget-object v4, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->a:Landroid/widget/TextView;

    if-nez v4, :cond_1e3

    move-object v4, v1

    :cond_1e3
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->o:Landroid/widget/TextView;

    if-eqz v0, :cond_1ed

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    :cond_1ed
    :goto_1ed
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->b:Landroid/widget/TextView;

    if-nez v0, :cond_1f2

    move-object v0, v1

    :cond_1f2
    invoke-virtual {v0}, Landroid/view/View;->isInTouchMode()Z

    move-result v0

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->j:Landroid/view/View;

    if-eqz v4, :cond_200

    if-eqz v0, :cond_1fd

    const/4 v2, 0x0

    :cond_1fd
    invoke-virtual {v4, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_200
    iget-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v2, :cond_205

    move-object v2, v1

    :cond_205
    invoke-virtual {v2}, Lnh/u;->e()Z

    move-result v2

    if-eqz v2, :cond_234

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->h:Landroid/view/View;

    if-eqz v1, :cond_21c

    iget-boolean v2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->r:Z

    if-nez v2, :cond_217

    if-eqz v0, :cond_217

    const/4 v2, 0x0

    goto :goto_219

    :cond_217
    const/16 v2, 0x8

    :goto_219
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_21c
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->i:Landroid/view/View;

    if-eqz v1, :cond_22c

    iget-boolean v2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->r:Z

    if-nez v2, :cond_227

    if-eqz v0, :cond_227

    goto :goto_229

    :cond_227
    const/16 v3, 0x8

    :goto_229
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_22c
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->e:Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;

    if-eqz v0, :cond_2d3

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_234
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->h:Landroid/view/View;

    if-eqz v0, :cond_23b

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    :cond_23b
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->i:Landroid/view/View;

    if-eqz v0, :cond_242

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    :cond_242
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->e:Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;

    if-eqz v0, :cond_249

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_249
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->e:Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;

    if-eqz v0, :cond_2d3

    const/4 v2, 0x3

    int-to-long v2, v2

    rem-long v2, p1, v2

    const-wide/16 v4, 0x0

    cmp-long v7, v2, v4

    if-eqz v7, :cond_259

    goto/16 :goto_2d3

    :cond_259
    iget-object v2, v0, Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;->d:Lnh/u;

    if-nez v2, :cond_25e

    move-object v2, v1

    :cond_25e
    iget-object v2, v2, Lnh/u;->k:Lng/h;

    if-eqz v2, :cond_269

    invoke-virtual {v2}, Lng/h;->x()Z

    move-result v3

    if-nez v3, :cond_269

    move-object v1, v2

    :cond_269
    if-eqz v1, :cond_2c4

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;->a:Landroid/widget/TextView;

    invoke-virtual {v1}, Lng/h;->u()J

    move-result-wide v3

    sget-boolean v5, Lvh/j1;->a:Z

    invoke-static {v3, v4, v5}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lng/h;->v()J

    move-result-wide v4

    sget-boolean v6, Lvh/j1;->a:Z

    invoke-static {v4, v5, v6}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "-"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;->b:Landroid/widget/TextView;

    invoke-virtual {v1}, Lng/h;->r()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;->c:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, v1, Lng/h;->c:I

    int-to-long v3, v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    const/16 v1, 0x3e8

    int-to-long v7, v1

    div-long/2addr v5, v7

    long-to-int v1, v5

    int-to-long v5, v1

    sub-long/2addr v3, v5

    const/16 v1, 0x3c

    int-to-long v5, v1

    div-long/2addr v3, v5

    invoke-static {v3, v4, v0}, Lvh/j1;->g(JLandroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_2c4
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;->a:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;->b:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;->c:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2d3
    :goto_2d3
    return-void
.end method

.method public final e()V
    .registers 11

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move-object v2, v1

    goto :goto_8

    :cond_7
    move-object v2, v0

    :goto_8
    iget v2, v2, Lnh/u;->c:I

    const-wide/16 v3, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x8

    const/4 v7, 0x0

    if-ne v2, v5, :cond_44

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->f:Landroid/view/View;

    if-eqz v0, :cond_19

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_19
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g:Lcom/ramotion/fluidslider/FluidSlider;

    if-nez v0, :cond_1e

    move-object v0, v1

    :cond_1e
    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g:Lcom/ramotion/fluidslider/FluidSlider;

    if-nez v0, :cond_26

    move-object v0, v1

    :cond_26
    iget-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v2, :cond_2b

    move-object v2, v1

    :cond_2b
    iget-object v2, v2, Lnh/u;->d:Lng/h;

    if-eqz v2, :cond_34

    invoke-virtual {v2}, Lng/h;->p()J

    move-result-wide v8

    goto :goto_35

    :cond_34
    move-wide v8, v3

    :goto_35
    invoke-static {v8, v9}, Lvh/j1;->h(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/ramotion/fluidslider/FluidSlider;->setEndText(Ljava/lang/String;)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->e:Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;

    if-eqz v0, :cond_7d

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_7d

    :cond_44
    if-nez v0, :cond_47

    move-object v0, v1

    :cond_47
    invoke-virtual {v0}, Lnh/u;->h()Z

    move-result v0

    if-eqz v0, :cond_67

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->f:Landroid/view/View;

    if-eqz v0, :cond_54

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_54
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g:Lcom/ramotion/fluidslider/FluidSlider;

    if-nez v0, :cond_59

    move-object v0, v1

    :cond_59
    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->f()V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->e:Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;

    if-eqz v0, :cond_7d

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    goto :goto_7d

    :cond_67
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->f:Landroid/view/View;

    if-eqz v0, :cond_6e

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_6e
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g:Lcom/ramotion/fluidslider/FluidSlider;

    if-nez v0, :cond_73

    move-object v0, v1

    :cond_73
    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->e:Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;

    if-eqz v0, :cond_7d

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_7d
    :goto_7d
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->m:Landroid/widget/TextView;

    if-eqz v0, :cond_8f

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v2, :cond_86

    move-object v2, v1

    :cond_86
    iget-object v2, v2, Lnh/u;->b:Lng/e;

    invoke-virtual {v2}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_8f
    sget-boolean v0, Lvh/m1;->a:Z

    invoke-static {}, Lvh/m1;->z()Z

    move-result v0

    if-eqz v0, :cond_b9

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v2, :cond_a4

    move-object v5, v1

    goto :goto_a5

    :cond_a4
    move-object v5, v2

    :goto_a5
    iget-object v5, v5, Lnh/u;->b:Lng/e;

    if-nez v2, :cond_aa

    move-object v2, v1

    :cond_aa
    iget-object v2, v2, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v2, :cond_b3

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/ui/Bread;->G()Lng/c;

    move-result-object v2

    goto :goto_b4

    :cond_b3
    move-object v2, v1

    :goto_b4
    const/4 v6, 0x4

    invoke-static {v0, v5, v2, v6}, Lah/v1;->j(Lah/v1;Lng/e;Lng/c;I)I

    move-result v7

    :cond_b9
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->n:Landroid/widget/TextView;

    if-eqz v0, :cond_c9

    if-lez v7, :cond_c4

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_c6

    :cond_c4
    const-string v2, ""

    :goto_c6
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_c9
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->c:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    if-eqz v0, :cond_d8

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v2, :cond_d2

    goto :goto_d3

    :cond_d2
    move-object v1, v2

    :goto_d3
    iget-object v1, v1, Lnh/u;->b:Lng/e;

    invoke-virtual {v0, v1}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    :cond_d8
    invoke-virtual {p0, v3, v4}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->d(J)V

    return-void
.end method

.method public final f()V
    .registers 9

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    move-object v0, v1

    :cond_6
    iget-object v0, v0, Lnh/u;->y:Log/i0$b;

    if-eqz v0, :cond_63

    iget-wide v2, v0, Log/i0$b;->a:J

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    sub-long v2, v4, v2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g:Lcom/ramotion/fluidslider/FluidSlider;

    if-nez v0, :cond_1c

    move-object v0, v1

    :cond_1c
    sget-boolean v6, Lvh/j1;->a:Z

    invoke-static {v2, v3, v6}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/ramotion/fluidslider/FluidSlider;->setStartText(Ljava/lang/String;)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v0, :cond_2b

    move-object v2, v1

    goto :goto_2c

    :cond_2b
    move-object v2, v0

    :goto_2c
    iget-object v2, v2, Lnh/u;->d:Lng/h;

    if-eqz v2, :cond_39

    invoke-virtual {v2}, Lng/h;->v()J

    move-result-wide v2

    :goto_34
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_46

    :cond_39
    if-nez v0, :cond_3c

    move-object v0, v1

    :cond_3c
    iget-object v0, v0, Lnh/u;->l:Lnh/h;

    iget-object v0, v0, Lnh/h;->a:Lfg/c;

    if-eqz v0, :cond_45

    iget-wide v2, v0, Lfg/c;->h:J

    goto :goto_34

    :cond_45
    move-object v0, v1

    :goto_46
    iget-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g:Lcom/ramotion/fluidslider/FluidSlider;

    if-nez v2, :cond_4b

    goto :goto_4c

    :cond_4b
    move-object v1, v2

    :goto_4c
    if-eqz v0, :cond_5a

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    sget-boolean v0, Lvh/j1;->a:Z

    invoke-static {v2, v3, v0}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_60

    :cond_5a
    sget-boolean v0, Lvh/j1;->a:Z

    invoke-static {v4, v5, v0}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v0

    :cond_60
    invoke-virtual {v1, v0}, Lcom/ramotion/fluidslider/FluidSlider;->setEndText(Ljava/lang/String;)V

    :cond_63
    return-void
.end method

.method public final g(J)V
    .registers 10

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g:Lcom/ramotion/fluidslider/FluidSlider;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    move-object v0, v1

    :cond_6
    long-to-float p1, p1

    iget-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez p2, :cond_c

    move-object p2, v1

    :cond_c
    invoke-virtual {p2}, Lnh/u;->c()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_1f

    move-object v1, p2

    :cond_1f
    if-eqz v1, :cond_26

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    goto :goto_28

    :cond_26
    const-wide/16 v1, 0x1

    :goto_28
    long-to-float p2, v1

    div-float/2addr p1, p2

    invoke-virtual {v0, p1}, Lcom/ramotion/fluidslider/FluidSlider;->setPosition(F)V

    return-void
.end method

.method public final getSeekBarMs()J
    .registers 4

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g:Lcom/ramotion/fluidslider/FluidSlider;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    move-object v0, v1

    :cond_6
    invoke-virtual {v0}, Lcom/ramotion/fluidslider/FluidSlider;->getPosition()F

    move-result v0

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v2, :cond_f

    goto :goto_10

    :cond_f
    move-object v1, v2

    :goto_10
    invoke-virtual {v1}, Lnh/u;->c()J

    move-result-wide v1

    long-to-float v1, v1

    mul-float v0, v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method public final getShown()Z
    .registers 2

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

###### Class rh.h (rh.h)
.class public final synthetic Lrh/h;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrh/h;->a:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 25

    move-object/from16 v0, p0

    iget-object v1, v0, Lrh/h;->a:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    iget-object v2, v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    const/4 v3, 0x0

    if-nez v2, :cond_a

    move-object v2, v3

    :cond_a
    iget-boolean v2, v2, Lnh/u;->r:Z

    const/4 v4, 0x1

    if-eqz v2, :cond_27

    sget-boolean v2, Lvh/m1;->a:Z

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->s:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-nez v1, :cond_16

    move-object v1, v3

    :cond_16
    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v5, 0x7f13046e

    invoke-virtual {v2, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v3}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return v4

    :cond_27
    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v2

    if-nez v2, :cond_44

    sget-boolean v2, Lvh/m1;->a:Z

    const v2, 0x7f1301de

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v3}, Lvh/m1;->C(Landroid/view/View;Ljava/lang/String;Ljava/lang/Number;)V

    return v4

    :cond_44
    new-instance v5, Lsh/h;

    const v2, 0x7f130336

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x6

    invoke-direct {v5, v2, v3, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-static {v3}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_61
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    sget-object v8, Lkg/g3;->a1:Lkg/g3;

    invoke-virtual {v8, v4}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v16

    new-instance v8, Lah/i4;

    const/16 v9, 0xb

    invoke-direct {v8, v7, v9}, Lah/i4;-><init>(Ljava/lang/Object;I)V

    const v22, 0xfbfe

    const/4 v7, 0x0

    move-object/from16 v21, v8

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_61

    :cond_a8
    iget-object v1, v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->s:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-nez v1, :cond_ad

    goto :goto_ae

    :cond_ad
    move-object v3, v1

    :goto_ae
    invoke-virtual {v5, v3}, Lsh/h;->g(Landroid/app/Activity;)V

    return v4
.end method
