###### Class com.google.android.gms.internal.cast.k (com.google.android.gms.internal.cast.k)
.class public final Lcom/google/android/gms/internal/cast/k;
.super Lm7/a;


# instance fields
.field public final b:Landroid/widget/ImageView;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/widget/ImageView;Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;)V
    .registers 4

    invoke-direct {p0}, Lm7/a;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/k;->b:Landroid/widget/ImageView;

    const v0, 0x7f130080

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/k;->c:Ljava/lang/String;

    const v0, 0x7f130081

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/k;->d:Ljava/lang/String;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/k;->f()V

    return-void
.end method

.method public final c()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/k;->b:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method public final d(Lj7/c;)V
    .registers 3

    invoke-super {p0, p1}, Lm7/a;->d(Lj7/c;)V

    iget-object p1, p0, Lcom/google/android/gms/internal/cast/k;->b:Landroid/widget/ImageView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/k;->f()V

    return-void
.end method

.method public final e()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/k;->b:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    const/4 v0, 0x0

    iput-object v0, p0, Lm7/a;->a:Lk7/d;

    return-void
.end method

.method public final f()V
    .registers 9

    iget-object v0, p0, Lm7/a;->a:Lk7/d;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/google/android/gms/internal/cast/k;->b:Landroid/widget/ImageView;

    if-eqz v0, :cond_4b

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v3

    if-eqz v3, :cond_4b

    invoke-virtual {v0}, Lk7/d;->f()Lcom/google/android/gms/cast/MediaInfo;

    move-result-object v3

    if-nez v3, :cond_14

    goto :goto_4b

    :cond_14
    iget-object v3, v3, Lcom/google/android/gms/cast/MediaInfo;->f:Ljava/util/List;

    if-eqz v3, :cond_4b

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4b

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :cond_23
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/cast/MediaTrack;

    iget v5, v5, Lcom/google/android/gms/cast/MediaTrack;->b:I

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-ne v5, v6, :cond_3a

    add-int/lit8 v4, v4, 0x1

    if-le v4, v7, :cond_23

    goto :goto_3c

    :cond_3a
    if-ne v5, v7, :cond_23

    :goto_3c
    invoke-virtual {v0}, Lk7/d;->p()Z

    move-result v0

    if-nez v0, :cond_4b

    invoke-virtual {v2, v7}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/k;->c:Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void

    :cond_4b
    :goto_4b
    invoke-virtual {v2, v1}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/k;->d:Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method
