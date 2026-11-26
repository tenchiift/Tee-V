###### Class com.google.android.gms.internal.cast.u (com.google.android.gms.internal.cast.u)
.class public final Lcom/google/android/gms/internal/cast/u;
.super Lm7/a;


# instance fields
.field public final b:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/widget/ImageView;)V
    .registers 3

    invoke-direct {p0}, Lm7/a;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/u;->b:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/u;->f()V

    return-void
.end method

.method public final c()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/u;->b:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method public final d(Lj7/c;)V
    .registers 2

    invoke-super {p0, p1}, Lm7/a;->d(Lj7/c;)V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/u;->f()V

    return-void
.end method

.method public final e()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/u;->b:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    const/4 v0, 0x0

    iput-object v0, p0, Lm7/a;->a:Lk7/d;

    return-void
.end method

.method public final f()V
    .registers 7

    iget-object v0, p0, Lm7/a;->a:Lk7/d;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/google/android/gms/internal/cast/u;->b:Landroid/widget/ImageView;

    if-eqz v0, :cond_4a

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v3

    if-nez v3, :cond_e

    goto :goto_4a

    :cond_e
    invoke-virtual {v0}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v3

    invoke-static {v3}, Lt7/g;->f(Ljava/lang/Object;)V

    const-wide/16 v4, 0x40

    invoke-virtual {v3, v4, v5}, Lcom/google/android/gms/cast/MediaStatus;->h(J)Z

    move-result v4

    if-eqz v4, :cond_1e

    goto :goto_3c

    :cond_1e
    iget v4, v3, Lcom/google/android/gms/cast/MediaStatus;->p:I

    if-nez v4, :cond_3c

    iget v4, v3, Lcom/google/android/gms/cast/MediaStatus;->c:I

    iget-object v5, v3, Lcom/google/android/gms/cast/MediaStatus;->w:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-eqz v4, :cond_4a

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v3, v3, Lcom/google/android/gms/cast/MediaStatus;->q:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v4, v3, :cond_4a

    :cond_3c
    :goto_3c
    invoke-virtual {v0}, Lk7/d;->p()Z

    move-result v0

    if-nez v0, :cond_4a

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Landroid/view/View;->setEnabled(Z)V

    return-void

    :cond_4a
    :goto_4a
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method
