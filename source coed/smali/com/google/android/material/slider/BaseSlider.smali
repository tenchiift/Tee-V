###### Class com.google.android.material.slider.BaseSlider (com.google.android.material.slider.BaseSlider)
.class abstract Lcom/google/android/material/slider/BaseSlider;
.super Landroid/view/View;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<S:",
        "Lcom/google/android/material/slider/BaseSlider<",
        "TS;T",
        "L;",
        "TT;>;",
        "L:Ljava/lang/Object;",
        "T:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/view/View;"
    }
.end annotation


# instance fields
.field public A:F

.field public B:F

.field public C:Landroid/view/MotionEvent;

.field public D:Z

.field public E:F

.field public F:F

.field public G:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public H:I

.field public I:I

.field public J:F

.field public K:[F

.field public L:I

.field public M:I

.field public N:I

.field public O:I

.field public P:Z

.field public Q:Z

.field public R:Landroid/content/res/ColorStateList;

.field public S:Landroid/content/res/ColorStateList;

.field public T:Landroid/content/res/ColorStateList;

.field public U:Landroid/content/res/ColorStateList;

.field public V:Landroid/content/res/ColorStateList;

.field public W:Landroid/graphics/drawable/Drawable;

.field public a:I

.field public a0:Ljava/util/ArrayList;

.field public b:I

.field public b0:F

.field public c:I

.field public c0:I

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:I

.field public i:I

.field public j:I

.field public k:I

.field public l:I

.field public m:I

.field public n:I

.field public o:Z

.field public p:Landroid/graphics/drawable/Drawable;

.field public q:Z

.field public r:Landroid/graphics/drawable/Drawable;

.field public s:Z

.field public t:Landroid/content/res/ColorStateList;

.field public u:Landroid/graphics/drawable/Drawable;

.field public v:Z

.field public w:Landroid/graphics/drawable/Drawable;

.field public x:Z

.field public y:Landroid/content/res/ColorStateList;

.field public z:I


# direct methods
.method private getActiveRange()[F
    .registers 7

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iget-object v2, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    const/4 v3, 0x1

    invoke-static {v3, v2}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    iget-object v4, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ne v4, v3, :cond_24

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    :cond_24
    invoke-virtual {p0, v0}, Lcom/google/android/material/slider/BaseSlider;->k(F)F

    move-result v0

    invoke-virtual {p0, v2}, Lcom/google/android/material/slider/BaseSlider;->k(F)F

    move-result v2

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->c()Z

    move-result v4

    if-eqz v4, :cond_3d

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    move v0, v4

    :cond_3d
    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->c()Z

    move-result v4

    const/4 v5, 0x2

    if-nez v4, :cond_57

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->g()Z

    move-result v4

    if-nez v4, :cond_50

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v4

    if-eqz v4, :cond_57

    :cond_50
    new-array v4, v5, [F

    aput v2, v4, v1

    aput v0, v4, v3

    return-object v4

    :cond_57
    new-array v4, v5, [F

    aput v0, v4, v1

    aput v2, v4, v3

    return-object v4
.end method

.method private getContentViewOverlay()Landroid/view/ViewOverlay;
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v1, :cond_11

    goto :goto_1c

    :cond_11
    if-eq v0, p0, :cond_1b

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1b

    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    goto :goto_1c

    :cond_1b
    move-object v1, v2

    :goto_1c
    if-nez v1, :cond_1f

    return-object v2

    :cond_1f
    invoke-virtual {v1}, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;

    move-result-object v0

    return-object v0
.end method

.method private getDesiredTickCount()I
    .registers 3

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->J:F

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method private getMaxTickCount()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->O:I

    div-int/lit8 v0, v0, 0x0

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private getValueOfTouchPosition()F
    .registers 7

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->b0:F

    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->J:F

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-lez v2, :cond_1b

    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    sub-float/2addr v2, v3

    div-float/2addr v2, v1

    float-to-int v1, v2

    int-to-float v2, v1

    mul-float v0, v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-double v2, v0

    int-to-double v0, v1

    div-double/2addr v2, v0

    goto :goto_1c

    :cond_1b
    float-to-double v2, v0

    :goto_1c
    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->g()Z

    move-result v0

    if-nez v0, :cond_28

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v0

    if-eqz v0, :cond_2c

    :cond_28
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    sub-double v2, v0, v2

    :cond_2c
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    sub-float/2addr v0, v1

    float-to-double v4, v0

    mul-double v2, v2, v4

    float-to-double v0, v1

    add-double/2addr v2, v0

    double-to-float v0, v2

    return v0
.end method

.method private getValueOfTouchPositionAbsolute()F
    .registers 4

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->b0:F

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->g()Z

    move-result v1

    if-nez v1, :cond_e

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v1

    if-eqz v1, :cond_12

    :cond_e
    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v0, v1, v0

    :cond_12
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    invoke-static {v1, v2, v0, v2}, Landroidx/appcompat/view/menu/r;->d(FFFF)F

    move-result v0

    return v0
.end method

.method private setValuesInternal(Ljava/util/ArrayList;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2b

    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v0, v1, :cond_1e

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    return-void

    :cond_1e
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->Q:Z

    const/4 p1, 0x0

    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->I:I

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->n()V

    const/4 p1, 0x0

    throw p1

    :cond_2b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "At least one value must be set"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a()I
    .registers 4

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->b:I

    div-int/lit8 v0, v0, 0x2

    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->c:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_d

    const/4 v2, 0x3

    if-eq v1, v2, :cond_d

    return v0

    :cond_d
    const/4 v0, 0x0

    throw v0
.end method

.method public final b(Landroid/content/res/ColorStateList;)V
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    return-void
.end method

.method public c()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->o:Z

    return v0
.end method

.method public final d(D)Z
    .registers 6

    new-instance v0, Ljava/math/BigDecimal;

    invoke-static {p1, p2}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    new-instance p1, Ljava/math/BigDecimal;

    iget p2, p0, Lcom/google/android/material/slider/BaseSlider;->J:F

    invoke-static {p2}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    sget-object p2, Ljava/math/MathContext;->DECIMAL64:Ljava/math/MathContext;

    invoke-virtual {v0, p1, p2}, Ljava/math/BigDecimal;->divide(Ljava/math/BigDecimal;Ljava/math/MathContext;)Ljava/math/BigDecimal;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-double v0, v0

    sub-double/2addr v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide p1

    const-wide v0, 0x3f1a36e2eb1c432dL    # 1.0E-4

    cmpg-double v2, p1, v0

    if-gez v2, :cond_33

    const/4 p1, 0x1

    return p1

    :cond_33
    const/4 p1, 0x0

    return p1
.end method

.method public dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public final drawableStateChanged()V
    .registers 2

    invoke-super {p0}, Landroid/view/View;->drawableStateChanged()V

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->V:Landroid/content/res/ColorStateList;

    invoke-virtual {p0, v0}, Lcom/google/android/material/slider/BaseSlider;->b(Landroid/content/res/ColorStateList;)V

    const/4 v0, 0x0

    throw v0
.end method

.method public final e(Landroid/view/MotionEvent;)Z
    .registers 6

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result p1

    const/4 v1, 0x3

    if-ne p1, v1, :cond_9

    goto :goto_2e

    :cond_9
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    :goto_d
    instance-of v1, p1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_2e

    move-object v1, p1

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/View;->canScrollHorizontally(I)Z

    move-result v3

    if-nez v3, :cond_22

    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/view/View;->canScrollHorizontally(I)Z

    move-result v3

    if-eqz v3, :cond_29

    :cond_22
    invoke-virtual {v1}, Landroid/view/ViewGroup;->shouldDelayChildPressedState()Z

    move-result v1

    if-eqz v1, :cond_29

    return v2

    :cond_29
    invoke-interface {p1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    goto :goto_d

    :cond_2e
    :goto_2e
    return v0
.end method

.method public final f(Landroid/view/MotionEvent;)Z
    .registers 6

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result p1

    const/4 v1, 0x3

    if-ne p1, v1, :cond_9

    goto :goto_2e

    :cond_9
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    :goto_d
    instance-of v1, p1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_2e

    move-object v1, p1

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/View;->canScrollVertically(I)Z

    move-result v3

    if-nez v3, :cond_22

    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/view/View;->canScrollVertically(I)Z

    move-result v3

    if-eqz v3, :cond_29

    :cond_22
    invoke-virtual {v1}, Landroid/view/ViewGroup;->shouldDelayChildPressedState()Z

    move-result v1

    if-eqz v1, :cond_29

    return v2

    :cond_29
    invoke-interface {p1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    goto :goto_d

    :cond_2e
    :goto_2e
    return v0
.end method

.method public final g()Z
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    return v1

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .registers 2

    const-class v0, Landroid/widget/SeekBar;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getAccessibilityFocusedVirtualViewId()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getActiveThumbIndex()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->H:I

    return v0
.end method

.method public getFocusedThumbIndex()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->I:I

    return v0
.end method

.method public getHaloRadius()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->h:I

    return v0
.end method

.method public getHaloTintList()Landroid/content/res/ColorStateList;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->R:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public getLabelBehavior()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->c:I

    return v0
.end method

.method public getMinSeparation()F
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getStepSize()F
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->J:F

    return v0
.end method

.method public getThumbElevation()F
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getThumbHeight()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->g:I

    return v0
.end method

.method public getThumbRadius()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->f:I

    div-int/lit8 v0, v0, 0x2

    return v0
.end method

.method public getThumbStrokeColor()Landroid/content/res/ColorStateList;
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getThumbStrokeWidth()F
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getThumbTintList()Landroid/content/res/ColorStateList;
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getThumbTrackGapSize()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->i:I

    return v0
.end method

.method public getThumbWidth()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->f:I

    return v0
.end method

.method public getTickActiveRadius()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->M:I

    return v0
.end method

.method public getTickActiveTintList()Landroid/content/res/ColorStateList;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->S:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public getTickInactiveRadius()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->N:I

    return v0
.end method

.method public getTickInactiveTintList()Landroid/content/res/ColorStateList;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->T:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public getTickTintList()Landroid/content/res/ColorStateList;
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->T:Landroid/content/res/ColorStateList;

    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->S:Landroid/content/res/ColorStateList;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->S:Landroid/content/res/ColorStateList;

    return-object v0

    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The inactive and active ticks are different colors. Use the getTickColorInactive() and getTickColorActive() methods instead."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getTickVisibilityMode()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->L:I

    return v0
.end method

.method public getTrackActiveTintList()Landroid/content/res/ColorStateList;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->U:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public getTrackCornerSize()I
    .registers 3

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->m:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_9

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->d:I

    div-int/lit8 v0, v0, 0x2

    :cond_9
    return v0
.end method

.method public getTrackHeight()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->d:I

    return v0
.end method

.method public getTrackIconActiveColor()Landroid/content/res/ColorStateList;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->t:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public getTrackIconActiveEnd()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->r:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getTrackIconActiveStart()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->p:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getTrackIconInactiveColor()Landroid/content/res/ColorStateList;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->y:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public getTrackIconInactiveEnd()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->w:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getTrackIconInactiveStart()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->u:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getTrackIconSize()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->z:I

    return v0
.end method

.method public getTrackInactiveTintList()Landroid/content/res/ColorStateList;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->V:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public getTrackInsideCornerSize()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->n:I

    return v0
.end method

.method public getTrackSidePadding()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->e:I

    return v0
.end method

.method public getTrackStopIndicatorSize()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->l:I

    return v0
.end method

.method public getTrackTintList()Landroid/content/res/ColorStateList;
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->V:Landroid/content/res/ColorStateList;

    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->U:Landroid/content/res/ColorStateList;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->U:Landroid/content/res/ColorStateList;

    return-object v0

    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The inactive and active parts of the track are different colors. Use the getInactiveTrackColor() and getActiveTrackColor() methods instead."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getTrackWidth()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->O:I

    return v0
.end method

.method public getValueFrom()F
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    return v0
.end method

.method public getValueTo()F
    .registers 2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    return v0
.end method

.method public getValues()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public h()Z
    .registers 3

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->a:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final i(I)Z
    .registers 10

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->I:I

    int-to-long v1, v0

    int-to-long v3, p1

    add-long/2addr v1, v3

    iget-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v3, 0x1

    sub-int/2addr p1, v3

    int-to-long v4, p1

    const-wide/16 v6, 0x0

    cmp-long p1, v1, v6

    if-gez p1, :cond_16

    move-wide v1, v6

    goto :goto_1b

    :cond_16
    cmp-long p1, v1, v4

    if-lez p1, :cond_1b

    move-wide v1, v4

    :cond_1b
    :goto_1b
    long-to-int p1, v1

    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->I:I

    if-ne p1, v0, :cond_22

    const/4 p1, 0x0

    return p1

    :cond_22
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->H:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_29

    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->H:I

    :cond_29
    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->n()V

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return v3
.end method

.method public final j(I)V
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->g()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v0

    if-eqz v0, :cond_15

    :cond_c
    const/high16 v0, -0x80000000

    if-ne p1, v0, :cond_14

    const p1, 0x7fffffff

    goto :goto_15

    :cond_14
    neg-int p1, p1

    :cond_15
    :goto_15
    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->i(I)Z

    return-void
.end method

.method public final k(F)F
    .registers 4

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    sub-float/2addr p1, v0

    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    sub-float/2addr v1, v0

    div-float/2addr p1, v1

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->g()Z

    move-result v0

    if-nez v0, :cond_15

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_15

    :cond_14
    return p1

    :cond_15
    :goto_15
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p1

    return v0
.end method

.method public l()Z
    .registers 12

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->H:I

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-eq v0, v2, :cond_8

    goto/16 :goto_9c

    :cond_8
    invoke-direct {p0}, Lcom/google/android/material/slider/BaseSlider;->getValueOfTouchPositionAbsolute()F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/google/android/material/slider/BaseSlider;->y(F)F

    move-result v3

    const/4 v4, 0x0

    iput v4, p0, Lcom/google/android/material/slider/BaseSlider;->H:I

    iget-object v5, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    sub-float/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const/4 v6, 0x1

    :goto_25
    iget-object v7, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_98

    iget-object v7, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    sub-float/2addr v7, v0

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    iget-object v8, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Float;

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v8

    invoke-virtual {p0, v8}, Lcom/google/android/material/slider/BaseSlider;->y(F)F

    move-result v8

    invoke-static {v7, v5}, Ljava/lang/Float;->compare(FF)I

    move-result v9

    if-lez v9, :cond_55

    goto :goto_98

    :cond_55
    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->g()Z

    move-result v9

    const/4 v10, 0x0

    if-nez v9, :cond_6d

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v9

    if-eqz v9, :cond_63

    goto :goto_6d

    :cond_63
    sub-float v9, v8, v3

    cmpg-float v9, v9, v10

    if-gez v9, :cond_6b

    :goto_69
    const/4 v9, 0x1

    goto :goto_74

    :cond_6b
    const/4 v9, 0x0

    goto :goto_74

    :cond_6d
    :goto_6d
    sub-float v9, v8, v3

    cmpl-float v9, v9, v10

    if-lez v9, :cond_6b

    goto :goto_69

    :goto_74
    invoke-static {v7, v5}, Ljava/lang/Float;->compare(FF)I

    move-result v10

    if-gez v10, :cond_7d

    iput v6, p0, Lcom/google/android/material/slider/BaseSlider;->H:I

    goto :goto_94

    :cond_7d
    invoke-static {v7, v5}, Ljava/lang/Float;->compare(FF)I

    move-result v10

    if-nez v10, :cond_95

    sub-float/2addr v8, v3

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    int-to-float v10, v4

    cmpg-float v8, v8, v10

    if-gez v8, :cond_90

    iput v2, p0, Lcom/google/android/material/slider/BaseSlider;->H:I

    return v4

    :cond_90
    if-eqz v9, :cond_95

    iput v6, p0, Lcom/google/android/material/slider/BaseSlider;->H:I

    :goto_94
    move v5, v7

    :cond_95
    add-int/lit8 v6, v6, 0x1

    goto :goto_25

    :cond_98
    :goto_98
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->H:I

    if-eq v0, v2, :cond_9d

    :goto_9c
    return v1

    :cond_9d
    return v4
.end method

.method public final m(F)V
    .registers 8

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->H:I

    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->I:I

    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    sub-float v1, p1, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-double v1, v1

    const-wide v3, 0x3f1a36e2eb1c432dL    # 1.0E-4

    cmpg-double v5, v1, v3

    if-gez v5, :cond_21

    return-void

    :cond_21
    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->getMinSeparation()F

    move-result v1

    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->c0:I

    if-nez v2, :cond_40

    const/4 v2, 0x0

    cmpl-float v3, v1, v2

    if-nez v3, :cond_30

    const/4 v1, 0x0

    goto :goto_40

    :cond_30
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->e:I

    int-to-float v2, v2

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->O:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    invoke-static {v2, v3, v1, v2}, Landroidx/appcompat/view/menu/r;->d(FFFF)F

    move-result v1

    :cond_40
    :goto_40
    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->g()Z

    move-result v2

    if-nez v2, :cond_4c

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v2

    if-eqz v2, :cond_4d

    :cond_4c
    neg-float v1, v1

    :cond_4d
    add-int/lit8 v2, v0, 0x1

    iget-object v3, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lt v2, v3, :cond_5a

    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    goto :goto_67

    :cond_5a
    iget-object v3, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    sub-float/2addr v2, v1

    :goto_67
    add-int/lit8 v3, v0, -0x1

    if-gez v3, :cond_6e

    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    goto :goto_7b

    :cond_6e
    iget-object v4, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    add-float/2addr v1, v3

    :goto_7b
    invoke-static {p1, v1, v2}, Landroidx/appcompat/widget/i;->g(FFF)F

    move-result p1

    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    throw p1
.end method

.method public final n()V
    .registers 8

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v0, v0, Landroid/graphics/drawable/RippleDrawable;

    if-eqz v0, :cond_67

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    if-lez v0, :cond_67

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v1, v0, Landroid/graphics/drawable/RippleDrawable;

    if-eqz v1, :cond_67

    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->I:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {p0, v1}, Lcom/google/android/material/slider/BaseSlider;->k(F)F

    move-result v1

    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->O:I

    int-to-float v2, v2

    mul-float v1, v1, v2

    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->e:I

    int-to-float v2, v2

    add-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->a()I

    move-result v2

    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->h:I

    int-to-float v4, v3

    sub-float v5, v1, v4

    sub-int v6, v2, v3

    int-to-float v6, v6

    add-float/2addr v1, v4

    add-int/2addr v2, v3

    int-to-float v2, v2

    const/4 v3, 0x4

    new-array v3, v3, [F

    const/4 v4, 0x0

    aput v5, v3, v4

    const/4 v5, 0x1

    aput v6, v3, v5

    const/4 v6, 0x2

    aput v1, v3, v6

    const/4 v1, 0x3

    aput v2, v3, v1

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v2

    if-nez v2, :cond_65

    aget v2, v3, v4

    float-to-int v2, v2

    aget v4, v3, v5

    float-to-int v4, v4

    aget v5, v3, v6

    float-to-int v5, v5

    aget v1, v3, v1

    float-to-int v1, v1

    invoke-virtual {v0, v2, v4, v5, v1}, Landroid/graphics/drawable/Drawable;->setHotspotBounds(IIII)V

    return-void

    :cond_65
    const/4 v0, 0x0

    throw v0

    :cond_67
    return-void
.end method

.method public final o()V
    .registers 3

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->i:I

    if-lez v0, :cond_21

    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->f:I

    iput v1, p0, Lcom/google/android/material/slider/BaseSlider;->j:I

    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->k:I

    int-to-float v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->f:I

    sub-int/2addr v1, v0

    invoke-virtual {p0, v0}, Lcom/google/android/material/slider/BaseSlider;->setThumbWidth(I)V

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->i:I

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/google/android/material/slider/BaseSlider;->setThumbTrackGapSize(I)V

    :cond_21
    return-void
.end method

.method public final onAttachedToWindow()V
    .registers 3

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    throw v1
.end method

.method public final onDetachedFromWindow()V
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 6

    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->Q:Z

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->w()V

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->p()V

    :cond_a
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->a()I

    iget p1, p0, Lcom/google/android/material/slider/BaseSlider;->O:I

    invoke-direct {p0}, Lcom/google/android/material/slider/BaseSlider;->getActiveRange()[F

    move-result-object v0

    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->e:I

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->getTrackCornerSize()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->e:I

    int-to-float v2, v2

    const/4 v3, 0x0

    aget v0, v0, v3

    int-to-float p1, p1

    mul-float v0, v0, p1

    add-float/2addr v0, v2

    iget p1, p0, Lcom/google/android/material/slider/BaseSlider;->i:I

    int-to-float p1, p1

    sub-float/2addr v0, p1

    sub-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->getTrackCornerSize()I

    move-result p1

    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->i:I

    sub-int/2addr p1, v1

    int-to-float p1, p1

    const/4 v1, 0x0

    cmpl-float p1, v0, p1

    if-lez p1, :cond_3b

    throw v1

    :cond_3b
    throw v1
.end method

.method public final onFocusChanged(ZILandroid/graphics/Rect;)V
    .registers 6

    invoke-super {p0, p1, p2, p3}, Landroid/view/View;->onFocusChanged(ZILandroid/graphics/Rect;)V

    const/4 p3, 0x0

    if-eqz p1, :cond_2a

    const/4 p1, 0x1

    const v0, 0x7fffffff

    if-eq p2, p1, :cond_26

    const/4 p1, 0x2

    const/high16 v1, -0x80000000

    if-eq p2, p1, :cond_22

    const/16 p1, 0x11

    if-eq p2, p1, :cond_1e

    const/16 p1, 0x42

    if-eq p2, p1, :cond_1a

    goto :goto_29

    :cond_1a
    invoke-virtual {p0, v1}, Lcom/google/android/material/slider/BaseSlider;->j(I)V

    goto :goto_29

    :cond_1e
    invoke-virtual {p0, v0}, Lcom/google/android/material/slider/BaseSlider;->j(I)V

    goto :goto_29

    :cond_22
    invoke-virtual {p0, v1}, Lcom/google/android/material/slider/BaseSlider;->i(I)Z

    goto :goto_29

    :cond_26
    invoke-virtual {p0, v0}, Lcom/google/android/material/slider/BaseSlider;->i(I)Z

    :goto_29
    throw p3

    :cond_2a
    const/4 p1, -0x1

    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->H:I

    throw p3
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 3

    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setVisibleToUser(Z)V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 16

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_b
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_17

    iput v1, p0, Lcom/google/android/material/slider/BaseSlider;->H:I

    :cond_17
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->H:I

    const/4 v3, 0x0

    const/16 v4, 0x46

    const/16 v5, 0x45

    const/16 v6, 0x51

    const/16 v7, 0x42

    const/16 v8, 0x3d

    const/4 v9, -0x1

    if-ne v0, v9, :cond_83

    if-eq p1, v8, :cond_57

    if-eq p1, v7, :cond_4d

    if-eq p1, v6, :cond_47

    if-eq p1, v5, :cond_41

    if-eq p1, v4, :cond_47

    packed-switch p1, :pswitch_data_140

    goto :goto_77

    :pswitch_35
    invoke-virtual {p0, v2}, Lcom/google/android/material/slider/BaseSlider;->j(I)V

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_77

    :pswitch_3b
    invoke-virtual {p0, v9}, Lcom/google/android/material/slider/BaseSlider;->j(I)V

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_77

    :cond_41
    invoke-virtual {p0, v9}, Lcom/google/android/material/slider/BaseSlider;->i(I)Z

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_77

    :cond_47
    invoke-virtual {p0, v2}, Lcom/google/android/material/slider/BaseSlider;->i(I)Z

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_77

    :cond_4d
    :pswitch_4d
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->I:I

    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->H:I

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_77

    :cond_57
    invoke-virtual {p2}, Landroid/view/KeyEvent;->hasNoModifiers()Z

    move-result v0

    if-eqz v0, :cond_66

    invoke-virtual {p0, v2}, Lcom/google/android/material/slider/BaseSlider;->i(I)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    goto :goto_77

    :cond_66
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result v0

    if-eqz v0, :cond_75

    invoke-virtual {p0, v9}, Lcom/google/android/material/slider/BaseSlider;->i(I)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    goto :goto_77

    :cond_75
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_77
    if-eqz v3, :cond_7e

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_7e
    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_83
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->P:Z

    invoke-virtual {p2}, Landroid/view/KeyEvent;->isLongPress()Z

    move-result v10

    or-int/2addr v0, v10

    iput-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->P:Z

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    if-eqz v0, :cond_b0

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->J:F

    cmpl-float v11, v0, v11

    if-nez v11, :cond_98

    goto :goto_99

    :cond_98
    move v10, v0

    :goto_99
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    iget v11, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    sub-float/2addr v0, v11

    div-float/2addr v0, v10

    const/16 v11, 0x14

    int-to-float v11, v11

    cmpg-float v12, v0, v11

    if-gtz v12, :cond_a7

    goto :goto_b8

    :cond_a7
    div-float/2addr v0, v11

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    mul-float v10, v10, v0

    goto :goto_b8

    :cond_b0
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->J:F

    cmpl-float v11, v0, v11

    if-nez v11, :cond_b7

    goto :goto_b8

    :cond_b7
    move v10, v0

    :goto_b8
    if-eq p1, v5, :cond_f7

    if-eq p1, v4, :cond_f2

    if-eq p1, v6, :cond_f2

    packed-switch p1, :pswitch_data_14a

    goto :goto_fc

    :pswitch_c2
    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->g()Z

    move-result v0

    if-eqz v0, :cond_c9

    neg-float v10, v10

    :cond_c9
    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    goto :goto_fc

    :pswitch_ce
    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->g()Z

    move-result v0

    if-eqz v0, :cond_d5

    goto :goto_d6

    :cond_d5
    neg-float v10, v10

    :goto_d6
    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    goto :goto_fc

    :pswitch_db
    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v0

    if-eqz v0, :cond_fc

    neg-float v0, v10

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    goto :goto_fc

    :pswitch_e7
    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v0

    if-eqz v0, :cond_fc

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    goto :goto_fc

    :cond_f2
    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    goto :goto_fc

    :cond_f7
    neg-float v0, v10

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    :cond_fc
    :goto_fc
    if-eqz v3, :cond_115

    iget-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    iget p2, p0, Lcom/google/android/material/slider/BaseSlider;->H:I

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result p2

    add-float/2addr p2, p1

    invoke-virtual {p0, p2}, Lcom/google/android/material/slider/BaseSlider;->m(F)V

    return v2

    :cond_115
    const/16 v0, 0x17

    if-eq p1, v0, :cond_139

    if-eq p1, v8, :cond_122

    if-eq p1, v7, :cond_139

    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_122
    invoke-virtual {p2}, Landroid/view/KeyEvent;->hasNoModifiers()Z

    move-result p1

    if-eqz p1, :cond_12d

    invoke-virtual {p0, v2}, Lcom/google/android/material/slider/BaseSlider;->i(I)Z

    move-result p1

    return p1

    :cond_12d
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result p1

    if-eqz p1, :cond_138

    invoke-virtual {p0, v9}, Lcom/google/android/material/slider/BaseSlider;->i(I)Z

    move-result p1

    return p1

    :cond_138
    return v1

    :cond_139
    iput v9, p0, Lcom/google/android/material/slider/BaseSlider;->H:I

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return v2

    nop

    :pswitch_data_140
    .packed-switch 0x15
        :pswitch_3b
        :pswitch_35
        :pswitch_4d
    .end packed-switch

    :pswitch_data_14a
    .packed-switch 0x13
        :pswitch_e7
        :pswitch_db
        :pswitch_ce
        :pswitch_c2
    .end packed-switch
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->P:Z

    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public final onMeasure(II)V
    .registers 5

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->c:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1e

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1e

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->b:I

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-super {p0, v0, p2}, Landroid/view/View;->onMeasure(II)V

    return-void

    :cond_1a
    invoke-super {p0, p1, v0}, Landroid/view/View;->onMeasure(II)V

    return-void

    :cond_1e
    const/4 p1, 0x0

    throw p1
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .registers 3

    check-cast p1, Lcom/google/android/material/slider/BaseSlider$SliderState;

    invoke-virtual {p1}, Landroid/view/AbsSavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    iget v0, p1, Lcom/google/android/material/slider/BaseSlider$SliderState;->a:F

    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    iget v0, p1, Lcom/google/android/material/slider/BaseSlider$SliderState;->b:F

    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    iget-object v0, p1, Lcom/google/android/material/slider/BaseSlider$SliderState;->c:Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Lcom/google/android/material/slider/BaseSlider;->setValuesInternal(Ljava/util/ArrayList;)V

    iget v0, p1, Lcom/google/android/material/slider/BaseSlider$SliderState;->d:F

    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->J:F

    iget-boolean p1, p1, Lcom/google/android/material/slider/BaseSlider$SliderState;->e:Z

    if-eqz p1, :cond_21

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_21
    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .registers 4

    invoke-super {p0}, Landroid/view/View;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    new-instance v1, Lcom/google/android/material/slider/BaseSlider$SliderState;

    invoke-direct {v1, v0}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcelable;)V

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    iput v0, v1, Lcom/google/android/material/slider/BaseSlider$SliderState;->a:F

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    iput v0, v1, Lcom/google/android/material/slider/BaseSlider$SliderState;->b:F

    new-instance v0, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, v1, Lcom/google/android/material/slider/BaseSlider$SliderState;->c:Ljava/util/ArrayList;

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->J:F

    iput v0, v1, Lcom/google/android/material/slider/BaseSlider$SliderState;->d:F

    invoke-virtual {p0}, Landroid/view/View;->hasFocus()Z

    move-result v0

    iput-boolean v0, v1, Lcom/google/android/material/slider/BaseSlider$SliderState;->e:Z

    return-object v1
.end method

.method public final onSizeChanged(IIII)V
    .registers 5

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result p3

    if-eqz p3, :cond_7

    move p1, p2

    :cond_7
    iget p2, p0, Lcom/google/android/material/slider/BaseSlider;->e:I

    mul-int/lit8 p2, p2, 0x2

    sub-int/2addr p1, p2

    const/4 p2, 0x0

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->O:I

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->p()V

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->n()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 9

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_9

    goto/16 :goto_8d

    :cond_9
    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    goto :goto_18

    :cond_14
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    :goto_18
    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    goto :goto_27

    :cond_23
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    :goto_27
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->e:I

    int-to-float v3, v3

    sub-float v3, v0, v3

    iget v4, p0, Lcom/google/android/material/slider/BaseSlider;->O:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    iput v3, p0, Lcom/google/android/material/slider/BaseSlider;->b0:F

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iput v3, p0, Lcom/google/android/material/slider/BaseSlider;->b0:F

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iput v3, p0, Lcom/google/android/material/slider/BaseSlider;->b0:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_117

    if-eq v3, v5, :cond_b2

    const/4 v6, 0x2

    if-eq v3, v6, :cond_53

    const/4 v0, 0x3

    if-eq v3, v0, :cond_b2

    goto/16 :goto_142

    :cond_53
    iget-boolean v3, p0, Lcom/google/android/material/slider/BaseSlider;->D:Z

    if-nez v3, :cond_a3

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v3

    if-nez v3, :cond_70

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->f(Landroid/view/MotionEvent;)Z

    move-result v3

    if-eqz v3, :cond_70

    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->A:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    int-to-float v3, v1

    cmpg-float v0, v0, v3

    if-gez v0, :cond_70

    goto :goto_8d

    :cond_70
    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v0

    if-eqz v0, :cond_8e

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->e(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_8e

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->B:F

    sub-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    int-to-float v2, v1

    const v3, 0x3f4ccccd    # 0.8f

    mul-float v2, v2, v3

    cmpg-float v0, v0, v2

    if-gez v0, :cond_8e

    :goto_8d
    return v1

    :cond_8e
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v5}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->l()Z

    move-result v0

    if-nez v0, :cond_9d

    goto/16 :goto_142

    :cond_9d
    iput-boolean v5, p0, Lcom/google/android/material/slider/BaseSlider;->D:Z

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->o()V

    throw v4

    :cond_a3
    invoke-direct {p0}, Lcom/google/android/material/slider/BaseSlider;->getValueOfTouchPosition()F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/google/android/material/slider/BaseSlider;->m(F)V

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->n()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto/16 :goto_142

    :cond_b2
    iput-boolean v1, p0, Lcom/google/android/material/slider/BaseSlider;->D:Z

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->C:Landroid/view/MotionEvent;

    if-eqz v0, :cond_ed

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_ed

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->C:Landroid/view/MotionEvent;

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_ed

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->C:Landroid/view/MotionEvent;

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_ed

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->l()Z

    move-result v0

    if-nez v0, :cond_ec

    goto :goto_ed

    :cond_ec
    throw v4

    :cond_ed
    :goto_ed
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->H:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_113

    invoke-direct {p0}, Lcom/google/android/material/slider/BaseSlider;->getValueOfTouchPosition()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->m(F)V

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->n()V

    iget p1, p0, Lcom/google/android/material/slider/BaseSlider;->i:I

    if-lez p1, :cond_110

    iget p1, p0, Lcom/google/android/material/slider/BaseSlider;->j:I

    if-eq p1, v1, :cond_110

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->k:I

    if-eq v0, v1, :cond_110

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setThumbWidth(I)V

    iget p1, p0, Lcom/google/android/material/slider/BaseSlider;->k:I

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setThumbTrackGapSize(I)V

    :cond_110
    iput v1, p0, Lcom/google/android/material/slider/BaseSlider;->H:I

    throw v4

    :cond_113
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_142

    :cond_117
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->A:F

    iput v2, p0, Lcom/google/android/material/slider/BaseSlider;->B:F

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v0

    if-nez v0, :cond_128

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->f(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_128

    goto :goto_142

    :cond_128
    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v0

    if-eqz v0, :cond_135

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->e(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_135

    goto :goto_142

    :cond_135
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v5}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->l()Z

    move-result v0

    if-nez v0, :cond_14e

    :goto_142
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->D:Z

    invoke-virtual {p0, v0}, Landroid/view/View;->setPressed(Z)V

    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->C:Landroid/view/MotionEvent;

    return v5

    :cond_14e
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    iput-boolean v5, p0, Lcom/google/android/material/slider/BaseSlider;->D:Z

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->o()V

    throw v4
.end method

.method public final onVisibilityChanged(Landroid/view/View;I)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    if-eqz p2, :cond_e

    invoke-direct {p0}, Lcom/google/android/material/slider/BaseSlider;->getContentViewOverlay()Landroid/view/ViewOverlay;

    move-result-object p1

    if-nez p1, :cond_c

    goto :goto_e

    :cond_c
    const/4 p1, 0x0

    throw p1

    :cond_e
    :goto_e
    return-void
.end method

.method public final p()V
    .registers 4

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->w()V

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->J:F

    const/4 v1, 0x0

    const/4 v2, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_f

    invoke-virtual {p0, v2}, Lcom/google/android/material/slider/BaseSlider;->q(I)V

    return-void

    :cond_f
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->L:I

    if-eqz v0, :cond_3c

    const/4 v1, 0x1

    if-eq v0, v1, :cond_30

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1a

    goto :goto_48

    :cond_1a
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected tickVisibilityMode: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->L:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_30
    invoke-direct {p0}, Lcom/google/android/material/slider/BaseSlider;->getDesiredTickCount()I

    move-result v0

    invoke-direct {p0}, Lcom/google/android/material/slider/BaseSlider;->getMaxTickCount()I

    move-result v1

    if-gt v0, v1, :cond_48

    move v2, v0

    goto :goto_48

    :cond_3c
    invoke-direct {p0}, Lcom/google/android/material/slider/BaseSlider;->getDesiredTickCount()I

    move-result v0

    invoke-direct {p0}, Lcom/google/android/material/slider/BaseSlider;->getMaxTickCount()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    :cond_48
    :goto_48
    invoke-virtual {p0, v2}, Lcom/google/android/material/slider/BaseSlider;->q(I)V

    return-void
.end method

.method public final q(I)V
    .registers 10

    const/4 v0, 0x0

    if-nez p1, :cond_6

    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->K:[F

    return-void

    :cond_6
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->K:[F

    if-eqz v1, :cond_f

    array-length v1, v1

    mul-int/lit8 v2, p1, 0x2

    if-eq v1, v2, :cond_15

    :cond_f
    mul-int/lit8 v1, p1, 0x2

    new-array v1, v1, [F

    iput-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->K:[F

    :cond_15
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->O:I

    int-to-float v1, v1

    add-int/lit8 v2, p1, -0x1

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->a()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    :goto_22
    mul-int/lit8 v4, p1, 0x2

    if-ge v3, v4, :cond_3b

    iget-object v4, p0, Lcom/google/android/material/slider/BaseSlider;->K:[F

    iget v5, p0, Lcom/google/android/material/slider/BaseSlider;->e:I

    int-to-float v5, v5

    int-to-float v6, v3

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    mul-float v6, v6, v1

    add-float/2addr v6, v5

    aput v6, v4, v3

    add-int/lit8 v5, v3, 0x1

    aput v2, v4, v5

    add-int/lit8 v3, v3, 0x2

    goto :goto_22

    :cond_3b
    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result p1

    if-nez p1, :cond_42

    return-void

    :cond_42
    throw v0
.end method

.method public final r()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->r:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_24

    iget-boolean v1, p0, Lcom/google/android/material/slider/BaseSlider;->s:Z

    if-nez v1, :cond_19

    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->t:Landroid/content/res/ColorStateList;

    if-eqz v1, :cond_19

    invoke-static {v0}, Lm0/a;->g(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->r:Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->s:Z

    :cond_19
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->s:Z

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->r:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->t:Landroid/content/res/ColorStateList;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    :cond_24
    return-void
.end method

.method public final s()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->p:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_24

    iget-boolean v1, p0, Lcom/google/android/material/slider/BaseSlider;->q:Z

    if-nez v1, :cond_19

    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->t:Landroid/content/res/ColorStateList;

    if-eqz v1, :cond_19

    invoke-static {v0}, Lm0/a;->g(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->p:Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->q:Z

    :cond_19
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->q:Z

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->p:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->t:Landroid/content/res/ColorStateList;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    :cond_24
    return-void
.end method

.method public setActiveThumbIndex(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->H:I

    return-void
.end method

.method public setCentered(Z)V
    .registers 5

    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->o:Z

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->o:Z

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_1f

    iget p1, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    add-float/2addr p1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Float;

    aput-object p1, v1, v0

    invoke-virtual {p0, v1}, Lcom/google/android/material/slider/BaseSlider;->setValues([Ljava/lang/Float;)V

    goto :goto_2c

    :cond_1f
    iget p1, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Float;

    aput-object p1, v1, v0

    invoke-virtual {p0, v1}, Lcom/google/android/material/slider/BaseSlider;->setValues([Ljava/lang/Float;)V

    :goto_2c
    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->v()V

    return-void
.end method

.method public setCustomThumbDrawable(I)V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setCustomThumbDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setCustomThumbDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 7

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-ne v0, v3, :cond_22

    if-ne v1, v3, :cond_22

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->f:I

    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->g:I

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_3c

    :cond_22
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->f:I

    iget v4, p0, Lcom/google/android/material/slider/BaseSlider;->g:I

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    int-to-float v0, v0

    mul-float v0, v0, v3

    float-to-int v0, v0

    int-to-float v1, v1

    mul-float v1, v1, v3

    float-to-int v1, v1

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :goto_3c
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->W:Landroid/graphics/drawable/Drawable;

    iget-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->a0:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public varargs setCustomThumbDrawablesForValues([I)V
    .registers 6

    array-length v0, p1

    new-array v0, v0, [Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x0

    :goto_4
    array-length v2, p1

    if-ge v1, v2, :cond_16

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    aget v3, p1, v1

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_16
    invoke-virtual {p0, v0}, Lcom/google/android/material/slider/BaseSlider;->setCustomThumbDrawablesForValues([Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public varargs setCustomThumbDrawablesForValues([Landroid/graphics/drawable/Drawable;)V
    .registers 11

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->W:Landroid/graphics/drawable/Drawable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->a0:Ljava/util/ArrayList;

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v0, :cond_54

    aget-object v3, p1, v2

    iget-object v4, p0, Lcom/google/android/material/slider/BaseSlider;->a0:Ljava/util/ArrayList;

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v6

    const/4 v7, -0x1

    if-ne v5, v7, :cond_34

    if-ne v6, v7, :cond_34

    iget v5, p0, Lcom/google/android/material/slider/BaseSlider;->f:I

    iget v6, p0, Lcom/google/android/material/slider/BaseSlider;->g:I

    invoke-virtual {v3, v1, v1, v5, v6}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_4e

    :cond_34
    iget v7, p0, Lcom/google/android/material/slider/BaseSlider;->f:I

    iget v8, p0, Lcom/google/android/material/slider/BaseSlider;->g:I

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    int-to-float v7, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v7, v8

    int-to-float v5, v5

    mul-float v5, v5, v7

    float-to-int v5, v5

    int-to-float v6, v6

    mul-float v6, v6, v7

    float-to-int v6, v6

    invoke-virtual {v3, v1, v1, v5, v6}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :goto_4e
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_54
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public setEnabled(Z)V
    .registers 3

    invoke-super {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    if-eqz p1, :cond_7

    const/4 p1, 0x0

    goto :goto_8

    :cond_7
    const/4 p1, 0x2

    :goto_8
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method

.method public setFocusedThumbIndex(I)V
    .registers 3

    if-ltz p1, :cond_f

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_b

    goto :goto_f

    :cond_b
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->I:I

    const/4 p1, 0x0

    throw p1

    :cond_f
    :goto_f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "index out of range"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setHaloRadius(I)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->h:I

    if-ne p1, v0, :cond_5

    return-void

    :cond_5
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->h:I

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v0, v0, Landroid/graphics/drawable/RippleDrawable;

    if-eqz v0, :cond_1f

    instance-of v0, p1, Landroid/graphics/drawable/RippleDrawable;

    if-eqz v0, :cond_1f

    check-cast p1, Landroid/graphics/drawable/RippleDrawable;

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->h:I

    invoke-static {p1, v0}, La9/c;->e(Landroid/graphics/drawable/RippleDrawable;I)V

    return-void

    :cond_1f
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public setHaloRadiusResource(I)V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setHaloRadius(I)V

    return-void
.end method

.method public setHaloTintList(Landroid/content/res/ColorStateList;)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->R:Landroid/content/res/ColorStateList;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->R:Landroid/content/res/ColorStateList;

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    instance-of v1, v1, Landroid/graphics/drawable/RippleDrawable;

    if-eqz v1, :cond_21

    instance-of v1, v0, Landroid/graphics/drawable/RippleDrawable;

    if-eqz v1, :cond_21

    check-cast v0, Landroid/graphics/drawable/RippleDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/RippleDrawable;->setColor(Landroid/content/res/ColorStateList;)V

    return-void

    :cond_21
    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->b(Landroid/content/res/ColorStateList;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public setLabelBehavior(I)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->c:I

    if-eq v0, p1, :cond_9

    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->c:I

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->v()V

    :cond_9
    return-void
.end method

.method public setLabelFormatter(Lcom/google/android/material/slider/a;)V
    .registers 2

    return-void
.end method

.method public setOrientation(I)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->a:I

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->a:I

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->v()V

    return-void
.end method

.method public setSeparationUnit(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->c0:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->Q:Z

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public setStepSize(F)V
    .registers 7

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-ltz v0, :cond_14

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->J:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_13

    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->J:F

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->Q:Z

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    :cond_13
    return-void

    :cond_14
    new-instance v0, Ljava/lang/IllegalArgumentException;

    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "The stepSize("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ") must be 0, or a factor of the valueFrom("

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ")-valueTo("

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ") range"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setThumbElevation(F)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setThumbElevationResource(I)V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setThumbElevation(F)V

    return-void
.end method

.method public setThumbHeight(I)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->g:I

    if-ne p1, v0, :cond_5

    return-void

    :cond_5
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->g:I

    const/4 p1, 0x0

    throw p1
.end method

.method public setThumbHeightResource(I)V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setThumbHeight(I)V

    return-void
.end method

.method public setThumbRadius(I)V
    .registers 2

    mul-int/lit8 p1, p1, 0x2

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setThumbWidth(I)V

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setThumbHeight(I)V

    return-void
.end method

.method public setThumbRadiusResource(I)V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setThumbRadius(I)V

    return-void
.end method

.method public setThumbStrokeColor(Landroid/content/res/ColorStateList;)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setThumbStrokeColorResource(I)V
    .registers 3

    if-eqz p1, :cond_d

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lj0/a;->c(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setThumbStrokeColor(Landroid/content/res/ColorStateList;)V

    :cond_d
    return-void
.end method

.method public setThumbStrokeWidth(F)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setThumbStrokeWidthResource(I)V
    .registers 3

    if-eqz p1, :cond_d

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setThumbStrokeWidth(F)V

    :cond_d
    return-void
.end method

.method public setThumbTintList(Landroid/content/res/ColorStateList;)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setThumbTrackGapSize(I)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->i:I

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->i:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setThumbWidth(I)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->f:I

    if-ne p1, v0, :cond_5

    return-void

    :cond_5
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->f:I

    new-instance p1, Ll9/j;

    invoke-direct {p1}, Ll9/j;-><init>()V

    new-instance p1, Ll9/j;

    invoke-direct {p1}, Ll9/j;-><init>()V

    new-instance p1, Ll9/j;

    invoke-direct {p1}, Ll9/j;-><init>()V

    new-instance p1, Ll9/j;

    invoke-direct {p1}, Ll9/j;-><init>()V

    new-instance p1, Ll9/f;

    invoke-direct {p1}, Ll9/f;-><init>()V

    new-instance p1, Ll9/f;

    invoke-direct {p1}, Ll9/f;-><init>()V

    new-instance p1, Ll9/f;

    invoke-direct {p1}, Ll9/f;-><init>()V

    new-instance p1, Ll9/f;

    invoke-direct {p1}, Ll9/f;-><init>()V

    const/4 p1, 0x0

    invoke-static {p1}, La4/b;->h(I)Lag/h0;

    const/4 p1, 0x0

    throw p1
.end method

.method public setThumbWidthResource(I)V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setThumbWidth(I)V

    return-void
.end method

.method public setTickActiveRadius(I)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->M:I

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->M:I

    const/4 p1, 0x0

    throw p1
.end method

.method public setTickActiveTintList(Landroid/content/res/ColorStateList;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->S:Landroid/content/res/ColorStateList;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->S:Landroid/content/res/ColorStateList;

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->b(Landroid/content/res/ColorStateList;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public setTickInactiveRadius(I)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->N:I

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->N:I

    const/4 p1, 0x0

    throw p1
.end method

.method public setTickInactiveTintList(Landroid/content/res/ColorStateList;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->T:Landroid/content/res/ColorStateList;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->T:Landroid/content/res/ColorStateList;

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->b(Landroid/content/res/ColorStateList;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public setTickTintList(Landroid/content/res/ColorStateList;)V
    .registers 2

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setTickInactiveTintList(Landroid/content/res/ColorStateList;)V

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setTickActiveTintList(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method public setTickVisibilityMode(I)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->L:I

    if-eq v0, p1, :cond_9

    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->L:I

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    :cond_9
    return-void
.end method

.method public setTickVisible(Z)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-eqz p1, :cond_4

    const/4 p1, 0x0

    goto :goto_5

    :cond_4
    const/4 p1, 0x2

    :goto_5
    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setTickVisibilityMode(I)V

    return-void
.end method

.method public setTrackActiveTintList(Landroid/content/res/ColorStateList;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->U:Landroid/content/res/ColorStateList;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->U:Landroid/content/res/ColorStateList;

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->b(Landroid/content/res/ColorStateList;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public setTrackCornerSize(I)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->m:I

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->m:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTrackHeight(I)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->d:I

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->d:I

    const/4 p1, 0x0

    throw p1
.end method

.method public setTrackIconActiveColor(Landroid/content/res/ColorStateList;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->t:Landroid/content/res/ColorStateList;

    if-ne p1, v0, :cond_5

    return-void

    :cond_5
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->t:Landroid/content/res/ColorStateList;

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->s()V

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->r()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTrackIconActiveEnd(I)V
    .registers 3

    if-eqz p1, :cond_b

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcc/f;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setTrackIconActiveEnd(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setTrackIconActiveEnd(Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->r:Landroid/graphics/drawable/Drawable;

    if-ne p1, v0, :cond_5

    return-void

    :cond_5
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->r:Landroid/graphics/drawable/Drawable;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->s:Z

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->r()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTrackIconActiveStart(I)V
    .registers 3

    if-eqz p1, :cond_b

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcc/f;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setTrackIconActiveStart(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setTrackIconActiveStart(Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->p:Landroid/graphics/drawable/Drawable;

    if-ne p1, v0, :cond_5

    return-void

    :cond_5
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->p:Landroid/graphics/drawable/Drawable;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->q:Z

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->s()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTrackIconInactiveColor(Landroid/content/res/ColorStateList;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->y:Landroid/content/res/ColorStateList;

    if-ne p1, v0, :cond_5

    return-void

    :cond_5
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->y:Landroid/content/res/ColorStateList;

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->u()V

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->t()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTrackIconInactiveEnd(I)V
    .registers 3

    if-eqz p1, :cond_b

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcc/f;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setTrackIconInactiveEnd(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setTrackIconInactiveEnd(Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->w:Landroid/graphics/drawable/Drawable;

    if-ne p1, v0, :cond_5

    return-void

    :cond_5
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->w:Landroid/graphics/drawable/Drawable;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->x:Z

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->t()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTrackIconInactiveStart(I)V
    .registers 3

    if-eqz p1, :cond_b

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcc/f;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setTrackIconInactiveStart(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setTrackIconInactiveStart(Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->u:Landroid/graphics/drawable/Drawable;

    if-ne p1, v0, :cond_5

    return-void

    :cond_5
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->u:Landroid/graphics/drawable/Drawable;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->v:Z

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->u()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTrackIconSize(I)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->z:I

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->z:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTrackInactiveTintList(Landroid/content/res/ColorStateList;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->V:Landroid/content/res/ColorStateList;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->V:Landroid/content/res/ColorStateList;

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->b(Landroid/content/res/ColorStateList;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public setTrackInsideCornerSize(I)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->n:I

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->n:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setTrackStopIndicatorSize(I)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->l:I

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->l:I

    const/4 p1, 0x0

    throw p1
.end method

.method public setTrackTintList(Landroid/content/res/ColorStateList;)V
    .registers 2

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setTrackInactiveTintList(Landroid/content/res/ColorStateList;)V

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->setTrackActiveTintList(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method public setValueFrom(F)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->Q:Z

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public setValueTo(F)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->Q:Z

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public setValues(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {p0, v0}, Lcom/google/android/material/slider/BaseSlider;->setValuesInternal(Ljava/util/ArrayList;)V

    return-void
.end method

.method public varargs setValues([Ljava/lang/Float;)V
    .registers 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    invoke-direct {p0, v0}, Lcom/google/android/material/slider/BaseSlider;->setValuesInternal(Ljava/util/ArrayList;)V

    return-void
.end method

.method public final t()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->w:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_24

    iget-boolean v1, p0, Lcom/google/android/material/slider/BaseSlider;->x:Z

    if-nez v1, :cond_19

    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->y:Landroid/content/res/ColorStateList;

    if-eqz v1, :cond_19

    invoke-static {v0}, Lm0/a;->g(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->w:Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->x:Z

    :cond_19
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->x:Z

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->w:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->y:Landroid/content/res/ColorStateList;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    :cond_24
    return-void
.end method

.method public final u()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->u:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_24

    iget-boolean v1, p0, Lcom/google/android/material/slider/BaseSlider;->v:Z

    if-nez v1, :cond_19

    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->y:Landroid/content/res/ColorStateList;

    if-eqz v1, :cond_19

    invoke-static {v0}, Lm0/a;->g(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->u:Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->v:Z

    :cond_19
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->v:Z

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->u:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->y:Landroid/content/res/ColorStateList;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    :cond_24
    return-void
.end method

.method public final v()V
    .registers 6

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    :goto_e
    add-int/2addr v1, v0

    goto :goto_19

    :cond_10
    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    goto :goto_e

    :goto_19
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->d:I

    add-int/2addr v0, v1

    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->g:I

    add-int/2addr v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->b:I

    if-ne v0, v2, :cond_2d

    goto :goto_2f

    :cond_2d
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->b:I

    :goto_2f
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->f:I

    div-int/lit8 v0, v0, 0x2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->d:I

    div-int/lit8 v2, v2, 0x2

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->M:I

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v4, p0, Lcom/google/android/material/slider/BaseSlider;->N:I

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->e:I

    if-ne v2, v0, :cond_5c

    goto :goto_81

    :cond_5c
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->e:I

    invoke-virtual {p0}, Landroid/view/View;->isLaidOut()Z

    move-result v0

    if-eqz v0, :cond_81

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v0

    if-eqz v0, :cond_6f

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    goto :goto_73

    :cond_6f
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    :goto_73
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->e:I

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->O:I

    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->p()V

    :cond_81
    :goto_81
    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->h()Z

    move-result v0

    if-nez v0, :cond_8b

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void

    :cond_8b
    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->a()I

    const/4 v0, 0x0

    throw v0
.end method

.method public final w()V
    .registers 11

    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->Q:Z

    if-eqz v0, :cond_1e5

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    const-string v2, ")"

    cmpl-float v0, v0, v1

    if-gez v0, :cond_1c2

    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->G:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :cond_16
    :goto_16
    const-string v5, ") when using stepSize("

    const/4 v6, 0x0

    if-ge v4, v1, :cond_a4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v4, v4, 0x1

    check-cast v7, Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v8

    iget v9, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    cmpg-float v8, v8, v9

    if-ltz v8, :cond_79

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v8

    iget v9, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    cmpl-float v8, v8, v9

    if-gtz v8, :cond_79

    iget v8, p0, Lcom/google/android/material/slider/BaseSlider;->J:F

    cmpl-float v6, v8, v6

    if-lez v6, :cond_16

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v6

    invoke-virtual {p0, v6}, Lcom/google/android/material/slider/BaseSlider;->x(F)Z

    move-result v6

    if-eqz v6, :cond_48

    goto :goto_16

    :cond_48
    new-instance v0, Ljava/lang/IllegalStateException;

    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->J:F

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Value("

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ") must be equal to valueFrom("

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ") plus a multiple of stepSize("

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_79
    new-instance v0, Ljava/lang/IllegalStateException;

    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Slider value("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ") must be greater or equal to valueFrom("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "), and lower or equal to valueTo("

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a4
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->J:F

    cmpl-float v0, v0, v6

    if-lez v0, :cond_e2

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    invoke-virtual {p0, v0}, Lcom/google/android/material/slider/BaseSlider;->x(F)Z

    move-result v0

    if-eqz v0, :cond_b3

    goto :goto_e2

    :cond_b3
    new-instance v0, Ljava/lang/IllegalStateException;

    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->J:F

    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "The stepSize("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ") must be 0, or a factor of the valueFrom("

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ")-valueTo("

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ") range"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e2
    :goto_e2
    invoke-virtual {p0}, Lcom/google/android/material/slider/BaseSlider;->getMinSeparation()F

    move-result v0

    const-string v1, "minSeparation("

    cmpg-float v4, v0, v6

    if-ltz v4, :cond_1ab

    iget v4, p0, Lcom/google/android/material/slider/BaseSlider;->J:F

    cmpl-float v7, v4, v6

    if-lez v7, :cond_14b

    cmpl-float v7, v0, v6

    if-lez v7, :cond_14b

    iget v7, p0, Lcom/google/android/material/slider/BaseSlider;->c0:I

    const/4 v8, 0x1

    if-ne v7, v8, :cond_12c

    cmpg-float v4, v0, v4

    if-ltz v4, :cond_107

    float-to-double v7, v0

    invoke-virtual {p0, v7, v8}, Lcom/google/android/material/slider/BaseSlider;->d(D)Z

    move-result v4

    if-eqz v4, :cond_107

    goto :goto_14b

    :cond_107
    new-instance v3, Ljava/lang/IllegalStateException;

    iget v4, p0, Lcom/google/android/material/slider/BaseSlider;->J:F

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ") must be greater or equal and a multiple of stepSize("

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_12c
    new-instance v3, Ljava/lang/IllegalStateException;

    iget v4, p0, Lcom/google/android/material/slider/BaseSlider;->J:F

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ") cannot be set as a dimension when using stepSize("

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_14b
    :goto_14b
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->J:F

    cmpl-float v1, v0, v6

    if-nez v1, :cond_152

    goto :goto_1a8

    :cond_152
    float-to-int v1, v0

    int-to-float v1, v1

    const-string v2, "). Using floats can have rounding errors which may result in incorrect values. Instead, consider using integers with a custom LabelFormatter to display the value correctly."

    const-string v4, "BaseSlider"

    cmpl-float v1, v1, v0

    if-eqz v1, :cond_170

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "Floating point value used for stepSize("

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_170
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    float-to-int v1, v0

    int-to-float v1, v1

    cmpl-float v1, v1, v0

    if-eqz v1, :cond_18c

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "Floating point value used for valueFrom("

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_18c
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    float-to-int v1, v0

    int-to-float v1, v1

    cmpl-float v1, v1, v0

    if-eqz v1, :cond_1a8

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "Floating point value used for valueTo("

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1a8
    :goto_1a8
    iput-boolean v3, p0, Lcom/google/android/material/slider/BaseSlider;->Q:Z

    return-void

    :cond_1ab
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ") must be greater or equal to 0"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_1c2
    new-instance v0, Ljava/lang/IllegalStateException;

    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->F:F

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "valueFrom("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ") must be smaller than valueTo("

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1e5
    return-void
.end method

.method public final x(F)Z
    .registers 4

    new-instance v0, Ljava/math/BigDecimal;

    invoke-static {p1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    new-instance p1, Ljava/math/BigDecimal;

    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->E:F

    invoke-static {v1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    sget-object v1, Ljava/math/MathContext;->DECIMAL64:Ljava/math/MathContext;

    invoke-virtual {v0, p1, v1}, Ljava/math/BigDecimal;->subtract(Ljava/math/BigDecimal;Ljava/math/MathContext;)Ljava/math/BigDecimal;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/google/android/material/slider/BaseSlider;->d(D)Z

    move-result p1

    return p1
.end method

.method public final y(F)F
    .registers 3

    invoke-virtual {p0, p1}, Lcom/google/android/material/slider/BaseSlider;->k(F)F

    move-result p1

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->O:I

    int-to-float v0, v0

    mul-float p1, p1, v0

    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->e:I

    int-to-float v0, v0

    add-float/2addr p1, v0

    return p1
.end method

###### Class com.google.android.material.slider.BaseSlider.SliderState (com.google.android.material.slider.BaseSlider$SliderState)
.class Lcom/google/android/material/slider/BaseSlider$SliderState;
.super Landroid/view/View$BaseSavedState;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SliderState"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/material/slider/BaseSlider$SliderState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public a:F

.field public b:F

.field public c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public d:F

.field public e:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/android/material/slider/BaseSlider$SliderState$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/material/slider/BaseSlider$SliderState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method


# virtual methods
.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    invoke-super {p0, p1, p2}, Landroid/view/View$BaseSavedState;->writeToParcel(Landroid/os/Parcel;I)V

    iget p2, p0, Lcom/google/android/material/slider/BaseSlider$SliderState;->a:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget p2, p0, Lcom/google/android/material/slider/BaseSlider$SliderState;->b:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget-object p2, p0, Lcom/google/android/material/slider/BaseSlider$SliderState;->c:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    iget p2, p0, Lcom/google/android/material/slider/BaseSlider$SliderState;->d:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget-boolean p2, p0, Lcom/google/android/material/slider/BaseSlider$SliderState;->e:Z

    const/4 v0, 0x1

    new-array v0, v0, [Z

    const/4 v1, 0x0

    aput-boolean p2, v0, v1

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBooleanArray([Z)V

    return-void
.end method

###### Class com.google.android.material.slider.BaseSlider.SliderState.a (com.google.android.material.slider.BaseSlider$SliderState$a)
.class public final Lcom/google/android/material/slider/BaseSlider$SliderState$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/google/android/material/slider/BaseSlider$SliderState;",
        ">;"
    }
.end annotation


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 5

    new-instance v0, Lcom/google/android/material/slider/BaseSlider$SliderState;

    invoke-direct {v0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, v0, Lcom/google/android/material/slider/BaseSlider$SliderState;->a:F

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, v0, Lcom/google/android/material/slider/BaseSlider$SliderState;->b:F

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/google/android/material/slider/BaseSlider$SliderState;->c:Ljava/util/ArrayList;

    const-class v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->readList(Ljava/util/List;Ljava/lang/ClassLoader;)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    iput v1, v0, Lcom/google/android/material/slider/BaseSlider$SliderState;->d:F

    invoke-virtual {p1}, Landroid/os/Parcel;->createBooleanArray()[Z

    move-result-object p1

    const/4 v1, 0x0

    aget-boolean p1, p1, v1

    iput-boolean p1, v0, Lcom/google/android/material/slider/BaseSlider$SliderState;->e:Z

    return-object v0
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/material/slider/BaseSlider$SliderState;

    return-object p1
.end method

###### Class com.google.android.material.slider.BaseSlider.a (com.google.android.material.slider.BaseSlider$a)
.class public final enum Lcom/google/android/material/slider/BaseSlider$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/google/android/material/slider/BaseSlider$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/google/android/material/slider/BaseSlider$a;

.field public static final synthetic b:[Lcom/google/android/material/slider/BaseSlider$a;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lcom/google/android/material/slider/BaseSlider$a;

    const-string v1, "BOTH"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lcom/google/android/material/slider/BaseSlider$a;

    const-string v3, "LEFT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/google/android/material/slider/BaseSlider$a;->a:Lcom/google/android/material/slider/BaseSlider$a;

    new-instance v3, Lcom/google/android/material/slider/BaseSlider$a;

    const-string v5, "RIGHT"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v5, Lcom/google/android/material/slider/BaseSlider$a;

    const-string v7, "NONE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/google/android/material/slider/BaseSlider$a;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/google/android/material/slider/BaseSlider$a;->b:[Lcom/google/android/material/slider/BaseSlider$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/android/material/slider/BaseSlider$a;
    .registers 2

    const-class v0, Lcom/google/android/material/slider/BaseSlider$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/google/android/material/slider/BaseSlider$a;

    return-object p0
.end method

.method public static values()[Lcom/google/android/material/slider/BaseSlider$a;
    .registers 1

    sget-object v0, Lcom/google/android/material/slider/BaseSlider$a;->b:[Lcom/google/android/material/slider/BaseSlider$a;

    invoke-virtual {v0}, [Lcom/google/android/material/slider/BaseSlider$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/material/slider/BaseSlider$a;

    return-object v0
.end method
