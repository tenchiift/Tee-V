###### Class q8.j (q8.j)
.class public final Lq8/j;
.super Ljava/lang/Object;

# interfaces
.implements Lu0/d;


# instance fields
.field public final synthetic a:Lcom/google/android/material/behavior/SwipeDismissBehavior;


# direct methods
.method public constructor <init>(Lcom/google/android/material/behavior/SwipeDismissBehavior;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq8/j;->a:Lcom/google/android/material/behavior/SwipeDismissBehavior;

    return-void
.end method


# virtual methods
.method public final b(Landroid/view/View;)Z
    .registers 6

    iget-object v0, p0, Lq8/j;->a:Lcom/google/android/material/behavior/SwipeDismissBehavior;

    invoke-virtual {v0, p1}, Lcom/google/android/material/behavior/SwipeDismissBehavior;->s(Landroid/view/View;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_34

    invoke-virtual {p1}, Landroid/view/View;->getLayoutDirection()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_11

    const/4 v2, 0x1

    :cond_11
    iget v1, v0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->e:I

    if-nez v1, :cond_17

    if-nez v2, :cond_1b

    :cond_17
    if-ne v1, v3, :cond_21

    if-nez v2, :cond_21

    :cond_1b
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    neg-int v1, v1

    goto :goto_25

    :cond_21
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    :goto_25
    invoke-static {v1, p1}, Lt0/i0;->k(ILandroid/view/View;)V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, v0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->b:Lcom/google/android/material/snackbar/e;

    if-eqz v0, :cond_33

    invoke-virtual {v0, p1}, Lcom/google/android/material/snackbar/e;->a(Landroid/view/View;)V

    :cond_33
    return v3

    :cond_34
    return v2
.end method
