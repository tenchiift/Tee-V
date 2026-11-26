###### Class androidx.constraintlayout.widget.Constraints (androidx.constraintlayout.widget.Constraints)
.class public Landroidx/constraintlayout/widget/Constraints;
.super Landroid/view/ViewGroup;


# virtual methods
.method public final generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 4

    new-instance v0, Landroidx/constraintlayout/widget/Constraints$a;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroidx/constraintlayout/widget/ConstraintLayout$a;-><init>(II)V

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Landroidx/constraintlayout/widget/Constraints$a;->r0:F

    const/4 v2, 0x0

    iput-boolean v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->s0:Z

    const/4 v2, 0x0

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->t0:F

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->u0:F

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->v0:F

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->w0:F

    iput v1, v0, Landroidx/constraintlayout/widget/Constraints$a;->x0:F

    iput v1, v0, Landroidx/constraintlayout/widget/Constraints$a;->y0:F

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->z0:F

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->A0:F

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->B0:F

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->C0:F

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->D0:F

    return-object v0
.end method

.method public final generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 7

    new-instance v0, Landroidx/constraintlayout/widget/Constraints$a;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroidx/constraintlayout/widget/ConstraintLayout$a;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->r0:F

    const/4 v3, 0x0

    iput-boolean v3, v0, Landroidx/constraintlayout/widget/Constraints$a;->s0:Z

    const/4 v4, 0x0

    iput v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->t0:F

    iput v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->u0:F

    iput v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->v0:F

    iput v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->w0:F

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->x0:F

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->y0:F

    iput v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->z0:F

    iput v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->A0:F

    iput v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->B0:F

    iput v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->C0:F

    iput v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->D0:F

    sget-object v2, Ld0/d;->d:[I

    invoke-virtual {v1, p1, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result v1

    :goto_31
    if-ge v3, v1, :cond_dd

    invoke-virtual {p1, v3}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v2

    const/16 v4, 0xf

    if-ne v2, v4, :cond_45

    iget v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->r0:F

    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->r0:F

    goto/16 :goto_d9

    :cond_45
    const/16 v4, 0x1c

    if-ne v2, v4, :cond_56

    iget v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->t0:F

    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->t0:F

    const/4 v2, 0x1

    iput-boolean v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->s0:Z

    goto/16 :goto_d9

    :cond_56
    const/16 v4, 0x17

    if-ne v2, v4, :cond_64

    iget v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->v0:F

    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->v0:F

    goto/16 :goto_d9

    :cond_64
    const/16 v4, 0x18

    if-ne v2, v4, :cond_72

    iget v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->w0:F

    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->w0:F

    goto/16 :goto_d9

    :cond_72
    const/16 v4, 0x16

    if-ne v2, v4, :cond_7f

    iget v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->u0:F

    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->u0:F

    goto :goto_d9

    :cond_7f
    const/16 v4, 0x14

    if-ne v2, v4, :cond_8c

    iget v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->x0:F

    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->x0:F

    goto :goto_d9

    :cond_8c
    const/16 v4, 0x15

    if-ne v2, v4, :cond_99

    iget v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->y0:F

    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->y0:F

    goto :goto_d9

    :cond_99
    const/16 v4, 0x10

    if-ne v2, v4, :cond_a6

    iget v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->z0:F

    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->z0:F

    goto :goto_d9

    :cond_a6
    const/16 v4, 0x11

    if-ne v2, v4, :cond_b3

    iget v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->A0:F

    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->A0:F

    goto :goto_d9

    :cond_b3
    const/16 v4, 0x12

    if-ne v2, v4, :cond_c0

    iget v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->B0:F

    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->B0:F

    goto :goto_d9

    :cond_c0
    const/16 v4, 0x13

    if-ne v2, v4, :cond_cd

    iget v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->C0:F

    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->C0:F

    goto :goto_d9

    :cond_cd
    const/16 v4, 0x1b

    if-ne v2, v4, :cond_d9

    iget v4, v0, Landroidx/constraintlayout/widget/Constraints$a;->D0:F

    invoke-virtual {p1, v2, v4}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    iput v2, v0, Landroidx/constraintlayout/widget/Constraints$a;->D0:F

    :cond_d9
    :goto_d9
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_31

    :cond_dd
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-object v0
.end method

.method public final generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .registers 3

    new-instance v0, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    invoke-direct {v0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout$a;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public getConstraintSet()Landroidx/constraintlayout/widget/b;
    .registers 2

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    const/4 v0, 0x0

    throw v0
.end method

.method public final onLayout(ZIIII)V
    .registers 6

    return-void
.end method

###### Class androidx.constraintlayout.widget.Constraints.a (androidx.constraintlayout.widget.Constraints$a)
.class public final Landroidx/constraintlayout/widget/Constraints$a;
.super Landroidx/constraintlayout/widget/ConstraintLayout$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public A0:F

.field public B0:F

.field public C0:F

.field public D0:F

.field public r0:F

.field public s0:Z

.field public t0:F

.field public u0:F

.field public v0:F

.field public w0:F

.field public x0:F

.field public y0:F

.field public z0:F
