###### Class com.huawei.openalliance.ad.ppskit.views.l (com.huawei.openalliance.ad.ppskit.views.l)
.class public Lcom/huawei/openalliance/ad/ppskit/views/l;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "ParticleAnimator"

.field private static b:I = 0x50


# instance fields
.field private c:Landroid/animation/ValueAnimator;

.field private d:Landroid/animation/AnimatorSet;

.field private e:Landroid/graphics/Bitmap;

.field private f:F

.field private g:F

.field private h:F

.field private i:F

.field private j:F

.field private k:F


# direct methods
.method public constructor <init>([[F[ILandroid/graphics/Bitmap;Landroid/view/View;)V
    .registers 15

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->e:Landroid/graphics/Bitmap;

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->j:F

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    int-to-float p3, p3

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->k:F

    sget-object p3, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    invoke-virtual {p4}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x0

    aget-object v2, p1, v1

    aget v2, v2, v1

    mul-float v0, v0, v2

    const/4 v2, 0x0

    invoke-static {v2, v0}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v0

    invoke-virtual {p4}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    aget-object v4, p1, v1

    const/4 v5, 0x1

    aget v4, v4, v5

    mul-float v3, v3, v4

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->j:F

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v4, v6

    sub-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v3}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v3

    const/4 v6, 0x2

    new-array v7, v6, [Landroid/animation/Keyframe;

    aput-object v0, v7, v1

    aput-object v3, v7, v5

    invoke-static {p3, v7}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Landroid/util/Property;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object p3

    sget-object v0, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    invoke-virtual {p4}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    aget-object v7, p1, v5

    aget v7, v7, v1

    mul-float v3, v3, v7

    invoke-static {v2, v3}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v3

    aget-object v7, p1, v5

    aget v7, v7, v5

    cmpg-float v7, v7, v2

    if-gez v7, :cond_71

    invoke-virtual {p4}, Landroid/view/View;->getHeight()I

    move-result v7

    int-to-float v7, v7

    aget-object v8, p1, v5

    aget v8, v8, v5

    mul-float v7, v7, v8

    iget v8, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->k:F

    sub-float/2addr v7, v8

    goto :goto_7c

    :cond_71
    invoke-virtual {p4}, Landroid/view/View;->getHeight()I

    move-result v7

    int-to-float v7, v7

    aget-object v8, p1, v5

    aget v8, v8, v5

    mul-float v7, v7, v8

    :goto_7c
    invoke-static {v4, v7}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v7

    new-array v8, v6, [Landroid/animation/Keyframe;

    aput-object v3, v8, v1

    aput-object v7, v8, v5

    invoke-static {v0, v8}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Landroid/util/Property;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    sget-object v3, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    aget-object v7, p1, v6

    aget v7, v7, v1

    invoke-static {v2, v7}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v7

    aget-object v8, p1, v6

    aget v8, v8, v5

    invoke-static {v4, v8}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v8

    new-array v9, v6, [Landroid/animation/Keyframe;

    aput-object v7, v9, v1

    aput-object v8, v9, v5

    invoke-static {v3, v9}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Landroid/util/Property;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v3

    sget-object v7, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    aget-object v8, p1, v6

    aget v8, v8, v1

    invoke-static {v2, v8}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v8

    aget-object p1, p1, v6

    aget p1, p1, v5

    invoke-static {v4, p1}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object p1

    new-array v9, v6, [Landroid/animation/Keyframe;

    aput-object v8, v9, v1

    aput-object p1, v9, v5

    invoke-static {v7, v9}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Landroid/util/Property;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object p1

    const/4 v7, 0x4

    new-array v7, v7, [Landroid/animation/PropertyValuesHolder;

    aput-object p3, v7, v1

    aput-object v0, v7, v5

    aput-object v3, v7, v6

    const/4 p3, 0x3

    aput-object p1, v7, p3

    invoke-static {v7}, Landroid/animation/ValueAnimator;->ofPropertyValuesHolder([Landroid/animation/PropertyValuesHolder;)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->c:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/kx;

    invoke-direct {v0, v4, v2, v4, v4}, Lcom/huawei/openalliance/ad/ppskit/kx;-><init>(FFFF)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->c:Landroid/animation/ValueAnimator;

    aget v0, p2, v5

    sget v3, Lcom/huawei/openalliance/ad/ppskit/views/l;->b:I

    add-int/2addr v0, v3

    int-to-long v7, v0

    invoke-virtual {p1, v7, v8}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->c:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/l$1;

    invoke-direct {v0, p0, p4}, Lcom/huawei/openalliance/ad/ppskit/views/l$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/l;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance p1, Landroid/animation/AnimatorSet;

    invoke-direct {p1}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->d:Landroid/animation/AnimatorSet;

    sget-object p1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    invoke-static {v2, v4}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object p4

    invoke-static {v4, v4}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v0

    new-array v2, v6, [Landroid/animation/Keyframe;

    aput-object p4, v2, v1

    aput-object v0, v2, v5

    invoke-static {p1, v2}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Landroid/util/Property;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object p1

    new-array p4, v5, [Landroid/animation/PropertyValuesHolder;

    aput-object p1, p4, v1

    invoke-static {p4}, Landroid/animation/ValueAnimator;->ofPropertyValuesHolder([Landroid/animation/PropertyValuesHolder;)Landroid/animation/ValueAnimator;

    move-result-object p4

    aget v0, p2, v1

    int-to-long v2, v0

    invoke-virtual {p4, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-array v0, v5, [Landroid/animation/PropertyValuesHolder;

    aput-object p1, v0, v1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofPropertyValuesHolder([Landroid/animation/PropertyValuesHolder;)Landroid/animation/ValueAnimator;

    move-result-object p1

    aget v0, p2, v1

    int-to-long v2, v0

    const-wide/16 v7, 0x578

    sub-long/2addr v7, v2

    aget p2, p2, v5

    int-to-long v2, p2

    sub-long/2addr v7, v2

    sget p2, Lcom/huawei/openalliance/ad/ppskit/views/l;->b:I

    int-to-long v2, p2

    sub-long/2addr v7, v2

    invoke-virtual {p1, v7, v8}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->d:Landroid/animation/AnimatorSet;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->c:Landroid/animation/ValueAnimator;

    new-array p3, p3, [Landroid/animation/Animator;

    aput-object p4, p3, v1

    aput-object v0, p3, v5

    aput-object p1, p3, v6

    invoke-virtual {p2, p3}, Landroid/animation/AnimatorSet;->playSequentially([Landroid/animation/Animator;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/l;F)F
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->f:F

    return p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/l;F)F
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->g:F

    return p1
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/l;F)F
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->h:F

    return p1
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/views/l;F)F
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->i:F

    return p1
.end method


# virtual methods
.method public a()Landroid/animation/AnimatorSet;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->d:Landroid/animation/AnimatorSet;

    return-object v0
.end method

.method public b()F
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->f:F

    return v0
.end method

.method public c()F
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->g:F

    return v0
.end method

.method public d()F
    .registers 4

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->f:F

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->j:F

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->h:F

    mul-float v1, v1, v2

    add-float/2addr v1, v0

    return v1
.end method

.method public e()F
    .registers 4

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->g:F

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->k:F

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->i:F

    mul-float v1, v1, v2

    add-float/2addr v1, v0

    return v1
.end method

.method public f()F
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->h:F

    return v0
.end method

.method public g()F
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->i:F

    return v0
.end method

.method public h()Landroid/graphics/Bitmap;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/l;->e:Landroid/graphics/Bitmap;

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.l.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.l$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/l$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/view/View;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/l;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/l;Landroid/view/View;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/l$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/l;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/l$1;->a:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/l$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/l;

    sget-object v1, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    invoke-virtual {v1}, Landroid/util/Property;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->getAnimatedValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/l;->a(Lcom/huawei/openalliance/ad/ppskit/views/l;F)F

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/l$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/l;

    sget-object v1, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    invoke-virtual {v1}, Landroid/util/Property;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->getAnimatedValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/l;->b(Lcom/huawei/openalliance/ad/ppskit/views/l;F)F

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/l$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/l;

    sget-object v1, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    invoke-virtual {v1}, Landroid/util/Property;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->getAnimatedValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/l;->c(Lcom/huawei/openalliance/ad/ppskit/views/l;F)F

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/l$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/l;

    sget-object v1, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    invoke-virtual {v1}, Landroid/util/Property;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->getAnimatedValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/l;->d(Lcom/huawei/openalliance/ad/ppskit/views/l;F)F

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/l$1;->a:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->postInvalidate()V
    :try_end_59
    .catchall {:try_start_0 .. :try_end_59} :catchall_5a

    return-void

    :catchall_5a
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "ParticleAnimator"

    const-string v1, "onAnimationUpdate: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
