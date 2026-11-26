###### Class androidx.viewpager.widget.PagerTabStrip (androidx.viewpager.widget.PagerTabStrip)
.class public Landroidx/viewpager/widget/PagerTabStrip;
.super Landroidx/viewpager/widget/PagerTitleStrip;


# instance fields
.field public d:I

.field public e:Z

.field public f:Z

.field public g:F

.field public h:F


# virtual methods
.method public final a(F)V
    .registers 2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    const/4 p1, 0x0

    throw p1
.end method

.method public getDrawFullUnderline()Z
    .registers 2

    iget-boolean v0, p0, Landroidx/viewpager/widget/PagerTabStrip;->e:Z

    return v0
.end method

.method public getMinHeight()I
    .registers 3

    invoke-super {p0}, Landroidx/viewpager/widget/PagerTitleStrip;->getMinHeight()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public getTabIndicatorColor()I
    .registers 2

    iget v0, p0, Landroidx/viewpager/widget/PagerTabStrip;->d:I

    return v0
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 2

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    const/4 p1, 0x0

    throw p1
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    iget-boolean v2, p0, Landroidx/viewpager/widget/PagerTabStrip;->f:Z

    if-eqz v2, :cond_c

    return v1

    :cond_c
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v3, 0x1

    if-eqz v0, :cond_3b

    if-eq v0, v3, :cond_39

    const/4 v4, 0x2

    if-eq v0, v4, :cond_1d

    goto :goto_35

    :cond_1d
    iget v0, p0, Landroidx/viewpager/widget/PagerTabStrip;->g:F

    sub-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_36

    iget v0, p0, Landroidx/viewpager/widget/PagerTabStrip;->h:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v1

    if-lez p1, :cond_35

    goto :goto_36

    :cond_35
    :goto_35
    return v3

    :cond_36
    :goto_36
    iput-boolean v3, p0, Landroidx/viewpager/widget/PagerTabStrip;->f:Z

    return v3

    :cond_39
    const/4 p1, 0x0

    throw p1

    :cond_3b
    iput v2, p0, Landroidx/viewpager/widget/PagerTabStrip;->g:F

    iput p1, p0, Landroidx/viewpager/widget/PagerTabStrip;->h:F

    iput-boolean v1, p0, Landroidx/viewpager/widget/PagerTabStrip;->f:Z

    return v3
.end method

.method public setBackgroundColor(I)V
    .registers 2

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->setBackgroundColor(I)V

    return-void
.end method

.method public setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setBackgroundResource(I)V
    .registers 2

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->setBackgroundResource(I)V

    return-void
.end method

.method public setDrawFullUnderline(Z)V
    .registers 2

    iput-boolean p1, p0, Landroidx/viewpager/widget/PagerTabStrip;->e:Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setPadding(IIII)V
    .registers 5

    if-gez p4, :cond_3

    const/4 p4, 0x0

    :cond_3
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/ViewGroup;->setPadding(IIII)V

    return-void
.end method

.method public setTabIndicatorColor(I)V
    .registers 2

    iput p1, p0, Landroidx/viewpager/widget/PagerTabStrip;->d:I

    const/4 p1, 0x0

    throw p1
.end method

.method public setTabIndicatorColorResource(I)V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lj0/a;->b(ILandroid/content/Context;)I

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/viewpager/widget/PagerTabStrip;->setTabIndicatorColor(I)V

    return-void
.end method

.method public setTextSpacing(I)V
    .registers 2

    if-gez p1, :cond_3

    const/4 p1, 0x0

    :cond_3
    invoke-super {p0, p1}, Landroidx/viewpager/widget/PagerTitleStrip;->setTextSpacing(I)V

    return-void
.end method
