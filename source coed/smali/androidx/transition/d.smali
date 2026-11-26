###### Class androidx.transition.d (androidx.transition.d)
.class public final Landroidx/transition/d;
.super Landroidx/transition/x;


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Landroidx/transition/x;-><init>()V

    iput p1, p0, Landroidx/transition/x;->D:I

    return-void
.end method

.method public static O(Landroidx/transition/o;F)F
    .registers 3

    if-eqz p0, :cond_13

    iget-object p0, p0, Landroidx/transition/o;->a:Ljava/util/HashMap;

    const-string v0, "android:fade:transitionAlpha"

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    if-eqz p0, :cond_13

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0

    :cond_13
    return p1
.end method


# virtual methods
.method public final N(Landroid/view/View;FF)Landroid/animation/ObjectAnimator;
    .registers 6

    cmpl-float v0, p2, p3

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return-object p1

    :cond_6
    sget-object v0, Landroidx/transition/r;->a:Landroidx/transition/t;

    invoke-virtual {v0, p1, p2}, Landroidx/transition/s;->c(Landroid/view/View;F)V

    sget-object p2, Landroidx/transition/r;->b:Landroidx/transition/r$a;

    const/4 v0, 0x1

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p3, v0, v1

    invoke-static {p1, p2, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p2

    new-instance p3, Landroidx/transition/d$a;

    invoke-direct {p3, p1}, Landroidx/transition/d$a;-><init>(Landroid/view/View;)V

    invoke-virtual {p2, p3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {p0}, Landroidx/transition/g;->p()Landroidx/transition/g;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroidx/transition/g;->a(Landroidx/transition/g$f;)V

    return-object p2
.end method

.method public final g(Landroidx/transition/o;)V
    .registers 4

    invoke-static {p1}, Landroidx/transition/x;->L(Landroidx/transition/o;)V

    iget-object v0, p1, Landroidx/transition/o;->b:Landroid/view/View;

    const v1, 0x7f0a126a

    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    if-nez v1, :cond_26

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_21

    sget-object v1, Landroidx/transition/r;->a:Landroidx/transition/t;

    invoke-virtual {v1, v0}, Landroidx/transition/s;->a(Landroid/view/View;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    goto :goto_26

    :cond_21
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    :cond_26
    :goto_26
    iget-object p1, p1, Landroidx/transition/o;->a:Ljava/util/HashMap;

    const-string v0, "android:fade:transitionAlpha"

    invoke-virtual {p1, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class androidx.transition.d.a (androidx.transition.d$a)
.class public final Landroidx/transition/d$a;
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

.field public b:Z


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/transition/d$a;->b:Z

    iput-object p1, p0, Landroidx/transition/d$a;->a:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    iget-object v0, p0, Landroidx/transition/d$a;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_f

    sget-object v1, Landroidx/transition/r;->a:Landroidx/transition/t;

    invoke-virtual {v1, v0}, Landroidx/transition/s;->a(Landroid/view/View;)F

    move-result v1

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    const v2, 0x7f0a126a

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    return-void
.end method

.method public final b(Landroidx/transition/g;)V
    .registers 2

    return-void
.end method

.method public final c(Landroidx/transition/g;)V
    .registers 2

    return-void
.end method

.method public final d()V
    .registers 4

    const v0, 0x7f0a126a

    const/4 v1, 0x0

    iget-object v2, p0, Landroidx/transition/d$a;->a:Landroid/view/View;

    invoke-virtual {v2, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    return-void
.end method

.method public final e(Landroidx/transition/g;)V
    .registers 2

    const/4 p0, 0x0

    throw p0
.end method

.method public final f(Landroidx/transition/g;)V
    .registers 2

    const/4 p0, 0x0

    throw p0
.end method

.method public final g(Landroidx/transition/g;)V
    .registers 2

    return-void
.end method

.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .registers 4

    const/high16 p1, 0x3f800000    # 1.0f

    sget-object v0, Landroidx/transition/r;->a:Landroidx/transition/t;

    iget-object v1, p0, Landroidx/transition/d$a;->a:Landroid/view/View;

    invoke-virtual {v0, v1, p1}, Landroidx/transition/s;->c(Landroid/view/View;F)V

    return-void
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroidx/transition/d$a;->onAnimationEnd(Landroid/animation/Animator;Z)V

    return-void
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;Z)V
    .registers 5

    iget-boolean p1, p0, Landroidx/transition/d$a;->b:Z

    iget-object v0, p0, Landroidx/transition/d$a;->a:Landroid/view/View;

    if-eqz p1, :cond_b

    const/4 p1, 0x0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_b
    if-nez p2, :cond_17

    sget-object p1, Landroidx/transition/r;->a:Landroidx/transition/t;

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0, p2}, Landroidx/transition/s;->c(Landroid/view/View;F)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_17
    return-void
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .registers 4

    iget-object p1, p0, Landroidx/transition/d$a;->a:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->hasOverlappingRendering()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {p1}, Landroid/view/View;->getLayerType()I

    move-result v0

    if-nez v0, :cond_16

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/transition/d$a;->b:Z

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_16
    return-void
.end method
