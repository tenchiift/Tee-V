###### Class ya.b (ya.b)
.class public final Lya/b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic a:Lcom/ramotion/fluidslider/FluidSlider;

.field public final synthetic b:F


# direct methods
.method public constructor <init>(Lcom/ramotion/fluidslider/FluidSlider;F)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lya/b;->a:Lcom/ramotion/fluidslider/FluidSlider;

    iput p2, p0, Lya/b;->b:F

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 6

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_23

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, p0, Lya/b;->a:Lcom/ramotion/fluidslider/FluidSlider;

    iget-object v1, v0, Lcom/ramotion/fluidslider/FluidSlider;->o:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    invoke-virtual {v1, v2, p1}, Landroid/graphics/RectF;->offsetTo(FF)V

    iget-object v1, v0, Lcom/ramotion/fluidslider/FluidSlider;->r:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget v3, p0, Lya/b;->b:F

    add-float/2addr p1, v3

    invoke-virtual {v1, v2, p1}, Landroid/graphics/RectF;->offsetTo(FF)V

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    return-void

    :cond_23
    new-instance p1, Lcc/p;

    const-string v0, "null cannot be cast to non-null type kotlin.Float"

    invoke-direct {p1, v0}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
