###### Class s8.a (s8.a)
.class public final Ls8/a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic a:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;


# direct methods
.method public constructor <init>(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls8/a;->a:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 5

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, p0, Ls8/a;->a:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    iget-object v0, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->i:Ll9/h;

    if-eqz v0, :cond_22

    iget-object v1, v0, Ll9/h;->b:Ll9/h$c;

    iget v2, v1, Ll9/h$c;->j:F

    cmpl-float v2, v2, p1

    if-eqz v2, :cond_22

    iput p1, v1, Ll9/h$c;->j:F

    const/4 p1, 0x1

    iput-boolean p1, v0, Ll9/h;->f:Z

    iput-boolean p1, v0, Ll9/h;->g:Z

    invoke-virtual {v0}, Ll9/h;->invalidateSelf()V

    :cond_22
    return-void
.end method
