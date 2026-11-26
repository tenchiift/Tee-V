###### Class com.google.android.material.progressindicator.LinearProgressIndicator (com.google.android.material.progressindicator.LinearProgressIndicator)
.class public Lcom/google/android/material/progressindicator/LinearProgressIndicator;
.super Lcom/google/android/material/progressindicator/BaseProgressIndicator;


# virtual methods
.method public getIndeterminateAnimationType()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getIndicatorDirection()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getTrackInnerCornerRadius()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getTrackStopIndicatorPadding()Ljava/lang/Integer;
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getTrackStopIndicatorSize()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public final onLayout(ZIIII)V
    .registers 6

    invoke-super/range {p0 .. p5}, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->onLayout(ZIIII)V

    const/4 p1, 0x0

    throw p1
.end method

.method public final onSizeChanged(IIII)V
    .registers 5

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p4

    add-int/2addr p4, p3

    sub-int/2addr p1, p4

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result p3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result p4

    add-int/2addr p4, p3

    sub-int/2addr p2, p4

    invoke-virtual {p0}, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lh9/g;

    move-result-object p3

    const/4 p4, 0x0

    if-eqz p3, :cond_1e

    invoke-virtual {p3, p4, p4, p1, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_1e
    invoke-virtual {p0}, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getProgressDrawable()Lh9/b;

    move-result-object p3

    if-eqz p3, :cond_27

    invoke-virtual {p3, p4, p4, p1, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_27
    return-void
.end method

.method public setIndeterminateAnimationType(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public varargs setIndicatorColor([I)V
    .registers 2

    invoke-super {p0, p1}, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->setIndicatorColor([I)V

    const/4 p1, 0x0

    throw p1
.end method

.method public setIndicatorDirection(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setTrackCornerRadius(I)V
    .registers 2

    invoke-super {p0, p1}, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->setTrackCornerRadius(I)V

    const/4 p1, 0x0

    throw p1
.end method

.method public setTrackInnerCornerRadius(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setTrackInnerCornerRadiusFraction(F)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setTrackStopIndicatorPadding(Ljava/lang/Integer;)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setTrackStopIndicatorSize(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method
