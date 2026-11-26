###### Class androidx.constraintlayout.widget.Barrier (androidx.constraintlayout.widget.Barrier)
.class public Landroidx/constraintlayout/widget/Barrier;
.super Landroidx/constraintlayout/widget/ConstraintHelper;


# instance fields
.field public j:I

.field public k:I

.field public l:La0/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x20

    new-array v0, v0, [I

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintHelper;->a:[I

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintHelper;->e:Z

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintHelper;->h:[Landroid/view/View;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Landroidx/constraintlayout/widget/ConstraintHelper;->i:Ljava/util/HashMap;

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintHelper;->c:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroidx/constraintlayout/widget/Barrier;->i(Landroid/util/AttributeSet;)V

    const/16 p1, 0x8

    invoke-super {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public getAllowsGoneWidget()Z
    .registers 2

    iget-object v0, p0, Landroidx/constraintlayout/widget/Barrier;->l:La0/b;

    iget-boolean v0, v0, La0/b;->u0:Z

    return v0
.end method

.method public getMargin()I
    .registers 2

    iget-object v0, p0, Landroidx/constraintlayout/widget/Barrier;->l:La0/b;

    iget v0, v0, La0/b;->v0:I

    return v0
.end method

.method public getType()I
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/widget/Barrier;->j:I

    return v0
.end method

.method public final i(Landroid/util/AttributeSet;)V
    .registers 8

    invoke-super {p0, p1}, Landroidx/constraintlayout/widget/ConstraintHelper;->i(Landroid/util/AttributeSet;)V

    new-instance v0, La0/b;

    invoke-direct {v0}, La0/b;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/widget/Barrier;->l:La0/b;

    if-eqz p1, :cond_4e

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
    if-ge v2, v0, :cond_4b

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v3

    const/16 v4, 0x1a

    if-ne v3, v4, :cond_2e

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    invoke-virtual {p0, v3}, Landroidx/constraintlayout/widget/Barrier;->setType(I)V

    goto :goto_48

    :cond_2e
    const/16 v4, 0x19

    if-ne v3, v4, :cond_3c

    iget-object v4, p0, Landroidx/constraintlayout/widget/Barrier;->l:La0/b;

    const/4 v5, 0x1

    invoke-virtual {p1, v3, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    iput-boolean v3, v4, La0/b;->u0:Z

    goto :goto_48

    :cond_3c
    const/16 v4, 0x1b

    if-ne v3, v4, :cond_48

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    iget-object v4, p0, Landroidx/constraintlayout/widget/Barrier;->l:La0/b;

    iput v3, v4, La0/b;->v0:I

    :cond_48
    :goto_48
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    :cond_4b
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    :cond_4e
    iget-object p1, p0, Landroidx/constraintlayout/widget/Barrier;->l:La0/b;

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintHelper;->d:La0/l;

    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintHelper;->m()V

    return-void
.end method

.method public final j(La0/h;Z)V
    .registers 8

    iget v0, p0, Landroidx/constraintlayout/widget/Barrier;->j:I

    iput v0, p0, Landroidx/constraintlayout/widget/Barrier;->k:I

    const/4 v1, 0x0

    const/4 v2, 0x6

    const/4 v3, 0x1

    const/4 v4, 0x5

    if-eqz p2, :cond_14

    if-ne v0, v4, :cond_f

    iput v3, p0, Landroidx/constraintlayout/widget/Barrier;->k:I

    goto :goto_1d

    :cond_f
    if-ne v0, v2, :cond_1d

    iput v1, p0, Landroidx/constraintlayout/widget/Barrier;->k:I

    goto :goto_1d

    :cond_14
    if-ne v0, v4, :cond_19

    iput v1, p0, Landroidx/constraintlayout/widget/Barrier;->k:I

    goto :goto_1d

    :cond_19
    if-ne v0, v2, :cond_1d

    iput v3, p0, Landroidx/constraintlayout/widget/Barrier;->k:I

    :cond_1d
    :goto_1d
    instance-of p2, p1, La0/b;

    if-eqz p2, :cond_27

    check-cast p1, La0/b;

    iget p2, p0, Landroidx/constraintlayout/widget/Barrier;->k:I

    iput p2, p1, La0/b;->t0:I

    :cond_27
    return-void
.end method

.method public setAllowsGoneWidget(Z)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/widget/Barrier;->l:La0/b;

    iput-boolean p1, v0, La0/b;->u0:Z

    return-void
.end method

.method public setDpMargin(I)V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float p1, p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    iget-object v0, p0, Landroidx/constraintlayout/widget/Barrier;->l:La0/b;

    iput p1, v0, La0/b;->v0:I

    return-void
.end method

.method public setMargin(I)V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/widget/Barrier;->l:La0/b;

    iput p1, v0, La0/b;->v0:I

    return-void
.end method

.method public setType(I)V
    .registers 2

    iput p1, p0, Landroidx/constraintlayout/widget/Barrier;->j:I

    return-void
.end method
