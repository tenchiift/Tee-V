###### Class com.google.android.gms.internal.cast.j (com.google.android.gms.internal.cast.j)
.class public final Lcom/google/android/gms/internal/cast/j;
.super Lm7/a;

# interfaces
.implements Lk7/d$d;


# instance fields
.field public final b:Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;

.field public final c:J

.field public final d:Lbg/g;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;Lbg/g;)V
    .registers 5

    invoke-direct {p0}, Lm7/a;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/j;->b:Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;

    const-wide/16 v0, 0x3e8

    iput-wide v0, p0, Lcom/google/android/gms/internal/cast/j;->c:J

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/j;->d:Lbg/g;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/j;->h()V

    return-void
.end method


# virtual methods
.method public final a(J)V
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/j;->g()V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/j;->f()V

    return-void
.end method

.method public final b()V
    .registers 1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/j;->h()V

    return-void
.end method

.method public final d(Lj7/c;)V
    .registers 4

    invoke-super {p0, p1}, Lm7/a;->d(Lj7/c;)V

    iget-object p1, p0, Lm7/a;->a:Lk7/d;

    if-eqz p1, :cond_c

    iget-wide v0, p0, Lcom/google/android/gms/internal/cast/j;->c:J

    invoke-virtual {p1, p0, v0, v1}, Lk7/d;->b(Lk7/d$d;J)V

    :cond_c
    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/j;->h()V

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

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/j;->h()V

    return-void
.end method

.method public final f()V
    .registers 6

    iget-object v0, p0, Lm7/a;->a:Lk7/d;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/j;->b:Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;

    const/4 v2, 0x0

    if-eqz v0, :cond_38

    invoke-virtual {v0}, Lk7/d;->p()Z

    move-result v3

    if-nez v3, :cond_e

    goto :goto_38

    :cond_e
    invoke-virtual {v0}, Lk7/d;->c()J

    move-result-wide v3

    long-to-int v4, v3

    invoke-virtual {v0}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Lcom/google/android/gms/cast/MediaStatus;->f()Lcom/google/android/gms/cast/AdBreakClipInfo;

    move-result-object v2

    :cond_1d
    if-eqz v2, :cond_23

    iget-wide v2, v2, Lcom/google/android/gms/cast/AdBreakClipInfo;->c:J

    long-to-int v0, v2

    goto :goto_24

    :cond_23
    move v0, v4

    :goto_24
    if-gez v4, :cond_27

    const/4 v4, 0x0

    :cond_27
    if-gez v0, :cond_2a

    const/4 v0, 0x1

    :cond_2a
    if-le v4, v0, :cond_2d

    move v0, v4

    :cond_2d
    new-instance v2, Ln7/b;

    invoke-direct {v2, v4, v0}, Ln7/b;-><init>(II)V

    iput-object v2, v1, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->d:Ln7/b;

    invoke-virtual {v1}, Landroid/view/View;->postInvalidate()V

    return-void

    :cond_38
    :goto_38
    iput-object v2, v1, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->d:Ln7/b;

    invoke-virtual {v1}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public final g()V
    .registers 8

    iget-object v0, p0, Lm7/a;->a:Lk7/d;

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/google/android/gms/internal/cast/j;->b:Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;

    const/4 v3, 0x0

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v4

    if-eqz v4, :cond_19

    invoke-virtual {v0}, Lk7/d;->p()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_19

    :cond_15
    invoke-virtual {v2, v1}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_1c

    :cond_19
    :goto_19
    invoke-virtual {v2, v3}, Landroid/view/View;->setEnabled(Z)V

    :goto_1c
    new-instance v0, Ln7/c;

    invoke-direct {v0}, Ln7/c;-><init>()V

    iget-object v4, p0, Lcom/google/android/gms/internal/cast/j;->d:Lbg/g;

    invoke-virtual {v4}, Lbg/g;->a()I

    move-result v5

    iput v5, v0, Ln7/c;->a:I

    invoke-virtual {v4}, Lbg/g;->b()I

    move-result v5

    iput v5, v0, Ln7/c;->b:I

    invoke-virtual {v4}, Lbg/g;->g()J

    move-result-wide v5

    neg-long v5, v5

    long-to-int v6, v5

    iput v6, v0, Ln7/c;->c:I

    iget-object v5, p0, Lm7/a;->a:Lk7/d;

    if-eqz v5, :cond_4d

    invoke-virtual {v5}, Lk7/d;->j()Z

    move-result v6

    if-eqz v6, :cond_4d

    invoke-virtual {v5}, Lk7/d;->y()Z

    move-result v5

    if-nez v5, :cond_48

    goto :goto_4d

    :cond_48
    invoke-virtual {v4}, Lbg/g;->e()I

    move-result v5

    goto :goto_51

    :cond_4d
    :goto_4d
    invoke-virtual {v4}, Lbg/g;->a()I

    move-result v5

    :goto_51
    iput v5, v0, Ln7/c;->d:I

    iget-object v5, p0, Lm7/a;->a:Lk7/d;

    if-eqz v5, :cond_69

    invoke-virtual {v5}, Lk7/d;->j()Z

    move-result v6

    if-eqz v6, :cond_69

    invoke-virtual {v5}, Lk7/d;->y()Z

    move-result v5

    if-nez v5, :cond_64

    goto :goto_69

    :cond_64
    invoke-virtual {v4}, Lbg/g;->d()I

    move-result v4

    goto :goto_6d

    :cond_69
    :goto_69
    invoke-virtual {v4}, Lbg/g;->a()I

    move-result v4

    :goto_6d
    iput v4, v0, Ln7/c;->e:I

    iget-object v4, p0, Lm7/a;->a:Lk7/d;

    if-eqz v4, :cond_80

    invoke-virtual {v4}, Lk7/d;->j()Z

    move-result v5

    if-eqz v5, :cond_80

    invoke-virtual {v4}, Lk7/d;->y()Z

    move-result v4

    if-eqz v4, :cond_80

    goto :goto_81

    :cond_80
    const/4 v1, 0x0

    :goto_81
    iput-boolean v1, v0, Ln7/c;->f:Z

    iget-boolean v1, v2, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->b:Z

    if-nez v1, :cond_b7

    new-instance v1, Ln7/c;

    invoke-direct {v1}, Ln7/c;-><init>()V

    iget v4, v0, Ln7/c;->a:I

    iput v4, v1, Ln7/c;->a:I

    iget v4, v0, Ln7/c;->b:I

    iput v4, v1, Ln7/c;->b:I

    iget v4, v0, Ln7/c;->c:I

    iput v4, v1, Ln7/c;->c:I

    iget v4, v0, Ln7/c;->d:I

    iput v4, v1, Ln7/c;->d:I

    iget v4, v0, Ln7/c;->e:I

    iput v4, v1, Ln7/c;->e:I

    iget-boolean v0, v0, Ln7/c;->f:Z

    iput-boolean v0, v1, Ln7/c;->f:Z

    iput-object v1, v2, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a:Ln7/c;

    const/4 v0, 0x0

    iput-object v0, v2, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->c:Ljava/lang/Integer;

    iget-object v0, v2, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->f:Lcd/h0;

    if-eqz v0, :cond_b4

    invoke-virtual {v2}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->getProgress()I

    move-result v1

    invoke-virtual {v0, v1, v3}, Lcd/h0;->a(IZ)V

    :cond_b4
    invoke-virtual {v2}, Landroid/view/View;->postInvalidate()V

    :cond_b7
    return-void
.end method

.method public final h()V
    .registers 11

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/j;->g()V

    iget-object v0, p0, Lm7/a;->a:Lk7/d;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/google/android/gms/internal/cast/j;->b:Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;

    if-nez v0, :cond_f

    invoke-virtual {v2, v1}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a(Ljava/util/ArrayList;)V

    goto/16 :goto_7d

    :cond_f
    invoke-virtual {v0}, Lk7/d;->f()Lcom/google/android/gms/cast/MediaInfo;

    move-result-object v0

    iget-object v3, p0, Lm7/a;->a:Lk7/d;

    invoke-virtual {v3}, Lk7/d;->j()Z

    move-result v3

    if-eqz v3, :cond_7a

    iget-object v3, p0, Lm7/a;->a:Lk7/d;

    invoke-virtual {v3}, Lk7/d;->m()Z

    move-result v3

    if-nez v3, :cond_7a

    if-eqz v0, :cond_7a

    iget-object v0, v0, Lcom/google/android/gms/cast/MediaInfo;->i:Ljava/util/List;

    if-nez v0, :cond_2b

    move-object v0, v1

    goto :goto_2f

    :cond_2b
    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    :goto_2f
    if-nez v0, :cond_32

    goto :goto_76

    :cond_32
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3b
    :goto_3b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_76

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/cast/AdBreakInfo;

    if-eqz v3, :cond_3b

    iget-wide v4, v3, Lcom/google/android/gms/cast/AdBreakInfo;->a:J

    const-wide/16 v6, -0x3e8

    iget-object v8, p0, Lcom/google/android/gms/internal/cast/j;->d:Lbg/g;

    cmp-long v9, v4, v6

    if-nez v9, :cond_58

    invoke-virtual {v8}, Lbg/g;->b()I

    move-result v4

    goto :goto_66

    :cond_58
    invoke-virtual {v8}, Lbg/g;->g()J

    move-result-wide v6

    sub-long/2addr v4, v6

    long-to-int v5, v4

    invoke-virtual {v8}, Lbg/g;->b()I

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    :goto_66
    if-ltz v4, :cond_3b

    new-instance v5, Ln7/a;

    iget-wide v6, v3, Lcom/google/android/gms/cast/AdBreakInfo;->c:J

    long-to-int v7, v6

    iget-boolean v3, v3, Lcom/google/android/gms/cast/AdBreakInfo;->g:Z

    invoke-direct {v5, v4, v7, v3}, Ln7/a;-><init>(IIZ)V

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3b

    :cond_76
    :goto_76
    invoke-virtual {v2, v1}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a(Ljava/util/ArrayList;)V

    goto :goto_7d

    :cond_7a
    invoke-virtual {v2, v1}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->a(Ljava/util/ArrayList;)V

    :goto_7d
    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/j;->f()V

    return-void
.end method
