###### Class com.huawei.openalliance.ad.views.AutoScaleSizeRelativeLayout (com.huawei.openalliance.ad.views.AutoScaleSizeRelativeLayout)
.class public Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;
.super Landroid/widget/RelativeLayout;


# instance fields
.field private B:Landroid/graphics/Path;

.field private C:Z

.field private Code:Ljava/lang/Float;

.field private I:F

.field private final V:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->V:Landroid/graphics/RectF;

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->I:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->C:Z

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->Code(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->V:Landroid/graphics/RectF;

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->I:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->C:Z

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->Code(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p3, Landroid/graphics/RectF;

    invoke-direct {p3}, Landroid/graphics/RectF;-><init>()V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->V:Landroid/graphics/RectF;

    const/4 p3, 0x0

    iput p3, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->I:F

    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->C:Z

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->Code(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private Code(IF)I
    .registers 5

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_7

    const/4 p1, 0x0

    return p1

    :cond_7
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->Z()Z

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    int-to-float p1, p1

    mul-float p1, p1, v1

    div-float/2addr p1, p2

    if-eqz v0, :cond_1a

    float-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p1

    double-to-int p1, p1

    return p1

    :cond_1a
    float-to-int p1, p1

    return p1
.end method

.method private Code()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->B:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->B:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->V:Landroid/graphics/RectF;

    iget v2, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->I:F

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, v2, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    return-void
.end method

.method private Code(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    const/4 v0, 0x0

    if-eqz p2, :cond_1d

    sget-object v1, Lcom/huawei/hms/ads/base/R$styleable;->PPSRoundCornerLayout:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    if-eqz p1, :cond_1d

    :try_start_b
    sget p2, Lcom/huawei/hms/ads/base/R$styleable;->PPSRoundCornerLayout_hiad_roundCorner:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->I:F
    :try_end_14
    .catchall {:try_start_b .. :try_end_14} :catchall_18

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_1d

    :catchall_18
    move-exception p2

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw p2

    :cond_1d
    :goto_1d
    invoke-virtual {p0, v0}, Landroid/view/View;->setWillNotDraw(Z)V

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->B:Landroid/graphics/Path;

    return-void
.end method

.method private V(IF)I
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->Z()Z

    move-result v0

    int-to-float p1, p1

    mul-float p2, p2, p1

    if-eqz v0, :cond_10

    float-to-double p1, p2

    invoke-static {p1, p2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p1

    double-to-int p1, p1

    return p1

    :cond_10
    float-to-int p1, p2

    return p1
.end method


# virtual methods
.method public Z()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 4

    iget v0, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->I:F

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->B:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    :cond_e
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onLayout(ZIIII)V
    .registers 6

    invoke-super/range {p0 .. p5}, Landroid/widget/RelativeLayout;->onLayout(ZIIII)V

    move-object p1, p0

    iget-object p2, p1, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->V:Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p4

    int-to-float p4, p4

    const/4 p5, 0x0

    invoke-virtual {p2, p5, p5, p3, p4}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->Code()V

    return-void
.end method

.method public onMeasure(II)V
    .registers 6

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->C:Z

    if-nez v1, :cond_17

    if-eqz v0, :cond_17

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_17

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v0, v2, :cond_17

    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onMeasure(II)V

    return-void

    :cond_17
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->Code:Ljava/lang/Float;

    if-eqz v0, :cond_75

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_75

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p2

    const/high16 v1, 0x40000000    # 2.0f

    if-eq p2, v1, :cond_46

    if-lez p1, :cond_3b

    if-lez v0, :cond_3b

    goto :goto_46

    :cond_3b
    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->Code:Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->Code(IF)I

    move-result p2

    goto :goto_6d

    :cond_46
    :goto_46
    int-to-float p2, p1

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float p2, p2, v2

    int-to-float v2, v0

    div-float/2addr p2, v2

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->Code:Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    cmpl-float p2, p2, v2

    if-lez p2, :cond_62

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->Code:Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->V(IF)I

    move-result p1

    goto :goto_6c

    :cond_62
    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->Code:Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->Code(IF)I

    move-result v0

    :goto_6c
    move p2, v0

    :goto_6d
    invoke-static {p1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    invoke-static {p2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    :cond_75
    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onMeasure(II)V

    return-void
.end method

.method public setRatio(Ljava/lang/Float;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->Code:Ljava/lang/Float;

    return-void
.end method

.method public setRectCornerRadius(F)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput p1, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->I:F

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->Code()V

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public setUseRatioInMatchParentMode(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->C:Z

    return-void
.end method
