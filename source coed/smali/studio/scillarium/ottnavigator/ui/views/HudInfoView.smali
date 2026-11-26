###### Class studio.scillarium.ottnavigator.ui.views.HudInfoView (studio.scillarium.ottnavigator.ui.views.HudInfoView)
.class public final Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;
.super Landroid/widget/FrameLayout;


# static fields
.field public static final synthetic r:I


# instance fields
.field public final a:Landroid/widget/TextView;

.field public final b:Landroid/view/View;

.field public final c:Landroid/widget/TextView;

.field public final d:Landroid/widget/TextView;

.field public final e:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

.field public final f:Landroid/widget/TextView;

.field public final g:Landroid/view/View;

.field public final h:Landroid/widget/TextView;

.field public final i:Landroid/widget/TextView;

.field public final j:Lcom/ramotion/fluidslider/FluidSlider;

.field public final k:Landroid/widget/ImageView;

.field public final l:Landroid/widget/ImageView;

.field public m:Z

.field public n:Z

.field public o:Lng/h;

.field public final p:Ljava/util/concurrent/atomic/AtomicInteger;

.field public q:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 7

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x1

    iput-boolean p2, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->m:Z

    const v1, 0x7f0d00fd

    invoke-static {p1, v1, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const v1, 0x7f0a0a6f

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->a:Landroid/widget/TextView;

    const v2, 0x7f0a0a66

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->b:Landroid/view/View;

    const v2, 0x7f0a0a6e

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->c:Landroid/widget/TextView;

    const v2, 0x7f0a0a70

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->d:Landroid/widget/TextView;

    const v2, 0x7f0a0a71

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->f:Landroid/widget/TextView;

    const v2, 0x7f0a105b

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    iput-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->e:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    sget-boolean v3, Lvh/m1;->a:Z

    const v3, 0x7f04027b

    invoke-static {v3, p1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result p1

    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, p1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iget-object p1, v2, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->a:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v3, 0x7f

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {v2}, Landroid/view/View;->invalidate()V

    const p1, 0x7f0a0a68

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->g:Landroid/view/View;

    const p1, 0x7f0a0a6c

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->h:Landroid/widget/TextView;

    const p1, 0x7f0a0a6d

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->i:Landroid/widget/TextView;

    const p1, 0x7f0a0a67

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/ramotion/fluidslider/FluidSlider;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->j:Lcom/ramotion/fluidslider/FluidSlider;

    const p1, 0x7f0a0a69

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->k:Landroid/widget/ImageView;

    const p1, 0x7f0a0a6a

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->l:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result p1

    if-nez p1, :cond_bd

    sget-object p1, Lkg/g3;->d4:Lkg/g3;

    invoke-virtual {p1, p2}, Lkg/g3;->l(Z)Z

    move-result p1

    if-eqz p1, :cond_bd

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_bd
    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->c()V

    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public static h()Z
    .registers 1

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->a:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->b:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->g:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->j:Lcom/ramotion/fluidslider/FluidSlider;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->n:Z

    if-nez v0, :cond_1d

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->b()V

    :cond_1d
    return-void
.end method

.method public final b()V
    .registers 4

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->k:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->l:Landroid/widget/ImageView;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method public final c()V
    .registers 6

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->a()V

    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_a

    return-void

    :cond_a
    sget-object v0, Lkg/g3;->P2:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    const-string v2, "top"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->b:Landroid/view/View;

    const/4 v4, 0x0

    if-eqz v2, :cond_29

    iput-boolean v4, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->m:Z

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x30

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    return-void

    :cond_29
    const-string v2, "btm"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    iput-boolean v4, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->m:Z

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x50

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    return-void

    :cond_3e
    iput-boolean v1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->m:Z

    return-void
.end method

.method public final d(Ljava/lang/Integer;Ljava/lang/String;)V
    .registers 10

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->a()V

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->m:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    if-nez p1, :cond_b

    goto :goto_24

    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "%"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_24
    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->a:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_2d
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->b:Landroid/view/View;

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->e:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->f:Landroid/widget/TextView;

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->d:Landroid/widget/TextView;

    iget-object v5, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->c:Landroid/widget/TextView;

    const/16 v6, 0x8

    if-nez p1, :cond_4e

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v5, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v2, v6}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_4e
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4, v1}, Landroid/view/View;->setVisibility(I)V

    const/16 p2, 0x64

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v2, p1}, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->a(Ljava/lang/Number;)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final e(Lng/e;JZ)V
    .registers 11
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    invoke-static {}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->h()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->g:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->j:Lcom/ramotion/fluidslider/FluidSlider;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    if-eqz p4, :cond_1f

    sget-object p4, Lkg/f3;->e0:Lcg/z;

    invoke-virtual {p4}, Lcg/z;->a()Z

    move-result p4

    if-eqz p4, :cond_1f

    invoke-virtual {p0, p2, p3, p1}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->g(JLng/e;)V

    :cond_1f
    iget-object p4, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->o:Lng/h;

    if-eqz p4, :cond_9e

    iget-object v0, p4, Lng/h;->a:Ljava/lang/String;

    iget-object v2, p1, Lng/e;->a:Ljava/lang/String;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    invoke-virtual {p4}, Lng/h;->u()J

    move-result-wide v2

    invoke-virtual {p4}, Lng/h;->v()J

    move-result-wide v4

    cmp-long v0, p2, v4

    if-gtz v0, :cond_3e

    cmp-long v0, v2, p2

    if-gtz v0, :cond_3e

    goto :goto_3f

    :cond_3e
    const/4 p4, 0x0

    :goto_3f
    if-eqz p4, :cond_9e

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->h:Landroid/widget/TextView;

    invoke-virtual {p4}, Lng/h;->u()J

    move-result-wide v2

    sget-boolean v0, Lvh/j1;->a:Z

    invoke-static {v2, v3, v0}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4}, Lng/h;->v()J

    move-result-wide v2

    sget-boolean v4, Lvh/j1;->a:Z

    invoke-static {v2, v3, v4}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v2

    invoke-static {p2, p3}, Lvh/j1;->e(J)Ljava/lang/String;

    move-result-object v3

    const-string v4, " \u2014 "

    const-string v5, "  \u00b7  "

    invoke-static {v0, v4, v2, v5, v3}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->i:Landroid/widget/TextView;

    invoke-virtual {p4}, Lng/h;->r()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->j:Lcom/ramotion/fluidslider/FluidSlider;

    invoke-virtual {p4}, Lng/h;->u()J

    move-result-wide v2

    sub-long v2, p2, v2

    long-to-float v0, v2

    invoke-virtual {p4}, Lng/h;->p()J

    move-result-wide v2

    long-to-float v2, v2

    div-float/2addr v0, v2

    invoke-virtual {p1, v0}, Lcom/ramotion/fluidslider/FluidSlider;->setPosition(F)V

    invoke-virtual {p4}, Lng/h;->u()J

    move-result-wide v2

    sub-long/2addr p2, v2

    invoke-static {p2, p3}, Lvh/j1;->h(J)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->j:Lcom/ramotion/fluidslider/FluidSlider;

    const-string p3, "0:"

    invoke-static {p1, p3, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p3

    if-eqz p3, :cond_9a

    const/16 p3, 0x3a

    invoke-static {p3, p1, p1}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_9a
    invoke-virtual {p2, p1}, Lcom/ramotion/fluidslider/FluidSlider;->setBubbleText(Ljava/lang/String;)V

    return-void

    :cond_9e
    iget-object p4, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->h:Landroid/widget/TextView;

    const-string v0, ""

    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p4, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->i:Landroid/widget/TextView;

    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p4, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->j:Lcom/ramotion/fluidslider/FluidSlider;

    invoke-virtual {p4, v0}, Lcom/ramotion/fluidslider/FluidSlider;->setBubbleText(Ljava/lang/String;)V

    new-instance p4, Lrh/f;

    invoke-direct {p4, p0, p1, p2, p3}, Lrh/f;-><init>(Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;Lng/e;J)V

    invoke-static {p4}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method

.method public final f(Lnh/u;J)V
    .registers 21
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    invoke-static {}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->h()Z

    move-result v4

    if-nez v4, :cond_d

    return-void

    :cond_d
    iget-object v4, v0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->g:Landroid/view/View;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, v0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->j:Lcom/ramotion/fluidslider/FluidSlider;

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, v1, Lnh/u;->y:Log/i0$b;

    if-eqz v4, :cond_1f

    iget-wide v4, v4, Log/i0$b;->a:J

    goto :goto_21

    :cond_1f
    const-wide/16 v4, 0x1

    :goto_21
    sget-object v6, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    sub-long/2addr v6, v4

    add-long v8, v6, v2

    sget-object v10, Lkg/f3;->e0:Lcg/z;

    invoke-virtual {v10}, Lcg/z;->a()Z

    move-result v10

    if-eqz v10, :cond_3b

    iget-object v10, v1, Lnh/u;->b:Lng/e;

    invoke-virtual {v0, v8, v9, v10}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->g(JLng/e;)V

    goto :goto_3e

    :cond_3b
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->b()V

    :goto_3e
    iget-object v10, v1, Lnh/u;->l:Lnh/h;

    iget-object v10, v10, Lnh/h;->a:Lfg/c;

    const-string v11, "  \u00b7  "

    const-string v12, " \u2014 "

    if-eqz v10, :cond_6f

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->h:Landroid/widget/TextView;

    iget-wide v6, v10, Lfg/c;->g:J

    sget-boolean v13, Lvh/j1;->a:Z

    invoke-static {v6, v7, v13}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v6

    iget-wide v13, v10, Lfg/c;->h:J

    sget-boolean v7, Lvh/j1;->a:Z

    invoke-static {v13, v14, v7}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v9}, Lvh/j1;->e(J)Ljava/lang/String;

    move-result-object v13

    invoke-static {v6, v12, v7, v11, v13}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->i:Landroid/widget/TextView;

    invoke-virtual {v10}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_9a

    :cond_6f
    iget-object v10, v0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->h:Landroid/widget/TextView;

    sget-boolean v13, Lvh/j1;->a:Z

    invoke-static {v6, v7, v13}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-wide v15, Lag/g0;->a:J

    add-long/2addr v13, v15

    sget-boolean v7, Lvh/j1;->a:Z

    invoke-static {v13, v14, v7}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v9}, Lvh/j1;->e(J)Ljava/lang/String;

    move-result-object v13

    invoke-static {v6, v12, v7, v11, v13}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v10, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v6, v0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->i:Landroid/widget/TextView;

    iget-object v1, v1, Lnh/u;->b:Lng/e;

    invoke-virtual {v1}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_9a
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->j:Lcom/ramotion/fluidslider/FluidSlider;

    long-to-float v6, v2

    long-to-float v7, v4

    div-float/2addr v6, v7

    invoke-virtual {v1, v6}, Lcom/ramotion/fluidslider/FluidSlider;->setPosition(F)V

    invoke-static {v8, v9}, Lvh/j1;->e(J)Ljava/lang/String;

    move-result-object v1

    iget-object v6, v0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->j:Lcom/ramotion/fluidslider/FluidSlider;

    long-to-double v2, v2

    long-to-double v4, v4

    const-wide v7, 0x3fef5c28f5c28f5cL    # 0.98

    mul-double v4, v4, v7

    cmpg-double v7, v2, v4

    if-gez v7, :cond_bb

    const-string v2, "\u00ab "

    invoke-static {v2, v1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_bb
    invoke-virtual {v6, v1}, Lcom/ramotion/fluidslider/FluidSlider;->setBubbleText(Ljava/lang/String;)V

    return-void
.end method

.method public final g(JLng/e;)V
    .registers 22

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v3, p3

    sget-object v4, Lfh/l;->a:Ljava/util/LinkedHashMap;

    sget-boolean v4, Ljg/d;->a:Z

    const-wide/16 v5, 0x3e8

    const/4 v7, 0x0

    const/4 v8, 0x0

    if-eqz v4, :cond_54

    div-long/2addr v1, v5

    long-to-int v2, v1

    div-int/lit8 v2, v2, 0x3c

    sget-object v1, Llh/b0;->a:Luc/f;

    instance-of v4, v1, Ljava/util/Collection;

    if-eqz v4, :cond_21

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v1

    goto :goto_3c

    :cond_21
    invoke-virtual {v1}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_25
    move-object v4, v1

    check-cast v4, Luc/e;

    iget-boolean v4, v4, Luc/e;->c:Z

    if-eqz v4, :cond_3b

    move-object v4, v1

    check-cast v4, Luc/e;

    invoke-virtual {v4}, Luc/e;->next()Ljava/lang/Object;

    add-int/lit8 v7, v7, 0x1

    if-ltz v7, :cond_37

    goto :goto_25

    :cond_37
    invoke-static {}, Ldc/l;->M()V

    throw v8

    :cond_3b
    move v1, v7

    :goto_3c
    rem-int/2addr v2, v1

    sget-object v1, Llh/b0;->b:Lkg/y1;

    sget-object v4, Llh/b0;->a:Luc/f;

    iget v4, v4, Luc/d;->a:I

    add-int/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lkg/y1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_1c8

    :cond_54
    invoke-static {v3}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v4

    if-eqz v4, :cond_63

    invoke-virtual {v4, v1, v2, v3}, Log/m;->l(JLng/e;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_63

    move-object v8, v4

    goto/16 :goto_1c8

    :cond_63
    sget-object v4, Lfh/l;->a:Ljava/util/LinkedHashMap;

    iget-object v9, v3, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v4, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    sget-object v9, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v4, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_75

    goto/16 :goto_1c8

    :cond_75
    sget-object v4, Lpg/p;->a:Lcc/n;

    sget-object v4, Lpg/p;->e:Ljava/lang/String;

    new-instance v10, Lcc/j;

    invoke-direct {v10, v8, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v11, Lcc/j;

    invoke-direct {v11, v9, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    if-nez v4, :cond_86

    goto :goto_ad

    :cond_86
    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const-string v9, "token"

    invoke-virtual {v4, v9}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_93

    goto :goto_ad

    :cond_93
    invoke-virtual {v4}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_9a

    goto :goto_ad

    :cond_9a
    invoke-virtual {v4}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_a1

    goto :goto_ad

    :cond_a1
    invoke-virtual {v4}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v13

    invoke-static {v7, v13}, Ldc/s;->e0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    if-nez v13, :cond_b1

    :goto_ad
    move-wide/from16 v16, v5

    goto/16 :goto_138

    :cond_b1
    invoke-virtual {v4}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v10

    const/4 v14, 0x1

    invoke-static {v14, v10}, Ldc/s;->e0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v4}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v14

    const/4 v15, 0x2

    invoke-static {v15, v14}, Ldc/s;->e0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    if-nez v10, :cond_cc

    move-wide/from16 v16, v5

    goto :goto_f4

    :cond_cc
    const-string v15, "dvr-"

    invoke-static {v10, v15, v7}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v16

    if-nez v16, :cond_f6

    move-wide/from16 v16, v5

    const-string v5, "archive-"

    invoke-static {v10, v5, v7}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_f8

    const-string v6, "tracks-"

    invoke-static {v10, v6, v7}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_f4

    if-eqz v14, :cond_f4

    invoke-static {v14, v15, v7}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_f8

    invoke-static {v14, v5, v7}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_f8

    :cond_f4
    :goto_f4
    move-object v10, v11

    goto :goto_138

    :cond_f6
    move-wide/from16 v16, v5

    :cond_f8
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v4}, Landroid/net/Uri;->getQueryParameterNames()Ljava/util/Set;

    move-result-object v6

    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-static {v6}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v10

    invoke-static {v10}, Ldc/a0;->c(I)I

    move-result v10

    const/16 v11, 0x10

    if-ge v10, v11, :cond_10e

    const/16 v10, 0x10

    :cond_10e
    invoke-direct {v7, v10}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_115
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_12e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v4, v11}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_12a

    const-string v11, ""

    :cond_12a
    invoke-interface {v7, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_115

    :cond_12e
    new-instance v4, Lfh/l$a;

    invoke-direct {v4, v9, v12, v13, v7}, Lfh/l$a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/LinkedHashMap;)V

    new-instance v10, Lcc/j;

    invoke-direct {v10, v5, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_138
    iget-object v4, v10, Lcc/j;->a:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Boolean;

    iget-object v5, v10, Lcc/j;->b:Ljava/lang/Object;

    check-cast v5, Lfh/l$a;

    if-nez v4, :cond_144

    goto/16 :goto_1c8

    :cond_144
    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15c

    sget-object v1, Lfh/l;->a:Ljava/util/LinkedHashMap;

    iget-object v2, v3, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1c8

    iget-object v2, v3, Lng/e;->a:Ljava/lang/String;

    invoke-interface {v1, v2, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1c8

    :cond_15c
    if-nez v5, :cond_15f

    goto :goto_1c8

    :cond_15f
    iget-object v4, v5, Lfh/l$a;->a:Ljava/lang/String;

    iget-object v6, v5, Lfh/l$a;->b:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "://"

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x6

    invoke-static {v6, v4, v8}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v4

    iget-object v6, v5, Lfh/l$a;->c:Ljava/lang/String;

    invoke-static {v4, v6}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const/16 v6, 0x5dc

    int-to-long v6, v6

    add-long/2addr v1, v6

    div-long v1, v1, v16

    long-to-int v2, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ".jpg"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v1, v5, Lfh/l$a;->d:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1a6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v4, v2, v5}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1a6

    :cond_1c2
    iget-object v1, v4, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v8

    :cond_1c8
    :goto_1c8
    if-nez v8, :cond_1ce

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->b()V

    return-void

    :cond_1ce
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->q:Ljava/lang/String;

    invoke-virtual {v8, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d7

    return-void

    :cond_1d7
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v1

    sget-object v2, Lag/g0;->c:Lcc/n;

    const/16 v2, 0x64

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v2, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$b;

    invoke-direct {v2, v0, v1, v8, v3}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$b;-><init>(Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;ILjava/lang/String;Lng/e;)V

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    if-gtz v1, :cond_200

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_200
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final getSeekingCurrently()Z
    .registers 2

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->n:Z

    return v0
.end method

.method public final setSeekingCurrently(Z)V
    .registers 2

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->n:Z

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.views.HudInfoView.a (studio.scillarium.ottnavigator.ui.views.HudInfoView$a)
.class public final Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

.field public final synthetic b:Lng/e;

.field public final synthetic c:J


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;Lng/e;J)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$a;->a:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$a;->b:Lng/e;

    iput-wide p3, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$a;->c:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    :try_start_0
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$a;->a:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$a;->b:Lng/e;

    iget-wide v2, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$a;->c:J

    sget v4, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->r:I

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->e(Lng/e;JZ)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    return-void

    :catch_d
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.views.HudInfoView.b (studio.scillarium.ottnavigator.ui.views.HudInfoView$b)
.class public final Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

.field public final synthetic b:I

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Lng/e;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;ILjava/lang/String;Lng/e;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$b;->a:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    iput p2, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$b;->b:I

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$b;->c:Ljava/lang/String;

    iput-object p4, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$b;->d:Lng/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 11

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$b;->a:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    :try_start_2
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    iget v2, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$b;->b:I

    if-eq v1, v2, :cond_d

    return-void

    :cond_d
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->k:Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->l:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->k:Landroid/widget/ImageView;

    iget-object v4, v0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->l:Landroid/widget/ImageView;

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$b;->c:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    new-instance v7, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$c;

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$b;->d:Lng/e;

    invoke-direct {v7, v1, v0}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$c;-><init>(Lng/e;Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;)V

    new-instance v8, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$d;

    invoke-direct {v8, v0}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$d;-><init>(Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;)V

    const/16 v9, 0x8

    const/4 v6, 0x0

    invoke-static/range {v3 .. v9}, Lvh/e;->e(Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/net/Uri;Lag/a0;Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$c;Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$d;I)V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_34} :catch_35

    return-void

    :catch_35
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.views.HudInfoView.c (studio.scillarium.ottnavigator.ui.views.HudInfoView$c)
.class public final Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/l<",
        "Landroid/net/Uri;",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;


# direct methods
.method public constructor <init>(Lng/e;Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$c;->a:Lng/e;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$c;->b:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    check-cast p1, Landroid/net/Uri;

    sget-object p1, Lfh/l;->a:Ljava/util/LinkedHashMap;

    sget-object p1, Lfh/l;->a:Ljava/util/LinkedHashMap;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$c;->a:Lng/e;

    iget-object v0, v0, Lng/e;->a:Ljava/lang/String;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget p1, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->r:I

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$c;->b:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->b()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class studio.scillarium.ottnavigator.ui.views.HudInfoView.d (studio.scillarium.ottnavigator.ui.views.HudInfoView$d)
.class public final Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$d;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/l<",
        "Landroid/net/Uri;",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$d;->a:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Landroid/net/Uri;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$d;->a:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->q:Ljava/lang/String;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class rh.f (rh.f)
.class public final synthetic Lrh/f;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

.field public final synthetic b:Lng/e;

.field public final synthetic c:J


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;Lng/e;J)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrh/f;->a:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    iput-object p2, p0, Lrh/f;->b:Lng/e;

    iput-wide p3, p0, Lrh/f;->c:J

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    sget v0, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->r:I

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->f:Lah/v0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v0, p0, Lrh/f;->c:J

    iget-object v2, p0, Lrh/f;->b:Lng/e;

    invoke-static {v0, v1, v2}, Lah/v0;->f(JLng/e;)Lfg/c;

    move-result-object v3

    if-nez v3, :cond_1b

    invoke-static {v0, v1, v2}, Lah/v0;->o(JLng/e;)Lng/h;

    move-result-object v3

    goto :goto_21

    :cond_1b
    new-instance v4, Lng/h;

    invoke-direct {v4, v3}, Lng/h;-><init>(Lfg/c;)V

    move-object v3, v4

    :goto_21
    iget-object v4, p0, Lrh/f;->a:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    iput-object v3, v4, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->o:Lng/h;

    sget-object v3, Lag/g0;->c:Lcc/n;

    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    new-instance v3, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$a;

    invoke-direct {v3, v4, v2, v0, v1}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$a;-><init>(Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;Lng/e;J)V

    const-wide/16 v0, 0x0

    cmp-long v2, v5, v0

    if-gtz v2, :cond_47

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_52

    :cond_47
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_52
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
