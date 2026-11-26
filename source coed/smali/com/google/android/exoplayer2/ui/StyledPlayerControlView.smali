###### Class com.google.android.exoplayer2.ui.StyledPlayerControlView (com.google.android.exoplayer2.ui.StyledPlayerControlView)
.class public Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;
.super Landroid/widget/FrameLayout;


# instance fields
.field public a:Lc5/g1;

.field public b:Lc5/g;

.field public c:Z

.field public d:I

.field public e:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "goog.exo.ui"

    invoke-static {v0}, Lc5/n0;->a(Ljava/lang/String;)V

    return-void
.end method

.method private setPlaybackSpeed(F)V
    .registers 6

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->a:Lc5/g1;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b:Lc5/g;

    invoke-interface {v0}, Lc5/g1;->getPlaybackParameters()Lc5/f1;

    move-result-object v2

    new-instance v3, Lc5/f1;

    iget v2, v2, Lc5/f1;->b:F

    invoke-direct {v3, p1, v2}, Lc5/f1;-><init>(FF)V

    invoke-interface {v1, v0, v3}, Lc5/g;->a(Lc5/g1;Lc5/f1;)V

    return-void
.end method


# virtual methods
.method public final a(Lc5/g1;)V
    .registers 5

    invoke-interface {p1}, Lc5/g1;->k()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_d

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b:Lc5/g;

    invoke-interface {v0, p1}, Lc5/g;->c(Lc5/g1;)V

    goto :goto_19

    :cond_d
    const/4 v2, 0x4

    if-ne v0, v2, :cond_19

    invoke-interface {p1}, Lc5/g1;->h()I

    move-result v0

    iget-object v2, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b:Lc5/g;

    invoke-interface {v2, p1, v0}, Lc5/g;->e(Lc5/g1;I)V

    :cond_19
    :goto_19
    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b:Lc5/g;

    invoke-interface {v0, p1, v1}, Lc5/g;->f(Lc5/g1;Z)V

    return-void
.end method

.method public final b()Z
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

.method public final c()V
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const/4 v0, 0x0

    throw v0
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 15

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->a:Lc5/g1;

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

    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b:Lc5/g;

    invoke-interface {p1, v1}, Lc5/g;->d(Lc5/g1;)V

    goto :goto_8f

    :cond_3f
    if-ne v0, v10, :cond_47

    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b:Lc5/g;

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
    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b:Lc5/g;

    invoke-interface {p1, v1, v2}, Lc5/g;->f(Lc5/g1;Z)V

    goto :goto_8f

    :cond_60
    invoke-virtual {p0, v1}, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->a(Lc5/g1;)V

    goto :goto_8f

    :cond_64
    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b:Lc5/g;

    invoke-interface {p1, v1}, Lc5/g;->b(Lc5/g1;)V

    goto :goto_8f

    :cond_6a
    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b:Lc5/g;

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
    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b:Lc5/g;

    invoke-interface {p1, v1, v2}, Lc5/g;->f(Lc5/g1;Z)V

    goto :goto_8f

    :cond_85
    :goto_85
    invoke-virtual {p0, v1}, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->a(Lc5/g1;)V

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

.method public getPlayer()Lc5/g1;
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->a:Lc5/g1;

    return-object v0
.end method

.method public getRepeatToggleModes()I
    .registers 2

    iget v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->e:I

    return v0
.end method

.method public getShowShuffleButton()Z
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getShowSubtitleButton()Z
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getShowTimeoutMs()I
    .registers 2

    iget v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->d:I

    return v0
.end method

.method public getShowVrButton()Z
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public final onAttachedToWindow()V
    .registers 2

    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    const/4 v0, 0x0

    throw v0
.end method

.method public final onDetachedFromWindow()V
    .registers 2

    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    const/4 v0, 0x0

    throw v0
.end method

.method public final onLayout(ZIIII)V
    .registers 6

    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    const/4 p1, 0x0

    throw p1
.end method

.method public setAnimationEnabled(Z)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setControlDispatcher(Lc5/g;)V
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b:Lc5/g;

    if-eq v0, p1, :cond_9

    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b:Lc5/g;

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->c()V

    :cond_9
    return-void
.end method

.method public setOnFullScreenModeChangedListener(Lcom/google/android/exoplayer2/ui/StyledPlayerControlView$a;)V
    .registers 2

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

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->a:Lc5/g1;

    if-ne v0, p1, :cond_27

    return-void

    :cond_27
    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    invoke-interface {v0, v1}, Lc5/g1;->n(Lc5/g1$d;)V

    :cond_2d
    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->a:Lc5/g1;

    if-eqz p1, :cond_34

    invoke-interface {p1, v1}, Lc5/g1;->d(Lc5/g1$d;)V

    :cond_34
    instance-of v0, p1, Lc5/q0;

    if-eqz v0, :cond_39

    move-object p1, v1

    :cond_39
    instance-of v0, p1, Lc5/n;

    if-eqz v0, :cond_42

    check-cast p1, Lc5/n;

    invoke-interface {p1}, Lc5/n;->e()Lb7/h;

    :cond_42
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b()Z

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->c()V

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b()Z

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b()Z

    throw v1
.end method

.method public setProgressUpdateListener(Lcom/google/android/exoplayer2/ui/StyledPlayerControlView$b;)V
    .registers 2

    return-void
.end method

.method public setRepeatToggleModes(I)V
    .registers 5

    iput p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->e:I

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->a:Lc5/g1;

    if-eqz v0, :cond_32

    invoke-interface {v0}, Lc5/g1;->w()I

    move-result v0

    if-nez p1, :cond_18

    if-nez v0, :cond_f

    goto :goto_18

    :cond_f
    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b:Lc5/g;

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->a:Lc5/g1;

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lc5/g;->j(Lc5/g1;I)V

    goto :goto_32

    :cond_18
    :goto_18
    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne p1, v2, :cond_27

    if-eq v0, v1, :cond_1f

    goto :goto_27

    :cond_1f
    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b:Lc5/g;

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->a:Lc5/g1;

    invoke-interface {p1, v0, v2}, Lc5/g;->j(Lc5/g1;I)V

    goto :goto_32

    :cond_27
    :goto_27
    if-ne p1, v1, :cond_32

    if-ne v0, v2, :cond_32

    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b:Lc5/g;

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->a:Lc5/g1;

    invoke-interface {p1, v0, v1}, Lc5/g;->j(Lc5/g1;I)V

    :cond_32
    :goto_32
    const/4 p1, 0x0

    throw p1
.end method

.method public setShowFastForwardButton(Z)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setShowMultiWindowTimeBar(Z)V
    .registers 13

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->a:Lc5/g1;

    if-nez v0, :cond_5

    goto :goto_67

    :cond_5
    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p1, :cond_35

    invoke-interface {v0}, Lc5/g1;->t()Lc5/q1;

    move-result-object p1

    invoke-virtual {p1}, Lc5/q1;->o()I

    move-result v4

    const/16 v5, 0x64

    if-le v4, v5, :cond_17

    goto :goto_35

    :cond_17
    invoke-virtual {p1}, Lc5/q1;->o()I

    move-result v4

    const/4 v5, 0x0

    :goto_1c
    if-ge v5, v4, :cond_33

    const-wide/16 v6, 0x0

    invoke-virtual {p1, v5, v3, v6, v7}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v6

    iget-wide v6, v6, Lc5/q1$c;->n:J

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v10, v6, v8

    if-nez v10, :cond_30

    goto :goto_35

    :cond_30
    add-int/lit8 v5, v5, 0x1

    goto :goto_1c

    :cond_33
    const/4 p1, 0x1

    goto :goto_36

    :cond_35
    :goto_35
    const/4 p1, 0x0

    :goto_36
    iput-boolean p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->c:Z

    invoke-interface {v0}, Lc5/g1;->t()Lc5/q1;

    move-result-object p1

    invoke-virtual {p1}, Lc5/q1;->p()Z

    move-result v4

    if-nez v4, :cond_5f

    invoke-interface {v0}, Lc5/g1;->h()I

    move-result v0

    iget-boolean v4, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->c:Z

    if-eqz v4, :cond_4b

    goto :goto_4c

    :cond_4b
    move v1, v0

    :goto_4c
    if-eqz v4, :cond_54

    invoke-virtual {p1}, Lc5/q1;->o()I

    move-result v4

    sub-int/2addr v4, v2

    goto :goto_55

    :cond_54
    move v4, v0

    :goto_55
    if-gt v1, v4, :cond_5f

    if-ne v1, v0, :cond_5b

    sget-object v0, Lc5/f;->a:Ljava/util/UUID;

    :cond_5b
    invoke-virtual {p1, v1, v3}, Lc5/q1;->n(ILc5/q1$c;)V

    throw v3

    :cond_5f
    sget-object p1, Lc5/f;->a:Ljava/util/UUID;

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->b()Z

    move-result p1

    if-nez p1, :cond_68

    :goto_67
    return-void

    :cond_68
    throw v3
.end method

.method public setShowNextButton(Z)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setShowPreviousButton(Z)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setShowRewindButton(Z)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setShowShuffleButton(Z)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setShowSubtitleButton(Z)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setShowTimeoutMs(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerControlView;->d:I

    const/4 p1, 0x0

    throw p1
.end method

.method public setShowVrButton(Z)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setTimeBarMinUpdateInterval(I)V
    .registers 4

    const/16 v0, 0x10

    const/16 v1, 0x3e8

    invoke-static {p1, v0, v1}, Ld7/j0;->k(III)I

    return-void
.end method

.method public setVrButtonListener(Landroid/view/View$OnClickListener;)V
    .registers 2

    return-void
.end method

###### Class com.google.android.exoplayer2.ui.StyledPlayerControlView.a (com.google.android.exoplayer2.ui.StyledPlayerControlView$a)
.class public interface abstract Lcom/google/android/exoplayer2/ui/StyledPlayerControlView$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation

###### Class com.google.android.exoplayer2.ui.StyledPlayerControlView.b (com.google.android.exoplayer2.ui.StyledPlayerControlView$b)
.class public interface abstract Lcom/google/android/exoplayer2/ui/StyledPlayerControlView$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation

###### Class com.google.android.exoplayer2.ui.StyledPlayerControlView.c (com.google.android.exoplayer2.ui.StyledPlayerControlView$c)
.class public interface abstract Lcom/google/android/exoplayer2/ui/StyledPlayerControlView$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation
