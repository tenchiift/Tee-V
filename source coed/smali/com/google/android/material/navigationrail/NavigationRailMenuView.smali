###### Class com.google.android.material.navigationrail.NavigationRailMenuView (com.google.android.material.navigationrail.NavigationRailMenuView)
.class public Lcom/google/android/material/navigationrail/NavigationRailMenuView;
.super Lcom/google/android/material/navigation/NavigationBarMenuView;


# instance fields
.field public H:I

.field public I:I


# virtual methods
.method public final b(Landroid/content/Context;)Lcom/google/android/material/navigation/NavigationBarItemView;
    .registers 3

    new-instance v0, Lcom/google/android/material/navigationrail/NavigationRailItemView;

    invoke-direct {v0, p1}, Lcom/google/android/material/navigation/NavigationBarItemView;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public final c(Landroid/view/View;III)I
    .registers 13

    const/4 v0, 0x0

    invoke-static {p3, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_b
    const/16 v5, 0x8

    if-ge v3, v2, :cond_2b

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    instance-of v7, v6, Lcom/google/android/material/navigation/NavigationBarItemView;

    if-nez v7, :cond_28

    invoke-virtual {v6, p2, v1}, Landroid/view/View;->measure(II)V

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v7

    if-eq v7, v5, :cond_25

    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    goto :goto_26

    :cond_25
    const/4 v5, 0x0

    :goto_26
    sub-int/2addr p3, v5

    add-int/2addr v4, v5

    :cond_28
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_2b
    invoke-static {p3, v0}, Ljava/lang/Math;->max(II)I

    move-result p3

    const/4 v1, 0x1

    if-nez p1, :cond_4a

    invoke-static {v1, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    div-int/2addr p3, p4

    iget p4, p0, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->H:I

    const/4 v3, -0x1

    if-eq p4, v3, :cond_3d

    goto :goto_41

    :cond_3d
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p4

    :goto_41
    invoke-static {p4, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    invoke-static {p3, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p3

    goto :goto_52

    :cond_4a
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p3

    invoke-static {p3, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p3

    :goto_52
    const/4 p4, 0x0

    const/4 v3, 0x0

    :goto_54
    if-ge p4, v2, :cond_7c

    invoke-virtual {p0, p4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v7

    if-nez v7, :cond_62

    add-int/lit8 v3, v3, 0x1

    :cond_62
    instance-of v7, v6, Lcom/google/android/material/navigation/NavigationBarItemView;

    if-eqz v7, :cond_79

    if-eq v6, p1, :cond_79

    invoke-virtual {v6, p2, p3}, Landroid/view/View;->measure(II)V

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v7

    if-eq v7, v5, :cond_76

    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    goto :goto_77

    :cond_76
    const/4 v6, 0x0

    :goto_77
    add-int/2addr v6, v4

    move v4, v6

    :cond_79
    add-int/lit8 p4, p4, 0x1

    goto :goto_54

    :cond_7c
    sub-int/2addr v3, v1

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget p2, p0, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->I:I

    mul-int p1, p1, p2

    add-int/2addr p1, v4

    return p1
.end method

.method public getItemMinimumHeight()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->H:I

    return v0
.end method

.method public getItemSpacing()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->I:I

    return v0
.end method

.method public getMenuGravity()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public final onLayout(ZIIII)V
    .registers 11

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    sub-int/2addr p4, p2

    const/4 p2, 0x0

    const/4 p3, 0x0

    const/4 p5, 0x0

    const/4 v0, 0x0

    :goto_9
    const/16 v1, 0x8

    if-ge p3, p1, :cond_21

    invoke-virtual {p0, p3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-eq v3, v1, :cond_1e

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    add-int/2addr v0, v1

    add-int/lit8 p5, p5, 0x1

    :cond_1e
    add-int/lit8 p3, p3, 0x1

    goto :goto_9

    :cond_21
    const/4 p3, 0x1

    if-gt p5, p3, :cond_26

    const/4 p3, 0x0

    goto :goto_37

    :cond_26
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    sub-int/2addr v2, v0

    sub-int/2addr p5, p3

    div-int/2addr v2, p5

    iget p3, p0, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->I:I

    invoke-static {v2, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    :goto_37
    const/4 p5, 0x0

    const/4 v0, 0x0

    :goto_39
    if-ge p5, p1, :cond_53

    invoke-virtual {p0, p5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-eq v3, v1, :cond_50

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    add-int v4, v3, v0

    invoke-virtual {v2, p2, v0, p4, v4}, Landroid/view/View;->layout(IIII)V

    add-int/2addr v3, p3

    add-int/2addr v0, v3

    :cond_50
    add-int/lit8 p5, p5, 0x1

    goto :goto_39

    :cond_53
    return-void
.end method

.method public final onMeasure(II)V
    .registers 10

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    invoke-virtual {p0}, Lcom/google/android/material/navigation/NavigationBarMenuView;->getCurrentVisibleContentItemCount()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-le v1, v3, :cond_56

    invoke-virtual {p0}, Lcom/google/android/material/navigation/NavigationBarMenuView;->getLabelVisibilityMode()I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_17

    const/4 v4, 0x3

    if-le v1, v4, :cond_56

    goto :goto_19

    :cond_17
    if-nez v4, :cond_56

    :goto_19
    invoke-virtual {p0}, Lcom/google/android/material/navigation/NavigationBarMenuView;->getSelectedItemPosition()I

    move-result v4

    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_4f

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v3

    div-int v3, v0, v3

    iget v6, p0, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->H:I

    if-eq v6, v5, :cond_2e

    goto :goto_32

    :cond_2e
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v6

    :goto_32
    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v3, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    invoke-virtual {v4, p1, v3}, Landroid/view/View;->measure(II)V

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/16 v5, 0x8

    if-eq v3, v5, :cond_4a

    invoke-virtual {v4}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    goto :goto_4b

    :cond_4a
    const/4 v3, 0x0

    :goto_4b
    sub-int/2addr v0, v3

    add-int/lit8 v1, v1, -0x1

    goto :goto_50

    :cond_4f
    const/4 v3, 0x0

    :goto_50
    invoke-virtual {p0, v4, p1, v0, v1}, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->c(Landroid/view/View;III)I

    move-result v0

    add-int/2addr v0, v3

    goto :goto_5b

    :cond_56
    const/4 v3, 0x0

    invoke-virtual {p0, v3, p1, v0, v1}, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->c(Landroid/view/View;III)I

    move-result v0

    :goto_5b
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-static {v0, p2, v2}, Landroid/view/View;->resolveSizeAndState(III)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public setItemMinimumHeight(I)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->H:I

    if-eq v0, p1, :cond_9

    iput p1, p0, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->H:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_9
    return-void
.end method

.method public setItemSpacing(I)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->I:I

    if-eq v0, p1, :cond_9

    iput p1, p0, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->I:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_9
    return-void
.end method

.method public setMenuGravity(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method
