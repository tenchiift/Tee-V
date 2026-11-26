###### Class com.google.android.material.loadingindicator.LoadingIndicator (com.google.android.material.loadingindicator.LoadingIndicator)
.class public final Lcom/google/android/material/loadingindicator/LoadingIndicator;
.super Landroid/view/View;

# interfaces
.implements Landroid/graphics/drawable/Drawable$Callback;


# virtual methods
.method public final a()V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-virtual {p0}, Landroid/view/View;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_26

    move-object v0, p0

    :goto_d
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_14

    goto :goto_26

    :cond_14
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_1e

    invoke-virtual {p0}, Landroid/view/View;->getWindowVisibility()I

    goto :goto_22

    :cond_1e
    instance-of v1, v0, Landroid/view/View;

    if-nez v1, :cond_23

    :goto_22
    return-void

    :cond_23
    check-cast v0, Landroid/view/View;

    goto :goto_d

    :cond_26
    :goto_26
    return-void
.end method

.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .registers 2

    const-class v0, Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getContainerColor()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getContainerHeight()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getContainerWidth()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getDrawable()Le9/a;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getIndicatorColor()[I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getIndicatorSize()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public final invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 6

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    if-eqz v0, :cond_1f

    :cond_12
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    :cond_1f
    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v0

    if-nez v0, :cond_2b

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v0

    if-eqz v0, :cond_4b

    :cond_2b
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    add-int/2addr v2, v1

    sub-int/2addr v0, v2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    add-int/2addr v3, v2

    sub-int/2addr v1, v3

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    :cond_4b
    const/4 p1, 0x0

    throw p1
.end method

.method public final onMeasure(II)V
    .registers 3

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    const/4 p1, 0x0

    throw p1
.end method

.method public final onSizeChanged(IIII)V
    .registers 5

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    const/4 p1, 0x0

    throw p1
.end method

.method public final onVisibilityChanged(Landroid/view/View;I)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    invoke-virtual {p0}, Lcom/google/android/material/loadingindicator/LoadingIndicator;->a()V

    const/4 p1, 0x0

    throw p1
.end method

.method public final onWindowVisibilityChanged(I)V
    .registers 2

    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    invoke-virtual {p0}, Lcom/google/android/material/loadingindicator/LoadingIndicator;->a()V

    const/4 p1, 0x0

    throw p1
.end method

.method public setAnimatorDurationScaleProvider(Lh9/a;)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setContainerColor(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setContainerHeight(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setContainerWidth(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public varargs setIndicatorColor([I)V
    .registers 5

    array-length v0, p1

    if-nez v0, :cond_15

    const/4 p1, 0x1

    new-array p1, p1, [I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f040166

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Lah/a;->e(Landroid/content/Context;II)I

    move-result v0

    const/4 v1, 0x0

    aput v0, p1, v1

    :cond_15
    invoke-virtual {p0}, Lcom/google/android/material/loadingindicator/LoadingIndicator;->getIndicatorColor()[I

    move-result-object v0

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result p1

    if-eqz p1, :cond_20

    return-void

    :cond_20
    const/4 p1, 0x0

    throw p1
.end method

.method public setIndicatorSize(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method
