###### Class com.rubensousa.dpadrecyclerview.DpadScrollableLayout (com.rubensousa.dpadrecyclerview.DpadScrollableLayout)
.class public final Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout;
.super Landroid/widget/LinearLayout;


# instance fields
.field public a:I

.field public b:I

.field public c:Z


# virtual methods
.method public final generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 4

    new-instance v0, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout$a;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method public final generateDefaultLayoutParams()Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    new-instance v0, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout$a;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method public final generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 5

    new-instance v0, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout$a;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    sget-object v2, Lza/q;->b:[I

    invoke-virtual {v1, p1, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, v0, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout$a;->a:Z

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-object v0
.end method

.method public final generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/LinearLayout$LayoutParams;
    .registers 5

    new-instance v0, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout$a;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    sget-object v2, Lza/q;->b:[I

    invoke-virtual {v1, p1, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, v0, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout$a;->a:Z

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-object v0
.end method

.method public final getHeaderHeight()I
    .registers 2

    iget v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout;->a:I

    return v0
.end method

.method public final measureChildWithMargins(Landroid/view/View;IIII)V
    .registers 9

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout$a;

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    add-int/2addr v2, v1

    iget v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    add-int/2addr v2, v1

    iget v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    add-int/2addr v2, v1

    add-int/2addr v2, p3

    iget p3, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    invoke-static {p2, v2, p3}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result p3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    add-int/2addr v1, p3

    iget p3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    add-int/2addr v1, p3

    iget p3, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    add-int/2addr v1, p3

    add-int/2addr v1, p5

    iget-boolean p3, v0, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout$a;->a:Z

    if-eqz p3, :cond_3b

    const/high16 p3, 0x40000000    # 2.0f

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p4

    invoke-static {p3, v1, p4}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result p3

    goto :goto_41

    :cond_3b
    iget p3, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    invoke-static {p4, v1, p3}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result p3

    :goto_41
    invoke-virtual {p1, p2, p3}, Landroid/view/View;->measure(II)V

    return-void
.end method

.method public final onLayout(ZIIII)V
    .registers 11

    iget-boolean p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout;->c:Z

    if-eqz p1, :cond_8

    iget p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout;->a:I

    neg-int p1, p1

    goto :goto_a

    :cond_8
    iget p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout;->b:I

    :goto_a
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p2

    iput p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout;->b:I

    const/4 p3, 0x0

    iput-boolean p3, p0, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout;->c:Z

    :goto_13
    if-ge p3, p2, :cond_4b

    invoke-virtual {p0, p3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p4

    if-nez p4, :cond_1c

    goto :goto_48

    :cond_1c
    invoke-virtual {p4}, Landroid/view/View;->getVisibility()I

    move-result p5

    const/16 v0, 0x8

    if-ne p5, v0, :cond_25

    goto :goto_48

    :cond_25
    invoke-virtual {p4}, Landroid/view/View;->getMeasuredWidth()I

    move-result p5

    invoke-virtual {p4}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    invoke-virtual {p4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout$a;

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    iget v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    add-int/2addr v2, v3

    iget v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    add-int/2addr v3, p1

    add-int/2addr p5, v2

    add-int v4, v3, v0

    invoke-virtual {p4, v2, v3, p5, v4}, Landroid/view/View;->layout(IIII)V

    iget p4, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    add-int/2addr v0, p4

    add-int/2addr v0, p1

    move p1, v0

    :goto_48
    add-int/lit8 p3, p3, 0x1

    goto :goto_13

    :cond_4b
    return-void
.end method

.method public final onMeasure(II)V
    .registers 9

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    invoke-super {p0, p1, v0}, Landroid/widget/LinearLayout;->onMeasure(II)V

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    const/4 v1, 0x0

    invoke-static {p2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    const/4 p2, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_24
    if-ge p2, p1, :cond_45

    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_42

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout$a;

    iget-boolean v5, v5, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout$a;->a:Z

    if-eqz v5, :cond_38

    add-int/2addr v2, v0

    goto :goto_42

    :cond_38
    invoke-virtual {v4}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    add-int/2addr v3, v5

    invoke-virtual {v4}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    add-int/2addr v2, v4

    :cond_42
    :goto_42
    add-int/lit8 p2, p2, 0x1

    goto :goto_24

    :cond_45
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {p0, p1, v2}, Landroid/view/View;->setMeasuredDimension(II)V

    iget p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout;->a:I

    if-eq v3, p1, :cond_51

    const/4 v1, 0x1

    :cond_51
    iput-boolean v1, p0, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout;->c:Z

    iput v3, p0, Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout;->a:I

    return-void
.end method

.method public final setScrollDurationConfig(Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout$b;)V
    .registers 2

    return-void
.end method

.method public final setScrollInterpolator(Landroid/view/animation/Interpolator;)V
    .registers 2

    return-void
.end method

###### Class com.rubensousa.dpadrecyclerview.DpadScrollableLayout.a (com.rubensousa.dpadrecyclerview.DpadScrollableLayout$a)
.class public final Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout$a;
.super Landroid/widget/LinearLayout$LayoutParams;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Z

###### Class com.rubensousa.dpadrecyclerview.DpadScrollableLayout.b (com.rubensousa.dpadrecyclerview.DpadScrollableLayout$b)
.class public interface abstract Lcom/rubensousa/dpadrecyclerview/DpadScrollableLayout$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation
