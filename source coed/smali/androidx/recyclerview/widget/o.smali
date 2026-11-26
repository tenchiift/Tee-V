###### Class androidx.recyclerview.widget.o (androidx.recyclerview.widget.o)
.class public Landroidx/recyclerview/widget/o;
.super Landroidx/recyclerview/widget/RecyclerView$y;


# instance fields
.field public final i:Landroid/view/animation/LinearInterpolator;

.field public final j:Landroid/view/animation/DecelerateInterpolator;

.field public k:Landroid/graphics/PointF;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UnknownNullness"
        }
    .end annotation
.end field

.field public final l:Landroid/util/DisplayMetrics;

.field public m:Z

.field public n:F

.field public o:I

.field public p:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UnknownNullness"
        }
    .end annotation

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$y;-><init>()V

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/o;->i:Landroid/view/animation/LinearInterpolator;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/o;->j:Landroid/view/animation/DecelerateInterpolator;

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/recyclerview/widget/o;->m:Z

    iput v0, p0, Landroidx/recyclerview/widget/o;->o:I

    iput v0, p0, Landroidx/recyclerview/widget/o;->p:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iput-object p1, p0, Landroidx/recyclerview/widget/o;->l:Landroid/util/DisplayMetrics;

    return-void
.end method

.method public static g(IIIII)I
    .registers 6

    const/4 v0, -0x1

    if-eq p4, v0, :cond_1c

    if-eqz p4, :cond_12

    const/4 p0, 0x1

    if-ne p4, p0, :cond_a

    sub-int/2addr p3, p1

    return p3

    :cond_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "snap preference should be one of the constants defined in SmoothScroller, starting with SNAP_"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_12
    sub-int/2addr p2, p0

    if-lez p2, :cond_16

    return p2

    :cond_16
    sub-int/2addr p3, p1

    if-gez p3, :cond_1a

    return p3

    :cond_1a
    const/4 p0, 0x0

    return p0

    :cond_1c
    sub-int/2addr p2, p0

    return p2
.end method


# virtual methods
.method public final c(IILandroidx/recyclerview/widget/RecyclerView$y$a;)V
    .registers 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UnknownNullness"
        }
    .end annotation

    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$y;->b:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->n:Landroidx/recyclerview/widget/RecyclerView$o;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$y;->f()V

    return-void

    :cond_e
    iget v0, p0, Landroidx/recyclerview/widget/o;->o:I

    sub-int p1, v0, p1

    mul-int v0, v0, p1

    const/4 v1, 0x0

    if-gtz v0, :cond_18

    const/4 p1, 0x0

    :cond_18
    iput p1, p0, Landroidx/recyclerview/widget/o;->o:I

    iget v0, p0, Landroidx/recyclerview/widget/o;->p:I

    sub-int p2, v0, p2

    mul-int v0, v0, p2

    if-gtz v0, :cond_23

    goto :goto_24

    :cond_23
    move v1, p2

    :goto_24
    iput v1, p0, Landroidx/recyclerview/widget/o;->p:I

    if-nez p1, :cond_8c

    if-nez v1, :cond_8c

    iget p1, p0, Landroidx/recyclerview/widget/RecyclerView$y;->a:I

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$y;->a(I)Landroid/graphics/PointF;

    move-result-object p1

    if-eqz p1, :cond_85

    iget p2, p1, Landroid/graphics/PointF;->x:F

    const/4 v0, 0x0

    cmpl-float v1, p2, v0

    if-nez v1, :cond_40

    iget v1, p1, Landroid/graphics/PointF;->y:F

    cmpl-float v0, v1, v0

    if-nez v0, :cond_40

    goto :goto_85

    :cond_40
    mul-float p2, p2, p2

    iget v0, p1, Landroid/graphics/PointF;->y:F

    mul-float v0, v0, v0

    add-float/2addr v0, p2

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p2, v0

    iget v0, p1, Landroid/graphics/PointF;->x:F

    div-float/2addr v0, p2

    iput v0, p1, Landroid/graphics/PointF;->x:F

    iget v1, p1, Landroid/graphics/PointF;->y:F

    div-float/2addr v1, p2

    iput v1, p1, Landroid/graphics/PointF;->y:F

    iput-object p1, p0, Landroidx/recyclerview/widget/o;->k:Landroid/graphics/PointF;

    const p1, 0x461c4000    # 10000.0f

    mul-float v0, v0, p1

    float-to-int p2, v0

    iput p2, p0, Landroidx/recyclerview/widget/o;->o:I

    mul-float v1, v1, p1

    float-to-int p1, v1

    iput p1, p0, Landroidx/recyclerview/widget/o;->p:I

    const/16 p1, 0x2710

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/o;->l(I)I

    move-result p1

    iget p2, p0, Landroidx/recyclerview/widget/o;->o:I

    int-to-float p2, p2

    const v0, 0x3f99999a    # 1.2f

    mul-float p2, p2, v0

    float-to-int p2, p2

    iget v1, p0, Landroidx/recyclerview/widget/o;->p:I

    int-to-float v1, v1

    mul-float v1, v1, v0

    float-to-int v1, v1

    int-to-float p1, p1

    mul-float p1, p1, v0

    float-to-int p1, p1

    iget-object v0, p0, Landroidx/recyclerview/widget/o;->i:Landroid/view/animation/LinearInterpolator;

    invoke-virtual {p3, p2, v1, p1, v0}, Landroidx/recyclerview/widget/RecyclerView$y$a;->b(IIILandroid/view/animation/Interpolator;)V

    return-void

    :cond_85
    :goto_85
    iget p1, p0, Landroidx/recyclerview/widget/RecyclerView$y;->a:I

    iput p1, p3, Landroidx/recyclerview/widget/RecyclerView$y$a;->d:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$y;->f()V

    :cond_8c
    return-void
.end method

.method public d()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Landroidx/recyclerview/widget/o;->p:I

    iput v0, p0, Landroidx/recyclerview/widget/o;->o:I

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/recyclerview/widget/o;->k:Landroid/graphics/PointF;

    return-void
.end method

.method public e(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$y$a;)V
    .registers 9
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UnknownNullness"
        }
    .end annotation

    iget-object v0, p0, Landroidx/recyclerview/widget/o;->k:Landroid/graphics/PointF;

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_15

    iget v0, v0, Landroid/graphics/PointF;->x:F

    cmpl-float v0, v0, v4

    if-nez v0, :cond_f

    goto :goto_15

    :cond_f
    if-lez v0, :cond_13

    const/4 v0, 0x1

    goto :goto_16

    :cond_13
    const/4 v0, -0x1

    goto :goto_16

    :cond_15
    :goto_15
    const/4 v0, 0x0

    :goto_16
    invoke-virtual {p0, v0, p1}, Landroidx/recyclerview/widget/o;->h(ILandroid/view/View;)I

    move-result v0

    iget-object v5, p0, Landroidx/recyclerview/widget/o;->k:Landroid/graphics/PointF;

    if-eqz v5, :cond_2a

    iget v5, v5, Landroid/graphics/PointF;->y:F

    cmpl-float v4, v5, v4

    if-nez v4, :cond_25

    goto :goto_2a

    :cond_25
    if-lez v4, :cond_29

    const/4 v1, 0x1

    goto :goto_2a

    :cond_29
    const/4 v1, -0x1

    :cond_2a
    :goto_2a
    invoke-virtual {p0, v1, p1}, Landroidx/recyclerview/widget/o;->i(ILandroid/view/View;)I

    move-result p1

    mul-int v1, v0, v0

    mul-int v2, p1, p1

    add-int/2addr v2, v1

    int-to-double v1, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-int v1, v1

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/o;->k(I)I

    move-result v1

    if-lez v1, :cond_46

    neg-int v0, v0

    neg-int p1, p1

    iget-object v2, p0, Landroidx/recyclerview/widget/o;->j:Landroid/view/animation/DecelerateInterpolator;

    invoke-virtual {p2, v0, p1, v1, v2}, Landroidx/recyclerview/widget/RecyclerView$y$a;->b(IIILandroid/view/animation/Interpolator;)V

    :cond_46
    return-void
.end method

.method public h(ILandroid/view/View;)I
    .registers 7
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UnknownNullness"
        }
    .end annotation

    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$y;->c:Landroidx/recyclerview/widget/RecyclerView$o;

    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->e()Z

    move-result v1

    if-nez v1, :cond_b

    goto :goto_2f

    :cond_b
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$p;

    invoke-static {p2}, Landroidx/recyclerview/widget/RecyclerView$o;->B(Landroid/view/View;)I

    move-result v2

    iget v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    sub-int/2addr v2, v3

    invoke-static {p2}, Landroidx/recyclerview/widget/RecyclerView$o;->E(Landroid/view/View;)I

    move-result p2

    iget v1, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr p2, v1

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->I()I

    move-result v1

    iget v3, v0, Landroidx/recyclerview/widget/RecyclerView$o;->n:I

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->J()I

    move-result v0

    sub-int/2addr v3, v0

    invoke-static {v2, p2, v1, v3, p1}, Landroidx/recyclerview/widget/o;->g(IIIII)I

    move-result p1

    return p1

    :cond_2f
    :goto_2f
    const/4 p1, 0x0

    return p1
.end method

.method public i(ILandroid/view/View;)I
    .registers 7
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UnknownNullness"
        }
    .end annotation

    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$y;->c:Landroidx/recyclerview/widget/RecyclerView$o;

    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->f()Z

    move-result v1

    if-nez v1, :cond_b

    goto :goto_2f

    :cond_b
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$p;

    invoke-static {p2}, Landroidx/recyclerview/widget/RecyclerView$o;->F(Landroid/view/View;)I

    move-result v2

    iget v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    sub-int/2addr v2, v3

    invoke-static {p2}, Landroidx/recyclerview/widget/RecyclerView$o;->z(Landroid/view/View;)I

    move-result p2

    iget v1, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    add-int/2addr p2, v1

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->K()I

    move-result v1

    iget v3, v0, Landroidx/recyclerview/widget/RecyclerView$o;->o:I

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->H()I

    move-result v0

    sub-int/2addr v3, v0

    invoke-static {v2, p2, v1, v3, p1}, Landroidx/recyclerview/widget/o;->g(IIIII)I

    move-result p1

    return p1

    :cond_2f
    :goto_2f
    const/4 p1, 0x0

    return p1
.end method

.method public j(Landroid/util/DisplayMetrics;)F
    .registers 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UnknownNullness"
        }
    .end annotation

    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float p1, p1

    const/high16 v0, 0x41c80000    # 25.0f

    div-float/2addr v0, p1

    return v0
.end method

.method public final k(I)I
    .registers 6

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/o;->l(I)I

    move-result p1

    int-to-double v0, p1

    const-wide v2, 0x3fd57a786c22680aL    # 0.3356

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p1, v0

    return p1
.end method

.method public l(I)I
    .registers 4

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    int-to-float p1, p1

    iget-boolean v0, p0, Landroidx/recyclerview/widget/o;->m:Z

    if-nez v0, :cond_14

    iget-object v0, p0, Landroidx/recyclerview/widget/o;->l:Landroid/util/DisplayMetrics;

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/o;->j(Landroid/util/DisplayMetrics;)F

    move-result v0

    iput v0, p0, Landroidx/recyclerview/widget/o;->n:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/recyclerview/widget/o;->m:Z

    :cond_14
    iget v0, p0, Landroidx/recyclerview/widget/o;->n:F

    mul-float p1, p1, v0

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p1, v0

    return p1
.end method
