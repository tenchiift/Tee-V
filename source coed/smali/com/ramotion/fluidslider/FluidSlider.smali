###### Class com.ramotion.fluidslider.FluidSlider (com.ramotion.fluidslider.FluidSlider)
.class public final Lcom/ramotion/fluidslider/FluidSlider;
.super Landroid/view/View;


# instance fields
.field public A:I

.field public B:I

.field public C:Ljava/lang/String;

.field public D:Ljava/lang/String;

.field public E:Ljava/lang/String;

.field public F:F

.field public G:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "-",
            "Ljava/lang/Float;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public H:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public I:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final a:F

.field public final b:I

.field public final c:I

.field public final d:F

.field public final e:F

.field public final f:F

.field public final g:F

.field public final h:F

.field public final i:F

.field public final j:F

.field public final k:F

.field public final l:F

.field public final m:F

.field public final n:Landroid/graphics/RectF;

.field public final o:Landroid/graphics/RectF;

.field public final p:Landroid/graphics/RectF;

.field public final q:Landroid/graphics/RectF;

.field public final r:Landroid/graphics/RectF;

.field public final s:Landroid/graphics/Rect;

.field public final t:Landroid/graphics/Path;

.field public final u:Landroid/graphics/Paint;

.field public final v:Landroid/graphics/Paint;

.field public final w:Landroid/graphics/Paint;

.field public x:F

.field public y:Ljava/lang/Float;

.field public z:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 19

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    const/4 v2, 0x0

    move-object/from16 v3, p1

    invoke-direct {v1, v3, v0, v2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    iput-object v4, v1, Lcom/ramotion/fluidslider/FluidSlider;->n:Landroid/graphics/RectF;

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    iput-object v4, v1, Lcom/ramotion/fluidslider/FluidSlider;->o:Landroid/graphics/RectF;

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    iput-object v4, v1, Lcom/ramotion/fluidslider/FluidSlider;->p:Landroid/graphics/RectF;

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    iput-object v4, v1, Lcom/ramotion/fluidslider/FluidSlider;->q:Landroid/graphics/RectF;

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    iput-object v4, v1, Lcom/ramotion/fluidslider/FluidSlider;->r:Landroid/graphics/RectF;

    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    iput-object v4, v1, Lcom/ramotion/fluidslider/FluidSlider;->s:Landroid/graphics/Rect;

    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    iput-object v4, v1, Lcom/ramotion/fluidslider/FluidSlider;->t:Landroid/graphics/Path;

    const/16 v4, 0x190

    int-to-long v5, v4

    iput-wide v5, v1, Lcom/ramotion/fluidslider/FluidSlider;->z:J

    const/high16 v5, -0x1000000

    iput v5, v1, Lcom/ramotion/fluidslider/FluidSlider;->A:I

    const/4 v6, -0x1

    iput v6, v1, Lcom/ramotion/fluidslider/FluidSlider;->B:I

    const-string v7, "0"

    iput-object v7, v1, Lcom/ramotion/fluidslider/FluidSlider;->D:Ljava/lang/String;

    const-string v7, "100"

    iput-object v7, v1, Lcom/ramotion/fluidslider/FluidSlider;->E:Ljava/lang/String;

    const/high16 v7, 0x3f000000    # 0.5f

    iput v7, v1, Lcom/ramotion/fluidslider/FluidSlider;->F:F

    new-instance v8, Lcom/ramotion/fluidslider/FluidSlider$a;

    invoke-direct {v8, v1}, Lcom/ramotion/fluidslider/FluidSlider$a;-><init>(Lcom/ramotion/fluidslider/FluidSlider;)V

    invoke-virtual {v1, v8}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    new-instance v8, Landroid/graphics/Paint;

    const/4 v9, 0x1

    invoke-direct {v8, v9}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v8, v1, Lcom/ramotion/fluidslider/FluidSlider;->u:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8, v9}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v8, v1, Lcom/ramotion/fluidslider/FluidSlider;->v:Landroid/graphics/Paint;

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8, v9}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v8, v1, Lcom/ramotion/fluidslider/FluidSlider;->w:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->density:F

    const/16 v11, 0x8

    const/4 v12, 0x4

    const/4 v13, 0x2

    const/16 v14, 0xc

    const v15, -0x9e9719

    if-eqz v0, :cond_10b

    invoke-virtual {v3}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    sget-object v10, Lya/d;->a:[I

    invoke-virtual {v3, v0, v10, v2, v2}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v3

    :try_start_98
    invoke-virtual {v3, v2, v15}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/ramotion/fluidslider/FluidSlider;->setColorBar(I)V

    invoke-virtual {v3, v13, v6}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/ramotion/fluidslider/FluidSlider;->setColorBubble(I)V

    invoke-virtual {v3, v9, v6}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, v1, Lcom/ramotion/fluidslider/FluidSlider;->B:I

    const/4 v0, 0x3

    invoke-virtual {v3, v0, v5}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, v1, Lcom/ramotion/fluidslider/FluidSlider;->A:I

    const/4 v0, 0x6

    invoke-virtual {v3, v0, v7}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v5, 0x0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {v1, v0}, Lcom/ramotion/fluidslider/FluidSlider;->setPosition(F)V

    int-to-float v0, v14

    mul-float v0, v0, v8

    const/16 v5, 0x9

    invoke-virtual {v3, v5, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    invoke-virtual {v1, v0}, Lcom/ramotion/fluidslider/FluidSlider;->setTextSize(F)V

    invoke-virtual {v3, v12, v4}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    int-to-long v4, v0

    invoke-virtual {v1, v4, v5}, Lcom/ramotion/fluidslider/FluidSlider;->setDuration(J)V

    invoke-virtual {v3, v11}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e9

    iput-object v0, v1, Lcom/ramotion/fluidslider/FluidSlider;->D:Ljava/lang/String;

    goto :goto_e9

    :catchall_e7
    move-exception v0

    goto :goto_107

    :cond_e9
    :goto_e9
    const/4 v0, 0x5

    invoke-virtual {v3, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f2

    iput-object v0, v1, Lcom/ramotion/fluidslider/FluidSlider;->E:Ljava/lang/String;

    :cond_f2
    const/4 v0, 0x7

    invoke-virtual {v3, v0, v9}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    if-ne v0, v9, :cond_fc

    const/16 v10, 0x38

    goto :goto_fe

    :cond_fc
    const/16 v10, 0x28

    :goto_fe
    int-to-float v0, v10

    mul-float v0, v0, v8

    iput v0, v1, Lcom/ramotion/fluidslider/FluidSlider;->a:F
    :try_end_103
    .catchall {:try_start_98 .. :try_end_103} :catchall_e7

    invoke-virtual {v3}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_11e

    :goto_107
    invoke-virtual {v3}, Landroid/content/res/TypedArray;->recycle()V

    throw v0

    :cond_10b
    invoke-virtual {v1, v15}, Lcom/ramotion/fluidslider/FluidSlider;->setColorBar(I)V

    invoke-virtual {v1, v6}, Lcom/ramotion/fluidslider/FluidSlider;->setColorBubble(I)V

    int-to-float v0, v14

    mul-float v0, v0, v8

    invoke-virtual {v1, v0}, Lcom/ramotion/fluidslider/FluidSlider;->setTextSize(F)V

    const/16 v0, 0x38

    int-to-float v0, v0

    mul-float v0, v0, v8

    iput v0, v1, Lcom/ramotion/fluidslider/FluidSlider;->a:F

    :goto_11e
    iget v0, v1, Lcom/ramotion/fluidslider/FluidSlider;->a:F

    int-to-float v3, v12

    mul-float v3, v3, v0

    float-to-int v3, v3

    iput v3, v1, Lcom/ramotion/fluidslider/FluidSlider;->b:I

    const/high16 v3, 0x40200000    # 2.5f

    mul-float v3, v3, v0

    float-to-int v3, v3

    iput v3, v1, Lcom/ramotion/fluidslider/FluidSlider;->c:I

    int-to-float v3, v9

    mul-float v3, v3, v0

    iput v3, v1, Lcom/ramotion/fluidslider/FluidSlider;->d:F

    const/high16 v4, 0x41c80000    # 25.0f

    mul-float v4, v4, v0

    iput v4, v1, Lcom/ramotion/fluidslider/FluidSlider;->e:F

    iput v3, v1, Lcom/ramotion/fluidslider/FluidSlider;->f:F

    const/16 v3, 0xa

    int-to-float v3, v3

    mul-float v3, v3, v8

    sub-float v3, v0, v3

    iput v3, v1, Lcom/ramotion/fluidslider/FluidSlider;->g:F

    const/high16 v3, 0x41700000    # 15.0f

    mul-float v3, v3, v0

    iput v3, v1, Lcom/ramotion/fluidslider/FluidSlider;->h:F

    const v3, 0x3f8ccccd    # 1.1f

    mul-float v3, v3, v0

    iput v3, v1, Lcom/ramotion/fluidslider/FluidSlider;->i:F

    const/high16 v3, 0x3fc00000    # 1.5f

    mul-float v0, v0, v3

    iput v0, v1, Lcom/ramotion/fluidslider/FluidSlider;->k:F

    int-to-float v0, v13

    mul-float v0, v0, v8

    iput v0, v1, Lcom/ramotion/fluidslider/FluidSlider;->l:F

    int-to-float v0, v2

    mul-float v0, v0, v8

    iput v0, v1, Lcom/ramotion/fluidslider/FluidSlider;->m:F

    int-to-float v0, v11

    mul-float v0, v0, v8

    iput v0, v1, Lcom/ramotion/fluidslider/FluidSlider;->j:F

    return-void
.end method

.method public static a(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;Landroid/graphics/Paint$Align;IFLandroid/graphics/RectF;Landroid/graphics/Rect;)V
    .registers 15

    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 p4, 0x0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, p2, p4, v0, p7}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    sget-object p4, Lya/a;->a:[I

    invoke-virtual {p3}, Ljava/lang/Enum;->ordinal()I

    move-result p3

    aget p3, p4, p3

    const/4 p4, 0x1

    if-eq p3, p4, :cond_23

    const/4 p4, 0x2

    if-eq p3, p4, :cond_2b

    const/4 p4, 0x3

    if-ne p3, p4, :cond_25

    iget p3, p6, Landroid/graphics/RectF;->right:F

    sub-float p5, p3, p5

    :cond_23
    :goto_23
    move v4, p5

    goto :goto_30

    :cond_25
    new-instance p0, Lcc/h;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_2b
    invoke-virtual {p6}, Landroid/graphics/RectF;->centerX()F

    move-result p5

    goto :goto_23

    :goto_30
    invoke-virtual {p6}, Landroid/graphics/RectF;->centerY()F

    move-result p3

    invoke-virtual {p7}, Landroid/graphics/Rect;->height()I

    move-result p4

    int-to-float p4, p4

    const/high16 p5, 0x40000000    # 2.0f

    div-float/2addr p4, p5

    add-float/2addr p4, p3

    iget p3, p7, Landroid/graphics/Rect;->bottom:I

    int-to-float p3, p3

    sub-float v5, p4, p3

    const/4 v2, 0x0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    move-object v0, p0

    move-object v6, p1

    move-object v1, p2

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public static b(FF)Lcc/j;
    .registers 6

    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float p0, v2

    mul-float p0, p0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float v0, v0, p1

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    new-instance v0, Lcc/j;

    invoke-direct {v0, p0, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public final getBeginTrackingListener()Lpc/a;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->H:Lpc/a;

    return-object v0
.end method

.method public final getBubbleText()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->C:Ljava/lang/String;

    return-object v0
.end method

.method public final getColorBar()I
    .registers 2

    iget-object v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->u:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    return v0
.end method

.method public final getColorBarText()I
    .registers 2

    iget v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->B:I

    return v0
.end method

.method public final getColorBubble()I
    .registers 2

    iget-object v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->v:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    return v0
.end method

.method public final getColorBubbleText()I
    .registers 2

    iget v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->A:I

    return v0
.end method

.method public final getDuration()J
    .registers 3

    iget-wide v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->z:J

    return-wide v0
.end method

.method public final getEndText()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->E:Ljava/lang/String;

    return-object v0
.end method

.method public final getEndTrackingListener()Lpc/a;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->I:Lpc/a;

    return-object v0
.end method

.method public final getPosition()F
    .registers 2

    iget v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->F:F

    return v0
.end method

.method public final getPositionListener()Lpc/l;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lpc/l<",
            "Ljava/lang/Float;",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->G:Lpc/l;

    return-object v0
.end method

.method public final getStartText()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->D:Ljava/lang/String;

    return-object v0
.end method

.method public final getTextSize()F
    .registers 2

    iget-object v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->w:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    return v0
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 35

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v7, v0, Lcom/ramotion/fluidslider/FluidSlider;->n:Landroid/graphics/RectF;

    iget v9, v0, Lcom/ramotion/fluidslider/FluidSlider;->l:F

    iget-object v10, v0, Lcom/ramotion/fluidslider/FluidSlider;->u:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v9, v9, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v3, v0, Lcom/ramotion/fluidslider/FluidSlider;->D:Ljava/lang/String;

    iget-object v2, v0, Lcom/ramotion/fluidslider/FluidSlider;->w:Landroid/graphics/Paint;

    if-eqz v3, :cond_21

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    iget v5, v0, Lcom/ramotion/fluidslider/FluidSlider;->B:I

    iget v6, v0, Lcom/ramotion/fluidslider/FluidSlider;->j:F

    iget-object v8, v0, Lcom/ramotion/fluidslider/FluidSlider;->s:Landroid/graphics/Rect;

    invoke-static/range {v1 .. v8}, Lcom/ramotion/fluidslider/FluidSlider;->a(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;Landroid/graphics/Paint$Align;IFLandroid/graphics/RectF;Landroid/graphics/Rect;)V

    :cond_21
    iget-object v3, v0, Lcom/ramotion/fluidslider/FluidSlider;->E:Ljava/lang/String;

    if-eqz v3, :cond_33

    sget-object v4, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    iget v5, v0, Lcom/ramotion/fluidslider/FluidSlider;->B:I

    iget v6, v0, Lcom/ramotion/fluidslider/FluidSlider;->j:F

    iget-object v8, v0, Lcom/ramotion/fluidslider/FluidSlider;->s:Landroid/graphics/Rect;

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v8}, Lcom/ramotion/fluidslider/FluidSlider;->a(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;Landroid/graphics/Paint$Align;IFLandroid/graphics/RectF;Landroid/graphics/Rect;)V

    goto :goto_35

    :cond_33
    move-object/from16 v1, p1

    :goto_35
    const/4 v3, 0x2

    int-to-float v4, v3

    iget v5, v0, Lcom/ramotion/fluidslider/FluidSlider;->f:F

    div-float/2addr v5, v4

    iget v6, v0, Lcom/ramotion/fluidslider/FluidSlider;->m:F

    add-float/2addr v5, v6

    iget v6, v0, Lcom/ramotion/fluidslider/FluidSlider;->x:F

    iget v8, v0, Lcom/ramotion/fluidslider/FluidSlider;->F:F

    mul-float v6, v6, v8

    add-float/2addr v6, v5

    const/4 v5, 0x4

    new-array v8, v5, [Landroid/graphics/RectF;

    const/4 v11, 0x0

    iget-object v12, v0, Lcom/ramotion/fluidslider/FluidSlider;->q:Landroid/graphics/RectF;

    aput-object v12, v8, v11

    const/4 v12, 0x1

    iget-object v13, v0, Lcom/ramotion/fluidslider/FluidSlider;->o:Landroid/graphics/RectF;

    aput-object v13, v8, v12

    iget-object v14, v0, Lcom/ramotion/fluidslider/FluidSlider;->p:Landroid/graphics/RectF;

    aput-object v14, v8, v3

    const/16 v16, 0x3

    iget-object v15, v0, Lcom/ramotion/fluidslider/FluidSlider;->r:Landroid/graphics/RectF;

    aput-object v15, v8, v16

    const/4 v12, 0x0

    const/16 v16, 0x1

    :goto_5e
    const/high16 v17, 0x40000000    # 2.0f

    if-ge v12, v5, :cond_79

    aget-object v5, v8, v12

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v19

    div-float v19, v19, v17

    const/16 v20, 0x0

    sub-float v11, v6, v19

    iget v3, v5, Landroid/graphics/RectF;->top:F

    invoke-virtual {v5, v11, v3}, Landroid/graphics/RectF;->offsetTo(FF)V

    add-int/lit8 v12, v12, 0x1

    const/4 v3, 0x2

    const/4 v5, 0x4

    const/4 v11, 0x0

    goto :goto_5e

    :cond_79
    const/16 v20, 0x0

    iget v3, v7, Landroid/graphics/RectF;->top:F

    invoke-virtual {v14}, Landroid/graphics/RectF;->width()F

    move-result v5

    div-float v5, v5, v17

    invoke-virtual {v13}, Landroid/graphics/RectF;->width()F

    move-result v6

    div-float v6, v6, v17

    const/4 v7, 0x0

    cmpg-float v8, v5, v7

    if-eqz v8, :cond_92

    cmpg-float v8, v6, v7

    if-nez v8, :cond_96

    :cond_92
    :goto_92
    move-object/from16 v22, v2

    goto/16 :goto_4d6

    :cond_96
    invoke-virtual {v14}, Landroid/graphics/RectF;->centerX()F

    move-result v8

    invoke-virtual {v14}, Landroid/graphics/RectF;->centerY()F

    move-result v11

    invoke-virtual {v13}, Landroid/graphics/RectF;->centerX()F

    move-result v12

    invoke-virtual {v13}, Landroid/graphics/RectF;->centerY()F

    move-result v17

    sub-float/2addr v8, v12

    sub-float v11, v11, v17

    mul-float v8, v8, v8

    mul-float v11, v11, v11

    add-float/2addr v11, v8

    float-to-double v11, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v11

    double-to-float v8, v11

    iget v11, v0, Lcom/ramotion/fluidslider/FluidSlider;->h:F

    cmpl-float v11, v8, v11

    if-gtz v11, :cond_92

    sub-float v11, v5, v6

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v12

    cmpg-float v12, v8, v12

    if-gtz v12, :cond_c5

    goto :goto_92

    :cond_c5
    iget v12, v13, Landroid/graphics/RectF;->top:F

    sub-float v12, v3, v12

    invoke-static {v7, v12}, Ljava/lang/Math;->max(FF)F

    move-result v12

    iget v7, v0, Lcom/ramotion/fluidslider/FluidSlider;->i:F

    div-float/2addr v12, v7

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7, v12}, Ljava/lang/Math;->min(FF)F

    move-result v12

    add-float v18, v5, v6

    cmpg-float v21, v8, v18

    if-gez v21, :cond_109

    mul-float v17, v5, v5

    mul-float v21, v8, v8

    add-float v22, v17, v21

    mul-float v23, v6, v6

    sub-float v22, v22, v23

    mul-float v24, v4, v5

    mul-float v24, v24, v8

    div-float v7, v22, v24

    move-object/from16 v22, v2

    move/from16 v24, v3

    float-to-double v2, v7

    invoke-static {v2, v3}, Ljava/lang/Math;->acos(D)D

    move-result-wide v2

    double-to-float v7, v2

    add-float v23, v23, v21

    sub-float v23, v23, v17

    mul-float v2, v4, v6

    mul-float v2, v2, v8

    div-float v2, v23, v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->acos(D)D

    move-result-wide v2

    double-to-float v2, v2

    move/from16 v17, v2

    goto :goto_110

    :cond_109
    move-object/from16 v22, v2

    move/from16 v24, v3

    const/4 v7, 0x0

    const/16 v17, 0x0

    :goto_110
    invoke-virtual {v13}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {v14}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-virtual {v13}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    invoke-virtual {v14}, Landroid/graphics/RectF;->centerY()F

    move-result v21

    sub-float v3, v3, v21

    const v21, 0x3e19999a    # 0.15f

    mul-float v21, v21, v12

    const/high16 v23, 0x3e800000    # 0.25f

    move/from16 v26, v4

    sub-float v4, v23, v21

    move/from16 v23, v7

    move/from16 v21, v8

    const-wide v7, 0x400921fb54442d18L    # Math.PI

    double-to-float v7, v7

    move/from16 v27, v7

    float-to-double v7, v3

    float-to-double v2, v2

    invoke-static {v7, v8, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    double-to-float v2, v2

    div-float v11, v11, v21

    float-to-double v7, v11

    invoke-static {v7, v8}, Ljava/lang/Math;->acos(D)D

    move-result-wide v7

    double-to-float v3, v7

    add-float v7, v2, v23

    sub-float v8, v3, v23

    mul-float v8, v8, v4

    add-float/2addr v7, v8

    sub-float v11, v2, v23

    sub-float/2addr v11, v8

    add-float v8, v2, v27

    sub-float v8, v8, v17

    sub-float v23, v27, v17

    sub-float v23, v23, v3

    const v3, 0x3ecccccd    # 0.4f

    mul-float v23, v23, v3

    sub-float v8, v8, v23

    sub-float v2, v2, v27

    add-float v2, v2, v17

    add-float v2, v2, v23

    invoke-static {v7, v5}, Lcom/ramotion/fluidslider/FluidSlider;->b(FF)Lcc/j;

    move-result-object v3

    move/from16 v23, v7

    iget-object v7, v3, Lcc/j;->a:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    invoke-virtual {v14}, Landroid/graphics/RectF;->centerX()F

    move-result v28

    add-float v28, v28, v7

    invoke-static/range {v28 .. v28}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    iget-object v3, v3, Lcc/j;->b:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-virtual {v14}, Landroid/graphics/RectF;->centerY()F

    move-result v28

    add-float v28, v28, v3

    invoke-static/range {v28 .. v28}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    move-object/from16 v28, v3

    move-object/from16 v29, v7

    const/4 v3, 0x2

    new-array v7, v3, [Ljava/lang/Object;

    aput-object v29, v7, v20

    aput-object v28, v7, v16

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-static {v11, v5}, Lcom/ramotion/fluidslider/FluidSlider;->b(FF)Lcc/j;

    move-result-object v7

    move/from16 v28, v5

    iget-object v5, v7, Lcc/j;->a:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    invoke-virtual {v14}, Landroid/graphics/RectF;->centerX()F

    move-result v29

    add-float v29, v29, v5

    invoke-static/range {v29 .. v29}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    iget-object v7, v7, Lcc/j;->b:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    invoke-virtual {v14}, Landroid/graphics/RectF;->centerY()F

    move-result v14

    add-float/2addr v14, v7

    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    move-object/from16 v29, v5

    const/4 v14, 0x2

    new-array v5, v14, [Ljava/lang/Object;

    aput-object v29, v5, v20

    aput-object v7, v5, v16

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-static {v8, v6}, Lcom/ramotion/fluidslider/FluidSlider;->b(FF)Lcc/j;

    move-result-object v7

    iget-object v14, v7, Lcc/j;->a:Ljava/lang/Object;

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->floatValue()F

    move-result v14

    invoke-virtual {v13}, Landroid/graphics/RectF;->centerX()F

    move-result v29

    add-float v29, v29, v14

    invoke-static/range {v29 .. v29}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    iget-object v7, v7, Lcc/j;->b:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    invoke-virtual {v13}, Landroid/graphics/RectF;->centerY()F

    move-result v29

    add-float v29, v29, v7

    invoke-static/range {v29 .. v29}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    move-object/from16 v29, v7

    move/from16 v30, v8

    const/4 v7, 0x2

    new-array v8, v7, [Ljava/lang/Object;

    aput-object v14, v8, v20

    aput-object v29, v8, v16

    invoke-static {v8}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-static {v2, v6}, Lcom/ramotion/fluidslider/FluidSlider;->b(FF)Lcc/j;

    move-result-object v8

    iget-object v14, v8, Lcc/j;->a:Ljava/lang/Object;

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->floatValue()F

    move-result v14

    invoke-virtual {v13}, Landroid/graphics/RectF;->centerX()F

    move-result v29

    add-float v29, v29, v14

    invoke-static/range {v29 .. v29}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    iget-object v8, v8, Lcc/j;->b:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    invoke-virtual {v13}, Landroid/graphics/RectF;->centerY()F

    move-result v29

    add-float v29, v29, v8

    invoke-static/range {v29 .. v29}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    move/from16 v29, v2

    move/from16 v31, v6

    const/4 v2, 0x2

    new-array v6, v2, [Ljava/lang/Object;

    aput-object v14, v6, v20

    aput-object v8, v6, v16

    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const v6, 0x3ecccccd    # 0.4f

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const v6, 0x4019999a    # 2.4f

    mul-float v4, v4, v6

    const/4 v6, 0x0

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    const/4 v14, 0x1

    invoke-interface {v3, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->floatValue()F

    move-result v17

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->floatValue()F

    move-result v6

    invoke-interface {v7, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v32

    check-cast v32, Ljava/lang/Number;

    invoke-virtual/range {v32 .. v32}, Ljava/lang/Number;->floatValue()F

    move-result v14

    sub-float/2addr v8, v6

    sub-float v17, v17, v14

    mul-float v8, v8, v8

    mul-float v17, v17, v17

    add-float v6, v17, v8

    move v14, v9

    float-to-double v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    double-to-float v6, v8

    div-float v6, v6, v18

    invoke-static {v4, v6}, Ljava/lang/Math;->min(FF)F

    move-result v4

    mul-float v8, v21, v26

    div-float v8, v8, v18

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v8}, Ljava/lang/Math;->min(FF)F

    move-result v6

    mul-float v6, v6, v4

    mul-float v4, v28, v6

    mul-float v6, v6, v31

    div-float v8, v27, v26

    sub-float v9, v23, v8

    invoke-static {v9, v4}, Lcom/ramotion/fluidslider/FluidSlider;->b(FF)Lcc/j;

    move-result-object v9

    move/from16 v17, v8

    iget-object v8, v9, Lcc/j;->a:Ljava/lang/Object;

    iget-object v9, v9, Lcc/j;->b:Ljava/lang/Object;

    move-object/from16 v18, v8

    move-object/from16 v19, v9

    const/4 v8, 0x2

    new-array v9, v8, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v18, v9, v8

    const/4 v8, 0x1

    const/16 v20, 0x0

    aput-object v19, v9, v8

    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    const/16 v16, 0x1

    add-float v8, v30, v17

    invoke-static {v8, v6}, Lcom/ramotion/fluidslider/FluidSlider;->b(FF)Lcc/j;

    move-result-object v8

    move/from16 v18, v11

    iget-object v11, v8, Lcc/j;->a:Ljava/lang/Object;

    iget-object v8, v8, Lcc/j;->b:Ljava/lang/Object;

    move-object/from16 v19, v8

    move-object/from16 v21, v11

    const/4 v8, 0x2

    new-array v11, v8, [Ljava/lang/Object;

    aput-object v21, v11, v20

    aput-object v19, v11, v16

    invoke-static {v11}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    sub-float v8, v29, v17

    invoke-static {v8, v6}, Lcom/ramotion/fluidslider/FluidSlider;->b(FF)Lcc/j;

    move-result-object v6

    iget-object v8, v6, Lcc/j;->a:Ljava/lang/Object;

    iget-object v6, v6, Lcc/j;->b:Ljava/lang/Object;

    move-object/from16 v21, v6

    move-object/from16 v19, v8

    const/4 v6, 0x2

    new-array v8, v6, [Ljava/lang/Object;

    aput-object v19, v8, v20

    aput-object v21, v8, v16

    invoke-static {v8}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    add-float v6, v18, v17

    invoke-static {v6, v4}, Lcom/ramotion/fluidslider/FluidSlider;->b(FF)Lcc/j;

    move-result-object v4

    iget-object v6, v4, Lcc/j;->a:Ljava/lang/Object;

    iget-object v4, v4, Lcc/j;->b:Ljava/lang/Object;

    move-object/from16 v17, v4

    move-object/from16 v18, v6

    const/4 v4, 0x2

    new-array v6, v4, [Ljava/lang/Object;

    aput-object v18, v6, v20

    aput-object v17, v6, v16

    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    const/4 v6, 0x1

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->floatValue()F

    move-result v16

    sub-float v16, v24, v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->abs(F)F

    move-result v16

    mul-float v16, v16, v12

    int-to-float v12, v6

    sub-float v16, v16, v12

    const/4 v12, 0x0

    invoke-interface {v3, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Float;

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    sub-float v3, v3, v16

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/4 v6, 0x2

    const/16 v18, 0x1

    const/16 v20, 0x0

    new-array v12, v6, [Ljava/lang/Float;

    aput-object v17, v12, v20

    aput-object v3, v12, v18

    invoke-static {v12}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const/4 v12, 0x0

    invoke-interface {v5, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Float;

    const/4 v12, 0x1

    const/16 v20, 0x0

    invoke-interface {v5, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    sub-float v5, v5, v16

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    new-array v6, v6, [Ljava/lang/Float;

    aput-object v17, v6, v20

    aput-object v5, v6, v12

    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    iget-object v6, v0, Lcom/ramotion/fluidslider/FluidSlider;->t:Landroid/graphics/Path;

    invoke-virtual {v6}, Landroid/graphics/Path;->reset()V

    const/4 v12, 0x0

    invoke-interface {v3, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->floatValue()F

    move-result v12

    move/from16 v17, v14

    const/4 v14, 0x1

    invoke-interface {v3, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->floatValue()F

    move-result v16

    add-float v14, v16, v17

    invoke-virtual {v6, v12, v14}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v12, 0x0

    invoke-interface {v3, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->floatValue()F

    move-result v14

    const/4 v12, 0x1

    invoke-interface {v3, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->floatValue()F

    move-result v12

    invoke-virtual {v6, v14, v12}, Landroid/graphics/Path;->lineTo(FF)V

    const/4 v12, 0x0

    invoke-interface {v3, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->floatValue()F

    move-result v14

    invoke-interface {v9, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->floatValue()F

    move-result v16

    add-float v24, v16, v14

    const/4 v14, 0x1

    invoke-interface {v3, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-interface {v9, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->floatValue()F

    move-result v9

    add-float v25, v9, v3

    invoke-interface {v7, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-interface {v11, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->floatValue()F

    move-result v9

    add-float v26, v9, v3

    invoke-interface {v7, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-interface {v11, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->floatValue()F

    move-result v9

    add-float v27, v9, v3

    invoke-interface {v7, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v28

    invoke-interface {v7, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v29

    move-object/from16 v23, v6

    invoke-virtual/range {v23 .. v29}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move-object/from16 v3, v23

    invoke-virtual {v13}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    invoke-virtual {v13}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    invoke-virtual {v3, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-interface {v2, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    invoke-interface {v2, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    invoke-virtual {v3, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-interface {v2, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    invoke-interface {v8, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    add-float v24, v7, v6

    invoke-interface {v2, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v8, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    add-float v25, v6, v2

    invoke-interface {v5, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    add-float v26, v6, v2

    invoke-interface {v5, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v4, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    add-float v27, v4, v2

    invoke-interface {v5, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v28

    invoke-interface {v5, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v29

    invoke-virtual/range {v23 .. v29}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    invoke-interface {v5, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v5, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    add-float v4, v4, v17

    invoke-virtual {v3, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    sget-object v2, Lcc/r;->a:Lcc/r;

    invoke-virtual {v1, v3, v10}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {v1, v13, v10}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :goto_4d6
    iget-object v2, v0, Lcom/ramotion/fluidslider/FluidSlider;->v:Landroid/graphics/Paint;

    invoke-virtual {v1, v15, v2}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/ramotion/fluidslider/FluidSlider;->C:Ljava/lang/String;

    if-eqz v2, :cond_4e1

    :goto_4df
    move-object v3, v2

    goto :goto_4ee

    :cond_4e1
    iget v2, v0, Lcom/ramotion/fluidslider/FluidSlider;->F:F

    const/16 v3, 0x64

    int-to-float v3, v3

    mul-float v2, v2, v3

    float-to-int v2, v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_4df

    :goto_4ee
    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    iget v5, v0, Lcom/ramotion/fluidslider/FluidSlider;->A:I

    const/4 v6, 0x0

    iget-object v8, v0, Lcom/ramotion/fluidslider/FluidSlider;->s:Landroid/graphics/Rect;

    move-object v7, v15

    move-object/from16 v2, v22

    invoke-static/range {v1 .. v8}, Lcom/ramotion/fluidslider/FluidSlider;->a(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;Landroid/graphics/Paint$Align;IFLandroid/graphics/RectF;Landroid/graphics/Rect;)V

    return-void
.end method

.method public final onMeasure(II)V
    .registers 5

    iget v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->b:I

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/view/View;->resolveSizeAndState(III)I

    move-result p1

    iget v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->c:I

    invoke-static {v0, p2, v1}, Landroid/view/View;->resolveSizeAndState(III)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public final onRestoreInstanceState(Landroid/os/Parcelable;)V
    .registers 4

    instance-of v0, p1, Lcom/ramotion/fluidslider/FluidSlider$State;

    if-eqz v0, :cond_37

    check-cast p1, Lcom/ramotion/fluidslider/FluidSlider$State;

    invoke-virtual {p1}, Landroid/view/AbsSavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    iget v0, p1, Lcom/ramotion/fluidslider/FluidSlider$State;->a:F

    invoke-virtual {p0, v0}, Lcom/ramotion/fluidslider/FluidSlider;->setPosition(F)V

    iget-object v0, p1, Lcom/ramotion/fluidslider/FluidSlider$State;->b:Ljava/lang/String;

    iput-object v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->D:Ljava/lang/String;

    iget-object v0, p1, Lcom/ramotion/fluidslider/FluidSlider$State;->c:Ljava/lang/String;

    iput-object v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->E:Ljava/lang/String;

    iget v0, p1, Lcom/ramotion/fluidslider/FluidSlider$State;->d:F

    invoke-virtual {p0, v0}, Lcom/ramotion/fluidslider/FluidSlider;->setTextSize(F)V

    iget v0, p1, Lcom/ramotion/fluidslider/FluidSlider$State;->e:I

    invoke-virtual {p0, v0}, Lcom/ramotion/fluidslider/FluidSlider;->setColorBubble(I)V

    iget v0, p1, Lcom/ramotion/fluidslider/FluidSlider$State;->f:I

    invoke-virtual {p0, v0}, Lcom/ramotion/fluidslider/FluidSlider;->setColorBar(I)V

    iget v0, p1, Lcom/ramotion/fluidslider/FluidSlider$State;->g:I

    iput v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->B:I

    iget v0, p1, Lcom/ramotion/fluidslider/FluidSlider$State;->h:I

    iput v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->A:I

    iget-wide v0, p1, Lcom/ramotion/fluidslider/FluidSlider$State;->i:J

    invoke-virtual {p0, v0, v1}, Lcom/ramotion/fluidslider/FluidSlider;->setDuration(J)V

    return-void

    :cond_37
    invoke-super {p0, p1}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void
.end method

.method public final onSaveInstanceState()Landroid/os/Parcelable;
    .registers 13

    new-instance v0, Lcom/ramotion/fluidslider/FluidSlider$State;

    invoke-super {p0}, Landroid/view/View;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v1

    iget v2, p0, Lcom/ramotion/fluidslider/FluidSlider;->F:F

    iget-object v3, p0, Lcom/ramotion/fluidslider/FluidSlider;->D:Ljava/lang/String;

    iget-object v4, p0, Lcom/ramotion/fluidslider/FluidSlider;->E:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/ramotion/fluidslider/FluidSlider;->getTextSize()F

    move-result v5

    invoke-virtual {p0}, Lcom/ramotion/fluidslider/FluidSlider;->getColorBubble()I

    move-result v6

    invoke-virtual {p0}, Lcom/ramotion/fluidslider/FluidSlider;->getColorBar()I

    move-result v7

    iget v8, p0, Lcom/ramotion/fluidslider/FluidSlider;->B:I

    iget v9, p0, Lcom/ramotion/fluidslider/FluidSlider;->A:I

    iget-wide v10, p0, Lcom/ramotion/fluidslider/FluidSlider;->z:J

    invoke-direct/range {v0 .. v11}, Lcom/ramotion/fluidslider/FluidSlider$State;-><init>(Landroid/os/Parcelable;FLjava/lang/String;Ljava/lang/String;FIIIIJ)V

    return-object v0
.end method

.method public final onSizeChanged(IIII)V
    .registers 8

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    int-to-float p1, p1

    iget p2, p0, Lcom/ramotion/fluidslider/FluidSlider;->a:F

    iget p3, p0, Lcom/ramotion/fluidslider/FluidSlider;->k:F

    add-float/2addr p2, p3

    iget-object p4, p0, Lcom/ramotion/fluidslider/FluidSlider;->n:Landroid/graphics/RectF;

    const/4 v0, 0x0

    invoke-virtual {p4, v0, p3, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    iget p2, p0, Lcom/ramotion/fluidslider/FluidSlider;->d:F

    add-float p4, p3, p2

    iget-object v1, p0, Lcom/ramotion/fluidslider/FluidSlider;->o:Landroid/graphics/RectF;

    invoke-virtual {v1, v0, p3, p2, p4}, Landroid/graphics/RectF;->set(FFFF)V

    iget p4, p0, Lcom/ramotion/fluidslider/FluidSlider;->e:F

    add-float v1, p3, p4

    iget-object v2, p0, Lcom/ramotion/fluidslider/FluidSlider;->p:Landroid/graphics/RectF;

    invoke-virtual {v2, v0, p3, p4, v1}, Landroid/graphics/RectF;->set(FFFF)V

    iget p4, p0, Lcom/ramotion/fluidslider/FluidSlider;->f:F

    add-float v1, p3, p4

    iget-object v2, p0, Lcom/ramotion/fluidslider/FluidSlider;->q:Landroid/graphics/RectF;

    invoke-virtual {v2, v0, p3, p4, v1}, Landroid/graphics/RectF;->set(FFFF)V

    iget v1, p0, Lcom/ramotion/fluidslider/FluidSlider;->g:F

    sub-float/2addr p2, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p2, v2

    add-float/2addr p2, p3

    iget-object p3, p0, Lcom/ramotion/fluidslider/FluidSlider;->r:Landroid/graphics/RectF;

    add-float v2, p2, v1

    invoke-virtual {p3, v0, p2, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    sub-float/2addr p1, p4

    const/4 p2, 0x2

    int-to-float p2, p2

    iget p3, p0, Lcom/ramotion/fluidslider/FluidSlider;->m:F

    mul-float p3, p3, p2

    sub-float/2addr p1, p3

    iput p1, p0, Lcom/ramotion/fluidslider/FluidSlider;->x:F

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 14

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    iget v1, p0, Lcom/ramotion/fluidslider/FluidSlider;->k:F

    iget-object v2, p0, Lcom/ramotion/fluidslider/FluidSlider;->o:Landroid/graphics/RectF;

    const/high16 v3, 0x40000000    # 2.0f

    iget v4, p0, Lcom/ramotion/fluidslider/FluidSlider;->g:F

    iget v5, p0, Lcom/ramotion/fluidslider/FluidSlider;->d:F

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eqz v0, :cond_82

    if-eq v0, v10, :cond_48

    if-eq v0, v8, :cond_1f

    const/4 p1, 0x3

    if-eq v0, p1, :cond_48

    goto/16 :goto_f1

    :cond_1f
    iget-object v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->y:Ljava/lang/Float;

    if-eqz v0, :cond_f1

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, p0, Lcom/ramotion/fluidslider/FluidSlider;->y:Ljava/lang/Float;

    iget v1, p0, Lcom/ramotion/fluidslider/FluidSlider;->F:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->x:F

    div-float/2addr p1, v0

    add-float/2addr p1, v1

    invoke-static {v6, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v7, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ramotion/fluidslider/FluidSlider;->setPosition(F)V

    return v10

    :cond_48
    iget-object p1, p0, Lcom/ramotion/fluidslider/FluidSlider;->y:Ljava/lang/Float;

    if-eqz p1, :cond_f1

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ramotion/fluidslider/FluidSlider;->y:Ljava/lang/Float;

    iget-object p1, p0, Lcom/ramotion/fluidslider/FluidSlider;->I:Lpc/a;

    if-eqz p1, :cond_59

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcc/r;

    :cond_59
    sub-float/2addr v5, v4

    div-float/2addr v5, v3

    iget p1, v2, Landroid/graphics/RectF;->top:F

    new-array v0, v8, [F

    aput p1, v0, v9

    aput v1, v0, v10

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    new-instance v0, Lya/b;

    invoke-direct {v0, p0, v5}, Lya/b;-><init>(Lcom/ramotion/fluidslider/FluidSlider;F)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iget-wide v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->z:J

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    invoke-super {p0}, Landroid/view/View;->performClick()Z

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v9}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    return v10

    :cond_82
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object v11, p0, Lcom/ramotion/fluidslider/FluidSlider;->n:Landroid/graphics/RectF;

    invoke-virtual {v11, v0, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v11

    if-eqz v11, :cond_f1

    iget-object v11, p0, Lcom/ramotion/fluidslider/FluidSlider;->q:Landroid/graphics/RectF;

    invoke-virtual {v11, v0, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-nez p1, :cond_b0

    invoke-virtual {v11}, Landroid/graphics/RectF;->width()F

    move-result p1

    int-to-float v11, v8

    div-float/2addr p1, v11

    sub-float p1, v0, p1

    iget v11, p0, Lcom/ramotion/fluidslider/FluidSlider;->x:F

    div-float/2addr p1, v11

    invoke-static {v6, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v7, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ramotion/fluidslider/FluidSlider;->setPosition(F)V

    :cond_b0
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lcom/ramotion/fluidslider/FluidSlider;->y:Ljava/lang/Float;

    iget-object p1, p0, Lcom/ramotion/fluidslider/FluidSlider;->H:Lpc/a;

    if-eqz p1, :cond_c0

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcc/r;

    :cond_c0
    iget p1, p0, Lcom/ramotion/fluidslider/FluidSlider;->i:F

    sub-float/2addr v1, p1

    sub-float/2addr v5, v4

    div-float/2addr v5, v3

    iget p1, v2, Landroid/graphics/RectF;->top:F

    new-array v0, v8, [F

    aput p1, v0, v9

    aput v1, v0, v10

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    new-instance v0, Lya/c;

    invoke-direct {v0, p0, v5}, Lya/c;-><init>(Lcom/ramotion/fluidslider/FluidSlider;F)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iget-wide v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->z:J

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    invoke-direct {v0}, Landroid/view/animation/OvershootInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v10}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    return v10

    :cond_f1
    :goto_f1
    return v9
.end method

.method public final performClick()Z
    .registers 2

    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public final setBeginTrackingListener(Lpc/a;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ramotion/fluidslider/FluidSlider;->H:Lpc/a;

    return-void
.end method

.method public final setBubbleText(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/ramotion/fluidslider/FluidSlider;->C:Ljava/lang/String;

    return-void
.end method

.method public final setColorBar(I)V
    .registers 3

    iget-object v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->u:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public final setColorBarText(I)V
    .registers 2

    iput p1, p0, Lcom/ramotion/fluidslider/FluidSlider;->B:I

    return-void
.end method

.method public final setColorBubble(I)V
    .registers 3

    iget-object v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->v:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public final setColorBubbleText(I)V
    .registers 2

    iput p1, p0, Lcom/ramotion/fluidslider/FluidSlider;->A:I

    return-void
.end method

.method public final setDuration(J)V
    .registers 3

    invoke-static {p1, p2}, Ljava/lang/Math;->abs(J)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/ramotion/fluidslider/FluidSlider;->z:J

    return-void
.end method

.method public final setEndText(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/ramotion/fluidslider/FluidSlider;->E:Ljava/lang/String;

    return-void
.end method

.method public final setEndTrackingListener(Lpc/a;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ramotion/fluidslider/FluidSlider;->I:Lpc/a;

    return-void
.end method

.method public final setPosition(F)V
    .registers 3

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/ramotion/fluidslider/FluidSlider;->F:F

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    iget-object p1, p0, Lcom/ramotion/fluidslider/FluidSlider;->G:Lpc/l;

    if-eqz p1, :cond_20

    iget v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->F:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {p1, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcc/r;

    :cond_20
    return-void
.end method

.method public final setPositionListener(Lpc/l;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Ljava/lang/Float;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ramotion/fluidslider/FluidSlider;->G:Lpc/l;

    return-void
.end method

.method public final setStartText(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/ramotion/fluidslider/FluidSlider;->D:Ljava/lang/String;

    return-void
.end method

.method public final setTextSize(F)V
    .registers 3

    iget-object v0, p0, Lcom/ramotion/fluidslider/FluidSlider;->w:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    return-void
.end method

###### Class com.ramotion.fluidslider.FluidSlider.State (com.ramotion.fluidslider.FluidSlider$State)
.class public final Lcom/ramotion/fluidslider/FluidSlider$State;
.super Landroid/view/View$BaseSavedState;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "State"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/ramotion/fluidslider/FluidSlider$State;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final a:F

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:F

.field public final e:I

.field public final f:I

.field public final g:I

.field public final h:I

.field public final i:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ramotion/fluidslider/FluidSlider$State$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/ramotion/fluidslider/FluidSlider$State;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .registers 4

    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->a:F

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->b:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->c:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->d:F

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->e:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->f:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->g:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->h:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->i:J

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcelable;FLjava/lang/String;Ljava/lang/String;FIIIIJ)V
    .registers 12

    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcelable;)V

    iput p2, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->a:F

    iput-object p3, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->c:Ljava/lang/String;

    iput p5, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->d:F

    iput p6, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->e:I

    iput p7, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->f:I

    iput p8, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->g:I

    iput p9, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->h:I

    iput-wide p10, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->i:J

    return-void
.end method


# virtual methods
.method public final describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    invoke-super {p0, p1, p2}, Landroid/view/View$BaseSavedState;->writeToParcel(Landroid/os/Parcel;I)V

    iget p2, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->a:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget-object p2, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->b:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->c:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget p2, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->d:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget p2, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->e:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->f:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->g:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->h:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-wide v0, p0, Lcom/ramotion/fluidslider/FluidSlider$State;->i:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    return-void
.end method

###### Class com.ramotion.fluidslider.FluidSlider.State.a (com.ramotion.fluidslider.FluidSlider$State$a)
.class public final Lcom/ramotion/fluidslider/FluidSlider$State$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/ramotion/fluidslider/FluidSlider$State;",
        ">;"
    }
.end annotation


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 3

    new-instance v0, Lcom/ramotion/fluidslider/FluidSlider$State;

    invoke-direct {v0, p1}, Lcom/ramotion/fluidslider/FluidSlider$State;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/ramotion/fluidslider/FluidSlider$State;

    return-object p1
.end method

###### Class com.ramotion.fluidslider.FluidSlider.a (com.ramotion.fluidslider.FluidSlider$a)
.class public final Lcom/ramotion/fluidslider/FluidSlider$a;
.super Landroid/view/ViewOutlineProvider;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ramotion/fluidslider/FluidSlider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Lcom/ramotion/fluidslider/FluidSlider;


# direct methods
.method public constructor <init>(Lcom/ramotion/fluidslider/FluidSlider;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ramotion/fluidslider/FluidSlider$a;->a:Lcom/ramotion/fluidslider/FluidSlider;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public final getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .registers 8

    new-instance p1, Landroid/graphics/Rect;

    iget-object v0, p0, Lcom/ramotion/fluidslider/FluidSlider$a;->a:Lcom/ramotion/fluidslider/FluidSlider;

    iget-object v1, v0, Lcom/ramotion/fluidslider/FluidSlider;->n:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    float-to-int v2, v2

    iget v3, v1, Landroid/graphics/RectF;->top:F

    float-to-int v3, v3

    iget v4, v1, Landroid/graphics/RectF;->right:F

    float-to-int v4, v4

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    float-to-int v1, v1

    invoke-direct {p1, v2, v3, v4, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    if-eqz p2, :cond_1c

    iget v0, v0, Lcom/ramotion/fluidslider/FluidSlider;->l:F

    invoke-virtual {p2, p1, v0}, Landroid/graphics/Outline;->setRoundRect(Landroid/graphics/Rect;F)V

    :cond_1c
    return-void
.end method
