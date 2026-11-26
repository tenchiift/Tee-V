###### Class g9.c (g9.c)
.class public final Lg9/c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic a:F

.field public final synthetic b:Lcom/google/android/material/navigation/NavigationBarItemView;


# direct methods
.method public constructor <init>(Lcom/google/android/material/navigation/NavigationBarItemView;F)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg9/c;->b:Lcom/google/android/material/navigation/NavigationBarItemView;

    iput p2, p0, Lg9/c;->a:F

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 4

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    sget-object v0, Lcom/google/android/material/navigation/NavigationBarItemView;->j0:[I

    iget-object v0, p0, Lg9/c;->b:Lcom/google/android/material/navigation/NavigationBarItemView;

    iget v1, p0, Lg9/c;->a:F

    invoke-virtual {v0, p1, v1}, Lcom/google/android/material/navigation/NavigationBarItemView;->d(FF)V

    return-void
.end method
