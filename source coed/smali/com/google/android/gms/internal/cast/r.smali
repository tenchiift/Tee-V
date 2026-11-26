###### Class com.google.android.gms.internal.cast.r (com.google.android.gms.internal.cast.r)
.class public final Lcom/google/android/gms/internal/cast/r;
.super Lm7/a;


# instance fields
.field public final b:Landroid/widget/ImageView;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public final e:Landroid/content/Context;

.field public f:Lcom/google/android/gms/internal/cast/q;


# direct methods
.method public constructor <init>(Landroid/widget/ImageView;Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;)V
    .registers 4

    invoke-direct {p0}, Lm7/a;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/r;->b:Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/r;->e:Landroid/content/Context;

    const v0, 0x7f130094

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/r;->c:Ljava/lang/String;

    const v0, 0x7f1300aa

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/r;->d:Ljava/lang/String;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setEnabled(Z)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/r;->f:Lcom/google/android/gms/internal/cast/q;

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/r;->f()V

    return-void
.end method

.method public final c()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/r;->b:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method public final d(Lj7/c;)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/r;->f:Lcom/google/android/gms/internal/cast/q;

    if-nez v0, :cond_b

    new-instance v0, Lcom/google/android/gms/internal/cast/q;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/cast/q;-><init>(Lcom/google/android/gms/internal/cast/r;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/r;->f:Lcom/google/android/gms/internal/cast/q;

    :cond_b
    invoke-super {p0, p1}, Lm7/a;->d(Lj7/c;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/r;->f:Lcom/google/android/gms/internal/cast/q;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "Must be called from the main thread."

    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    if-eqz v0, :cond_1f

    iget-object p1, p1, Lj7/c;->d:Ljava/util/HashSet;

    invoke-virtual {p1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_1f
    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/r;->f()V

    return-void
.end method

.method public final e()V
    .registers 4

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/r;->b:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/r;->e:Landroid/content/Context;

    invoke-static {v0}, Lj7/b;->c(Landroid/content/Context;)Lj7/b;

    move-result-object v0

    invoke-virtual {v0}, Lj7/b;->b()Lj7/g;

    move-result-object v0

    invoke-virtual {v0}, Lj7/g;->c()Lj7/c;

    move-result-object v0

    if-eqz v0, :cond_24

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/r;->f:Lcom/google/android/gms/internal/cast/q;

    if-eqz v1, :cond_24

    const-string v2, "Must be called from the main thread."

    invoke-static {v2}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v0, v0, Lj7/c;->d:Ljava/util/HashSet;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    :cond_24
    const/4 v0, 0x0

    iput-object v0, p0, Lm7/a;->a:Lk7/d;

    return-void
.end method

.method public final f()V
    .registers 6

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/r;->e:Landroid/content/Context;

    invoke-static {v0}, Lj7/b;->c(Landroid/content/Context;)Lj7/b;

    move-result-object v0

    invoke-virtual {v0}, Lj7/b;->b()Lj7/g;

    move-result-object v0

    invoke-virtual {v0}, Lj7/g;->c()Lj7/c;

    move-result-object v0

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/google/android/gms/internal/cast/r;->b:Landroid/widget/ImageView;

    if-eqz v0, :cond_4b

    invoke-virtual {v0}, Lj7/f;->c()Z

    move-result v3

    if-eqz v3, :cond_4b

    iget-object v3, p0, Lm7/a;->a:Lk7/d;

    const/4 v4, 0x1

    if-eqz v3, :cond_29

    invoke-virtual {v3}, Lk7/d;->j()Z

    move-result v3

    if-nez v3, :cond_25

    goto :goto_29

    :cond_25
    invoke-virtual {v2, v4}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_2c

    :cond_29
    :goto_29
    invoke-virtual {v2, v1}, Landroid/view/View;->setEnabled(Z)V

    :goto_2c
    const-string v3, "Must be called from the main thread."

    invoke-static {v3}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v0, v0, Lj7/c;->h:Li7/c0;

    if-eqz v0, :cond_3d

    invoke-virtual {v0}, Li7/c0;->g()V

    iget-boolean v0, v0, Li7/c0;->v:Z

    if-eqz v0, :cond_3d

    const/4 v1, 0x1

    :cond_3d
    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setSelected(Z)V

    if-eqz v1, :cond_45

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/r;->d:Ljava/lang/String;

    goto :goto_47

    :cond_45
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/r;->c:Ljava/lang/String;

    :goto_47
    invoke-virtual {v2, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void

    :cond_4b
    invoke-virtual {v2, v1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method
