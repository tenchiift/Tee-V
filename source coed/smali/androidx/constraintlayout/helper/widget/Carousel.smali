###### Class androidx.constraintlayout.helper.widget.Carousel (androidx.constraintlayout.helper.widget.Carousel)
.class public Landroidx/constraintlayout/helper/widget/Carousel;
.super Landroidx/constraintlayout/motion/widget/MotionHelper;


# virtual methods
.method public getCount()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getCurrentIndex()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final onAttachedToWindow()V
    .registers 2

    invoke-super {p0}, Landroidx/constraintlayout/widget/ConstraintHelper;->onAttachedToWindow()V

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroidx/constraintlayout/motion/widget/MotionLayout;

    if-nez v0, :cond_c

    return-void

    :cond_c
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/motion/widget/MotionLayout;

    const/4 v0, 0x0

    throw v0
.end method

.method public final onDetachedFromWindow()V
    .registers 2

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    const/4 v0, 0x0

    throw v0
.end method

.method public setAdapter(Landroidx/constraintlayout/helper/widget/Carousel$a;)V
    .registers 2

    return-void
.end method

.method public setInfinite(Z)V
    .registers 2

    return-void
.end method

###### Class androidx.constraintlayout.helper.widget.Carousel.a (androidx.constraintlayout.helper.widget.Carousel$a)
.class public interface abstract Landroidx/constraintlayout/helper/widget/Carousel$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation
