###### Class com.google.android.exoplayer2.ui.StyledPlayerView (com.google.android.exoplayer2.ui.StyledPlayerView)
.class public Lcom/google/android/exoplayer2/ui/StyledPlayerView;
.super Landroid/widget/FrameLayout;


# instance fields
.field public a:Lc5/g1;

.field public b:Z

.field public c:Z

.field public d:Landroid/graphics/drawable/Drawable;

.field public e:I

.field public f:Z

.field public g:I

.field public h:Z

.field public i:Z

.field public j:Z

.field public k:Z


# virtual methods
.method public final a()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->a:Lc5/g1;

    if-eqz v0, :cond_17

    invoke-interface {v0}, Lc5/g1;->a()Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->a:Lc5/g1;

    invoke-interface {v0}, Lc5/g1;->B()Z

    move-result v0

    if-eqz v0, :cond_17

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->i:Z

    if-eqz v0, :cond_17

    goto :goto_1d

    :cond_17
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->c()Z

    move-result v0

    if-nez v0, :cond_1e

    :goto_1d
    return-void

    :cond_1e
    const/4 v0, 0x0

    throw v0
.end method

.method public final b()V
    .registers 9

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->a:Lc5/g1;

    if-eqz v0, :cond_77

    invoke-interface {v0}, Lc5/g1;->r()Lcom/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v1

    iget v1, v1, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    if-nez v1, :cond_d

    return-void

    :cond_d
    invoke-interface {v0}, Lc5/g1;->y()Lb7/g;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_13
    iget v4, v1, Lb7/g;->a:I

    if-ge v3, v4, :cond_38

    iget-object v4, v1, Lb7/g;->b:[Lb7/f;

    aget-object v4, v4, v3

    if-eqz v4, :cond_35

    const/4 v5, 0x0

    :goto_1e
    invoke-interface {v4}, Lb7/f;->length()I

    move-result v6

    if-ge v5, v6, :cond_35

    invoke-interface {v4, v5}, Lb7/f;->b(I)Lcom/google/android/exoplayer2/Format;

    move-result-object v6

    iget-object v6, v6, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {v6}, Ld7/s;->h(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x2

    if-ne v6, v7, :cond_32

    goto :goto_77

    :cond_32
    add-int/lit8 v5, v5, 0x1

    goto :goto_1e

    :cond_35
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_38
    iget-boolean v1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->c:Z

    if-eqz v1, :cond_77

    const/4 v1, 0x0

    invoke-static {v1}, Ld7/a;->e(Ljava/lang/Object;)V

    invoke-interface {v0}, Lc5/g1;->P()Lc5/u0;

    move-result-object v0

    iget-object v0, v0, Lc5/u0;->f:[B

    if-nez v0, :cond_49

    goto :goto_65

    :cond_49
    array-length v3, v0

    invoke-static {v0, v2, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    if-lez v0, :cond_65

    if-gtz v2, :cond_64

    goto :goto_65

    :cond_64
    throw v1

    :cond_65
    :goto_65
    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->d:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_77

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    if-lez v2, :cond_77

    if-gtz v0, :cond_76

    goto :goto_77

    :cond_76
    throw v1

    :cond_77
    :goto_77
    return-void
.end method

.method public final c()Z
    .registers 2
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNullIf;
        expression = {
            "controller"
        }
        result = true
    .end annotation

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->b:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    invoke-static {v0}, Ld7/a;->e(Ljava/lang/Object;)V

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 7

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->a:Lc5/g1;

    if-eqz v0, :cond_f

    invoke-interface {v0}, Lc5/g1;->a()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_f
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x13

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_3c

    const/16 v1, 0x10e

    if-eq v0, v1, :cond_3c

    const/16 v1, 0x16

    if-eq v0, v1, :cond_3c

    const/16 v1, 0x10f

    if-eq v0, v1, :cond_3c

    const/16 v1, 0x14

    if-eq v0, v1, :cond_3c

    const/16 v1, 0x10d

    if-eq v0, v1, :cond_3c

    const/16 v1, 0x15

    if-eq v0, v1, :cond_3c

    const/16 v1, 0x10c

    if-eq v0, v1, :cond_3c

    const/16 v1, 0x17

    if-ne v0, v1, :cond_3a

    goto :goto_3c

    :cond_3a
    const/4 v0, 0x0

    goto :goto_3d

    :cond_3c
    :goto_3c
    const/4 v0, 0x1

    :goto_3d
    const/4 v1, 0x0

    if-eqz v0, :cond_48

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->c()Z

    move-result v4

    if-nez v4, :cond_47

    goto :goto_48

    :cond_47
    throw v1

    :cond_48
    :goto_48
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->c()Z

    move-result v4

    if-nez v4, :cond_64

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_58

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->a()V

    return v3

    :cond_58
    if-eqz v0, :cond_63

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->c()Z

    move-result p1

    if-eqz p1, :cond_63

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->a()V

    :cond_63
    return v2

    :cond_64
    throw v1
.end method

.method public getAdOverlayInfos()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Lq9/r;->H(Ljava/util/Collection;)Lq9/r;

    move-result-object v0

    return-object v0
.end method

.method public getAdViewGroup()Landroid/view/ViewGroup;
    .registers 3

    const-string v0, "exo_ad_overlay must be present for ad playback"

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ld7/a;->f(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1
.end method

.method public getControllerAutoShow()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->h:Z

    return v0
.end method

.method public getControllerHideOnTouch()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->j:Z

    return v0
.end method

.method public getControllerShowTimeoutMs()I
    .registers 2

    iget v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->g:I

    return v0
.end method

.method public getDefaultArtwork()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->d:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getOverlayFrameLayout()Landroid/widget/FrameLayout;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPlayer()Lc5/g1;
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->a:Lc5/g1;

    return-object v0
.end method

.method public getResizeMode()I
    .registers 2

    const/4 v0, 0x0

    invoke-static {v0}, Ld7/a;->e(Ljava/lang/Object;)V

    throw v0
.end method

.method public getSubtitleView()Lcom/google/android/exoplayer2/ui/SubtitleView;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getUseArtwork()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->c:Z

    return v0
.end method

.method public getUseController()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->b:Z

    return v0
.end method

.method public getVideoSurfaceView()Landroid/view/View;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->c()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->a:Lc5/g1;

    if-nez v0, :cond_c

    goto :goto_23

    :cond_c
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_20

    if-eq p1, v0, :cond_16

    goto :goto_23

    :cond_16
    iget-boolean p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->k:Z

    if-eqz p1, :cond_23

    iput-boolean v1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->k:Z

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->performClick()Z

    return v1

    :cond_20
    iput-boolean v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->k:Z

    return v0

    :cond_23
    :goto_23
    return v1
.end method

.method public final onTrackballEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->c()Z

    move-result p1

    if-eqz p1, :cond_10

    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->a:Lc5/g1;

    if-nez p1, :cond_b

    goto :goto_10

    :cond_b
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->a()V

    const/4 p1, 0x1

    return p1

    :cond_10
    :goto_10
    const/4 p1, 0x0

    return p1
.end method

.method public final performClick()Z
    .registers 2

    invoke-super {p0}, Landroid/widget/FrameLayout;->performClick()Z

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->c()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->a:Lc5/g1;

    if-nez v0, :cond_e

    goto :goto_10

    :cond_e
    const/4 v0, 0x0

    throw v0

    :cond_10
    :goto_10
    const/4 v0, 0x0

    return v0
.end method

.method public setAspectRatioListener(Lcom/google/android/exoplayer2/ui/AspectRatioFrameLayout$a;)V
    .registers 2

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/a;->e(Ljava/lang/Object;)V

    throw p1
.end method

.method public setControlDispatcher(Lc5/g;)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/a;->e(Ljava/lang/Object;)V

    throw p1
.end method

.method public setControllerAutoShow(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->h:Z

    return-void
.end method

.method public setControllerHideDuringAds(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->i:Z

    return-void
.end method

.method public setControllerHideOnTouch(Z)V
    .registers 3

    const/4 v0, 0x0

    invoke-static {v0}, Ld7/a;->e(Ljava/lang/Object;)V

    iput-boolean p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->j:Z

    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setControllerOnFullScreenModeChangedListener(Lcom/google/android/exoplayer2/ui/StyledPlayerControlView$a;)V
    .registers 2

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/a;->e(Ljava/lang/Object;)V

    throw p1
.end method

.method public setControllerShowTimeoutMs(I)V
    .registers 3

    const/4 v0, 0x0

    invoke-static {v0}, Ld7/a;->e(Ljava/lang/Object;)V

    iput p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->g:I

    throw v0
.end method

.method public setControllerVisibilityListener(Lcom/google/android/exoplayer2/ui/StyledPlayerControlView$c;)V
    .registers 3

    const/4 v0, 0x0

    invoke-static {v0}, Ld7/a;->e(Ljava/lang/Object;)V

    if-nez p1, :cond_7

    return-void

    :cond_7
    throw v0
.end method

.method public setCustomErrorMessage(Ljava/lang/CharSequence;)V
    .registers 2

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/a;->d(Z)V

    return-void
.end method

.method public setDefaultArtwork(Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->d:Landroid/graphics/drawable/Drawable;

    if-eq v0, p1, :cond_9

    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->d:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->b()V

    :cond_9
    return-void
.end method

.method public setErrorMessageProvider(Ld7/h;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ld7/h<",
            "-",
            "Lc5/d1;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public setKeepContentOnPlayerReset(Z)V
    .registers 3

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->f:Z

    if-eq v0, p1, :cond_9

    iput-boolean p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->f:Z

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->b()V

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

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->a:Lc5/g1;

    if-ne v0, p1, :cond_27

    goto :goto_55

    :cond_27
    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    invoke-interface {v0, v1}, Lc5/g1;->n(Lc5/g1$d;)V

    :cond_2d
    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->a:Lc5/g1;

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->c()Z

    move-result v0

    if-nez v0, :cond_56

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->b()V

    if-eqz p1, :cond_55

    const/16 v0, 0x1a

    invoke-interface {p1, v0}, Lc5/g1;->p(I)Z

    move-result v0

    if-eqz v0, :cond_4f

    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->a:Lc5/g1;

    if-eqz v0, :cond_4b

    invoke-interface {v0}, Lc5/g1;->G()Le7/q;

    move-result-object v0

    goto :goto_4d

    :cond_4b
    sget-object v0, Le7/q;->e:Le7/q;

    :goto_4d
    iget v0, v0, Le7/q;->a:I

    :cond_4f
    invoke-interface {p1, v1}, Lc5/g1;->d(Lc5/g1$d;)V

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->a()V

    :cond_55
    :goto_55
    return-void

    :cond_56
    throw v1
.end method

.method public setRepeatToggleModes(I)V
    .registers 2

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/a;->e(Ljava/lang/Object;)V

    throw p1
.end method

.method public setResizeMode(I)V
    .registers 2

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/a;->e(Ljava/lang/Object;)V

    throw p1
.end method

.method public setShowBuffering(I)V
    .registers 3

    iget v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->e:I

    if-eq v0, p1, :cond_6

    iput p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->e:I

    :cond_6
    return-void
.end method

.method public setShowFastForwardButton(Z)V
    .registers 2

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/a;->e(Ljava/lang/Object;)V

    throw p1
.end method

.method public setShowMultiWindowTimeBar(Z)V
    .registers 2

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/a;->e(Ljava/lang/Object;)V

    throw p1
.end method

.method public setShowNextButton(Z)V
    .registers 2

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/a;->e(Ljava/lang/Object;)V

    throw p1
.end method

.method public setShowPreviousButton(Z)V
    .registers 2

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/a;->e(Ljava/lang/Object;)V

    throw p1
.end method

.method public setShowRewindButton(Z)V
    .registers 2

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/a;->e(Ljava/lang/Object;)V

    throw p1
.end method

.method public setShowShuffleButton(Z)V
    .registers 2

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/a;->e(Ljava/lang/Object;)V

    throw p1
.end method

.method public setShowSubtitleButton(Z)V
    .registers 2

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/a;->e(Ljava/lang/Object;)V

    throw p1
.end method

.method public setShowVrButton(Z)V
    .registers 2

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/a;->e(Ljava/lang/Object;)V

    throw p1
.end method

.method public setShutterBackgroundColor(I)V
    .registers 2

    return-void
.end method

.method public setUseArtwork(Z)V
    .registers 3

    xor-int/lit8 v0, p1, 0x1

    invoke-static {v0}, Ld7/a;->d(Z)V

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->c:Z

    if-eq v0, p1, :cond_e

    iput-boolean p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->c:Z

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->b()V

    :cond_e
    return-void
.end method

.method public setUseController(Z)V
    .registers 3

    xor-int/lit8 v0, p1, 0x1

    invoke-static {v0}, Ld7/a;->d(Z)V

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->b:Z

    if-ne v0, p1, :cond_a

    return-void

    :cond_a
    iput-boolean p1, p0, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->b:Z

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/StyledPlayerView;->c()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_17

    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void

    :cond_17
    throw v0
.end method

.method public setVisibility(I)V
    .registers 2

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method
