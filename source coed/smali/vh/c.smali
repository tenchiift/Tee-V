###### Class vh.c (vh.c)
.class public final Lvh/c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# instance fields
.field public final synthetic a:Landroid/view/View;

.field public final synthetic b:Z

.field public final synthetic c:Z

.field public final synthetic d:J


# direct methods
.method public constructor <init>(Landroid/view/View;ZZJ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/c;->a:Landroid/view/View;

    iput-boolean p2, p0, Lvh/c;->b:Z

    iput-boolean p3, p0, Lvh/c;->c:Z

    iput-wide p4, p0, Lvh/c;->d:J

    return-void
.end method


# virtual methods
.method public final onGlobalLayout()V
    .registers 12

    iget-object v0, p0, Lvh/c;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget-boolean v7, p0, Lvh/c;->b:Z

    if-eqz v7, :cond_29

    sget-object v7, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v8

    int-to-float v8, v8

    new-array v9, v4, [F

    aput v8, v9, v3

    aput v6, v9, v2

    invoke-static {v0, v7, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v7

    goto :goto_2a

    :cond_29
    move-object v7, v5

    :goto_2a
    iget-boolean v8, p0, Lvh/c;->c:Z

    if-eqz v8, :cond_41

    sget-object v8, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v9

    int-to-float v9, v9

    neg-float v9, v9

    new-array v10, v4, [F

    aput v9, v10, v3

    aput v6, v10, v2

    invoke-static {v0, v8, v10}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    goto :goto_42

    :cond_41
    move-object v0, v5

    :goto_42
    const/4 v6, 0x4

    new-array v6, v6, [Landroid/animation/ObjectAnimator;

    aput-object v5, v6, v3

    aput-object v5, v6, v2

    aput-object v7, v6, v4

    const/4 v2, 0x3

    aput-object v0, v6, v2

    invoke-static {v6}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/animation/AnimatorSet;->playTogether(Ljava/util/Collection;)V

    iget-wide v2, p0, Lvh/c;->d:J

    invoke-virtual {v1, v2, v3}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    new-instance v0, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v0}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method
