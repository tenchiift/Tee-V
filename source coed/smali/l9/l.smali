###### Class l9.l (l9.l)
.class public final Ll9/l;
.super Ljava/lang/Object;


# instance fields
.field public final a:[Ll9/n;

.field public final b:[Landroid/graphics/Matrix;

.field public final c:[Landroid/graphics/Matrix;

.field public final d:Landroid/graphics/PointF;

.field public final e:Landroid/graphics/Path;

.field public final f:Landroid/graphics/Path;

.field public final g:Ll9/n;

.field public final h:[F

.field public final i:[F

.field public final j:Landroid/graphics/Path;

.field public final k:Landroid/graphics/Path;

.field public final l:Z


# direct methods
.method public constructor <init>()V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    new-array v1, v0, [Ll9/n;

    iput-object v1, p0, Ll9/l;->a:[Ll9/n;

    new-array v1, v0, [Landroid/graphics/Matrix;

    iput-object v1, p0, Ll9/l;->b:[Landroid/graphics/Matrix;

    new-array v1, v0, [Landroid/graphics/Matrix;

    iput-object v1, p0, Ll9/l;->c:[Landroid/graphics/Matrix;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1}, Landroid/graphics/PointF;-><init>()V

    iput-object v1, p0, Ll9/l;->d:Landroid/graphics/PointF;

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Ll9/l;->e:Landroid/graphics/Path;

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Ll9/l;->f:Landroid/graphics/Path;

    new-instance v1, Ll9/n;

    invoke-direct {v1}, Ll9/n;-><init>()V

    iput-object v1, p0, Ll9/l;->g:Ll9/n;

    const/4 v1, 0x2

    new-array v2, v1, [F

    iput-object v2, p0, Ll9/l;->h:[F

    new-array v1, v1, [F

    iput-object v1, p0, Ll9/l;->i:[F

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Ll9/l;->j:Landroid/graphics/Path;

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Ll9/l;->k:Landroid/graphics/Path;

    const/4 v1, 0x1

    iput-boolean v1, p0, Ll9/l;->l:Z

    const/4 v1, 0x0

    :goto_47
    if-ge v1, v0, :cond_67

    iget-object v2, p0, Ll9/l;->a:[Ll9/n;

    new-instance v3, Ll9/n;

    invoke-direct {v3}, Ll9/n;-><init>()V

    aput-object v3, v2, v1

    iget-object v2, p0, Ll9/l;->b:[Landroid/graphics/Matrix;

    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    aput-object v3, v2, v1

    iget-object v2, p0, Ll9/l;->c:[Landroid/graphics/Matrix;

    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_47

    :cond_67
    return-void
.end method


# virtual methods
.method public final a(Ll9/k;[FFLandroid/graphics/RectF;Ll9/h$b;Landroid/graphics/Path;)V
    .registers 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    invoke-virtual {v4}, Landroid/graphics/Path;->rewind()V

    iget-object v5, v0, Ll9/l;->e:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->rewind()V

    iget-object v6, v0, Ll9/l;->f:Landroid/graphics/Path;

    invoke-virtual {v6}, Landroid/graphics/Path;->rewind()V

    sget-object v7, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v6, v2, v7}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    const/4 v8, 0x0

    :goto_1d
    iget-object v9, v0, Ll9/l;->c:[Landroid/graphics/Matrix;

    const/4 v10, 0x2

    const/4 v11, 0x3

    iget-object v12, v0, Ll9/l;->h:[F

    const/4 v13, 0x4

    iget-object v14, v0, Ll9/l;->a:[Ll9/n;

    iget-object v15, v0, Ll9/l;->b:[Landroid/graphics/Matrix;

    const/16 v16, 0x0

    const/4 v7, 0x1

    if-ge v8, v13, :cond_db

    if-nez p2, :cond_41

    if-eq v8, v7, :cond_3e

    if-eq v8, v10, :cond_3b

    if-eq v8, v11, :cond_38

    iget-object v13, v1, Ll9/k;->f:Ll9/d;

    goto :goto_48

    :cond_38
    iget-object v13, v1, Ll9/k;->e:Ll9/d;

    goto :goto_48

    :cond_3b
    iget-object v13, v1, Ll9/k;->h:Ll9/d;

    goto :goto_48

    :cond_3e
    iget-object v13, v1, Ll9/k;->g:Ll9/d;

    goto :goto_48

    :cond_41
    new-instance v13, Ll9/c;

    aget v11, p2, v8

    invoke-direct {v13, v11}, Ll9/c;-><init>(F)V

    :goto_48
    if-eq v8, v7, :cond_58

    if-eq v8, v10, :cond_55

    const/4 v11, 0x3

    if-eq v8, v11, :cond_52

    iget-object v11, v1, Ll9/k;->b:Lag/h0;

    goto :goto_5a

    :cond_52
    iget-object v11, v1, Ll9/k;->a:Lag/h0;

    goto :goto_5a

    :cond_55
    iget-object v11, v1, Ll9/k;->d:Lag/h0;

    goto :goto_5a

    :cond_58
    iget-object v11, v1, Ll9/k;->c:Lag/h0;

    :goto_5a
    aget-object v10, v14, v8

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v13, v2}, Ll9/d;->a(Landroid/graphics/RectF;)F

    move-result v13

    move/from16 v7, p3

    invoke-virtual {v11, v10, v7, v13}, Lag/h0;->q(Ll9/n;FF)V

    add-int/lit8 v10, v8, 0x1

    rem-int/lit8 v11, v10, 0x4

    mul-int/lit8 v11, v11, 0x5a

    int-to-float v11, v11

    aget-object v13, v15, v8

    invoke-virtual {v13}, Landroid/graphics/Matrix;->reset()V

    iget-object v13, v0, Ll9/l;->d:Landroid/graphics/PointF;

    const/4 v7, 0x1

    if-eq v8, v7, :cond_9d

    const/4 v7, 0x2

    if-eq v8, v7, :cond_93

    const/4 v7, 0x3

    if-eq v8, v7, :cond_89

    iget v7, v2, Landroid/graphics/RectF;->right:F

    move/from16 v17, v8

    iget v8, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {v13, v7, v8}, Landroid/graphics/PointF;->set(FF)V

    goto :goto_a6

    :cond_89
    move/from16 v17, v8

    iget v7, v2, Landroid/graphics/RectF;->left:F

    iget v8, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {v13, v7, v8}, Landroid/graphics/PointF;->set(FF)V

    goto :goto_a6

    :cond_93
    move/from16 v17, v8

    iget v7, v2, Landroid/graphics/RectF;->left:F

    iget v8, v2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v13, v7, v8}, Landroid/graphics/PointF;->set(FF)V

    goto :goto_a6

    :cond_9d
    move/from16 v17, v8

    iget v7, v2, Landroid/graphics/RectF;->right:F

    iget v8, v2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v13, v7, v8}, Landroid/graphics/PointF;->set(FF)V

    :goto_a6
    aget-object v7, v15, v17

    iget v8, v13, Landroid/graphics/PointF;->x:F

    iget v13, v13, Landroid/graphics/PointF;->y:F

    invoke-virtual {v7, v8, v13}, Landroid/graphics/Matrix;->setTranslate(FF)V

    aget-object v7, v15, v17

    invoke-virtual {v7, v11}, Landroid/graphics/Matrix;->preRotate(F)Z

    aget-object v7, v14, v17

    iget v8, v7, Ll9/n;->c:F

    aput v8, v12, v16

    iget v7, v7, Ll9/n;->d:F

    const/16 v18, 0x1

    aput v7, v12, v18

    aget-object v7, v15, v17

    invoke-virtual {v7, v12}, Landroid/graphics/Matrix;->mapPoints([F)V

    aget-object v7, v9, v17

    invoke-virtual {v7}, Landroid/graphics/Matrix;->reset()V

    aget-object v7, v9, v17

    aget v8, v12, v16

    aget v12, v12, v18

    invoke-virtual {v7, v8, v12}, Landroid/graphics/Matrix;->setTranslate(FF)V

    aget-object v7, v9, v17

    invoke-virtual {v7, v11}, Landroid/graphics/Matrix;->preRotate(F)Z

    move v8, v10

    goto/16 :goto_1d

    :cond_db
    const/16 v18, 0x1

    const/4 v7, 0x0

    :goto_de
    if-ge v7, v13, :cond_24a

    aget-object v8, v14, v7

    iget v10, v8, Ll9/n;->a:F

    aput v10, v12, v16

    iget v8, v8, Ll9/n;->b:F

    aput v8, v12, v18

    aget-object v8, v15, v7

    invoke-virtual {v8, v12}, Landroid/graphics/Matrix;->mapPoints([F)V

    if-nez v7, :cond_f9

    aget v8, v12, v16

    aget v10, v12, v18

    invoke-virtual {v4, v8, v10}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_100

    :cond_f9
    aget v8, v12, v16

    aget v10, v12, v18

    invoke-virtual {v4, v8, v10}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_100
    aget-object v8, v14, v7

    aget-object v10, v15, v7

    invoke-virtual {v8, v10, v4}, Ll9/n;->b(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    if-eqz v3, :cond_132

    aget-object v8, v14, v7

    aget-object v10, v15, v7

    iget-object v11, v3, Ll9/h$b;->a:Ll9/h;

    iget-object v13, v11, Ll9/h;->e:Ljava/util/BitSet;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    invoke-virtual {v13, v7, v2}, Ljava/util/BitSet;->set(IZ)V

    iget-object v2, v11, Ll9/h;->c:[Ll9/n$f;

    iget v11, v8, Ll9/n;->f:F

    invoke-virtual {v8, v11}, Ll9/n;->a(F)V

    new-instance v11, Landroid/graphics/Matrix;

    invoke-direct {v11, v10}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    new-instance v10, Ljava/util/ArrayList;

    iget-object v8, v8, Ll9/n;->h:Ljava/util/ArrayList;

    invoke-direct {v10, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v8, Ll9/m;

    invoke-direct {v8, v10, v11}, Ll9/m;-><init>(Ljava/util/ArrayList;Landroid/graphics/Matrix;)V

    aput-object v8, v2, v7

    :cond_132
    add-int/lit8 v2, v7, 0x1

    rem-int/lit8 v8, v2, 0x4

    aget-object v10, v14, v7

    iget v11, v10, Ll9/n;->c:F

    const/16 v16, 0x0

    aput v11, v12, v16

    iget v10, v10, Ll9/n;->d:F

    const/16 v18, 0x1

    aput v10, v12, v18

    aget-object v10, v15, v7

    invoke-virtual {v10, v12}, Landroid/graphics/Matrix;->mapPoints([F)V

    aget-object v10, v14, v8

    iget v11, v10, Ll9/n;->a:F

    iget-object v13, v0, Ll9/l;->i:[F

    aput v11, v13, v16

    iget v10, v10, Ll9/n;->b:F

    aput v10, v13, v18

    aget-object v10, v15, v8

    invoke-virtual {v10, v13}, Landroid/graphics/Matrix;->mapPoints([F)V

    aget v10, v12, v16

    aget v11, v13, v16

    sub-float/2addr v10, v11

    float-to-double v10, v10

    aget v19, v12, v18

    aget v13, v13, v18

    sub-float v13, v19, v13

    move-object/from16 v19, v14

    float-to-double v13, v13

    invoke-static {v10, v11, v13, v14}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v10

    double-to-float v10, v10

    const v11, 0x3a83126f    # 0.001f

    sub-float/2addr v10, v11

    const/4 v11, 0x0

    invoke-static {v10, v11}, Ljava/lang/Math;->max(FF)F

    move-result v10

    aget-object v13, v19, v7

    iget v14, v13, Ll9/n;->c:F

    const/16 v16, 0x0

    aput v14, v12, v16

    iget v13, v13, Ll9/n;->d:F

    const/4 v14, 0x1

    aput v13, v12, v14

    aget-object v13, v15, v7

    invoke-virtual {v13, v12}, Landroid/graphics/Matrix;->mapPoints([F)V

    if-eq v7, v14, :cond_19a

    const/4 v13, 0x3

    if-eq v7, v13, :cond_19a

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->centerY()F

    move-result v13

    aget v20, v12, v14

    sub-float v13, v13, v20

    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    goto :goto_1a6

    :cond_19a
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->centerX()F

    move-result v13

    const/16 v16, 0x0

    aget v14, v12, v16

    sub-float/2addr v13, v14

    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    :goto_1a6
    const/high16 v13, 0x43870000    # 270.0f

    iget-object v14, v0, Ll9/l;->g:Ll9/n;

    invoke-virtual {v14, v11, v11, v13, v11}, Ll9/n;->d(FFFF)V

    const/4 v11, 0x1

    if-eq v7, v11, :cond_1c0

    const/4 v11, 0x2

    if-eq v7, v11, :cond_1bc

    const/4 v13, 0x3

    if-eq v7, v13, :cond_1b9

    iget-object v11, v1, Ll9/k;->j:Ll9/f;

    goto :goto_1c3

    :cond_1b9
    iget-object v11, v1, Ll9/k;->i:Ll9/f;

    goto :goto_1c3

    :cond_1bc
    const/4 v13, 0x3

    iget-object v11, v1, Ll9/k;->l:Ll9/f;

    goto :goto_1c3

    :cond_1c0
    const/4 v13, 0x3

    iget-object v11, v1, Ll9/k;->k:Ll9/f;

    :goto_1c3
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v13, 0x0

    invoke-virtual {v14, v10, v13}, Ll9/n;->c(FF)V

    iget-object v10, v0, Ll9/l;->j:Landroid/graphics/Path;

    invoke-virtual {v10}, Landroid/graphics/Path;->reset()V

    aget-object v13, v9, v7

    invoke-virtual {v14, v13, v10}, Ll9/n;->b(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    iget-boolean v13, v0, Ll9/l;->l:Z

    if-eqz v13, :cond_1e9

    instance-of v11, v11, Ll9/g;

    if-nez v11, :cond_1ec

    invoke-virtual {v0, v10, v7}, Ll9/l;->b(Landroid/graphics/Path;I)Z

    move-result v11

    if-nez v11, :cond_1ec

    invoke-virtual {v0, v10, v8}, Ll9/l;->b(Landroid/graphics/Path;I)Z

    move-result v8

    if-eqz v8, :cond_1e9

    goto :goto_1ec

    :cond_1e9
    const/16 v18, 0x1

    goto :goto_20f

    :cond_1ec
    :goto_1ec
    sget-object v8, Landroid/graphics/Path$Op;->DIFFERENCE:Landroid/graphics/Path$Op;

    invoke-virtual {v10, v10, v6, v8}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    iget v8, v14, Ll9/n;->a:F

    const/16 v16, 0x0

    aput v8, v12, v16

    iget v8, v14, Ll9/n;->b:F

    const/16 v18, 0x1

    aput v8, v12, v18

    aget-object v8, v9, v7

    invoke-virtual {v8, v12}, Landroid/graphics/Matrix;->mapPoints([F)V

    aget v8, v12, v16

    aget v10, v12, v18

    invoke-virtual {v5, v8, v10}, Landroid/graphics/Path;->moveTo(FF)V

    aget-object v8, v9, v7

    invoke-virtual {v14, v8, v5}, Ll9/n;->b(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    goto :goto_214

    :goto_20f
    aget-object v8, v9, v7

    invoke-virtual {v14, v8, v4}, Ll9/n;->b(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    :goto_214
    if-eqz v3, :cond_23d

    aget-object v8, v9, v7

    iget-object v10, v3, Ll9/h$b;->a:Ll9/h;

    iget-object v11, v10, Ll9/h;->e:Ljava/util/BitSet;

    add-int/lit8 v13, v7, 0x4

    const/4 v0, 0x0

    invoke-virtual {v11, v13, v0}, Ljava/util/BitSet;->set(IZ)V

    iget-object v10, v10, Ll9/h;->d:[Ll9/n$f;

    iget v11, v14, Ll9/n;->f:F

    invoke-virtual {v14, v11}, Ll9/n;->a(F)V

    new-instance v11, Landroid/graphics/Matrix;

    invoke-direct {v11, v8}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    new-instance v8, Ljava/util/ArrayList;

    iget-object v13, v14, Ll9/n;->h:Ljava/util/ArrayList;

    invoke-direct {v8, v13}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v13, Ll9/m;

    invoke-direct {v13, v8, v11}, Ll9/m;-><init>(Ljava/util/ArrayList;Landroid/graphics/Matrix;)V

    aput-object v13, v10, v7

    goto :goto_23e

    :cond_23d
    const/4 v0, 0x0

    :goto_23e
    move-object/from16 v0, p0

    move v7, v2

    move-object/from16 v14, v19

    const/4 v13, 0x4

    const/16 v16, 0x0

    move-object/from16 v2, p4

    goto/16 :goto_de

    :cond_24a
    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    invoke-virtual {v5}, Landroid/graphics/Path;->close()V

    invoke-virtual {v5}, Landroid/graphics/Path;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_25b

    sget-object v0, Landroid/graphics/Path$Op;->UNION:Landroid/graphics/Path$Op;

    invoke-virtual {v4, v5, v0}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    :cond_25b
    return-void
.end method

.method public final b(Landroid/graphics/Path;I)Z
    .registers 6

    iget-object v0, p0, Ll9/l;->k:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    iget-object v1, p0, Ll9/l;->a:[Ll9/n;

    aget-object v1, v1, p2

    iget-object v2, p0, Ll9/l;->b:[Landroid/graphics/Matrix;

    aget-object p2, v2, p2

    invoke-virtual {v1, p2, v0}, Ll9/n;->b(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {p1, p2, v1}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    invoke-virtual {v0, p2, v1}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    sget-object v2, Landroid/graphics/Path$Op;->INTERSECT:Landroid/graphics/Path$Op;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    invoke-virtual {p1, p2, v1}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    invoke-virtual {p2}, Landroid/graphics/RectF;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3f

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_3d

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p1

    cmpl-float p1, p1, v0

    if-lez p1, :cond_3d

    goto :goto_3f

    :cond_3d
    const/4 p1, 0x0

    return p1

    :cond_3f
    :goto_3f
    return v1
.end method

###### Class l9.l.a (l9.l$a)
.class public final Ll9/l$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static final a:Ll9/l;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ll9/l;

    invoke-direct {v0}, Ll9/l;-><init>()V

    sput-object v0, Ll9/l$a;->a:Ll9/l;

    return-void
.end method
