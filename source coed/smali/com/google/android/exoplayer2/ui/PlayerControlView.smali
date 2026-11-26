###### Class com.google.android.exoplayer2.ui.PlayerControlView (com.google.android.exoplayer2.ui.PlayerControlView)
.class public Lcom/google/android/exoplayer2/ui/PlayerControlView;
.super Landroid/widget/FrameLayout;


# instance fields
.field public a:Lc5/g1;

.field public b:Lc5/g;

.field public c:Z

.field public d:Z

.field public e:Z

.field public f:I

.field public g:I

.field public h:I

.field public i:Z

.field public j:J

.field public k:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "goog.exo.ui"

    invoke-static {v0}, Lc5/n0;->a(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a(Lc5/g1;)V
    .registers 5

    invoke-interface {p1}, Lc5/g1;->k()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_d

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->b:Lc5/g;

    invoke-interface {v0, p1}, Lc5/g;->c(Lc5/g1;)V

    goto :goto_19

    :cond_d
    const/4 v2, 0x4

    if-ne v0, v2, :cond_19

    invoke-interface {p1}, Lc5/g1;->h()I

    move-result v0

    iget-object v2, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->b:Lc5/g;

    invoke-interface {v2, p1, v0}, Lc5/g;->e(Lc5/g1;I)V

    :cond_19
    :goto_19
    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->b:Lc5/g;

    invoke-interface {v0, p1, v1}, Lc5/g;->f(Lc5/g1;Z)V

    return-void
.end method

.method public final b()V
    .registers 6

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget v1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->f:I

    if-lez v1, :cond_1a

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget v3, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->f:I

    int-to-long v3, v3

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->j:J

    iget-boolean v1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c:Z

    if-eqz v1, :cond_19

    invoke-virtual {p0, v0, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_19
    return-void

    :cond_1a
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->j:J

    return-void
.end method

.method public final c()Z
    .registers 2

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public final d()V
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c()Z

    move-result v0

    if-eqz v0, :cond_38

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c:Z

    if-nez v0, :cond_b

    goto :goto_38

    :cond_b
    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->a:Lc5/g1;

    if-eqz v0, :cond_38

    const/4 v1, 0x4

    invoke-interface {v0, v1}, Lc5/g1;->p(I)Z

    const/4 v1, 0x6

    invoke-interface {v0, v1}, Lc5/g1;->p(I)Z

    const/16 v1, 0xa

    invoke-interface {v0, v1}, Lc5/g1;->p(I)Z

    move-result v1

    if-eqz v1, :cond_25

    iget-object v1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->b:Lc5/g;

    invoke-interface {v1}, Lc5/g;->h()Z

    move-result v1

    :cond_25
    const/16 v1, 0xb

    invoke-interface {v0, v1}, Lc5/g1;->p(I)Z

    move-result v1

    if-eqz v1, :cond_33

    iget-object v1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->b:Lc5/g;

    invoke-interface {v1}, Lc5/g;->k()Z

    move-result v1

    :cond_33
    const/16 v1, 0x8

    invoke-interface {v0, v1}, Lc5/g1;->p(I)Z

    :cond_38
    :goto_38
    return-void
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 15

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->a:Lc5/g1;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_89

    const/16 v4, 0x58

    const/16 v5, 0x57

    const/16 v6, 0x7f

    const/16 v7, 0x7e

    const/16 v8, 0x4f

    const/16 v9, 0x55

    const/16 v10, 0x59

    const/16 v11, 0x5a

    if-eq v0, v11, :cond_2a

    if-eq v0, v10, :cond_2a

    if-eq v0, v9, :cond_2a

    if-eq v0, v8, :cond_2a

    if-eq v0, v7, :cond_2a

    if-eq v0, v6, :cond_2a

    if-eq v0, v5, :cond_2a

    if-ne v0, v4, :cond_89

    :cond_2a
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v12

    if-nez v12, :cond_8f

    const/4 v12, 0x4

    if-ne v0, v11, :cond_3f

    invoke-interface {v1}, Lc5/g1;->k()I

    move-result p1

    if-eq p1, v12, :cond_8f

    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->b:Lc5/g;

    invoke-interface {p1, v1}, Lc5/g;->d(Lc5/g1;)V

    goto :goto_8f

    :cond_3f
    if-ne v0, v10, :cond_47

    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->b:Lc5/g;

    invoke-interface {p1, v1}, Lc5/g;->i(Lc5/g1;)V

    goto :goto_8f

    :cond_47
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_8f

    if-eq v0, v8, :cond_70

    if-eq v0, v9, :cond_70

    if-eq v0, v5, :cond_6a

    if-eq v0, v4, :cond_64

    if-eq v0, v7, :cond_60

    if-eq v0, v6, :cond_5a

    goto :goto_8f

    :cond_5a
    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->b:Lc5/g;

    invoke-interface {p1, v1, v2}, Lc5/g;->f(Lc5/g1;Z)V

    goto :goto_8f

    :cond_60
    invoke-virtual {p0, v1}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->a(Lc5/g1;)V

    goto :goto_8f

    :cond_64
    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->b:Lc5/g;

    invoke-interface {p1, v1}, Lc5/g;->b(Lc5/g1;)V

    goto :goto_8f

    :cond_6a
    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->b:Lc5/g;

    invoke-interface {p1, v1}, Lc5/g;->g(Lc5/g1;)V

    goto :goto_8f

    :cond_70
    invoke-interface {v1}, Lc5/g1;->k()I

    move-result p1

    if-eq p1, v3, :cond_85

    if-eq p1, v12, :cond_85

    invoke-interface {v1}, Lc5/g1;->B()Z

    move-result p1

    if-nez p1, :cond_7f

    goto :goto_85

    :cond_7f
    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->b:Lc5/g;

    invoke-interface {p1, v1, v2}, Lc5/g;->f(Lc5/g1;Z)V

    goto :goto_8f

    :cond_85
    :goto_85
    invoke-virtual {p0, v1}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->a(Lc5/g1;)V

    goto :goto_8f

    :cond_89
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_90

    :cond_8f
    :goto_8f
    return v3

    :cond_90
    return v2
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_b

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    goto :goto_15

    :cond_b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_15

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->b()V

    :cond_15
    :goto_15
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public final e()V
    .registers 15

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->a:Lc5/g1;

    if-nez v0, :cond_6

    goto/16 :goto_c3

    :cond_6
    iget-boolean v1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->d:Z

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v1, :cond_38

    invoke-interface {v0}, Lc5/g1;->t()Lc5/q1;

    move-result-object v1

    invoke-virtual {v1}, Lc5/q1;->o()I

    move-result v7

    const/16 v8, 0x64

    if-le v7, v8, :cond_1c

    goto :goto_38

    :cond_1c
    invoke-virtual {v1}, Lc5/q1;->o()I

    move-result v7

    const/4 v8, 0x0

    :goto_21
    if-ge v8, v7, :cond_36

    invoke-virtual {v1, v8, v6, v3, v4}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v9

    iget-wide v9, v9, Lc5/q1$c;->n:J

    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v13, v9, v11

    if-nez v13, :cond_33

    goto :goto_38

    :cond_33
    add-int/lit8 v8, v8, 0x1

    goto :goto_21

    :cond_36
    const/4 v1, 0x1

    goto :goto_39

    :cond_38
    :goto_38
    const/4 v1, 0x0

    :goto_39
    iput-boolean v1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->e:Z

    iput-wide v3, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->k:J

    invoke-interface {v0}, Lc5/g1;->t()Lc5/q1;

    move-result-object v1

    invoke-virtual {v1}, Lc5/q1;->p()Z

    move-result v7

    if-nez v7, :cond_68

    invoke-interface {v0}, Lc5/g1;->h()I

    move-result v0

    iget-boolean v7, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->e:Z

    if-eqz v7, :cond_50

    goto :goto_51

    :cond_50
    move v2, v0

    :goto_51
    if-eqz v7, :cond_59

    invoke-virtual {v1}, Lc5/q1;->o()I

    move-result v7

    sub-int/2addr v7, v5

    goto :goto_5a

    :cond_59
    move v7, v0

    :goto_5a
    if-gt v2, v7, :cond_68

    if-ne v2, v0, :cond_64

    invoke-static {v3, v4}, Lc5/f;->c(J)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->k:J

    :cond_64
    invoke-virtual {v1, v2, v6}, Lc5/q1;->n(ILc5/q1$c;)V

    throw v6

    :cond_68
    sget-object v0, Lc5/f;->a:Ljava/util/UUID;

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c()Z

    move-result v0

    if-eqz v0, :cond_c3

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c:Z

    if-nez v0, :cond_75

    goto :goto_c3

    :cond_75
    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->a:Lc5/g1;

    if-eqz v0, :cond_83

    iget-wide v1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->k:J

    invoke-interface {v0}, Lc5/g1;->J()J

    move-result-wide v3

    add-long/2addr v3, v1

    invoke-interface {v0}, Lc5/g1;->M()J

    :cond_83
    invoke-virtual {p0, v6}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    if-nez v0, :cond_8a

    const/4 v1, 0x1

    goto :goto_8e

    :cond_8a
    invoke-interface {v0}, Lc5/g1;->k()I

    move-result v1

    :goto_8e
    const-wide/16 v7, 0x3e8

    if-eqz v0, :cond_bb

    invoke-interface {v0}, Lc5/g1;->isPlaying()Z

    move-result v2

    if-eqz v2, :cond_bb

    rem-long/2addr v3, v7

    sub-long v1, v7, v3

    invoke-static {v7, v8, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    invoke-interface {v0}, Lc5/g1;->getPlaybackParameters()Lc5/f1;

    move-result-object v0

    iget v0, v0, Lc5/f1;->a:F

    const/4 v3, 0x0

    cmpl-float v3, v0, v3

    if-lez v3, :cond_ad

    long-to-float v1, v1

    div-float/2addr v1, v0

    float-to-long v7, v1

    :cond_ad
    move-wide v0, v7

    iget v2, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->g:I

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    invoke-static/range {v0 .. v5}, Ld7/j0;->l(JJJ)J

    move-result-wide v0

    invoke-virtual {p0, v6, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_bb
    const/4 v0, 0x4

    if-eq v1, v0, :cond_c3

    if-eq v1, v5, :cond_c3

    invoke-virtual {p0, v6, v7, v8}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_c3
    :goto_c3
    return-void
.end method

.method public getPlayer()Lc5/g1;
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->a:Lc5/g1;

    return-object v0
.end method

.method public getRepeatToggleModes()I
    .registers 2

    iget v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->h:I

    return v0
.end method

.method public getShowShuffleButton()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->i:Z

    return v0
.end method

.method public getShowTimeoutMs()I
    .registers 2

    iget v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->f:I

    return v0
.end method

.method public getShowVrButton()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final onAttachedToWindow()V
    .registers 8

    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c:Z

    iget-wide v1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->j:J

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v5, v1, v3

    if-eqz v5, :cond_2e

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    cmp-long v6, v1, v3

    if-gtz v6, :cond_2a

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c()Z

    move-result v1

    if-nez v1, :cond_24

    goto :goto_37

    :cond_24
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    throw v5

    :cond_2a
    invoke-virtual {p0, v5, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_37

    :cond_2e
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->b()V

    :cond_37
    :goto_37
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c()Z

    move-result v1

    if-eqz v1, :cond_5a

    iget-boolean v1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c:Z

    if-nez v1, :cond_42

    goto :goto_5a

    :cond_42
    iget-object v1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->a:Lc5/g1;

    if-eqz v1, :cond_5a

    invoke-interface {v1}, Lc5/g1;->k()I

    move-result v1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_5a

    iget-object v1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->a:Lc5/g1;

    invoke-interface {v1}, Lc5/g1;->k()I

    move-result v1

    if-eq v1, v0, :cond_5a

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->a:Lc5/g1;

    invoke-interface {v0}, Lc5/g1;->B()Z

    :cond_5a
    :goto_5a
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->d()V

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c()Z

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c()Z

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->e()V

    return-void
.end method

.method public final onDetachedFromWindow()V
    .registers 2

    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c:Z

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setControlDispatcher(Lc5/g;)V
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->b:Lc5/g;

    if-eq v0, p1, :cond_9

    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->b:Lc5/g;

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->d()V

    :cond_9
    return-void
.end method

.method public setPlayer(Lc5/g1;)V
    .registers 6

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    invoke-static {v0}, Ld7/a;->d(Z)V

    if-eqz p1, :cond_1e

    invoke-interface {p1}, Lc5/g1;->v()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_1f

    :cond_1e
    const/4 v2, 0x1

    :cond_1f
    invoke-static {v2}, Ld7/a;->b(Z)V

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->a:Lc5/g1;

    if-ne v0, p1, :cond_27

    return-void

    :cond_27
    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    invoke-interface {v0, v1}, Lc5/g1;->n(Lc5/g1$d;)V

    :cond_2d
    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->a:Lc5/g1;

    if-eqz p1, :cond_34

    invoke-interface {p1, v1}, Lc5/g1;->d(Lc5/g1$d;)V

    :cond_34
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c()Z

    move-result p1

    if-eqz p1, :cond_57

    iget-boolean p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c:Z

    if-nez p1, :cond_3f

    goto :goto_57

    :cond_3f
    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->a:Lc5/g1;

    if-eqz p1, :cond_57

    invoke-interface {p1}, Lc5/g1;->k()I

    move-result p1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_57

    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->a:Lc5/g1;

    invoke-interface {p1}, Lc5/g1;->k()I

    move-result p1

    if-eq p1, v3, :cond_57

    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->a:Lc5/g1;

    invoke-interface {p1}, Lc5/g1;->B()Z

    :cond_57
    :goto_57
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->d()V

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c()Z

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c()Z

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->e()V

    return-void
.end method

.method public setProgressUpdateListener(Lcom/google/android/exoplayer2/ui/PlayerControlView$a;)V
    .registers 2

    return-void
.end method

.method public setRepeatToggleModes(I)V
    .registers 5

    iput p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->h:I

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->a:Lc5/g1;

    if-eqz v0, :cond_30

    invoke-interface {v0}, Lc5/g1;->w()I

    move-result v0

    if-nez p1, :cond_17

    if-eqz v0, :cond_17

    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->b:Lc5/g;

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->a:Lc5/g1;

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lc5/g;->j(Lc5/g1;I)V

    goto :goto_30

    :cond_17
    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne p1, v2, :cond_25

    if-ne v0, v1, :cond_25

    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->b:Lc5/g;

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->a:Lc5/g1;

    invoke-interface {p1, v0, v2}, Lc5/g;->j(Lc5/g1;I)V

    goto :goto_30

    :cond_25
    if-ne p1, v1, :cond_30

    if-ne v0, v2, :cond_30

    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->b:Lc5/g;

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->a:Lc5/g1;

    invoke-interface {p1, v0, v1}, Lc5/g;->j(Lc5/g1;I)V

    :cond_30
    :goto_30
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c()Z

    return-void
.end method

.method public setShowFastForwardButton(Z)V
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->d()V

    return-void
.end method

.method public setShowMultiWindowTimeBar(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->d:Z

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->e()V

    return-void
.end method

.method public setShowNextButton(Z)V
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->d()V

    return-void
.end method

.method public setShowPreviousButton(Z)V
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->d()V

    return-void
.end method

.method public setShowRewindButton(Z)V
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->d()V

    return-void
.end method

.method public setShowShuffleButton(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->i:Z

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c()Z

    return-void
.end method

.method public setShowTimeoutMs(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->f:I

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->c()Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/PlayerControlView;->b()V

    :cond_b
    return-void
.end method

.method public setShowVrButton(Z)V
    .registers 2

    return-void
.end method

.method public setTimeBarMinUpdateInterval(I)V
    .registers 4

    const/16 v0, 0x10

    const/16 v1, 0x3e8

    invoke-static {p1, v0, v1}, Ld7/j0;->k(III)I

    move-result p1

    iput p1, p0, Lcom/google/android/exoplayer2/ui/PlayerControlView;->g:I

    return-void
.end method

.method public setVrButtonListener(Landroid/view/View$OnClickListener;)V
    .registers 2

    return-void
.end method

###### Class com.google.android.exoplayer2.ui.PlayerControlView.a (com.google.android.exoplayer2.ui.PlayerControlView$a)
.class public interface abstract Lcom/google/android/exoplayer2/ui/PlayerControlView$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation

###### Class com.google.android.exoplayer2.ui.PlayerControlView.b (com.google.android.exoplayer2.ui.PlayerControlView$b)
.class public interface abstract Lcom/google/android/exoplayer2/ui/PlayerControlView$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation
