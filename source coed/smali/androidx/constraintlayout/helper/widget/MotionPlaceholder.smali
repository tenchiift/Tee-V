###### Class androidx.constraintlayout.helper.widget.MotionPlaceholder (androidx.constraintlayout.helper.widget.MotionPlaceholder)
.class public Landroidx/constraintlayout/helper/widget/MotionPlaceholder;
.super Landroidx/constraintlayout/widget/VirtualLayout;


# virtual methods
.method public final i(Landroid/util/AttributeSet;)V
    .registers 2

    invoke-super {p0, p1}, Landroidx/constraintlayout/widget/VirtualLayout;->i(Landroid/util/AttributeSet;)V

    new-instance p1, La0/n;

    invoke-direct {p1}, La0/o;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintHelper;->d:La0/l;

    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintHelper;->m()V

    return-void
.end method

.method public final n(La0/o;II)V
    .registers 6

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-static {p3}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    invoke-static {p3}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p3

    if-eqz p1, :cond_1d

    invoke-virtual {p1, v0, p2, v1, p3}, La0/o;->T(IIII)V

    iget p2, p1, La0/o;->A0:I

    iget p1, p1, La0/o;->B0:I

    invoke-virtual {p0, p2, p1}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void

    :cond_1d
    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public final onMeasure(II)V
    .registers 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongCall"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2}, Landroidx/constraintlayout/helper/widget/MotionPlaceholder;->n(La0/o;II)V

    return-void
.end method
