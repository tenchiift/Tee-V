###### Class l9.n (l9.n)
.class public final Ll9/n;
.super Ljava/lang/Object;


# instance fields
.field public a:F
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public b:F
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public c:F
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public d:F
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public e:F
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public f:F
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public final g:Ljava/util/ArrayList;

.field public final h:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ll9/n;->g:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ll9/n;->h:Ljava/util/ArrayList;

    const/4 v0, 0x0

    const/high16 v1, 0x43870000    # 270.0f

    invoke-virtual {p0, v0, v0, v1, v0}, Ll9/n;->d(FFFF)V

    return-void
.end method


# virtual methods
.method public final a(F)V
    .registers 6

    iget v0, p0, Ll9/n;->e:F

    cmpl-float v1, v0, p1

    if-nez v1, :cond_7

    goto :goto_13

    :cond_7
    sub-float v0, p1, v0

    const/high16 v1, 0x43b40000    # 360.0f

    add-float/2addr v0, v1

    rem-float/2addr v0, v1

    const/high16 v1, 0x43340000    # 180.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_14

    :goto_13
    return-void

    :cond_14
    new-instance v1, Ll9/n$c;

    iget v2, p0, Ll9/n;->c:F

    iget v3, p0, Ll9/n;->d:F

    invoke-direct {v1, v2, v3, v2, v3}, Ll9/n$c;-><init>(FFFF)V

    iget v2, p0, Ll9/n;->e:F

    iput v2, v1, Ll9/n$c;->f:F

    iput v0, v1, Ll9/n$c;->g:F

    new-instance v0, Ll9/n$a;

    invoke-direct {v0, v1}, Ll9/n$a;-><init>(Ll9/n$c;)V

    iget-object v1, p0, Ll9/n;->h:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput p1, p0, Ll9/n;->e:F

    return-void
.end method

.method public final b(Landroid/graphics/Matrix;Landroid/graphics/Path;)V
    .registers 7

    iget-object v0, p0, Ll9/n;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_15

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ll9/n$e;

    invoke-virtual {v3, p1, p2}, Ll9/n$e;->a(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_15
    return-void
.end method

.method public final c(FF)V
    .registers 7

    new-instance v0, Ll9/n$d;

    invoke-direct {v0}, Ll9/n$e;-><init>()V

    iput p1, v0, Ll9/n$d;->b:F

    iput p2, v0, Ll9/n$d;->c:F

    iget-object v1, p0, Ll9/n;->g:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Ll9/n$b;

    iget v2, p0, Ll9/n;->c:F

    iget v3, p0, Ll9/n;->d:F

    invoke-direct {v1, v0, v2, v3}, Ll9/n$b;-><init>(Ll9/n$d;FF)V

    invoke-virtual {v1}, Ll9/n$b;->b()F

    move-result v0

    const/high16 v2, 0x43870000    # 270.0f

    add-float/2addr v0, v2

    invoke-virtual {v1}, Ll9/n$b;->b()F

    move-result v3

    add-float/2addr v3, v2

    invoke-virtual {p0, v0}, Ll9/n;->a(F)V

    iget-object v0, p0, Ll9/n;->h:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput v3, p0, Ll9/n;->e:F

    iput p1, p0, Ll9/n;->c:F

    iput p2, p0, Ll9/n;->d:F

    return-void
.end method

.method public final d(FFFF)V
    .registers 5

    iput p1, p0, Ll9/n;->a:F

    iput p2, p0, Ll9/n;->b:F

    iput p1, p0, Ll9/n;->c:F

    iput p2, p0, Ll9/n;->d:F

    iput p3, p0, Ll9/n;->e:F

    add-float/2addr p3, p4

    const/high16 p1, 0x43b40000    # 360.0f

    rem-float/2addr p3, p1

    iput p3, p0, Ll9/n;->f:F

    iget-object p1, p0, Ll9/n;->g:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    iget-object p1, p0, Ll9/n;->h:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

###### Class l9.n.a (l9.n$a)
.class public final Ll9/n$a;
.super Ll9/n$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final c:Ll9/n$c;


# direct methods
.method public constructor <init>(Ll9/n$c;)V
    .registers 2

    invoke-direct {p0}, Ll9/n$f;-><init>()V

    iput-object p1, p0, Ll9/n$a;->c:Ll9/n$c;

    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/Matrix;Lk9/a;ILandroid/graphics/Canvas;)V
    .registers 27

    move-object/from16 v0, p2

    move/from16 v1, p3

    move-object/from16 v2, p0

    move-object/from16 v3, p4

    iget-object v4, v2, Ll9/n$a;->c:Ll9/n$c;

    iget v5, v4, Ll9/n$c;->f:F

    iget v6, v4, Ll9/n$c;->g:F

    new-instance v7, Landroid/graphics/RectF;

    iget v8, v4, Ll9/n$c;->b:F

    iget v9, v4, Ll9/n$c;->c:F

    iget v10, v4, Ll9/n$c;->d:F

    iget v4, v4, Ll9/n$c;->e:F

    invoke-direct {v7, v8, v9, v10, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v8, v0, Lk9/a;->b:Landroid/graphics/Paint;

    const/4 v4, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    cmpg-float v11, v6, v10

    if-gez v11, :cond_26

    const/4 v11, 0x1

    goto :goto_27

    :cond_26
    const/4 v11, 0x0

    :goto_27
    iget-object v12, v0, Lk9/a;->g:Landroid/graphics/Path;

    const/4 v13, 0x3

    const/4 v14, 0x2

    sget-object v19, Lk9/a;->k:[I

    if-eqz v11, :cond_40

    aput v9, v19, v9

    iget v9, v0, Lk9/a;->f:I

    aput v9, v19, v4

    iget v9, v0, Lk9/a;->e:I

    aput v9, v19, v14

    iget v9, v0, Lk9/a;->d:I

    aput v9, v19, v13

    const/16 v16, 0x1

    goto :goto_69

    :cond_40
    invoke-virtual {v12}, Landroid/graphics/Path;->rewind()V

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v15

    const/16 v16, 0x1

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual {v12, v15, v4}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v12, v7, v5, v6}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FF)V

    invoke-virtual {v12}, Landroid/graphics/Path;->close()V

    neg-int v4, v1

    int-to-float v4, v4

    invoke-virtual {v7, v4, v4}, Landroid/graphics/RectF;->inset(FF)V

    aput v9, v19, v9

    iget v4, v0, Lk9/a;->d:I

    aput v4, v19, v16

    iget v4, v0, Lk9/a;->e:I

    aput v4, v19, v14

    iget v4, v0, Lk9/a;->f:I

    aput v4, v19, v13

    :goto_69
    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v4

    const/high16 v9, 0x40000000    # 2.0f

    div-float v18, v4, v9

    cmpg-float v4, v18, v10

    if-gtz v4, :cond_76

    return-void

    :cond_76
    int-to-float v1, v1

    div-float v1, v1, v18

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v1, v4, v1

    sub-float v10, v4, v1

    div-float/2addr v10, v9

    add-float/2addr v10, v1

    sget-object v20, Lk9/a;->l:[F

    aput v1, v20, v16

    aput v10, v20, v14

    new-instance v15, Landroid/graphics/RadialGradient;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v16

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerY()F

    move-result v17

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v15 .. v21}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {v3}, Landroid/graphics/Canvas;->save()I

    move-object/from16 v1, p1

    invoke-virtual {v3, v1}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v9

    div-float/2addr v1, v9

    invoke-virtual {v3, v4, v1}, Landroid/graphics/Canvas;->scale(FF)V

    if-nez v11, :cond_b9

    sget-object v1, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    invoke-virtual {v3, v12, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;Landroid/graphics/Region$Op;)Z

    iget-object v0, v0, Lk9/a;->h:Landroid/graphics/Paint;

    invoke-virtual {v3, v12, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_b9
    move-object v4, v7

    const/4 v7, 0x1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

###### Class l9.n.b (l9.n$b)
.class public final Ll9/n$b;
.super Ll9/n$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final c:Ll9/n$d;

.field public final d:F

.field public final e:F


# direct methods
.method public constructor <init>(Ll9/n$d;FF)V
    .registers 4

    invoke-direct {p0}, Ll9/n$f;-><init>()V

    iput-object p1, p0, Ll9/n$b;->c:Ll9/n$d;

    iput p2, p0, Ll9/n$b;->d:F

    iput p3, p0, Ll9/n$b;->e:F

    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/Matrix;Lk9/a;ILandroid/graphics/Canvas;)V
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p4

    iget-object v4, v0, Ll9/n$b;->c:Ll9/n$d;

    iget v5, v4, Ll9/n$d;->c:F

    iget v6, v0, Ll9/n$b;->e:F

    sub-float/2addr v5, v6

    iget v4, v4, Ll9/n$d;->b:F

    iget v7, v0, Ll9/n$b;->d:F

    sub-float/2addr v4, v7

    new-instance v8, Landroid/graphics/RectF;

    float-to-double v9, v5

    float-to-double v4, v4

    invoke-static {v9, v10, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    double-to-float v4, v4

    const/4 v5, 0x0

    invoke-direct {v8, v5, v5, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, v0, Ll9/n$f;->a:Landroid/graphics/Matrix;

    move-object/from16 v9, p1

    invoke-virtual {v4, v9}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    invoke-virtual {v4, v7, v6}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    invoke-virtual {v0}, Ll9/n$b;->b()F

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Matrix;->preRotate(F)Z

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v6, v8, Landroid/graphics/RectF;->bottom:F

    int-to-float v7, v2

    add-float/2addr v6, v7

    iput v6, v8, Landroid/graphics/RectF;->bottom:F

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {v8, v5, v2}, Landroid/graphics/RectF;->offset(FF)V

    const/4 v2, 0x0

    iget v5, v1, Lk9/a;->f:I

    sget-object v14, Lk9/a;->i:[I

    aput v5, v14, v2

    const/4 v2, 0x1

    iget v5, v1, Lk9/a;->e:I

    aput v5, v14, v2

    const/4 v2, 0x2

    iget v5, v1, Lk9/a;->d:I

    aput v5, v14, v2

    iget-object v1, v1, Lk9/a;->c:Landroid/graphics/Paint;

    new-instance v9, Landroid/graphics/LinearGradient;

    iget v10, v8, Landroid/graphics/RectF;->left:F

    iget v11, v8, Landroid/graphics/RectF;->top:F

    iget v13, v8, Landroid/graphics/RectF;->bottom:F

    sget-object v15, Lk9/a;->j:[F

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v12, v10

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {v3}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v3, v4}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    invoke-virtual {v3, v8, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual {v3}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public final b()F
    .registers 4

    iget-object v0, p0, Ll9/n$b;->c:Ll9/n$d;

    iget v1, v0, Ll9/n$d;->c:F

    iget v2, p0, Ll9/n$b;->e:F

    sub-float/2addr v1, v2

    iget v0, v0, Ll9/n$d;->b:F

    iget v2, p0, Ll9/n$b;->d:F

    sub-float/2addr v0, v2

    div-float/2addr v1, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->atan(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

###### Class l9.n.c (l9.n$c)
.class public final Ll9/n$c;
.super Ll9/n$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# static fields
.field public static final h:Landroid/graphics/RectF;


# instance fields
.field public final b:F
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public final c:F
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public final d:F
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public final e:F
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public f:F
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public g:F
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ll9/n$c;->h:Landroid/graphics/RectF;

    return-void
.end method

.method public constructor <init>(FFFF)V
    .registers 5

    invoke-direct {p0}, Ll9/n$e;-><init>()V

    iput p1, p0, Ll9/n$c;->b:F

    iput p2, p0, Ll9/n$c;->c:F

    iput p3, p0, Ll9/n$c;->d:F

    iput p4, p0, Ll9/n$c;->e:F

    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/Matrix;Landroid/graphics/Path;)V
    .registers 8

    iget-object v0, p0, Ll9/n$e;->a:Landroid/graphics/Matrix;

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    invoke-virtual {p2, v0}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    iget v0, p0, Ll9/n$c;->d:F

    iget v1, p0, Ll9/n$c;->e:F

    sget-object v2, Ll9/n$c;->h:Landroid/graphics/RectF;

    iget v3, p0, Ll9/n$c;->b:F

    iget v4, p0, Ll9/n$c;->c:F

    invoke-virtual {v2, v3, v4, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    iget v0, p0, Ll9/n$c;->f:F

    iget v1, p0, Ll9/n$c;->g:F

    const/4 v3, 0x0

    invoke-virtual {p2, v2, v0, v1, v3}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    invoke-virtual {p2, p1}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    return-void
.end method

###### Class l9.n.d (l9.n$d)
.class public final Ll9/n$d;
.super Ll9/n$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public b:F

.field public c:F


# virtual methods
.method public final a(Landroid/graphics/Matrix;Landroid/graphics/Path;)V
    .registers 5

    iget-object v0, p0, Ll9/n$e;->a:Landroid/graphics/Matrix;

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    invoke-virtual {p2, v0}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    iget v0, p0, Ll9/n$d;->b:F

    iget v1, p0, Ll9/n$d;->c:F

    invoke-virtual {p2, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {p2, p1}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    return-void
.end method

###### Class l9.n.e (l9.n$e)
.class public abstract Ll9/n$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "e"
.end annotation


# instance fields
.field public final a:Landroid/graphics/Matrix;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ll9/n$e;->a:Landroid/graphics/Matrix;

    return-void
.end method


# virtual methods
.method public abstract a(Landroid/graphics/Matrix;Landroid/graphics/Path;)V
.end method

###### Class l9.n.f (l9.n$f)
.class public abstract Ll9/n$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "f"
.end annotation


# static fields
.field public static final b:Landroid/graphics/Matrix;


# instance fields
.field public final a:Landroid/graphics/Matrix;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Ll9/n$f;->b:Landroid/graphics/Matrix;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ll9/n$f;->a:Landroid/graphics/Matrix;

    return-void
.end method


# virtual methods
.method public abstract a(Landroid/graphics/Matrix;Lk9/a;ILandroid/graphics/Canvas;)V
.end method
