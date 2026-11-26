###### Class lh.w (lh.w)
.class public final Llh/w;
.super Landroid/text/style/ReplacementSpan;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I


# direct methods
.method public constructor <init>(IIDD)V
    .registers 10

    invoke-direct {p0}, Landroid/text/style/ReplacementSpan;-><init>()V

    const/4 v0, 0x4

    iput v0, p0, Llh/w;->a:I

    const v0, 0xffffff

    and-int/2addr p1, v0

    const/16 v1, 0xff

    int-to-double v1, v1

    mul-double p3, p3, v1

    invoke-static {p3, p4}, La8/d;->i(D)I

    move-result p3

    shl-int/lit8 p3, p3, 0x18

    or-int/2addr p1, p3

    iput p1, p0, Llh/w;->b:I

    and-int p1, p2, v0

    mul-double v1, v1, p5

    invoke-static {v1, v2}, La8/d;->i(D)I

    move-result p2

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    iput p1, p0, Llh/w;->c:I

    return-void
.end method


# virtual methods
.method public final draw(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIFIIILandroid/graphics/Paint;)V
    .registers 17

    move-object/from16 v6, p9

    new-instance v0, Landroid/graphics/RectF;

    int-to-float v1, p6

    invoke-virtual {v6, p2, p3, p4}, Landroid/graphics/Paint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v2

    iget v3, p0, Llh/w;->a:I

    mul-int/lit8 v4, v3, 0x2

    int-to-float v4, v4

    add-float/2addr v2, v4

    add-float/2addr v2, p5

    int-to-float v4, p8

    invoke-direct {v0, p5, v1, v2, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v1, p0, Llh/w;->b:I

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {p1, v0, v1, v1, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget v0, p0, Llh/w;->c:I

    invoke-virtual {v6, v0}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v0, v3

    add-float v4, p5, v0

    int-to-float v5, p7

    move-object v0, p1

    move-object v1, p2

    move v2, p3

    move v3, p4

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public final getSize(Landroid/graphics/Paint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)I
    .registers 6

    invoke-virtual {p1, p2, p3, p4}, Landroid/graphics/Paint;->measureText(Ljava/lang/CharSequence;II)F

    move-result p1

    iget p2, p0, Llh/w;->a:I

    mul-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    add-float/2addr p1, p2

    invoke-static {p1}, La4/b;->m(F)I

    move-result p1

    return p1
.end method
