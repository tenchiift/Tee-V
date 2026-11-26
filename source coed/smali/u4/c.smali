###### Class u4.c (u4.c)
.class public final Lu4/c;
.super Ljava/lang/Object;


# instance fields
.field public A:I

.field public B:I

.field public C:Landroid/text/StaticLayout;

.field public D:I

.field public E:I

.field public F:I

.field public final a:Landroid/graphics/RectF;

.field public final b:F

.field public final c:F

.field public final d:F

.field public final e:F

.field public final f:F

.field public final g:F

.field public final h:Landroid/text/TextPaint;

.field public final i:Landroid/graphics/Paint;

.field public j:Ljava/lang/CharSequence;

.field public k:Landroid/text/Layout$Alignment;

.field public l:F

.field public m:I

.field public n:I

.field public o:F

.field public p:I

.field public q:F

.field public r:Z

.field public s:I

.field public t:I

.field public u:I

.field public v:I

.field public w:F

.field public x:F

.field public y:I

.field public z:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lu4/c;->a:Landroid/graphics/RectF;

    const v0, 0x1010217

    const v1, 0x1010218

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v0, v2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v0

    invoke-virtual {v0, v2, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, Lu4/c;->g:F

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v1

    iput v1, p0, Lu4/c;->f:F

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float p1, p1

    const/high16 v0, 0x40000000    # 2.0f

    mul-float p1, p1, v0

    const/high16 v0, 0x43200000    # 160.0f

    div-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lu4/c;->b:F

    iput p1, p0, Lu4/c;->c:F

    iput p1, p0, Lu4/c;->d:F

    iput p1, p0, Lu4/c;->e:F

    new-instance p1, Landroid/text/TextPaint;

    invoke-direct {p1}, Landroid/text/TextPaint;-><init>()V

    iput-object p1, p0, Lu4/c;->h:Landroid/text/TextPaint;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setSubpixelText(Z)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lu4/c;->i:Landroid/graphics/Paint;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/Canvas;)V
    .registers 12

    iget-object v0, p0, Lu4/c;->C:Landroid/text/StaticLayout;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    iget v2, p0, Lu4/c;->D:I

    int-to-float v2, v2

    iget v3, p0, Lu4/c;->E:I

    int-to-float v3, v3

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    const/4 v2, 0x0

    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    iget-object v9, p0, Lu4/c;->i:Landroid/graphics/Paint;

    if-lez v3, :cond_35

    invoke-virtual {v9, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget v3, p0, Lu4/c;->F:I

    neg-int v3, v3

    int-to-float v5, v3

    invoke-virtual {v0}, Landroid/text/Layout;->getWidth()I

    move-result v3

    iget v4, p0, Lu4/c;->F:I

    add-int/2addr v3, v4

    int-to-float v7, v3

    invoke-virtual {v0}, Landroid/text/Layout;->getHeight()I

    move-result v3

    int-to-float v8, v3

    const/4 v6, 0x0

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_36

    :cond_35
    move-object v4, p1

    :goto_36
    iget p1, p0, Lu4/c;->t:I

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result p1

    if-lez p1, :cond_76

    iget p1, p0, Lu4/c;->t:I

    invoke-virtual {v9, p1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v0, v2}, Landroid/text/StaticLayout;->getLineTop(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v3

    const/4 v5, 0x0

    :goto_4d
    if-ge v5, v3, :cond_76

    invoke-virtual {v0, v5}, Landroid/text/Layout;->getLineLeft(I)F

    move-result v6

    iget v7, p0, Lu4/c;->F:I

    int-to-float v7, v7

    sub-float/2addr v6, v7

    iget-object v7, p0, Lu4/c;->a:Landroid/graphics/RectF;

    iput v6, v7, Landroid/graphics/RectF;->left:F

    invoke-virtual {v0, v5}, Landroid/text/Layout;->getLineRight(I)F

    move-result v6

    iget v8, p0, Lu4/c;->F:I

    int-to-float v8, v8

    add-float/2addr v6, v8

    iput v6, v7, Landroid/graphics/RectF;->right:F

    iput p1, v7, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v5}, Landroid/text/Layout;->getLineBottom(I)I

    move-result p1

    int-to-float p1, p1

    iput p1, v7, Landroid/graphics/RectF;->bottom:F

    iget v6, p0, Lu4/c;->b:F

    invoke-virtual {v4, v7, v6, v6, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_4d

    :cond_76
    iget p1, p0, Lu4/c;->v:I

    const/4 v3, 0x1

    iget-object v5, p0, Lu4/c;->h:Landroid/text/TextPaint;

    if-ne p1, v3, :cond_95

    sget-object p1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    iget p1, p0, Lu4/c;->c:F

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget p1, p0, Lu4/c;->u:I

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setColor(I)V

    sget-object p1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v0, v4}, Landroid/text/Layout;->draw(Landroid/graphics/Canvas;)V

    goto :goto_cf

    :cond_95
    const/4 v6, 0x2

    iget v7, p0, Lu4/c;->d:F

    if-ne p1, v6, :cond_a2

    iget p1, p0, Lu4/c;->e:F

    iget v3, p0, Lu4/c;->u:I

    invoke-virtual {v5, v7, p1, p1, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    goto :goto_cf

    :cond_a2
    const/4 v6, 0x3

    if-eq p1, v6, :cond_a8

    const/4 v8, 0x4

    if-ne p1, v8, :cond_cf

    :cond_a8
    if-ne p1, v6, :cond_ab

    goto :goto_ac

    :cond_ab
    const/4 v3, 0x0

    :goto_ac
    const/4 p1, -0x1

    if-eqz v3, :cond_b1

    const/4 v6, -0x1

    goto :goto_b3

    :cond_b1
    iget v6, p0, Lu4/c;->u:I

    :goto_b3
    if-eqz v3, :cond_b7

    iget p1, p0, Lu4/c;->u:I

    :cond_b7
    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v7, v3

    iget v8, p0, Lu4/c;->s:I

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    neg-float v8, v3

    invoke-virtual {v5, v7, v8, v8, v6}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    invoke-virtual {v0, v4}, Landroid/text/Layout;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {v5, v7, v3, v3, p1}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    :cond_cf
    :goto_cf
    iget p1, p0, Lu4/c;->s:I

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setColor(I)V

    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v0, v4}, Landroid/text/Layout;->draw(Landroid/graphics/Canvas;)V

    const/4 p1, 0x0

    invoke-virtual {v5, p1, p1, p1, v2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    invoke-virtual {v4, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method
