###### Class h9.e (h9.e)
.class public abstract Lh9/e;
.super Landroid/graphics/drawable/Drawable;

# interfaces
.implements Landroid/graphics/drawable/Animatable;


# static fields
.field public static final f:Lh9/e$a;


# instance fields
.field public a:Landroid/animation/ObjectAnimator;

.field public b:Landroid/animation/ObjectAnimator;

.field public c:Ljava/util/ArrayList;

.field public d:F

.field public e:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lh9/e$a;

    const-class v1, Ljava/lang/Float;

    const-string v2, "growFraction"

    invoke-direct {v0, v1, v2}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Lh9/e;->f:Lh9/e$a;

    return-void
.end method

.method public static synthetic a(Lh9/e;)V
    .registers 2

    const/4 v0, 0x0

    invoke-super {p0, v0, v0}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    return-void
.end method


# virtual methods
.method public b(Z)Z
    .registers 8

    iget-object v0, p0, Lh9/e;->a:Landroid/animation/ObjectAnimator;

    const/4 v1, 0x2

    const-wide/16 v2, 0x1f4

    sget-object v4, Lh9/e;->f:Lh9/e$a;

    if-nez v0, :cond_3b

    new-array v0, v1, [F

    fill-array-data v0, :array_b2

    invoke-static {p0, v4, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Lh9/e;->a:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v0, p0, Lh9/e;->a:Landroid/animation/ObjectAnimator;

    sget-object v5, Lo8/a;->b:Ll1/b;

    invoke-virtual {v0, v5}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object v0, p0, Lh9/e;->a:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_31

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v5

    if-nez v5, :cond_29

    goto :goto_31

    :cond_29
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot set showAnimator while the current showAnimator is running."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_31
    :goto_31
    iput-object v0, p0, Lh9/e;->a:Landroid/animation/ObjectAnimator;

    new-instance v5, Lh9/c;

    invoke-direct {v5}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    invoke-virtual {v0, v5}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    :cond_3b
    iget-object v0, p0, Lh9/e;->b:Landroid/animation/ObjectAnimator;

    const/4 v5, 0x0

    if-nez v0, :cond_72

    new-array v0, v1, [F

    fill-array-data v0, :array_ba

    invoke-static {p0, v4, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Lh9/e;->b:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v0, p0, Lh9/e;->b:Landroid/animation/ObjectAnimator;

    sget-object v1, Lo8/a;->b:Ll1/b;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object v0, p0, Lh9/e;->b:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_68

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v1

    if-nez v1, :cond_60

    goto :goto_68

    :cond_60
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot set hideAnimator while the current hideAnimator is running."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_68
    :goto_68
    iput-object v0, p0, Lh9/e;->b:Landroid/animation/ObjectAnimator;

    new-instance v1, Lh9/d;

    invoke-direct {v1, p0, v5}, Lh9/d;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    :cond_72
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    move-result v0

    if-nez v0, :cond_7b

    if-nez p1, :cond_7b

    return v5

    :cond_7b
    if-eqz p1, :cond_80

    iget-object v0, p0, Lh9/e;->a:Landroid/animation/ObjectAnimator;

    goto :goto_82

    :cond_80
    iget-object v0, p0, Lh9/e;->b:Landroid/animation/ObjectAnimator;

    :goto_82
    if-eqz p1, :cond_87

    iget-object v1, p0, Lh9/e;->b:Landroid/animation/ObjectAnimator;

    goto :goto_89

    :cond_87
    iget-object v1, p0, Lh9/e;->a:Landroid/animation/ObjectAnimator;

    :goto_89
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_99

    new-array v2, v3, [Landroid/animation/ValueAnimator;

    aput-object v1, v2, v5

    aget-object v1, v2, v5

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_99
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_a3

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    goto :goto_ac

    :cond_a3
    new-array v1, v3, [Landroid/animation/ValueAnimator;

    aput-object v0, v1, v5

    aget-object v0, v1, v5

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    :goto_ac
    invoke-super {p0, p1, v5}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    move-result p1

    return p1

    nop

    :array_b2
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_ba
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method public final getAlpha()I
    .registers 2

    iget v0, p0, Lh9/e;->e:I

    return v0
.end method

.method public final getOpacity()I
    .registers 2

    const/4 v0, -0x3

    return v0
.end method

.method public final isRunning()Z
    .registers 2

    iget-object v0, p0, Lh9/e;->a:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_15

    :cond_a
    iget-object v0, p0, Lh9/e;->b:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x1

    return v0

    :cond_17
    :goto_17
    const/4 v0, 0x0

    return v0
.end method

.method public final setAlpha(I)V
    .registers 2

    iput p1, p0, Lh9/e;->e:I

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public final setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public final setVisible(ZZ)Z
    .registers 3

    const/4 p1, 0x0

    throw p1
.end method

.method public final start()V
    .registers 2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lh9/e;->b(Z)Z

    return-void
.end method

.method public final stop()V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lh9/e;->b(Z)Z

    return-void
.end method

###### Class h9.e.a (h9.e$a)
.class public final Lh9/e$a;
.super Landroid/util/Property;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/Property<",
        "Lh9/e;",
        "Ljava/lang/Float;",
        ">;"
    }
.end annotation


# virtual methods
.method public final get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lh9/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    throw p1
.end method

.method public final set(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    check-cast p1, Lh9/e;

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    iget v0, p1, Lh9/e;->d:F

    cmpl-float v0, v0, p2

    if-eqz v0, :cond_13

    iput p2, p1, Lh9/e;->d:F

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_13
    return-void
.end method
