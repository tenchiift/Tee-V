###### Class androidx.transition.x (androidx.transition.x)
.class public abstract Landroidx/transition/x;
.super Landroidx/transition/g;


# static fields
.field public static final E:[Ljava/lang/String;


# instance fields
.field public D:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "android:visibility:visibility"

    const-string v1, "android:visibility:parent"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/transition/x;->E:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroidx/transition/g;-><init>()V

    const/4 v0, 0x3

    iput v0, p0, Landroidx/transition/x;->D:I

    return-void
.end method

.method public static L(Landroidx/transition/o;)V
    .registers 4

    iget-object v0, p0, Landroidx/transition/o;->b:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    iget-object p0, p0, Landroidx/transition/o;->a:Ljava/util/HashMap;

    const-string v2, "android:visibility:visibility"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "android:visibility:parent"

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x2

    new-array v1, v1, [I

    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    const-string v0, "android:visibility:screenLocation"

    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static M(Landroidx/transition/o;Landroidx/transition/o;)Landroidx/transition/x$c;
    .registers 10

    new-instance v0, Landroidx/transition/x$c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    iput-boolean v1, v0, Landroidx/transition/x$c;->a:Z

    iput-boolean v1, v0, Landroidx/transition/x$c;->b:Z

    const/4 v2, 0x0

    const/4 v3, -0x1

    const-string v4, "android:visibility:parent"

    const-string v5, "android:visibility:visibility"

    if-eqz p0, :cond_2f

    iget-object v6, p0, Landroidx/transition/o;->a:Ljava/util/HashMap;

    invoke-virtual {v6, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2f

    invoke-virtual {v6, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    iput v7, v0, Landroidx/transition/x$c;->c:I

    invoke-virtual {v6, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup;

    iput-object v6, v0, Landroidx/transition/x$c;->e:Landroid/view/ViewGroup;

    goto :goto_33

    :cond_2f
    iput v3, v0, Landroidx/transition/x$c;->c:I

    iput-object v2, v0, Landroidx/transition/x$c;->e:Landroid/view/ViewGroup;

    :goto_33
    if-eqz p1, :cond_52

    iget-object v6, p1, Landroidx/transition/o;->a:Ljava/util/HashMap;

    invoke-virtual {v6, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_52

    invoke-virtual {v6, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, v0, Landroidx/transition/x$c;->d:I

    invoke-virtual {v6, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    iput-object v2, v0, Landroidx/transition/x$c;->f:Landroid/view/ViewGroup;

    goto :goto_56

    :cond_52
    iput v3, v0, Landroidx/transition/x$c;->d:I

    iput-object v2, v0, Landroidx/transition/x$c;->f:Landroid/view/ViewGroup;

    :goto_56
    const/4 v2, 0x1

    if-eqz p0, :cond_8a

    if-eqz p1, :cond_8a

    iget p0, v0, Landroidx/transition/x$c;->c:I

    iget p1, v0, Landroidx/transition/x$c;->d:I

    if-ne p0, p1, :cond_68

    iget-object v3, v0, Landroidx/transition/x$c;->e:Landroid/view/ViewGroup;

    iget-object v4, v0, Landroidx/transition/x$c;->f:Landroid/view/ViewGroup;

    if-ne v3, v4, :cond_68

    goto :goto_9f

    :cond_68
    if-eq p0, p1, :cond_78

    if-nez p0, :cond_71

    iput-boolean v1, v0, Landroidx/transition/x$c;->b:Z

    iput-boolean v2, v0, Landroidx/transition/x$c;->a:Z

    return-object v0

    :cond_71
    if-nez p1, :cond_9f

    iput-boolean v2, v0, Landroidx/transition/x$c;->b:Z

    iput-boolean v2, v0, Landroidx/transition/x$c;->a:Z

    return-object v0

    :cond_78
    iget-object p0, v0, Landroidx/transition/x$c;->f:Landroid/view/ViewGroup;

    if-nez p0, :cond_81

    iput-boolean v1, v0, Landroidx/transition/x$c;->b:Z

    iput-boolean v2, v0, Landroidx/transition/x$c;->a:Z

    return-object v0

    :cond_81
    iget-object p0, v0, Landroidx/transition/x$c;->e:Landroid/view/ViewGroup;

    if-nez p0, :cond_9f

    iput-boolean v2, v0, Landroidx/transition/x$c;->b:Z

    iput-boolean v2, v0, Landroidx/transition/x$c;->a:Z

    return-object v0

    :cond_8a
    if-nez p0, :cond_95

    iget p0, v0, Landroidx/transition/x$c;->d:I

    if-nez p0, :cond_95

    iput-boolean v2, v0, Landroidx/transition/x$c;->b:Z

    iput-boolean v2, v0, Landroidx/transition/x$c;->a:Z

    return-object v0

    :cond_95
    if-nez p1, :cond_9f

    iget p0, v0, Landroidx/transition/x$c;->c:I

    if-nez p0, :cond_9f

    iput-boolean v1, v0, Landroidx/transition/x$c;->b:Z

    iput-boolean v2, v0, Landroidx/transition/x$c;->a:Z

    :cond_9f
    :goto_9f
    return-object v0
.end method


# virtual methods
.method public final d(Landroidx/transition/o;)V
    .registers 2

    invoke-static {p1}, Landroidx/transition/x;->L(Landroidx/transition/o;)V

    return-void
.end method

.method public final k(Landroid/view/ViewGroup;Landroidx/transition/o;Landroidx/transition/o;)Landroid/animation/Animator;
    .registers 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    invoke-static/range {p2 .. p3}, Landroidx/transition/x;->M(Landroidx/transition/o;Landroidx/transition/o;)Landroidx/transition/x$c;

    move-result-object v4

    iget-boolean v5, v4, Landroidx/transition/x$c;->a:Z

    if-eqz v5, :cond_19

    iget-object v5, v4, Landroidx/transition/x$c;->e:Landroid/view/ViewGroup;

    if-nez v5, :cond_1e

    iget-object v5, v4, Landroidx/transition/x$c;->f:Landroid/view/ViewGroup;

    if-eqz v5, :cond_19

    goto :goto_1e

    :cond_19
    :goto_19
    move-object v3, v0

    const/16 v16, 0x0

    goto/16 :goto_2e9

    :cond_1e
    :goto_1e
    iget-boolean v5, v4, Landroidx/transition/x$c;->b:Z

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v5, :cond_5b

    iget v1, v0, Landroidx/transition/x;->D:I

    and-int/2addr v1, v9

    if-ne v1, v9, :cond_19

    if-nez v3, :cond_2f

    goto :goto_19

    :cond_2f
    iget-object v1, v3, Landroidx/transition/o;->b:Landroid/view/View;

    if-nez v2, :cond_4a

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-virtual {v0, v3, v10}, Landroidx/transition/g;->o(Landroid/view/View;Z)Landroidx/transition/o;

    move-result-object v4

    invoke-virtual {v0, v3, v10}, Landroidx/transition/g;->s(Landroid/view/View;Z)Landroidx/transition/o;

    move-result-object v3

    invoke-static {v4, v3}, Landroidx/transition/x;->M(Landroidx/transition/o;Landroidx/transition/o;)Landroidx/transition/x$c;

    move-result-object v3

    iget-boolean v3, v3, Landroidx/transition/x$c;->a:Z

    if-eqz v3, :cond_4a

    goto :goto_19

    :cond_4a
    move-object v3, v0

    check-cast v3, Landroidx/transition/d;

    sget-object v4, Landroidx/transition/r;->a:Landroidx/transition/t;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v8}, Landroidx/transition/d;->O(Landroidx/transition/o;F)F

    move-result v2

    invoke-virtual {v3, v1, v2, v7}, Landroidx/transition/d;->N(Landroid/view/View;FF)Landroid/animation/ObjectAnimator;

    move-result-object v1

    return-object v1

    :cond_5b
    iget v4, v4, Landroidx/transition/x$c;->d:I

    iget v5, v0, Landroidx/transition/x;->D:I

    const/4 v11, 0x2

    and-int/2addr v5, v11

    if-eq v5, v11, :cond_64

    goto :goto_19

    :cond_64
    if-nez v2, :cond_67

    goto :goto_19

    :cond_67
    iget-object v5, v2, Landroidx/transition/o;->b:Landroid/view/View;

    if-eqz v3, :cond_6e

    iget-object v12, v3, Landroidx/transition/o;->b:Landroid/view/View;

    goto :goto_6f

    :cond_6e
    const/4 v12, 0x0

    :goto_6f
    const v13, 0x7f0a0fb1

    invoke-virtual {v5, v13}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/view/View;

    if-eqz v14, :cond_85

    move/from16 v22, v4

    const/4 v6, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1

    goto/16 :goto_229

    :cond_85
    if-eqz v12, :cond_9c

    invoke-virtual {v12}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v14

    if-nez v14, :cond_8e

    goto :goto_9c

    :cond_8e
    const/4 v14, 0x4

    if-ne v4, v14, :cond_92

    goto :goto_94

    :cond_92
    if-ne v5, v12, :cond_98

    :goto_94
    move-object v14, v12

    const/4 v12, 0x0

    :goto_96
    const/4 v15, 0x0

    goto :goto_a0

    :cond_98
    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    goto :goto_a0

    :cond_9c
    :goto_9c
    if-eqz v12, :cond_98

    const/4 v14, 0x0

    goto :goto_96

    :goto_a0
    if-eqz v15, :cond_21d

    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v15

    if-nez v15, :cond_b5

    move/from16 v22, v4

    move-object v6, v14

    const/4 v9, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1

    move-object v14, v5

    goto/16 :goto_229

    :cond_b5
    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v15

    instance-of v15, v15, Landroid/view/View;

    if-eqz v15, :cond_21d

    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v15

    check-cast v15, Landroid/view/View;

    const/16 v16, 0x0

    invoke-virtual {v0, v15, v9}, Landroidx/transition/g;->s(Landroid/view/View;Z)Landroidx/transition/o;

    move-result-object v6

    const/16 v17, 0x0

    invoke-virtual {v0, v15, v9}, Landroidx/transition/g;->o(Landroid/view/View;Z)Landroidx/transition/o;

    move-result-object v10

    invoke-static {v6, v10}, Landroidx/transition/x;->M(Landroidx/transition/o;Landroidx/transition/o;)Landroidx/transition/x$c;

    move-result-object v6

    iget-boolean v6, v6, Landroidx/transition/x$c;->a:Z

    if-nez v6, :cond_206

    sget-boolean v6, Landroidx/transition/n;->a:Z

    new-instance v6, Landroid/graphics/Matrix;

    invoke-direct {v6}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v15}, Landroid/view/View;->getScrollX()I

    move-result v10

    neg-int v10, v10

    int-to-float v10, v10

    invoke-virtual {v15}, Landroid/view/View;->getScrollY()I

    move-result v12

    neg-int v12, v12

    int-to-float v12, v12

    invoke-virtual {v6, v10, v12}, Landroid/graphics/Matrix;->setTranslate(FF)V

    sget-object v10, Landroidx/transition/r;->a:Landroidx/transition/t;

    invoke-virtual {v10, v5, v6}, Landroidx/transition/t;->e(Landroid/view/View;Landroid/graphics/Matrix;)V

    invoke-virtual {v10, v1, v6}, Landroidx/transition/t;->f(Landroid/view/View;Landroid/graphics/Matrix;)V

    new-instance v10, Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v15

    int-to-float v15, v15

    invoke-direct {v10, v8, v8, v12, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v6, v10}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    iget v12, v10, Landroid/graphics/RectF;->left:F

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    iget v15, v10, Landroid/graphics/RectF;->top:F

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    const/16 v18, 0x1

    iget v9, v10, Landroid/graphics/RectF;->right:F

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    iget v13, v10, Landroid/graphics/RectF;->bottom:F

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    new-instance v8, Landroid/widget/ImageView;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v8, v11}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v11, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {v5}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v11

    if-eqz v1, :cond_13e

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v19

    if-eqz v19, :cond_13e

    const/16 v19, 0x1

    goto :goto_140

    :cond_13e
    const/16 v19, 0x0

    :goto_140
    if-nez v11, :cond_169

    if-nez v19, :cond_14c

    move/from16 v22, v4

    move-object/from16 v21, v14

    move-object/from16 v0, v16

    goto/16 :goto_1e8

    :cond_14c
    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v19

    move-object/from16 v7, v19

    check-cast v7, Landroid/view/ViewGroup;

    invoke-virtual {v7, v5}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v19

    move-object/from16 v20, v7

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/view/ViewGroupOverlay;->add(Landroid/view/View;)V

    move/from16 v7, v19

    move/from16 v19, v11

    move v11, v7

    move-object/from16 v7, v20

    goto :goto_16e

    :cond_169
    move/from16 v19, v11

    move-object/from16 v7, v16

    const/4 v11, 0x0

    :goto_16e
    invoke-virtual {v10}, Landroid/graphics/RectF;->width()F

    move-result v20

    move-object/from16 v21, v14

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-virtual {v10}, Landroid/graphics/RectF;->height()F

    move-result v20

    move/from16 v22, v4

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v4

    if-lez v14, :cond_1da

    if-lez v4, :cond_1da

    mul-int v0, v14, v4

    int-to-float v0, v0

    const/high16 v20, 0x49800000    # 1048576.0f

    div-float v0, v20, v0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    int-to-float v3, v14

    mul-float v3, v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-float v4, v4

    mul-float v4, v4, v0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iget v14, v10, Landroid/graphics/RectF;->left:F

    neg-float v14, v14

    iget v10, v10, Landroid/graphics/RectF;->top:F

    neg-float v10, v10

    invoke-virtual {v6, v14, v10}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    invoke-virtual {v6, v0, v0}, Landroid/graphics/Matrix;->postScale(FF)Z

    sget-boolean v0, Landroidx/transition/n;->a:Z

    if-eqz v0, :cond_1c8

    new-instance v0, Landroid/graphics/Picture;

    invoke-direct {v0}, Landroid/graphics/Picture;-><init>()V

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Picture;->beginRecording(II)Landroid/graphics/Canvas;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    invoke-virtual {v5, v3}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {v0}, Landroid/graphics/Picture;->endRecording()V

    invoke-static {v0}, Landroidx/transition/n$a;->a(Landroid/graphics/Picture;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_1dc

    :cond_1c8
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v4, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v6}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    invoke-virtual {v5, v3}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    goto :goto_1dc

    :cond_1da
    move-object/from16 v0, v16

    :goto_1dc
    if-nez v19, :cond_1e8

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V

    invoke-virtual {v7, v5, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    :cond_1e8
    :goto_1e8
    if-eqz v0, :cond_1ed

    invoke-virtual {v8, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_1ed
    sub-int v0, v9, v12

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v0, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    sub-int v4, v13, v15

    invoke-static {v4, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    invoke-virtual {v8, v0, v3}, Landroid/view/View;->measure(II)V

    invoke-virtual {v8, v12, v15, v9, v13}, Landroid/view/View;->layout(IIII)V

    move-object v14, v8

    :goto_202
    move-object/from16 v6, v21

    const/4 v9, 0x0

    goto :goto_229

    :cond_206
    move/from16 v22, v4

    move-object/from16 v21, v14

    const/16 v18, 0x1

    invoke-virtual {v15}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {v15}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-nez v3, :cond_227

    const/4 v3, -0x1

    if-eq v0, v3, :cond_227

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    goto :goto_227

    :cond_21d
    move/from16 v22, v4

    move-object/from16 v21, v14

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1

    :cond_227
    :goto_227
    move-object v14, v12

    goto :goto_202

    :goto_229
    if-eqz v14, :cond_2a7

    if-nez v9, :cond_25e

    iget-object v0, v2, Landroidx/transition/o;->a:Ljava/util/HashMap;

    const-string v3, "android:visibility:screenLocation"

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    aget v3, v0, v17

    aget v0, v0, v18

    const/4 v4, 0x2

    new-array v4, v4, [I

    invoke-virtual {v1, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    aget v6, v4, v17

    sub-int/2addr v3, v6

    invoke-virtual {v14}, Landroid/view/View;->getLeft()I

    move-result v6

    sub-int/2addr v3, v6

    invoke-virtual {v14, v3}, Landroid/view/View;->offsetLeftAndRight(I)V

    aget v3, v4, v18

    sub-int/2addr v0, v3

    invoke-virtual {v14}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int/2addr v0, v3

    invoke-virtual {v14, v0}, Landroid/view/View;->offsetTopAndBottom(I)V

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    invoke-virtual {v0, v14}, Landroid/view/ViewGroupOverlay;->add(Landroid/view/View;)V

    :cond_25e
    move-object/from16 v0, p0

    check-cast v0, Landroidx/transition/d;

    sget-object v3, Landroidx/transition/r;->a:Landroidx/transition/t;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v2, v4}, Landroidx/transition/d;->O(Landroidx/transition/o;F)F

    move-result v2

    const/4 v6, 0x0

    invoke-virtual {v0, v14, v2, v6}, Landroidx/transition/d;->N(Landroid/view/View;FF)Landroid/animation/ObjectAnimator;

    move-result-object v0

    if-nez v0, :cond_27d

    move-object/from16 v7, p3

    invoke-static {v7, v4}, Landroidx/transition/d;->O(Landroidx/transition/o;F)F

    move-result v2

    invoke-virtual {v3, v14, v2}, Landroidx/transition/s;->c(Landroid/view/View;F)V

    :cond_27d
    if-nez v9, :cond_2a4

    if-nez v0, :cond_289

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v1

    invoke-virtual {v1, v14}, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V

    return-object v0

    :cond_289
    const v2, 0x7f0a0fb1

    invoke-virtual {v5, v2, v14}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    new-instance v2, Landroidx/transition/x$b;

    move-object/from16 v3, p0

    invoke-direct {v2, v3, v1, v14, v5}, Landroidx/transition/x$b;-><init>(Landroidx/transition/x;Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v0, v2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0, v2}, Landroid/animation/Animator;->addPauseListener(Landroid/animation/Animator$AnimatorPauseListener;)V

    invoke-virtual {v3}, Landroidx/transition/g;->p()Landroidx/transition/g;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroidx/transition/g;->a(Landroidx/transition/g$f;)V

    return-object v0

    :cond_2a4
    move-object/from16 v3, p0

    return-object v0

    :cond_2a7
    move-object/from16 v3, p0

    move-object/from16 v7, p3

    if-eqz v6, :cond_2e9

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v6, v1}, Landroidx/transition/r;->b(Landroid/view/View;I)V

    move-object v1, v3

    check-cast v1, Landroidx/transition/d;

    sget-object v4, Landroidx/transition/r;->a:Landroidx/transition/t;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v2, v5}, Landroidx/transition/d;->O(Landroidx/transition/o;F)F

    move-result v2

    const/4 v8, 0x0

    invoke-virtual {v1, v6, v2, v8}, Landroidx/transition/d;->N(Landroid/view/View;FF)Landroid/animation/ObjectAnimator;

    move-result-object v1

    if-nez v1, :cond_2d1

    invoke-static {v7, v5}, Landroidx/transition/d;->O(Landroidx/transition/o;F)F

    move-result v2

    invoke-virtual {v4, v6, v2}, Landroidx/transition/s;->c(Landroid/view/View;F)V

    :cond_2d1
    if-eqz v1, :cond_2e5

    new-instance v0, Landroidx/transition/x$a;

    move/from16 v2, v22

    invoke-direct {v0, v2, v6}, Landroidx/transition/x$a;-><init>(ILandroid/view/View;)V

    invoke-virtual {v1, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v3}, Landroidx/transition/g;->p()Landroidx/transition/g;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroidx/transition/g;->a(Landroidx/transition/g$f;)V

    return-object v1

    :cond_2e5
    invoke-static {v6, v0}, Landroidx/transition/r;->b(Landroid/view/View;I)V

    return-object v1

    :cond_2e9
    :goto_2e9
    return-object v16
.end method

.method public final r()[Ljava/lang/String;
    .registers 2

    sget-object v0, Landroidx/transition/x;->E:[Ljava/lang/String;

    return-object v0
.end method

.method public final u(Landroidx/transition/o;Landroidx/transition/o;)Z
    .registers 6

    if-nez p1, :cond_5

    if-nez p2, :cond_5

    goto :goto_2c

    :cond_5
    if-eqz p1, :cond_1a

    if-eqz p2, :cond_1a

    iget-object v0, p2, Landroidx/transition/o;->a:Ljava/util/HashMap;

    const-string v1, "android:visibility:visibility"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    iget-object v2, p1, Landroidx/transition/o;->a:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eq v0, v1, :cond_1a

    goto :goto_2c

    :cond_1a
    invoke-static {p1, p2}, Landroidx/transition/x;->M(Landroidx/transition/o;Landroidx/transition/o;)Landroidx/transition/x$c;

    move-result-object p1

    iget-boolean p2, p1, Landroidx/transition/x$c;->a:Z

    if-eqz p2, :cond_2c

    iget p2, p1, Landroidx/transition/x$c;->c:I

    if-eqz p2, :cond_2a

    iget p1, p1, Landroidx/transition/x$c;->d:I

    if-nez p1, :cond_2c

    :cond_2a
    const/4 p1, 0x1

    return p1

    :cond_2c
    :goto_2c
    const/4 p1, 0x0

    return p1
.end method

###### Class androidx.transition.x.a (androidx.transition.x$a)
.class public final Landroidx/transition/x$a;
.super Landroid/animation/AnimatorListenerAdapter;

# interfaces
.implements Landroidx/transition/g$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/view/View;

.field public final b:I

.field public final c:Landroid/view/ViewGroup;

.field public final d:Z

.field public e:Z

.field public f:Z


# direct methods
.method public constructor <init>(ILandroid/view/View;)V
    .registers 4

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/transition/x$a;->f:Z

    iput-object p2, p0, Landroidx/transition/x$a;->a:Landroid/view/View;

    iput p1, p0, Landroidx/transition/x$a;->b:I

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Landroidx/transition/x$a;->c:Landroid/view/ViewGroup;

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/transition/x$a;->d:Z

    invoke-virtual {p0, p1}, Landroidx/transition/x$a;->h(Z)V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/transition/x$a;->h(Z)V

    iget-boolean v0, p0, Landroidx/transition/x$a;->f:Z

    if-nez v0, :cond_f

    iget-object v0, p0, Landroidx/transition/x$a;->a:Landroid/view/View;

    iget v1, p0, Landroidx/transition/x$a;->b:I

    invoke-static {v0, v1}, Landroidx/transition/r;->b(Landroid/view/View;I)V

    :cond_f
    return-void
.end method

.method public final b(Landroidx/transition/g;)V
    .registers 2

    return-void
.end method

.method public final c(Landroidx/transition/g;)V
    .registers 2

    invoke-virtual {p1, p0}, Landroidx/transition/g;->z(Landroidx/transition/g$f;)Landroidx/transition/g;

    return-void
.end method

.method public final d()V
    .registers 3

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroidx/transition/x$a;->h(Z)V

    iget-boolean v0, p0, Landroidx/transition/x$a;->f:Z

    if-nez v0, :cond_e

    iget-object v0, p0, Landroidx/transition/x$a;->a:Landroid/view/View;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroidx/transition/r;->b(Landroid/view/View;I)V

    :cond_e
    return-void
.end method

.method public final e(Landroidx/transition/g;)V
    .registers 2

    const/4 p0, 0x0

    throw p0
.end method

.method public final f(Landroidx/transition/g;)V
    .registers 2

    invoke-virtual {p1, p0}, Landroidx/transition/g;->z(Landroidx/transition/g$f;)Landroidx/transition/g;

    return-void
.end method

.method public final g(Landroidx/transition/g;)V
    .registers 2

    return-void
.end method

.method public final h(Z)V
    .registers 3

    iget-boolean v0, p0, Landroidx/transition/x$a;->d:Z

    if-eqz v0, :cond_11

    iget-boolean v0, p0, Landroidx/transition/x$a;->e:Z

    if-eq v0, p1, :cond_11

    iget-object v0, p0, Landroidx/transition/x$a;->c:Landroid/view/ViewGroup;

    if-eqz v0, :cond_11

    iput-boolean p1, p0, Landroidx/transition/x$a;->e:Z

    invoke-static {v0, p1}, Landroidx/transition/q;->a(Landroid/view/ViewGroup;Z)V

    :cond_11
    return-void
.end method

.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .registers 2

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/transition/x$a;->f:Z

    return-void
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    iget-boolean p1, p0, Landroidx/transition/x$a;->f:Z

    if-nez p1, :cond_12

    iget-object p1, p0, Landroidx/transition/x$a;->a:Landroid/view/View;

    iget v0, p0, Landroidx/transition/x$a;->b:I

    invoke-static {p1, v0}, Landroidx/transition/r;->b(Landroid/view/View;I)V

    iget-object p1, p0, Landroidx/transition/x$a;->c:Landroid/view/ViewGroup;

    if-eqz p1, :cond_12

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    :cond_12
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/transition/x$a;->h(Z)V

    return-void
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;Z)V
    .registers 3

    if-nez p2, :cond_18

    iget-boolean p1, p0, Landroidx/transition/x$a;->f:Z

    if-nez p1, :cond_14

    iget-object p1, p0, Landroidx/transition/x$a;->a:Landroid/view/View;

    iget p2, p0, Landroidx/transition/x$a;->b:I

    invoke-static {p1, p2}, Landroidx/transition/r;->b(Landroid/view/View;I)V

    iget-object p1, p0, Landroidx/transition/x$a;->c:Landroid/view/ViewGroup;

    if-eqz p1, :cond_14

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    :cond_14
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/transition/x$a;->h(Z)V

    :cond_18
    return-void
.end method

.method public final onAnimationRepeat(Landroid/animation/Animator;)V
    .registers 2

    return-void
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .registers 2

    return-void
.end method

.method public final onAnimationStart(Landroid/animation/Animator;Z)V
    .registers 3

    if-eqz p2, :cond_f

    iget-object p1, p0, Landroidx/transition/x$a;->a:Landroid/view/View;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Landroidx/transition/r;->b(Landroid/view/View;I)V

    iget-object p1, p0, Landroidx/transition/x$a;->c:Landroid/view/ViewGroup;

    if-eqz p1, :cond_f

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    :cond_f
    return-void
.end method

###### Class androidx.transition.x.b (androidx.transition.x$b)
.class public final Landroidx/transition/x$b;
.super Landroid/animation/AnimatorListenerAdapter;

# interfaces
.implements Landroidx/transition/g$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final a:Landroid/view/ViewGroup;

.field public final b:Landroid/view/View;

.field public final c:Landroid/view/View;

.field public d:Z

.field public final synthetic e:Landroidx/transition/x;


# direct methods
.method public constructor <init>(Landroidx/transition/x;Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/View;)V
    .registers 5

    iput-object p1, p0, Landroidx/transition/x$b;->e:Landroidx/transition/x;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/transition/x$b;->d:Z

    iput-object p2, p0, Landroidx/transition/x$b;->a:Landroid/view/ViewGroup;

    iput-object p3, p0, Landroidx/transition/x$b;->b:Landroid/view/View;

    iput-object p4, p0, Landroidx/transition/x$b;->c:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 1

    return-void
.end method

.method public final b(Landroidx/transition/g;)V
    .registers 2

    return-void
.end method

.method public final c(Landroidx/transition/g;)V
    .registers 2

    invoke-virtual {p1, p0}, Landroidx/transition/g;->z(Landroidx/transition/g$f;)Landroidx/transition/g;

    return-void
.end method

.method public final d()V
    .registers 1

    return-void
.end method

.method public final e(Landroidx/transition/g;)V
    .registers 2

    const/4 p0, 0x0

    throw p0
.end method

.method public final f(Landroidx/transition/g;)V
    .registers 2

    invoke-virtual {p1, p0}, Landroidx/transition/g;->z(Landroidx/transition/g$f;)Landroidx/transition/g;

    return-void
.end method

.method public final g(Landroidx/transition/g;)V
    .registers 2

    iget-boolean p1, p0, Landroidx/transition/x$b;->d:Z

    if-eqz p1, :cond_7

    invoke-virtual {p0}, Landroidx/transition/x$b;->h()V

    :cond_7
    return-void
.end method

.method public final h()V
    .registers 4

    const v0, 0x7f0a0fb1

    const/4 v1, 0x0

    iget-object v2, p0, Landroidx/transition/x$b;->c:Landroid/view/View;

    invoke-virtual {v2, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    iget-object v0, p0, Landroidx/transition/x$b;->a:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    iget-object v1, p0, Landroidx/transition/x$b;->b:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/transition/x$b;->d:Z

    return-void
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .registers 2

    invoke-virtual {p0}, Landroidx/transition/x$b;->h()V

    return-void
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;Z)V
    .registers 3

    if-nez p2, :cond_5

    invoke-virtual {p0}, Landroidx/transition/x$b;->h()V

    :cond_5
    return-void
.end method

.method public final onAnimationPause(Landroid/animation/Animator;)V
    .registers 3

    iget-object p1, p0, Landroidx/transition/x$b;->a:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object p1

    iget-object v0, p0, Landroidx/transition/x$b;->b:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V

    return-void
.end method

.method public final onAnimationResume(Landroid/animation/Animator;)V
    .registers 3

    iget-object p1, p0, Landroidx/transition/x$b;->b:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_12

    iget-object v0, p0, Landroidx/transition/x$b;->a:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/ViewGroupOverlay;->add(Landroid/view/View;)V

    return-void

    :cond_12
    iget-object p1, p0, Landroidx/transition/x$b;->e:Landroidx/transition/x;

    invoke-virtual {p1}, Landroidx/transition/g;->cancel()V

    return-void
.end method

.method public final onAnimationStart(Landroid/animation/Animator;Z)V
    .registers 4

    if-eqz p2, :cond_18

    iget-object p1, p0, Landroidx/transition/x$b;->c:Landroid/view/View;

    const p2, 0x7f0a0fb1

    iget-object v0, p0, Landroidx/transition/x$b;->b:Landroid/view/View;

    invoke-virtual {p1, p2, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    iget-object p1, p0, Landroidx/transition/x$b;->a:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewGroupOverlay;->add(Landroid/view/View;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/transition/x$b;->d:Z

    :cond_18
    return-void
.end method

###### Class androidx.transition.x.c (androidx.transition.x$c)
.class public final Landroidx/transition/x$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public a:Z

.field public b:Z

.field public c:I

.field public d:I

.field public e:Landroid/view/ViewGroup;

.field public f:Landroid/view/ViewGroup;
