###### Class net.steamcrafted.materialiconlib.MaterialIconView (net.steamcrafted.materialiconlib.MaterialIconView)
.class public final Lnet/steamcrafted/materialiconlib/MaterialIconView;
.super Landroid/widget/ImageView;


# static fields
.field public static final synthetic e:I


# instance fields
.field public final a:Lcc/n;

.field public b:Ltd/a$a;

.field public c:Ljava/lang/Integer;

.field public d:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance p1, Lah/d0;

    const/16 v0, 0xf

    invoke-direct {p1, p0, v0}, Lah/d0;-><init>(Ljava/lang/Object;I)V

    new-instance v0, Lcc/n;

    invoke-direct {v0, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v0, p0, Lnet/steamcrafted/materialiconlib/MaterialIconView;->a:Lcc/n;

    const/4 p1, -0x1

    iput p1, p0, Lnet/steamcrafted/materialiconlib/MaterialIconView;->d:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance v0, Lah/d0;

    const/16 v1, 0xf

    invoke-direct {v0, p0, v1}, Lah/d0;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lnet/steamcrafted/materialiconlib/MaterialIconView;->a:Lcc/n;

    const/4 v0, -0x1

    iput v0, p0, Lnet/steamcrafted/materialiconlib/MaterialIconView;->d:I

    sget-object v1, Lgg/b;->a:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x0

    :try_start_1b
    invoke-virtual {p1, p2, p2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    if-ltz p2, :cond_28

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p2}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_28} :catch_28

    :catch_28
    :cond_28
    const/4 p2, 0x1

    const/high16 v1, -0x1000000

    :try_start_2b
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setColor(I)V
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_32} :catch_32

    :catch_32
    const/4 p2, 0x2

    :try_start_33
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    if-ltz p2, :cond_3c

    invoke-virtual {p0, p2}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setSizePx(I)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_3c} :catch_3c

    :catch_3c
    :cond_3c
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private final getMBuilder()Ltd/a;
    .registers 2

    iget-object v0, p0, Lnet/steamcrafted/materialiconlib/MaterialIconView;->a:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltd/a;

    return-object v0
.end method


# virtual methods
.method public final a()V
    .registers 2

    iget-object v0, p0, Lnet/steamcrafted/materialiconlib/MaterialIconView;->c:Ljava/lang/Integer;

    if-eqz v0, :cond_11

    invoke-direct {p0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->getMBuilder()Ltd/a;

    move-result-object v0

    invoke-virtual {v0}, Ltd/a;->a()Ltd/a$a;

    move-result-object v0

    iput-object v0, p0, Lnet/steamcrafted/materialiconlib/MaterialIconView;->b:Ltd/a$a;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_11
    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 5

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-eqz v0, :cond_4f

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-nez v0, :cond_d

    goto :goto_4f

    :cond_d
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    iget v2, p0, Lnet/steamcrafted/materialiconlib/MaterialIconView;->d:I

    if-ltz v2, :cond_1a

    goto :goto_1e

    :cond_1a
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    :goto_1e
    iget-object v0, p0, Lnet/steamcrafted/materialiconlib/MaterialIconView;->b:Ltd/a$a;

    if-nez v0, :cond_23

    goto :goto_2b

    :cond_23
    iget v0, v0, Ltd/a$a;->d:I

    invoke-static {v0, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-eq v0, v2, :cond_4c

    :goto_2b
    iget v0, p0, Lnet/steamcrafted/materialiconlib/MaterialIconView;->d:I

    const/4 v1, 0x0

    if-ltz v0, :cond_3e

    invoke-direct {p0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->getMBuilder()Ltd/a;

    move-result-object v0

    iget v2, p0, Lnet/steamcrafted/materialiconlib/MaterialIconView;->d:I

    iput v2, v0, Ltd/a;->d:I

    iget-object v0, v0, Ltd/a;->f:Landroid/graphics/Rect;

    invoke-virtual {v0, v1, v1, v2, v2}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_49

    :cond_3e
    invoke-direct {p0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->getMBuilder()Ltd/a;

    move-result-object v0

    iput v2, v0, Ltd/a;->d:I

    iget-object v0, v0, Ltd/a;->f:Landroid/graphics/Rect;

    invoke-virtual {v0, v1, v1, v2, v2}, Landroid/graphics/Rect;->set(IIII)V

    :goto_49
    invoke-virtual {p0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->a()V

    :cond_4c
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    :cond_4f
    :goto_4f
    return-void
.end method

.method public final onMeasure(II)V
    .registers 9

    iget-object v0, p0, Lnet/steamcrafted/materialiconlib/MaterialIconView;->b:Ltd/a$a;

    if-nez v0, :cond_5f

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-static {v1, v2, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    add-int/2addr v4, v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v5

    add-int/2addr v5, v3

    if-nez v1, :cond_36

    if-eqz v2, :cond_54

    :cond_36
    if-nez v1, :cond_3e

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    sub-int/2addr v0, v5

    goto :goto_54

    :cond_3e
    if-nez v2, :cond_46

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    sub-int/2addr v0, v4

    goto :goto_54

    :cond_46
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    sub-int/2addr v0, v5

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    sub-int/2addr v1, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    :cond_54
    :goto_54
    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    invoke-super {p0, p1, p2}, Landroid/widget/ImageView;->onMeasure(II)V

    invoke-virtual {p0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->a()V

    return-void

    :cond_5f
    invoke-super {p0, p1, p2}, Landroid/widget/ImageView;->onMeasure(II)V

    return-void
.end method

.method public final setColor(I)V
    .registers 3

    invoke-direct {p0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->getMBuilder()Ltd/a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ltd/a;->b(I)V

    invoke-virtual {p0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->a()V

    return-void
.end method

.method public final setColorResource(I)V
    .registers 4

    invoke-direct {p0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->getMBuilder()Ltd/a;

    move-result-object v0

    iget-object v1, v0, Ltd/a;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Ltd/a;->b(I)V

    invoke-virtual {p0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->a()V

    return-void
.end method

.method public final setIcon(Ljava/lang/Integer;)V
    .registers 3

    iput-object p1, p0, Lnet/steamcrafted/materialiconlib/MaterialIconView;->c:Ljava/lang/Integer;

    invoke-direct {p0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->getMBuilder()Ltd/a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ltd/a;->c(Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->a()V

    return-void
.end method

.method public final setSizeDp(I)V
    .registers 6

    invoke-direct {p0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->getMBuilder()Ltd/a;

    move-result-object v0

    iget-object v1, v0, Ltd/a;->a:Landroid/content/Context;

    int-to-float p1, p1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2, p1, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Ltd/a;->d:I

    iget-object v0, v0, Ltd/a;->f:Landroid/graphics/Rect;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v1}, Landroid/graphics/Rect;->set(IIII)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    invoke-static {v2, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lnet/steamcrafted/materialiconlib/MaterialIconView;->d:I

    invoke-virtual {p0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->a()V

    return-void
.end method

.method public final setSizePx(I)V
    .registers 4

    invoke-direct {p0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->getMBuilder()Ltd/a;

    move-result-object v0

    iput p1, v0, Ltd/a;->d:I

    iget-object v0, v0, Ltd/a;->f:Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, p1, p1}, Landroid/graphics/Rect;->set(IIII)V

    iput p1, p0, Lnet/steamcrafted/materialiconlib/MaterialIconView;->d:I

    invoke-virtual {p0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->a()V

    return-void
.end method

.method public final setSizeResource(I)V
    .registers 5

    invoke-direct {p0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->getMBuilder()Ltd/a;

    move-result-object v0

    iget-object v1, v0, Ltd/a;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Ltd/a;->d:I

    iget-object v0, v0, Ltd/a;->f:Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v1, v1}, Landroid/graphics/Rect;->set(IIII)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lnet/steamcrafted/materialiconlib/MaterialIconView;->d:I

    invoke-virtual {p0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->a()V

    return-void
.end method

.method public final setStyle(Landroid/graphics/Paint$Style;)V
    .registers 3

    invoke-direct {p0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->getMBuilder()Ltd/a;

    move-result-object v0

    iget-object v0, v0, Ltd/a;->c:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {p0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->a()V

    return-void
.end method
