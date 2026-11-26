###### Class o3.h (o3.h)
.class public final Lo3/h;
.super Ljava/lang/Object;


# static fields
.field public static g:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final a:Landroid/graphics/Canvas;

.field public b:Lo3/g;

.field public c:Lo3/h$g;

.field public d:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lo3/h$g;",
            ">;"
        }
    .end annotation
.end field

.field public e:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lo3/g$i0;",
            ">;"
        }
    .end annotation
.end field

.field public f:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Landroid/graphics/Matrix;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/graphics/Canvas;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    return-void
.end method

.method public static A(Lo3/g$y;)Landroid/graphics/Path;
    .registers 6

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iget-object v1, p0, Lo3/g$y;->o:[F

    const/4 v2, 0x0

    aget v2, v1, v2

    const/4 v3, 0x1

    aget v1, v1, v3

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v1, 0x2

    :goto_11
    iget-object v2, p0, Lo3/g$y;->o:[F

    array-length v3, v2

    if-ge v1, v3, :cond_22

    aget v3, v2, v1

    add-int/lit8 v4, v1, 0x1

    aget v2, v2, v4

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v1, v1, 0x2

    goto :goto_11

    :cond_22
    instance-of v1, p0, Lo3/g$z;

    if-eqz v1, :cond_29

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    :cond_29
    iget-object v1, p0, Lo3/g$j0;->h:Lo3/g$a;

    if-nez v1, :cond_33

    invoke-static {v0}, Lo3/h;->c(Landroid/graphics/Path;)Lo3/g$a;

    move-result-object v1

    iput-object v1, p0, Lo3/g$j0;->h:Lo3/g$a;

    :cond_33
    return-object v0
.end method

.method public static O(Lo3/h$g;ZLo3/g$n0;)V
    .registers 5

    iget-object v0, p0, Lo3/h$g;->a:Lo3/g$d0;

    if-eqz p1, :cond_7

    iget-object v0, v0, Lo3/g$d0;->d:Ljava/lang/Float;

    goto :goto_9

    :cond_7
    iget-object v0, v0, Lo3/g$d0;->f:Ljava/lang/Float;

    :goto_9
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    instance-of v1, p2, Lo3/g$e;

    if-eqz v1, :cond_16

    check-cast p2, Lo3/g$e;

    iget p2, p2, Lo3/g$e;->a:I

    goto :goto_20

    :cond_16
    instance-of p2, p2, Lo3/g$f;

    if-eqz p2, :cond_31

    iget-object p2, p0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object p2, p2, Lo3/g$d0;->n:Lo3/g$e;

    iget p2, p2, Lo3/g$e;->a:I

    :goto_20
    invoke-static {p2, v0}, Lo3/h;->i(IF)I

    move-result p2

    if-eqz p1, :cond_2c

    iget-object p0, p0, Lo3/h$g;->d:Landroid/graphics/Paint;

    invoke-virtual {p0, p2}, Landroid/graphics/Paint;->setColor(I)V

    return-void

    :cond_2c
    iget-object p0, p0, Lo3/h$g;->e:Landroid/graphics/Paint;

    invoke-virtual {p0, p2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_31
    return-void
.end method

.method public static a(FFFFFZZFFLo3/g$w;)V
    .registers 46

    move/from16 v0, p4

    move/from16 v1, p6

    move/from16 v3, p8

    cmpl-float v4, p0, p7

    if-nez v4, :cond_10

    cmpl-float v4, p1, v3

    if-nez v4, :cond_10

    goto/16 :goto_235

    :cond_10
    const/4 v4, 0x0

    cmpl-float v5, p2, v4

    if-eqz v5, :cond_19

    cmpl-float v4, p3, v4

    if-nez v4, :cond_1f

    :cond_19
    move/from16 v2, p7

    move-object/from16 v0, p9

    goto/16 :goto_236

    :cond_1f
    invoke-static/range {p2 .. p2}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static/range {p3 .. p3}, Ljava/lang/Math;->abs(F)F

    move-result v5

    float-to-double v6, v0

    const-wide v8, 0x4076800000000000L    # 360.0

    rem-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    sub-float v10, p0, p7

    float-to-double v10, v10

    const-wide/high16 v12, 0x4000000000000000L    # 2.0

    div-double/2addr v10, v12

    sub-float v14, p1, v3

    float-to-double v14, v14

    div-double/2addr v14, v12

    mul-double v16, v8, v10

    mul-double v18, v6, v14

    move-wide/from16 p2, v12

    add-double v12, v18, v16

    move-wide/from16 v16, v8

    neg-double v8, v6

    mul-double v8, v8, v10

    mul-double v10, v16, v14

    add-double/2addr v10, v8

    mul-float v8, v4, v4

    float-to-double v8, v8

    mul-float v14, v5, v5

    float-to-double v14, v14

    mul-double v18, v12, v12

    mul-double v20, v10, v10

    div-double v22, v18, v8

    div-double v24, v20, v14

    add-double v24, v24, v22

    const-wide v22, 0x3fefffeb074a771dL    # 0.99999

    cmpl-double v26, v24, v22

    if-lez v26, :cond_86

    invoke-static/range {v24 .. v25}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    const-wide v14, 0x3ff0000a7c5ac472L    # 1.00001

    mul-double v8, v8, v14

    float-to-double v14, v4

    mul-double v14, v14, v8

    double-to-float v4, v14

    float-to-double v14, v5

    mul-double v8, v8, v14

    double-to-float v5, v8

    mul-float v8, v4, v4

    float-to-double v8, v8

    mul-float v14, v5, v5

    float-to-double v14, v14

    :cond_86
    const-wide/high16 v22, -0x4010000000000000L    # -1.0

    const-wide/high16 v24, 0x3ff0000000000000L    # 1.0

    move-wide/from16 v26, v6

    move/from16 v6, p5

    if-ne v6, v1, :cond_93

    move-wide/from16 v6, v22

    goto :goto_95

    :cond_93
    move-wide/from16 v6, v24

    :goto_95
    mul-double v28, v8, v14

    mul-double v8, v8, v20

    sub-double v28, v28, v8

    mul-double v14, v14, v18

    sub-double v28, v28, v14

    add-double/2addr v8, v14

    div-double v28, v28, v8

    const-wide/16 v8, 0x0

    cmpg-double v14, v28, v8

    if-gez v14, :cond_aa

    move-wide/from16 v28, v8

    :cond_aa
    invoke-static/range {v28 .. v29}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v14

    mul-double v14, v14, v6

    float-to-double v6, v4

    mul-double v18, v6, v10

    move-wide/from16 v20, v8

    float-to-double v8, v5

    div-double v18, v18, v8

    mul-double v18, v18, v14

    mul-double v28, v8, v12

    move-wide/from16 v30, v6

    div-double v6, v28, v30

    neg-double v6, v6

    mul-double v14, v14, v6

    add-float v6, p0, p7

    float-to-double v6, v6

    div-double v6, v6, p2

    add-float v1, p1, v3

    move-wide/from16 v28, v6

    float-to-double v6, v1

    div-double v6, v6, p2

    mul-double v32, v16, v18

    mul-double v34, v26, v14

    sub-double v32, v32, v34

    move-wide/from16 p0, v6

    add-double v6, v32, v28

    mul-double v26, v26, v18

    mul-double v16, v16, v14

    add-double v16, v16, v26

    move-wide/from16 v26, v8

    add-double v8, v16, p0

    sub-double v16, v12, v18

    div-double v16, v16, v30

    sub-double v28, v10, v14

    div-double v28, v28, v26

    neg-double v12, v12

    sub-double v12, v12, v18

    div-double v12, v12, v30

    neg-double v10, v10

    sub-double/2addr v10, v14

    div-double v10, v10, v26

    mul-double v14, v16, v16

    mul-double v18, v28, v28

    add-double v18, v18, v14

    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v14

    cmpg-double v1, v28, v20

    if-gez v1, :cond_105

    move-wide/from16 v26, v22

    goto :goto_107

    :cond_105
    move-wide/from16 v26, v24

    :goto_107
    div-double v14, v16, v14

    invoke-static {v14, v15}, Ljava/lang/Math;->acos(D)D

    move-result-wide v14

    mul-double v14, v14, v26

    mul-double v26, v12, v12

    mul-double v30, v10, v10

    add-double v30, v30, v26

    mul-double v30, v30, v18

    invoke-static/range {v30 .. v31}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v18

    mul-double v26, v16, v12

    mul-double v30, v28, v10

    add-double v30, v30, v26

    mul-double v16, v16, v10

    mul-double v28, v28, v12

    sub-double v16, v16, v28

    cmpg-double v1, v16, v20

    if-gez v1, :cond_12e

    move-wide/from16 v10, v22

    goto :goto_130

    :cond_12e
    move-wide/from16 v10, v24

    :goto_130
    div-double v30, v30, v18

    const-wide v12, 0x400921fb54442d18L    # Math.PI

    cmpg-double v1, v30, v22

    if-gez v1, :cond_13e

    move-wide/from16 v16, v12

    goto :goto_149

    :cond_13e
    cmpl-double v1, v30, v24

    if-lez v1, :cond_145

    move-wide/from16 v16, v20

    goto :goto_149

    :cond_145
    invoke-static/range {v30 .. v31}, Ljava/lang/Math;->acos(D)D

    move-result-wide v16

    :goto_149
    mul-double v10, v10, v16

    const-wide v16, 0x401921fb54442d18L    # 6.283185307179586

    if-nez p6, :cond_159

    cmpl-double v1, v10, v20

    if-lez v1, :cond_159

    sub-double v10, v10, v16

    goto :goto_161

    :cond_159
    if-eqz p6, :cond_161

    cmpg-double v1, v10, v20

    if-gez v1, :cond_161

    add-double v10, v10, v16

    :cond_161
    :goto_161
    rem-double v10, v10, v16

    rem-double v14, v14, v16

    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v16

    mul-double v16, v16, p2

    div-double v16, v16, v12

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v12

    double-to-int v1, v12

    int-to-double v12, v1

    div-double/2addr v10, v12

    div-double v12, v10, p2

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v16

    const-wide v18, 0x3ff5555555555555L    # 1.3333333333333333

    mul-double v16, v16, v18

    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    add-double v12, v12, v24

    div-double v16, v16, v12

    mul-int/lit8 v12, v1, 0x6

    new-array v13, v12, [F

    const/16 v18, 0x0

    move-wide/from16 p0, v10

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_193
    if-ge v10, v1, :cond_1ed

    move-wide/from16 p2, v14

    int-to-double v14, v10

    mul-double v14, v14, p0

    add-double v14, v14, p2

    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v19

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v21

    add-int/lit8 v23, v11, 0x1

    mul-double v24, v16, v21

    move/from16 v26, v10

    move/from16 p5, v11

    sub-double v10, v19, v24

    double-to-float v10, v10

    aput v10, v13, p5

    add-int/lit8 v11, p5, 0x2

    mul-double v19, v19, v16

    move/from16 p6, v11

    add-double v10, v19, v21

    double-to-float v10, v10

    aput v10, v13, v23

    add-double v14, v14, p0

    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    add-int/lit8 v19, p5, 0x3

    mul-double v20, v16, v14

    move/from16 v22, v1

    add-double v1, v20, v10

    double-to-float v1, v1

    aput v1, v13, p6

    add-int/lit8 v1, p5, 0x4

    mul-double v20, v16, v10

    move/from16 p6, v1

    sub-double v1, v14, v20

    double-to-float v1, v1

    aput v1, v13, v19

    add-int/lit8 v1, p5, 0x5

    double-to-float v2, v10

    aput v2, v13, p6

    add-int/lit8 v11, p5, 0x6

    double-to-float v2, v14

    aput v2, v13, v1

    add-int/lit8 v10, v26, 0x1

    move-wide/from16 v14, p2

    move/from16 v1, v22

    goto :goto_193

    :cond_1ed
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Matrix;->postScale(FF)Z

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->postRotate(F)Z

    double-to-float v0, v6

    double-to-float v2, v8

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    invoke-virtual {v1, v13}, Landroid/graphics/Matrix;->mapPoints([F)V

    add-int/lit8 v0, v12, -0x2

    aput p7, v13, v0

    add-int/lit8 v0, v12, -0x1

    aput v3, v13, v0

    const/4 v0, 0x0

    :goto_209
    if-ge v0, v12, :cond_235

    aget v1, v13, v0

    add-int/lit8 v2, v0, 0x1

    aget v2, v13, v2

    add-int/lit8 v3, v0, 0x2

    aget v3, v13, v3

    add-int/lit8 v4, v0, 0x3

    aget v4, v13, v4

    add-int/lit8 v5, v0, 0x4

    aget v5, v13, v5

    add-int/lit8 v6, v0, 0x5

    aget v6, v13, v6

    move-object/from16 p0, p9

    move/from16 p1, v1

    move/from16 p2, v2

    move/from16 p3, v3

    move/from16 p4, v4

    move/from16 p5, v5

    move/from16 p6, v6

    invoke-interface/range {p0 .. p6}, Lo3/g$w;->c(FFFFFF)V

    add-int/lit8 v0, v0, 0x6

    goto :goto_209

    :cond_235
    :goto_235
    return-void

    :goto_236
    invoke-interface {v0, v2, v3}, Lo3/g$w;->e(FF)V

    return-void
.end method

.method public static c(Landroid/graphics/Path;)Lo3/g$a;
    .registers 5

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    new-instance p0, Lo3/g$a;

    iget v1, v0, Landroid/graphics/RectF;->left:F

    iget v2, v0, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    invoke-direct {p0, v1, v2, v3, v0}, Lo3/g$a;-><init>(FFFF)V

    return-object p0
.end method

.method public static e(Lo3/g$a;Lo3/g$a;Lo3/e;)Landroid/graphics/Matrix;
    .registers 12

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    if-eqz p2, :cond_8c

    iget-object v1, p2, Lo3/e;->a:Lo3/e$a;

    if-nez v1, :cond_d

    goto/16 :goto_8c

    :cond_d
    iget v2, p0, Lo3/g$a;->c:F

    iget v3, p1, Lo3/g$a;->c:F

    div-float/2addr v2, v3

    iget v3, p0, Lo3/g$a;->d:F

    iget v4, p1, Lo3/g$a;->d:F

    div-float/2addr v3, v4

    iget v4, p1, Lo3/g$a;->a:F

    neg-float v4, v4

    iget v5, p1, Lo3/g$a;->b:F

    neg-float v5, v5

    sget-object v6, Lo3/e;->c:Lo3/e;

    invoke-virtual {p2, v6}, Lo3/e;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_33

    iget p1, p0, Lo3/g$a;->a:F

    iget p0, p0, Lo3/g$a;->b:F

    invoke-virtual {v0, p1, p0}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Matrix;->preScale(FF)Z

    invoke-virtual {v0, v4, v5}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    return-object v0

    :cond_33
    iget-object p2, p2, Lo3/e;->b:Lo3/e$b;

    sget-object v6, Lo3/e$b;->b:Lo3/e$b;

    if-ne p2, v6, :cond_3e

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result p2

    goto :goto_42

    :cond_3e
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result p2

    :goto_42
    iget v2, p0, Lo3/g$a;->c:F

    div-float/2addr v2, p2

    iget v3, p0, Lo3/g$a;->d:F

    div-float/2addr v3, p2

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v6

    const/4 v7, 0x2

    const/high16 v8, 0x40000000    # 2.0f

    if-eq v6, v7, :cond_68

    const/4 v7, 0x3

    if-eq v6, v7, :cond_63

    const/4 v7, 0x5

    if-eq v6, v7, :cond_68

    const/4 v7, 0x6

    if-eq v6, v7, :cond_63

    const/16 v7, 0x8

    if-eq v6, v7, :cond_68

    const/16 v7, 0x9

    if-eq v6, v7, :cond_63

    goto :goto_6d

    :cond_63
    iget v6, p1, Lo3/g$a;->c:F

    sub-float/2addr v6, v2

    :goto_66
    sub-float/2addr v4, v6

    goto :goto_6d

    :cond_68
    iget v6, p1, Lo3/g$a;->c:F

    sub-float/2addr v6, v2

    div-float/2addr v6, v8

    goto :goto_66

    :goto_6d
    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    packed-switch v1, :pswitch_data_8e

    goto :goto_7f

    :pswitch_75
    iget p1, p1, Lo3/g$a;->d:F

    sub-float/2addr p1, v3

    :goto_78
    sub-float/2addr v5, p1

    goto :goto_7f

    :pswitch_7a
    iget p1, p1, Lo3/g$a;->d:F

    sub-float/2addr p1, v3

    div-float/2addr p1, v8

    goto :goto_78

    :goto_7f
    iget p1, p0, Lo3/g$a;->a:F

    iget p0, p0, Lo3/g$a;->b:F

    invoke-virtual {v0, p1, p0}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    invoke-virtual {v0, p2, p2}, Landroid/graphics/Matrix;->preScale(FF)Z

    invoke-virtual {v0, v4, v5}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    :cond_8c
    :goto_8c
    return-object v0

    nop

    :pswitch_data_8e
    .packed-switch 0x4
        :pswitch_7a
        :pswitch_7a
        :pswitch_7a
        :pswitch_75
        :pswitch_75
        :pswitch_75
    .end packed-switch
.end method

.method public static h(Ljava/lang/String;Ljava/lang/Integer;Lo3/g$d0$b;)Landroid/graphics/Typeface;
    .registers 8

    sget-object v0, Lo3/g$d0$b;->b:Lo3/g$d0$b;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p2, v0, :cond_8

    const/4 p2, 0x1

    goto :goto_9

    :cond_8
    const/4 p2, 0x0

    :goto_9
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/16 v0, 0x1f4

    const/4 v3, 0x2

    const/4 v4, 0x3

    if-le p1, v0, :cond_19

    if-eqz p2, :cond_17

    const/4 p1, 0x3

    goto :goto_1e

    :cond_17
    const/4 p1, 0x1

    goto :goto_1e

    :cond_19
    if-eqz p2, :cond_1d

    const/4 p1, 0x2

    goto :goto_1e

    :cond_1d
    const/4 p1, 0x0

    :goto_1e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p2

    const/4 v0, -0x1

    sparse-switch p2, :sswitch_data_88

    :goto_29
    const/4 v1, -0x1

    goto :goto_60

    :sswitch_2b
    const-string p2, "cursive"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34

    goto :goto_29

    :cond_34
    const/4 v1, 0x4

    goto :goto_60

    :sswitch_36
    const-string p2, "serif"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3f

    goto :goto_29

    :cond_3f
    const/4 v1, 0x3

    goto :goto_60

    :sswitch_41
    const-string p2, "fantasy"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4a

    goto :goto_29

    :cond_4a
    const/4 v1, 0x2

    goto :goto_60

    :sswitch_4c
    const-string p2, "monospace"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_55

    goto :goto_29

    :cond_55
    const/4 v1, 0x1

    goto :goto_60

    :sswitch_57
    const-string p2, "sans-serif"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_60

    goto :goto_29

    :cond_60
    :goto_60
    packed-switch v1, :pswitch_data_9e

    const/4 p0, 0x0

    return-object p0

    :pswitch_65
    sget-object p0, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    invoke-static {p0, p1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0

    :pswitch_6c
    sget-object p0, Landroid/graphics/Typeface;->SERIF:Landroid/graphics/Typeface;

    invoke-static {p0, p1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0

    :pswitch_73
    sget-object p0, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    invoke-static {p0, p1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0

    :pswitch_7a
    sget-object p0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-static {p0, p1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0

    :pswitch_81
    sget-object p0, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    invoke-static {p0, p1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0

    :sswitch_data_88
    .sparse-switch
        -0x5b97f43d -> :sswitch_57
        -0x5559f3fd -> :sswitch_4c
        -0x407a00da -> :sswitch_41
        0x684317d -> :sswitch_36
        0x432c41c5 -> :sswitch_2b
    .end sparse-switch

    :pswitch_data_9e
    .packed-switch 0x0
        :pswitch_81
        :pswitch_7a
        :pswitch_73
        :pswitch_6c
        :pswitch_65
    .end packed-switch
.end method

.method public static i(IF)I
    .registers 4

    shr-int/lit8 v0, p0, 0x18

    const/16 v1, 0xff

    and-int/2addr v0, v1

    int-to-float v0, v0

    mul-float v0, v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    if-gez p1, :cond_10

    const/4 v1, 0x0

    goto :goto_14

    :cond_10
    if-le p1, v1, :cond_13

    goto :goto_14

    :cond_13
    move v1, p1

    :goto_14
    shl-int/lit8 p1, v1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method public static varargs o(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    const-string v0, "SVGAndroidRenderer"

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static q(Lo3/g$i;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lo3/g$m0;->a:Lo3/g;

    invoke-virtual {v0, p1}, Lo3/g;->d(Ljava/lang/String;)Lo3/g$k0;

    move-result-object v0

    if-nez v0, :cond_21

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Gradient reference \'"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' not found"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SVGAndroidRenderer"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_21
    instance-of v1, v0, Lo3/g$i;

    const/4 v2, 0x0

    if-nez v1, :cond_2e

    const-string p0, "Gradient href attributes must point to other gradient elements"

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lo3/h;->o(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_2e
    if-ne v0, p0, :cond_3b

    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/Object;

    aput-object p1, p0, v2

    const-string p1, "Circular reference in gradient href attribute \'%s\'"

    invoke-static {p1, p0}, Lo3/h;->o(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_3b
    move-object p1, v0

    check-cast p1, Lo3/g$i;

    iget-object v1, p0, Lo3/g$i;->i:Ljava/lang/Boolean;

    if-nez v1, :cond_46

    iget-object v1, p1, Lo3/g$i;->i:Ljava/lang/Boolean;

    iput-object v1, p0, Lo3/g$i;->i:Ljava/lang/Boolean;

    :cond_46
    iget-object v1, p0, Lo3/g$i;->j:Landroid/graphics/Matrix;

    if-nez v1, :cond_4e

    iget-object v1, p1, Lo3/g$i;->j:Landroid/graphics/Matrix;

    iput-object v1, p0, Lo3/g$i;->j:Landroid/graphics/Matrix;

    :cond_4e
    iget-object v1, p0, Lo3/g$i;->k:Lo3/g$j;

    if-nez v1, :cond_56

    iget-object v1, p1, Lo3/g$i;->k:Lo3/g$j;

    iput-object v1, p0, Lo3/g$i;->k:Lo3/g$j;

    :cond_56
    iget-object v1, p0, Lo3/g$i;->h:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_62

    iget-object v1, p1, Lo3/g$i;->h:Ljava/util/List;

    iput-object v1, p0, Lo3/g$i;->h:Ljava/util/List;

    :cond_62
    :try_start_62
    instance-of v1, p0, Lo3/g$l0;

    if-eqz v1, :cond_8e

    move-object v1, p0

    check-cast v1, Lo3/g$l0;

    check-cast v0, Lo3/g$l0;

    iget-object v2, v1, Lo3/g$l0;->m:Lo3/g$o;

    if-nez v2, :cond_73

    iget-object v2, v0, Lo3/g$l0;->m:Lo3/g$o;

    iput-object v2, v1, Lo3/g$l0;->m:Lo3/g$o;

    :cond_73
    iget-object v2, v1, Lo3/g$l0;->n:Lo3/g$o;

    if-nez v2, :cond_7b

    iget-object v2, v0, Lo3/g$l0;->n:Lo3/g$o;

    iput-object v2, v1, Lo3/g$l0;->n:Lo3/g$o;

    :cond_7b
    iget-object v2, v1, Lo3/g$l0;->o:Lo3/g$o;

    if-nez v2, :cond_83

    iget-object v2, v0, Lo3/g$l0;->o:Lo3/g$o;

    iput-object v2, v1, Lo3/g$l0;->o:Lo3/g$o;

    :cond_83
    iget-object v2, v1, Lo3/g$l0;->p:Lo3/g$o;

    if-nez v2, :cond_96

    iget-object v0, v0, Lo3/g$l0;->p:Lo3/g$o;

    iput-object v0, v1, Lo3/g$l0;->p:Lo3/g$o;

    goto :goto_96

    :catch_8c
    nop

    goto :goto_96

    :cond_8e
    move-object v1, p0

    check-cast v1, Lo3/g$p0;

    check-cast v0, Lo3/g$p0;

    invoke-static {v1, v0}, Lo3/h;->r(Lo3/g$p0;Lo3/g$p0;)V
    :try_end_96
    .catch Ljava/lang/ClassCastException; {:try_start_62 .. :try_end_96} :catch_8c

    :cond_96
    :goto_96
    iget-object p1, p1, Lo3/g$i;->l:Ljava/lang/String;

    if-eqz p1, :cond_9d

    invoke-static {p0, p1}, Lo3/h;->q(Lo3/g$i;Ljava/lang/String;)V

    :cond_9d
    return-void
.end method

.method public static r(Lo3/g$p0;Lo3/g$p0;)V
    .registers 3

    iget-object v0, p0, Lo3/g$p0;->m:Lo3/g$o;

    if-nez v0, :cond_8

    iget-object v0, p1, Lo3/g$p0;->m:Lo3/g$o;

    iput-object v0, p0, Lo3/g$p0;->m:Lo3/g$o;

    :cond_8
    iget-object v0, p0, Lo3/g$p0;->n:Lo3/g$o;

    if-nez v0, :cond_10

    iget-object v0, p1, Lo3/g$p0;->n:Lo3/g$o;

    iput-object v0, p0, Lo3/g$p0;->n:Lo3/g$o;

    :cond_10
    iget-object v0, p0, Lo3/g$p0;->o:Lo3/g$o;

    if-nez v0, :cond_18

    iget-object v0, p1, Lo3/g$p0;->o:Lo3/g$o;

    iput-object v0, p0, Lo3/g$p0;->o:Lo3/g$o;

    :cond_18
    iget-object v0, p0, Lo3/g$p0;->p:Lo3/g$o;

    if-nez v0, :cond_20

    iget-object v0, p1, Lo3/g$p0;->p:Lo3/g$o;

    iput-object v0, p0, Lo3/g$p0;->p:Lo3/g$o;

    :cond_20
    iget-object v0, p0, Lo3/g$p0;->q:Lo3/g$o;

    if-nez v0, :cond_28

    iget-object p1, p1, Lo3/g$p0;->q:Lo3/g$o;

    iput-object p1, p0, Lo3/g$p0;->q:Lo3/g$o;

    :cond_28
    return-void
.end method

.method public static s(Lo3/g$x;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lo3/g$m0;->a:Lo3/g;

    invoke-virtual {v0, p1}, Lo3/g;->d(Ljava/lang/String;)Lo3/g$k0;

    move-result-object v0

    if-nez v0, :cond_21

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Pattern reference \'"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' not found"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SVGAndroidRenderer"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_21
    instance-of v1, v0, Lo3/g$x;

    const/4 v2, 0x0

    if-nez v1, :cond_2e

    const-string p0, "Pattern href attributes must point to other pattern elements"

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lo3/h;->o(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_2e
    if-ne v0, p0, :cond_3b

    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/Object;

    aput-object p1, p0, v2

    const-string p1, "Circular reference in pattern href attribute \'%s\'"

    invoke-static {p1, p0}, Lo3/h;->o(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_3b
    check-cast v0, Lo3/g$x;

    iget-object p1, p0, Lo3/g$x;->p:Ljava/lang/Boolean;

    if-nez p1, :cond_45

    iget-object p1, v0, Lo3/g$x;->p:Ljava/lang/Boolean;

    iput-object p1, p0, Lo3/g$x;->p:Ljava/lang/Boolean;

    :cond_45
    iget-object p1, p0, Lo3/g$x;->q:Ljava/lang/Boolean;

    if-nez p1, :cond_4d

    iget-object p1, v0, Lo3/g$x;->q:Ljava/lang/Boolean;

    iput-object p1, p0, Lo3/g$x;->q:Ljava/lang/Boolean;

    :cond_4d
    iget-object p1, p0, Lo3/g$x;->r:Landroid/graphics/Matrix;

    if-nez p1, :cond_55

    iget-object p1, v0, Lo3/g$x;->r:Landroid/graphics/Matrix;

    iput-object p1, p0, Lo3/g$x;->r:Landroid/graphics/Matrix;

    :cond_55
    iget-object p1, p0, Lo3/g$x;->s:Lo3/g$o;

    if-nez p1, :cond_5d

    iget-object p1, v0, Lo3/g$x;->s:Lo3/g$o;

    iput-object p1, p0, Lo3/g$x;->s:Lo3/g$o;

    :cond_5d
    iget-object p1, p0, Lo3/g$x;->t:Lo3/g$o;

    if-nez p1, :cond_65

    iget-object p1, v0, Lo3/g$x;->t:Lo3/g$o;

    iput-object p1, p0, Lo3/g$x;->t:Lo3/g$o;

    :cond_65
    iget-object p1, p0, Lo3/g$x;->u:Lo3/g$o;

    if-nez p1, :cond_6d

    iget-object p1, v0, Lo3/g$x;->u:Lo3/g$o;

    iput-object p1, p0, Lo3/g$x;->u:Lo3/g$o;

    :cond_6d
    iget-object p1, p0, Lo3/g$x;->v:Lo3/g$o;

    if-nez p1, :cond_75

    iget-object p1, v0, Lo3/g$x;->v:Lo3/g$o;

    iput-object p1, p0, Lo3/g$x;->v:Lo3/g$o;

    :cond_75
    iget-object p1, p0, Lo3/g$g0;->i:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_81

    iget-object p1, v0, Lo3/g$g0;->i:Ljava/util/List;

    iput-object p1, p0, Lo3/g$g0;->i:Ljava/util/List;

    :cond_81
    iget-object p1, p0, Lo3/g$q0;->o:Lo3/g$a;

    if-nez p1, :cond_89

    iget-object p1, v0, Lo3/g$q0;->o:Lo3/g$a;

    iput-object p1, p0, Lo3/g$q0;->o:Lo3/g$a;

    :cond_89
    iget-object p1, p0, Lo3/g$o0;->n:Lo3/e;

    if-nez p1, :cond_91

    iget-object p1, v0, Lo3/g$o0;->n:Lo3/e;

    iput-object p1, p0, Lo3/g$o0;->n:Lo3/e;

    :cond_91
    iget-object p1, v0, Lo3/g$x;->w:Ljava/lang/String;

    if-eqz p1, :cond_98

    invoke-static {p0, p1}, Lo3/h;->s(Lo3/g$x;Ljava/lang/String;)V

    :cond_98
    return-void
.end method

.method public static x(Lo3/g$d0;J)Z
    .registers 5

    iget-wide v0, p0, Lo3/g$d0;->a:J

    and-long/2addr p1, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p1, v0

    if-eqz p0, :cond_b

    const/4 p0, 0x1

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final B(Lo3/g$a0;)Landroid/graphics/Path;
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lo3/g$a0;->s:Lo3/g$o;

    const/4 v3, 0x0

    if-nez v2, :cond_10

    iget-object v4, v1, Lo3/g$a0;->t:Lo3/g$o;

    if-nez v4, :cond_10

    const/4 v2, 0x0

    const/4 v4, 0x0

    goto :goto_2d

    :cond_10
    if-nez v2, :cond_1a

    iget-object v2, v1, Lo3/g$a0;->t:Lo3/g$o;

    invoke-virtual {v2, v0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v2

    :goto_18
    move v4, v2

    goto :goto_2d

    :cond_1a
    iget-object v4, v1, Lo3/g$a0;->t:Lo3/g$o;

    if-nez v4, :cond_23

    invoke-virtual {v2, v0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v2

    goto :goto_18

    :cond_23
    invoke-virtual {v2, v0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v2

    iget-object v4, v1, Lo3/g$a0;->t:Lo3/g$o;

    invoke-virtual {v4, v0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v4

    :goto_2d
    iget-object v5, v1, Lo3/g$a0;->q:Lo3/g$o;

    invoke-virtual {v5, v0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    invoke-static {v2, v5}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iget-object v5, v1, Lo3/g$a0;->r:Lo3/g$o;

    invoke-virtual {v5, v0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v5

    div-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iget-object v5, v1, Lo3/g$a0;->o:Lo3/g$o;

    if-eqz v5, :cond_4f

    invoke-virtual {v5, v0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v5

    move v7, v5

    goto :goto_50

    :cond_4f
    const/4 v7, 0x0

    :goto_50
    iget-object v5, v1, Lo3/g$a0;->p:Lo3/g$o;

    if-eqz v5, :cond_5a

    invoke-virtual {v5, v0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v5

    move v10, v5

    goto :goto_5b

    :cond_5a
    const/4 v10, 0x0

    :goto_5b
    iget-object v5, v1, Lo3/g$a0;->q:Lo3/g$o;

    invoke-virtual {v5, v0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v5

    iget-object v6, v1, Lo3/g$a0;->r:Lo3/g$o;

    invoke-virtual {v6, v0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v6

    iget-object v8, v1, Lo3/g$j0;->h:Lo3/g$a;

    if-nez v8, :cond_72

    new-instance v8, Lo3/g$a;

    invoke-direct {v8, v7, v10, v5, v6}, Lo3/g$a;-><init>(FFFF)V

    iput-object v8, v1, Lo3/g$j0;->h:Lo3/g$a;

    :cond_72
    add-float/2addr v5, v7

    add-float v15, v10, v6

    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    cmpl-float v1, v2, v3

    if-eqz v1, :cond_82

    cmpl-float v1, v4, v3

    if-nez v1, :cond_84

    :cond_82
    move v11, v5

    goto :goto_cf

    :cond_84
    const v1, 0x3f0d6289

    mul-float v3, v2, v1

    mul-float v1, v1, v4

    add-float v14, v10, v4

    invoke-virtual {v6, v7, v14}, Landroid/graphics/Path;->moveTo(FF)V

    sub-float v8, v14, v1

    add-float v11, v7, v2

    sub-float v9, v11, v3

    move v12, v10

    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move/from16 v18, v9

    sub-float v2, v5, v2

    invoke-virtual {v6, v2, v10}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v9, v2, v3

    move v13, v5

    move v12, v8

    move v3, v11

    move v11, v5

    move-object v8, v6

    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move v5, v14

    move v14, v9

    sub-float v4, v15, v4

    invoke-virtual {v6, v11, v4}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v10, v4, v1

    move/from16 v17, v15

    move/from16 v16, v2

    move v13, v10

    move v12, v11

    move-object v11, v6

    invoke-virtual/range {v11 .. v17}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    invoke-virtual {v6, v3, v15}, Landroid/graphics/Path;->lineTo(FF)V

    move v11, v7

    move v12, v4

    move v9, v7

    move v8, v15

    move/from16 v7, v18

    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move v7, v9

    invoke-virtual {v6, v7, v5}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_de

    :goto_cf
    invoke-virtual {v6, v7, v10}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v6, v11, v10}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v6, v11, v15}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v6, v7, v15}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v6, v7, v10}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_de
    invoke-virtual {v6}, Landroid/graphics/Path;->close()V

    return-object v6
.end method

.method public final C(Lo3/g$o;Lo3/g$o;Lo3/g$o;Lo3/g$o;)Lo3/g$a;
    .registers 7

    const/4 v0, 0x0

    if-eqz p1, :cond_8

    invoke-virtual {p1, p0}, Lo3/g$o;->d(Lo3/h;)F

    move-result p1

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    :goto_9
    if-eqz p2, :cond_f

    invoke-virtual {p2, p0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v0

    :cond_f
    iget-object p2, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v1, p2, Lo3/h$g;->g:Lo3/g$a;

    if-eqz v1, :cond_16

    goto :goto_18

    :cond_16
    iget-object v1, p2, Lo3/h$g;->f:Lo3/g$a;

    :goto_18
    if-eqz p3, :cond_1f

    invoke-virtual {p3, p0}, Lo3/g$o;->d(Lo3/h;)F

    move-result p2

    goto :goto_21

    :cond_1f
    iget p2, v1, Lo3/g$a;->c:F

    :goto_21
    if-eqz p4, :cond_28

    invoke-virtual {p4, p0}, Lo3/g$o;->e(Lo3/h;)F

    move-result p3

    goto :goto_2a

    :cond_28
    iget p3, v1, Lo3/g$a;->d:F

    :goto_2a
    new-instance p4, Lo3/g$a;

    invoke-direct {p4, p1, v0, p2, p3}, Lo3/g$a;-><init>(FFFF)V

    return-object p4
.end method

.method public final D(Lo3/g$j0;Z)Landroid/graphics/Path;
    .registers 12
    .annotation build Landroid/annotation/TargetApi;
        value = 0x13
    .end annotation

    iget-object v0, p0, Lo3/h;->d:Ljava/util/Stack;

    iget-object v1, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lo3/h$g;

    iget-object v1, p0, Lo3/h;->c:Lo3/h$g;

    invoke-direct {v0, v1}, Lo3/h$g;-><init>(Lo3/h$g;)V

    iput-object v0, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {p0, v0, p1}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    invoke-virtual {p0}, Lo3/h;->k()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1e4

    invoke-virtual {p0}, Lo3/h;->W()Z

    move-result v0

    if-nez v0, :cond_22

    goto/16 :goto_1e4

    :cond_22
    instance-of v0, p1, Lo3/g$d1;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_80

    if-nez p2, :cond_31

    const-string p2, "<use> elements inside a <clipPath> cannot reference another <use>"

    new-array v0, v3, [Ljava/lang/Object;

    invoke-static {p2, v0}, Lo3/h;->o(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_31
    move-object p2, p1

    check-cast p2, Lo3/g$d1;

    iget-object v0, p1, Lo3/g$m0;->a:Lo3/g;

    iget-object v4, p2, Lo3/g$d1;->o:Ljava/lang/String;

    invoke-virtual {v0, v4}, Lo3/g;->d(Ljava/lang/String;)Lo3/g$k0;

    move-result-object v0

    if-nez v0, :cond_54

    iget-object p1, p2, Lo3/g$d1;->o:Ljava/lang/String;

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v3

    const-string p1, "Use reference \'%s\' not found"

    invoke-static {p1, p2}, Lo3/h;->o(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lo3/h;->d:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lo3/h$g;

    iput-object p1, p0, Lo3/h;->c:Lo3/h$g;

    return-object v1

    :cond_54
    instance-of v2, v0, Lo3/g$j0;

    if-nez v2, :cond_63

    iget-object p1, p0, Lo3/h;->d:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lo3/h$g;

    iput-object p1, p0, Lo3/h;->c:Lo3/h$g;

    return-object v1

    :cond_63
    check-cast v0, Lo3/g$j0;

    invoke-virtual {p0, v0, v3}, Lo3/h;->D(Lo3/g$j0;Z)Landroid/graphics/Path;

    move-result-object v0

    if-nez v0, :cond_6d

    goto/16 :goto_d6

    :cond_6d
    iget-object v1, p2, Lo3/g$j0;->h:Lo3/g$a;

    if-nez v1, :cond_77

    invoke-static {v0}, Lo3/h;->c(Landroid/graphics/Path;)Lo3/g$a;

    move-result-object v1

    iput-object v1, p2, Lo3/g$j0;->h:Lo3/g$a;

    :cond_77
    iget-object p2, p2, Lo3/g$l;->n:Landroid/graphics/Matrix;

    if-eqz p2, :cond_1b6

    invoke-virtual {v0, p2}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    goto/16 :goto_1b6

    :cond_80
    instance-of p2, p1, Lo3/g$k;

    if-eqz p2, :cond_f1

    move-object p2, p1

    check-cast p2, Lo3/g$k;

    instance-of v0, p1, Lo3/g$u;

    if-eqz v0, :cond_a3

    move-object v0, p1

    check-cast v0, Lo3/g$u;

    new-instance v2, Lo3/h$c;

    iget-object v0, v0, Lo3/g$u;->o:Lo3/g$v;

    invoke-direct {v2, v0}, Lo3/h$c;-><init>(Lo3/g$v;)V

    iget-object v0, p1, Lo3/g$j0;->h:Lo3/g$a;

    iget-object v2, v2, Lo3/h$c;->a:Landroid/graphics/Path;

    if-nez v0, :cond_a1

    invoke-static {v2}, Lo3/h;->c(Landroid/graphics/Path;)Lo3/g$a;

    move-result-object v0

    iput-object v0, p1, Lo3/g$j0;->h:Lo3/g$a;

    :cond_a1
    move-object v0, v2

    goto :goto_d4

    :cond_a3
    instance-of v0, p1, Lo3/g$a0;

    if-eqz v0, :cond_af

    move-object v0, p1

    check-cast v0, Lo3/g$a0;

    invoke-virtual {p0, v0}, Lo3/h;->B(Lo3/g$a0;)Landroid/graphics/Path;

    move-result-object v0

    goto :goto_d4

    :cond_af
    instance-of v0, p1, Lo3/g$c;

    if-eqz v0, :cond_bb

    move-object v0, p1

    check-cast v0, Lo3/g$c;

    invoke-virtual {p0, v0}, Lo3/h;->y(Lo3/g$c;)Landroid/graphics/Path;

    move-result-object v0

    goto :goto_d4

    :cond_bb
    instance-of v0, p1, Lo3/g$h;

    if-eqz v0, :cond_c7

    move-object v0, p1

    check-cast v0, Lo3/g$h;

    invoke-virtual {p0, v0}, Lo3/h;->z(Lo3/g$h;)Landroid/graphics/Path;

    move-result-object v0

    goto :goto_d4

    :cond_c7
    instance-of v0, p1, Lo3/g$y;

    if-eqz v0, :cond_d3

    move-object v0, p1

    check-cast v0, Lo3/g$y;

    invoke-static {v0}, Lo3/h;->A(Lo3/g$y;)Landroid/graphics/Path;

    move-result-object v0

    goto :goto_d4

    :cond_d3
    move-object v0, v1

    :goto_d4
    if-nez v0, :cond_d7

    :goto_d6
    return-object v1

    :cond_d7
    iget-object v1, p2, Lo3/g$j0;->h:Lo3/g$a;

    if-nez v1, :cond_e1

    invoke-static {v0}, Lo3/h;->c(Landroid/graphics/Path;)Lo3/g$a;

    move-result-object v1

    iput-object v1, p2, Lo3/g$j0;->h:Lo3/g$a;

    :cond_e1
    iget-object p2, p2, Lo3/g$k;->n:Landroid/graphics/Matrix;

    if-eqz p2, :cond_e8

    invoke-virtual {v0, p2}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    :cond_e8
    invoke-virtual {p0}, Lo3/h;->w()Landroid/graphics/Path$FillType;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    goto/16 :goto_1b6

    :cond_f1
    instance-of p2, p1, Lo3/g$v0;

    if-eqz p2, :cond_1d6

    move-object p2, p1

    check-cast p2, Lo3/g$v0;

    iget-object v0, p2, Lo3/g$z0;->n:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-eqz v0, :cond_111

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_104

    goto :goto_111

    :cond_104
    iget-object v0, p2, Lo3/g$z0;->n:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo3/g$o;

    invoke-virtual {v0, p0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v0

    goto :goto_112

    :cond_111
    :goto_111
    const/4 v0, 0x0

    :goto_112
    iget-object v2, p2, Lo3/g$z0;->o:Ljava/util/ArrayList;

    if-eqz v2, :cond_12a

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-nez v2, :cond_11d

    goto :goto_12a

    :cond_11d
    iget-object v2, p2, Lo3/g$z0;->o:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lo3/g$o;

    invoke-virtual {v2, p0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v2

    goto :goto_12b

    :cond_12a
    :goto_12a
    const/4 v2, 0x0

    :goto_12b
    iget-object v4, p2, Lo3/g$z0;->p:Ljava/util/ArrayList;

    if-eqz v4, :cond_143

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-nez v4, :cond_136

    goto :goto_143

    :cond_136
    iget-object v4, p2, Lo3/g$z0;->p:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lo3/g$o;

    invoke-virtual {v4, p0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v4

    goto :goto_144

    :cond_143
    :goto_143
    const/4 v4, 0x0

    :goto_144
    iget-object v5, p2, Lo3/g$z0;->q:Ljava/util/ArrayList;

    if-eqz v5, :cond_15b

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-nez v5, :cond_14f

    goto :goto_15b

    :cond_14f
    iget-object v1, p2, Lo3/g$z0;->q:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo3/g$o;

    invoke-virtual {v1, p0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v1

    :cond_15b
    :goto_15b
    iget-object v3, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v3, v3, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v3, v3, Lo3/g$d0;->u:Lo3/g$d0$f;

    sget-object v5, Lo3/g$d0$f;->a:Lo3/g$d0$f;

    if-eq v3, v5, :cond_177

    invoke-virtual {p0, p2}, Lo3/h;->d(Lo3/g$x0;)F

    move-result v3

    iget-object v5, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v5, v5, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v5, v5, Lo3/g$d0;->u:Lo3/g$d0$f;

    sget-object v6, Lo3/g$d0$f;->b:Lo3/g$d0$f;

    if-ne v5, v6, :cond_176

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v3, v5

    :cond_176
    sub-float/2addr v0, v3

    :cond_177
    iget-object v3, p2, Lo3/g$j0;->h:Lo3/g$a;

    if-nez v3, :cond_198

    new-instance v3, Lo3/h$h;

    invoke-direct {v3, p0, v0, v2}, Lo3/h$h;-><init>(Lo3/h;FF)V

    invoke-virtual {p0, p2, v3}, Lo3/h;->n(Lo3/g$x0;Lo3/h$i;)V

    new-instance v5, Lo3/g$a;

    iget-object v3, v3, Lo3/h$h;->c:Landroid/graphics/RectF;

    iget v6, v3, Landroid/graphics/RectF;->left:F

    iget v7, v3, Landroid/graphics/RectF;->top:F

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v8

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-direct {v5, v6, v7, v8, v3}, Lo3/g$a;-><init>(FFFF)V

    iput-object v5, p2, Lo3/g$j0;->h:Lo3/g$a;

    :cond_198
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    new-instance v5, Lo3/h$f;

    add-float/2addr v0, v4

    add-float/2addr v2, v1

    invoke-direct {v5, p0, v0, v2, v3}, Lo3/h$f;-><init>(Lo3/h;FFLandroid/graphics/Path;)V

    invoke-virtual {p0, p2, v5}, Lo3/h;->n(Lo3/g$x0;Lo3/h$i;)V

    iget-object p2, p2, Lo3/g$v0;->r:Landroid/graphics/Matrix;

    if-eqz p2, :cond_1ae

    invoke-virtual {v3, p2}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    :cond_1ae
    invoke-virtual {p0}, Lo3/h;->w()Landroid/graphics/Path$FillType;

    move-result-object p2

    invoke-virtual {v3, p2}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    move-object v0, v3

    :cond_1b6
    :goto_1b6
    iget-object p2, p0, Lo3/h;->c:Lo3/h$g;

    iget-object p2, p2, Lo3/h$g;->a:Lo3/g$d0;

    iget-object p2, p2, Lo3/g$d0;->E:Ljava/lang/String;

    if-eqz p2, :cond_1cb

    iget-object p2, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1, p2}, Lo3/h;->b(Lo3/g$j0;Lo3/g$a;)Landroid/graphics/Path;

    move-result-object p1

    if-eqz p1, :cond_1cb

    sget-object p2, Landroid/graphics/Path$Op;->INTERSECT:Landroid/graphics/Path$Op;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    :cond_1cb
    iget-object p1, p0, Lo3/h;->d:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lo3/h$g;

    iput-object p1, p0, Lo3/h;->c:Lo3/h$g;

    return-object v0

    :cond_1d6
    invoke-virtual {p1}, Lo3/g$m0;->o()Ljava/lang/String;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v3

    const-string p1, "Invalid %s element found in clipPath definition"

    invoke-static {p1, p2}, Lo3/h;->o(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1

    :cond_1e4
    :goto_1e4
    iget-object p1, p0, Lo3/h;->d:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lo3/h$g;

    iput-object p1, p0, Lo3/h;->c:Lo3/h$g;

    return-object v1
.end method

.method public final E(Lo3/g$a;)V
    .registers 9

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->G:Ljava/lang/String;

    if-eqz v0, :cond_68

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    iget-object v1, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    const/4 v3, 0x0

    const/16 v4, 0x1f

    invoke-virtual {v1, v3, v0, v4}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;I)I

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    new-instance v5, Landroid/graphics/ColorMatrix;

    const/16 v6, 0x14

    new-array v6, v6, [F

    fill-array-data v6, :array_6c

    invoke-direct {v5, v6}, Landroid/graphics/ColorMatrix;-><init>([F)V

    new-instance v6, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v6, v5}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {v1, v3, v0, v4}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;I)I

    iget-object v0, p0, Lo3/h;->b:Lo3/g;

    iget-object v5, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v5, v5, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v5, v5, Lo3/g$d0;->G:Ljava/lang/String;

    invoke-virtual {v0, v5}, Lo3/g;->d(Ljava/lang/String;)Lo3/g$k0;

    move-result-object v0

    check-cast v0, Lo3/g$r;

    invoke-virtual {p0, v0, p1}, Lo3/h;->M(Lo3/g$r;Lo3/g$a;)V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    new-instance v6, Landroid/graphics/PorterDuffXfermode;

    invoke-direct {v6, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    invoke-virtual {v1, v3, v5, v4}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;I)I

    invoke-virtual {p0, v0, p1}, Lo3/h;->M(Lo3/g$r;Lo3/g$a;)V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    :cond_68
    invoke-virtual {p0}, Lo3/h;->P()V

    return-void

    :array_6c
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3e59ce07    # 0.2127f
        0x3f3710cb    # 0.7151f
        0x3d93dd98    # 0.0722f
        0x0
        0x0
    .end array-data
.end method

.method public final F()Z
    .registers 6

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->m:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_1b

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->G:Ljava/lang/String;

    if-eqz v0, :cond_1a

    goto :goto_1b

    :cond_1a
    return v2

    :cond_1b
    :goto_1b
    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->m:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/high16 v1, 0x43800000    # 256.0f

    mul-float v0, v0, v1

    float-to-int v0, v0

    if-gez v0, :cond_2e

    const/4 v0, 0x0

    goto :goto_34

    :cond_2e
    const/16 v1, 0xff

    if-le v0, v1, :cond_34

    const/16 v0, 0xff

    :cond_34
    :goto_34
    const/16 v1, 0x1f

    iget-object v3, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v0, v1}, Landroid/graphics/Canvas;->saveLayerAlpha(Landroid/graphics/RectF;II)I

    iget-object v0, p0, Lo3/h;->d:Ljava/util/Stack;

    iget-object v1, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lo3/h$g;

    iget-object v1, p0, Lo3/h;->c:Lo3/h$g;

    invoke-direct {v0, v1}, Lo3/h$g;-><init>(Lo3/h$g;)V

    iput-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->G:Ljava/lang/String;

    const/4 v1, 0x1

    if-eqz v0, :cond_74

    iget-object v3, p0, Lo3/h;->b:Lo3/g;

    invoke-virtual {v3, v0}, Lo3/g;->d(Ljava/lang/String;)Lo3/g$k0;

    move-result-object v0

    if-eqz v0, :cond_5f

    instance-of v0, v0, Lo3/g$r;

    if-nez v0, :cond_74

    :cond_5f
    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->G:Ljava/lang/String;

    new-array v3, v1, [Ljava/lang/Object;

    aput-object v0, v3, v2

    const-string v0, "Mask reference \'%s\' not found"

    invoke-static {v0, v3}, Lo3/h;->o(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iput-object v4, v0, Lo3/g$d0;->G:Ljava/lang/String;

    :cond_74
    return v1
.end method

.method public final G(Lo3/g$e0;Lo3/g$a;Lo3/g$a;Lo3/e;)V
    .registers 8

    iget v0, p2, Lo3/g$a;->c:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_7d

    iget v0, p2, Lo3/g$a;->d:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_e

    goto :goto_7d

    :cond_e
    if-nez p4, :cond_17

    iget-object p4, p1, Lo3/g$o0;->n:Lo3/e;

    if-eqz p4, :cond_15

    goto :goto_17

    :cond_15
    sget-object p4, Lo3/e;->d:Lo3/e;

    :cond_17
    :goto_17
    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {p0, v0, p1}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    invoke-virtual {p0}, Lo3/h;->k()Z

    move-result v0

    if-nez v0, :cond_23

    goto :goto_7d

    :cond_23
    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iput-object p2, v0, Lo3/h$g;->f:Lo3/g$a;

    iget-object p2, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object p2, p2, Lo3/g$d0;->v:Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez p2, :cond_40

    iget-object p2, p0, Lo3/h;->c:Lo3/h$g;

    iget-object p2, p2, Lo3/h$g;->f:Lo3/g$a;

    iget v0, p2, Lo3/g$a;->a:F

    iget v1, p2, Lo3/g$a;->b:F

    iget v2, p2, Lo3/g$a;->c:F

    iget p2, p2, Lo3/g$a;->d:F

    invoke-virtual {p0, v0, v1, v2, p2}, Lo3/h;->N(FFFF)V

    :cond_40
    iget-object p2, p0, Lo3/h;->c:Lo3/h$g;

    iget-object p2, p2, Lo3/h$g;->f:Lo3/g$a;

    invoke-virtual {p0, p1, p2}, Lo3/h;->f(Lo3/g$j0;Lo3/g$a;)V

    iget-object p2, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    if-eqz p3, :cond_5d

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->f:Lo3/g$a;

    invoke-static {v0, p3, p4}, Lo3/h;->e(Lo3/g$a;Lo3/g$a;Lo3/e;)Landroid/graphics/Matrix;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    iget-object p2, p0, Lo3/h;->c:Lo3/h$g;

    iget-object p3, p1, Lo3/g$q0;->o:Lo3/g$a;

    iput-object p3, p2, Lo3/h$g;->g:Lo3/g$a;

    goto :goto_68

    :cond_5d
    iget-object p3, p0, Lo3/h;->c:Lo3/h$g;

    iget-object p3, p3, Lo3/h$g;->f:Lo3/g$a;

    iget p4, p3, Lo3/g$a;->a:F

    iget p3, p3, Lo3/g$a;->b:F

    invoke-virtual {p2, p4, p3}, Landroid/graphics/Canvas;->translate(FF)V

    :goto_68
    invoke-virtual {p0}, Lo3/h;->F()Z

    move-result p2

    invoke-virtual {p0}, Lo3/h;->V()V

    const/4 p3, 0x1

    invoke-virtual {p0, p1, p3}, Lo3/h;->I(Lo3/g$g0;Z)V

    if-eqz p2, :cond_7a

    iget-object p2, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p2}, Lo3/h;->E(Lo3/g$a;)V

    :cond_7a
    invoke-virtual {p0, p1}, Lo3/h;->S(Lo3/g$j0;)V

    :cond_7d
    :goto_7d
    return-void
.end method

.method public final H(Lo3/g$m0;)V
    .registers 15

    instance-of v0, p1, Lo3/g$s;

    if-eqz v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p0}, Lo3/h;->Q()V

    instance-of v0, p1, Lo3/g$k0;

    if-nez v0, :cond_d

    goto :goto_1c

    :cond_d
    move-object v0, p1

    check-cast v0, Lo3/g$k0;

    iget-object v0, v0, Lo3/g$k0;->d:Ljava/lang/Boolean;

    if-eqz v0, :cond_1c

    iget-object v1, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, v1, Lo3/h$g;->h:Z

    :cond_1c
    :goto_1c
    instance-of v0, p1, Lo3/g$e0;

    if-eqz v0, :cond_37

    check-cast p1, Lo3/g$e0;

    iget-object v0, p1, Lo3/g$e0;->p:Lo3/g$o;

    iget-object v1, p1, Lo3/g$e0;->q:Lo3/g$o;

    iget-object v2, p1, Lo3/g$e0;->r:Lo3/g$o;

    iget-object v3, p1, Lo3/g$e0;->s:Lo3/g$o;

    invoke-virtual {p0, v0, v1, v2, v3}, Lo3/h;->C(Lo3/g$o;Lo3/g$o;Lo3/g$o;Lo3/g$o;)Lo3/g$a;

    move-result-object v0

    iget-object v1, p1, Lo3/g$q0;->o:Lo3/g$a;

    iget-object v2, p1, Lo3/g$o0;->n:Lo3/e;

    invoke-virtual {p0, p1, v0, v1, v2}, Lo3/h;->G(Lo3/g$e0;Lo3/g$a;Lo3/g$a;Lo3/e;)V

    goto/16 :goto_812

    :cond_37
    instance-of v0, p1, Lo3/g$d1;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_17b

    check-cast p1, Lo3/g$d1;

    sget-object v0, Lo3/g$c1;->e:Lo3/g$c1;

    iget-object v5, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    iget-object v6, p1, Lo3/g$d1;->r:Lo3/g$o;

    if-eqz v6, :cond_4f

    invoke-virtual {v6}, Lo3/g$o;->g()Z

    move-result v6

    if-nez v6, :cond_812

    :cond_4f
    iget-object v6, p1, Lo3/g$d1;->s:Lo3/g$o;

    if-eqz v6, :cond_5b

    invoke-virtual {v6}, Lo3/g$o;->g()Z

    move-result v6

    if-eqz v6, :cond_5b

    goto/16 :goto_812

    :cond_5b
    iget-object v6, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {p0, v6, p1}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    invoke-virtual {p0}, Lo3/h;->k()Z

    move-result v6

    if-nez v6, :cond_68

    goto/16 :goto_812

    :cond_68
    iget-object v6, p1, Lo3/g$m0;->a:Lo3/g;

    iget-object v7, p1, Lo3/g$d1;->o:Ljava/lang/String;

    invoke-virtual {v6, v7}, Lo3/g;->d(Ljava/lang/String;)Lo3/g$k0;

    move-result-object v6

    if-nez v6, :cond_7f

    const-string v0, "Use reference \'%s\' not found"

    iget-object p1, p1, Lo3/g$d1;->o:Ljava/lang/String;

    new-array v2, v3, [Ljava/lang/Object;

    aput-object p1, v2, v1

    invoke-static {v0, v2}, Lo3/h;->o(Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_812

    :cond_7f
    iget-object v1, p1, Lo3/g$l;->n:Landroid/graphics/Matrix;

    if-eqz v1, :cond_86

    invoke-virtual {v5, v1}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    :cond_86
    iget-object v1, p1, Lo3/g$d1;->p:Lo3/g$o;

    if-eqz v1, :cond_8f

    invoke-virtual {v1, p0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v1

    goto :goto_90

    :cond_8f
    const/4 v1, 0x0

    :goto_90
    iget-object v7, p1, Lo3/g$d1;->q:Lo3/g$o;

    if-eqz v7, :cond_99

    invoke-virtual {v7, p0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v7

    goto :goto_9a

    :cond_99
    const/4 v7, 0x0

    :goto_9a
    invoke-virtual {v5, v1, v7}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v1, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1, v1}, Lo3/h;->f(Lo3/g$j0;Lo3/g$a;)V

    invoke-virtual {p0}, Lo3/h;->F()Z

    move-result v1

    iget-object v7, p0, Lo3/h;->e:Ljava/util/Stack;

    invoke-virtual {v7, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v7, p0, Lo3/h;->f:Ljava/util/Stack;

    iget-object v8, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    invoke-virtual {v8}, Landroid/graphics/Canvas;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    instance-of v7, v6, Lo3/g$e0;

    if-eqz v7, :cond_d3

    check-cast v6, Lo3/g$e0;

    iget-object v0, p1, Lo3/g$d1;->r:Lo3/g$o;

    iget-object v3, p1, Lo3/g$d1;->s:Lo3/g$o;

    invoke-virtual {p0, v2, v2, v0, v3}, Lo3/h;->C(Lo3/g$o;Lo3/g$o;Lo3/g$o;Lo3/g$o;)Lo3/g$a;

    move-result-object v0

    invoke-virtual {p0}, Lo3/h;->Q()V

    iget-object v2, v6, Lo3/g$q0;->o:Lo3/g$a;

    iget-object v3, v6, Lo3/g$o0;->n:Lo3/e;

    invoke-virtual {p0, v6, v0, v2, v3}, Lo3/h;->G(Lo3/g$e0;Lo3/g$a;Lo3/g$a;Lo3/e;)V

    invoke-virtual {p0}, Lo3/h;->P()V

    goto/16 :goto_165

    :cond_d3
    instance-of v7, v6, Lo3/g$s0;

    if-eqz v7, :cond_162

    iget-object v7, p1, Lo3/g$d1;->r:Lo3/g$o;

    const/high16 v8, 0x42c80000    # 100.0f

    if-eqz v7, :cond_de

    goto :goto_e3

    :cond_de
    new-instance v7, Lo3/g$o;

    invoke-direct {v7, v8, v0}, Lo3/g$o;-><init>(FLo3/g$c1;)V

    :goto_e3
    iget-object v9, p1, Lo3/g$d1;->s:Lo3/g$o;

    if-eqz v9, :cond_e8

    goto :goto_ed

    :cond_e8
    new-instance v9, Lo3/g$o;

    invoke-direct {v9, v8, v0}, Lo3/g$o;-><init>(FLo3/g$c1;)V

    :goto_ed
    invoke-virtual {p0, v2, v2, v7, v9}, Lo3/h;->C(Lo3/g$o;Lo3/g$o;Lo3/g$o;Lo3/g$o;)Lo3/g$a;

    move-result-object v0

    invoke-virtual {p0}, Lo3/h;->Q()V

    check-cast v6, Lo3/g$s0;

    iget v2, v0, Lo3/g$a;->c:F

    cmpl-float v2, v2, v4

    if-eqz v2, :cond_15e

    iget v2, v0, Lo3/g$a;->d:F

    cmpl-float v2, v2, v4

    if-nez v2, :cond_103

    goto :goto_15e

    :cond_103
    iget-object v2, v6, Lo3/g$o0;->n:Lo3/e;

    if-eqz v2, :cond_108

    goto :goto_10a

    :cond_108
    sget-object v2, Lo3/e;->d:Lo3/e;

    :goto_10a
    iget-object v4, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {p0, v4, v6}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    iget-object v4, p0, Lo3/h;->c:Lo3/h$g;

    iput-object v0, v4, Lo3/h$g;->f:Lo3/g$a;

    iget-object v0, v4, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->v:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_12c

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->f:Lo3/g$a;

    iget v4, v0, Lo3/g$a;->a:F

    iget v7, v0, Lo3/g$a;->b:F

    iget v8, v0, Lo3/g$a;->c:F

    iget v0, v0, Lo3/g$a;->d:F

    invoke-virtual {p0, v4, v7, v8, v0}, Lo3/h;->N(FFFF)V

    :cond_12c
    iget-object v0, v6, Lo3/g$q0;->o:Lo3/g$a;

    if-eqz v0, :cond_142

    iget-object v4, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v4, v4, Lo3/h$g;->f:Lo3/g$a;

    invoke-static {v4, v0, v2}, Lo3/h;->e(Lo3/g$a;Lo3/g$a;Lo3/e;)Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v2, v6, Lo3/g$q0;->o:Lo3/g$a;

    iput-object v2, v0, Lo3/h$g;->g:Lo3/g$a;

    goto :goto_14d

    :cond_142
    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->f:Lo3/g$a;

    iget v2, v0, Lo3/g$a;->a:F

    iget v0, v0, Lo3/g$a;->b:F

    invoke-virtual {v5, v2, v0}, Landroid/graphics/Canvas;->translate(FF)V

    :goto_14d
    invoke-virtual {p0}, Lo3/h;->F()Z

    move-result v0

    invoke-virtual {p0, v6, v3}, Lo3/h;->I(Lo3/g$g0;Z)V

    if-eqz v0, :cond_15b

    iget-object v0, v6, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, v0}, Lo3/h;->E(Lo3/g$a;)V

    :cond_15b
    invoke-virtual {p0, v6}, Lo3/h;->S(Lo3/g$j0;)V

    :cond_15e
    :goto_15e
    invoke-virtual {p0}, Lo3/h;->P()V

    goto :goto_165

    :cond_162
    invoke-virtual {p0, v6}, Lo3/h;->H(Lo3/g$m0;)V

    :goto_165
    iget-object v0, p0, Lo3/h;->e:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    iget-object v0, p0, Lo3/h;->f:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    if-eqz v1, :cond_176

    iget-object v0, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, v0}, Lo3/h;->E(Lo3/g$a;)V

    :cond_176
    invoke-virtual {p0, p1}, Lo3/h;->S(Lo3/g$j0;)V

    goto/16 :goto_812

    :cond_17b
    instance-of v0, p1, Lo3/g$r0;

    if-eqz v0, :cond_2ad

    check-cast p1, Lo3/g$r0;

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {p0, v0, p1}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    invoke-virtual {p0}, Lo3/h;->k()Z

    move-result v0

    if-nez v0, :cond_18e

    goto/16 :goto_812

    :cond_18e
    iget-object v0, p1, Lo3/g$l;->n:Landroid/graphics/Matrix;

    if-eqz v0, :cond_197

    iget-object v1, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    invoke-virtual {v1, v0}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    :cond_197
    iget-object v0, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1, v0}, Lo3/h;->f(Lo3/g$j0;Lo3/g$a;)V

    invoke-virtual {p0}, Lo3/h;->F()Z

    move-result v0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p1, Lo3/g$g0;->i:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1ae
    :goto_1ae
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2a1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lo3/g$m0;

    instance-of v4, v3, Lo3/g$f0;

    if-nez v4, :cond_1bf

    goto :goto_1ae

    :cond_1bf
    move-object v4, v3

    check-cast v4, Lo3/g$f0;

    invoke-interface {v4}, Lo3/g$f0;->c()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1c9

    goto :goto_1ae

    :cond_1c9
    invoke-interface {v4}, Lo3/g$f0;->b()Ljava/util/Set;

    move-result-object v5

    if-eqz v5, :cond_1dc

    invoke-interface {v5}, Ljava/util/Set;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1ae

    invoke-interface {v5, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1dc

    goto :goto_1ae

    :cond_1dc
    invoke-interface {v4}, Lo3/g$f0;->f()Ljava/util/Set;

    move-result-object v5

    if-eqz v5, :cond_288

    sget-object v6, Lo3/h;->g:Ljava/util/HashSet;

    if-nez v6, :cond_278

    const-class v6, Lo3/h;

    monitor-enter v6

    :try_start_1e9
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    sput-object v7, Lo3/h;->g:Ljava/util/HashSet;

    const-string v8, "Structure"

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    sget-object v7, Lo3/h;->g:Ljava/util/HashSet;

    const-string v8, "BasicStructure"

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    sget-object v7, Lo3/h;->g:Ljava/util/HashSet;

    const-string v8, "ConditionalProcessing"

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    sget-object v7, Lo3/h;->g:Ljava/util/HashSet;

    const-string v8, "Image"

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    sget-object v7, Lo3/h;->g:Ljava/util/HashSet;

    const-string v8, "Style"

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    sget-object v7, Lo3/h;->g:Ljava/util/HashSet;

    const-string v8, "ViewportAttribute"

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    sget-object v7, Lo3/h;->g:Ljava/util/HashSet;

    const-string v8, "Shape"

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    sget-object v7, Lo3/h;->g:Ljava/util/HashSet;

    const-string v8, "BasicText"

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    sget-object v7, Lo3/h;->g:Ljava/util/HashSet;

    const-string v8, "PaintAttribute"

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    sget-object v7, Lo3/h;->g:Ljava/util/HashSet;

    const-string v8, "BasicPaintAttribute"

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    sget-object v7, Lo3/h;->g:Ljava/util/HashSet;

    const-string v8, "OpacityAttribute"

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    sget-object v7, Lo3/h;->g:Ljava/util/HashSet;

    const-string v8, "BasicGraphicsAttribute"

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    sget-object v7, Lo3/h;->g:Ljava/util/HashSet;

    const-string v8, "Marker"

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    sget-object v7, Lo3/h;->g:Ljava/util/HashSet;

    const-string v8, "Gradient"

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    sget-object v7, Lo3/h;->g:Ljava/util/HashSet;

    const-string v8, "Pattern"

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    sget-object v7, Lo3/h;->g:Ljava/util/HashSet;

    const-string v8, "Clip"

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    sget-object v7, Lo3/h;->g:Ljava/util/HashSet;

    const-string v8, "BasicClip"

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    sget-object v7, Lo3/h;->g:Ljava/util/HashSet;

    const-string v8, "Mask"

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    sget-object v7, Lo3/h;->g:Ljava/util/HashSet;

    const-string v8, "View"

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_273
    .catchall {:try_start_1e9 .. :try_end_273} :catchall_275

    monitor-exit v6

    goto :goto_278

    :catchall_275
    move-exception p1

    :try_start_276
    monitor-exit v6
    :try_end_277
    .catchall {:try_start_276 .. :try_end_277} :catchall_275

    throw p1

    :cond_278
    :goto_278
    invoke-interface {v5}, Ljava/util/Set;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1ae

    sget-object v6, Lo3/h;->g:Ljava/util/HashSet;

    invoke-virtual {v6, v5}, Ljava/util/AbstractCollection;->containsAll(Ljava/util/Collection;)Z

    move-result v5

    if-nez v5, :cond_288

    goto/16 :goto_1ae

    :cond_288
    invoke-interface {v4}, Lo3/g$f0;->m()Ljava/util/Set;

    move-result-object v5

    if-eqz v5, :cond_293

    invoke-interface {v5}, Ljava/util/Set;->isEmpty()Z

    goto/16 :goto_1ae

    :cond_293
    invoke-interface {v4}, Lo3/g$f0;->n()Ljava/util/Set;

    move-result-object v4

    if-eqz v4, :cond_29e

    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    goto/16 :goto_1ae

    :cond_29e
    invoke-virtual {p0, v3}, Lo3/h;->H(Lo3/g$m0;)V

    :cond_2a1
    if-eqz v0, :cond_2a8

    iget-object v0, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, v0}, Lo3/h;->E(Lo3/g$a;)V

    :cond_2a8
    invoke-virtual {p0, p1}, Lo3/h;->S(Lo3/g$j0;)V

    goto/16 :goto_812

    :cond_2ad
    instance-of v0, p1, Lo3/g$l;

    if-eqz v0, :cond_2e1

    check-cast p1, Lo3/g$l;

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {p0, v0, p1}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    invoke-virtual {p0}, Lo3/h;->k()Z

    move-result v0

    if-nez v0, :cond_2c0

    goto/16 :goto_812

    :cond_2c0
    iget-object v0, p1, Lo3/g$l;->n:Landroid/graphics/Matrix;

    if-eqz v0, :cond_2c9

    iget-object v1, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    invoke-virtual {v1, v0}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    :cond_2c9
    iget-object v0, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1, v0}, Lo3/h;->f(Lo3/g$j0;Lo3/g$a;)V

    invoke-virtual {p0}, Lo3/h;->F()Z

    move-result v0

    invoke-virtual {p0, p1, v3}, Lo3/h;->I(Lo3/g$g0;Z)V

    if-eqz v0, :cond_2dc

    iget-object v0, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, v0}, Lo3/h;->E(Lo3/g$a;)V

    :cond_2dc
    invoke-virtual {p0, p1}, Lo3/h;->S(Lo3/g$j0;)V

    goto/16 :goto_812

    :cond_2e1
    instance-of v0, p1, Lo3/g$n;

    const/4 v5, 0x2

    if-eqz v0, :cond_404

    check-cast p1, Lo3/g$n;

    iget-object v0, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    iget-object v6, p1, Lo3/g$n;->r:Lo3/g$o;

    if-eqz v6, :cond_812

    invoke-virtual {v6}, Lo3/g$o;->g()Z

    move-result v6

    if-nez v6, :cond_812

    iget-object v6, p1, Lo3/g$n;->s:Lo3/g$o;

    if-eqz v6, :cond_812

    invoke-virtual {v6}, Lo3/g$o;->g()Z

    move-result v6

    if-eqz v6, :cond_300

    goto/16 :goto_812

    :cond_300
    iget-object v6, p1, Lo3/g$n;->o:Ljava/lang/String;

    if-nez v6, :cond_306

    goto/16 :goto_812

    :cond_306
    iget-object v7, p1, Lo3/g$o0;->n:Lo3/e;

    if-eqz v7, :cond_30b

    goto :goto_30d

    :cond_30b
    sget-object v7, Lo3/e;->d:Lo3/e;

    :goto_30d
    const-string v8, "data:"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_316

    goto :goto_350

    :cond_316
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    const/16 v9, 0xe

    if-ge v8, v9, :cond_31f

    goto :goto_350

    :cond_31f
    const/16 v8, 0x2c

    invoke-virtual {v6, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    const/16 v9, 0xc

    if-ge v8, v9, :cond_32a

    goto :goto_350

    :cond_32a
    const-string v9, ";base64"

    add-int/lit8 v10, v8, -0x7

    invoke-virtual {v6, v10, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_339

    goto :goto_350

    :cond_339
    add-int/2addr v8, v3

    :try_start_33a
    invoke-virtual {v6, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    array-length v6, v3

    invoke-static {v3, v1, v6}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_347
    .catch Ljava/lang/Exception; {:try_start_33a .. :try_end_347} :catch_348

    goto :goto_350

    :catch_348
    move-exception v3

    const-string v6, "SVGAndroidRenderer"

    const-string v8, "Could not decode bad Data URL"

    invoke-static {v6, v8, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_350
    if-nez v2, :cond_354

    goto/16 :goto_812

    :cond_354
    new-instance v3, Lo3/g$a;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    invoke-direct {v3, v4, v4, v6, v8}, Lo3/g$a;-><init>(FFFF)V

    iget-object v6, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {p0, v6, p1}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    invoke-virtual {p0}, Lo3/h;->k()Z

    move-result v6

    if-nez v6, :cond_370

    goto/16 :goto_812

    :cond_370
    invoke-virtual {p0}, Lo3/h;->W()Z

    move-result v6

    if-nez v6, :cond_378

    goto/16 :goto_812

    :cond_378
    iget-object v6, p1, Lo3/g$n;->t:Landroid/graphics/Matrix;

    if-eqz v6, :cond_37f

    invoke-virtual {v0, v6}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    :cond_37f
    iget-object v6, p1, Lo3/g$n;->p:Lo3/g$o;

    if-eqz v6, :cond_388

    invoke-virtual {v6, p0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v6

    goto :goto_389

    :cond_388
    const/4 v6, 0x0

    :goto_389
    iget-object v8, p1, Lo3/g$n;->q:Lo3/g$o;

    if-eqz v8, :cond_392

    invoke-virtual {v8, p0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v8

    goto :goto_393

    :cond_392
    const/4 v8, 0x0

    :goto_393
    iget-object v9, p1, Lo3/g$n;->r:Lo3/g$o;

    invoke-virtual {v9, p0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v9

    iget-object v10, p1, Lo3/g$n;->s:Lo3/g$o;

    invoke-virtual {v10, p0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v10

    iget-object v11, p0, Lo3/h;->c:Lo3/h$g;

    new-instance v12, Lo3/g$a;

    invoke-direct {v12, v6, v8, v9, v10}, Lo3/g$a;-><init>(FFFF)V

    iput-object v12, v11, Lo3/h$g;->f:Lo3/g$a;

    iget-object v6, v11, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v6, v6, Lo3/g$d0;->v:Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-nez v6, :cond_3c1

    iget-object v6, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v6, v6, Lo3/h$g;->f:Lo3/g$a;

    iget v8, v6, Lo3/g$a;->a:F

    iget v9, v6, Lo3/g$a;->b:F

    iget v10, v6, Lo3/g$a;->c:F

    iget v6, v6, Lo3/g$a;->d:F

    invoke-virtual {p0, v8, v9, v10, v6}, Lo3/h;->N(FFFF)V

    :cond_3c1
    iget-object v6, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v6, v6, Lo3/h$g;->f:Lo3/g$a;

    iput-object v6, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1}, Lo3/h;->S(Lo3/g$j0;)V

    iget-object v6, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1, v6}, Lo3/h;->f(Lo3/g$j0;Lo3/g$a;)V

    invoke-virtual {p0}, Lo3/h;->F()Z

    move-result v6

    invoke-virtual {p0}, Lo3/h;->V()V

    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I

    iget-object v8, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v8, v8, Lo3/h$g;->f:Lo3/g$a;

    invoke-static {v8, v3, v7}, Lo3/h;->e(Lo3/g$a;Lo3/g$a;Lo3/e;)Landroid/graphics/Matrix;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    new-instance v3, Landroid/graphics/Paint;

    iget-object v7, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v7, v7, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v7, v7, Lo3/g$d0;->M:Lo3/g$d0$e;

    sget-object v8, Lo3/g$d0$e;->c:Lo3/g$d0$e;

    if-ne v7, v8, :cond_3f1

    goto :goto_3f2

    :cond_3f1
    const/4 v1, 0x2

    :goto_3f2
    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v0, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    invoke-virtual {v0}, Landroid/graphics/Canvas;->restore()V

    if-eqz v6, :cond_812

    iget-object p1, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1}, Lo3/h;->E(Lo3/g$a;)V

    goto/16 :goto_812

    :cond_404
    instance-of v0, p1, Lo3/g$u;

    if-eqz v0, :cond_48c

    check-cast p1, Lo3/g$u;

    iget-object v0, p1, Lo3/g$u;->o:Lo3/g$v;

    if-nez v0, :cond_410

    goto/16 :goto_812

    :cond_410
    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {p0, v0, p1}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    invoke-virtual {p0}, Lo3/h;->k()Z

    move-result v0

    if-nez v0, :cond_41d

    goto/16 :goto_812

    :cond_41d
    invoke-virtual {p0}, Lo3/h;->W()Z

    move-result v0

    if-nez v0, :cond_425

    goto/16 :goto_812

    :cond_425
    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-boolean v1, v0, Lo3/h$g;->c:Z

    if-nez v1, :cond_431

    iget-boolean v0, v0, Lo3/h$g;->b:Z

    if-nez v0, :cond_431

    goto/16 :goto_812

    :cond_431
    iget-object v0, p1, Lo3/g$k;->n:Landroid/graphics/Matrix;

    if-eqz v0, :cond_43a

    iget-object v1, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    invoke-virtual {v1, v0}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    :cond_43a
    new-instance v0, Lo3/h$c;

    iget-object v1, p1, Lo3/g$u;->o:Lo3/g$v;

    invoke-direct {v0, v1}, Lo3/h$c;-><init>(Lo3/g$v;)V

    iget-object v0, v0, Lo3/h$c;->a:Landroid/graphics/Path;

    iget-object v1, p1, Lo3/g$j0;->h:Lo3/g$a;

    if-nez v1, :cond_44d

    invoke-static {v0}, Lo3/h;->c(Landroid/graphics/Path;)Lo3/g$a;

    move-result-object v1

    iput-object v1, p1, Lo3/g$j0;->h:Lo3/g$a;

    :cond_44d
    invoke-virtual {p0, p1}, Lo3/h;->S(Lo3/g$j0;)V

    invoke-virtual {p0, p1}, Lo3/h;->g(Lo3/g$j0;)V

    iget-object v1, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1, v1}, Lo3/h;->f(Lo3/g$j0;Lo3/g$a;)V

    invoke-virtual {p0}, Lo3/h;->F()Z

    move-result v1

    iget-object v2, p0, Lo3/h;->c:Lo3/h$g;

    iget-boolean v3, v2, Lo3/h$g;->b:Z

    if-eqz v3, :cond_477

    iget-object v2, v2, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v2, v2, Lo3/g$d0;->c:Lo3/g$d0$a;

    if-eqz v2, :cond_46f

    sget-object v3, Lo3/g$d0$a;->b:Lo3/g$d0$a;

    if-ne v2, v3, :cond_46f

    sget-object v2, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    goto :goto_471

    :cond_46f
    sget-object v2, Landroid/graphics/Path$FillType;->WINDING:Landroid/graphics/Path$FillType;

    :goto_471
    invoke-virtual {v0, v2}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    invoke-virtual {p0, p1, v0}, Lo3/h;->l(Lo3/g$j0;Landroid/graphics/Path;)V

    :cond_477
    iget-object v2, p0, Lo3/h;->c:Lo3/h$g;

    iget-boolean v2, v2, Lo3/h$g;->c:Z

    if-eqz v2, :cond_480

    invoke-virtual {p0, v0}, Lo3/h;->m(Landroid/graphics/Path;)V

    :cond_480
    invoke-virtual {p0, p1}, Lo3/h;->L(Lo3/g$k;)V

    if-eqz v1, :cond_812

    iget-object p1, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1}, Lo3/h;->E(Lo3/g$a;)V

    goto/16 :goto_812

    :cond_48c
    instance-of v0, p1, Lo3/g$a0;

    if-eqz v0, :cond_4f6

    check-cast p1, Lo3/g$a0;

    iget-object v0, p1, Lo3/g$a0;->q:Lo3/g$o;

    if-eqz v0, :cond_812

    iget-object v1, p1, Lo3/g$a0;->r:Lo3/g$o;

    if-eqz v1, :cond_812

    invoke-virtual {v0}, Lo3/g$o;->g()Z

    move-result v0

    if-nez v0, :cond_812

    iget-object v0, p1, Lo3/g$a0;->r:Lo3/g$o;

    invoke-virtual {v0}, Lo3/g$o;->g()Z

    move-result v0

    if-eqz v0, :cond_4aa

    goto/16 :goto_812

    :cond_4aa
    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {p0, v0, p1}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    invoke-virtual {p0}, Lo3/h;->k()Z

    move-result v0

    if-nez v0, :cond_4b7

    goto/16 :goto_812

    :cond_4b7
    invoke-virtual {p0}, Lo3/h;->W()Z

    move-result v0

    if-nez v0, :cond_4bf

    goto/16 :goto_812

    :cond_4bf
    iget-object v0, p1, Lo3/g$k;->n:Landroid/graphics/Matrix;

    if-eqz v0, :cond_4c8

    iget-object v1, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    invoke-virtual {v1, v0}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    :cond_4c8
    invoke-virtual {p0, p1}, Lo3/h;->B(Lo3/g$a0;)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {p0, p1}, Lo3/h;->S(Lo3/g$j0;)V

    invoke-virtual {p0, p1}, Lo3/h;->g(Lo3/g$j0;)V

    iget-object v1, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1, v1}, Lo3/h;->f(Lo3/g$j0;Lo3/g$a;)V

    invoke-virtual {p0}, Lo3/h;->F()Z

    move-result v1

    iget-object v2, p0, Lo3/h;->c:Lo3/h$g;

    iget-boolean v2, v2, Lo3/h$g;->b:Z

    if-eqz v2, :cond_4e4

    invoke-virtual {p0, p1, v0}, Lo3/h;->l(Lo3/g$j0;Landroid/graphics/Path;)V

    :cond_4e4
    iget-object v2, p0, Lo3/h;->c:Lo3/h$g;

    iget-boolean v2, v2, Lo3/h$g;->c:Z

    if-eqz v2, :cond_4ed

    invoke-virtual {p0, v0}, Lo3/h;->m(Landroid/graphics/Path;)V

    :cond_4ed
    if-eqz v1, :cond_812

    iget-object p1, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1}, Lo3/h;->E(Lo3/g$a;)V

    goto/16 :goto_812

    :cond_4f6
    instance-of v0, p1, Lo3/g$c;

    if-eqz v0, :cond_554

    check-cast p1, Lo3/g$c;

    iget-object v0, p1, Lo3/g$c;->q:Lo3/g$o;

    if-eqz v0, :cond_812

    invoke-virtual {v0}, Lo3/g$o;->g()Z

    move-result v0

    if-eqz v0, :cond_508

    goto/16 :goto_812

    :cond_508
    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {p0, v0, p1}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    invoke-virtual {p0}, Lo3/h;->k()Z

    move-result v0

    if-nez v0, :cond_515

    goto/16 :goto_812

    :cond_515
    invoke-virtual {p0}, Lo3/h;->W()Z

    move-result v0

    if-nez v0, :cond_51d

    goto/16 :goto_812

    :cond_51d
    iget-object v0, p1, Lo3/g$k;->n:Landroid/graphics/Matrix;

    if-eqz v0, :cond_526

    iget-object v1, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    invoke-virtual {v1, v0}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    :cond_526
    invoke-virtual {p0, p1}, Lo3/h;->y(Lo3/g$c;)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {p0, p1}, Lo3/h;->S(Lo3/g$j0;)V

    invoke-virtual {p0, p1}, Lo3/h;->g(Lo3/g$j0;)V

    iget-object v1, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1, v1}, Lo3/h;->f(Lo3/g$j0;Lo3/g$a;)V

    invoke-virtual {p0}, Lo3/h;->F()Z

    move-result v1

    iget-object v2, p0, Lo3/h;->c:Lo3/h$g;

    iget-boolean v2, v2, Lo3/h$g;->b:Z

    if-eqz v2, :cond_542

    invoke-virtual {p0, p1, v0}, Lo3/h;->l(Lo3/g$j0;Landroid/graphics/Path;)V

    :cond_542
    iget-object v2, p0, Lo3/h;->c:Lo3/h$g;

    iget-boolean v2, v2, Lo3/h$g;->c:Z

    if-eqz v2, :cond_54b

    invoke-virtual {p0, v0}, Lo3/h;->m(Landroid/graphics/Path;)V

    :cond_54b
    if-eqz v1, :cond_812

    iget-object p1, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1}, Lo3/h;->E(Lo3/g$a;)V

    goto/16 :goto_812

    :cond_554
    instance-of v0, p1, Lo3/g$h;

    if-eqz v0, :cond_5be

    check-cast p1, Lo3/g$h;

    iget-object v0, p1, Lo3/g$h;->q:Lo3/g$o;

    if-eqz v0, :cond_812

    iget-object v1, p1, Lo3/g$h;->r:Lo3/g$o;

    if-eqz v1, :cond_812

    invoke-virtual {v0}, Lo3/g$o;->g()Z

    move-result v0

    if-nez v0, :cond_812

    iget-object v0, p1, Lo3/g$h;->r:Lo3/g$o;

    invoke-virtual {v0}, Lo3/g$o;->g()Z

    move-result v0

    if-eqz v0, :cond_572

    goto/16 :goto_812

    :cond_572
    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {p0, v0, p1}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    invoke-virtual {p0}, Lo3/h;->k()Z

    move-result v0

    if-nez v0, :cond_57f

    goto/16 :goto_812

    :cond_57f
    invoke-virtual {p0}, Lo3/h;->W()Z

    move-result v0

    if-nez v0, :cond_587

    goto/16 :goto_812

    :cond_587
    iget-object v0, p1, Lo3/g$k;->n:Landroid/graphics/Matrix;

    if-eqz v0, :cond_590

    iget-object v1, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    invoke-virtual {v1, v0}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    :cond_590
    invoke-virtual {p0, p1}, Lo3/h;->z(Lo3/g$h;)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {p0, p1}, Lo3/h;->S(Lo3/g$j0;)V

    invoke-virtual {p0, p1}, Lo3/h;->g(Lo3/g$j0;)V

    iget-object v1, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1, v1}, Lo3/h;->f(Lo3/g$j0;Lo3/g$a;)V

    invoke-virtual {p0}, Lo3/h;->F()Z

    move-result v1

    iget-object v2, p0, Lo3/h;->c:Lo3/h$g;

    iget-boolean v2, v2, Lo3/h$g;->b:Z

    if-eqz v2, :cond_5ac

    invoke-virtual {p0, p1, v0}, Lo3/h;->l(Lo3/g$j0;Landroid/graphics/Path;)V

    :cond_5ac
    iget-object v2, p0, Lo3/h;->c:Lo3/h$g;

    iget-boolean v2, v2, Lo3/h$g;->c:Z

    if-eqz v2, :cond_5b5

    invoke-virtual {p0, v0}, Lo3/h;->m(Landroid/graphics/Path;)V

    :cond_5b5
    if-eqz v1, :cond_812

    iget-object p1, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1}, Lo3/h;->E(Lo3/g$a;)V

    goto/16 :goto_812

    :cond_5be
    instance-of v0, p1, Lo3/g$p;

    if-eqz v0, :cond_659

    check-cast p1, Lo3/g$p;

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {p0, v0, p1}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    invoke-virtual {p0}, Lo3/h;->k()Z

    move-result v0

    if-nez v0, :cond_5d1

    goto/16 :goto_812

    :cond_5d1
    invoke-virtual {p0}, Lo3/h;->W()Z

    move-result v0

    if-nez v0, :cond_5d9

    goto/16 :goto_812

    :cond_5d9
    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-boolean v0, v0, Lo3/h$g;->c:Z

    if-nez v0, :cond_5e1

    goto/16 :goto_812

    :cond_5e1
    iget-object v0, p1, Lo3/g$k;->n:Landroid/graphics/Matrix;

    if-eqz v0, :cond_5ea

    iget-object v1, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    invoke-virtual {v1, v0}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    :cond_5ea
    iget-object v0, p1, Lo3/g$p;->o:Lo3/g$o;

    if-nez v0, :cond_5f0

    const/4 v0, 0x0

    goto :goto_5f4

    :cond_5f0
    invoke-virtual {v0, p0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v0

    :goto_5f4
    iget-object v1, p1, Lo3/g$p;->p:Lo3/g$o;

    if-nez v1, :cond_5fa

    const/4 v1, 0x0

    goto :goto_5fe

    :cond_5fa
    invoke-virtual {v1, p0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v1

    :goto_5fe
    iget-object v2, p1, Lo3/g$p;->q:Lo3/g$o;

    if-nez v2, :cond_604

    const/4 v2, 0x0

    goto :goto_608

    :cond_604
    invoke-virtual {v2, p0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v2

    :goto_608
    iget-object v3, p1, Lo3/g$p;->r:Lo3/g$o;

    if-nez v3, :cond_60d

    goto :goto_611

    :cond_60d
    invoke-virtual {v3, p0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v4

    :goto_611
    iget-object v3, p1, Lo3/g$j0;->h:Lo3/g$a;

    if-nez v3, :cond_630

    new-instance v3, Lo3/g$a;

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v6

    sub-float v7, v2, v0

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    sub-float v8, v4, v1

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    invoke-direct {v3, v5, v6, v7, v8}, Lo3/g$a;-><init>(FFFF)V

    iput-object v3, p1, Lo3/g$j0;->h:Lo3/g$a;

    :cond_630
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v3, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {p0, p1}, Lo3/h;->S(Lo3/g$j0;)V

    invoke-virtual {p0, p1}, Lo3/h;->g(Lo3/g$j0;)V

    iget-object v0, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1, v0}, Lo3/h;->f(Lo3/g$j0;Lo3/g$a;)V

    invoke-virtual {p0}, Lo3/h;->F()Z

    move-result v0

    invoke-virtual {p0, v3}, Lo3/h;->m(Landroid/graphics/Path;)V

    invoke-virtual {p0, p1}, Lo3/h;->L(Lo3/g$k;)V

    if-eqz v0, :cond_812

    iget-object p1, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1}, Lo3/h;->E(Lo3/g$a;)V

    goto/16 :goto_812

    :cond_659
    instance-of v0, p1, Lo3/g$z;

    if-eqz v0, :cond_6c1

    check-cast p1, Lo3/g$z;

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {p0, v0, p1}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    invoke-virtual {p0}, Lo3/h;->k()Z

    move-result v0

    if-nez v0, :cond_66c

    goto/16 :goto_812

    :cond_66c
    invoke-virtual {p0}, Lo3/h;->W()Z

    move-result v0

    if-nez v0, :cond_674

    goto/16 :goto_812

    :cond_674
    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-boolean v1, v0, Lo3/h$g;->c:Z

    if-nez v1, :cond_680

    iget-boolean v0, v0, Lo3/h$g;->b:Z

    if-nez v0, :cond_680

    goto/16 :goto_812

    :cond_680
    iget-object v0, p1, Lo3/g$k;->n:Landroid/graphics/Matrix;

    if-eqz v0, :cond_689

    iget-object v1, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    invoke-virtual {v1, v0}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    :cond_689
    iget-object v0, p1, Lo3/g$y;->o:[F

    array-length v0, v0

    if-ge v0, v5, :cond_690

    goto/16 :goto_812

    :cond_690
    invoke-static {p1}, Lo3/h;->A(Lo3/g$y;)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {p0, p1}, Lo3/h;->S(Lo3/g$j0;)V

    invoke-virtual {p0, p1}, Lo3/h;->g(Lo3/g$j0;)V

    iget-object v1, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1, v1}, Lo3/h;->f(Lo3/g$j0;Lo3/g$a;)V

    invoke-virtual {p0}, Lo3/h;->F()Z

    move-result v1

    iget-object v2, p0, Lo3/h;->c:Lo3/h$g;

    iget-boolean v2, v2, Lo3/h$g;->b:Z

    if-eqz v2, :cond_6ac

    invoke-virtual {p0, p1, v0}, Lo3/h;->l(Lo3/g$j0;Landroid/graphics/Path;)V

    :cond_6ac
    iget-object v2, p0, Lo3/h;->c:Lo3/h$g;

    iget-boolean v2, v2, Lo3/h$g;->c:Z

    if-eqz v2, :cond_6b5

    invoke-virtual {p0, v0}, Lo3/h;->m(Landroid/graphics/Path;)V

    :cond_6b5
    invoke-virtual {p0, p1}, Lo3/h;->L(Lo3/g$k;)V

    if-eqz v1, :cond_812

    iget-object p1, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1}, Lo3/h;->E(Lo3/g$a;)V

    goto/16 :goto_812

    :cond_6c1
    instance-of v0, p1, Lo3/g$y;

    if-eqz v0, :cond_73d

    check-cast p1, Lo3/g$y;

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {p0, v0, p1}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    invoke-virtual {p0}, Lo3/h;->k()Z

    move-result v0

    if-nez v0, :cond_6d4

    goto/16 :goto_812

    :cond_6d4
    invoke-virtual {p0}, Lo3/h;->W()Z

    move-result v0

    if-nez v0, :cond_6dc

    goto/16 :goto_812

    :cond_6dc
    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-boolean v1, v0, Lo3/h$g;->c:Z

    if-nez v1, :cond_6e8

    iget-boolean v0, v0, Lo3/h$g;->b:Z

    if-nez v0, :cond_6e8

    goto/16 :goto_812

    :cond_6e8
    iget-object v0, p1, Lo3/g$k;->n:Landroid/graphics/Matrix;

    if-eqz v0, :cond_6f1

    iget-object v1, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    invoke-virtual {v1, v0}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    :cond_6f1
    iget-object v0, p1, Lo3/g$y;->o:[F

    array-length v0, v0

    if-ge v0, v5, :cond_6f8

    goto/16 :goto_812

    :cond_6f8
    invoke-static {p1}, Lo3/h;->A(Lo3/g$y;)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {p0, p1}, Lo3/h;->S(Lo3/g$j0;)V

    iget-object v1, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v1, v1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, v1, Lo3/g$d0;->c:Lo3/g$d0$a;

    if-eqz v1, :cond_70e

    sget-object v2, Lo3/g$d0$a;->b:Lo3/g$d0$a;

    if-ne v1, v2, :cond_70e

    sget-object v1, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    goto :goto_710

    :cond_70e
    sget-object v1, Landroid/graphics/Path$FillType;->WINDING:Landroid/graphics/Path$FillType;

    :goto_710
    invoke-virtual {v0, v1}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    invoke-virtual {p0, p1}, Lo3/h;->g(Lo3/g$j0;)V

    iget-object v1, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1, v1}, Lo3/h;->f(Lo3/g$j0;Lo3/g$a;)V

    invoke-virtual {p0}, Lo3/h;->F()Z

    move-result v1

    iget-object v2, p0, Lo3/h;->c:Lo3/h$g;

    iget-boolean v2, v2, Lo3/h$g;->b:Z

    if-eqz v2, :cond_728

    invoke-virtual {p0, p1, v0}, Lo3/h;->l(Lo3/g$j0;Landroid/graphics/Path;)V

    :cond_728
    iget-object v2, p0, Lo3/h;->c:Lo3/h$g;

    iget-boolean v2, v2, Lo3/h$g;->c:Z

    if-eqz v2, :cond_731

    invoke-virtual {p0, v0}, Lo3/h;->m(Landroid/graphics/Path;)V

    :cond_731
    invoke-virtual {p0, p1}, Lo3/h;->L(Lo3/g$k;)V

    if-eqz v1, :cond_812

    iget-object p1, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1}, Lo3/h;->E(Lo3/g$a;)V

    goto/16 :goto_812

    :cond_73d
    instance-of v0, p1, Lo3/g$v0;

    if-eqz v0, :cond_812

    check-cast p1, Lo3/g$v0;

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {p0, v0, p1}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    invoke-virtual {p0}, Lo3/h;->k()Z

    move-result v0

    if-nez v0, :cond_750

    goto/16 :goto_812

    :cond_750
    iget-object v0, p1, Lo3/g$v0;->r:Landroid/graphics/Matrix;

    if-eqz v0, :cond_759

    iget-object v2, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    invoke-virtual {v2, v0}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    :cond_759
    iget-object v0, p1, Lo3/g$z0;->n:Ljava/util/ArrayList;

    if-eqz v0, :cond_771

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_764

    goto :goto_771

    :cond_764
    iget-object v0, p1, Lo3/g$z0;->n:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo3/g$o;

    invoke-virtual {v0, p0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v0

    goto :goto_772

    :cond_771
    :goto_771
    const/4 v0, 0x0

    :goto_772
    iget-object v2, p1, Lo3/g$z0;->o:Ljava/util/ArrayList;

    if-eqz v2, :cond_78a

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-nez v2, :cond_77d

    goto :goto_78a

    :cond_77d
    iget-object v2, p1, Lo3/g$z0;->o:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lo3/g$o;

    invoke-virtual {v2, p0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v2

    goto :goto_78b

    :cond_78a
    :goto_78a
    const/4 v2, 0x0

    :goto_78b
    iget-object v3, p1, Lo3/g$z0;->p:Ljava/util/ArrayList;

    if-eqz v3, :cond_7a3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-nez v3, :cond_796

    goto :goto_7a3

    :cond_796
    iget-object v3, p1, Lo3/g$z0;->p:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lo3/g$o;

    invoke-virtual {v3, p0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v3

    goto :goto_7a4

    :cond_7a3
    :goto_7a3
    const/4 v3, 0x0

    :goto_7a4
    iget-object v5, p1, Lo3/g$z0;->q:Ljava/util/ArrayList;

    if-eqz v5, :cond_7bb

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-nez v5, :cond_7af

    goto :goto_7bb

    :cond_7af
    iget-object v4, p1, Lo3/g$z0;->q:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo3/g$o;

    invoke-virtual {v1, p0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v4

    :cond_7bb
    :goto_7bb
    invoke-virtual {p0}, Lo3/h;->v()Lo3/g$d0$f;

    move-result-object v1

    sget-object v5, Lo3/g$d0$f;->a:Lo3/g$d0$f;

    if-eq v1, v5, :cond_7cf

    invoke-virtual {p0, p1}, Lo3/h;->d(Lo3/g$x0;)F

    move-result v5

    sget-object v6, Lo3/g$d0$f;->b:Lo3/g$d0$f;

    if-ne v1, v6, :cond_7ce

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v5, v1

    :cond_7ce
    sub-float/2addr v0, v5

    :cond_7cf
    iget-object v1, p1, Lo3/g$j0;->h:Lo3/g$a;

    if-nez v1, :cond_7f2

    new-instance v1, Lo3/h$h;

    invoke-direct {v1, p0, v0, v2}, Lo3/h$h;-><init>(Lo3/h;FF)V

    invoke-virtual {p0, p1, v1}, Lo3/h;->n(Lo3/g$x0;Lo3/h$i;)V

    new-instance v5, Lo3/g$a;

    iget-object v6, v1, Lo3/h$h;->c:Landroid/graphics/RectF;

    iget v7, v6, Landroid/graphics/RectF;->left:F

    iget v8, v6, Landroid/graphics/RectF;->top:F

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    iget-object v1, v1, Lo3/h$h;->c:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-direct {v5, v7, v8, v6, v1}, Lo3/g$a;-><init>(FFFF)V

    iput-object v5, p1, Lo3/g$j0;->h:Lo3/g$a;

    :cond_7f2
    invoke-virtual {p0, p1}, Lo3/h;->S(Lo3/g$j0;)V

    invoke-virtual {p0, p1}, Lo3/h;->g(Lo3/g$j0;)V

    iget-object v1, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1, v1}, Lo3/h;->f(Lo3/g$j0;Lo3/g$a;)V

    invoke-virtual {p0}, Lo3/h;->F()Z

    move-result v1

    new-instance v5, Lo3/h$e;

    add-float/2addr v0, v3

    add-float/2addr v2, v4

    invoke-direct {v5, p0, v0, v2}, Lo3/h$e;-><init>(Lo3/h;FF)V

    invoke-virtual {p0, p1, v5}, Lo3/h;->n(Lo3/g$x0;Lo3/h$i;)V

    if-eqz v1, :cond_812

    iget-object p1, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1}, Lo3/h;->E(Lo3/g$a;)V

    :cond_812
    :goto_812
    invoke-virtual {p0}, Lo3/h;->P()V

    return-void
.end method

.method public final I(Lo3/g$g0;Z)V
    .registers 5

    if-eqz p2, :cond_12

    iget-object v0, p0, Lo3/h;->e:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lo3/h;->f:Ljava/util/Stack;

    iget-object v1, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    invoke-virtual {v1}, Landroid/graphics/Canvas;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_12
    iget-object p1, p1, Lo3/g$g0;->i:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo3/g$m0;

    invoke-virtual {p0, v0}, Lo3/h;->H(Lo3/g$m0;)V

    goto :goto_18

    :cond_28
    if-eqz p2, :cond_34

    iget-object p1, p0, Lo3/h;->e:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    iget-object p1, p0, Lo3/h;->f:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    :cond_34
    return-void
.end method

.method public final J(Lo3/g;Lo3/f;)V
    .registers 11

    iget-object v0, p1, Lo3/g;->b:Lo3/b$p;

    iput-object p1, p0, Lo3/h;->b:Lo3/g;

    iget-object p1, p1, Lo3/g;->a:Lo3/g$e0;

    if-nez p1, :cond_10

    const-string p1, "SVGAndroidRenderer"

    const-string p2, "Nothing to render. Document is empty."

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_10
    iget-object v1, p1, Lo3/g$q0;->o:Lo3/g$a;

    iget-object v2, p1, Lo3/g$o0;->n:Lo3/e;

    iget-object v3, p2, Lo3/f;->a:Lo3/b$p;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_28

    iget-object v3, v3, Lo3/b$p;->a:Ljava/util/ArrayList;

    if-eqz v3, :cond_23

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    goto :goto_24

    :cond_23
    const/4 v3, 0x0

    :goto_24
    if-lez v3, :cond_28

    const/4 v3, 0x1

    goto :goto_29

    :cond_28
    const/4 v3, 0x0

    :goto_29
    if-eqz v3, :cond_30

    iget-object v3, p2, Lo3/f;->a:Lo3/b$p;

    invoke-virtual {v0, v3}, Lo3/b$p;->b(Lo3/b$p;)V

    :cond_30
    new-instance v3, Lo3/h$g;

    invoke-direct {v3}, Lo3/h$g;-><init>()V

    iput-object v3, p0, Lo3/h;->c:Lo3/h$g;

    new-instance v3, Ljava/util/Stack;

    invoke-direct {v3}, Ljava/util/Stack;-><init>()V

    iput-object v3, p0, Lo3/h;->d:Ljava/util/Stack;

    iget-object v3, p0, Lo3/h;->c:Lo3/h$g;

    invoke-static {}, Lo3/g$d0;->a()Lo3/g$d0;

    move-result-object v6

    invoke-virtual {p0, v3, v6}, Lo3/h;->T(Lo3/h$g;Lo3/g$d0;)V

    iget-object v3, p0, Lo3/h;->c:Lo3/h$g;

    const/4 v6, 0x0

    iput-object v6, v3, Lo3/h$g;->f:Lo3/g$a;

    iput-boolean v5, v3, Lo3/h$g;->h:Z

    iget-object v6, p0, Lo3/h;->d:Ljava/util/Stack;

    new-instance v7, Lo3/h$g;

    invoke-direct {v7, v3}, Lo3/h$g;-><init>(Lo3/h$g;)V

    invoke-virtual {v6, v7}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Ljava/util/Stack;

    invoke-direct {v3}, Ljava/util/Stack;-><init>()V

    iput-object v3, p0, Lo3/h;->f:Ljava/util/Stack;

    new-instance v3, Ljava/util/Stack;

    invoke-direct {v3}, Ljava/util/Stack;-><init>()V

    iput-object v3, p0, Lo3/h;->e:Ljava/util/Stack;

    iget-object v3, p1, Lo3/g$k0;->d:Ljava/lang/Boolean;

    if-eqz v3, :cond_72

    iget-object v6, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    iput-boolean v3, v6, Lo3/h$g;->h:Z

    :cond_72
    invoke-virtual {p0}, Lo3/h;->Q()V

    new-instance v3, Lo3/g$a;

    iget-object v6, p2, Lo3/f;->b:Lo3/g$a;

    invoke-direct {v3, v6}, Lo3/g$a;-><init>(Lo3/g$a;)V

    iget-object v6, p1, Lo3/g$e0;->r:Lo3/g$o;

    if-eqz v6, :cond_88

    iget v7, v3, Lo3/g$a;->c:F

    invoke-virtual {v6, p0, v7}, Lo3/g$o;->b(Lo3/h;F)F

    move-result v6

    iput v6, v3, Lo3/g$a;->c:F

    :cond_88
    iget-object v6, p1, Lo3/g$e0;->s:Lo3/g$o;

    if-eqz v6, :cond_94

    iget v7, v3, Lo3/g$a;->d:F

    invoke-virtual {v6, p0, v7}, Lo3/g$o;->b(Lo3/h;F)F

    move-result v6

    iput v6, v3, Lo3/g$a;->d:F

    :cond_94
    invoke-virtual {p0, p1, v3, v1, v2}, Lo3/h;->G(Lo3/g$e0;Lo3/g$a;Lo3/g$a;Lo3/e;)V

    invoke-virtual {p0}, Lo3/h;->P()V

    iget-object p1, p2, Lo3/f;->a:Lo3/b$p;

    if-eqz p1, :cond_ab

    iget-object p1, p1, Lo3/b$p;->a:Ljava/util/ArrayList;

    if-eqz p1, :cond_a7

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    goto :goto_a8

    :cond_a7
    const/4 p1, 0x0

    :goto_a8
    if-lez p1, :cond_ab

    goto :goto_ac

    :cond_ab
    const/4 v4, 0x0

    :goto_ac
    if-eqz v4, :cond_cd

    iget-object p1, v0, Lo3/b$p;->a:Ljava/util/ArrayList;

    if-nez p1, :cond_b3

    goto :goto_cd

    :cond_b3
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_b7
    :goto_b7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_cd

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lo3/b$o;

    iget-object p2, p2, Lo3/b$o;->c:Lo3/b$s;

    sget-object v0, Lo3/b$s;->b:Lo3/b$s;

    if-ne p2, v0, :cond_b7

    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_b7

    :cond_cd
    :goto_cd
    return-void
.end method

.method public final K(Lo3/g$q;Lo3/h$b;)V
    .registers 15

    invoke-virtual {p0}, Lo3/h;->Q()V

    iget-object v0, p1, Lo3/g$q;->u:Ljava/lang/Float;

    const/4 v1, 0x0

    if-eqz v0, :cond_33

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget v0, p2, Lo3/h$b;->c:F

    cmpl-float v2, v0, v1

    if-nez v2, :cond_1e

    iget v2, p2, Lo3/h$b;->d:F

    cmpl-float v2, v2, v1

    if-eqz v2, :cond_33

    :cond_1e
    iget v2, p2, Lo3/h$b;->d:F

    float-to-double v2, v2

    float-to-double v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v2

    double-to-float v0, v2

    goto :goto_34

    :cond_2c
    iget-object v0, p1, Lo3/g$q;->u:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_34

    :cond_33
    const/4 v0, 0x0

    :goto_34
    iget-boolean v2, p1, Lo3/g$q;->p:Z

    if-eqz v2, :cond_3b

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_45

    :cond_3b
    iget-object v2, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v2, v2, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v2, v2, Lo3/g$d0;->g:Lo3/g$o;

    invoke-virtual {v2}, Lo3/g$o;->c()F

    move-result v2

    :goto_45
    invoke-virtual {p0, p1}, Lo3/h;->t(Lo3/g$k0;)Lo3/h$g;

    move-result-object v3

    iput-object v3, p0, Lo3/h;->c:Lo3/h$g;

    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    iget v4, p2, Lo3/h$b;->a:F

    iget p2, p2, Lo3/h$b;->b:F

    invoke-virtual {v3, v4, p2}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    invoke-virtual {v3, v0}, Landroid/graphics/Matrix;->preRotate(F)Z

    invoke-virtual {v3, v2, v2}, Landroid/graphics/Matrix;->preScale(FF)Z

    iget-object p2, p1, Lo3/g$q;->q:Lo3/g$o;

    if-eqz p2, :cond_66

    invoke-virtual {p2, p0}, Lo3/g$o;->d(Lo3/h;)F

    move-result p2

    goto :goto_67

    :cond_66
    const/4 p2, 0x0

    :goto_67
    iget-object v0, p1, Lo3/g$q;->r:Lo3/g$o;

    if-eqz v0, :cond_70

    invoke-virtual {v0, p0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v0

    goto :goto_71

    :cond_70
    const/4 v0, 0x0

    :goto_71
    iget-object v2, p1, Lo3/g$q;->s:Lo3/g$o;

    const/high16 v4, 0x40400000    # 3.0f

    if-eqz v2, :cond_7c

    invoke-virtual {v2, p0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v2

    goto :goto_7e

    :cond_7c
    const/high16 v2, 0x40400000    # 3.0f

    :goto_7e
    iget-object v5, p1, Lo3/g$q;->t:Lo3/g$o;

    if-eqz v5, :cond_86

    invoke-virtual {v5, p0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v4

    :cond_86
    iget-object v5, p1, Lo3/g$q0;->o:Lo3/g$a;

    iget-object v6, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    if-eqz v5, :cond_11b

    iget v7, v5, Lo3/g$a;->c:F

    div-float v7, v2, v7

    iget v5, v5, Lo3/g$a;->d:F

    div-float v5, v4, v5

    iget-object v8, p1, Lo3/g$o0;->n:Lo3/e;

    if-eqz v8, :cond_99

    goto :goto_9b

    :cond_99
    sget-object v8, Lo3/e;->d:Lo3/e;

    :goto_9b
    sget-object v9, Lo3/e;->c:Lo3/e;

    invoke-virtual {v8, v9}, Lo3/e;->equals(Ljava/lang/Object;)Z

    move-result v9

    iget-object v10, v8, Lo3/e;->a:Lo3/e$a;

    if-nez v9, :cond_b7

    iget-object v8, v8, Lo3/e;->b:Lo3/e$b;

    sget-object v9, Lo3/e$b;->b:Lo3/e$b;

    if-ne v8, v9, :cond_b1

    invoke-static {v7, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    :goto_af
    move v7, v5

    goto :goto_b6

    :cond_b1
    invoke-static {v7, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    goto :goto_af

    :goto_b6
    move v5, v7

    :cond_b7
    neg-float p2, p2

    mul-float p2, p2, v7

    neg-float v0, v0

    mul-float v0, v0, v5

    invoke-virtual {v3, p2, v0}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    invoke-virtual {v6, v3}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    iget-object p2, p1, Lo3/g$q0;->o:Lo3/g$a;

    iget v0, p2, Lo3/g$a;->c:F

    mul-float v0, v0, v7

    iget p2, p2, Lo3/g$a;->d:F

    mul-float p2, p2, v5

    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    move-result v8

    const/4 v9, 0x2

    const/high16 v11, 0x40000000    # 2.0f

    if-eq v8, v9, :cond_ee

    const/4 v9, 0x3

    if-eq v8, v9, :cond_e9

    const/4 v9, 0x5

    if-eq v8, v9, :cond_ee

    const/4 v9, 0x6

    if-eq v8, v9, :cond_e9

    const/16 v9, 0x8

    if-eq v8, v9, :cond_ee

    const/16 v9, 0x9

    if-eq v8, v9, :cond_e9

    const/4 v0, 0x0

    goto :goto_f2

    :cond_e9
    sub-float v0, v2, v0

    :goto_eb
    sub-float v0, v1, v0

    goto :goto_f2

    :cond_ee
    sub-float v0, v2, v0

    div-float/2addr v0, v11

    goto :goto_eb

    :goto_f2
    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    move-result v8

    packed-switch v8, :pswitch_data_146

    goto :goto_102

    :pswitch_fa
    sub-float p2, v4, p2

    :goto_fc
    sub-float/2addr v1, p2

    goto :goto_102

    :pswitch_fe
    sub-float p2, v4, p2

    div-float/2addr p2, v11

    goto :goto_fc

    :goto_102
    iget-object p2, p0, Lo3/h;->c:Lo3/h$g;

    iget-object p2, p2, Lo3/h$g;->a:Lo3/g$d0;

    iget-object p2, p2, Lo3/g$d0;->v:Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez p2, :cond_111

    invoke-virtual {p0, v0, v1, v2, v4}, Lo3/h;->N(FFFF)V

    :cond_111
    invoke-virtual {v3}, Landroid/graphics/Matrix;->reset()V

    invoke-virtual {v3, v7, v5}, Landroid/graphics/Matrix;->preScale(FF)Z

    invoke-virtual {v6, v3}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    goto :goto_132

    :cond_11b
    neg-float p2, p2

    neg-float v0, v0

    invoke-virtual {v3, p2, v0}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    invoke-virtual {v6, v3}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    iget-object p2, p0, Lo3/h;->c:Lo3/h$g;

    iget-object p2, p2, Lo3/h$g;->a:Lo3/g$d0;

    iget-object p2, p2, Lo3/g$d0;->v:Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez p2, :cond_132

    invoke-virtual {p0, v1, v1, v2, v4}, Lo3/h;->N(FFFF)V

    :cond_132
    :goto_132
    invoke-virtual {p0}, Lo3/h;->F()Z

    move-result p2

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lo3/h;->I(Lo3/g$g0;Z)V

    if-eqz p2, :cond_141

    iget-object p1, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1}, Lo3/h;->E(Lo3/g$a;)V

    :cond_141
    invoke-virtual {p0}, Lo3/h;->P()V

    return-void

    nop

    :pswitch_data_146
    .packed-switch 0x4
        :pswitch_fe
        :pswitch_fe
        :pswitch_fe
        :pswitch_fa
        :pswitch_fa
        :pswitch_fa
    .end packed-switch
.end method

.method public final L(Lo3/g$k;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v2, v2, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v3, v2, Lo3/g$d0;->x:Ljava/lang/String;

    if-nez v3, :cond_16

    iget-object v4, v2, Lo3/g$d0;->y:Ljava/lang/String;

    if-nez v4, :cond_16

    iget-object v2, v2, Lo3/g$d0;->z:Ljava/lang/String;

    if-nez v2, :cond_16

    goto/16 :goto_1ec

    :cond_16
    const/4 v2, 0x0

    const-string v4, "Marker reference \'%s\' not found"

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v3, :cond_35

    iget-object v7, v1, Lo3/g$m0;->a:Lo3/g;

    invoke-virtual {v7, v3}, Lo3/g;->d(Ljava/lang/String;)Lo3/g$k0;

    move-result-object v3

    if-eqz v3, :cond_28

    check-cast v3, Lo3/g$q;

    goto :goto_36

    :cond_28
    iget-object v3, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v3, v3, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v3, v3, Lo3/g$d0;->x:Ljava/lang/String;

    new-array v7, v6, [Ljava/lang/Object;

    aput-object v3, v7, v2

    invoke-static {v4, v7}, Lo3/h;->o(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_35
    move-object v3, v5

    :goto_36
    iget-object v7, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v7, v7, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v7, v7, Lo3/g$d0;->y:Ljava/lang/String;

    if-eqz v7, :cond_56

    iget-object v8, v1, Lo3/g$m0;->a:Lo3/g;

    invoke-virtual {v8, v7}, Lo3/g;->d(Ljava/lang/String;)Lo3/g$k0;

    move-result-object v7

    if-eqz v7, :cond_49

    check-cast v7, Lo3/g$q;

    goto :goto_57

    :cond_49
    iget-object v7, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v7, v7, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v7, v7, Lo3/g$d0;->y:Ljava/lang/String;

    new-array v8, v6, [Ljava/lang/Object;

    aput-object v7, v8, v2

    invoke-static {v4, v8}, Lo3/h;->o(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_56
    move-object v7, v5

    :goto_57
    iget-object v8, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v8, v8, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v8, v8, Lo3/g$d0;->z:Ljava/lang/String;

    if-eqz v8, :cond_77

    iget-object v9, v1, Lo3/g$m0;->a:Lo3/g;

    invoke-virtual {v9, v8}, Lo3/g;->d(Ljava/lang/String;)Lo3/g$k0;

    move-result-object v8

    if-eqz v8, :cond_6a

    check-cast v8, Lo3/g$q;

    goto :goto_78

    :cond_6a
    iget-object v8, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v8, v8, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v8, v8, Lo3/g$d0;->z:Ljava/lang/String;

    new-array v9, v6, [Ljava/lang/Object;

    aput-object v8, v9, v2

    invoke-static {v4, v9}, Lo3/h;->o(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_77
    move-object v8, v5

    :goto_78
    instance-of v4, v1, Lo3/g$u;

    const/4 v9, 0x2

    const/4 v10, 0x0

    if-eqz v4, :cond_8f

    new-instance v4, Lo3/h$a;

    check-cast v1, Lo3/g$u;

    iget-object v1, v1, Lo3/g$u;->o:Lo3/g$v;

    invoke-direct {v4, v0, v1}, Lo3/h$a;-><init>(Lo3/h;Lo3/g$v;)V

    iget-object v1, v4, Lo3/h$a;->a:Ljava/util/ArrayList;

    const/16 v16, 0x1

    :goto_8b
    const/16 v17, 0x0

    goto/16 :goto_154

    :cond_8f
    instance-of v4, v1, Lo3/g$p;

    if-eqz v4, :cond_da

    check-cast v1, Lo3/g$p;

    iget-object v4, v1, Lo3/g$p;->o:Lo3/g$o;

    if-eqz v4, :cond_9e

    invoke-virtual {v4, v0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v4

    goto :goto_9f

    :cond_9e
    const/4 v4, 0x0

    :goto_9f
    iget-object v11, v1, Lo3/g$p;->p:Lo3/g$o;

    if-eqz v11, :cond_a8

    invoke-virtual {v11, v0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v11

    goto :goto_a9

    :cond_a8
    const/4 v11, 0x0

    :goto_a9
    iget-object v12, v1, Lo3/g$p;->q:Lo3/g$o;

    if-eqz v12, :cond_b2

    invoke-virtual {v12, v0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v12

    goto :goto_b3

    :cond_b2
    const/4 v12, 0x0

    :goto_b3
    iget-object v1, v1, Lo3/g$p;->r:Lo3/g$o;

    if-eqz v1, :cond_bc

    invoke-virtual {v1, v0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v1

    goto :goto_bd

    :cond_bc
    const/4 v1, 0x0

    :goto_bd
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13, v9}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v14, Lo3/h$b;

    sub-float v15, v12, v4

    const/16 v16, 0x1

    sub-float v6, v1, v11

    invoke-direct {v14, v4, v11, v15, v6}, Lo3/h$b;-><init>(FFFF)V

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v4, Lo3/h$b;

    invoke-direct {v4, v12, v1, v15, v6}, Lo3/h$b;-><init>(FFFF)V

    invoke-virtual {v13, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v1, v13

    goto :goto_8b

    :cond_da
    const/16 v16, 0x1

    check-cast v1, Lo3/g$y;

    iget-object v4, v1, Lo3/g$y;->o:[F

    array-length v4, v4

    if-ge v4, v9, :cond_e5

    move-object v1, v5

    goto :goto_8b

    :cond_e5
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v11, Lo3/h$b;

    iget-object v12, v1, Lo3/g$y;->o:[F

    aget v13, v12, v2

    aget v12, v12, v16

    invoke-direct {v11, v13, v12, v10, v10}, Lo3/h$b;-><init>(FFFF)V

    const/4 v12, 0x2

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_f8
    iget v15, v11, Lo3/h$b;->b:F

    const/16 v17, 0x0

    iget v10, v11, Lo3/h$b;->a:F

    if-ge v12, v4, :cond_11e

    iget-object v13, v1, Lo3/g$y;->o:[F

    aget v14, v13, v12

    add-int/lit8 v18, v12, 0x1

    aget v13, v13, v18

    invoke-virtual {v11, v14, v13}, Lo3/h$b;->a(FF)V

    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v11, Lo3/h$b;

    sub-float v10, v14, v10

    sub-float v15, v13, v15

    invoke-direct {v11, v14, v13, v10, v15}, Lo3/h$b;-><init>(FFFF)V

    add-int/lit8 v12, v12, 0x2

    move v10, v14

    move v14, v13

    move v13, v10

    const/4 v10, 0x0

    goto :goto_f8

    :cond_11e
    instance-of v4, v1, Lo3/g$z;

    if-eqz v4, :cond_150

    iget-object v1, v1, Lo3/g$y;->o:[F

    aget v4, v1, v2

    cmpl-float v12, v13, v4

    if-eqz v12, :cond_14e

    aget v1, v1, v16

    cmpl-float v12, v14, v1

    if-eqz v12, :cond_14e

    invoke-virtual {v11, v4, v1}, Lo3/h$b;->a(FF)V

    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v11, Lo3/h$b;

    sub-float v10, v4, v10

    sub-float v12, v1, v15

    invoke-direct {v11, v4, v1, v10, v12}, Lo3/h$b;-><init>(FFFF)V

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo3/h$b;

    invoke-virtual {v11, v1}, Lo3/h$b;->b(Lo3/h$b;)V

    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v6, v2, v11}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_14e
    :goto_14e
    move-object v1, v6

    goto :goto_154

    :cond_150
    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14e

    :goto_154
    if-nez v1, :cond_158

    goto/16 :goto_1ec

    :cond_158
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_160

    goto/16 :goto_1ec

    :cond_160
    iget-object v6, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v6, v6, Lo3/h$g;->a:Lo3/g$d0;

    iput-object v5, v6, Lo3/g$d0;->z:Ljava/lang/String;

    iput-object v5, v6, Lo3/g$d0;->y:Ljava/lang/String;

    iput-object v5, v6, Lo3/g$d0;->x:Ljava/lang/String;

    if-eqz v3, :cond_175

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lo3/h$b;

    invoke-virtual {v0, v3, v5}, Lo3/h;->K(Lo3/g$q;Lo3/h$b;)V

    :cond_175
    if-eqz v7, :cond_1dd

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-le v3, v9, :cond_1dd

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lo3/h$b;

    const/4 v3, 0x1

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lo3/h$b;

    move-object v3, v2

    move-object v2, v5

    const/4 v5, 0x1

    :goto_18d
    add-int/lit8 v6, v4, -0x1

    if-ge v5, v6, :cond_1dd

    add-int/lit8 v5, v5, 0x1

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lo3/h$b;

    iget-boolean v9, v2, Lo3/h$b;->e:Z

    if-eqz v9, :cond_1d7

    iget v9, v2, Lo3/h$b;->c:F

    iget v10, v2, Lo3/h$b;->d:F

    iget v11, v2, Lo3/h$b;->a:F

    iget v12, v3, Lo3/h$b;->a:F

    sub-float v12, v11, v12

    iget v13, v2, Lo3/h$b;->b:F

    iget v3, v3, Lo3/h$b;->b:F

    sub-float v3, v13, v3

    mul-float v12, v12, v9

    mul-float v3, v3, v10

    add-float/2addr v3, v12

    cmpl-float v12, v3, v17

    if-nez v12, :cond_1c1

    iget v3, v6, Lo3/h$b;->a:F

    sub-float/2addr v3, v11

    iget v11, v6, Lo3/h$b;->b:F

    sub-float/2addr v11, v13

    mul-float v3, v3, v9

    mul-float v11, v11, v10

    add-float/2addr v3, v11

    :cond_1c1
    cmpl-float v3, v3, v17

    if-lez v3, :cond_1c6

    goto :goto_1d7

    :cond_1c6
    if-nez v3, :cond_1d1

    cmpl-float v3, v9, v17

    if-gtz v3, :cond_1d7

    cmpl-float v3, v10, v17

    if-ltz v3, :cond_1d1

    goto :goto_1d7

    :cond_1d1
    neg-float v3, v9

    iput v3, v2, Lo3/h$b;->c:F

    neg-float v3, v10

    iput v3, v2, Lo3/h$b;->d:F

    :cond_1d7
    :goto_1d7
    invoke-virtual {v0, v7, v2}, Lo3/h;->K(Lo3/g$q;Lo3/h$b;)V

    move-object v3, v2

    move-object v2, v6

    goto :goto_18d

    :cond_1dd
    if-eqz v8, :cond_1ec

    const/16 v16, 0x1

    add-int/lit8 v4, v4, -0x1

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo3/h$b;

    invoke-virtual {v0, v8, v1}, Lo3/h;->K(Lo3/g$q;Lo3/h$b;)V

    :cond_1ec
    :goto_1ec
    return-void
.end method

.method public final M(Lo3/g$r;Lo3/g$a;)V
    .registers 7

    iget-object v0, p1, Lo3/g$r;->n:Ljava/lang/Boolean;

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p1, Lo3/g$r;->p:Lo3/g$o;

    if-eqz v0, :cond_15

    invoke-virtual {v0, p0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v0

    goto :goto_17

    :cond_15
    iget v0, p2, Lo3/g$a;->c:F

    :goto_17
    iget-object v2, p1, Lo3/g$r;->q:Lo3/g$o;

    if-eqz v2, :cond_20

    invoke-virtual {v2, p0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v2

    goto :goto_42

    :cond_20
    iget v2, p2, Lo3/g$a;->d:F

    goto :goto_42

    :cond_23
    iget-object v0, p1, Lo3/g$r;->p:Lo3/g$o;

    const v2, 0x3f99999a    # 1.2f

    if-eqz v0, :cond_2f

    invoke-virtual {v0, p0, v1}, Lo3/g$o;->b(Lo3/h;F)F

    move-result v0

    goto :goto_32

    :cond_2f
    const v0, 0x3f99999a    # 1.2f

    :goto_32
    iget-object v3, p1, Lo3/g$r;->q:Lo3/g$o;

    if-eqz v3, :cond_3a

    invoke-virtual {v3, p0, v1}, Lo3/g$o;->b(Lo3/h;F)F

    move-result v2

    :cond_3a
    iget v3, p2, Lo3/g$a;->c:F

    mul-float v0, v0, v3

    iget v3, p2, Lo3/g$a;->d:F

    mul-float v2, v2, v3

    :goto_42
    const/4 v3, 0x0

    cmpl-float v0, v0, v3

    if-eqz v0, :cond_8e

    cmpl-float v0, v2, v3

    if-nez v0, :cond_4c

    goto :goto_8e

    :cond_4c
    invoke-virtual {p0}, Lo3/h;->Q()V

    invoke-virtual {p0, p1}, Lo3/h;->t(Lo3/g$k0;)Lo3/h$g;

    move-result-object v0

    iput-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, v0, Lo3/g$d0;->m:Ljava/lang/Float;

    invoke-virtual {p0}, Lo3/h;->F()Z

    move-result v0

    iget-object v1, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    iget-object v2, p1, Lo3/g$r;->o:Ljava/lang/Boolean;

    if-eqz v2, :cond_7f

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_71

    goto :goto_7f

    :cond_71
    iget v2, p2, Lo3/g$a;->a:F

    iget v3, p2, Lo3/g$a;->b:F

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    iget v2, p2, Lo3/g$a;->c:F

    iget v3, p2, Lo3/g$a;->d:F

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->scale(FF)V

    :cond_7f
    :goto_7f
    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2}, Lo3/h;->I(Lo3/g$g0;Z)V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    if-eqz v0, :cond_8b

    invoke-virtual {p0, p2}, Lo3/h;->E(Lo3/g$a;)V

    :cond_8b
    invoke-virtual {p0}, Lo3/h;->P()V

    :cond_8e
    :goto_8e
    return-void
.end method

.method public final N(FFFF)V
    .registers 6

    add-float/2addr p3, p1

    add-float/2addr p4, p2

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->w:Lo3/g$b;

    if-eqz v0, :cond_38

    iget-object v0, v0, Lo3/g$b;->d:Lo3/g$o;

    invoke-virtual {v0, p0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v0

    add-float/2addr p1, v0

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->w:Lo3/g$b;

    iget-object v0, v0, Lo3/g$b;->a:Lo3/g$o;

    invoke-virtual {v0, p0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v0

    add-float/2addr p2, v0

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->w:Lo3/g$b;

    iget-object v0, v0, Lo3/g$b;->b:Lo3/g$o;

    invoke-virtual {v0, p0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v0

    sub-float/2addr p3, v0

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->w:Lo3/g$b;

    iget-object v0, v0, Lo3/g$b;->c:Lo3/g$o;

    invoke-virtual {v0, p0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v0

    sub-float/2addr p4, v0

    :cond_38
    iget-object v0, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    return-void
.end method

.method public final P()V
    .registers 2

    iget-object v0, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    invoke-virtual {v0}, Landroid/graphics/Canvas;->restore()V

    iget-object v0, p0, Lo3/h;->d:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo3/h$g;

    iput-object v0, p0, Lo3/h;->c:Lo3/h$g;

    return-void
.end method

.method public final Q()V
    .registers 3

    iget-object v0, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I

    iget-object v0, p0, Lo3/h;->d:Ljava/util/Stack;

    iget-object v1, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lo3/h$g;

    iget-object v1, p0, Lo3/h;->c:Lo3/h$g;

    invoke-direct {v0, v1}, Lo3/h$g;-><init>(Lo3/h$g;)V

    iput-object v0, p0, Lo3/h;->c:Lo3/h$g;

    return-void
.end method

.method public final R(Ljava/lang/String;ZZ)Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-boolean v0, v0, Lo3/h$g;->h:Z

    const-string v1, " "

    if-eqz v0, :cond_f

    const-string p2, "[\\n\\t]"

    invoke-virtual {p1, p2, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_f
    const-string v0, "\\n"

    const-string v2, ""

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\\t"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p2, :cond_25

    const-string p2, "^\\s+"

    invoke-virtual {p1, p2, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_25
    if-eqz p3, :cond_2d

    const-string p2, "\\s+$"

    invoke-virtual {p1, p2, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_2d
    const-string p2, "\\s{2,}"

    invoke-virtual {p1, p2, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final S(Lo3/g$j0;)V
    .registers 12

    iget-object v0, p1, Lo3/g$m0;->b:Lo3/g$i0;

    if-nez v0, :cond_6

    goto/16 :goto_f3

    :cond_6
    iget-object v0, p1, Lo3/g$j0;->h:Lo3/g$a;

    if-nez v0, :cond_c

    goto/16 :goto_f3

    :cond_c
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iget-object v1, p0, Lo3/h;->f:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Matrix;

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    move-result v1

    if-eqz v1, :cond_f3

    iget-object v1, p1, Lo3/g$j0;->h:Lo3/g$a;

    iget v2, v1, Lo3/g$a;->a:F

    iget v3, v1, Lo3/g$a;->b:F

    invoke-virtual {v1}, Lo3/g$a;->a()F

    move-result v1

    iget-object v4, p1, Lo3/g$j0;->h:Lo3/g$a;

    iget v5, v4, Lo3/g$a;->b:F

    invoke-virtual {v4}, Lo3/g$a;->a()F

    move-result v4

    iget-object v6, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {v6}, Lo3/g$a;->b()F

    move-result v6

    iget-object p1, p1, Lo3/g$j0;->h:Lo3/g$a;

    iget v7, p1, Lo3/g$a;->a:F

    invoke-virtual {p1}, Lo3/g$a;->b()F

    move-result p1

    const/16 v8, 0x8

    new-array v8, v8, [F

    const/4 v9, 0x0

    aput v2, v8, v9

    const/4 v2, 0x1

    aput v3, v8, v2

    const/4 v3, 0x2

    aput v1, v8, v3

    const/4 v1, 0x3

    aput v5, v8, v1

    const/4 v1, 0x4

    aput v4, v8, v1

    const/4 v1, 0x5

    aput v6, v8, v1

    const/4 v1, 0x6

    aput v7, v8, v1

    const/4 v4, 0x7

    aput p1, v8, v4

    iget-object p1, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getMatrix()Landroid/graphics/Matrix;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    invoke-virtual {v0, v8}, Landroid/graphics/Matrix;->mapPoints([F)V

    new-instance p1, Landroid/graphics/RectF;

    aget v0, v8, v9

    aget v2, v8, v2

    invoke-direct {p1, v0, v2, v0, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    :goto_70
    if-gt v3, v1, :cond_9b

    aget v0, v8, v3

    iget v2, p1, Landroid/graphics/RectF;->left:F

    cmpg-float v2, v0, v2

    if-gez v2, :cond_7c

    iput v0, p1, Landroid/graphics/RectF;->left:F

    :cond_7c
    iget v2, p1, Landroid/graphics/RectF;->right:F

    cmpl-float v2, v0, v2

    if-lez v2, :cond_84

    iput v0, p1, Landroid/graphics/RectF;->right:F

    :cond_84
    add-int/lit8 v0, v3, 0x1

    aget v0, v8, v0

    iget v2, p1, Landroid/graphics/RectF;->top:F

    cmpg-float v2, v0, v2

    if-gez v2, :cond_90

    iput v0, p1, Landroid/graphics/RectF;->top:F

    :cond_90
    iget v2, p1, Landroid/graphics/RectF;->bottom:F

    cmpl-float v2, v0, v2

    if-lez v2, :cond_98

    iput v0, p1, Landroid/graphics/RectF;->bottom:F

    :cond_98
    add-int/lit8 v3, v3, 0x2

    goto :goto_70

    :cond_9b
    iget-object v0, p0, Lo3/h;->e:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo3/g$j0;

    iget-object v1, v0, Lo3/g$j0;->h:Lo3/g$a;

    if-nez v1, :cond_b9

    iget v1, p1, Landroid/graphics/RectF;->left:F

    iget v2, p1, Landroid/graphics/RectF;->top:F

    iget v3, p1, Landroid/graphics/RectF;->right:F

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    new-instance v4, Lo3/g$a;

    sub-float/2addr v3, v1

    sub-float/2addr p1, v2

    invoke-direct {v4, v1, v2, v3, p1}, Lo3/g$a;-><init>(FFFF)V

    iput-object v4, v0, Lo3/g$j0;->h:Lo3/g$a;

    return-void

    :cond_b9
    iget v0, p1, Landroid/graphics/RectF;->left:F

    iget v2, p1, Landroid/graphics/RectF;->top:F

    iget v3, p1, Landroid/graphics/RectF;->right:F

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v3, v0

    sub-float/2addr p1, v2

    iget v4, v1, Lo3/g$a;->a:F

    cmpg-float v4, v0, v4

    if-gez v4, :cond_cb

    iput v0, v1, Lo3/g$a;->a:F

    :cond_cb
    iget v4, v1, Lo3/g$a;->b:F

    cmpg-float v4, v2, v4

    if-gez v4, :cond_d3

    iput v2, v1, Lo3/g$a;->b:F

    :cond_d3
    add-float v4, v0, v3

    invoke-virtual {v1}, Lo3/g$a;->a()F

    move-result v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_e3

    add-float/2addr v0, v3

    iget v3, v1, Lo3/g$a;->a:F

    sub-float/2addr v0, v3

    iput v0, v1, Lo3/g$a;->c:F

    :cond_e3
    add-float v0, v2, p1

    invoke-virtual {v1}, Lo3/g$a;->b()F

    move-result v3

    cmpl-float v0, v0, v3

    if-lez v0, :cond_f3

    add-float/2addr v2, p1

    iget p1, v1, Lo3/g$a;->b:F

    sub-float/2addr v2, p1

    iput v2, v1, Lo3/g$a;->d:F

    :cond_f3
    :goto_f3
    return-void
.end method

.method public final T(Lo3/h$g;Lo3/g$d0;)V
    .registers 16

    const-wide/16 v0, 0x1000

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->n:Lo3/g$e;

    iput-object v1, v0, Lo3/g$d0;->n:Lo3/g$e;

    :cond_e
    const-wide/16 v0, 0x800

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->m:Ljava/lang/Float;

    iput-object v1, v0, Lo3/g$d0;->m:Ljava/lang/Float;

    :cond_1c
    const-wide/16 v0, 0x1

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    sget-object v1, Lo3/g$e;->c:Lo3/g$e;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_39

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v4, p2, Lo3/g$d0;->b:Lo3/g$n0;

    iput-object v4, v0, Lo3/g$d0;->b:Lo3/g$n0;

    iget-object v0, p2, Lo3/g$d0;->b:Lo3/g$n0;

    if-eqz v0, :cond_36

    if-eq v0, v1, :cond_36

    const/4 v0, 0x1

    goto :goto_37

    :cond_36
    const/4 v0, 0x0

    :goto_37
    iput-boolean v0, p1, Lo3/h$g;->b:Z

    :cond_39
    const-wide/16 v4, 0x4

    invoke-static {p2, v4, v5}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_47

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v4, p2, Lo3/g$d0;->d:Ljava/lang/Float;

    iput-object v4, v0, Lo3/g$d0;->d:Ljava/lang/Float;

    :cond_47
    const-wide/16 v4, 0x1805

    invoke-static {p2, v4, v5}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_56

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->b:Lo3/g$n0;

    invoke-static {p1, v3, v0}, Lo3/h;->O(Lo3/h$g;ZLo3/g$n0;)V

    :cond_56
    const-wide/16 v4, 0x2

    invoke-static {p2, v4, v5}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_64

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v4, p2, Lo3/g$d0;->c:Lo3/g$d0$a;

    iput-object v4, v0, Lo3/g$d0;->c:Lo3/g$d0$a;

    :cond_64
    const-wide/16 v4, 0x8

    invoke-static {p2, v4, v5}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_7d

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v4, p2, Lo3/g$d0;->e:Lo3/g$n0;

    iput-object v4, v0, Lo3/g$d0;->e:Lo3/g$n0;

    iget-object v0, p2, Lo3/g$d0;->e:Lo3/g$n0;

    if-eqz v0, :cond_7a

    if-eq v0, v1, :cond_7a

    const/4 v0, 0x1

    goto :goto_7b

    :cond_7a
    const/4 v0, 0x0

    :goto_7b
    iput-boolean v0, p1, Lo3/h$g;->c:Z

    :cond_7d
    const-wide/16 v0, 0x10

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_8b

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->f:Ljava/lang/Float;

    iput-object v1, v0, Lo3/g$d0;->f:Ljava/lang/Float;

    :cond_8b
    const-wide/16 v0, 0x1818

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_9a

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->e:Lo3/g$n0;

    invoke-static {p1, v2, v0}, Lo3/h;->O(Lo3/h$g;ZLo3/g$n0;)V

    :cond_9a
    const-wide v0, 0x800000000L

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_ab

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->L:Lo3/g$d0$i;

    iput-object v1, v0, Lo3/g$d0;->L:Lo3/g$d0$i;

    :cond_ab
    const-wide/16 v0, 0x20

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_c2

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->g:Lo3/g$o;

    iput-object v1, v0, Lo3/g$d0;->g:Lo3/g$o;

    iget-object v0, p1, Lo3/h$g;->e:Landroid/graphics/Paint;

    invoke-virtual {v1, p0}, Lo3/g$o;->a(Lo3/h;)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    :cond_c2
    const-wide/16 v0, 0x40

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_f1

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v4, p1, Lo3/h$g;->e:Landroid/graphics/Paint;

    iget-object v5, p2, Lo3/g$d0;->h:Lo3/g$d0$c;

    iput-object v5, v0, Lo3/g$d0;->h:Lo3/g$d0$c;

    iget-object v0, p2, Lo3/g$d0;->h:Lo3/g$d0$c;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_ec

    if-eq v0, v3, :cond_e6

    if-eq v0, v1, :cond_e0

    goto :goto_f1

    :cond_e0
    sget-object v0, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    goto :goto_f1

    :cond_e6
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    goto :goto_f1

    :cond_ec
    sget-object v0, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    :cond_f1
    :goto_f1
    const-wide/16 v4, 0x80

    invoke-static {p2, v4, v5}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_11f

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v4, p1, Lo3/h$g;->e:Landroid/graphics/Paint;

    iget-object v5, p2, Lo3/g$d0;->i:Lo3/g$d0$d;

    iput-object v5, v0, Lo3/g$d0;->i:Lo3/g$d0$d;

    iget-object v0, p2, Lo3/g$d0;->i:Lo3/g$d0$d;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_11a

    if-eq v0, v3, :cond_114

    if-eq v0, v1, :cond_10e

    goto :goto_11f

    :cond_10e
    sget-object v0, Landroid/graphics/Paint$Join;->BEVEL:Landroid/graphics/Paint$Join;

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    goto :goto_11f

    :cond_114
    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    goto :goto_11f

    :cond_11a
    sget-object v0, Landroid/graphics/Paint$Join;->MITER:Landroid/graphics/Paint$Join;

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    :cond_11f
    :goto_11f
    const-wide/16 v0, 0x100

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_138

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->j:Ljava/lang/Float;

    iput-object v1, v0, Lo3/g$d0;->j:Ljava/lang/Float;

    iget-object v0, p1, Lo3/h$g;->e:Landroid/graphics/Paint;

    iget-object v1, p2, Lo3/g$d0;->j:Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeMiter(F)V

    :cond_138
    const-wide/16 v0, 0x200

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_146

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->k:[Lo3/g$o;

    iput-object v1, v0, Lo3/g$d0;->k:[Lo3/g$o;

    :cond_146
    const-wide/16 v0, 0x400

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_154

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->l:Lo3/g$o;

    iput-object v1, v0, Lo3/g$d0;->l:Lo3/g$o;

    :cond_154
    const-wide/16 v0, 0x600

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1a5

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v4, p1, Lo3/h$g;->e:Landroid/graphics/Paint;

    iget-object v5, v0, Lo3/g$d0;->k:[Lo3/g$o;

    if-nez v5, :cond_169

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    goto :goto_1a5

    :cond_169
    array-length v5, v5

    rem-int/lit8 v6, v5, 0x2

    if-nez v6, :cond_170

    move v6, v5

    goto :goto_172

    :cond_170
    mul-int/lit8 v6, v5, 0x2

    :goto_172
    new-array v7, v6, [F

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_177
    if-ge v9, v6, :cond_189

    iget-object v11, v0, Lo3/g$d0;->k:[Lo3/g$o;

    rem-int v12, v9, v5

    aget-object v11, v11, v12

    invoke-virtual {v11, p0}, Lo3/g$o;->a(Lo3/h;)F

    move-result v11

    aput v11, v7, v9

    add-float/2addr v10, v11

    add-int/lit8 v9, v9, 0x1

    goto :goto_177

    :cond_189
    cmpl-float v5, v10, v8

    if-nez v5, :cond_191

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    goto :goto_1a5

    :cond_191
    iget-object v0, v0, Lo3/g$d0;->l:Lo3/g$o;

    invoke-virtual {v0, p0}, Lo3/g$o;->a(Lo3/h;)F

    move-result v0

    cmpg-float v5, v0, v8

    if-gez v5, :cond_19d

    rem-float/2addr v0, v10

    add-float/2addr v0, v10

    :cond_19d
    new-instance v5, Landroid/graphics/DashPathEffect;

    invoke-direct {v5, v7, v0}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    :cond_1a5
    :goto_1a5
    const-wide/16 v4, 0x4000

    invoke-static {p2, v4, v5}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_1d1

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->d:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    iget-object v4, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v5, p2, Lo3/g$d0;->p:Lo3/g$o;

    iput-object v5, v4, Lo3/g$d0;->p:Lo3/g$o;

    iget-object v4, p1, Lo3/h$g;->d:Landroid/graphics/Paint;

    iget-object v5, p2, Lo3/g$d0;->p:Lo3/g$o;

    invoke-virtual {v5, p0, v0}, Lo3/g$o;->b(Lo3/h;F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v4, p1, Lo3/h$g;->e:Landroid/graphics/Paint;

    iget-object v5, p2, Lo3/g$d0;->p:Lo3/g$o;

    invoke-virtual {v5, p0, v0}, Lo3/g$o;->b(Lo3/h;F)F

    move-result v0

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    :cond_1d1
    const-wide/16 v4, 0x2000

    invoke-static {p2, v4, v5}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_1df

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v4, p2, Lo3/g$d0;->o:Ljava/util/ArrayList;

    iput-object v4, v0, Lo3/g$d0;->o:Ljava/util/ArrayList;

    :cond_1df
    const-wide/32 v4, 0x8000

    invoke-static {p2, v4, v5}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_237

    iget-object v0, p2, Lo3/g$d0;->q:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v4, -0x1

    const/16 v5, 0x64

    if-ne v0, v4, :cond_20d

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->q:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-le v0, v5, :cond_20d

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v4, v0, Lo3/g$d0;->q:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    sub-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iput-object v4, v0, Lo3/g$d0;->q:Ljava/lang/Integer;

    goto :goto_237

    :cond_20d
    iget-object v0, p2, Lo3/g$d0;->q:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v3, :cond_231

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->q:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v4, 0x384

    if-ge v0, v4, :cond_231

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v4, v0, Lo3/g$d0;->q:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iput-object v4, v0, Lo3/g$d0;->q:Ljava/lang/Integer;

    goto :goto_237

    :cond_231
    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v4, p2, Lo3/g$d0;->q:Ljava/lang/Integer;

    iput-object v4, v0, Lo3/g$d0;->q:Ljava/lang/Integer;

    :cond_237
    :goto_237
    const-wide/32 v4, 0x10000

    invoke-static {p2, v4, v5}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_246

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v4, p2, Lo3/g$d0;->r:Lo3/g$d0$b;

    iput-object v4, v0, Lo3/g$d0;->r:Lo3/g$d0$b;

    :cond_246
    const-wide/32 v4, 0x1a000

    invoke-static {p2, v4, v5}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_288

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v4, v0, Lo3/g$d0;->o:Ljava/util/ArrayList;

    if-eqz v4, :cond_272

    iget-object v5, p0, Lo3/h;->b:Lo3/g;

    if-eqz v5, :cond_272

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    :cond_25e
    if-ge v6, v5, :cond_272

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v6, v6, 0x1

    check-cast v1, Ljava/lang/String;

    iget-object v7, v0, Lo3/g$d0;->q:Ljava/lang/Integer;

    iget-object v8, v0, Lo3/g$d0;->r:Lo3/g$d0$b;

    invoke-static {v1, v7, v8}, Lo3/h;->h(Ljava/lang/String;Ljava/lang/Integer;Lo3/g$d0$b;)Landroid/graphics/Typeface;

    move-result-object v1

    if-eqz v1, :cond_25e

    :cond_272
    if-nez v1, :cond_27e

    iget-object v1, v0, Lo3/g$d0;->q:Ljava/lang/Integer;

    iget-object v0, v0, Lo3/g$d0;->r:Lo3/g$d0$b;

    const-string v4, "serif"

    invoke-static {v4, v1, v0}, Lo3/h;->h(Ljava/lang/String;Ljava/lang/Integer;Lo3/g$d0$b;)Landroid/graphics/Typeface;

    move-result-object v1

    :cond_27e
    iget-object v0, p1, Lo3/h$g;->d:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v0, p1, Lo3/h$g;->e:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    :cond_288
    const-wide/32 v0, 0x20000

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_2c5

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p1, Lo3/h$g;->e:Landroid/graphics/Paint;

    iget-object v4, p1, Lo3/h$g;->d:Landroid/graphics/Paint;

    iget-object v5, p2, Lo3/g$d0;->s:Lo3/g$d0$g;

    iput-object v5, v0, Lo3/g$d0;->s:Lo3/g$d0$g;

    iget-object v0, p2, Lo3/g$d0;->s:Lo3/g$d0$g;

    sget-object v5, Lo3/g$d0$g;->d:Lo3/g$d0$g;

    if-ne v0, v5, :cond_2a3

    const/4 v0, 0x1

    goto :goto_2a4

    :cond_2a3
    const/4 v0, 0x0

    :goto_2a4
    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setStrikeThruText(Z)V

    iget-object v0, p2, Lo3/g$d0;->s:Lo3/g$d0$g;

    sget-object v6, Lo3/g$d0$g;->b:Lo3/g$d0$g;

    if-ne v0, v6, :cond_2af

    const/4 v0, 0x1

    goto :goto_2b0

    :cond_2af
    const/4 v0, 0x0

    :goto_2b0
    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setUnderlineText(Z)V

    iget-object v0, p2, Lo3/g$d0;->s:Lo3/g$d0$g;

    if-ne v0, v5, :cond_2b9

    const/4 v0, 0x1

    goto :goto_2ba

    :cond_2b9
    const/4 v0, 0x0

    :goto_2ba
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrikeThruText(Z)V

    iget-object v0, p2, Lo3/g$d0;->s:Lo3/g$d0$g;

    if-ne v0, v6, :cond_2c2

    const/4 v2, 0x1

    :cond_2c2
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setUnderlineText(Z)V

    :cond_2c5
    const-wide v0, 0x1000000000L

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_2d6

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->t:Lo3/g$d0$h;

    iput-object v1, v0, Lo3/g$d0;->t:Lo3/g$d0$h;

    :cond_2d6
    const-wide/32 v0, 0x40000

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_2e5

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->u:Lo3/g$d0$f;

    iput-object v1, v0, Lo3/g$d0;->u:Lo3/g$d0$f;

    :cond_2e5
    const-wide/32 v0, 0x80000

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_2f4

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->v:Ljava/lang/Boolean;

    iput-object v1, v0, Lo3/g$d0;->v:Ljava/lang/Boolean;

    :cond_2f4
    const-wide/32 v0, 0x200000

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_303

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->x:Ljava/lang/String;

    iput-object v1, v0, Lo3/g$d0;->x:Ljava/lang/String;

    :cond_303
    const-wide/32 v0, 0x400000

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_312

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->y:Ljava/lang/String;

    iput-object v1, v0, Lo3/g$d0;->y:Ljava/lang/String;

    :cond_312
    const-wide/32 v0, 0x800000

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_321

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->z:Ljava/lang/String;

    iput-object v1, v0, Lo3/g$d0;->z:Ljava/lang/String;

    :cond_321
    const-wide/32 v0, 0x1000000

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_330

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->A:Ljava/lang/Boolean;

    iput-object v1, v0, Lo3/g$d0;->A:Ljava/lang/Boolean;

    :cond_330
    const-wide/32 v0, 0x2000000

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_33f

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->B:Ljava/lang/Boolean;

    iput-object v1, v0, Lo3/g$d0;->B:Ljava/lang/Boolean;

    :cond_33f
    const-wide/32 v0, 0x100000

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_34e

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->w:Lo3/g$b;

    iput-object v1, v0, Lo3/g$d0;->w:Lo3/g$b;

    :cond_34e
    const-wide/32 v0, 0x10000000

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_35d

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->E:Ljava/lang/String;

    iput-object v1, v0, Lo3/g$d0;->E:Ljava/lang/String;

    :cond_35d
    const-wide/32 v0, 0x20000000

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_36c

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->F:Lo3/g$d0$a;

    iput-object v1, v0, Lo3/g$d0;->F:Lo3/g$d0$a;

    :cond_36c
    const-wide/32 v0, 0x40000000

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_37b

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->G:Ljava/lang/String;

    iput-object v1, v0, Lo3/g$d0;->G:Ljava/lang/String;

    :cond_37b
    const-wide/32 v0, 0x4000000

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_38a

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->C:Lo3/g$n0;

    iput-object v1, v0, Lo3/g$d0;->C:Lo3/g$n0;

    :cond_38a
    const-wide/32 v0, 0x8000000

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_399

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->D:Ljava/lang/Float;

    iput-object v1, v0, Lo3/g$d0;->D:Ljava/lang/Float;

    :cond_399
    const-wide v0, 0x200000000L

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_3aa

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->J:Lo3/g$n0;

    iput-object v1, v0, Lo3/g$d0;->J:Lo3/g$n0;

    :cond_3aa
    const-wide v0, 0x400000000L

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_3bb

    iget-object v0, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, p2, Lo3/g$d0;->K:Ljava/lang/Float;

    iput-object v1, v0, Lo3/g$d0;->K:Ljava/lang/Float;

    :cond_3bb
    const-wide v0, 0x2000000000L

    invoke-static {p2, v0, v1}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v0

    if-eqz v0, :cond_3cc

    iget-object p1, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object p2, p2, Lo3/g$d0;->M:Lo3/g$d0$e;

    iput-object p2, p1, Lo3/g$d0;->M:Lo3/g$d0$e;

    :cond_3cc
    return-void
.end method

.method public final U(Lo3/h$g;Lo3/g$k0;)V
    .registers 8

    iget-object v0, p2, Lo3/g$m0;->b:Lo3/g$i0;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    iget-object v2, p1, Lo3/h$g;->a:Lo3/g$d0;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v4, v2, Lo3/g$d0;->A:Ljava/lang/Boolean;

    if-eqz v0, :cond_17

    goto :goto_19

    :cond_17
    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_19
    iput-object v4, v2, Lo3/g$d0;->v:Ljava/lang/Boolean;

    const/4 v0, 0x0

    iput-object v0, v2, Lo3/g$d0;->w:Lo3/g$b;

    iput-object v0, v2, Lo3/g$d0;->E:Ljava/lang/String;

    iput-object v3, v2, Lo3/g$d0;->m:Ljava/lang/Float;

    sget-object v4, Lo3/g$e;->b:Lo3/g$e;

    iput-object v4, v2, Lo3/g$d0;->C:Lo3/g$n0;

    iput-object v3, v2, Lo3/g$d0;->D:Ljava/lang/Float;

    iput-object v0, v2, Lo3/g$d0;->G:Ljava/lang/String;

    iput-object v0, v2, Lo3/g$d0;->H:Lo3/g$n0;

    iput-object v3, v2, Lo3/g$d0;->I:Ljava/lang/Float;

    iput-object v0, v2, Lo3/g$d0;->J:Lo3/g$n0;

    iput-object v3, v2, Lo3/g$d0;->K:Ljava/lang/Float;

    sget-object v0, Lo3/g$d0$i;->a:Lo3/g$d0$i;

    iput-object v0, v2, Lo3/g$d0;->L:Lo3/g$d0$i;

    iget-object v0, p2, Lo3/g$k0;->e:Lo3/g$d0;

    if-eqz v0, :cond_3d

    invoke-virtual {p0, p1, v0}, Lo3/h;->T(Lo3/h$g;Lo3/g$d0;)V

    :cond_3d
    iget-object v0, p0, Lo3/h;->b:Lo3/g;

    iget-object v0, v0, Lo3/g;->b:Lo3/b$p;

    iget-object v0, v0, Lo3/b$p;->a:Ljava/util/ArrayList;

    if-eqz v0, :cond_6e

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4c

    goto :goto_6e

    :cond_4c
    iget-object v0, p0, Lo3/h;->b:Lo3/g;

    iget-object v0, v0, Lo3/g;->b:Lo3/b$p;

    iget-object v0, v0, Lo3/b$p;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    :cond_56
    :goto_56
    if-ge v1, v2, :cond_6e

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v1, v1, 0x1

    check-cast v3, Lo3/b$o;

    iget-object v4, v3, Lo3/b$o;->a:Lo3/b$q;

    invoke-static {v4, p2}, Lo3/b;->g(Lo3/b$q;Lo3/g$k0;)Z

    move-result v4

    if-eqz v4, :cond_56

    iget-object v3, v3, Lo3/b$o;->b:Lo3/g$d0;

    invoke-virtual {p0, p1, v3}, Lo3/h;->T(Lo3/h$g;Lo3/g$d0;)V

    goto :goto_56

    :cond_6e
    :goto_6e
    iget-object p2, p2, Lo3/g$k0;->f:Lo3/g$d0;

    if-eqz p2, :cond_75

    invoke-virtual {p0, p1, p2}, Lo3/h;->T(Lo3/h$g;Lo3/g$d0;)V

    :cond_75
    return-void
.end method

.method public final V()V
    .registers 4

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, v0, Lo3/g$d0;->J:Lo3/g$n0;

    instance-of v2, v1, Lo3/g$e;

    if-eqz v2, :cond_f

    check-cast v1, Lo3/g$e;

    iget v1, v1, Lo3/g$e;->a:I

    goto :goto_17

    :cond_f
    instance-of v1, v1, Lo3/g$f;

    if-eqz v1, :cond_28

    iget-object v1, v0, Lo3/g$d0;->n:Lo3/g$e;

    iget v1, v1, Lo3/g$e;->a:I

    :goto_17
    iget-object v0, v0, Lo3/g$d0;->K:Ljava/lang/Float;

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v1, v0}, Lo3/h;->i(IF)I

    move-result v1

    :cond_23
    iget-object v0, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    :cond_28
    return-void
.end method

.method public final W()Z
    .registers 2

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->B:Ljava/lang/Boolean;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_d
    const/4 v0, 0x1

    return v0
.end method

.method public final b(Lo3/g$j0;Lo3/g$a;)Landroid/graphics/Path;
    .registers 8
    .annotation build Landroid/annotation/TargetApi;
        value = 0x13
    .end annotation

    iget-object p1, p1, Lo3/g$m0;->a:Lo3/g;

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->E:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lo3/g;->d(Ljava/lang/String;)Lo3/g$k0;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_21

    iget-object p1, p0, Lo3/h;->c:Lo3/h$g;

    iget-object p1, p1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object p1, p1, Lo3/g$d0;->E:Ljava/lang/String;

    new-array p2, v1, [Ljava/lang/Object;

    aput-object p1, p2, v0

    const-string p1, "ClipPath reference \'%s\' not found"

    invoke-static {p1, p2}, Lo3/h;->o(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p1, 0x0

    return-object p1

    :cond_21
    check-cast p1, Lo3/g$d;

    iget-object v2, p0, Lo3/h;->d:Ljava/util/Stack;

    iget-object v3, p0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {v2, v3}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lo3/h;->t(Lo3/g$k0;)Lo3/h$g;

    move-result-object v2

    iput-object v2, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v2, p1, Lo3/g$d;->o:Ljava/lang/Boolean;

    if-eqz v2, :cond_3a

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_3b

    :cond_3a
    const/4 v0, 0x1

    :cond_3b
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    if-nez v0, :cond_50

    iget v0, p2, Lo3/g$a;->a:F

    iget v3, p2, Lo3/g$a;->b:F

    invoke-virtual {v2, v0, v3}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    iget v0, p2, Lo3/g$a;->c:F

    iget p2, p2, Lo3/g$a;->d:F

    invoke-virtual {v2, v0, p2}, Landroid/graphics/Matrix;->preScale(FF)Z

    :cond_50
    iget-object p2, p1, Lo3/g$l;->n:Landroid/graphics/Matrix;

    if-eqz p2, :cond_57

    invoke-virtual {v2, p2}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    :cond_57
    new-instance p2, Landroid/graphics/Path;

    invoke-direct {p2}, Landroid/graphics/Path;-><init>()V

    iget-object v0, p1, Lo3/g$g0;->i:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_62
    :goto_62
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_81

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lo3/g$m0;

    instance-of v4, v3, Lo3/g$j0;

    if-nez v4, :cond_73

    goto :goto_62

    :cond_73
    check-cast v3, Lo3/g$j0;

    invoke-virtual {p0, v3, v1}, Lo3/h;->D(Lo3/g$j0;Z)Landroid/graphics/Path;

    move-result-object v3

    if-eqz v3, :cond_62

    sget-object v4, Landroid/graphics/Path$Op;->UNION:Landroid/graphics/Path$Op;

    invoke-virtual {p2, v3, v4}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    goto :goto_62

    :cond_81
    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->E:Ljava/lang/String;

    if-eqz v0, :cond_a0

    iget-object v0, p1, Lo3/g$j0;->h:Lo3/g$a;

    if-nez v0, :cond_93

    invoke-static {p2}, Lo3/h;->c(Landroid/graphics/Path;)Lo3/g$a;

    move-result-object v0

    iput-object v0, p1, Lo3/g$j0;->h:Lo3/g$a;

    :cond_93
    iget-object v0, p1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {p0, p1, v0}, Lo3/h;->b(Lo3/g$j0;Lo3/g$a;)Landroid/graphics/Path;

    move-result-object p1

    if-eqz p1, :cond_a0

    sget-object v0, Landroid/graphics/Path$Op;->INTERSECT:Landroid/graphics/Path$Op;

    invoke-virtual {p2, p1, v0}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    :cond_a0
    invoke-virtual {p2, v2}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    iget-object p1, p0, Lo3/h;->d:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lo3/h$g;

    iput-object p1, p0, Lo3/h;->c:Lo3/h$g;

    return-object p2
.end method

.method public final d(Lo3/g$x0;)F
    .registers 3

    new-instance v0, Lo3/h$j;

    invoke-direct {v0, p0}, Lo3/h$j;-><init>(Lo3/h;)V

    invoke-virtual {p0, p1, v0}, Lo3/h;->n(Lo3/g$x0;Lo3/h$i;)V

    iget p1, v0, Lo3/h$j;->a:F

    return p1
.end method

.method public final f(Lo3/g$j0;Lo3/g$a;)V
    .registers 4

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->E:Ljava/lang/String;

    if-nez v0, :cond_9

    goto :goto_14

    :cond_9
    invoke-virtual {p0, p1, p2}, Lo3/h;->b(Lo3/g$j0;Lo3/g$a;)Landroid/graphics/Path;

    move-result-object p1

    if-eqz p1, :cond_14

    iget-object p2, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    invoke-virtual {p2, p1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    :cond_14
    :goto_14
    return-void
.end method

.method public final g(Lo3/g$j0;)V
    .registers 5

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->b:Lo3/g$n0;

    instance-of v1, v0, Lo3/g$t;

    if-eqz v1, :cond_12

    iget-object v1, p1, Lo3/g$j0;->h:Lo3/g$a;

    check-cast v0, Lo3/g$t;

    const/4 v2, 0x1

    invoke-virtual {p0, v2, v1, v0}, Lo3/h;->j(ZLo3/g$a;Lo3/g$t;)V

    :cond_12
    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->e:Lo3/g$n0;

    instance-of v1, v0, Lo3/g$t;

    if-eqz v1, :cond_24

    iget-object p1, p1, Lo3/g$j0;->h:Lo3/g$a;

    check-cast v0, Lo3/g$t;

    const/4 v1, 0x0

    invoke-virtual {p0, v1, p1, v0}, Lo3/h;->j(ZLo3/g$a;Lo3/g$t;)V

    :cond_24
    return-void
.end method

.method public final j(ZLo3/g$a;Lo3/g$t;)V
    .registers 30

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    iget-object v4, v0, Lo3/h;->b:Lo3/g;

    iget-object v5, v3, Lo3/g$t;->a:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lo3/g;->d(Ljava/lang/String;)Lo3/g$k0;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez v4, :cond_3f

    if-eqz v1, :cond_19

    const-string v2, "Fill"

    goto :goto_1b

    :cond_19
    const-string v2, "Stroke"

    :goto_1b
    iget-object v4, v3, Lo3/g$t;->a:Ljava/lang/String;

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v2, v7, v6

    aput-object v4, v7, v5

    const-string v2, "%s reference \'%s\' not found"

    invoke-static {v2, v7}, Lo3/h;->o(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, v3, Lo3/g$t;->b:Lo3/g$n0;

    if-eqz v2, :cond_33

    iget-object v3, v0, Lo3/h;->c:Lo3/h$g;

    invoke-static {v3, v1, v2}, Lo3/h;->O(Lo3/h$g;ZLo3/g$n0;)V

    return-void

    :cond_33
    if-eqz v1, :cond_3a

    iget-object v1, v0, Lo3/h;->c:Lo3/h$g;

    iput-boolean v6, v1, Lo3/h$g;->b:Z

    return-void

    :cond_3a
    iget-object v1, v0, Lo3/h;->c:Lo3/h$g;

    iput-boolean v6, v1, Lo3/h$g;->c:Z

    return-void

    :cond_3f
    instance-of v3, v4, Lo3/g$l0;

    sget-object v9, Lo3/g$j;->b:Lo3/g$j;

    sget-object v10, Lo3/g$j;->a:Lo3/g$j;

    sget-object v11, Lo3/g$e;->b:Lo3/g$e;

    const/high16 v14, 0x3f800000    # 1.0f

    if-eqz v3, :cond_1cd

    check-cast v4, Lo3/g$l0;

    iget-object v3, v4, Lo3/g$i;->l:Ljava/lang/String;

    if-eqz v3, :cond_54

    invoke-static {v4, v3}, Lo3/h;->q(Lo3/g$i;Ljava/lang/String;)V

    :cond_54
    iget-object v3, v4, Lo3/g$i;->i:Ljava/lang/Boolean;

    if-eqz v3, :cond_60

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_60

    const/4 v3, 0x1

    goto :goto_61

    :cond_60
    const/4 v3, 0x0

    :goto_61
    iget-object v15, v0, Lo3/h;->c:Lo3/h$g;

    if-eqz v1, :cond_68

    iget-object v15, v15, Lo3/h$g;->d:Landroid/graphics/Paint;

    goto :goto_6a

    :cond_68
    iget-object v15, v15, Lo3/h$g;->e:Landroid/graphics/Paint;

    :goto_6a
    if-eqz v3, :cond_ac

    iget-object v14, v0, Lo3/h;->c:Lo3/h$g;

    const/high16 p3, 0x43800000    # 256.0f

    iget-object v7, v14, Lo3/h$g;->g:Lo3/g$a;

    if-eqz v7, :cond_75

    goto :goto_77

    :cond_75
    iget-object v7, v14, Lo3/h$g;->f:Lo3/g$a;

    :goto_77
    iget-object v14, v4, Lo3/g$l0;->m:Lo3/g$o;

    if-eqz v14, :cond_80

    invoke-virtual {v14, v0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v14

    goto :goto_81

    :cond_80
    const/4 v14, 0x0

    :goto_81
    iget-object v12, v4, Lo3/g$l0;->n:Lo3/g$o;

    if-eqz v12, :cond_8c

    invoke-virtual {v12, v0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v12

    :goto_89
    const/16 v17, 0x0

    goto :goto_8e

    :cond_8c
    const/4 v12, 0x0

    goto :goto_89

    :goto_8e
    iget-object v13, v4, Lo3/g$l0;->o:Lo3/g$o;

    if-eqz v13, :cond_97

    invoke-virtual {v13, v0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v7

    goto :goto_99

    :cond_97
    iget v7, v7, Lo3/g$a;->c:F

    :goto_99
    iget-object v13, v4, Lo3/g$l0;->p:Lo3/g$o;

    if-eqz v13, :cond_a2

    invoke-virtual {v13, v0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v13

    goto :goto_a3

    :cond_a2
    const/4 v13, 0x0

    :goto_a3
    move/from16 v21, v7

    move/from16 v22, v13

    move/from16 v19, v14

    :goto_a9
    move/from16 v20, v12

    goto :goto_e0

    :cond_ac
    const/high16 p3, 0x43800000    # 256.0f

    const/16 v17, 0x0

    iget-object v7, v4, Lo3/g$l0;->m:Lo3/g$o;

    if-eqz v7, :cond_b9

    invoke-virtual {v7, v0, v14}, Lo3/g$o;->b(Lo3/h;F)F

    move-result v7

    goto :goto_ba

    :cond_b9
    const/4 v7, 0x0

    :goto_ba
    iget-object v12, v4, Lo3/g$l0;->n:Lo3/g$o;

    if-eqz v12, :cond_c3

    invoke-virtual {v12, v0, v14}, Lo3/g$o;->b(Lo3/h;F)F

    move-result v12

    goto :goto_c4

    :cond_c3
    const/4 v12, 0x0

    :goto_c4
    iget-object v13, v4, Lo3/g$l0;->o:Lo3/g$o;

    if-eqz v13, :cond_cd

    invoke-virtual {v13, v0, v14}, Lo3/g$o;->b(Lo3/h;F)F

    move-result v13

    goto :goto_cf

    :cond_cd
    const/high16 v13, 0x3f800000    # 1.0f

    :goto_cf
    iget-object v8, v4, Lo3/g$l0;->p:Lo3/g$o;

    if-eqz v8, :cond_d8

    invoke-virtual {v8, v0, v14}, Lo3/g$o;->b(Lo3/h;F)F

    move-result v8

    goto :goto_d9

    :cond_d8
    const/4 v8, 0x0

    :goto_d9
    move/from16 v19, v7

    move/from16 v22, v8

    move/from16 v21, v13

    goto :goto_a9

    :goto_e0
    invoke-virtual {v0}, Lo3/h;->Q()V

    invoke-virtual {v0, v4}, Lo3/h;->t(Lo3/g$k0;)Lo3/h$g;

    move-result-object v7

    iput-object v7, v0, Lo3/h;->c:Lo3/h$g;

    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    if-nez v3, :cond_fe

    iget v3, v2, Lo3/g$a;->a:F

    iget v8, v2, Lo3/g$a;->b:F

    invoke-virtual {v7, v3, v8}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    iget v3, v2, Lo3/g$a;->c:F

    iget v2, v2, Lo3/g$a;->d:F

    invoke-virtual {v7, v3, v2}, Landroid/graphics/Matrix;->preScale(FF)Z

    :cond_fe
    iget-object v2, v4, Lo3/g$i;->j:Landroid/graphics/Matrix;

    if-eqz v2, :cond_105

    invoke-virtual {v7, v2}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    :cond_105
    iget-object v2, v4, Lo3/g$i;->h:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_11c

    invoke-virtual {v0}, Lo3/h;->P()V

    if-eqz v1, :cond_117

    iget-object v1, v0, Lo3/h;->c:Lo3/h$g;

    iput-boolean v6, v1, Lo3/h$g;->b:Z

    return-void

    :cond_117
    iget-object v1, v0, Lo3/h;->c:Lo3/h$g;

    iput-boolean v6, v1, Lo3/h$g;->c:Z

    return-void

    :cond_11c
    new-array v1, v2, [I

    new-array v3, v2, [F

    iget-object v8, v4, Lo3/g$i;->h:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/high16 v12, -0x40800000    # -1.0f

    const/4 v13, 0x0

    :goto_129
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_176

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lo3/g$m0;

    check-cast v14, Lo3/g$c0;

    iget-object v6, v14, Lo3/g$c0;->h:Ljava/lang/Float;

    if-eqz v6, :cond_140

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    goto :goto_141

    :cond_140
    const/4 v6, 0x0

    :goto_141
    if-eqz v13, :cond_14b

    cmpl-float v16, v6, v12

    if-ltz v16, :cond_148

    goto :goto_14b

    :cond_148
    aput v12, v3, v13

    goto :goto_14e

    :cond_14b
    :goto_14b
    aput v6, v3, v13

    move v12, v6

    :goto_14e
    invoke-virtual {v0}, Lo3/h;->Q()V

    iget-object v6, v0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {v0, v6, v14}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    iget-object v6, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v6, v6, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v14, v6, Lo3/g$d0;->C:Lo3/g$n0;

    check-cast v14, Lo3/g$e;

    if-nez v14, :cond_161

    move-object v14, v11

    :cond_161
    iget v14, v14, Lo3/g$e;->a:I

    iget-object v6, v6, Lo3/g$d0;->D:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    invoke-static {v14, v6}, Lo3/h;->i(IF)I

    move-result v6

    aput v6, v1, v13

    add-int/lit8 v13, v13, 0x1

    invoke-virtual {v0}, Lo3/h;->P()V

    const/4 v6, 0x0

    goto :goto_129

    :cond_176
    cmpl-float v6, v19, v21

    if-nez v6, :cond_17e

    cmpl-float v6, v20, v22

    if-eqz v6, :cond_180

    :cond_17e
    if-ne v2, v5, :cond_18a

    :cond_180
    invoke-virtual {v0}, Lo3/h;->P()V

    sub-int/2addr v2, v5

    aget v1, v1, v2

    invoke-virtual {v15, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void

    :cond_18a
    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    iget-object v4, v4, Lo3/g$i;->k:Lo3/g$j;

    if-eqz v4, :cond_194

    if-ne v4, v10, :cond_197

    sget-object v2, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    :cond_194
    :goto_194
    move-object/from16 v25, v2

    goto :goto_19c

    :cond_197
    if-ne v4, v9, :cond_194

    sget-object v2, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    goto :goto_194

    :goto_19c
    invoke-virtual {v0}, Lo3/h;->P()V

    new-instance v18, Landroid/graphics/LinearGradient;

    move-object/from16 v23, v1

    move-object/from16 v24, v3

    invoke-direct/range {v18 .. v25}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v1, v18

    invoke-virtual {v1, v7}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    invoke-virtual {v15, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v1, v1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, v1, Lo3/g$d0;->d:Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    mul-float v1, v1, p3

    float-to-int v1, v1

    if-gez v1, :cond_1c1

    const/4 v6, 0x0

    goto :goto_1c9

    :cond_1c1
    const/16 v2, 0xff

    if-le v1, v2, :cond_1c8

    const/16 v6, 0xff

    goto :goto_1c9

    :cond_1c8
    move v6, v1

    :goto_1c9
    invoke-virtual {v15, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void

    :cond_1cd
    const/high16 p3, 0x43800000    # 256.0f

    const/16 v17, 0x0

    instance-of v3, v4, Lo3/g$p0;

    if-eqz v3, :cond_33f

    check-cast v4, Lo3/g$p0;

    iget-object v3, v4, Lo3/g$i;->l:Ljava/lang/String;

    if-eqz v3, :cond_1de

    invoke-static {v4, v3}, Lo3/h;->q(Lo3/g$i;Ljava/lang/String;)V

    :cond_1de
    iget-object v3, v4, Lo3/g$i;->i:Ljava/lang/Boolean;

    if-eqz v3, :cond_1ea

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_1ea

    const/4 v3, 0x1

    goto :goto_1eb

    :cond_1ea
    const/4 v3, 0x0

    :goto_1eb
    iget-object v6, v0, Lo3/h;->c:Lo3/h$g;

    if-eqz v1, :cond_1f2

    iget-object v6, v6, Lo3/h$g;->d:Landroid/graphics/Paint;

    goto :goto_1f4

    :cond_1f2
    iget-object v6, v6, Lo3/h$g;->e:Landroid/graphics/Paint;

    :goto_1f4
    if-eqz v3, :cond_22d

    new-instance v7, Lo3/g$o;

    const/high16 v8, 0x42480000    # 50.0f

    sget-object v12, Lo3/g$c1;->e:Lo3/g$c1;

    invoke-direct {v7, v8, v12}, Lo3/g$o;-><init>(FLo3/g$c1;)V

    iget-object v8, v4, Lo3/g$p0;->m:Lo3/g$o;

    if-eqz v8, :cond_208

    invoke-virtual {v8, v0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v8

    goto :goto_20c

    :cond_208
    invoke-virtual {v7, v0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v8

    :goto_20c
    iget-object v12, v4, Lo3/g$p0;->n:Lo3/g$o;

    if-eqz v12, :cond_215

    invoke-virtual {v12, v0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v12

    goto :goto_219

    :cond_215
    invoke-virtual {v7, v0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v12

    :goto_219
    iget-object v13, v4, Lo3/g$p0;->o:Lo3/g$o;

    if-eqz v13, :cond_222

    invoke-virtual {v13, v0}, Lo3/g$o;->a(Lo3/h;)F

    move-result v7

    goto :goto_226

    :cond_222
    invoke-virtual {v7, v0}, Lo3/g$o;->a(Lo3/h;)F

    move-result v7

    :goto_226
    move/from16 v21, v7

    move/from16 v19, v8

    :goto_22a
    move/from16 v20, v12

    goto :goto_252

    :cond_22d
    iget-object v7, v4, Lo3/g$p0;->m:Lo3/g$o;

    const/high16 v8, 0x3f000000    # 0.5f

    if-eqz v7, :cond_238

    invoke-virtual {v7, v0, v14}, Lo3/g$o;->b(Lo3/h;F)F

    move-result v7

    goto :goto_23a

    :cond_238
    const/high16 v7, 0x3f000000    # 0.5f

    :goto_23a
    iget-object v12, v4, Lo3/g$p0;->n:Lo3/g$o;

    if-eqz v12, :cond_243

    invoke-virtual {v12, v0, v14}, Lo3/g$o;->b(Lo3/h;F)F

    move-result v12

    goto :goto_245

    :cond_243
    const/high16 v12, 0x3f000000    # 0.5f

    :goto_245
    iget-object v13, v4, Lo3/g$p0;->o:Lo3/g$o;

    if-eqz v13, :cond_24d

    invoke-virtual {v13, v0, v14}, Lo3/g$o;->b(Lo3/h;F)F

    move-result v8

    :cond_24d
    move/from16 v19, v7

    move/from16 v21, v8

    goto :goto_22a

    :goto_252
    invoke-virtual {v0}, Lo3/h;->Q()V

    invoke-virtual {v0, v4}, Lo3/h;->t(Lo3/g$k0;)Lo3/h$g;

    move-result-object v7

    iput-object v7, v0, Lo3/h;->c:Lo3/h$g;

    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    if-nez v3, :cond_270

    iget v3, v2, Lo3/g$a;->a:F

    iget v8, v2, Lo3/g$a;->b:F

    invoke-virtual {v7, v3, v8}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    iget v3, v2, Lo3/g$a;->c:F

    iget v2, v2, Lo3/g$a;->d:F

    invoke-virtual {v7, v3, v2}, Landroid/graphics/Matrix;->preScale(FF)Z

    :cond_270
    iget-object v2, v4, Lo3/g$i;->j:Landroid/graphics/Matrix;

    if-eqz v2, :cond_277

    invoke-virtual {v7, v2}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    :cond_277
    iget-object v2, v4, Lo3/g$i;->h:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_290

    invoke-virtual {v0}, Lo3/h;->P()V

    if-eqz v1, :cond_28a

    iget-object v1, v0, Lo3/h;->c:Lo3/h$g;

    const/4 v3, 0x0

    iput-boolean v3, v1, Lo3/h$g;->b:Z

    return-void

    :cond_28a
    const/4 v3, 0x0

    iget-object v1, v0, Lo3/h;->c:Lo3/h$g;

    iput-boolean v3, v1, Lo3/h$g;->c:Z

    return-void

    :cond_290
    const/4 v3, 0x0

    new-array v1, v2, [I

    new-array v8, v2, [F

    iget-object v12, v4, Lo3/g$i;->h:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    const/4 v13, 0x0

    const/high16 v16, -0x40800000    # -1.0f

    :goto_29e
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_2eb

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lo3/g$m0;

    check-cast v14, Lo3/g$c0;

    iget-object v15, v14, Lo3/g$c0;->h:Ljava/lang/Float;

    if-eqz v15, :cond_2b5

    invoke-virtual {v15}, Ljava/lang/Float;->floatValue()F

    move-result v15

    goto :goto_2b6

    :cond_2b5
    const/4 v15, 0x0

    :goto_2b6
    if-eqz v13, :cond_2c0

    cmpl-float v18, v15, v16

    if-ltz v18, :cond_2bd

    goto :goto_2c0

    :cond_2bd
    aput v16, v8, v13

    goto :goto_2c4

    :cond_2c0
    :goto_2c0
    aput v15, v8, v13

    move/from16 v16, v15

    :goto_2c4
    invoke-virtual {v0}, Lo3/h;->Q()V

    iget-object v15, v0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {v0, v15, v14}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    iget-object v14, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v14, v14, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v15, v14, Lo3/g$d0;->C:Lo3/g$n0;

    check-cast v15, Lo3/g$e;

    if-nez v15, :cond_2d7

    move-object v15, v11

    :cond_2d7
    iget v15, v15, Lo3/g$e;->a:I

    iget-object v14, v14, Lo3/g$d0;->D:Ljava/lang/Float;

    invoke-virtual {v14}, Ljava/lang/Float;->floatValue()F

    move-result v14

    invoke-static {v15, v14}, Lo3/h;->i(IF)I

    move-result v14

    aput v14, v1, v13

    add-int/lit8 v13, v13, 0x1

    invoke-virtual {v0}, Lo3/h;->P()V

    goto :goto_29e

    :cond_2eb
    cmpl-float v11, v21, v17

    if-eqz v11, :cond_2f1

    if-ne v2, v5, :cond_2f4

    :cond_2f1
    move-object/from16 v22, v1

    goto :goto_335

    :cond_2f4
    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    iget-object v4, v4, Lo3/g$i;->k:Lo3/g$j;

    if-eqz v4, :cond_2fe

    if-ne v4, v10, :cond_301

    sget-object v2, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    :cond_2fe
    :goto_2fe
    move-object/from16 v24, v2

    goto :goto_306

    :cond_301
    if-ne v4, v9, :cond_2fe

    sget-object v2, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    goto :goto_2fe

    :goto_306
    invoke-virtual {v0}, Lo3/h;->P()V

    new-instance v18, Landroid/graphics/RadialGradient;

    move-object/from16 v22, v1

    move-object/from16 v23, v8

    invoke-direct/range {v18 .. v24}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v1, v18

    invoke-virtual {v1, v7}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v1, v1, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, v1, Lo3/g$d0;->d:Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    mul-float v1, v1, p3

    float-to-int v1, v1

    if-gez v1, :cond_32b

    const/4 v1, 0x0

    goto :goto_331

    :cond_32b
    const/16 v2, 0xff

    if-le v1, v2, :cond_331

    const/16 v1, 0xff

    :cond_331
    :goto_331
    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void

    :goto_335
    invoke-virtual {v0}, Lo3/h;->P()V

    sub-int/2addr v2, v5

    aget v1, v22, v2

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void

    :cond_33f
    const/4 v3, 0x0

    instance-of v2, v4, Lo3/g$b0;

    if-eqz v2, :cond_3ce

    check-cast v4, Lo3/g$b0;

    const-wide v6, 0x180000000L

    const-wide v8, 0x100000000L

    const-wide v10, 0x80000000L

    if-eqz v1, :cond_393

    iget-object v2, v4, Lo3/g$k0;->e:Lo3/g$d0;

    invoke-static {v2, v10, v11}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v2

    if-eqz v2, :cond_36f

    iget-object v2, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v10, v2, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v11, v4, Lo3/g$k0;->e:Lo3/g$d0;

    iget-object v11, v11, Lo3/g$d0;->H:Lo3/g$n0;

    iput-object v11, v10, Lo3/g$d0;->b:Lo3/g$n0;

    if-eqz v11, :cond_36c

    goto :goto_36d

    :cond_36c
    const/4 v5, 0x0

    :goto_36d
    iput-boolean v5, v2, Lo3/h$g;->b:Z

    :cond_36f
    iget-object v2, v4, Lo3/g$k0;->e:Lo3/g$d0;

    invoke-static {v2, v8, v9}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v2

    if-eqz v2, :cond_381

    iget-object v2, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v2, v2, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v3, v4, Lo3/g$k0;->e:Lo3/g$d0;

    iget-object v3, v3, Lo3/g$d0;->I:Ljava/lang/Float;

    iput-object v3, v2, Lo3/g$d0;->d:Ljava/lang/Float;

    :cond_381
    iget-object v2, v4, Lo3/g$k0;->e:Lo3/g$d0;

    invoke-static {v2, v6, v7}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v2

    if-eqz v2, :cond_3ce

    iget-object v2, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v3, v2, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v3, v3, Lo3/g$d0;->b:Lo3/g$n0;

    invoke-static {v2, v1, v3}, Lo3/h;->O(Lo3/h$g;ZLo3/g$n0;)V

    return-void

    :cond_393
    iget-object v2, v4, Lo3/g$k0;->e:Lo3/g$d0;

    invoke-static {v2, v10, v11}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v2

    if-eqz v2, :cond_3ab

    iget-object v2, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v10, v2, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v11, v4, Lo3/g$k0;->e:Lo3/g$d0;

    iget-object v11, v11, Lo3/g$d0;->H:Lo3/g$n0;

    iput-object v11, v10, Lo3/g$d0;->e:Lo3/g$n0;

    if-eqz v11, :cond_3a8

    goto :goto_3a9

    :cond_3a8
    const/4 v5, 0x0

    :goto_3a9
    iput-boolean v5, v2, Lo3/h$g;->c:Z

    :cond_3ab
    iget-object v2, v4, Lo3/g$k0;->e:Lo3/g$d0;

    invoke-static {v2, v8, v9}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v2

    if-eqz v2, :cond_3bd

    iget-object v2, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v2, v2, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v3, v4, Lo3/g$k0;->e:Lo3/g$d0;

    iget-object v3, v3, Lo3/g$d0;->I:Ljava/lang/Float;

    iput-object v3, v2, Lo3/g$d0;->f:Ljava/lang/Float;

    :cond_3bd
    iget-object v2, v4, Lo3/g$k0;->e:Lo3/g$d0;

    invoke-static {v2, v6, v7}, Lo3/h;->x(Lo3/g$d0;J)Z

    move-result v2

    if-eqz v2, :cond_3ce

    iget-object v2, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v3, v2, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v3, v3, Lo3/g$d0;->e:Lo3/g$n0;

    invoke-static {v2, v1, v3}, Lo3/h;->O(Lo3/h$g;ZLo3/g$n0;)V

    :cond_3ce
    return-void
.end method

.method public final k()Z
    .registers 2

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->A:Ljava/lang/Boolean;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_d
    const/4 v0, 0x1

    return v0
.end method

.method public final l(Lo3/g$j0;Landroid/graphics/Path;)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v3, v3, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v3, v3, Lo3/g$d0;->b:Lo3/g$n0;

    instance-of v4, v3, Lo3/g$t;

    iget-object v5, v0, Lo3/h;->a:Landroid/graphics/Canvas;

    if-eqz v4, :cond_231

    iget-object v4, v0, Lo3/h;->b:Lo3/g;

    check-cast v3, Lo3/g$t;

    iget-object v3, v3, Lo3/g$t;->a:Ljava/lang/String;

    invoke-virtual {v4, v3}, Lo3/g;->d(Ljava/lang/String;)Lo3/g$k0;

    move-result-object v3

    instance-of v4, v3, Lo3/g$x;

    if-eqz v4, :cond_231

    check-cast v3, Lo3/g$x;

    iget-object v4, v3, Lo3/g$x;->p:Ljava/lang/Boolean;

    if-eqz v4, :cond_2e

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_2e

    const/4 v4, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v4, 0x0

    :goto_2f
    iget-object v8, v3, Lo3/g$x;->w:Ljava/lang/String;

    if-eqz v8, :cond_36

    invoke-static {v3, v8}, Lo3/h;->s(Lo3/g$x;Ljava/lang/String;)V

    :cond_36
    const/4 v8, 0x0

    if-eqz v4, :cond_62

    iget-object v4, v3, Lo3/g$x;->s:Lo3/g$o;

    if-eqz v4, :cond_42

    invoke-virtual {v4, v0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v4

    goto :goto_43

    :cond_42
    const/4 v4, 0x0

    :goto_43
    iget-object v9, v3, Lo3/g$x;->t:Lo3/g$o;

    if-eqz v9, :cond_4c

    invoke-virtual {v9, v0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v9

    goto :goto_4d

    :cond_4c
    const/4 v9, 0x0

    :goto_4d
    iget-object v10, v3, Lo3/g$x;->u:Lo3/g$o;

    if-eqz v10, :cond_56

    invoke-virtual {v10, v0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v10

    goto :goto_57

    :cond_56
    const/4 v10, 0x0

    :goto_57
    iget-object v11, v3, Lo3/g$x;->v:Lo3/g$o;

    if-eqz v11, :cond_60

    invoke-virtual {v11, v0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v11

    goto :goto_a6

    :cond_60
    const/4 v11, 0x0

    goto :goto_a6

    :cond_62
    iget-object v4, v3, Lo3/g$x;->s:Lo3/g$o;

    const/high16 v9, 0x3f800000    # 1.0f

    if-eqz v4, :cond_6d

    invoke-virtual {v4, v0, v9}, Lo3/g$o;->b(Lo3/h;F)F

    move-result v4

    goto :goto_6e

    :cond_6d
    const/4 v4, 0x0

    :goto_6e
    iget-object v10, v3, Lo3/g$x;->t:Lo3/g$o;

    if-eqz v10, :cond_77

    invoke-virtual {v10, v0, v9}, Lo3/g$o;->b(Lo3/h;F)F

    move-result v10

    goto :goto_78

    :cond_77
    const/4 v10, 0x0

    :goto_78
    iget-object v11, v3, Lo3/g$x;->u:Lo3/g$o;

    if-eqz v11, :cond_81

    invoke-virtual {v11, v0, v9}, Lo3/g$o;->b(Lo3/h;F)F

    move-result v11

    goto :goto_82

    :cond_81
    const/4 v11, 0x0

    :goto_82
    iget-object v12, v3, Lo3/g$x;->v:Lo3/g$o;

    if-eqz v12, :cond_8b

    invoke-virtual {v12, v0, v9}, Lo3/g$o;->b(Lo3/h;F)F

    move-result v9

    goto :goto_8c

    :cond_8b
    const/4 v9, 0x0

    :goto_8c
    iget-object v12, v1, Lo3/g$j0;->h:Lo3/g$a;

    iget v13, v12, Lo3/g$a;->a:F

    iget v14, v12, Lo3/g$a;->c:F

    mul-float v4, v4, v14

    add-float/2addr v4, v13

    iget v13, v12, Lo3/g$a;->b:F

    iget v12, v12, Lo3/g$a;->d:F

    mul-float v10, v10, v12

    add-float/2addr v10, v13

    mul-float v11, v11, v14

    mul-float v9, v9, v12

    move/from16 v21, v11

    move v11, v9

    move v9, v10

    move/from16 v10, v21

    :goto_a6
    cmpl-float v12, v10, v8

    if-eqz v12, :cond_230

    cmpl-float v12, v11, v8

    if-nez v12, :cond_b0

    goto/16 :goto_230

    :cond_b0
    iget-object v12, v3, Lo3/g$o0;->n:Lo3/e;

    if-eqz v12, :cond_b5

    goto :goto_b7

    :cond_b5
    sget-object v12, Lo3/e;->d:Lo3/e;

    :goto_b7
    invoke-virtual {v0}, Lo3/h;->Q()V

    invoke-virtual {v5, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    new-instance v2, Lo3/h$g;

    invoke-direct {v2}, Lo3/h$g;-><init>()V

    invoke-static {}, Lo3/g$d0;->a()Lo3/g$d0;

    move-result-object v13

    invoke-virtual {v0, v2, v13}, Lo3/h;->T(Lo3/h$g;Lo3/g$d0;)V

    iget-object v13, v2, Lo3/h$g;->a:Lo3/g$d0;

    sget-object v14, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v14, v13, Lo3/g$d0;->v:Ljava/lang/Boolean;

    invoke-virtual {v0, v3, v2}, Lo3/h;->u(Lo3/g$m0;Lo3/h$g;)V

    iput-object v2, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v2, v1, Lo3/g$j0;->h:Lo3/g$a;

    iget-object v13, v3, Lo3/g$x;->r:Landroid/graphics/Matrix;

    if-eqz v13, :cond_175

    invoke-virtual {v5, v13}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    new-instance v13, Landroid/graphics/Matrix;

    invoke-direct {v13}, Landroid/graphics/Matrix;-><init>()V

    iget-object v14, v3, Lo3/g$x;->r:Landroid/graphics/Matrix;

    invoke-virtual {v14, v13}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    move-result v14

    if-eqz v14, :cond_175

    iget-object v2, v1, Lo3/g$j0;->h:Lo3/g$a;

    iget v14, v2, Lo3/g$a;->a:F

    iget v15, v2, Lo3/g$a;->b:F

    invoke-virtual {v2}, Lo3/g$a;->a()F

    move-result v2

    const/16 v16, 0x1

    iget-object v6, v1, Lo3/g$j0;->h:Lo3/g$a;

    const/16 v17, 0x0

    iget v7, v6, Lo3/g$a;->b:F

    invoke-virtual {v6}, Lo3/g$a;->a()F

    move-result v6

    iget-object v8, v1, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {v8}, Lo3/g$a;->b()F

    move-result v8

    move/from16 p2, v2

    iget-object v2, v1, Lo3/g$j0;->h:Lo3/g$a;

    move/from16 v19, v4

    iget v4, v2, Lo3/g$a;->a:F

    invoke-virtual {v2}, Lo3/g$a;->b()F

    move-result v2

    move/from16 v20, v2

    const/16 v2, 0x8

    new-array v2, v2, [F

    aput v14, v2, v17

    aput v15, v2, v16

    const/4 v14, 0x2

    aput p2, v2, v14

    const/4 v15, 0x3

    aput v7, v2, v15

    const/4 v7, 0x4

    aput v6, v2, v7

    const/4 v6, 0x5

    aput v8, v2, v6

    const/4 v6, 0x6

    aput v4, v2, v6

    const/4 v4, 0x7

    aput v20, v2, v4

    invoke-virtual {v13, v2}, Landroid/graphics/Matrix;->mapPoints([F)V

    new-instance v4, Landroid/graphics/RectF;

    aget v7, v2, v17

    aget v8, v2, v16

    invoke-direct {v4, v7, v8, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    :goto_13a
    if-gt v14, v6, :cond_165

    aget v7, v2, v14

    iget v8, v4, Landroid/graphics/RectF;->left:F

    cmpg-float v8, v7, v8

    if-gez v8, :cond_146

    iput v7, v4, Landroid/graphics/RectF;->left:F

    :cond_146
    iget v8, v4, Landroid/graphics/RectF;->right:F

    cmpl-float v8, v7, v8

    if-lez v8, :cond_14e

    iput v7, v4, Landroid/graphics/RectF;->right:F

    :cond_14e
    add-int/lit8 v7, v14, 0x1

    aget v7, v2, v7

    iget v8, v4, Landroid/graphics/RectF;->top:F

    cmpg-float v8, v7, v8

    if-gez v8, :cond_15a

    iput v7, v4, Landroid/graphics/RectF;->top:F

    :cond_15a
    iget v8, v4, Landroid/graphics/RectF;->bottom:F

    cmpl-float v8, v7, v8

    if-lez v8, :cond_162

    iput v7, v4, Landroid/graphics/RectF;->bottom:F

    :cond_162
    add-int/lit8 v14, v14, 0x2

    goto :goto_13a

    :cond_165
    new-instance v2, Lo3/g$a;

    iget v6, v4, Landroid/graphics/RectF;->left:F

    iget v7, v4, Landroid/graphics/RectF;->top:F

    iget v8, v4, Landroid/graphics/RectF;->right:F

    sub-float/2addr v8, v6

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v4, v7

    invoke-direct {v2, v6, v7, v8, v4}, Lo3/g$a;-><init>(FFFF)V

    goto :goto_17b

    :cond_175
    move/from16 v19, v4

    const/16 v16, 0x1

    const/16 v17, 0x0

    :goto_17b
    iget v4, v2, Lo3/g$a;->a:F

    sub-float v4, v4, v19

    div-float/2addr v4, v10

    float-to-double v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-float v4, v6

    mul-float v4, v4, v10

    add-float v4, v4, v19

    iget v6, v2, Lo3/g$a;->b:F

    sub-float/2addr v6, v9

    div-float/2addr v6, v11

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float v6, v6, v11

    add-float/2addr v6, v9

    invoke-virtual {v2}, Lo3/g$a;->a()F

    move-result v7

    invoke-virtual {v2}, Lo3/g$a;->b()F

    move-result v2

    new-instance v8, Lo3/g$a;

    const/4 v9, 0x0

    invoke-direct {v8, v9, v9, v10, v11}, Lo3/g$a;-><init>(FFFF)V

    invoke-virtual {v0}, Lo3/h;->F()Z

    move-result v9

    :goto_1a9
    cmpg-float v13, v6, v2

    if-gez v13, :cond_226

    move v13, v4

    :goto_1ae
    cmpg-float v14, v13, v7

    if-gez v14, :cond_220

    iput v13, v8, Lo3/g$a;->a:F

    iput v6, v8, Lo3/g$a;->b:F

    invoke-virtual {v0}, Lo3/h;->Q()V

    iget-object v14, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v14, v14, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v14, v14, Lo3/g$d0;->v:Ljava/lang/Boolean;

    invoke-virtual {v14}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v14

    if-nez v14, :cond_1d5

    iget v14, v8, Lo3/g$a;->a:F

    iget v15, v8, Lo3/g$a;->b:F

    move/from16 p2, v2

    iget v2, v8, Lo3/g$a;->c:F

    move/from16 v18, v4

    iget v4, v8, Lo3/g$a;->d:F

    invoke-virtual {v0, v14, v15, v2, v4}, Lo3/h;->N(FFFF)V

    goto :goto_1d9

    :cond_1d5
    move/from16 p2, v2

    move/from16 v18, v4

    :goto_1d9
    iget-object v2, v3, Lo3/g$q0;->o:Lo3/g$a;

    if-eqz v2, :cond_1e5

    invoke-static {v8, v2, v12}, Lo3/h;->e(Lo3/g$a;Lo3/g$a;Lo3/e;)Landroid/graphics/Matrix;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    goto :goto_201

    :cond_1e5
    iget-object v2, v3, Lo3/g$x;->q:Ljava/lang/Boolean;

    if-eqz v2, :cond_1f2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1f0

    goto :goto_1f2

    :cond_1f0
    const/4 v2, 0x0

    goto :goto_1f3

    :cond_1f2
    :goto_1f2
    const/4 v2, 0x1

    :goto_1f3
    invoke-virtual {v5, v13, v6}, Landroid/graphics/Canvas;->translate(FF)V

    if-nez v2, :cond_201

    iget-object v2, v1, Lo3/g$j0;->h:Lo3/g$a;

    iget v4, v2, Lo3/g$a;->c:F

    iget v2, v2, Lo3/g$a;->d:F

    invoke-virtual {v5, v4, v2}, Landroid/graphics/Canvas;->scale(FF)V

    :cond_201
    :goto_201
    iget-object v2, v3, Lo3/g$g0;->i:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_207
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_217

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lo3/g$m0;

    invoke-virtual {v0, v4}, Lo3/h;->H(Lo3/g$m0;)V

    goto :goto_207

    :cond_217
    invoke-virtual {v0}, Lo3/h;->P()V

    add-float/2addr v13, v10

    move/from16 v2, p2

    move/from16 v4, v18

    goto :goto_1ae

    :cond_220
    move/from16 p2, v2

    move/from16 v18, v4

    add-float/2addr v6, v11

    goto :goto_1a9

    :cond_226
    if-eqz v9, :cond_22d

    iget-object v1, v3, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {v0, v1}, Lo3/h;->E(Lo3/g$a;)V

    :cond_22d
    invoke-virtual {v0}, Lo3/h;->P()V

    :cond_230
    :goto_230
    return-void

    :cond_231
    iget-object v1, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v1, v1, Lo3/h$g;->d:Landroid/graphics/Paint;

    invoke-virtual {v5, v2, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method public final m(Landroid/graphics/Path;)V
    .registers 7

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v1, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, v1, Lo3/g$d0;->L:Lo3/g$d0$i;

    sget-object v2, Lo3/g$d0$i;->b:Lo3/g$d0$i;

    iget-object v3, p0, Lo3/h;->a:Landroid/graphics/Canvas;

    if-ne v1, v2, :cond_4d

    invoke-virtual {v3}, Landroid/graphics/Canvas;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v3, p1}, Landroid/graphics/Canvas;->setMatrix(Landroid/graphics/Matrix;)V

    iget-object p1, p0, Lo3/h;->c:Lo3/h$g;

    iget-object p1, p1, Lo3/h$g;->e:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->getShader()Landroid/graphics/Shader;

    move-result-object p1

    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    if-eqz p1, :cond_3d

    invoke-virtual {p1, v2}, Landroid/graphics/Shader;->getLocalMatrix(Landroid/graphics/Matrix;)Z

    new-instance v4, Landroid/graphics/Matrix;

    invoke-direct {v4, v2}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    invoke-virtual {v4, v0}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    invoke-virtual {p1, v4}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    :cond_3d
    iget-object v4, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v4, v4, Lo3/h$g;->e:Landroid/graphics/Paint;

    invoke-virtual {v3, v1, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {v3, v0}, Landroid/graphics/Canvas;->setMatrix(Landroid/graphics/Matrix;)V

    if-eqz p1, :cond_4c

    invoke-virtual {p1, v2}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    :cond_4c
    return-void

    :cond_4d
    iget-object v0, v0, Lo3/h$g;->e:Landroid/graphics/Paint;

    invoke-virtual {v3, p1, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method public final n(Lo3/g$x0;Lo3/h$i;)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual {v0}, Lo3/h;->k()Z

    move-result v2

    if-nez v2, :cond_c

    goto/16 :goto_1e3

    :cond_c
    move-object/from16 v2, p1

    iget-object v2, v2, Lo3/g$g0;->i:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x1

    :goto_16
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1e3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lo3/g$m0;

    instance-of v6, v5, Lo3/g$b1;

    const/4 v7, 0x0

    if-eqz v6, :cond_39

    check-cast v5, Lo3/g$b1;

    iget-object v5, v5, Lo3/g$b1;->c:Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    xor-int/2addr v6, v3

    invoke-virtual {v0, v5, v4, v6}, Lo3/h;->R(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lo3/h$i;->b(Ljava/lang/String;)V

    goto/16 :goto_1e0

    :cond_39
    move-object v4, v5

    check-cast v4, Lo3/g$x0;

    invoke-virtual {v1, v4}, Lo3/h$i;->a(Lo3/g$x0;)Z

    move-result v4

    if-nez v4, :cond_44

    goto/16 :goto_1e0

    :cond_44
    instance-of v4, v5, Lo3/g$y0;

    const/high16 v6, 0x40000000    # 2.0f

    sget-object v8, Lo3/g$d0$f;->b:Lo3/g$d0$f;

    sget-object v9, Lo3/g$d0$f;->a:Lo3/g$d0$f;

    const/4 v10, 0x0

    if-eqz v4, :cond_cd

    invoke-virtual {v0}, Lo3/h;->Q()V

    check-cast v5, Lo3/g$y0;

    iget-object v4, v0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {v0, v4, v5}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    invoke-virtual {v0}, Lo3/h;->k()Z

    move-result v4

    if-nez v4, :cond_60

    goto :goto_c8

    :cond_60
    invoke-virtual {v0}, Lo3/h;->W()Z

    move-result v4

    if-nez v4, :cond_67

    goto :goto_c8

    :cond_67
    iget-object v4, v5, Lo3/g$m0;->a:Lo3/g;

    iget-object v11, v5, Lo3/g$y0;->n:Ljava/lang/String;

    invoke-virtual {v4, v11}, Lo3/g;->d(Ljava/lang/String;)Lo3/g$k0;

    move-result-object v4

    if-nez v4, :cond_7d

    iget-object v4, v5, Lo3/g$y0;->n:Ljava/lang/String;

    new-array v5, v3, [Ljava/lang/Object;

    aput-object v4, v5, v7

    const-string v4, "TextPath reference \'%s\' not found"

    invoke-static {v4, v5}, Lo3/h;->o(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_c8

    :cond_7d
    check-cast v4, Lo3/g$u;

    new-instance v11, Lo3/h$c;

    iget-object v12, v4, Lo3/g$u;->o:Lo3/g$v;

    invoke-direct {v11, v12}, Lo3/h$c;-><init>(Lo3/g$v;)V

    iget-object v4, v4, Lo3/g$k;->n:Landroid/graphics/Matrix;

    iget-object v11, v11, Lo3/h$c;->a:Landroid/graphics/Path;

    if-eqz v4, :cond_8f

    invoke-virtual {v11, v4}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    :cond_8f
    new-instance v4, Landroid/graphics/PathMeasure;

    invoke-direct {v4, v11, v7}, Landroid/graphics/PathMeasure;-><init>(Landroid/graphics/Path;Z)V

    iget-object v12, v5, Lo3/g$y0;->o:Lo3/g$o;

    if-eqz v12, :cond_a0

    invoke-virtual {v4}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v4

    invoke-virtual {v12, v0, v4}, Lo3/g$o;->b(Lo3/h;F)F

    move-result v10

    :cond_a0
    invoke-virtual {v0}, Lo3/h;->v()Lo3/g$d0$f;

    move-result-object v4

    if-eq v4, v9, :cond_ae

    invoke-virtual {v0, v5}, Lo3/h;->d(Lo3/g$x0;)F

    move-result v9

    if-ne v4, v8, :cond_ad

    div-float/2addr v9, v6

    :cond_ad
    sub-float/2addr v10, v9

    :cond_ae
    iget-object v4, v5, Lo3/g$y0;->p:Lo3/g$a1;

    check-cast v4, Lo3/g$j0;

    invoke-virtual {v0, v4}, Lo3/h;->g(Lo3/g$j0;)V

    invoke-virtual {v0}, Lo3/h;->F()Z

    move-result v4

    new-instance v6, Lo3/h$d;

    invoke-direct {v6, v0, v11, v10}, Lo3/h$d;-><init>(Lo3/h;Landroid/graphics/Path;F)V

    invoke-virtual {v0, v5, v6}, Lo3/h;->n(Lo3/g$x0;Lo3/h$i;)V

    if-eqz v4, :cond_c8

    iget-object v4, v5, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {v0, v4}, Lo3/h;->E(Lo3/g$a;)V

    :cond_c8
    :goto_c8
    invoke-virtual {v0}, Lo3/h;->P()V

    goto/16 :goto_1e0

    :cond_cd
    instance-of v4, v5, Lo3/g$u0;

    if-eqz v4, :cond_190

    invoke-virtual {v0}, Lo3/h;->Q()V

    check-cast v5, Lo3/g$u0;

    iget-object v4, v0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {v0, v4, v5}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    invoke-virtual {v0}, Lo3/h;->k()Z

    move-result v4

    if-eqz v4, :cond_18c

    iget-object v4, v5, Lo3/g$z0;->n:Ljava/util/ArrayList;

    if-eqz v4, :cond_ed

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lez v4, :cond_ed

    const/4 v4, 0x1

    goto :goto_ee

    :cond_ed
    const/4 v4, 0x0

    :goto_ee
    instance-of v11, v1, Lo3/h$e;

    if-eqz v11, :cond_159

    if-nez v4, :cond_fa

    move-object v12, v1

    check-cast v12, Lo3/h$e;

    iget v12, v12, Lo3/h$e;->a:F

    goto :goto_106

    :cond_fa
    iget-object v12, v5, Lo3/g$z0;->n:Ljava/util/ArrayList;

    invoke-virtual {v12, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lo3/g$o;

    invoke-virtual {v12, v0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v12

    :goto_106
    iget-object v13, v5, Lo3/g$z0;->o:Ljava/util/ArrayList;

    if-eqz v13, :cond_11e

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-nez v13, :cond_111

    goto :goto_11e

    :cond_111
    iget-object v13, v5, Lo3/g$z0;->o:Ljava/util/ArrayList;

    invoke-virtual {v13, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lo3/g$o;

    invoke-virtual {v13, v0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v13

    goto :goto_123

    :cond_11e
    :goto_11e
    move-object v13, v1

    check-cast v13, Lo3/h$e;

    iget v13, v13, Lo3/h$e;->b:F

    :goto_123
    iget-object v14, v5, Lo3/g$z0;->p:Ljava/util/ArrayList;

    if-eqz v14, :cond_13b

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v14

    if-nez v14, :cond_12e

    goto :goto_13b

    :cond_12e
    iget-object v14, v5, Lo3/g$z0;->p:Ljava/util/ArrayList;

    invoke-virtual {v14, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lo3/g$o;

    invoke-virtual {v14, v0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v14

    goto :goto_13c

    :cond_13b
    :goto_13b
    const/4 v14, 0x0

    :goto_13c
    iget-object v15, v5, Lo3/g$z0;->q:Ljava/util/ArrayList;

    if-eqz v15, :cond_153

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v15

    if-nez v15, :cond_147

    goto :goto_153

    :cond_147
    iget-object v10, v5, Lo3/g$z0;->q:Ljava/util/ArrayList;

    invoke-virtual {v10, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lo3/g$o;

    invoke-virtual {v10, v0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v10

    :cond_153
    :goto_153
    move/from16 v16, v12

    move v12, v10

    move/from16 v10, v16

    goto :goto_15c

    :cond_159
    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_15c
    if-eqz v4, :cond_16c

    invoke-virtual {v0}, Lo3/h;->v()Lo3/g$d0$f;

    move-result-object v4

    if-eq v4, v9, :cond_16c

    invoke-virtual {v0, v5}, Lo3/h;->d(Lo3/g$x0;)F

    move-result v9

    if-ne v4, v8, :cond_16b

    div-float/2addr v9, v6

    :cond_16b
    sub-float/2addr v10, v9

    :cond_16c
    iget-object v4, v5, Lo3/g$u0;->r:Lo3/g$a1;

    check-cast v4, Lo3/g$j0;

    invoke-virtual {v0, v4}, Lo3/h;->g(Lo3/g$j0;)V

    if-eqz v11, :cond_17e

    move-object v4, v1

    check-cast v4, Lo3/h$e;

    add-float/2addr v10, v14

    iput v10, v4, Lo3/h$e;->a:F

    add-float/2addr v13, v12

    iput v13, v4, Lo3/h$e;->b:F

    :cond_17e
    invoke-virtual {v0}, Lo3/h;->F()Z

    move-result v4

    invoke-virtual {v0, v5, v1}, Lo3/h;->n(Lo3/g$x0;Lo3/h$i;)V

    if-eqz v4, :cond_18c

    iget-object v4, v5, Lo3/g$j0;->h:Lo3/g$a;

    invoke-virtual {v0, v4}, Lo3/h;->E(Lo3/g$a;)V

    :cond_18c
    invoke-virtual {v0}, Lo3/h;->P()V

    goto :goto_1e0

    :cond_190
    instance-of v4, v5, Lo3/g$t0;

    if-eqz v4, :cond_1e0

    invoke-virtual {v0}, Lo3/h;->Q()V

    move-object v4, v5

    check-cast v4, Lo3/g$t0;

    iget-object v6, v0, Lo3/h;->c:Lo3/h$g;

    invoke-virtual {v0, v6, v4}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    invoke-virtual {v0}, Lo3/h;->k()Z

    move-result v6

    if-eqz v6, :cond_1dd

    iget-object v6, v4, Lo3/g$t0;->o:Lo3/g$a1;

    check-cast v6, Lo3/g$j0;

    invoke-virtual {v0, v6}, Lo3/h;->g(Lo3/g$j0;)V

    iget-object v5, v5, Lo3/g$m0;->a:Lo3/g;

    iget-object v6, v4, Lo3/g$t0;->n:Ljava/lang/String;

    invoke-virtual {v5, v6}, Lo3/g;->d(Ljava/lang/String;)Lo3/g$k0;

    move-result-object v5

    if-eqz v5, :cond_1d2

    instance-of v6, v5, Lo3/g$x0;

    if-eqz v6, :cond_1d2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    check-cast v5, Lo3/g$x0;

    invoke-virtual {v0, v5, v4}, Lo3/h;->p(Lo3/g$x0;Ljava/lang/StringBuilder;)V

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_1dd

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lo3/h$i;->b(Ljava/lang/String;)V

    goto :goto_1dd

    :cond_1d2
    iget-object v4, v4, Lo3/g$t0;->n:Ljava/lang/String;

    new-array v5, v3, [Ljava/lang/Object;

    aput-object v4, v5, v7

    const-string v4, "Tref reference \'%s\' not found"

    invoke-static {v4, v5}, Lo3/h;->o(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1dd
    :goto_1dd
    invoke-virtual {v0}, Lo3/h;->P()V

    :cond_1e0
    :goto_1e0
    const/4 v4, 0x0

    goto/16 :goto_16

    :cond_1e3
    :goto_1e3
    return-void
.end method

.method public final p(Lo3/g$x0;Ljava/lang/StringBuilder;)V
    .registers 7

    iget-object p1, p1, Lo3/g$g0;->i:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x1

    const/4 v1, 0x1

    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lo3/g$m0;

    instance-of v3, v2, Lo3/g$x0;

    if-eqz v3, :cond_1e

    check-cast v2, Lo3/g$x0;

    invoke-virtual {p0, v2, p2}, Lo3/h;->p(Lo3/g$x0;Ljava/lang/StringBuilder;)V

    goto :goto_32

    :cond_1e
    instance-of v3, v2, Lo3/g$b1;

    if-eqz v3, :cond_32

    check-cast v2, Lo3/g$b1;

    iget-object v2, v2, Lo3/g$b1;->c:Ljava/lang/String;

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    xor-int/2addr v3, v0

    invoke-virtual {p0, v2, v1, v3}, Lo3/h;->R(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_32
    :goto_32
    const/4 v1, 0x0

    goto :goto_8

    :cond_34
    return-void
.end method

.method public final t(Lo3/g$k0;)Lo3/h$g;
    .registers 4

    new-instance v0, Lo3/h$g;

    invoke-direct {v0}, Lo3/h$g;-><init>()V

    invoke-static {}, Lo3/g$d0;->a()Lo3/g$d0;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lo3/h;->T(Lo3/h$g;Lo3/g$d0;)V

    invoke-virtual {p0, p1, v0}, Lo3/h;->u(Lo3/g$m0;Lo3/h$g;)V

    return-object v0
.end method

.method public final u(Lo3/g$m0;Lo3/h$g;)V
    .registers 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_5
    instance-of v1, p1, Lo3/g$k0;

    const/4 v2, 0x0

    if-eqz v1, :cond_10

    move-object v1, p1

    check-cast v1, Lo3/g$k0;

    invoke-virtual {v0, v2, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_10
    iget-object p1, p1, Lo3/g$m0;->b:Lo3/g$i0;

    if-nez p1, :cond_31

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_18
    if-ge v2, p1, :cond_26

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, v2, 0x1

    check-cast v1, Lo3/g$k0;

    invoke-virtual {p0, p2, v1}, Lo3/h;->U(Lo3/h$g;Lo3/g$k0;)V

    goto :goto_18

    :cond_26
    iget-object p1, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, p1, Lo3/h$g;->g:Lo3/g$a;

    iput-object v0, p2, Lo3/h$g;->g:Lo3/g$a;

    iget-object p1, p1, Lo3/h$g;->f:Lo3/g$a;

    iput-object p1, p2, Lo3/h$g;->f:Lo3/g$a;

    return-void

    :cond_31
    check-cast p1, Lo3/g$m0;

    goto :goto_5
.end method

.method public final v()Lo3/g$d0$f;
    .registers 4

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v1, v0, Lo3/g$d0;->t:Lo3/g$d0$h;

    sget-object v2, Lo3/g$d0$h;->a:Lo3/g$d0$h;

    if-eq v1, v2, :cond_18

    iget-object v1, v0, Lo3/g$d0;->u:Lo3/g$d0$f;

    sget-object v2, Lo3/g$d0$f;->b:Lo3/g$d0$f;

    if-ne v1, v2, :cond_11

    goto :goto_18

    :cond_11
    sget-object v0, Lo3/g$d0$f;->a:Lo3/g$d0$f;

    if-ne v1, v0, :cond_17

    sget-object v0, Lo3/g$d0$f;->c:Lo3/g$d0$f;

    :cond_17
    return-object v0

    :cond_18
    :goto_18
    iget-object v0, v0, Lo3/g$d0;->u:Lo3/g$d0$f;

    return-object v0
.end method

.method public final w()Landroid/graphics/Path$FillType;
    .registers 3

    iget-object v0, p0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->a:Lo3/g$d0;

    iget-object v0, v0, Lo3/g$d0;->F:Lo3/g$d0$a;

    if-eqz v0, :cond_f

    sget-object v1, Lo3/g$d0$a;->b:Lo3/g$d0$a;

    if-ne v0, v1, :cond_f

    sget-object v0, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    return-object v0

    :cond_f
    sget-object v0, Landroid/graphics/Path$FillType;->WINDING:Landroid/graphics/Path$FillType;

    return-object v0
.end method

.method public final y(Lo3/g$c;)Landroid/graphics/Path;
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lo3/g$c;->o:Lo3/g$o;

    const/4 v3, 0x0

    if-eqz v2, :cond_f

    invoke-virtual {v2, v0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v2

    move v9, v2

    goto :goto_10

    :cond_f
    const/4 v9, 0x0

    :goto_10
    iget-object v2, v1, Lo3/g$c;->p:Lo3/g$o;

    if-eqz v2, :cond_1b

    invoke-virtual {v2, v0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v3

    move/from16 v16, v3

    goto :goto_1d

    :cond_1b
    const/16 v16, 0x0

    :goto_1d
    iget-object v2, v1, Lo3/g$c;->q:Lo3/g$o;

    invoke-virtual {v2, v0}, Lo3/g$o;->a(Lo3/h;)F

    move-result v2

    sub-float v3, v9, v2

    sub-float v8, v16, v2

    add-float v5, v9, v2

    add-float v4, v16, v2

    iget-object v6, v1, Lo3/g$j0;->h:Lo3/g$a;

    if-nez v6, :cond_3a

    new-instance v6, Lo3/g$a;

    const/high16 v7, 0x40000000    # 2.0f

    mul-float v7, v7, v2

    invoke-direct {v6, v3, v8, v7, v7}, Lo3/g$a;-><init>(FFFF)V

    iput-object v6, v1, Lo3/g$j0;->h:Lo3/g$a;

    :cond_3a
    const v1, 0x3f0d6289

    mul-float v2, v2, v1

    new-instance v10, Landroid/graphics/Path;

    invoke-direct {v10}, Landroid/graphics/Path;-><init>()V

    invoke-virtual {v10, v9, v8}, Landroid/graphics/Path;->moveTo(FF)V

    add-float v7, v9, v2

    sub-float v14, v16, v2

    move v15, v5

    move v13, v5

    move v11, v7

    move v12, v8

    invoke-virtual/range {v10 .. v16}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move v1, v12

    move/from16 v17, v14

    add-float v14, v16, v2

    move v8, v4

    move-object v4, v10

    move v10, v8

    move v6, v14

    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    sub-float v7, v9, v2

    move v15, v3

    move v13, v3

    move-object v10, v4

    move v11, v7

    move v12, v8

    invoke-virtual/range {v10 .. v16}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move v5, v13

    move v10, v1

    move v8, v1

    move/from16 v6, v17

    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    return-object v4
.end method

.method public final z(Lo3/g$h;)Landroid/graphics/Path;
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lo3/g$h;->o:Lo3/g$o;

    const/4 v3, 0x0

    if-eqz v2, :cond_f

    invoke-virtual {v2, v0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v2

    move v9, v2

    goto :goto_10

    :cond_f
    const/4 v9, 0x0

    :goto_10
    iget-object v2, v1, Lo3/g$h;->p:Lo3/g$o;

    if-eqz v2, :cond_1b

    invoke-virtual {v2, v0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v3

    move/from16 v16, v3

    goto :goto_1d

    :cond_1b
    const/16 v16, 0x0

    :goto_1d
    iget-object v2, v1, Lo3/g$h;->q:Lo3/g$o;

    invoke-virtual {v2, v0}, Lo3/g$o;->d(Lo3/h;)F

    move-result v2

    iget-object v3, v1, Lo3/g$h;->r:Lo3/g$o;

    invoke-virtual {v3, v0}, Lo3/g$o;->e(Lo3/h;)F

    move-result v3

    sub-float v4, v9, v2

    sub-float v8, v16, v3

    add-float v5, v9, v2

    add-float v6, v16, v3

    iget-object v7, v1, Lo3/g$j0;->h:Lo3/g$a;

    if-nez v7, :cond_42

    new-instance v7, Lo3/g$a;

    const/high16 v10, 0x40000000    # 2.0f

    mul-float v11, v2, v10

    mul-float v10, v10, v3

    invoke-direct {v7, v4, v8, v11, v10}, Lo3/g$a;-><init>(FFFF)V

    iput-object v7, v1, Lo3/g$j0;->h:Lo3/g$a;

    :cond_42
    const v1, 0x3f0d6289

    mul-float v2, v2, v1

    mul-float v3, v3, v1

    new-instance v10, Landroid/graphics/Path;

    invoke-direct {v10}, Landroid/graphics/Path;-><init>()V

    invoke-virtual {v10, v9, v8}, Landroid/graphics/Path;->moveTo(FF)V

    add-float v7, v9, v2

    sub-float v14, v16, v3

    move v15, v5

    move v13, v5

    move v11, v7

    move v12, v8

    invoke-virtual/range {v10 .. v16}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move v1, v12

    move/from16 v17, v14

    add-float v14, v16, v3

    move v13, v4

    move-object v4, v10

    move v10, v6

    move v8, v6

    move v6, v14

    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    sub-float v7, v9, v2

    move v15, v13

    move-object v10, v4

    move v11, v7

    move v12, v8

    invoke-virtual/range {v10 .. v16}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move v10, v1

    move v8, v1

    move v5, v13

    move/from16 v6, v17

    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    return-object v4
.end method

###### Class o3.h.a (o3.h$a)
.class public final Lo3/h$a;
.super Ljava/lang/Object;

# interfaces
.implements Lo3/g$w;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public b:F

.field public c:F

.field public d:Lo3/h$b;

.field public e:Z

.field public f:Z

.field public g:I

.field public h:Z


# direct methods
.method public constructor <init>(Lo3/h;Lo3/g$v;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lo3/h$a;->a:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput-object v0, p0, Lo3/h$a;->d:Lo3/h$b;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lo3/h$a;->e:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lo3/h$a;->f:Z

    const/4 v1, -0x1

    iput v1, p0, Lo3/h$a;->g:I

    if-nez p2, :cond_19

    goto :goto_3d

    :cond_19
    invoke-virtual {p2, p0}, Lo3/g$v;->h(Lo3/g$w;)V

    iget-boolean p2, p0, Lo3/h$a;->h:Z

    if-eqz p2, :cond_36

    iget-object p2, p0, Lo3/h$a;->d:Lo3/h$b;

    iget v1, p0, Lo3/h$a;->g:I

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo3/h$b;

    invoke-virtual {p2, v1}, Lo3/h$b;->b(Lo3/h$b;)V

    iget p2, p0, Lo3/h$a;->g:I

    iget-object v1, p0, Lo3/h$a;->d:Lo3/h$b;

    invoke-virtual {p1, p2, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    iput-boolean v0, p0, Lo3/h$a;->h:Z

    :cond_36
    iget-object p2, p0, Lo3/h$a;->d:Lo3/h$b;

    if-eqz p2, :cond_3d

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3d
    :goto_3d
    return-void
.end method


# virtual methods
.method public final a(FFFF)V
    .registers 7

    iget-object v0, p0, Lo3/h$a;->d:Lo3/h$b;

    invoke-virtual {v0, p1, p2}, Lo3/h$b;->a(FF)V

    iget-object v0, p0, Lo3/h$a;->a:Ljava/util/ArrayList;

    iget-object v1, p0, Lo3/h$a;->d:Lo3/h$b;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lo3/h$b;

    sub-float p1, p3, p1

    sub-float p2, p4, p2

    invoke-direct {v0, p3, p4, p1, p2}, Lo3/h$b;-><init>(FFFF)V

    iput-object v0, p0, Lo3/h$a;->d:Lo3/h$b;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lo3/h$a;->h:Z

    return-void
.end method

.method public final b(FF)V
    .registers 6

    iget-boolean v0, p0, Lo3/h$a;->h:Z

    iget-object v1, p0, Lo3/h$a;->a:Ljava/util/ArrayList;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lo3/h$a;->d:Lo3/h$b;

    iget v2, p0, Lo3/h$a;->g:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lo3/h$b;

    invoke-virtual {v0, v2}, Lo3/h$b;->b(Lo3/h$b;)V

    iget v0, p0, Lo3/h$a;->g:I

    iget-object v2, p0, Lo3/h$a;->d:Lo3/h$b;

    invoke-virtual {v1, v0, v2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lo3/h$a;->h:Z

    :cond_1d
    iget-object v0, p0, Lo3/h$a;->d:Lo3/h$b;

    if-eqz v0, :cond_24

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_24
    iput p1, p0, Lo3/h$a;->b:F

    iput p2, p0, Lo3/h$a;->c:F

    new-instance v0, Lo3/h$b;

    const/4 v2, 0x0

    invoke-direct {v0, p1, p2, v2, v2}, Lo3/h$b;-><init>(FFFF)V

    iput-object v0, p0, Lo3/h$a;->d:Lo3/h$b;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    iput p1, p0, Lo3/h$a;->g:I

    return-void
.end method

.method public final c(FFFFFF)V
    .registers 9

    iget-boolean v0, p0, Lo3/h$a;->f:Z

    const/4 v1, 0x0

    if-nez v0, :cond_9

    iget-boolean v0, p0, Lo3/h$a;->e:Z

    if-eqz v0, :cond_17

    :cond_9
    iget-object v0, p0, Lo3/h$a;->d:Lo3/h$b;

    invoke-virtual {v0, p1, p2}, Lo3/h$b;->a(FF)V

    iget-object p1, p0, Lo3/h$a;->a:Ljava/util/ArrayList;

    iget-object p2, p0, Lo3/h$a;->d:Lo3/h$b;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-boolean v1, p0, Lo3/h$a;->e:Z

    :cond_17
    new-instance p1, Lo3/h$b;

    sub-float p2, p5, p3

    sub-float p3, p6, p4

    invoke-direct {p1, p5, p6, p2, p3}, Lo3/h$b;-><init>(FFFF)V

    iput-object p1, p0, Lo3/h$a;->d:Lo3/h$b;

    iput-boolean v1, p0, Lo3/h$a;->h:Z

    return-void
.end method

.method public final close()V
    .registers 3

    iget-object v0, p0, Lo3/h$a;->a:Ljava/util/ArrayList;

    iget-object v1, p0, Lo3/h$a;->d:Lo3/h$b;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v0, p0, Lo3/h$a;->b:F

    iget v1, p0, Lo3/h$a;->c:F

    invoke-virtual {p0, v0, v1}, Lo3/h$a;->e(FF)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lo3/h$a;->h:Z

    return-void
.end method

.method public final d(FFFZZFF)V
    .registers 20

    const/4 v10, 0x1

    iput-boolean v10, p0, Lo3/h$a;->e:Z

    const/4 v11, 0x0

    iput-boolean v11, p0, Lo3/h$a;->f:Z

    iget-object v0, p0, Lo3/h$a;->d:Lo3/h$b;

    iget v1, v0, Lo3/h$b;->a:F

    iget v0, v0, Lo3/h$b;->b:F

    move v2, v1

    move v1, v0

    move v0, v2

    move-object v9, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-static/range {v0 .. v9}, Lo3/h;->a(FFFFFZZFFLo3/g$w;)V

    iput-boolean v10, p0, Lo3/h$a;->f:Z

    iput-boolean v11, p0, Lo3/h$a;->h:Z

    return-void
.end method

.method public final e(FF)V
    .registers 6

    iget-object v0, p0, Lo3/h$a;->d:Lo3/h$b;

    invoke-virtual {v0, p1, p2}, Lo3/h$b;->a(FF)V

    iget-object v0, p0, Lo3/h$a;->a:Ljava/util/ArrayList;

    iget-object v1, p0, Lo3/h$a;->d:Lo3/h$b;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lo3/h$b;

    iget-object v1, p0, Lo3/h$a;->d:Lo3/h$b;

    iget v2, v1, Lo3/h$b;->a:F

    sub-float v2, p1, v2

    iget v1, v1, Lo3/h$b;->b:F

    sub-float v1, p2, v1

    invoke-direct {v0, p1, p2, v2, v1}, Lo3/h$b;-><init>(FFFF)V

    iput-object v0, p0, Lo3/h$a;->d:Lo3/h$b;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lo3/h$a;->h:Z

    return-void
.end method

###### Class o3.h.b (o3.h$b)
.class public final Lo3/h$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final a:F

.field public final b:F

.field public c:F

.field public d:F

.field public e:Z


# direct methods
.method public constructor <init>(FFFF)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lo3/h$b;->c:F

    iput v0, p0, Lo3/h$b;->d:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Lo3/h$b;->e:Z

    iput p1, p0, Lo3/h$b;->a:F

    iput p2, p0, Lo3/h$b;->b:F

    mul-float p1, p3, p3

    mul-float p2, p4, p4

    add-float/2addr p2, p1

    float-to-double p1, p2

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    const-wide/16 v0, 0x0

    cmpl-double v2, p1, v0

    if-eqz v2, :cond_29

    float-to-double v0, p3

    div-double/2addr v0, p1

    double-to-float p3, v0

    iput p3, p0, Lo3/h$b;->c:F

    float-to-double p3, p4

    div-double/2addr p3, p1

    double-to-float p1, p3

    iput p1, p0, Lo3/h$b;->d:F

    :cond_29
    return-void
.end method


# virtual methods
.method public final a(FF)V
    .registers 8

    iget v0, p0, Lo3/h$b;->a:F

    sub-float/2addr p1, v0

    iget v0, p0, Lo3/h$b;->b:F

    sub-float/2addr p2, v0

    mul-float v0, p1, p1

    mul-float v1, p2, p2

    add-float/2addr v1, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-eqz v4, :cond_1c

    float-to-double v2, p1

    div-double/2addr v2, v0

    double-to-float p1, v2

    float-to-double v2, p2

    div-double/2addr v2, v0

    double-to-float p2, v2

    :cond_1c
    iget v0, p0, Lo3/h$b;->c:F

    neg-float v1, v0

    cmpl-float v1, p1, v1

    if-nez v1, :cond_33

    iget v1, p0, Lo3/h$b;->d:F

    neg-float v1, v1

    cmpl-float v1, p2, v1

    if-nez v1, :cond_33

    const/4 v0, 0x1

    iput-boolean v0, p0, Lo3/h$b;->e:Z

    neg-float p2, p2

    iput p2, p0, Lo3/h$b;->c:F

    iput p1, p0, Lo3/h$b;->d:F

    return-void

    :cond_33
    add-float/2addr v0, p1

    iput v0, p0, Lo3/h$b;->c:F

    iget p1, p0, Lo3/h$b;->d:F

    add-float/2addr p1, p2

    iput p1, p0, Lo3/h$b;->d:F

    return-void
.end method

.method public final b(Lo3/h$b;)V
    .registers 6

    iget v0, p1, Lo3/h$b;->c:F

    iget v1, p0, Lo3/h$b;->c:F

    neg-float v2, v1

    cmpl-float v2, v0, v2

    if-nez v2, :cond_1d

    iget v2, p1, Lo3/h$b;->d:F

    iget v3, p0, Lo3/h$b;->d:F

    neg-float v3, v3

    cmpl-float v3, v2, v3

    if-nez v3, :cond_1d

    const/4 v0, 0x1

    iput-boolean v0, p0, Lo3/h$b;->e:Z

    neg-float v0, v2

    iput v0, p0, Lo3/h$b;->c:F

    iget p1, p1, Lo3/h$b;->c:F

    iput p1, p0, Lo3/h$b;->d:F

    return-void

    :cond_1d
    add-float/2addr v1, v0

    iput v1, p0, Lo3/h$b;->c:F

    iget v0, p0, Lo3/h$b;->d:F

    iget p1, p1, Lo3/h$b;->d:F

    add-float/2addr v0, p1

    iput v0, p0, Lo3/h$b;->d:F

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lo3/h$b;->a:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lo3/h$b;->b:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lo3/h$b;->c:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lo3/h$b;->d:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class o3.h.c (o3.h$c)
.class public final Lo3/h$c;
.super Ljava/lang/Object;

# interfaces
.implements Lo3/g$w;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field public final a:Landroid/graphics/Path;

.field public b:F

.field public c:F


# direct methods
.method public constructor <init>(Lo3/g$v;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lo3/h$c;->a:Landroid/graphics/Path;

    if-nez p1, :cond_d

    return-void

    :cond_d
    invoke-virtual {p1, p0}, Lo3/g$v;->h(Lo3/g$w;)V

    return-void
.end method


# virtual methods
.method public final a(FFFF)V
    .registers 6

    iget-object v0, p0, Lo3/h$c;->a:Landroid/graphics/Path;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/graphics/Path;->quadTo(FFFF)V

    iput p3, p0, Lo3/h$c;->b:F

    iput p4, p0, Lo3/h$c;->c:F

    return-void
.end method

.method public final b(FF)V
    .registers 4

    iget-object v0, p0, Lo3/h$c;->a:Landroid/graphics/Path;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    iput p1, p0, Lo3/h$c;->b:F

    iput p2, p0, Lo3/h$c;->c:F

    return-void
.end method

.method public final c(FFFFFF)V
    .registers 14

    iget-object v0, p0, Lo3/h$c;->a:Landroid/graphics/Path;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iput v5, p0, Lo3/h$c;->b:F

    iput v6, p0, Lo3/h$c;->c:F

    return-void
.end method

.method public final close()V
    .registers 2

    iget-object v0, p0, Lo3/h$c;->a:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    return-void
.end method

.method public final d(FFFZZFF)V
    .registers 18

    iget v0, p0, Lo3/h$c;->b:F

    iget v1, p0, Lo3/h$c;->c:F

    move-object v9, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-static/range {v0 .. v9}, Lo3/h;->a(FFFFFZZFFLo3/g$w;)V

    iput v7, p0, Lo3/h$c;->b:F

    iput v8, p0, Lo3/h$c;->c:F

    return-void
.end method

.method public final e(FF)V
    .registers 4

    iget-object v0, p0, Lo3/h$c;->a:Landroid/graphics/Path;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    iput p1, p0, Lo3/h$c;->b:F

    iput p2, p0, Lo3/h$c;->c:F

    return-void
.end method

###### Class o3.h.d (o3.h$d)
.class public final Lo3/h$d;
.super Lo3/h$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field public final d:Landroid/graphics/Path;

.field public final synthetic e:Lo3/h;


# direct methods
.method public constructor <init>(Lo3/h;Landroid/graphics/Path;F)V
    .registers 5

    iput-object p1, p0, Lo3/h$d;->e:Lo3/h;

    const/4 v0, 0x0

    invoke-direct {p0, p1, p3, v0}, Lo3/h$e;-><init>(Lo3/h;FF)V

    iput-object p2, p0, Lo3/h$d;->d:Landroid/graphics/Path;

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/String;)V
    .registers 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lo3/h$d;->e:Lo3/h;

    invoke-virtual {v1}, Lo3/h;->W()Z

    move-result v2

    if-eqz v2, :cond_34

    iget-object v2, v1, Lo3/h;->c:Lo3/h$g;

    iget-boolean v3, v2, Lo3/h$g;->b:Z

    if-eqz v3, :cond_1f

    iget-object v4, v1, Lo3/h;->a:Landroid/graphics/Canvas;

    iget v7, v0, Lo3/h$e;->a:F

    iget v8, v0, Lo3/h$e;->b:F

    iget-object v9, v2, Lo3/h$g;->d:Landroid/graphics/Paint;

    iget-object v6, v0, Lo3/h$d;->d:Landroid/graphics/Path;

    move-object/from16 v5, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawTextOnPath(Ljava/lang/String;Landroid/graphics/Path;FFLandroid/graphics/Paint;)V

    :cond_1f
    iget-object v2, v1, Lo3/h;->c:Lo3/h$g;

    iget-boolean v3, v2, Lo3/h$g;->c:Z

    if-eqz v3, :cond_34

    iget-object v10, v1, Lo3/h;->a:Landroid/graphics/Canvas;

    iget v13, v0, Lo3/h$e;->a:F

    iget v14, v0, Lo3/h$e;->b:F

    iget-object v15, v2, Lo3/h$g;->e:Landroid/graphics/Paint;

    iget-object v12, v0, Lo3/h$d;->d:Landroid/graphics/Path;

    move-object/from16 v11, p1

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawTextOnPath(Ljava/lang/String;Landroid/graphics/Path;FFLandroid/graphics/Paint;)V

    :cond_34
    iget v2, v0, Lo3/h$e;->a:F

    iget-object v1, v1, Lo3/h;->c:Lo3/h$g;

    iget-object v1, v1, Lo3/h$g;->d:Landroid/graphics/Paint;

    move-object/from16 v5, p1

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    add-float/2addr v1, v2

    iput v1, v0, Lo3/h$e;->a:F

    return-void
.end method

###### Class o3.h.e (o3.h$e)
.class public Lo3/h$e;
.super Lo3/h$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "e"
.end annotation


# instance fields
.field public a:F

.field public b:F

.field public final synthetic c:Lo3/h;


# direct methods
.method public constructor <init>(Lo3/h;FF)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo3/h$e;->c:Lo3/h;

    iput p2, p0, Lo3/h$e;->a:F

    iput p3, p0, Lo3/h$e;->b:F

    return-void
.end method


# virtual methods
.method public b(Ljava/lang/String;)V
    .registers 7

    iget-object v0, p0, Lo3/h$e;->c:Lo3/h;

    invoke-virtual {v0}, Lo3/h;->W()Z

    move-result v1

    if-eqz v1, :cond_2a

    iget-object v1, v0, Lo3/h;->c:Lo3/h$g;

    iget-boolean v2, v1, Lo3/h$g;->b:Z

    if-eqz v2, :cond_19

    iget-object v2, v0, Lo3/h;->a:Landroid/graphics/Canvas;

    iget v3, p0, Lo3/h$e;->a:F

    iget v4, p0, Lo3/h$e;->b:F

    iget-object v1, v1, Lo3/h$g;->d:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v3, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_19
    iget-object v1, v0, Lo3/h;->c:Lo3/h$g;

    iget-boolean v2, v1, Lo3/h$g;->c:Z

    if-eqz v2, :cond_2a

    iget-object v2, v0, Lo3/h;->a:Landroid/graphics/Canvas;

    iget v3, p0, Lo3/h$e;->a:F

    iget v4, p0, Lo3/h$e;->b:F

    iget-object v1, v1, Lo3/h$g;->e:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v3, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_2a
    iget v1, p0, Lo3/h$e;->a:F

    iget-object v0, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->d:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    add-float/2addr p1, v1

    iput p1, p0, Lo3/h$e;->a:F

    return-void
.end method

###### Class o3.h.f (o3.h$f)
.class public final Lo3/h$f;
.super Lo3/h$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "f"
.end annotation


# instance fields
.field public a:F

.field public final b:F

.field public final c:Landroid/graphics/Path;

.field public final synthetic d:Lo3/h;


# direct methods
.method public constructor <init>(Lo3/h;FFLandroid/graphics/Path;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo3/h$f;->d:Lo3/h;

    iput p2, p0, Lo3/h$f;->a:F

    iput p3, p0, Lo3/h$f;->b:F

    iput-object p4, p0, Lo3/h$f;->c:Landroid/graphics/Path;

    return-void
.end method


# virtual methods
.method public final a(Lo3/g$x0;)Z
    .registers 3

    instance-of p1, p1, Lo3/g$y0;

    if-eqz p1, :cond_d

    const-string p1, "SVGAndroidRenderer"

    const-string v0, "Using <textPath> elements in a clip path is not supported."

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return p1

    :cond_d
    const/4 p1, 0x1

    return p1
.end method

.method public final b(Ljava/lang/String;)V
    .registers 11

    iget-object v0, p0, Lo3/h$f;->d:Lo3/h;

    invoke-virtual {v0}, Lo3/h;->W()Z

    move-result v1

    if-eqz v1, :cond_24

    new-instance v8, Landroid/graphics/Path;

    invoke-direct {v8}, Landroid/graphics/Path;-><init>()V

    iget-object v1, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v2, v1, Lo3/h$g;->d:Landroid/graphics/Paint;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    iget v6, p0, Lo3/h$f;->a:F

    iget v7, p0, Lo3/h$f;->b:F

    const/4 v4, 0x0

    move-object v3, p1

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Paint;->getTextPath(Ljava/lang/String;IIFFLandroid/graphics/Path;)V

    iget-object p1, p0, Lo3/h$f;->c:Landroid/graphics/Path;

    invoke-virtual {p1, v8}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    goto :goto_25

    :cond_24
    move-object v3, p1

    :goto_25
    iget p1, p0, Lo3/h$f;->a:F

    iget-object v0, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->d:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    add-float/2addr v0, p1

    iput v0, p0, Lo3/h$f;->a:F

    return-void
.end method

###### Class o3.h.g (o3.h$g)
.class public final Lo3/h$g;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "g"
.end annotation


# instance fields
.field public final a:Lo3/g$d0;

.field public b:Z

.field public c:Z

.field public final d:Landroid/graphics/Paint;

.field public final e:Landroid/graphics/Paint;

.field public f:Lo3/g$a;

.field public g:Lo3/g$a;

.field public h:Z


# direct methods
.method public constructor <init>()V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lo3/h$g;->d:Landroid/graphics/Paint;

    const/16 v1, 0xc1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFlags(I)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setHinting(I)V

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lo3/h$g;->e:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFlags(I)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setHinting(I)V

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-static {}, Lo3/g$d0;->a()Lo3/g$d0;

    move-result-object v0

    iput-object v0, p0, Lo3/h$g;->a:Lo3/g$d0;

    return-void
.end method

.method public constructor <init>(Lo3/h$g;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-boolean v0, p1, Lo3/h$g;->b:Z

    iput-boolean v0, p0, Lo3/h$g;->b:Z

    iget-boolean v0, p1, Lo3/h$g;->c:Z

    iput-boolean v0, p0, Lo3/h$g;->c:Z

    new-instance v0, Landroid/graphics/Paint;

    iget-object v1, p1, Lo3/h$g;->d:Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v0, p0, Lo3/h$g;->d:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    iget-object v1, p1, Lo3/h$g;->e:Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v0, p0, Lo3/h$g;->e:Landroid/graphics/Paint;

    iget-object v0, p1, Lo3/h$g;->f:Lo3/g$a;

    if-eqz v0, :cond_28

    new-instance v1, Lo3/g$a;

    invoke-direct {v1, v0}, Lo3/g$a;-><init>(Lo3/g$a;)V

    iput-object v1, p0, Lo3/h$g;->f:Lo3/g$a;

    :cond_28
    iget-object v0, p1, Lo3/h$g;->g:Lo3/g$a;

    if-eqz v0, :cond_33

    new-instance v1, Lo3/g$a;

    invoke-direct {v1, v0}, Lo3/g$a;-><init>(Lo3/g$a;)V

    iput-object v1, p0, Lo3/h$g;->g:Lo3/g$a;

    :cond_33
    iget-boolean v0, p1, Lo3/h$g;->h:Z

    iput-boolean v0, p0, Lo3/h$g;->h:Z

    :try_start_37
    iget-object p1, p1, Lo3/h$g;->a:Lo3/g$d0;

    invoke-virtual {p1}, Lo3/g$d0;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lo3/g$d0;

    iput-object p1, p0, Lo3/h$g;->a:Lo3/g$d0;
    :try_end_41
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_37 .. :try_end_41} :catch_42

    return-void

    :catch_42
    move-exception p1

    const-string v0, "SVGAndroidRenderer"

    const-string v1, "Unexpected clone error"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-static {}, Lo3/g$d0;->a()Lo3/g$d0;

    move-result-object p1

    iput-object p1, p0, Lo3/h$g;->a:Lo3/g$d0;

    return-void
.end method

###### Class o3.h.C0293h (o3.h$h)
.class public final Lo3/h$h;
.super Lo3/h$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "h"
.end annotation


# instance fields
.field public a:F

.field public final b:F

.field public final c:Landroid/graphics/RectF;

.field public final synthetic d:Lo3/h;


# direct methods
.method public constructor <init>(Lo3/h;FF)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo3/h$h;->d:Lo3/h;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lo3/h$h;->c:Landroid/graphics/RectF;

    iput p2, p0, Lo3/h$h;->a:F

    iput p3, p0, Lo3/h$h;->b:F

    return-void
.end method


# virtual methods
.method public final a(Lo3/g$x0;)Z
    .registers 6

    instance-of v0, p1, Lo3/g$y0;

    const/4 v1, 0x1

    if-eqz v0, :cond_3f

    move-object v0, p1

    check-cast v0, Lo3/g$y0;

    iget-object p1, p1, Lo3/g$m0;->a:Lo3/g;

    iget-object v2, v0, Lo3/g$y0;->n:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lo3/g;->d(Ljava/lang/String;)Lo3/g$k0;

    move-result-object p1

    const/4 v2, 0x0

    if-nez p1, :cond_1f

    iget-object p1, v0, Lo3/g$y0;->n:Ljava/lang/String;

    new-array v0, v1, [Ljava/lang/Object;

    aput-object p1, v0, v2

    const-string p1, "TextPath path reference \'%s\' not found"

    invoke-static {p1, v0}, Lo3/h;->o(Ljava/lang/String;[Ljava/lang/Object;)V

    return v2

    :cond_1f
    check-cast p1, Lo3/g$u;

    new-instance v0, Lo3/h$c;

    iget-object v3, p1, Lo3/g$u;->o:Lo3/g$v;

    invoke-direct {v0, v3}, Lo3/h$c;-><init>(Lo3/g$v;)V

    iget-object p1, p1, Lo3/g$k;->n:Landroid/graphics/Matrix;

    iget-object v0, v0, Lo3/h$c;->a:Landroid/graphics/Path;

    if-eqz p1, :cond_31

    invoke-virtual {v0, p1}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    :cond_31
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    invoke-virtual {v0, p1, v1}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    iget-object v0, p0, Lo3/h$h;->c:Landroid/graphics/RectF;

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    return v2

    :cond_3f
    return v1
.end method

.method public final b(Ljava/lang/String;)V
    .registers 7

    iget-object v0, p0, Lo3/h$h;->d:Lo3/h;

    invoke-virtual {v0}, Lo3/h;->W()Z

    move-result v1

    if-eqz v1, :cond_2a

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iget-object v2, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v2, v2, Lo3/h$g;->d:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2, p1, v3, v4, v1}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    iget v1, p0, Lo3/h$h;->a:F

    iget v3, p0, Lo3/h$h;->b:F

    invoke-virtual {v2, v1, v3}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v1, p0, Lo3/h$h;->c:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    :cond_2a
    iget v1, p0, Lo3/h$h;->a:F

    iget-object v0, v0, Lo3/h;->c:Lo3/h$g;

    iget-object v0, v0, Lo3/h$g;->d:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    add-float/2addr p1, v1

    iput p1, p0, Lo3/h$h;->a:F

    return-void
.end method

###### Class o3.h.i (o3.h$i)
.class public abstract Lo3/h$i;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "i"
.end annotation


# virtual methods
.method public a(Lo3/g$x0;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public abstract b(Ljava/lang/String;)V
.end method

###### Class o3.h.j (o3.h$j)
.class public final Lo3/h$j;
.super Lo3/h$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "j"
.end annotation


# instance fields
.field public a:F

.field public final synthetic b:Lo3/h;


# direct methods
.method public constructor <init>(Lo3/h;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo3/h$j;->b:Lo3/h;

    const/4 p1, 0x0

    iput p1, p0, Lo3/h$j;->a:F

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/String;)V
    .registers 4

    iget v0, p0, Lo3/h$j;->a:F

    iget-object v1, p0, Lo3/h$j;->b:Lo3/h;

    iget-object v1, v1, Lo3/h;->c:Lo3/h$g;

    iget-object v1, v1, Lo3/h$g;->d:Landroid/graphics/Paint;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    add-float/2addr p1, v0

    iput p1, p0, Lo3/h$j;->a:F

    return-void
.end method
