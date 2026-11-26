###### Class com.google.android.gms.internal.cast.p (com.google.android.gms.internal.cast.p)
.class public final Lcom/google/android/gms/internal/cast/p;
.super Lm7/a;


# instance fields
.field public final b:Landroid/widget/ProgressBar;


# direct methods
.method public constructor <init>(Landroid/widget/ProgressBar;)V
    .registers 2

    invoke-direct {p0}, Lm7/a;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/p;->b:Landroid/widget/ProgressBar;

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 4

    iget-object v0, p0, Lm7/a;->a:Lk7/d;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/p;->b:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v2

    if-eqz v2, :cond_19

    invoke-virtual {v0}, Lk7/d;->k()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_19

    :cond_13
    const/16 v0, 0x8

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_19
    :goto_19
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final c()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/p;->b:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final d(Lj7/c;)V
    .registers 4

    invoke-super {p0, p1}, Lm7/a;->d(Lj7/c;)V

    iget-object p1, p0, Lm7/a;->a:Lk7/d;

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/p;->b:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_1c

    invoke-virtual {p1}, Lk7/d;->j()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-virtual {p1}, Lk7/d;->k()Z

    move-result p1

    if-eqz p1, :cond_16

    goto :goto_1c

    :cond_16
    const/16 p1, 0x8

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_1c
    :goto_1c
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final e()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/p;->b:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x0

    iput-object v0, p0, Lm7/a;->a:Lk7/d;

    return-void
.end method
