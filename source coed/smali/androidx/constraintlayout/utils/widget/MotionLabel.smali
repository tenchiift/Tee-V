###### Class androidx.constraintlayout.utils.widget.MotionLabel (androidx.constraintlayout.utils.widget.MotionLabel)
.class public Landroidx/constraintlayout/utils/widget/MotionLabel;
.super Landroid/view/View;


# instance fields
.field public a:I

.field public b:Z

.field public c:F

.field public d:F

.field public e:F

.field public f:F

.field public g:Ljava/lang/String;

.field public h:I

.field public i:I

.field public j:I

.field public k:F

.field public l:F

.field public m:F

.field public n:F

.field public o:F

.field public p:F

.field public q:F

.field public r:F


# direct methods
.method private getHorizontalOffset()F
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->f:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    iget-object v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->g:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    const/4 v0, 0x0

    throw v0
.end method

.method private getVerticalOffset()F
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->f:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    const/4 v0, 0x0

    throw v0
.end method

.method private setUpTheme(Landroid/content/Context;)V
    .registers 5

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    const v1, 0x7f040166

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    const/4 p1, 0x0

    throw p1
.end method


# virtual methods
.method public final a()V
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->o:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->p:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->q:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->r:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    const/4 v0, 0x0

    throw v0
.end method

.method public getRound()F
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->d:F

    return v0
.end method

.method public getRoundPercent()F
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->c:F

    return v0
.end method

.method public getScaleFromTextSize()F
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->f:F

    return v0
.end method

.method public getTextBackgroundPanX()F
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->o:F

    return v0
.end method

.method public getTextBackgroundPanY()F
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->p:F

    return v0
.end method

.method public getTextBackgroundRotate()F
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->r:F

    return v0
.end method

.method public getTextBackgroundZoom()F
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->q:F

    return v0
.end method

.method public getTextOutlineColor()I
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->a:I

    return v0
.end method

.method public getTextPanX()F
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->m:F

    return v0
.end method

.method public getTextPanY()F
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->n:F

    return v0
.end method

.method public getTextureHeight()F
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->k:F

    return v0
.end method

.method public getTextureWidth()F
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->l:F

    return v0
.end method

.method public getTypeface()Landroid/graphics/Typeface;
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public final layout(IIII)V
    .registers 5

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->layout(IIII)V

    iget p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->f:F

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    if-eqz p1, :cond_10

    const/high16 p3, 0x3f800000    # 1.0f

    goto :goto_15

    :cond_10
    iget p3, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->e:F

    iget p4, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->f:F

    div-float/2addr p3, p4

    :goto_15
    iget-boolean p4, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->b:Z

    if-nez p4, :cond_1b

    if-nez p1, :cond_21

    :cond_1b
    if-nez p4, :cond_22

    cmpl-float p1, p3, p2

    if-nez p1, :cond_22

    :cond_21
    return-void

    :cond_22
    const/4 p1, 0x0

    throw p1
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->f:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_d

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_12

    :cond_d
    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->e:F

    iget v2, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->f:F

    div-float/2addr v0, v2

    :goto_12
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-boolean v2, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->b:Z

    const/4 v3, 0x0

    if-nez v2, :cond_36

    cmpl-float v0, v0, v1

    if-nez v0, :cond_36

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->h:I

    int-to-float v0, v0

    invoke-direct {p0}, Landroidx/constraintlayout/utils/widget/MotionLabel;->getHorizontalOffset()F

    move-result v1

    add-float/2addr v0, v1

    iget v1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->i:I

    int-to-float v1, v1

    invoke-direct {p0}, Landroidx/constraintlayout/utils/widget/MotionLabel;->getVerticalOffset()F

    move-result v2

    add-float/2addr v1, v2

    iget-object v2, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->g:Ljava/lang/String;

    const/4 v4, 0x0

    add-float/2addr v4, v0

    invoke-virtual {p1, v2, v4, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    :cond_36
    if-eqz v2, :cond_39

    throw v3

    :cond_39
    invoke-direct {p0}, Landroidx/constraintlayout/utils/widget/MotionLabel;->getHorizontalOffset()F

    invoke-direct {p0}, Landroidx/constraintlayout/utils/widget/MotionLabel;->getVerticalOffset()F

    const/4 p1, 0x0

    throw p1
.end method

.method public final onMeasure(II)V
    .registers 6

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->h:I

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    iput v2, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->i:I

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    const/high16 v2, 0x40000000    # 2.0f

    if-ne v0, v2, :cond_2c

    if-ne v1, v2, :cond_2c

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void

    :cond_2c
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->g:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    throw p1
.end method

.method public setGravity(I)V
    .registers 9
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "RtlHardcoded"
        }
    .end annotation

    const v0, 0x800007

    and-int v1, p1, v0

    const v2, 0x800003

    if-nez v1, :cond_b

    or-int/2addr p1, v2

    :cond_b
    and-int/lit8 v1, p1, 0x70

    if-nez v1, :cond_11

    or-int/lit8 p1, p1, 0x30

    :cond_11
    iget v1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->j:I

    if-eq p1, v1, :cond_18

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_18
    iput p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->j:I

    and-int/lit8 v1, p1, 0x70

    const/high16 v3, -0x40800000    # -1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/16 v6, 0x30

    if-eq v1, v6, :cond_2f

    const/16 v6, 0x50

    if-eq v1, v6, :cond_2c

    iput v5, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->n:F

    goto :goto_31

    :cond_2c
    iput v4, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->n:F

    goto :goto_31

    :cond_2f
    iput v3, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->n:F

    :goto_31
    and-int/2addr p1, v0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_45

    const/4 v0, 0x5

    if-eq p1, v0, :cond_42

    if-eq p1, v2, :cond_45

    const v0, 0x800005

    if-eq p1, v0, :cond_42

    iput v5, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->m:F

    return-void

    :cond_42
    iput v4, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->m:F

    return-void

    :cond_45
    iput v3, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->m:F

    return-void
.end method

.method public setRound(F)V
    .registers 6

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_12

    iput p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->d:F

    iget p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->c:F

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->c:F

    invoke-virtual {p0, p1}, Landroidx/constraintlayout/utils/widget/MotionLabel;->setRoundPercent(F)V

    return-void

    :cond_12
    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->d:F

    const/4 v1, 0x0

    const/4 v2, 0x1

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_1c

    const/4 v0, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    :goto_1d
    iput p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->d:F

    const/4 v3, 0x0

    cmpl-float p1, p1, v3

    if-nez p1, :cond_2d

    invoke-virtual {p0, v1}, Landroid/view/View;->setClipToOutline(Z)V

    if-eqz v0, :cond_2c

    invoke-virtual {p0}, Landroid/view/View;->invalidateOutline()V

    :cond_2c
    return-void

    :cond_2d
    invoke-virtual {p0, v2}, Landroid/view/View;->setClipToOutline(Z)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    const/4 p1, 0x0

    throw p1
.end method

.method public setRoundPercent(F)V
    .registers 6

    iget v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->c:F

    const/4 v1, 0x0

    const/4 v2, 0x1

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    iput p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->c:F

    const/4 v3, 0x0

    cmpl-float p1, p1, v3

    if-nez p1, :cond_1b

    invoke-virtual {p0, v1}, Landroid/view/View;->setClipToOutline(Z)V

    if-eqz v0, :cond_1a

    invoke-virtual {p0}, Landroid/view/View;->invalidateOutline()V

    :cond_1a
    return-void

    :cond_1b
    invoke-virtual {p0, v2}, Landroid/view/View;->setClipToOutline(Z)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    const/4 p1, 0x0

    throw p1
.end method

.method public setScaleFromTextSize(F)V
    .registers 2

    iput p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->f:F

    return-void
.end method

.method public setText(Ljava/lang/CharSequence;)V
    .registers 2

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->g:Ljava/lang/String;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTextBackgroundPanX(F)V
    .registers 2

    iput p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->o:F

    invoke-virtual {p0}, Landroidx/constraintlayout/utils/widget/MotionLabel;->a()V

    const/4 p1, 0x0

    throw p1
.end method

.method public setTextBackgroundPanY(F)V
    .registers 2

    iput p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->p:F

    invoke-virtual {p0}, Landroidx/constraintlayout/utils/widget/MotionLabel;->a()V

    const/4 p1, 0x0

    throw p1
.end method

.method public setTextBackgroundRotate(F)V
    .registers 2

    iput p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->r:F

    invoke-virtual {p0}, Landroidx/constraintlayout/utils/widget/MotionLabel;->a()V

    const/4 p1, 0x0

    throw p1
.end method

.method public setTextBackgroundZoom(F)V
    .registers 2

    iput p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->q:F

    invoke-virtual {p0}, Landroidx/constraintlayout/utils/widget/MotionLabel;->a()V

    const/4 p1, 0x0

    throw p1
.end method

.method public setTextFillColor(I)V
    .registers 2

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTextOutlineColor(I)V
    .registers 2

    iput p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->a:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->b:Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTextOutlineThickness(F)V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->b:Z

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 p1, 0x0

    iput-boolean p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->b:Z

    :cond_c
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTextPanX(F)V
    .registers 2

    iput p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->m:F

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTextPanY(F)V
    .registers 2

    iput p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->n:F

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTextSize(F)V
    .registers 2

    iput p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->e:F

    iget p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->f:F

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    const/4 p1, 0x0

    throw p1
.end method

.method public setTextureHeight(F)V
    .registers 2

    iput p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->k:F

    invoke-virtual {p0}, Landroidx/constraintlayout/utils/widget/MotionLabel;->a()V

    const/4 p1, 0x0

    throw p1
.end method

.method public setTextureWidth(F)V
    .registers 2

    iput p1, p0, Landroidx/constraintlayout/utils/widget/MotionLabel;->l:F

    invoke-virtual {p0}, Landroidx/constraintlayout/utils/widget/MotionLabel;->a()V

    const/4 p1, 0x0

    throw p1
.end method

.method public setTypeface(Landroid/graphics/Typeface;)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method
