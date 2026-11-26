###### Class androidx.constraintlayout.helper.widget.Flow (androidx.constraintlayout.helper.widget.Flow)
.class public Landroidx/constraintlayout/helper/widget/Flow;
.super Landroidx/constraintlayout/widget/VirtualLayout;


# instance fields
.field public l:La0/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroidx/constraintlayout/widget/VirtualLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public final i(Landroid/util/AttributeSet;)V
    .registers 9

    invoke-super {p0, p1}, Landroidx/constraintlayout/widget/VirtualLayout;->i(Landroid/util/AttributeSet;)V

    new-instance v0, La0/j;

    invoke-direct {v0}, La0/j;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    if-eqz p1, :cond_192

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Ld0/d;->b:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_1c
    if-ge v2, v0, :cond_18f

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v3

    if-nez v3, :cond_2e

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    iput v3, v4, La0/j;->W0:I

    goto/16 :goto_18b

    :cond_2e
    const/4 v4, 0x1

    if-ne v3, v4, :cond_41

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    iput v3, v4, La0/o;->t0:I

    iput v3, v4, La0/o;->u0:I

    iput v3, v4, La0/o;->v0:I

    iput v3, v4, La0/o;->w0:I

    goto/16 :goto_18b

    :cond_41
    const/16 v4, 0x12

    if-ne v3, v4, :cond_53

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    iput v3, v4, La0/o;->v0:I

    iput v3, v4, La0/o;->x0:I

    iput v3, v4, La0/o;->y0:I

    goto/16 :goto_18b

    :cond_53
    const/16 v4, 0x13

    if-ne v3, v4, :cond_61

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    iput v3, v4, La0/o;->w0:I

    goto/16 :goto_18b

    :cond_61
    const/4 v4, 0x2

    if-ne v3, v4, :cond_6e

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    iput v3, v4, La0/o;->x0:I

    goto/16 :goto_18b

    :cond_6e
    const/4 v5, 0x3

    if-ne v3, v5, :cond_7b

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    iput v3, v4, La0/o;->t0:I

    goto/16 :goto_18b

    :cond_7b
    const/4 v5, 0x4

    if-ne v3, v5, :cond_88

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    iput v3, v4, La0/o;->y0:I

    goto/16 :goto_18b

    :cond_88
    const/4 v5, 0x5

    if-ne v3, v5, :cond_95

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    iput v3, v4, La0/o;->u0:I

    goto/16 :goto_18b

    :cond_95
    const/16 v5, 0x36

    if-ne v3, v5, :cond_a3

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    iput v3, v4, La0/j;->U0:I

    goto/16 :goto_18b

    :cond_a3
    const/16 v5, 0x2c

    if-ne v3, v5, :cond_b1

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    iput v3, v4, La0/j;->E0:I

    goto/16 :goto_18b

    :cond_b1
    const/16 v5, 0x35

    if-ne v3, v5, :cond_bf

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    iput v3, v4, La0/j;->F0:I

    goto/16 :goto_18b

    :cond_bf
    const/16 v5, 0x26

    if-ne v3, v5, :cond_cd

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    iput v3, v4, La0/j;->G0:I

    goto/16 :goto_18b

    :cond_cd
    const/16 v5, 0x2e

    if-ne v3, v5, :cond_db

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    iput v3, v4, La0/j;->I0:I

    goto/16 :goto_18b

    :cond_db
    const/16 v5, 0x28

    if-ne v3, v5, :cond_e9

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    iput v3, v4, La0/j;->H0:I

    goto/16 :goto_18b

    :cond_e9
    const/16 v5, 0x30

    if-ne v3, v5, :cond_f7

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    iput v3, v4, La0/j;->J0:I

    goto/16 :goto_18b

    :cond_f7
    const/16 v5, 0x2a

    const/high16 v6, 0x3f000000    # 0.5f

    if-ne v3, v5, :cond_107

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v3

    iput v3, v4, La0/j;->K0:F

    goto/16 :goto_18b

    :cond_107
    const/16 v5, 0x25

    if-ne v3, v5, :cond_115

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v3

    iput v3, v4, La0/j;->M0:F

    goto/16 :goto_18b

    :cond_115
    const/16 v5, 0x2d

    if-ne v3, v5, :cond_123

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v3

    iput v3, v4, La0/j;->O0:F

    goto/16 :goto_18b

    :cond_123
    const/16 v5, 0x27

    if-ne v3, v5, :cond_130

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v3

    iput v3, v4, La0/j;->N0:F

    goto :goto_18b

    :cond_130
    const/16 v5, 0x2f

    if-ne v3, v5, :cond_13d

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v3

    iput v3, v4, La0/j;->P0:F

    goto :goto_18b

    :cond_13d
    const/16 v5, 0x33

    if-ne v3, v5, :cond_14a

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v3

    iput v3, v4, La0/j;->L0:F

    goto :goto_18b

    :cond_14a
    const/16 v5, 0x29

    if-ne v3, v5, :cond_157

    iget-object v5, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    iput v3, v5, La0/j;->S0:I

    goto :goto_18b

    :cond_157
    const/16 v5, 0x32

    if-ne v3, v5, :cond_164

    iget-object v5, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    iput v3, v5, La0/j;->T0:I

    goto :goto_18b

    :cond_164
    const/16 v4, 0x2b

    if-ne v3, v4, :cond_171

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    iput v3, v4, La0/j;->Q0:I

    goto :goto_18b

    :cond_171
    const/16 v4, 0x34

    if-ne v3, v4, :cond_17e

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    iput v3, v4, La0/j;->R0:I

    goto :goto_18b

    :cond_17e
    const/16 v4, 0x31

    if-ne v3, v4, :cond_18b

    iget-object v4, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    const/4 v5, -0x1

    invoke-virtual {p1, v3, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    iput v3, v4, La0/j;->V0:I

    :cond_18b
    :goto_18b
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1c

    :cond_18f
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    :cond_192
    iget-object p1, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintHelper;->d:La0/l;

    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintHelper;->m()V

    return-void
.end method

.method public final j(La0/h;Z)V
    .registers 5

    iget-object p1, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iget v0, p1, La0/o;->v0:I

    if-gtz v0, :cond_c

    iget v1, p1, La0/o;->w0:I

    if-lez v1, :cond_b

    goto :goto_c

    :cond_b
    return-void

    :cond_c
    :goto_c
    if-eqz p2, :cond_15

    iget p2, p1, La0/o;->w0:I

    iput p2, p1, La0/o;->x0:I

    iput v0, p1, La0/o;->y0:I

    return-void

    :cond_15
    iput v0, p1, La0/o;->x0:I

    iget p2, p1, La0/o;->w0:I

    iput p2, p1, La0/o;->y0:I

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

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    invoke-virtual {p0, v0, p1, p2}, Landroidx/constraintlayout/helper/widget/Flow;->n(La0/o;II)V

    return-void
.end method

.method public setFirstHorizontalBias(F)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/j;->M0:F

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setFirstHorizontalStyle(I)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/j;->G0:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setFirstVerticalBias(F)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/j;->N0:F

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setFirstVerticalStyle(I)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/j;->H0:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setHorizontalAlign(I)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/j;->S0:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setHorizontalBias(F)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/j;->K0:F

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setHorizontalGap(I)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/j;->Q0:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setHorizontalStyle(I)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/j;->E0:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setLastHorizontalBias(F)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/j;->O0:F

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setLastHorizontalStyle(I)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/j;->I0:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setLastVerticalBias(F)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/j;->P0:F

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setLastVerticalStyle(I)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/j;->J0:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setMaxElementsWrap(I)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/j;->V0:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setOrientation(I)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/j;->W0:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setPadding(I)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/o;->t0:I

    iput p1, v0, La0/o;->u0:I

    iput p1, v0, La0/o;->v0:I

    iput p1, v0, La0/o;->w0:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setPaddingBottom(I)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/o;->u0:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setPaddingLeft(I)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/o;->x0:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setPaddingRight(I)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/o;->y0:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setPaddingTop(I)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/o;->t0:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setVerticalAlign(I)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/j;->T0:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setVerticalBias(F)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/j;->L0:F

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setVerticalGap(I)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/j;->R0:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setVerticalStyle(I)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/j;->F0:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setWrapMode(I)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/helper/widget/Flow;->l:La0/j;

    iput p1, v0, La0/j;->U0:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method
