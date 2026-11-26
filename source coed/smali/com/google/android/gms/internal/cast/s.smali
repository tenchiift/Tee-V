###### Class com.google.android.gms.internal.cast.s (com.google.android.gms.internal.cast.s)
.class public final Lcom/google/android/gms/internal/cast/s;
.super Lm7/a;


# instance fields
.field public final b:Landroid/widget/ImageView;

.field public final c:Landroid/graphics/drawable/Drawable;

.field public final d:Ljava/lang/String;

.field public final e:Landroid/graphics/drawable/Drawable;

.field public final f:Ljava/lang/String;

.field public final g:Landroid/graphics/drawable/Drawable;

.field public final h:Ljava/lang/String;

.field public i:Z


# direct methods
.method public constructor <init>(Landroid/widget/ImageView;Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .registers 7

    invoke-direct {p0}, Lm7/a;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/cast/s;->i:Z

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/s;->b:Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/google/android/gms/internal/cast/s;->c:Landroid/graphics/drawable/Drawable;

    iput-object p4, p0, Lcom/google/android/gms/internal/cast/s;->e:Landroid/graphics/drawable/Drawable;

    iput-object p5, p0, Lcom/google/android/gms/internal/cast/s;->g:Landroid/graphics/drawable/Drawable;

    const p3, 0x7f13009a

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/google/android/gms/internal/cast/s;->d:Ljava/lang/String;

    const p3, 0x7f130099

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/google/android/gms/internal/cast/s;->f:Ljava/lang/String;

    const p3, 0x7f1300a1

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/s;->h:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/s;->h()V

    return-void
.end method

.method public final c()V
    .registers 2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/cast/s;->g(Z)V

    return-void
.end method

.method public final d(Lj7/c;)V
    .registers 2

    invoke-super {p0, p1}, Lm7/a;->d(Lj7/c;)V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/s;->h()V

    return-void
.end method

.method public final e()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/s;->b:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    const/4 v0, 0x0

    iput-object v0, p0, Lm7/a;->a:Lk7/d;

    return-void
.end method

.method public final f(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/s;->b:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    if-nez v1, :cond_23

    iget-boolean p1, p0, Lcom/google/android/gms/internal/cast/s;->i:Z

    if-eqz p1, :cond_23

    const/16 p1, 0x8

    invoke-virtual {v0, p1}, Landroid/view/View;->sendAccessibilityEvent(I)V

    :cond_23
    return-void
.end method

.method public final g(Z)V
    .registers 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/s;->b:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->isAccessibilityFocused()Z

    move-result v1

    iput-boolean v1, p0, Lcom/google/android/gms/internal/cast/s;->i:Z

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method public final h()V
    .registers 4

    iget-object v0, p0, Lm7/a;->a:Lk7/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_4b

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v2

    if-nez v2, :cond_c

    goto :goto_4b

    :cond_c
    invoke-virtual {v0}, Lk7/d;->o()Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-virtual {v0}, Lk7/d;->l()Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/s;->g:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/s;->h:Ljava/lang/String;

    invoke-virtual {p0, v1, v0}, Lcom/google/android/gms/internal/cast/s;->f(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_20
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/s;->e:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/s;->f:Ljava/lang/String;

    invoke-virtual {p0, v1, v0}, Lcom/google/android/gms/internal/cast/s;->f(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_28
    invoke-virtual {v0}, Lk7/d;->k()Z

    move-result v2

    if-eqz v2, :cond_32

    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/cast/s;->g(Z)V

    return-void

    :cond_32
    invoke-virtual {v0}, Lk7/d;->n()Z

    move-result v1

    if-eqz v1, :cond_40

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/s;->c:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/s;->d:Ljava/lang/String;

    invoke-virtual {p0, v1, v0}, Lcom/google/android/gms/internal/cast/s;->f(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_40
    invoke-virtual {v0}, Lk7/d;->m()Z

    move-result v0

    if-eqz v0, :cond_4a

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/cast/s;->g(Z)V

    :cond_4a
    return-void

    :cond_4b
    :goto_4b
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/s;->b:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method
