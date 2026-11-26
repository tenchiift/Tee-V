###### Class e1.e (e1.e)
.class public abstract Le1/e;
.super Landroid/text/style/ReplacementSpan;


# instance fields
.field public final a:Landroid/graphics/Paint$FontMetricsInt;

.field public final b:Le1/h;

.field public c:S

.field public d:F


# direct methods
.method public constructor <init>(Le1/h;)V
    .registers 3

    invoke-direct {p0}, Landroid/text/style/ReplacementSpan;-><init>()V

    new-instance v0, Landroid/graphics/Paint$FontMetricsInt;

    invoke-direct {v0}, Landroid/graphics/Paint$FontMetricsInt;-><init>()V

    iput-object v0, p0, Le1/e;->a:Landroid/graphics/Paint$FontMetricsInt;

    const/4 v0, -0x1

    iput-short v0, p0, Le1/e;->c:S

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Le1/e;->d:F

    const-string v0, "rasterizer cannot be null"

    invoke-static {p1, v0}, Lcd/f;->h(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Le1/e;->b:Le1/h;

    return-void
.end method


# virtual methods
.method public final getSize(Landroid/graphics/Paint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)I
    .registers 10
    .param p2    # Ljava/lang/CharSequence;
        .annotation build Landroid/annotation/SuppressLint;
            value = {
                "UnknownNullness"
            }
        .end annotation
    .end param

    iget-object p2, p0, Le1/e;->a:Landroid/graphics/Paint$FontMetricsInt;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    iget p1, p2, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    iget p3, p2, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    sub-int/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    int-to-float p1, p1

    const/high16 p3, 0x3f800000    # 1.0f

    mul-float p1, p1, p3

    iget-object p3, p0, Le1/e;->b:Le1/h;

    invoke-virtual {p3}, Le1/h;->b()Lf1/a;

    move-result-object p4

    const/16 v0, 0xe

    invoke-virtual {p4, v0}, Lf1/c;->a(I)I

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2c

    iget-object v3, p4, Lf1/c;->b:Ljava/nio/ByteBuffer;

    iget p4, p4, Lf1/c;->a:I

    add-int/2addr v1, p4

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result p4

    goto :goto_2d

    :cond_2c
    const/4 p4, 0x0

    :goto_2d
    int-to-float p4, p4

    div-float/2addr p1, p4

    iput p1, p0, Le1/e;->d:F

    invoke-virtual {p3}, Le1/h;->b()Lf1/a;

    move-result-object p1

    invoke-virtual {p1, v0}, Lf1/c;->a(I)I

    move-result p4

    if-eqz p4, :cond_43

    iget-object v0, p1, Lf1/c;->b:Ljava/nio/ByteBuffer;

    iget p1, p1, Lf1/c;->a:I

    add-int/2addr p4, p1

    invoke-virtual {v0, p4}, Ljava/nio/ByteBuffer;->getShort(I)S

    :cond_43
    invoke-virtual {p3}, Le1/h;->b()Lf1/a;

    move-result-object p1

    const/16 p3, 0xc

    invoke-virtual {p1, p3}, Lf1/c;->a(I)I

    move-result p3

    if-eqz p3, :cond_58

    iget-object p4, p1, Lf1/c;->b:Ljava/nio/ByteBuffer;

    iget p1, p1, Lf1/c;->a:I

    add-int/2addr p3, p1

    invoke-virtual {p4, p3}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v2

    :cond_58
    int-to-float p1, v2

    iget p3, p0, Le1/e;->d:F

    mul-float p1, p1, p3

    float-to-int p1, p1

    int-to-short p1, p1

    iput-short p1, p0, Le1/e;->c:S

    if-eqz p5, :cond_73

    iget p3, p2, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    iput p3, p5, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    iget p3, p2, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    iput p3, p5, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    iget p3, p2, Landroid/graphics/Paint$FontMetricsInt;->top:I

    iput p3, p5, Landroid/graphics/Paint$FontMetricsInt;->top:I

    iget p2, p2, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    iput p2, p5, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    :cond_73
    return p1
.end method
