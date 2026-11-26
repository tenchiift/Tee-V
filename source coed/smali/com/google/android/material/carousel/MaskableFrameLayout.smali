###### Class com.google.android.material.carousel.MaskableFrameLayout (com.google.android.material.carousel.MaskableFrameLayout)
.class public Lcom/google/android/material/carousel/MaskableFrameLayout;
.super Landroid/widget/FrameLayout;

# interfaces
.implements Lu8/h;
.implements Ll9/o;


# static fields
.field public static final synthetic c:I


# instance fields
.field public a:F

.field public b:Ll9/k;


# virtual methods
.method public final a()V
    .registers 6

    iget v0, p0, Lcom/google/android/material/carousel/MaskableFrameLayout;->a:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_2c

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    iget v2, p0, Lcom/google/android/material/carousel/MaskableFrameLayout;->a:F

    const/4 v3, 0x0

    invoke-static {v3, v0, v3, v1, v2}, Lo8/a;->b(FFFFF)F

    move-result v0

    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v1, v0, v3, v2, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {p0, v1}, Lcom/google/android/material/carousel/MaskableFrameLayout;->setMaskRectF(Landroid/graphics/RectF;)V

    :cond_2c
    return-void
.end method

.method public final dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public final getFocusedRect(Landroid/graphics/Rect;)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public getMaskRectF()Landroid/graphics/RectF;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getMaskXPercentage()F
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget v0, p0, Lcom/google/android/material/carousel/MaskableFrameLayout;->a:F

    return v0
.end method

.method public getShapeAppearanceModel()Ll9/k;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/carousel/MaskableFrameLayout;->b:Ll9/k;

    return-object v0
.end method

.method public final onAttachedToWindow()V
    .registers 1

    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    return-void
.end method

.method public final onDetachedFromWindow()V
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public final onHoverEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    const/4 p1, 0x0

    throw p1
.end method

.method public final onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    invoke-virtual {p0}, Landroid/view/View;->getX()F

    move-result p1

    const/4 v1, 0x0

    cmpl-float p1, p1, v1

    if-gtz p1, :cond_1a

    invoke-virtual {p0}, Landroid/view/View;->getY()F

    move-result p1

    cmpl-float p1, p1, v1

    if-lez p1, :cond_19

    throw v0

    :cond_19
    throw v0

    :cond_1a
    throw v0
.end method

.method public final onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public final onSizeChanged(IIII)V
    .registers 5

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    iget p1, p0, Lcom/google/android/material/carousel/MaskableFrameLayout;->a:F

    const/high16 p2, -0x40800000    # -1.0f

    cmpl-float p1, p1, p2

    if-eqz p1, :cond_e

    invoke-virtual {p0}, Lcom/google/android/material/carousel/MaskableFrameLayout;->a()V

    :cond_e
    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClickableViewAccessibility"
        }
    .end annotation

    const/4 p1, 0x0

    throw p1
.end method

.method public setForceCompatClipping(Z)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setMaskRectF(Landroid/graphics/RectF;)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setMaskXPercentage(F)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v0, v1}, Landroidx/appcompat/widget/i;->g(FFF)F

    move-result p1

    iget v0, p0, Lcom/google/android/material/carousel/MaskableFrameLayout;->a:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_12

    iput p1, p0, Lcom/google/android/material/carousel/MaskableFrameLayout;->a:F

    invoke-virtual {p0}, Lcom/google/android/material/carousel/MaskableFrameLayout;->a()V

    :cond_12
    return-void
.end method

.method public setOnHoverListener(Landroid/view/View$OnHoverListener;)V
    .registers 2

    return-void
.end method

.method public setOnMaskChangedListener(Lu8/j;)V
    .registers 2

    return-void
.end method

.method public setShapeAppearanceModel(Ll9/k;)V
    .registers 4

    new-instance v0, Landroidx/appcompat/widget/y;

    const/16 v1, 0x11

    invoke-direct {v0, v1}, Landroidx/appcompat/widget/y;-><init>(I)V

    invoke-virtual {p1, v0}, Ll9/k;->h(Ll9/k$b;)Ll9/k;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/material/carousel/MaskableFrameLayout;->b:Ll9/k;

    const/4 p1, 0x0

    throw p1
.end method
