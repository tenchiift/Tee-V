###### Class t0.e (t0.e)
.class public final Lt0/e;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lt0/f;

.field public c:Landroid/view/VelocityTracker;

.field public d:F

.field public e:I

.field public f:I

.field public g:I

.field public final h:[I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lt0/f;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lt0/e;->e:I

    iput v0, p0, Lt0/e;->f:I

    iput v0, p0, Lt0/e;->g:I

    const v0, 0x7fffffff

    const/4 v1, 0x0

    filled-new-array {v0, v1}, [I

    move-result-object v0

    iput-object v0, p0, Lt0/e;->h:[I

    iput-object p1, p0, Lt0/e;->a:Landroid/content/Context;

    iput-object p2, p0, Lt0/e;->b:Lt0/f;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/MotionEvent;I)V
    .registers 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getSource()I

    move-result v3

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v4

    iget v5, v0, Lt0/e;->f:I

    const/16 v6, 0x22

    const/high16 v8, 0x400000

    iget-object v10, v0, Lt0/e;->h:[I

    if-ne v5, v3, :cond_28

    iget v5, v0, Lt0/e;->g:I

    if-ne v5, v4, :cond_28

    iget v5, v0, Lt0/e;->e:I

    if-eq v5, v2, :cond_21

    goto :goto_28

    :cond_21
    const/4 v12, 0x0

    const/16 v16, 0x1

    const/16 v17, 0x0

    goto/16 :goto_cf

    :cond_28
    :goto_28
    iget-object v5, v0, Lt0/e;->a:Landroid/content/Context;

    invoke-static {v5}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v13

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v14

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getSource()I

    move-result v15

    const/16 v16, 0x1

    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v17, 0x0

    const-string v12, "android"

    const-string v7, "dimen"

    const/4 v9, -0x1

    if-lt v11, v6, :cond_4a

    sget-object v19, Lt0/j0;->a:Ljava/lang/reflect/Method;

    invoke-static {v13, v14, v2, v15}, Lt0/j0$c;->b(Landroid/view/ViewConfiguration;III)I

    move-result v14

    goto :goto_80

    :cond_4a
    sget-object v19, Lt0/j0;->a:Ljava/lang/reflect/Method;

    invoke-static {v14}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v14

    if-eqz v14, :cond_7d

    invoke-virtual {v14, v2, v15}, Landroid/view/InputDevice;->getMotionRange(II)Landroid/view/InputDevice$MotionRange;

    move-result-object v14

    if-eqz v14, :cond_7d

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    if-ne v15, v8, :cond_69

    const/16 v15, 0x1a

    if-ne v2, v15, :cond_69

    const-string v15, "config_viewMinRotaryEncoderFlingVelocity"

    invoke-virtual {v14, v15, v7, v12}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v15

    goto :goto_6a

    :cond_69
    const/4 v15, -0x1

    :goto_6a
    invoke-static {v13}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eq v15, v9, :cond_78

    if-eqz v15, :cond_7d

    invoke-virtual {v14, v15}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v14

    if-gez v14, :cond_80

    goto :goto_7d

    :cond_78
    invoke-virtual {v13}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result v14

    goto :goto_80

    :cond_7d
    :goto_7d
    const v14, 0x7fffffff

    :cond_80
    :goto_80
    aput v14, v10, v17

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v14

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getSource()I

    move-result v15

    if-lt v11, v6, :cond_91

    invoke-static {v13, v14, v2, v15}, Lt0/j0$c;->a(Landroid/view/ViewConfiguration;III)I

    move-result v5

    goto :goto_c6

    :cond_91
    invoke-static {v14}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v11

    const/high16 v14, -0x80000000

    if-eqz v11, :cond_c4

    invoke-virtual {v11, v2, v15}, Landroid/view/InputDevice;->getMotionRange(II)Landroid/view/InputDevice$MotionRange;

    move-result-object v11

    if-eqz v11, :cond_c4

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    if-ne v15, v8, :cond_b0

    const/16 v15, 0x1a

    if-ne v2, v15, :cond_b0

    const-string v11, "config_viewMaxRotaryEncoderFlingVelocity"

    invoke-virtual {v5, v11, v7, v12}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    goto :goto_b1

    :cond_b0
    const/4 v7, -0x1

    :goto_b1
    invoke-static {v13}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-eq v7, v9, :cond_bf

    if-eqz v7, :cond_c4

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    if-gez v5, :cond_c6

    goto :goto_c4

    :cond_bf
    invoke-virtual {v13}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v5

    goto :goto_c6

    :cond_c4
    :goto_c4
    const/high16 v5, -0x80000000

    :cond_c6
    :goto_c6
    aput v5, v10, v16

    iput v3, v0, Lt0/e;->f:I

    iput v4, v0, Lt0/e;->g:I

    iput v2, v0, Lt0/e;->e:I

    const/4 v12, 0x1

    :goto_cf
    aget v3, v10, v17

    const v4, 0x7fffffff

    if-ne v3, v4, :cond_e1

    iget-object v1, v0, Lt0/e;->c:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_2a4

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v1, 0x0

    iput-object v1, v0, Lt0/e;->c:Landroid/view/VelocityTracker;

    return-void

    :cond_e1
    iget-object v3, v0, Lt0/e;->c:Landroid/view/VelocityTracker;

    if-nez v3, :cond_eb

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v3

    iput-object v3, v0, Lt0/e;->c:Landroid/view/VelocityTracker;

    :cond_eb
    iget-object v3, v0, Lt0/e;->c:Landroid/view/VelocityTracker;

    sget-object v4, Lt0/b0;->a:Ljava/util/Map;

    invoke-virtual {v3, v1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v5, 0x0

    const/16 v7, 0x14

    if-lt v4, v6, :cond_fa

    goto :goto_14e

    :cond_fa
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getSource()I

    move-result v4

    if-ne v4, v8, :cond_14e

    sget-object v4, Lt0/b0;->a:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_110

    new-instance v8, Lt0/c0;

    invoke-direct {v8}, Lt0/c0;-><init>()V

    invoke-interface {v4, v3, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_110
    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lt0/c0;

    iget-object v8, v4, Lt0/c0;->b:[J

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v13

    iget v9, v4, Lt0/c0;->d:I

    if-eqz v9, :cond_131

    iget v9, v4, Lt0/c0;->e:I

    aget-wide v19, v8, v9

    sub-long v19, v13, v19

    const-wide/16 v21, 0x28

    cmp-long v9, v19, v21

    if-lez v9, :cond_131

    const/4 v9, 0x0

    iput v9, v4, Lt0/c0;->d:I

    iput v5, v4, Lt0/c0;->c:F

    :cond_131
    iget v9, v4, Lt0/c0;->e:I

    add-int/lit8 v9, v9, 0x1

    rem-int/2addr v9, v7

    iput v9, v4, Lt0/c0;->e:I

    iget v11, v4, Lt0/c0;->d:I

    if-eq v11, v7, :cond_140

    add-int/lit8 v11, v11, 0x1

    iput v11, v4, Lt0/c0;->d:I

    :cond_140
    iget-object v11, v4, Lt0/c0;->a:[F

    const/16 v15, 0x1a

    invoke-virtual {v1, v15}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v1

    aput v1, v11, v9

    iget v1, v4, Lt0/c0;->e:I

    aput-wide v13, v8, v1

    :cond_14e
    :goto_14e
    const/16 v1, 0x3e8

    const v4, 0x7f7fffff    # Float.MAX_VALUE

    invoke-virtual {v3, v1, v4}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    sget-object v8, Lt0/b0;->a:Ljava/util/Map;

    invoke-interface {v8, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lt0/c0;

    if-eqz v8, :cond_249

    iget-object v9, v8, Lt0/c0;->a:[F

    iget-object v11, v8, Lt0/c0;->b:[J

    iget v13, v8, Lt0/c0;->d:I

    const/4 v14, 0x2

    if-ge v13, v14, :cond_171

    :goto_169
    const p1, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v7, 0x0

    :goto_16d
    const/16 v24, 0x0

    goto/16 :goto_222

    :cond_171
    iget v15, v8, Lt0/c0;->e:I

    add-int/lit8 v18, v15, 0x14

    add-int/lit8 v13, v13, -0x1

    sub-int v18, v18, v13

    rem-int/lit8 v18, v18, 0x14

    aget-wide v19, v11, v15

    :goto_17d
    aget-wide v21, v11, v18

    sub-long v23, v19, v21

    const-wide/16 v25, 0x64

    cmp-long v13, v23, v25

    if-lez v13, :cond_192

    iget v13, v8, Lt0/c0;->d:I

    add-int/lit8 v13, v13, -0x1

    iput v13, v8, Lt0/c0;->d:I

    add-int/lit8 v18, v18, 0x1

    rem-int/lit8 v18, v18, 0x14

    goto :goto_17d

    :cond_192
    iget v13, v8, Lt0/c0;->d:I

    if-ge v13, v14, :cond_197

    goto :goto_169

    :cond_197
    if-ne v13, v14, :cond_1ae

    add-int/lit8 v18, v18, 0x1

    rem-int/lit8 v18, v18, 0x14

    aget-wide v13, v11, v18

    cmp-long v7, v21, v13

    if-nez v7, :cond_1a4

    goto :goto_169

    :cond_1a4
    aget v7, v9, v18

    sub-long v13, v13, v21

    long-to-float v9, v13

    div-float/2addr v7, v9

    const p1, 0x7f7fffff    # Float.MAX_VALUE

    goto :goto_16d

    :cond_1ae
    const p1, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_1b4
    iget v4, v8, Lt0/c0;->d:I

    add-int/lit8 v4, v4, -0x1

    const/high16 v19, 0x40000000    # 2.0f

    const/high16 v20, 0x3f800000    # 1.0f

    const/high16 v21, -0x40800000    # -1.0f

    if-ge v13, v4, :cond_20c

    add-int v4, v13, v18

    rem-int/lit8 v22, v4, 0x14

    aget-wide v22, v11, v22

    add-int/lit8 v4, v4, 0x1

    rem-int/2addr v4, v7

    aget-wide v24, v11, v4

    cmp-long v26, v24, v22

    if-nez v26, :cond_1d2

    const/16 v24, 0x0

    goto :goto_202

    :cond_1d2
    add-int/lit8 v14, v14, 0x1

    cmpg-float v24, v15, v5

    if-gez v24, :cond_1da

    const/high16 v20, -0x40800000    # -1.0f

    :cond_1da
    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v21

    const/16 v24, 0x0

    mul-float v5, v21, v19

    float-to-double v6, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float v20, v20, v5

    aget v5, v9, v4

    aget-wide v6, v11, v4

    sub-long v6, v6, v22

    long-to-float v4, v6

    div-float/2addr v5, v4

    sub-float v4, v5, v20

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    mul-float v5, v5, v4

    add-float/2addr v15, v5

    const/4 v4, 0x1

    if-ne v14, v4, :cond_202

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v15, v15, v4

    :cond_202
    :goto_202
    add-int/lit8 v13, v13, 0x1

    const/4 v5, 0x0

    const/16 v6, 0x22

    const/16 v7, 0x14

    const/16 v16, 0x1

    goto :goto_1b4

    :cond_20c
    const/16 v24, 0x0

    cmpg-float v4, v15, v24

    if-gez v4, :cond_214

    const/high16 v20, -0x40800000    # -1.0f

    :cond_214
    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v4

    mul-float v4, v4, v19

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float v7, v20, v4

    :goto_222
    int-to-float v1, v1

    mul-float v7, v7, v1

    iput v7, v8, Lt0/c0;->c:F

    invoke-static/range {p1 .. p1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    neg-float v1, v1

    cmpg-float v1, v7, v1

    if-gez v1, :cond_238

    invoke-static/range {p1 .. p1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    neg-float v1, v1

    iput v1, v8, Lt0/c0;->c:F

    goto :goto_24b

    :cond_238
    iget v1, v8, Lt0/c0;->c:F

    invoke-static/range {p1 .. p1}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpl-float v1, v1, v4

    if-lez v1, :cond_24b

    invoke-static/range {p1 .. p1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iput v1, v8, Lt0/c0;->c:F

    goto :goto_24b

    :cond_249
    const/16 v24, 0x0

    :cond_24b
    :goto_24b
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x22

    if-lt v1, v4, :cond_256

    invoke-static {v3, v2}, Lt0/b0$a;->a(Landroid/view/VelocityTracker;I)F

    move-result v1

    goto :goto_278

    :cond_256
    if-nez v2, :cond_25d

    invoke-virtual {v3}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v1

    goto :goto_278

    :cond_25d
    const/4 v4, 0x1

    if-ne v2, v4, :cond_265

    invoke-virtual {v3}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v1

    goto :goto_278

    :cond_265
    sget-object v1, Lt0/b0;->a:Ljava/util/Map;

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lt0/c0;

    if-eqz v1, :cond_277

    const/16 v15, 0x1a

    if-eq v2, v15, :cond_274

    goto :goto_277

    :cond_274
    iget v1, v1, Lt0/c0;->c:F

    goto :goto_278

    :cond_277
    :goto_277
    const/4 v1, 0x0

    :goto_278
    iget-object v2, v0, Lt0/e;->b:Lt0/f;

    invoke-interface {v2}, Lt0/f;->b()F

    move-result v3

    mul-float v3, v3, v1

    invoke-static {v3}, Ljava/lang/Math;->signum(F)F

    move-result v1

    if-nez v12, :cond_294

    iget v4, v0, Lt0/e;->d:F

    invoke-static {v4}, Ljava/lang/Math;->signum(F)F

    move-result v4

    cmpl-float v4, v1, v4

    if-eqz v4, :cond_297

    cmpl-float v1, v1, v24

    if-eqz v1, :cond_297

    :cond_294
    invoke-interface {v2}, Lt0/f;->c()V

    :cond_297
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/16 v17, 0x0

    aget v4, v10, v17

    int-to-float v4, v4

    cmpg-float v1, v1, v4

    if-gez v1, :cond_2a5

    :cond_2a4
    return-void

    :cond_2a5
    const/16 v16, 0x1

    aget v1, v10, v16

    neg-int v4, v1

    int-to-float v4, v4

    int-to-float v1, v1

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-interface {v2, v1}, Lt0/f;->a(F)Z

    move-result v2

    if-eqz v2, :cond_2bc

    move v5, v1

    goto :goto_2bd

    :cond_2bc
    const/4 v5, 0x0

    :goto_2bd
    iput v5, v0, Lt0/e;->d:F

    return-void
.end method
