###### Class com.google.android.gms.internal.cast.t (com.google.android.gms.internal.cast.t)
.class public final Lcom/google/android/gms/internal/cast/t;
.super Lm7/a;

# interfaces
.implements Lk7/d$d;


# instance fields
.field public final b:Landroid/widget/ImageView;

.field public final c:Lbg/g;


# direct methods
.method public constructor <init>(Landroid/widget/ImageView;Lbg/g;)V
    .registers 3

    invoke-direct {p0}, Lm7/a;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/t;->b:Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/t;->c:Lbg/g;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method


# virtual methods
.method public final a(J)V
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/t;->f()V

    return-void
.end method

.method public final b()V
    .registers 1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/t;->f()V

    return-void
.end method

.method public final c()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/t;->b:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method public final d(Lj7/c;)V
    .registers 4

    invoke-super {p0, p1}, Lm7/a;->d(Lj7/c;)V

    iget-object p1, p0, Lm7/a;->a:Lk7/d;

    if-eqz p1, :cond_c

    const-wide/16 v0, 0x3e8

    invoke-virtual {p1, p0, v0, v1}, Lk7/d;->b(Lk7/d$d;J)V

    :cond_c
    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/t;->f()V

    return-void
.end method

.method public final e()V
    .registers 3

    iget-object v0, p0, Lm7/a;->a:Lk7/d;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p0}, Lk7/d;->q(Lk7/d$d;)V

    :cond_7
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/t;->b:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    const/4 v0, 0x0

    iput-object v0, p0, Lm7/a;->a:Lk7/d;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/t;->f()V

    return-void
.end method

.method public final f()V
    .registers 12

    iget-object v0, p0, Lm7/a;->a:Lk7/d;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/google/android/gms/internal/cast/t;->b:Landroid/widget/ImageView;

    if-eqz v0, :cond_48

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v3

    if-eqz v3, :cond_48

    invoke-virtual {v0}, Lk7/d;->p()Z

    move-result v3

    if-eqz v3, :cond_14

    goto :goto_48

    :cond_14
    invoke-virtual {v0}, Lk7/d;->l()Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_1f

    invoke-virtual {v2, v4}, Landroid/view/View;->setEnabled(Z)V

    return-void

    :cond_1f
    invoke-virtual {v0}, Lk7/d;->y()Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/t;->c:Lbg/g;

    invoke-virtual {v0}, Lbg/g;->a()I

    move-result v3

    int-to-long v5, v3

    invoke-virtual {v0}, Lbg/g;->g()J

    move-result-wide v7

    add-long/2addr v7, v5

    invoke-virtual {v0}, Lbg/g;->e()I

    move-result v3

    int-to-long v5, v3

    invoke-virtual {v0}, Lbg/g;->g()J

    move-result-wide v9

    add-long/2addr v9, v5

    sub-long/2addr v7, v9

    const-wide/16 v5, 0x2710

    cmp-long v0, v7, v5

    if-gez v0, :cond_43

    goto :goto_44

    :cond_43
    const/4 v1, 0x1

    :cond_44
    :goto_44
    invoke-virtual {v2, v1}, Landroid/view/View;->setEnabled(Z)V

    return-void

    :cond_48
    :goto_48
    invoke-virtual {v2, v1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method
