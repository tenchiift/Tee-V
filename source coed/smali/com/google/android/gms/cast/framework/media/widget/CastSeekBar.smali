###### Class com.google.android.gms.cast.framework.media.widget.CastSeekBar (com.google.android.gms.cast.framework.media.widget.CastSeekBar)
.class public Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;
.super Landroid/view/View;


# static fields
.field public static final synthetic t:I


# instance fields
.field public a:Ln7/c;

.field public b:Z

.field public c:Ljava/lang/Integer;

.field public d:Ln7/b;

.field public e:Ljava/util/ArrayList;
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation
.end field

.field public f:Lcd/h0;

.field public final g:F

.field public final h:F

.field public final i:F

.field public final j:F

.field public final k:F

.field public final l:Landroid/graphics/Paint;

.field public final m:I

.field public final n:I

.field public final o:I

.field public final p:I

.field public q:[I

.field public r:Landroid/graphics/Point;

.field public s:Lcom/unity3d/scar/adapter/common/g;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 8
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->e:Ljava/util/ArrayList;

    new-instance p2, Ln7/d;

    invoke-direct {p2, p0}, Ln7/d;-><init>(Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    new-instance p2, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {p2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->l:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v2, 0x7f07007e

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    iput p2, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->g:F

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v2, 0x7f07007d

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    iput p2, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->h:F

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v2, 0x7f07007f

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p2, v2

    iput p2, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->i:F

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v3, 0x7f070080

    invoke-virtual {p2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    div-float/2addr p2, v2

    iput p2, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->j:F

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v2, 0x7f07007c

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    iput p2, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->k:F

    new-instance p2, Ln7/c;

    invoke-direct {p2}, Ln7/c;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a:Ln7/c;

    iput v1, p2, Ln7/c;->b:I

    const p2, 0x7f0400d9

    const v1, 0x7f14012a

    const/4 v2, 0x0

    sget-object v3, Lj7/e;->a:[I

    invoke-virtual {p1, v2, v3, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    const/16 v1, 0x12

    invoke-virtual {p2, v1, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    const/16 v2, 0x14

    invoke-virtual {p2, v2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    const/16 v3, 0x17

    invoke-virtual {p2, v3, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    invoke-virtual {p2, v0, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    iput v1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->m:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    iput v1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->n:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    iput v1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->o:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->p:I

    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/ArrayList;)V
    .registers 3
    .param p1    # Ljava/util/ArrayList;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->e:Ljava/util/ArrayList;

    invoke-static {v0, p1}, Lt7/f;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    if-nez p1, :cond_d

    const/4 p1, 0x0

    goto :goto_13

    :cond_d
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object p1, v0

    :goto_13
    iput-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->e:Ljava/util/ArrayList;

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public final b(I)I
    .registers 6

    int-to-double v0, p1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    sub-int/2addr p1, v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    sub-int/2addr p1, v2

    int-to-double v2, p1

    div-double/2addr v0, v2

    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a:Ln7/c;

    iget p1, p1, Ln7/c;->b:I

    int-to-double v2, p1

    mul-double v0, v0, v2

    double-to-int p1, v0

    return p1
.end method

.method public final c(Landroid/graphics/Canvas;IIIII)V
    .registers 9

    move v0, p6

    iget-object p6, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->l:Landroid/graphics/Paint;

    invoke-virtual {p6, v0}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float p4, p4

    int-to-float p5, p5

    int-to-float p2, p2

    div-float/2addr p2, p4

    mul-float p2, p2, p5

    move v0, p5

    iget p5, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->i:F

    move v1, p3

    neg-float p3, p5

    int-to-float v1, v1

    div-float/2addr v1, p4

    mul-float p4, v1, v0

    invoke-virtual/range {p1 .. p6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public final d(I)V
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a:Ln7/c;

    iget-boolean v1, v0, Ln7/c;->f:Z

    if-nez v1, :cond_7

    return-void

    :cond_7
    iget v1, v0, Ln7/c;->d:I

    iget v0, v0, Ln7/c;->e:I

    sget-object v2, Lo7/a;->a:Ljava/util/regex/Pattern;

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->c:Ljava/lang/Integer;

    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->f:Lcd/h0;

    if-eqz p1, :cond_27

    invoke-virtual {p0}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->getProgress()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcd/h0;->a(IZ)V

    :cond_27
    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->s:Lcom/unity3d/scar/adapter/common/g;

    if-nez p1, :cond_33

    new-instance p1, Lcom/unity3d/scar/adapter/common/g;

    invoke-direct {p1, p0}, Lcom/unity3d/scar/adapter/common/g;-><init>(Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;)V

    iput-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->s:Lcom/unity3d/scar/adapter/common/g;

    goto :goto_36

    :cond_33
    invoke-virtual {p0, p1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :goto_36
    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->s:Lcom/unity3d/scar/adapter/common/g;

    const-wide/16 v0, 0xc8

    invoke-virtual {p0, p1, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public final e()V
    .registers 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->b:Z

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->f:Lcd/h0;

    if-eqz v0, :cond_22

    iget-object v0, v0, Lcd/h0;->a:Ljava/lang/Object;

    check-cast v0, Lm7/b;

    iget-object v0, v0, Lm7/b;->d:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/cast/w;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/cast/w;->f(Z)V

    goto :goto_11

    :cond_22
    return-void
.end method

.method public getMaxProgress()I
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a:Ln7/c;

    iget v0, v0, Ln7/c;->b:I

    return v0
.end method

.method public getProgress()I
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->c:Ljava/lang/Integer;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_9
    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a:Ln7/c;

    iget v0, v0, Ln7/c;->a:I

    return v0
.end method

.method public final onDetachedFromWindow()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->s:Lcom/unity3d/scar/adapter/common/g;

    if-eqz v0, :cond_7

    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_7
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 17
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    move-object/from16 v1, p1

    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v7

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v8, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->d:Ln7/b;

    const/4 v9, 0x0

    if-nez v8, :cond_1ab

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v0, v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    sub-int v5, v0, v2

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    invoke-virtual {p0}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->getProgress()I

    move-result v8

    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v10

    sub-int/2addr v0, v2

    sub-int/2addr v0, v3

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    invoke-virtual {v1, v9, v0}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a:Ln7/c;

    iget-boolean v2, v0, Ln7/c;->f:Z

    const/4 v11, 0x0

    if-eqz v2, :cond_90

    iget v3, v0, Ln7/c;->d:I

    if-lez v3, :cond_57

    iget v4, v0, Ln7/c;->b:I

    iget v6, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->o:I

    const/4 v2, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->c(Landroid/graphics/Canvas;IIIII)V

    :cond_57
    iget-object v1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a:Ln7/c;

    iget v2, v1, Ln7/c;->d:I

    if-le v8, v2, :cond_6a

    iget v4, v1, Ln7/c;->b:I

    iget v6, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->m:I

    move-object v0, p0

    move-object/from16 v1, p1

    move v3, v8

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->c(Landroid/graphics/Canvas;IIIII)V

    move v2, v3

    goto :goto_6b

    :cond_6a
    move v2, v8

    :goto_6b
    iget-object v1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a:Ln7/c;

    iget v3, v1, Ln7/c;->e:I

    if-le v3, v2, :cond_7b

    iget v4, v1, Ln7/c;->b:I

    iget v6, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->n:I

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->c(Landroid/graphics/Canvas;IIIII)V

    :cond_7b
    iget-object v1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a:Ln7/c;

    iget v3, v1, Ln7/c;->b:I

    iget v2, v1, Ln7/c;->e:I

    if-le v3, v2, :cond_8d

    iget v6, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->o:I

    move v4, v3

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->c(Landroid/graphics/Canvas;IIIII)V

    goto :goto_ca

    :cond_8d
    move-object/from16 v1, p1

    goto :goto_ca

    :cond_90
    iget v0, v0, Ln7/c;->c:I

    invoke-static {v0, v11}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-lez v2, :cond_a7

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a:Ln7/c;

    iget v4, v0, Ln7/c;->b:I

    iget v6, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->o:I

    move v3, v2

    const/4 v2, 0x0

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->c(Landroid/graphics/Canvas;IIIII)V

    goto :goto_a8

    :cond_a7
    move v3, v2

    :goto_a8
    if-le v8, v3, :cond_ba

    iget-object v1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a:Ln7/c;

    iget v4, v1, Ln7/c;->b:I

    iget v6, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->m:I

    move-object v0, p0

    move-object/from16 v1, p1

    move v2, v3

    move v3, v8

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->c(Landroid/graphics/Canvas;IIIII)V

    move v2, v3

    goto :goto_bb

    :cond_ba
    move v2, v8

    :goto_bb
    iget-object v1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a:Ln7/c;

    iget v3, v1, Ln7/c;->b:I

    if-le v3, v2, :cond_8d

    iget v6, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->o:I

    move v4, v3

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->c(Landroid/graphics/Canvas;IIIII)V

    :goto_ca
    invoke-virtual {v1, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    iget-object v8, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->e:Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->l:Landroid/graphics/Paint;

    if-eqz v8, :cond_15d

    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_db

    goto/16 :goto_15d

    :cond_db
    iget v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->p:I

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v0, v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    sub-int v10, v0, v2

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v12

    sub-int/2addr v0, v2

    sub-int/2addr v0, v3

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    invoke-virtual {v1, v9, v0}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v9

    :cond_10b
    :goto_10b
    if-ge v11, v9, :cond_15a

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 v11, v11, 0x1

    check-cast v0, Ln7/a;

    if-eqz v0, :cond_10b

    iget v2, v0, Ln7/a;->a:I

    iget-object v3, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a:Ln7/c;

    iget v3, v3, Ln7/c;->b:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget-boolean v3, v0, Ln7/a;->c:Z

    if-eqz v3, :cond_128

    iget v0, v0, Ln7/a;->b:I

    goto :goto_129

    :cond_128
    const/4 v0, 0x1

    :goto_129
    int-to-float v3, v10

    iget-object v4, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a:Ln7/c;

    iget v4, v4, Ln7/c;->b:I

    int-to-float v4, v4

    int-to-float v13, v2

    mul-float v13, v13, v3

    div-float/2addr v13, v4

    add-int/2addr v2, v0

    int-to-float v0, v2

    mul-float v0, v0, v3

    div-float/2addr v0, v4

    sub-float v2, v0, v13

    iget v4, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->k:F

    cmpg-float v2, v2, v4

    if-gez v2, :cond_142

    add-float v0, v13, v4

    :cond_142
    cmpl-float v2, v0, v3

    if-lez v2, :cond_147

    goto :goto_148

    :cond_147
    move v3, v0

    :goto_148
    sub-float v0, v3, v13

    cmpg-float v0, v0, v4

    if-gez v0, :cond_150

    sub-float v13, v3, v4

    :cond_150
    iget v4, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->i:F

    neg-float v2, v4

    move-object v0, v1

    move v1, v13

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move-object v1, v0

    goto :goto_10b

    :cond_15a
    invoke-virtual {v1, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_15d
    :goto_15d
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1ec

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a:Ln7/c;

    iget-boolean v0, v0, Ln7/c;->f:Z

    if-eqz v0, :cond_1ec

    iget v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->m:I

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v8

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v9

    invoke-virtual {p0}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->getProgress()I

    move-result v10

    iget-object v11, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a:Ln7/c;

    iget v11, v11, Ln7/c;->b:I

    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v12

    int-to-double v13, v10

    int-to-double v10, v11

    div-double/2addr v13, v10

    sub-int/2addr v0, v2

    sub-int/2addr v0, v3

    int-to-double v2, v0

    mul-double v13, v13, v2

    double-to-int v0, v13

    int-to-float v0, v0

    sub-int/2addr v4, v8

    sub-int/2addr v4, v9

    int-to-float v2, v4

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget v3, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->j:F

    invoke-virtual {v1, v0, v2, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v1, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_1ec

    :cond_1ab
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v0, v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    sub-int v5, v0, v2

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v10

    sub-int/2addr v0, v2

    sub-int/2addr v0, v3

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    invoke-virtual {v1, v9, v0}, Landroid/graphics/Canvas;->translate(FF)V

    iget v3, v8, Ln7/b;->a:I

    iget v4, v8, Ln7/b;->b:I

    iget v6, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->p:I

    const/4 v2, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->c(Landroid/graphics/Canvas;IIIII)V

    iget v2, v8, Ln7/b;->a:I

    iget v3, v8, Ln7/b;->b:I

    iget v6, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->o:I

    move v4, v3

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->c(Landroid/graphics/Canvas;IIIII)V

    invoke-virtual {v1, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_1ec
    :goto_1ec
    invoke-virtual {v1, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method public final declared-synchronized onMeasure(II)V
    .registers 9

    monitor-enter p0

    :try_start_1
    iget v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->g:F

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    iget v3, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->h:F

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v5

    int-to-float v1, v1

    add-float/2addr v0, v1

    int-to-float v1, v2

    add-float/2addr v0, v1

    float-to-int v0, v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/view/View;->resolveSizeAndState(III)I

    move-result p1

    int-to-float v0, v4

    add-float/2addr v3, v0

    int-to-float v0, v5

    add-float/2addr v3, v0

    float-to-int v0, v3

    invoke-static {v0, p2, v1}, Landroid/view/View;->resolveSizeAndState(III)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V
    :try_end_2b
    .catchall {:try_start_1 .. :try_end_2b} :catchall_2d

    monitor-exit p0

    return-void

    :catchall_2d
    move-exception p1

    :try_start_2e
    monitor-exit p0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_2d

    throw p1
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 9
    .param p1    # Landroid/view/MotionEvent;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_9e

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a:Ln7/c;

    iget-boolean v0, v0, Ln7/c;->f:Z

    if-nez v0, :cond_f

    goto/16 :goto_9e

    :cond_f
    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->r:Landroid/graphics/Point;

    if-nez v0, :cond_1a

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->r:Landroid/graphics/Point;

    :cond_1a
    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->q:[I

    const/4 v2, 0x2

    if-nez v0, :cond_23

    new-array v0, v2, [I

    iput-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->q:[I

    :cond_23
    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->q:[I

    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->r:Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    float-to-int v3, v3

    iget-object v4, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->q:[I

    aget v4, v4, v1

    sub-int/2addr v3, v4

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v4

    float-to-int v4, v4

    iget-object v5, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->q:[I

    const/4 v6, 0x1

    aget v5, v5, v6

    sub-int/2addr v4, v5

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Point;->set(II)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_8f

    if-eq p1, v6, :cond_7a

    if-eq p1, v2, :cond_6e

    const/4 v0, 0x3

    if-eq p1, v0, :cond_55

    goto :goto_9e

    :cond_55
    iput-boolean v1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->b:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->c:Ljava/lang/Integer;

    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->f:Lcd/h0;

    if-eqz p1, :cond_6a

    invoke-virtual {p0}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->getProgress()I

    move-result v0

    invoke-virtual {p1, v0, v6}, Lcd/h0;->a(IZ)V

    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->f:Lcd/h0;

    invoke-virtual {p1, p0}, Lcd/h0;->b(Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;)V

    :cond_6a
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return v6

    :cond_6e
    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->r:Landroid/graphics/Point;

    iget p1, p1, Landroid/graphics/Point;->x:I

    invoke-virtual {p0, p1}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->b(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->d(I)V

    return v6

    :cond_7a
    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->r:Landroid/graphics/Point;

    iget p1, p1, Landroid/graphics/Point;->x:I

    invoke-virtual {p0, p1}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->b(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->d(I)V

    iput-boolean v1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->b:Z

    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->f:Lcd/h0;

    if-eqz p1, :cond_8e

    invoke-virtual {p1, p0}, Lcd/h0;->b(Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;)V

    :cond_8e
    return v6

    :cond_8f
    invoke-virtual {p0}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->e()V

    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->r:Landroid/graphics/Point;

    iget p1, p1, Landroid/graphics/Point;->x:I

    invoke-virtual {p0, p1}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->b(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->d(I)V

    return v6

    :cond_9e
    :goto_9e
    return v1
.end method
