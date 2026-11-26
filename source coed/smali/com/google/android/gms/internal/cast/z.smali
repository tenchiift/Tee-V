###### Class com.google.android.gms.internal.cast.z (com.google.android.gms.internal.cast.z)
.class public final Lcom/google/android/gms/internal/cast/z;
.super Lm7/a;

# interfaces
.implements Lk7/d$d;


# instance fields
.field public final b:Landroid/widget/TextView;

.field public final c:Lbg/g;


# direct methods
.method public constructor <init>(Landroid/widget/TextView;Lbg/g;)V
    .registers 3

    invoke-direct {p0}, Lm7/a;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/z;->b:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/z;->c:Lbg/g;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/z;->f()V

    return-void
.end method


# virtual methods
.method public final a(J)V
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/z;->f()V

    return-void
.end method

.method public final b()V
    .registers 1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/z;->f()V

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
    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/z;->f()V

    return-void
.end method

.method public final e()V
    .registers 2

    iget-object v0, p0, Lm7/a;->a:Lk7/d;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p0}, Lk7/d;->q(Lk7/d$d;)V

    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Lm7/a;->a:Lk7/d;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/z;->f()V

    return-void
.end method

.method public final f()V
    .registers 8

    iget-object v0, p0, Lm7/a;->a:Lk7/d;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/z;->b:Landroid/widget/TextView;

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v2

    if-nez v2, :cond_d

    goto :goto_25

    :cond_d
    invoke-virtual {v0}, Lk7/d;->d()J

    move-result-wide v2

    sget-wide v4, Lcom/google/android/gms/cast/MediaInfo;->t:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_1b

    invoke-virtual {v0}, Lk7/d;->i()J

    move-result-wide v2

    :cond_1b
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/z;->c:Lbg/g;

    invoke-virtual {v0, v2, v3}, Lbg/g;->m(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_25
    :goto_25
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v2, 0x7f130091

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
