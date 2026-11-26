###### Class l9.h (l9.h)
.class public Ll9/h;
.super Landroid/graphics/drawable/Drawable;

# interfaces
.implements Lm0/c;
.implements Ll9/o;


# static fields
.field public static final F:Landroid/graphics/Paint;

.field public static final G:[Ll9/h$e;


# instance fields
.field public A:Ld1/f;

.field public final B:[Ld1/e;

.field public C:[F

.field public D:[F

.field public E:Ll9/h$d;

.field public final a:Ll9/h$a;

.field public b:Ll9/h$c;

.field public final c:[Ll9/n$f;

.field public final d:[Ll9/n$f;

.field public final e:Ljava/util/BitSet;

.field public f:Z

.field public g:Z

.field public final h:Landroid/graphics/Matrix;

.field public final i:Landroid/graphics/Path;

.field public final j:Landroid/graphics/Path;

.field public final k:Landroid/graphics/RectF;

.field public final l:Landroid/graphics/RectF;

.field public final m:Landroid/graphics/Region;

.field public final n:Landroid/graphics/Region;

.field public final o:Landroid/graphics/Paint;

.field public final p:Landroid/graphics/Paint;

.field public final q:Lk9/a;

.field public final r:Ll9/h$b;

.field public final s:Ll9/l;

.field public t:Landroid/graphics/PorterDuffColorFilter;

.field public u:Landroid/graphics/PorterDuffColorFilter;

.field public v:I

.field public final w:Landroid/graphics/RectF;

.field public final x:Z

.field public y:Z

.field public z:Ll9/k;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Ll9/j;

    invoke-direct {v0}, Ll9/j;-><init>()V

    new-instance v0, Ll9/j;

    invoke-direct {v0}, Ll9/j;-><init>()V

    new-instance v0, Ll9/j;

    invoke-direct {v0}, Ll9/j;-><init>()V

    new-instance v0, Ll9/j;

    invoke-direct {v0}, Ll9/j;-><init>()V

    new-instance v0, Ll9/f;

    invoke-direct {v0}, Ll9/f;-><init>()V

    new-instance v0, Ll9/f;

    invoke-direct {v0}, Ll9/f;-><init>()V

    new-instance v0, Ll9/f;

    invoke-direct {v0}, Ll9/f;-><init>()V

    new-instance v0, Ll9/f;

    invoke-direct {v0}, Ll9/f;-><init>()V

    const/4 v0, 0x0

    invoke-static {v0}, La4/b;->h(I)Lag/h0;

    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v1, Ll9/h;->F:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    const/4 v1, 0x4

    new-array v1, v1, [Ll9/h$e;

    sput-object v1, Ll9/h;->G:[Ll9/h$e;

    :goto_47
    sget-object v1, Ll9/h;->G:[Ll9/h$e;

    array-length v2, v1

    if-ge v0, v2, :cond_56

    new-instance v2, Ll9/h$e;

    invoke-direct {v2, v0}, Ll9/h$e;-><init>(I)V

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_47

    :cond_56
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    new-instance v0, Ll9/k;

    invoke-direct {v0}, Ll9/k;-><init>()V

    invoke-direct {p0, v0}, Ll9/h;-><init>(Ll9/k;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5

    invoke-static {p1, p2, p3, p4}, Ll9/k;->c(Landroid/content/Context;Landroid/util/AttributeSet;II)Ll9/k$a;

    move-result-object p1

    invoke-virtual {p1}, Ll9/k$a;->a()Ll9/k;

    move-result-object p1

    invoke-direct {p0, p1}, Ll9/h;-><init>(Ll9/k;)V

    return-void
.end method

.method public constructor <init>(Ll9/h$c;)V
    .registers 8

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Ll9/h$a;

    invoke-direct {v0, p0}, Ll9/h$a;-><init>(Ll9/h;)V

    iput-object v0, p0, Ll9/h;->a:Ll9/h$a;

    const/4 v0, 0x4

    new-array v1, v0, [Ll9/n$f;

    iput-object v1, p0, Ll9/h;->c:[Ll9/n$f;

    new-array v1, v0, [Ll9/n$f;

    iput-object v1, p0, Ll9/h;->d:[Ll9/n$f;

    new-instance v1, Ljava/util/BitSet;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Ljava/util/BitSet;-><init>(I)V

    iput-object v1, p0, Ll9/h;->e:Ljava/util/BitSet;

    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Ll9/h;->h:Landroid/graphics/Matrix;

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Ll9/h;->i:Landroid/graphics/Path;

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Ll9/h;->j:Landroid/graphics/Path;

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ll9/h;->k:Landroid/graphics/RectF;

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ll9/h;->l:Landroid/graphics/RectF;

    new-instance v1, Landroid/graphics/Region;

    invoke-direct {v1}, Landroid/graphics/Region;-><init>()V

    iput-object v1, p0, Ll9/h;->m:Landroid/graphics/Region;

    new-instance v1, Landroid/graphics/Region;

    invoke-direct {v1}, Landroid/graphics/Region;-><init>()V

    iput-object v1, p0, Ll9/h;->n:Landroid/graphics/Region;

    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Ll9/h;->o:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Ll9/h;->p:Landroid/graphics/Paint;

    new-instance v4, Lk9/a;

    invoke-direct {v4}, Lk9/a;-><init>()V

    iput-object v4, p0, Ll9/h;->q:Lk9/a;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    if-ne v4, v5, :cond_74

    sget-object v4, Ll9/l$a;->a:Ll9/l;

    goto :goto_79

    :cond_74
    new-instance v4, Ll9/l;

    invoke-direct {v4}, Ll9/l;-><init>()V

    :goto_79
    iput-object v4, p0, Ll9/h;->s:Ll9/l;

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    iput-object v4, p0, Ll9/h;->w:Landroid/graphics/RectF;

    iput-boolean v2, p0, Ll9/h;->x:Z

    iput-boolean v2, p0, Ll9/h;->y:Z

    new-array v0, v0, [Ld1/e;

    iput-object v0, p0, Ll9/h;->B:[Ld1/e;

    iput-object p1, p0, Ll9/h;->b:Ll9/h$c;

    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {p0}, Ll9/h;->s()Z

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object p1

    invoke-virtual {p0, p1}, Ll9/h;->q([I)Z

    new-instance p1, Ll9/h$b;

    invoke-direct {p1, p0}, Ll9/h$b;-><init>(Ll9/h;)V

    iput-object p1, p0, Ll9/h;->r:Ll9/h$b;

    return-void
.end method

.method public constructor <init>(Ll9/k;)V
    .registers 3

    new-instance v0, Ll9/h$c;

    invoke-direct {v0, p1}, Ll9/h$c;-><init>(Ll9/k;)V

    invoke-direct {p0, v0}, Ll9/h;-><init>(Ll9/h$c;)V

    return-void
.end method

.method public static c(Landroid/graphics/RectF;Ll9/k;[F)F
    .registers 6

    if-nez p2, :cond_f

    invoke-virtual {p1, p0}, Ll9/k;->f(Landroid/graphics/RectF;)Z

    move-result p2

    if-eqz p2, :cond_2d

    iget-object p1, p1, Ll9/k;->e:Ll9/d;

    invoke-interface {p1, p0}, Ll9/d;->a(Landroid/graphics/RectF;)F

    move-result p0

    return p0

    :cond_f
    array-length p0, p2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-gt p0, v1, :cond_15

    goto :goto_24

    :cond_15
    aget p0, p2, v0

    :goto_17
    array-length v2, p2

    if-ge v1, v2, :cond_24

    aget v2, p2, v1

    cmpl-float v2, v2, p0

    if-eqz v2, :cond_21

    goto :goto_2d

    :cond_21
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    :cond_24
    :goto_24
    invoke-virtual {p1}, Ll9/k;->e()Z

    move-result p0

    if-eqz p0, :cond_2d

    aget p0, p2, v0

    return p0

    :cond_2d
    :goto_2d
    const/high16 p0, -0x40800000    # -1.0f

    return p0
.end method


# virtual methods
.method public final b(Landroid/graphics/RectF;Landroid/graphics/Path;)V
    .registers 11

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v2, v0, Ll9/h$c;->a:Ll9/k;

    iget-object v3, p0, Ll9/h;->C:[F

    iget v4, v0, Ll9/h$c;->j:F

    iget-object v6, p0, Ll9/h;->r:Ll9/h$b;

    iget-object v1, p0, Ll9/h;->s:Ll9/l;

    move-object v5, p1

    move-object v7, p2

    invoke-virtual/range {v1 .. v7}, Ll9/l;->a(Ll9/k;[FFLandroid/graphics/RectF;Ll9/h$b;Landroid/graphics/Path;)V

    iget-object p1, p0, Ll9/h;->b:Ll9/h$c;

    iget p1, p1, Ll9/h$c;->i:F

    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float p1, p1, p2

    if-eqz p1, :cond_36

    iget-object p1, p0, Ll9/h;->h:Landroid/graphics/Matrix;

    invoke-virtual {p1}, Landroid/graphics/Matrix;->reset()V

    iget-object p2, p0, Ll9/h;->b:Ll9/h$c;

    iget p2, p2, Ll9/h$c;->i:F

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v2, v1

    invoke-virtual {p1, p2, p2, v0, v2}, Landroid/graphics/Matrix;->setScale(FFFF)V

    invoke-virtual {v7, p1}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    :cond_36
    iget-object p1, p0, Ll9/h;->w:Landroid/graphics/RectF;

    const/4 p2, 0x1

    invoke-virtual {v7, p1, p2}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    return-void
.end method

.method public final d(I)I
    .registers 8

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget v1, v0, Ll9/h$c;->n:F

    const/4 v2, 0x0

    add-float/2addr v1, v2

    iget v3, v0, Ll9/h$c;->m:F

    add-float/2addr v1, v3

    iget-object v0, v0, Ll9/h$c;->c:Lb9/a;

    if-eqz v0, :cond_63

    iget-boolean v3, v0, Lb9/a;->a:Z

    if-eqz v3, :cond_63

    const/16 v3, 0xff

    invoke-static {p1, v3}, Ll0/a;->i(II)I

    move-result v4

    iget v5, v0, Lb9/a;->d:I

    if-ne v4, v5, :cond_63

    iget v4, v0, Lb9/a;->e:F

    cmpg-float v5, v4, v2

    if-lez v5, :cond_3e

    cmpg-float v5, v1, v2

    if-gtz v5, :cond_26

    goto :goto_3e

    :cond_26
    div-float/2addr v1, v4

    float-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->log1p(D)D

    move-result-wide v4

    double-to-float v1, v4

    const/high16 v4, 0x40900000    # 4.5f

    mul-float v1, v1, v4

    const/high16 v4, 0x40000000    # 2.0f

    add-float/2addr v1, v4

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v1, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    goto :goto_3f

    :cond_3e
    :goto_3e
    const/4 v1, 0x0

    :goto_3f
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v4

    invoke-static {p1, v3}, Ll0/a;->i(II)I

    move-result p1

    iget v3, v0, Lb9/a;->b:I

    invoke-static {p1, v1, v3}, Lah/a;->g(IFI)I

    move-result p1

    cmpl-float v1, v1, v2

    if-lez v1, :cond_5f

    iget v0, v0, Lb9/a;->c:I

    if-eqz v0, :cond_5f

    sget v1, Lb9/a;->f:I

    invoke-static {v0, v1}, Ll0/a;->i(II)I

    move-result v0

    invoke-static {v0, p1}, Ll0/a;->g(II)I

    move-result p1

    :cond_5f
    invoke-static {p1, v4}, Ll0/a;->i(II)I

    move-result p1

    :cond_63
    return p1
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Ll9/h;->t:Landroid/graphics/PorterDuffColorFilter;

    iget-object v3, v0, Ll9/h;->o:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getAlpha()I

    move-result v7

    iget-object v2, v0, Ll9/h;->b:Ll9/h$c;

    iget v2, v2, Ll9/h$c;->l:I

    ushr-int/lit8 v4, v2, 0x7

    add-int/2addr v2, v4

    mul-int v2, v2, v7

    ushr-int/lit8 v2, v2, 0x8

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Ll9/h;->u:Landroid/graphics/PorterDuffColorFilter;

    iget-object v8, v0, Ll9/h;->p:Landroid/graphics/Paint;

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v2, v0, Ll9/h;->b:Ll9/h$c;

    iget v2, v2, Ll9/h$c;->k:F

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {v8}, Landroid/graphics/Paint;->getAlpha()I

    move-result v9

    iget-object v2, v0, Ll9/h;->b:Ll9/h$c;

    iget v2, v2, Ll9/h$c;->l:I

    ushr-int/lit8 v4, v2, 0x7

    add-int/2addr v2, v4

    mul-int v2, v2, v9

    ushr-int/lit8 v2, v2, 0x8

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Ll9/h;->b:Ll9/h$c;

    iget-object v2, v2, Ll9/h$c;->q:Landroid/graphics/Paint$Style;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    const/4 v10, 0x0

    const/4 v11, 0x0

    if-eq v2, v4, :cond_4f

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    if-ne v2, v4, :cond_4c

    goto :goto_4f

    :cond_4c
    move-object v2, v3

    goto/16 :goto_164

    :cond_4f
    :goto_4f
    iget-boolean v2, v0, Ll9/h;->f:Z

    move v4, v2

    move-object v2, v3

    iget-object v3, v0, Ll9/h;->i:Landroid/graphics/Path;

    if-eqz v4, :cond_60

    invoke-virtual {v0}, Ll9/h;->h()Landroid/graphics/RectF;

    move-result-object v4

    invoke-virtual {v0, v4, v3}, Ll9/h;->b(Landroid/graphics/RectF;Landroid/graphics/Path;)V

    iput-boolean v11, v0, Ll9/h;->f:Z

    :cond_60
    iget-object v4, v0, Ll9/h;->b:Ll9/h$c;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v5, v4, Ll9/h$c;->o:I

    if-lez v5, :cond_157

    iget-object v4, v4, Ll9/h$c;->a:Ll9/k;

    invoke-virtual {v0}, Ll9/h;->h()Landroid/graphics/RectF;

    move-result-object v5

    invoke-virtual {v4, v5}, Ll9/k;->f(Landroid/graphics/RectF;)Z

    move-result v4

    if-nez v4, :cond_157

    iget-object v4, v0, Ll9/h;->C:[F

    if-eqz v4, :cond_99

    array-length v5, v4

    const/4 v6, 0x1

    if-gt v5, v6, :cond_7e

    goto :goto_8d

    :cond_7e
    aget v5, v4, v11

    :goto_80
    array-length v12, v4

    if-ge v6, v12, :cond_8d

    aget v12, v4, v6

    cmpl-float v12, v12, v5

    if-eqz v12, :cond_8a

    goto :goto_99

    :cond_8a
    add-int/lit8 v6, v6, 0x1

    goto :goto_80

    :cond_8d
    :goto_8d
    iget-object v4, v0, Ll9/h;->b:Ll9/h$c;

    iget-object v4, v4, Ll9/h$c;->a:Ll9/k;

    invoke-virtual {v4}, Ll9/k;->e()Z

    move-result v4

    if-eqz v4, :cond_99

    goto/16 :goto_157

    :cond_99
    :goto_99
    invoke-virtual {v3}, Landroid/graphics/Path;->isConvex()Z

    move-result v4

    if-nez v4, :cond_157

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1d

    if-ge v4, v5, :cond_157

    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    iget-object v4, v0, Ll9/h;->b:Ll9/h$c;

    iget v4, v4, Ll9/h$c;->p:I

    int-to-double v4, v4

    int-to-double v12, v11

    invoke-static {v12, v13}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    mul-double v14, v14, v4

    double-to-int v4, v14

    iget-object v5, v0, Ll9/h;->b:Ll9/h$c;

    iget v5, v5, Ll9/h$c;->p:I

    int-to-double v5, v5

    invoke-static {v12, v13}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    mul-double v12, v12, v5

    double-to-int v5, v12

    int-to-float v4, v4

    int-to-float v5, v5

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Canvas;->translate(FF)V

    iget-boolean v4, v0, Ll9/h;->x:Z

    if-nez v4, :cond_da

    invoke-virtual/range {p0 .. p1}, Ll9/h;->e(Landroid/graphics/Canvas;)V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_157

    :cond_da
    iget-object v4, v0, Ll9/h;->w:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v5

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v5, v6

    float-to-int v5, v5

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v6

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v12

    invoke-virtual {v12}, Landroid/graphics/Rect;->height()I

    move-result v12

    int-to-float v12, v12

    sub-float/2addr v6, v12

    float-to-int v6, v6

    if-ltz v5, :cond_14f

    if-ltz v6, :cond_14f

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v12

    float-to-int v12, v12

    iget-object v13, v0, Ll9/h;->b:Ll9/h$c;

    iget v13, v13, Ll9/h$c;->o:I

    mul-int/lit8 v13, v13, 0x2

    add-int/2addr v13, v12

    add-int/2addr v13, v5

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    float-to-int v4, v4

    iget-object v12, v0, Ll9/h;->b:Ll9/h$c;

    iget v12, v12, Ll9/h$c;->o:I

    mul-int/lit8 v12, v12, 0x2

    add-int/2addr v12, v4

    add-int/2addr v12, v6

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v13, v12, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    new-instance v12, Landroid/graphics/Canvas;

    invoke-direct {v12, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v13

    iget v13, v13, Landroid/graphics/Rect;->left:I

    iget-object v14, v0, Ll9/h;->b:Ll9/h$c;

    iget v14, v14, Ll9/h$c;->o:I

    sub-int/2addr v13, v14

    sub-int/2addr v13, v5

    int-to-float v5, v13

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v13

    iget v13, v13, Landroid/graphics/Rect;->top:I

    iget-object v14, v0, Ll9/h;->b:Ll9/h$c;

    iget v14, v14, Ll9/h$c;->o:I

    sub-int/2addr v13, v14

    sub-int/2addr v13, v6

    int-to-float v6, v13

    neg-float v13, v5

    neg-float v14, v6

    invoke-virtual {v12, v13, v14}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v0, v12}, Ll9/h;->e(Landroid/graphics/Canvas;)V

    invoke-virtual {v1, v4, v5, v6, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_157

    :cond_14f
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid shadow bounds. Check that the treatments result in a valid path."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_157
    :goto_157
    iget-object v4, v0, Ll9/h;->b:Ll9/h$c;

    iget-object v4, v4, Ll9/h$c;->a:Ll9/k;

    iget-object v5, v0, Ll9/h;->C:[F

    invoke-virtual {v0}, Ll9/h;->h()Landroid/graphics/RectF;

    move-result-object v6

    invoke-virtual/range {v0 .. v6}, Ll9/h;->f(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Path;Ll9/k;[FLandroid/graphics/RectF;)V

    :goto_164
    invoke-virtual {v0}, Ll9/h;->k()Z

    move-result v1

    if-eqz v1, :cond_1cd

    iget-boolean v1, v0, Ll9/h;->g:Z

    if-eqz v1, :cond_1ca

    iget-object v1, v0, Ll9/h;->b:Ll9/h$c;

    iget-object v1, v1, Ll9/h$c;->a:Ll9/k;

    iget-object v3, v0, Ll9/h;->a:Ll9/h$a;

    invoke-virtual {v1, v3}, Ll9/k;->h(Ll9/k$b;)Ll9/k;

    move-result-object v1

    iput-object v1, v0, Ll9/h;->z:Ll9/k;

    iget-object v1, v0, Ll9/h;->C:[F

    if-nez v1, :cond_181

    iput-object v10, v0, Ll9/h;->D:[F

    goto :goto_1a3

    :cond_181
    iget-object v3, v0, Ll9/h;->D:[F

    if-nez v3, :cond_18a

    array-length v1, v1

    new-array v1, v1, [F

    iput-object v1, v0, Ll9/h;->D:[F

    :cond_18a
    invoke-virtual {v0}, Ll9/h;->j()F

    move-result v1

    const/4 v3, 0x0

    :goto_18f
    iget-object v4, v0, Ll9/h;->C:[F

    array-length v5, v4

    if-ge v3, v5, :cond_1a3

    iget-object v5, v0, Ll9/h;->D:[F

    aget v4, v4, v3

    sub-float/2addr v4, v1

    const/4 v6, 0x0

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    aput v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_18f

    :cond_1a3
    :goto_1a3
    iget-object v13, v0, Ll9/h;->z:Ll9/k;

    iget-object v14, v0, Ll9/h;->D:[F

    iget-object v1, v0, Ll9/h;->b:Ll9/h$c;

    iget v15, v1, Ll9/h$c;->j:F

    invoke-virtual {v0}, Ll9/h;->h()Landroid/graphics/RectF;

    move-result-object v1

    iget-object v3, v0, Ll9/h;->l:Landroid/graphics/RectF;

    invoke-virtual {v3, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    invoke-virtual {v0}, Ll9/h;->j()F

    move-result v1

    invoke-virtual {v3, v1, v1}, Landroid/graphics/RectF;->inset(FF)V

    const/16 v17, 0x0

    iget-object v1, v0, Ll9/h;->j:Landroid/graphics/Path;

    iget-object v12, v0, Ll9/h;->s:Ll9/l;

    move-object/from16 v18, v1

    move-object/from16 v16, v3

    invoke-virtual/range {v12 .. v18}, Ll9/l;->a(Ll9/k;[FFLandroid/graphics/RectF;Ll9/h$b;Landroid/graphics/Path;)V

    iput-boolean v11, v0, Ll9/h;->g:Z

    :cond_1ca
    invoke-virtual/range {p0 .. p1}, Ll9/h;->g(Landroid/graphics/Canvas;)V

    :cond_1cd
    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public final e(Landroid/graphics/Canvas;)V
    .registers 10

    iget-object v0, p0, Ll9/h;->e:Ljava/util/BitSet;

    invoke-virtual {v0}, Ljava/util/BitSet;->cardinality()I

    move-result v0

    if-lez v0, :cond_f

    const-string v0, "h"

    const-string v1, "Compatibility shadow requested but can\'t be drawn for all operations in this shape."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget v0, v0, Ll9/h$c;->p:I

    iget-object v1, p0, Ll9/h;->i:Landroid/graphics/Path;

    iget-object v2, p0, Ll9/h;->q:Lk9/a;

    if-eqz v0, :cond_1e

    iget-object v0, v2, Lk9/a;->a:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_1e
    const/4 v0, 0x0

    const/4 v3, 0x0

    :goto_20
    const/4 v4, 0x4

    if-ge v3, v4, :cond_3e

    iget-object v4, p0, Ll9/h;->c:[Ll9/n$f;

    aget-object v4, v4, v3

    iget-object v5, p0, Ll9/h;->b:Ll9/h$c;

    iget v5, v5, Ll9/h$c;->o:I

    sget-object v6, Ll9/n$f;->b:Landroid/graphics/Matrix;

    invoke-virtual {v4, v6, v2, v5, p1}, Ll9/n$f;->a(Landroid/graphics/Matrix;Lk9/a;ILandroid/graphics/Canvas;)V

    iget-object v4, p0, Ll9/h;->d:[Ll9/n$f;

    aget-object v4, v4, v3

    iget-object v5, p0, Ll9/h;->b:Ll9/h$c;

    iget v5, v5, Ll9/h$c;->o:I

    invoke-virtual {v4, v6, v2, v5, p1}, Ll9/n$f;->a(Landroid/graphics/Matrix;Lk9/a;ILandroid/graphics/Canvas;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_20

    :cond_3e
    iget-boolean v2, p0, Ll9/h;->x:Z

    if-eqz v2, :cond_74

    iget-object v2, p0, Ll9/h;->b:Ll9/h$c;

    iget v2, v2, Ll9/h$c;->p:I

    int-to-double v2, v2

    int-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    mul-double v6, v6, v2

    double-to-int v0, v6

    iget-object v2, p0, Ll9/h;->b:Ll9/h$c;

    iget v2, v2, Ll9/h$c;->p:I

    int-to-double v2, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    mul-double v4, v4, v2

    double-to-int v2, v4

    neg-int v3, v0

    int-to-float v3, v3

    neg-int v4, v2

    int-to-float v4, v4

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    sget-object v3, Ll9/h;->F:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    int-to-float v0, v0

    int-to-float v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    :cond_74
    return-void
.end method

.method public final f(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Path;Ll9/k;[FLandroid/graphics/RectF;)V
    .registers 7

    invoke-static {p6, p4, p5}, Ll9/h;->c(Landroid/graphics/RectF;Ll9/k;[F)F

    move-result p4

    const/4 p5, 0x0

    cmpl-float p5, p4, p5

    if-ltz p5, :cond_13

    iget-object p3, p0, Ll9/h;->b:Ll9/h$c;

    iget p3, p3, Ll9/h$c;->j:F

    mul-float p4, p4, p3

    invoke-virtual {p1, p6, p4, p4, p2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void

    :cond_13
    invoke-virtual {p1, p3, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method public g(Landroid/graphics/Canvas;)V
    .registers 9

    iget-object v4, p0, Ll9/h;->z:Ll9/k;

    iget-object v5, p0, Ll9/h;->D:[F

    invoke-virtual {p0}, Ll9/h;->h()Landroid/graphics/RectF;

    move-result-object v0

    iget-object v6, p0, Ll9/h;->l:Landroid/graphics/RectF;

    invoke-virtual {v6, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    invoke-virtual {p0}, Ll9/h;->j()F

    move-result v0

    invoke-virtual {v6, v0, v0}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v2, p0, Ll9/h;->p:Landroid/graphics/Paint;

    iget-object v3, p0, Ll9/h;->j:Landroid/graphics/Path;

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Ll9/h;->f(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Path;Ll9/k;[FLandroid/graphics/RectF;)V

    return-void
.end method

.method public getAlpha()I
    .registers 2

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget v0, v0, Ll9/h$c;->l:I

    return v0
.end method

.method public final getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    .registers 2

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    return-object v0
.end method

.method public getOpacity()I
    .registers 2

    const/4 v0, -0x3

    return v0
.end method

.method public getOutline(Landroid/graphics/Outline;)V
    .registers 5

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ll9/h;->h()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_54

    :cond_10
    iget-object v1, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v1, v1, Ll9/h$c;->a:Ll9/k;

    iget-object v2, p0, Ll9/h;->C:[F

    invoke-static {v0, v1, v2}, Ll9/h;->c(Landroid/graphics/RectF;Ll9/k;[F)F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_2d

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget-object v2, p0, Ll9/h;->b:Ll9/h$c;

    iget v2, v2, Ll9/h$c;->j:F

    mul-float v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Outline;->setRoundRect(Landroid/graphics/Rect;F)V

    return-void

    :cond_2d
    iget-boolean v1, p0, Ll9/h;->f:Z

    iget-object v2, p0, Ll9/h;->i:Landroid/graphics/Path;

    if-eqz v1, :cond_39

    invoke-virtual {p0, v0, v2}, Ll9/h;->b(Landroid/graphics/RectF;Landroid/graphics/Path;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ll9/h;->f:Z

    :cond_39
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_43

    invoke-static {p1, v2}, La9/c$b;->a(Landroid/graphics/Outline;Landroid/graphics/Path;)V

    return-void

    :cond_43
    const/16 v1, 0x1d

    if-lt v0, v1, :cond_4b

    :try_start_47
    invoke-static {p1, v2}, La9/c$a;->a(Landroid/graphics/Outline;Landroid/graphics/Path;)V
    :try_end_4a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_47 .. :try_end_4a} :catch_4a

    :catch_4a
    return-void

    :cond_4b
    invoke-virtual {v2}, Landroid/graphics/Path;->isConvex()Z

    move-result v0

    if-eqz v0, :cond_54

    invoke-static {p1, v2}, La9/c$a;->a(Landroid/graphics/Outline;Landroid/graphics/Path;)V

    :cond_54
    :goto_54
    return-void
.end method

.method public final getPadding(Landroid/graphics/Rect;)Z
    .registers 3

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v0, v0, Ll9/h$c;->h:Landroid/graphics/Rect;

    if-eqz v0, :cond_b

    invoke-virtual {p1, v0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    const/4 p1, 0x1

    return p1

    :cond_b
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    move-result p1

    return p1
.end method

.method public final getTransparentRegion()Landroid/graphics/Region;
    .registers 4

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget-object v1, p0, Ll9/h;->m:Landroid/graphics/Region;

    invoke-virtual {v1, v0}, Landroid/graphics/Region;->set(Landroid/graphics/Rect;)Z

    invoke-virtual {p0}, Ll9/h;->h()Landroid/graphics/RectF;

    move-result-object v0

    iget-object v2, p0, Ll9/h;->i:Landroid/graphics/Path;

    invoke-virtual {p0, v0, v2}, Ll9/h;->b(Landroid/graphics/RectF;Landroid/graphics/Path;)V

    iget-object v0, p0, Ll9/h;->n:Landroid/graphics/Region;

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Region;->setPath(Landroid/graphics/Path;Landroid/graphics/Region;)Z

    sget-object v2, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Region;->op(Landroid/graphics/Region;Landroid/graphics/Region$Op;)Z

    return-object v1
.end method

.method public final h()Landroid/graphics/RectF;
    .registers 3

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget-object v1, p0, Ll9/h;->k:Landroid/graphics/RectF;

    invoke-virtual {v1, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    return-object v1
.end method

.method public final i()F
    .registers 6

    iget-object v0, p0, Ll9/h;->C:[F

    const/high16 v1, 0x40000000    # 2.0f

    if-eqz v0, :cond_17

    const/4 v2, 0x3

    aget v2, v0, v2

    const/4 v3, 0x2

    aget v3, v0, v3

    add-float/2addr v2, v3

    const/4 v3, 0x1

    aget v3, v0, v3

    sub-float/2addr v2, v3

    const/4 v3, 0x0

    aget v0, v0, v3

    sub-float/2addr v2, v0

    div-float/2addr v2, v1

    return v2

    :cond_17
    invoke-virtual {p0}, Ll9/h;->h()Landroid/graphics/RectF;

    move-result-object v0

    iget-object v2, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v2, v2, Ll9/h$c;->a:Ll9/k;

    iget-object v3, p0, Ll9/h;->s:Ll9/l;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v2, Ll9/k;->e:Ll9/d;

    invoke-interface {v2, v0}, Ll9/d;->a(Landroid/graphics/RectF;)F

    move-result v2

    iget-object v4, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v4, v4, Ll9/h$c;->a:Ll9/k;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v4, Ll9/k;->h:Ll9/d;

    invoke-interface {v4, v0}, Ll9/d;->a(Landroid/graphics/RectF;)F

    move-result v4

    add-float/2addr v4, v2

    iget-object v2, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v2, v2, Ll9/h$c;->a:Ll9/k;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v2, Ll9/k;->g:Ll9/d;

    invoke-interface {v2, v0}, Ll9/d;->a(Landroid/graphics/RectF;)F

    move-result v2

    sub-float/2addr v4, v2

    iget-object v2, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v2, v2, Ll9/h$c;->a:Ll9/k;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v2, Ll9/k;->f:Ll9/d;

    invoke-interface {v2, v0}, Ll9/d;->a(Landroid/graphics/RectF;)F

    move-result v0

    sub-float/2addr v4, v0

    div-float/2addr v4, v1

    return v4
.end method

.method public final invalidateSelf()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Ll9/h;->f:Z

    iput-boolean v0, p0, Ll9/h;->g:Z

    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public isStateful()Z
    .registers 2

    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v0

    if-nez v0, :cond_3e

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v0, v0, Ll9/h$c;->f:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->isStateful()Z

    move-result v0

    if-nez v0, :cond_3e

    :cond_12
    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v0, v0, Ll9/h$c;->e:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->isStateful()Z

    move-result v0

    if-nez v0, :cond_3e

    :cond_23
    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v0, v0, Ll9/h$c;->d:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->isStateful()Z

    move-result v0

    if-nez v0, :cond_3e

    :cond_2f
    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v0, v0, Ll9/h$c;->b:Ll9/q;

    if-eqz v0, :cond_3c

    invoke-virtual {v0}, Ll9/q;->d()Z

    move-result v0

    if-eqz v0, :cond_3c

    goto :goto_3e

    :cond_3c
    const/4 v0, 0x0

    return v0

    :cond_3e
    :goto_3e
    const/4 v0, 0x1

    return v0
.end method

.method public final j()F
    .registers 3

    invoke-virtual {p0}, Ll9/h;->k()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Ll9/h;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public final k()Z
    .registers 3

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v0, v0, Ll9/h$c;->q:Landroid/graphics/Paint$Style;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    if-eq v0, v1, :cond_c

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    if-ne v0, v1, :cond_19

    :cond_c
    iget-object v0, p0, Ll9/h;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_19

    const/4 v0, 0x1

    return v0

    :cond_19
    const/4 v0, 0x0

    return v0
.end method

.method public final l(Landroid/content/Context;)V
    .registers 4

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    new-instance v1, Lb9/a;

    invoke-direct {v1, p1}, Lb9/a;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Ll9/h$c;->c:Lb9/a;

    invoke-virtual {p0}, Ll9/h;->t()V

    return-void
.end method

.method public final m(Ld1/f;)V
    .registers 7

    iget-object v0, p0, Ll9/h;->A:Ld1/f;

    if-eq v0, p1, :cond_40

    iput-object p1, p0, Ll9/h;->A:Ld1/f;

    const/4 v0, 0x0

    :goto_7
    iget-object v1, p0, Ll9/h;->B:[Ld1/e;

    array-length v2, v1

    if-ge v0, v2, :cond_35

    aget-object v2, v1, v0

    if-nez v2, :cond_1b

    new-instance v2, Ld1/e;

    sget-object v3, Ll9/h;->G:[Ll9/h$e;

    aget-object v3, v3, v0

    invoke-direct {v2, p0, v3}, Ld1/e;-><init>(Ll9/o;Lk7/c;)V

    aput-object v2, v1, v0

    :cond_1b
    aget-object v1, v1, v0

    new-instance v2, Ld1/f;

    invoke-direct {v2}, Ld1/f;-><init>()V

    iget-wide v3, p1, Ld1/f;->b:D

    double-to-float v3, v3

    invoke-virtual {v2, v3}, Ld1/f;->a(F)V

    iget-wide v3, p1, Ld1/f;->a:D

    mul-double v3, v3, v3

    double-to-float v3, v3

    invoke-virtual {v2, v3}, Ld1/f;->b(F)V

    iput-object v2, v1, Ld1/e;->s:Ld1/f;

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_35
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Ll9/h;->r([IZ)V

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    :cond_40
    return-void
.end method

.method public mutate()Landroid/graphics/drawable/Drawable;
    .registers 3

    new-instance v0, Ll9/h$c;

    iget-object v1, p0, Ll9/h;->b:Ll9/h$c;

    invoke-direct {v0, v1}, Ll9/h$c;-><init>(Ll9/h$c;)V

    iput-object v0, p0, Ll9/h;->b:Ll9/h$c;

    return-object p0
.end method

.method public final n(F)V
    .registers 4

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget v1, v0, Ll9/h$c;->n:F

    cmpl-float v1, v1, p1

    if-eqz v1, :cond_d

    iput p1, v0, Ll9/h$c;->n:F

    invoke-virtual {p0}, Ll9/h;->t()V

    :cond_d
    return-void
.end method

.method public final o(Landroid/content/res/ColorStateList;)V
    .registers 4

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v1, v0, Ll9/h$c;->d:Landroid/content/res/ColorStateList;

    if-eq v1, p1, :cond_f

    iput-object p1, v0, Ll9/h$c;->d:Landroid/content/res/ColorStateList;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object p1

    invoke-virtual {p0, p1}, Ll9/h;->onStateChange([I)Z

    :cond_f
    return-void
.end method

.method public onBoundsChange(Landroid/graphics/Rect;)V
    .registers 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Ll9/h;->f:Z

    iput-boolean v0, p0, Ll9/h;->g:Z

    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v0, v0, Ll9/h$c;->b:Ll9/q;

    if-eqz v0, :cond_1d

    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1d

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v0

    iget-boolean v1, p0, Ll9/h;->y:Z

    invoke-virtual {p0, v0, v1}, Ll9/h;->r([IZ)V

    :cond_1d
    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result p1

    iput-boolean p1, p0, Ll9/h;->y:Z

    return-void
.end method

.method public onStateChange([I)Z
    .registers 4

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v0, v0, Ll9/h$c;->b:Ll9/q;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    invoke-virtual {p0, p1, v1}, Ll9/h;->r([IZ)V

    :cond_a
    invoke-virtual {p0, p1}, Ll9/h;->q([I)Z

    move-result p1

    invoke-virtual {p0}, Ll9/h;->s()Z

    move-result v0

    if-nez p1, :cond_16

    if-eqz v0, :cond_17

    :cond_16
    const/4 v1, 0x1

    :cond_17
    if-eqz v1, :cond_1c

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    :cond_1c
    return v1
.end method

.method public final p(Ll9/q;)V
    .registers 4

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v1, v0, Ll9/h$c;->b:Ll9/q;

    if-eq v1, p1, :cond_13

    iput-object p1, v0, Ll9/h$c;->b:Ll9/q;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Ll9/h;->r([IZ)V

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    :cond_13
    return-void
.end method

.method public final q([I)Z
    .registers 7

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v0, v0, Ll9/h$c;->d:Landroid/content/res/ColorStateList;

    const/4 v1, 0x1

    if-eqz v0, :cond_1c

    iget-object v0, p0, Ll9/h;->o:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v2

    iget-object v3, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v3, v3, Ll9/h$c;->d:Landroid/content/res/ColorStateList;

    invoke-virtual {v3, p1, v2}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v3

    if-eq v2, v3, :cond_1c

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v0, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    :goto_1d
    iget-object v2, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v2, v2, Ll9/h$c;->e:Landroid/content/res/ColorStateList;

    if-eqz v2, :cond_37

    iget-object v2, p0, Ll9/h;->p:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getColor()I

    move-result v3

    iget-object v4, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v4, v4, Ll9/h$c;->e:Landroid/content/res/ColorStateList;

    invoke-virtual {v4, p1, v3}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result p1

    if-eq v3, p1, :cond_37

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setColor(I)V

    return v1

    :cond_37
    return v0
.end method

.method public final r([IZ)V
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Ll9/h;->h()Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, v0, Ll9/h;->b:Ll9/h$c;

    iget-object v3, v3, Ll9/h$c;->b:Ll9/q;

    if-eqz v3, :cond_d3

    invoke-virtual {v2}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_16

    goto/16 :goto_d3

    :cond_16
    iget-object v3, v0, Ll9/h;->A:Ld1/f;

    const/4 v5, 0x1

    if-nez v3, :cond_1d

    const/4 v3, 0x1

    goto :goto_1e

    :cond_1d
    const/4 v3, 0x0

    :goto_1e
    or-int v3, p2, v3

    iget-object v6, v0, Ll9/h;->C:[F

    const/4 v7, 0x4

    if-nez v6, :cond_29

    new-array v6, v7, [F

    iput-object v6, v0, Ll9/h;->C:[F

    :cond_29
    iget-object v6, v0, Ll9/h;->b:Ll9/h$c;

    iget-object v6, v6, Ll9/h$c;->b:Ll9/q;

    iget-object v8, v6, Ll9/q;->d:[Ll9/k;

    iget v9, v6, Ll9/q;->a:I

    iget-object v10, v6, Ll9/q;->c:[[I

    iget-object v11, v6, Ll9/q;->h:Ll9/p;

    iget-object v12, v6, Ll9/q;->g:Ll9/p;

    iget-object v13, v6, Ll9/q;->f:Ll9/p;

    iget-object v6, v6, Ll9/q;->e:Ll9/p;

    const/4 v14, 0x0

    :goto_3c
    if-ge v14, v9, :cond_4a

    aget-object v4, v10, v14

    invoke-static {v4, v1}, Landroid/util/StateSet;->stateSetMatches([I[I)Z

    move-result v4

    if-eqz v4, :cond_47

    goto :goto_4b

    :cond_47
    add-int/lit8 v14, v14, 0x1

    goto :goto_3c

    :cond_4a
    const/4 v14, -0x1

    :goto_4b
    if-gez v14, :cond_61

    sget-object v4, Landroid/util/StateSet;->WILD_CARD:[I

    const/4 v14, 0x0

    :goto_50
    if-ge v14, v9, :cond_5f

    aget-object v15, v10, v14

    invoke-static {v15, v4}, Landroid/util/StateSet;->stateSetMatches([I[I)Z

    move-result v15

    if-eqz v15, :cond_5c

    move v15, v14

    goto :goto_60

    :cond_5c
    add-int/lit8 v14, v14, 0x1

    goto :goto_50

    :cond_5f
    const/4 v15, -0x1

    :goto_60
    move v14, v15

    :cond_61
    if-nez v6, :cond_6c

    if-nez v13, :cond_6c

    if-nez v12, :cond_6c

    if-nez v11, :cond_6c

    aget-object v1, v8, v14

    goto :goto_96

    :cond_6c
    aget-object v4, v8, v14

    invoke-virtual {v4}, Ll9/k;->g()Ll9/k$a;

    move-result-object v4

    if-eqz v6, :cond_7a

    invoke-virtual {v6, v1}, Ll9/p;->c([I)Ll9/d;

    move-result-object v6

    iput-object v6, v4, Ll9/k$a;->e:Ll9/d;

    :cond_7a
    if-eqz v13, :cond_82

    invoke-virtual {v13, v1}, Ll9/p;->c([I)Ll9/d;

    move-result-object v6

    iput-object v6, v4, Ll9/k$a;->f:Ll9/d;

    :cond_82
    if-eqz v12, :cond_8a

    invoke-virtual {v12, v1}, Ll9/p;->c([I)Ll9/d;

    move-result-object v6

    iput-object v6, v4, Ll9/k$a;->h:Ll9/d;

    :cond_8a
    if-eqz v11, :cond_92

    invoke-virtual {v11, v1}, Ll9/p;->c([I)Ll9/d;

    move-result-object v1

    iput-object v1, v4, Ll9/k$a;->g:Ll9/d;

    :cond_92
    invoke-virtual {v4}, Ll9/k$a;->a()Ll9/k;

    move-result-object v1

    :goto_96
    const/4 v4, 0x0

    :goto_97
    if-ge v4, v7, :cond_ce

    iget-object v6, v0, Ll9/h;->s:Ll9/l;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eq v4, v5, :cond_af

    const/4 v6, 0x2

    if-eq v4, v6, :cond_ac

    const/4 v6, 0x3

    if-eq v4, v6, :cond_a9

    iget-object v6, v1, Ll9/k;->f:Ll9/d;

    goto :goto_b1

    :cond_a9
    iget-object v6, v1, Ll9/k;->e:Ll9/d;

    goto :goto_b1

    :cond_ac
    iget-object v6, v1, Ll9/k;->h:Ll9/d;

    goto :goto_b1

    :cond_af
    iget-object v6, v1, Ll9/k;->g:Ll9/d;

    :goto_b1
    invoke-interface {v6, v2}, Ll9/d;->a(Landroid/graphics/RectF;)F

    move-result v6

    if-eqz v3, :cond_bb

    iget-object v8, v0, Ll9/h;->C:[F

    aput v6, v8, v4

    :cond_bb
    iget-object v8, v0, Ll9/h;->B:[Ld1/e;

    aget-object v9, v8, v4

    if-eqz v9, :cond_cb

    invoke-virtual {v9, v6}, Ld1/e;->d(F)V

    if-eqz v3, :cond_cb

    aget-object v6, v8, v4

    invoke-virtual {v6}, Ld1/e;->e()V

    :cond_cb
    add-int/lit8 v4, v4, 0x1

    goto :goto_97

    :cond_ce
    if-eqz v3, :cond_d3

    invoke-virtual {v0}, Ll9/h;->invalidateSelf()V

    :cond_d3
    :goto_d3
    return-void
.end method

.method public final s()Z
    .registers 8

    iget-object v0, p0, Ll9/h;->t:Landroid/graphics/PorterDuffColorFilter;

    iget-object v1, p0, Ll9/h;->u:Landroid/graphics/PorterDuffColorFilter;

    iget-object v2, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v3, v2, Ll9/h$c;->f:Landroid/content/res/ColorStateList;

    iget-object v2, v2, Ll9/h$c;->g:Landroid/graphics/PorterDuff$Mode;

    const/4 v4, 0x1

    if-eqz v3, :cond_25

    if-nez v2, :cond_10

    goto :goto_25

    :cond_10
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v3, v5, v6}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v3

    invoke-virtual {p0, v3}, Ll9/h;->d(I)I

    move-result v3

    iput v3, p0, Ll9/h;->v:I

    new-instance v5, Landroid/graphics/PorterDuffColorFilter;

    invoke-direct {v5, v3, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_3c

    :cond_25
    :goto_25
    iget-object v2, p0, Ll9/h;->o:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getColor()I

    move-result v2

    invoke-virtual {p0, v2}, Ll9/h;->d(I)I

    move-result v3

    iput v3, p0, Ll9/h;->v:I

    if-eq v3, v2, :cond_3b

    new-instance v5, Landroid/graphics/PorterDuffColorFilter;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v5, v3, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_3c

    :cond_3b
    const/4 v5, 0x0

    :goto_3c
    iput-object v5, p0, Ll9/h;->t:Landroid/graphics/PorterDuffColorFilter;

    iget-object v2, p0, Ll9/h;->b:Ll9/h$c;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    iput-object v2, p0, Ll9/h;->u:Landroid/graphics/PorterDuffColorFilter;

    iget-object v2, p0, Ll9/h;->b:Ll9/h$c;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Ll9/h;->t:Landroid/graphics/PorterDuffColorFilter;

    invoke-static {v0, v2}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5e

    iget-object v0, p0, Ll9/h;->u:Landroid/graphics/PorterDuffColorFilter;

    invoke-static {v1, v0}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5c

    goto :goto_5e

    :cond_5c
    const/4 v0, 0x0

    return v0

    :cond_5e
    :goto_5e
    return v4
.end method

.method public setAlpha(I)V
    .registers 4

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget v1, v0, Ll9/h$c;->l:I

    if-eq v1, p1, :cond_b

    iput p1, v0, Ll9/h$c;->l:I

    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_b
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    iget-object p1, p0, Ll9/h;->b:Ll9/h$c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public final setShapeAppearanceModel(Ll9/k;)V
    .registers 3

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iput-object p1, v0, Ll9/h$c;->a:Ll9/k;

    const/4 p1, 0x0

    iput-object p1, v0, Ll9/h$c;->b:Ll9/q;

    iput-object p1, p0, Ll9/h;->C:[F

    iput-object p1, p0, Ll9/h;->D:[F

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    return-void
.end method

.method public final setTint(I)V
    .registers 2

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p0, p1}, Ll9/h;->setTintList(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method public setTintList(Landroid/content/res/ColorStateList;)V
    .registers 3

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iput-object p1, v0, Ll9/h$c;->f:Landroid/content/res/ColorStateList;

    invoke-virtual {p0}, Ll9/h;->s()Z

    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public setTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .registers 4

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v1, v0, Ll9/h$c;->g:Landroid/graphics/PorterDuff$Mode;

    if-eq v1, p1, :cond_e

    iput-object p1, v0, Ll9/h$c;->g:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0}, Ll9/h;->s()Z

    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_e
    return-void
.end method

.method public final t()V
    .registers 5

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget v1, v0, Ll9/h$c;->n:F

    const/4 v2, 0x0

    add-float/2addr v1, v2

    const/high16 v2, 0x3f400000    # 0.75f

    mul-float v2, v2, v1

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    iput v2, v0, Ll9/h$c;->o:I

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    const/high16 v2, 0x3e800000    # 0.25f

    mul-float v1, v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    iput v1, v0, Ll9/h$c;->p:I

    invoke-virtual {p0}, Ll9/h;->s()Z

    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

###### Class l9.h.a (l9.h$a)
.class public final Ll9/h$a;
.super Ljava/lang/Object;

# interfaces
.implements Ll9/k$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ll9/h;


# direct methods
.method public constructor <init>(Ll9/h;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll9/h$a;->a:Ll9/h;

    return-void
.end method


# virtual methods
.method public final a(Ll9/d;)Ll9/d;
    .registers 4

    instance-of v0, p1, Ll9/i;

    if-eqz v0, :cond_5

    return-object p1

    :cond_5
    new-instance v0, Ll9/b;

    iget-object v1, p0, Ll9/h$a;->a:Ll9/h;

    invoke-virtual {v1}, Ll9/h;->j()F

    move-result v1

    neg-float v1, v1

    invoke-direct {v0, v1, p1}, Ll9/b;-><init>(FLl9/d;)V

    return-object v0
.end method

###### Class l9.h.b (l9.h$b)
.class public final Ll9/h$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ll9/h;


# direct methods
.method public constructor <init>(Ll9/h;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll9/h$b;->a:Ll9/h;

    return-void
.end method

###### Class l9.h.c (l9.h$c)
.class public Ll9/h$c;
.super Landroid/graphics/drawable/Drawable$ConstantState;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public a:Ll9/k;

.field public b:Ll9/q;

.field public c:Lb9/a;

.field public d:Landroid/content/res/ColorStateList;

.field public e:Landroid/content/res/ColorStateList;

.field public f:Landroid/content/res/ColorStateList;

.field public g:Landroid/graphics/PorterDuff$Mode;

.field public h:Landroid/graphics/Rect;

.field public final i:F

.field public j:F

.field public k:F

.field public l:I

.field public m:F

.field public n:F

.field public o:I

.field public p:I

.field public final q:Landroid/graphics/Paint$Style;


# direct methods
.method public constructor <init>(Ll9/h$c;)V
    .registers 4

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable$ConstantState;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ll9/h$c;->d:Landroid/content/res/ColorStateList;

    iput-object v0, p0, Ll9/h$c;->e:Landroid/content/res/ColorStateList;

    iput-object v0, p0, Ll9/h$c;->f:Landroid/content/res/ColorStateList;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    iput-object v1, p0, Ll9/h$c;->g:Landroid/graphics/PorterDuff$Mode;

    iput-object v0, p0, Ll9/h$c;->h:Landroid/graphics/Rect;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ll9/h$c;->i:F

    iput v0, p0, Ll9/h$c;->j:F

    const/16 v0, 0xff

    iput v0, p0, Ll9/h$c;->l:I

    const/4 v0, 0x0

    iput v0, p0, Ll9/h$c;->m:F

    iput v0, p0, Ll9/h$c;->n:F

    const/4 v0, 0x0

    iput v0, p0, Ll9/h$c;->o:I

    iput v0, p0, Ll9/h$c;->p:I

    sget-object v0, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    iput-object v0, p0, Ll9/h$c;->q:Landroid/graphics/Paint$Style;

    iget-object v0, p1, Ll9/h$c;->a:Ll9/k;

    iput-object v0, p0, Ll9/h$c;->a:Ll9/k;

    iget-object v0, p1, Ll9/h$c;->b:Ll9/q;

    iput-object v0, p0, Ll9/h$c;->b:Ll9/q;

    iget-object v0, p1, Ll9/h$c;->c:Lb9/a;

    iput-object v0, p0, Ll9/h$c;->c:Lb9/a;

    iget v0, p1, Ll9/h$c;->k:F

    iput v0, p0, Ll9/h$c;->k:F

    iget-object v0, p1, Ll9/h$c;->d:Landroid/content/res/ColorStateList;

    iput-object v0, p0, Ll9/h$c;->d:Landroid/content/res/ColorStateList;

    iget-object v0, p1, Ll9/h$c;->e:Landroid/content/res/ColorStateList;

    iput-object v0, p0, Ll9/h$c;->e:Landroid/content/res/ColorStateList;

    iget-object v0, p1, Ll9/h$c;->g:Landroid/graphics/PorterDuff$Mode;

    iput-object v0, p0, Ll9/h$c;->g:Landroid/graphics/PorterDuff$Mode;

    iget-object v0, p1, Ll9/h$c;->f:Landroid/content/res/ColorStateList;

    iput-object v0, p0, Ll9/h$c;->f:Landroid/content/res/ColorStateList;

    iget v0, p1, Ll9/h$c;->l:I

    iput v0, p0, Ll9/h$c;->l:I

    iget v0, p1, Ll9/h$c;->i:F

    iput v0, p0, Ll9/h$c;->i:F

    iget v0, p1, Ll9/h$c;->p:I

    iput v0, p0, Ll9/h$c;->p:I

    iget v0, p1, Ll9/h$c;->j:F

    iput v0, p0, Ll9/h$c;->j:F

    iget v0, p1, Ll9/h$c;->m:F

    iput v0, p0, Ll9/h$c;->m:F

    iget v0, p1, Ll9/h$c;->n:F

    iput v0, p0, Ll9/h$c;->n:F

    iget v0, p1, Ll9/h$c;->o:I

    iput v0, p0, Ll9/h$c;->o:I

    iget-object v0, p1, Ll9/h$c;->q:Landroid/graphics/Paint$Style;

    iput-object v0, p0, Ll9/h$c;->q:Landroid/graphics/Paint$Style;

    iget-object v0, p1, Ll9/h$c;->h:Landroid/graphics/Rect;

    if-eqz v0, :cond_75

    new-instance v0, Landroid/graphics/Rect;

    iget-object p1, p1, Ll9/h$c;->h:Landroid/graphics/Rect;

    invoke-direct {v0, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object v0, p0, Ll9/h$c;->h:Landroid/graphics/Rect;

    :cond_75
    return-void
.end method

.method public constructor <init>(Ll9/k;)V
    .registers 4

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable$ConstantState;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ll9/h$c;->d:Landroid/content/res/ColorStateList;

    iput-object v0, p0, Ll9/h$c;->e:Landroid/content/res/ColorStateList;

    iput-object v0, p0, Ll9/h$c;->f:Landroid/content/res/ColorStateList;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    iput-object v1, p0, Ll9/h$c;->g:Landroid/graphics/PorterDuff$Mode;

    iput-object v0, p0, Ll9/h$c;->h:Landroid/graphics/Rect;

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Ll9/h$c;->i:F

    iput v1, p0, Ll9/h$c;->j:F

    const/16 v1, 0xff

    iput v1, p0, Ll9/h$c;->l:I

    const/4 v1, 0x0

    iput v1, p0, Ll9/h$c;->m:F

    iput v1, p0, Ll9/h$c;->n:F

    const/4 v1, 0x0

    iput v1, p0, Ll9/h$c;->o:I

    iput v1, p0, Ll9/h$c;->p:I

    sget-object v1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    iput-object v1, p0, Ll9/h$c;->q:Landroid/graphics/Paint$Style;

    iput-object p1, p0, Ll9/h$c;->a:Ll9/k;

    iput-object v0, p0, Ll9/h$c;->c:Lb9/a;

    return-void
.end method


# virtual methods
.method public final getChangingConfigurations()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public newDrawable()Landroid/graphics/drawable/Drawable;
    .registers 3

    new-instance v0, Ll9/h;

    invoke-direct {v0, p0}, Ll9/h;-><init>(Ll9/h$c;)V

    const/4 v1, 0x1

    iput-boolean v1, v0, Ll9/h;->f:Z

    iput-boolean v1, v0, Ll9/h;->g:Z

    return-object v0
.end method

###### Class l9.h.d (l9.h$d)
.class public interface abstract Ll9/h$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "d"
.end annotation

###### Class l9.h.e (l9.h$e)
.class public final Ll9/h$e;
.super Lk7/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lk7/c;"
    }
.end annotation


# instance fields
.field public final a:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ll9/h$e;->a:I

    return-void
.end method


# virtual methods
.method public final l(Ll9/o;)F
    .registers 3

    check-cast p1, Ll9/h;

    iget-object p1, p1, Ll9/h;->C:[F

    if-eqz p1, :cond_b

    iget v0, p0, Ll9/h$e;->a:I

    aget p1, p1, v0

    return p1

    :cond_b
    const/4 p1, 0x0

    return p1
.end method

.method public final r(Ll9/o;F)V
    .registers 6

    check-cast p1, Ll9/h;

    iget-object v0, p1, Ll9/h;->C:[F

    if-eqz v0, :cond_33

    iget v1, p0, Ll9/h$e;->a:I

    aget v2, v0, v1

    cmpl-float v2, v2, p2

    if-eqz v2, :cond_33

    aput p2, v0, v1

    iget-object p2, p1, Ll9/h;->E:Ll9/h$d;

    if-eqz p2, :cond_30

    invoke-virtual {p1}, Ll9/h;->i()F

    move-result v0

    check-cast p2, Lc5/t;

    iget-object p2, p2, Lc5/t;->b:Ljava/lang/Object;

    check-cast p2, Lcom/google/android/material/button/MaterialButton;

    const v1, 0x3de147ae    # 0.11f

    mul-float v0, v0, v1

    float-to-int v0, v0

    iget v1, p2, Lcom/google/android/material/button/MaterialButton;->x:I

    if-eq v1, v0, :cond_30

    iput v0, p2, Lcom/google/android/material/button/MaterialButton;->x:I

    invoke-virtual {p2}, Lcom/google/android/material/button/MaterialButton;->j()V

    invoke-virtual {p2}, Landroid/view/View;->invalidate()V

    :cond_30
    invoke-virtual {p1}, Ll9/h;->invalidateSelf()V

    :cond_33
    return-void
.end method
