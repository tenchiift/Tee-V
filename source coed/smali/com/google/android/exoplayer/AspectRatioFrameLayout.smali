###### Class com.google.android.exoplayer.AspectRatioFrameLayout (com.google.android.exoplayer.AspectRatioFrameLayout)
.class public final Lcom/google/android/exoplayer/AspectRatioFrameLayout;
.super Landroid/widget/FrameLayout;


# instance fields
.field public a:F


# virtual methods
.method public final onMeasure(II)V
    .registers 9

    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    iget p1, p0, Lcom/google/android/exoplayer/AspectRatioFrameLayout;->a:F

    const/4 p2, 0x0

    cmpl-float p1, p1, p2

    if-nez p1, :cond_b

    goto :goto_28

    :cond_b
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    int-to-float v1, p1

    int-to-float v2, v0

    div-float v3, v1, v2

    iget v4, p0, Lcom/google/android/exoplayer/AspectRatioFrameLayout;->a:F

    div-float/2addr v4, v3

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v5, 0x3c23d70a    # 0.01f

    cmpg-float v3, v3, v5

    if-gtz v3, :cond_29

    :goto_28
    return-void

    :cond_29
    cmpl-float p2, v4, p2

    if-lez p2, :cond_32

    iget p2, p0, Lcom/google/android/exoplayer/AspectRatioFrameLayout;->a:F

    div-float/2addr v1, p2

    float-to-int v0, v1

    goto :goto_37

    :cond_32
    iget p1, p0, Lcom/google/android/exoplayer/AspectRatioFrameLayout;->a:F

    mul-float v2, v2, p1

    float-to-int p1, v2

    :goto_37
    const/high16 p2, 0x40000000    # 2.0f

    invoke-static {p1, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    invoke-static {v0, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    return-void
.end method

.method public setAspectRatio(F)V
    .registers 3

    iget v0, p0, Lcom/google/android/exoplayer/AspectRatioFrameLayout;->a:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_b

    iput p1, p0, Lcom/google/android/exoplayer/AspectRatioFrameLayout;->a:F

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_b
    return-void
.end method
