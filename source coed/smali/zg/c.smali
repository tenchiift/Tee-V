###### Class zg.c (zg.c)
.class public final Lzg/c;
.super Log/i0;

# interfaces
.implements Lorg/videolan/libvlc/MediaPlayer$EventListener;
.implements Lorg/videolan/libvlc/interfaces/IVLCVout$Callback;
.implements Lorg/videolan/libvlc/interfaces/IVLCVout$OnNewVideoLayoutListener;


# instance fields
.field public final r:Landroid/view/SurfaceView;

.field public s:Lorg/videolan/libvlc/LibVLC;

.field public volatile t:Lorg/videolan/libvlc/MediaPlayer;

.field public volatile u:Log/i0$c;

.field public volatile v:I

.field public volatile w:Z

.field public volatile x:Ljava/lang/String;

.field public y:Z

.field public final z:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public constructor <init>(Lnh/u;Lpc/a;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lnh/u;",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p1, Lnh/u;->z:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnh/u$b;

    iget-object v0, v0, Lnh/u$b;->b:Landroid/widget/FrameLayout;

    iget-object v1, p1, Lnh/u;->z:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnh/u$b;

    iget-object v2, v1, Lnh/u$b;->d:Ljava/lang/ref/WeakReference;

    const/16 v3, 0x11

    const/4 v4, -0x1

    if-eqz v2, :cond_22

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/SurfaceView;

    if-eqz v2, :cond_22

    goto :goto_3e

    :cond_22
    new-instance v2, Landroid/view/SurfaceView;

    iget-object v5, v1, Lnh/u$b;->a:Landroid/app/Activity;

    invoke-direct {v2, v5}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    iget-object v5, v1, Lnh/u$b;->b:Landroid/widget/FrameLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput v3, v6, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    sget-object v7, Lcc/r;->a:Lcc/r;

    invoke-virtual {v5, v2, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Ljava/lang/ref/WeakReference;

    invoke-direct {v5, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v5, v1, Lnh/u$b;->d:Ljava/lang/ref/WeakReference;

    :goto_3e
    invoke-direct {p0, p1, v0, v2}, Log/i0;-><init>(Lnh/u;Landroid/widget/FrameLayout;Landroid/view/SurfaceView;)V

    iget-object v0, p1, Lnh/u;->z:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnh/u$b;

    iget-object v1, v0, Lnh/u$b;->c:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_5a

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/SurfaceView;

    if-eqz v1, :cond_5a

    iget-object v2, v0, Lnh/u$b;->b:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_5a
    const/4 v1, 0x0

    iput-object v1, v0, Lnh/u$b;->c:Ljava/lang/ref/WeakReference;

    iget-object v1, v0, Lnh/u$b;->e:Lcom/google/android/exoplayer2/ui/SubtitleView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, v0, Lnh/u$b;->g:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    if-eqz v1, :cond_6b

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_6b
    iget-object v0, v0, Lnh/u$b;->h:Lcom/google/android/exoplayer/text/SubtitleLayout;

    if-eqz v0, :cond_72

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_72
    sget-object v0, Lhg/b;->a:Lcc/n;

    iget-object v0, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object v1, Lkg/g3;->q0:Lkg/g3;

    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Lkg/g3;->t(Z)J

    move-result-wide v5

    long-to-int v1, v5

    invoke-static {}, Lqg/b;->c()I

    move-result v5

    new-instance v6, Lhh/p;

    invoke-direct {v6, v2, p0, p2}, Lhh/p;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0, v1, v5, v6}, Lhg/b;->d(Landroid/content/Context;IILpc/l;)V

    iget-object p1, p1, Lnh/u;->z:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnh/u$b;

    iget-object p2, p1, Lnh/u$b;->f:Ljava/lang/ref/WeakReference;

    if-eqz p2, :cond_9f

    invoke-virtual {p2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/SurfaceView;

    if-eqz p2, :cond_9f

    goto :goto_bb

    :cond_9f
    new-instance p2, Landroid/view/SurfaceView;

    iget-object v0, p1, Lnh/u$b;->a:Landroid/app/Activity;

    invoke-direct {p2, v0}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    iget-object v0, p1, Lnh/u$b;->b:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    sget-object v2, Lcc/r;->a:Lcc/r;

    invoke-virtual {v0, p2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p1, Lnh/u$b;->f:Ljava/lang/ref/WeakReference;

    :goto_bb
    iput-object p2, p0, Lzg/c;->r:Landroid/view/SurfaceView;

    sget-object p1, Log/i0$c;->a:Log/i0$c;

    iput-object p1, p0, Lzg/c;->u:Log/i0$c;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p1, p0, Lzg/c;->z:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method


# virtual methods
.method public final A(J)V
    .registers 6

    iget-object v0, p0, Lzg/c;->s:Lorg/videolan/libvlc/LibVLC;

    if-nez v0, :cond_5

    goto :goto_11

    :cond_5
    iget-object v0, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_11

    iget-object v1, p0, Log/i0;->a:Lnh/u;

    iget-wide v1, v1, Lnh/u;->f:J

    sub-long/2addr p1, v1

    invoke-virtual {v0, p1, p2}, Lorg/videolan/libvlc/MediaPlayer;->setTime(J)J

    :cond_11
    :goto_11
    return-void
.end method

.method public final B(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lzg/c;->s:Lorg/videolan/libvlc/LibVLC;

    if-nez v0, :cond_5

    goto :goto_32

    :cond_5
    iget-object v0, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->stop()V

    :cond_c
    new-instance v0, Lorg/videolan/libvlc/Media;

    iget-object v1, p0, Lzg/c;->s:Lorg/videolan/libvlc/LibVLC;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lorg/videolan/libvlc/Media;-><init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Landroid/net/Uri;)V

    iget-object p1, p0, Lzg/c;->x:Ljava/lang/String;

    if-eqz p1, :cond_24

    const-string v1, ":http-user-agent="

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/videolan/libvlc/Media;->addOption(Ljava/lang/String;)V

    :cond_24
    iget-object p1, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz p1, :cond_2b

    invoke-virtual {p1, v0}, Lorg/videolan/libvlc/MediaPlayer;->setMedia(Lorg/videolan/libvlc/interfaces/IMedia;)V

    :cond_2b
    iget-object p1, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz p1, :cond_32

    invoke-virtual {p1}, Lorg/videolan/libvlc/MediaPlayer;->play()V

    :cond_32
    :goto_32
    return-void
.end method

.method public final E(II)V
    .registers 4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1a

    const/4 v0, 0x2

    if-eq p1, v0, :cond_12

    const/4 v0, 0x3

    if-eq p1, v0, :cond_a

    goto :goto_21

    :cond_a
    iget-object p1, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz p1, :cond_21

    invoke-virtual {p1, p2}, Lorg/videolan/libvlc/MediaPlayer;->setSpuTrack(I)Z

    return-void

    :cond_12
    iget-object p1, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz p1, :cond_21

    invoke-virtual {p1, p2}, Lorg/videolan/libvlc/MediaPlayer;->setVideoTrack(I)Z

    return-void

    :cond_1a
    iget-object p1, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz p1, :cond_21

    invoke-virtual {p1, p2}, Lorg/videolan/libvlc/MediaPlayer;->setAudioTrack(I)Z

    :cond_21
    :goto_21
    return-void
.end method

.method public final F(J)V
    .registers 6

    iget-object v0, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_b

    const-wide/16 v1, 0x3e8

    mul-long p1, p1, v1

    invoke-virtual {v0, p1, p2}, Lorg/videolan/libvlc/MediaPlayer;->setAudioDelay(J)Z

    :cond_b
    return-void
.end method

.method public final G(D)V
    .registers 4

    iget-object v0, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_8

    double-to-float p1, p1

    invoke-virtual {v0, p1}, Lorg/videolan/libvlc/MediaPlayer;->setRate(F)V

    :cond_8
    return-void
.end method

.method public final H()V
    .registers 2

    iget-object v0, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->stop()V

    :cond_7
    return-void
.end method

.method public final I()Lqg/a;
    .registers 14

    iget-object v0, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->getCurrentVideoTrack()Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;

    move-result-object v0

    goto :goto_b

    :cond_a
    move-object v0, v1

    :goto_b
    iget v2, p0, Log/i0;->i:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Log/i0;->j:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v5, Lcc/j;

    invoke-direct {v5, v2, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    if-eqz v0, :cond_24

    iget v0, v0, Lorg/videolan/libvlc/interfaces/IMedia$Track;->bitrate:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_24
    move-object v6, v1

    invoke-virtual {p0}, Lzg/c;->g()D

    move-result-wide v0

    iget-object v2, p0, Log/i0;->a:Lnh/u;

    iget v3, v2, Lnh/u;->w:I

    iget v4, v2, Lnh/u;->v:I

    iget v2, v2, Lnh/u;->u:I

    move v7, v4

    new-instance v4, Lqg/a;

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v12, 0x388

    const/4 v8, 0x0

    move-object v7, v0

    invoke-direct/range {v4 .. v12}, Lqg/a;-><init>(Lcc/j;Ljava/lang/Integer;Ljava/lang/Double;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;I)V

    return-object v4
.end method

.method public final J()V
    .registers 3

    iget-object v0, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->getVolume()I

    move-result v1

    if-nez v1, :cond_11

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Lorg/videolan/libvlc/MediaPlayer;->setVolume(I)I

    return-void

    :cond_11
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/videolan/libvlc/MediaPlayer;->setVolume(I)I

    return-void
.end method

.method public final K(Lnh/u;)Z
    .registers 6

    sget-object v0, Log/a0;->a:Log/a0;

    iget-object v0, p1, Lnh/u;->b:Lng/e;

    invoke-static {v0}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v0

    iget-object v1, p1, Lnh/u;->b:Lng/e;

    invoke-static {}, Lhg/b;->e()Ljava/lang/String;

    move-result-object v2

    const-string v3, "VLC/"

    invoke-static {v3, v2}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v0, v3, v3, v1, v2}, Lqg/e;->a(Log/m;Ljava/lang/String;Ljava/util/HashMap;Lng/e;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lzg/c;->x:Ljava/lang/String;

    iget-object v0, p1, Lnh/u;->b:Lng/e;

    invoke-static {v0}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v0

    if-eqz v0, :cond_2a

    iget-object v1, p1, Lnh/u;->b:Lng/e;

    invoke-virtual {v0, v1}, Log/m;->j(Lng/e;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2b

    :cond_2a
    move-object v0, v3

    :goto_2b
    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3a

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const-string v0, "codec does not support http referrer"

    invoke-static {p1, v0, v3}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :cond_3a
    const/4 p1, 0x1

    return p1
.end method

.method public final b()V
    .registers 3

    iget-object v0, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-nez v0, :cond_11

    iget-object v0, p0, Lzg/c;->s:Lorg/videolan/libvlc/LibVLC;

    if-eqz v0, :cond_11

    new-instance v0, Lorg/videolan/libvlc/MediaPlayer;

    iget-object v1, p0, Lzg/c;->s:Lorg/videolan/libvlc/LibVLC;

    invoke-direct {v0, v1}, Lorg/videolan/libvlc/MediaPlayer;-><init>(Lorg/videolan/libvlc/interfaces/ILibVLC;)V

    iput-object v0, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    :cond_11
    return-void
.end method

.method public final c()V
    .registers 3

    iget-object v0, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->getVLCVout()Lorg/videolan/libvlc/interfaces/IVLCVout;

    move-result-object v1

    invoke-interface {v1}, Lorg/videolan/libvlc/interfaces/IVLCVout;->detachViews()V

    invoke-interface {v1, p0}, Lorg/videolan/libvlc/interfaces/IVLCVout;->removeCallback(Lorg/videolan/libvlc/interfaces/IVLCVout$Callback;)V

    const/4 v1, 0x0

    iput-object v1, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->stop()V

    sget-object v1, Lhg/b;->a:Lcc/n;

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->release()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :cond_1b
    return-void
.end method

.method public final d()J
    .registers 5

    iget-object v0, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->getAudioDelay()J

    move-result-wide v0

    goto :goto_b

    :cond_9
    const-wide/16 v0, 0x0

    :goto_b
    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public final e()I
    .registers 2

    iget v0, p0, Lzg/c;->v:I

    return v0
.end method

.method public final f()J
    .registers 3

    iget-object v0, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->getTime()J

    move-result-wide v0

    return-wide v0

    :cond_9
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final g()D
    .registers 5

    iget-object v0, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->getCurrentVideoTrack()Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;

    move-result-object v0

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    if-eqz v0, :cond_18

    iget v1, v0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->frameRateDen:I

    if-lez v1, :cond_18

    iget v0, v0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->frameRateNum:I

    if-lez v0, :cond_18

    int-to-double v2, v0

    int-to-double v0, v1

    div-double/2addr v2, v0

    return-wide v2

    :cond_18
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    return-wide v0
.end method

.method public final k()D
    .registers 3

    iget-object v0, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->getRate()F

    move-result v0

    float-to-double v0, v0

    return-wide v0

    :cond_a
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    return-wide v0
.end method

.method public final l(I)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lqg/d;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    const/16 v1, 0xc

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eq p1, v0, :cond_61

    const/4 v0, 0x2

    if-eq p1, v0, :cond_38

    const/4 v0, 0x3

    if-eq p1, v0, :cond_f

    goto/16 :goto_89

    :cond_f
    iget-object p1, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz p1, :cond_89

    invoke-virtual {p1}, Lorg/videolan/libvlc/MediaPlayer;->getSpuTracks()[Lorg/videolan/libvlc/MediaPlayer$TrackDescription;

    move-result-object p1

    if-eqz p1, :cond_89

    new-instance v0, Ljava/util/ArrayList;

    array-length v4, p1

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(I)V

    array-length v4, p1

    :goto_20
    if-ge v2, v4, :cond_33

    aget-object v5, p1, v2

    new-instance v6, Lqg/d;

    iget v7, v5, Lorg/videolan/libvlc/MediaPlayer$TrackDescription;->id:I

    iget-object v5, v5, Lorg/videolan/libvlc/MediaPlayer$TrackDescription;->name:Ljava/lang/String;

    invoke-direct {v6, v7, v5, v1, v3}, Lqg/d;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    :cond_33
    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    goto :goto_89

    :cond_38
    iget-object p1, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz p1, :cond_89

    invoke-virtual {p1}, Lorg/videolan/libvlc/MediaPlayer;->getVideoTracks()[Lorg/videolan/libvlc/MediaPlayer$TrackDescription;

    move-result-object p1

    if-eqz p1, :cond_89

    new-instance v0, Ljava/util/ArrayList;

    array-length v4, p1

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(I)V

    array-length v4, p1

    :goto_49
    if-ge v2, v4, :cond_5c

    aget-object v5, p1, v2

    new-instance v6, Lqg/d;

    iget v7, v5, Lorg/videolan/libvlc/MediaPlayer$TrackDescription;->id:I

    iget-object v5, v5, Lorg/videolan/libvlc/MediaPlayer$TrackDescription;->name:Ljava/lang/String;

    invoke-direct {v6, v7, v5, v1, v3}, Lqg/d;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_49

    :cond_5c
    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    goto :goto_89

    :cond_61
    iget-object p1, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz p1, :cond_89

    invoke-virtual {p1}, Lorg/videolan/libvlc/MediaPlayer;->getAudioTracks()[Lorg/videolan/libvlc/MediaPlayer$TrackDescription;

    move-result-object p1

    if-eqz p1, :cond_89

    new-instance v0, Ljava/util/ArrayList;

    array-length v4, p1

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(I)V

    array-length v4, p1

    :goto_72
    if-ge v2, v4, :cond_85

    aget-object v5, p1, v2

    new-instance v6, Lqg/d;

    iget v7, v5, Lorg/videolan/libvlc/MediaPlayer$TrackDescription;->id:I

    iget-object v5, v5, Lorg/videolan/libvlc/MediaPlayer$TrackDescription;->name:Ljava/lang/String;

    invoke-direct {v6, v7, v5, v1, v3}, Lqg/d;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_72

    :cond_85
    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    :cond_89
    :goto_89
    if-nez v3, :cond_8e

    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1

    :cond_8e
    return-object v3
.end method

.method public final m()Log/i0$c;
    .registers 2

    iget-object v0, p0, Lzg/c;->u:Log/i0$c;

    return-object v0
.end method

.method public final onEvent(Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;)V
    .registers 7

    check-cast p1, Lorg/videolan/libvlc/MediaPlayer$Event;

    sget-object v0, Log/i0$c;->c:Log/i0$c;

    iget v1, p1, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->type:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_b2

    :pswitch_b
    sget-object p1, Lag/g0;->c:Lcc/n;

    return-void

    :pswitch_e
    sget-object p1, Lag/g0;->c:Lcc/n;

    return-void

    :pswitch_11
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lorg/videolan/libvlc/MediaPlayer$Event;->getEsChangedType()I

    return-void

    :pswitch_17
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lorg/videolan/libvlc/MediaPlayer$Event;->getEsChangedType()I

    return-void

    :pswitch_1d
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0, v3}, Log/i0;->u(Z)V

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance p1, Lzg/b;

    invoke-direct {p1, p0}, Lzg/b;-><init>(Lzg/c;)V

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_42

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_42
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :pswitch_4e
    sget-object p1, Lag/g0;->c:Lcc/n;

    return-void

    :pswitch_51
    invoke-virtual {p1}, Lorg/videolan/libvlc/MediaPlayer$Event;->getPausable()Z

    move-result p1

    iput-boolean p1, p0, Lzg/c;->y:Z

    return-void

    :pswitch_58
    invoke-virtual {p1}, Lorg/videolan/libvlc/MediaPlayer$Event;->getSeekable()Z

    return-void

    :pswitch_5c
    sget-object p1, Lag/g0;->c:Lcc/n;

    return-void

    :pswitch_5f
    sget-object p1, Lag/g0;->c:Lcc/n;

    return-void

    :pswitch_62
    sget-object p1, Lag/g0;->c:Lcc/n;

    iget-object p1, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz p1, :cond_6b

    invoke-virtual {p1}, Lorg/videolan/libvlc/MediaPlayer;->stop()V

    :cond_6b
    iget-object p1, p0, Log/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v3}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void

    :pswitch_76
    sget-object p1, Lag/g0;->c:Lcc/n;

    sget-object p1, Log/i0$c;->d:Log/i0$c;

    iput-object p1, p0, Lzg/c;->u:Log/i0$c;

    iget-object p1, p0, Log/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const-string v0, "ended"

    invoke-virtual {p1, v0, v2}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void

    :pswitch_86
    sget-object p1, Lag/g0;->c:Lcc/n;

    return-void

    :pswitch_89
    iput-boolean v2, p0, Lzg/c;->w:Z

    return-void

    :pswitch_8c
    sget-object p1, Lag/g0;->c:Lcc/n;

    iput-object v0, p0, Lzg/c;->u:Log/i0$c;

    iput-boolean v3, p0, Lzg/c;->w:Z

    return-void

    :pswitch_93
    sget-object v1, Lag/g0;->c:Lcc/n;

    sget-object v1, Log/i0$c;->b:Log/i0$c;

    iput-object v1, p0, Lzg/c;->u:Log/i0$c;

    invoke-virtual {p1}, Lorg/videolan/libvlc/MediaPlayer$Event;->getBuffering()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lzg/c;->v:I

    iget p1, p0, Lzg/c;->v:I

    const/16 v2, 0x64

    if-lt p1, v2, :cond_a7

    goto :goto_a8

    :cond_a7
    move-object v0, v1

    :goto_a8
    iput-object v0, p0, Lzg/c;->u:Log/i0$c;

    return-void

    :pswitch_ab
    sget-object p1, Lag/g0;->c:Lcc/n;

    return-void

    :pswitch_ae
    sget-object p1, Lag/g0;->c:Lcc/n;

    return-void

    nop

    :pswitch_data_b2
    .packed-switch 0x100
        :pswitch_ae
        :pswitch_b
        :pswitch_ab
        :pswitch_93
        :pswitch_8c
        :pswitch_89
        :pswitch_86
        :pswitch_b
        :pswitch_b
        :pswitch_76
        :pswitch_62
        :pswitch_5f
        :pswitch_5c
        :pswitch_58
        :pswitch_51
        :pswitch_b
        :pswitch_b
        :pswitch_4e
        :pswitch_1d
        :pswitch_b
        :pswitch_17
        :pswitch_11
        :pswitch_e
    .end packed-switch
.end method

.method public final onNewVideoLayout(Lorg/videolan/libvlc/interfaces/IVLCVout;IIIIII)V
    .registers 8

    if-ne p2, p3, :cond_5

    if-nez p2, :cond_5

    return-void

    :cond_5
    iput p2, p0, Log/i0;->g:I

    iput p3, p0, Log/i0;->h:I

    iput p4, p0, Log/i0;->i:I

    iput p5, p0, Log/i0;->j:I

    iput p6, p0, Log/i0;->k:I

    iput p7, p0, Log/i0;->l:I

    invoke-virtual {p0}, Log/i0;->a()V

    return-void
.end method

.method public final onSurfacesCreated(Lorg/videolan/libvlc/interfaces/IVLCVout;)V
    .registers 2

    return-void
.end method

.method public final onSurfacesDestroyed(Lorg/videolan/libvlc/interfaces/IVLCVout;)V
    .registers 2

    return-void
.end method

.method public final q()Z
    .registers 2

    iget-boolean v0, p0, Lzg/c;->w:Z

    return v0
.end method

.method public final r()Z
    .registers 2

    iget-object v0, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final s()V
    .registers 3

    iget-object v0, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_15

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->d:Lah/p2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->g()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/videolan/libvlc/MediaPlayer;->setVolume(I)I

    :cond_15
    return-void
.end method

.method public final t()V
    .registers 2

    sget-object v0, Lhg/b;->a:Lcc/n;

    iget-object v0, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->stop()V

    :cond_9
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-void
.end method

.method public final w(Z)V
    .registers 4

    if-nez p1, :cond_e

    iget-object v0, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->isPlaying()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    goto :goto_18

    :cond_e
    invoke-super {p0, p1}, Log/i0;->w(Z)V

    iget-object p1, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz p1, :cond_18

    invoke-virtual {p1}, Lorg/videolan/libvlc/MediaPlayer;->play()V

    :cond_18
    :goto_18
    return-void
.end method

.method public final y(Ljava/lang/String;)Z
    .registers 12

    iget-object v0, p0, Lzg/c;->s:Lorg/videolan/libvlc/LibVLC;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    const-string v0, "unknown"

    iput-object v0, p0, Log/i0;->m:Ljava/lang/String;

    iget-object v2, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    const/4 v0, 0x0

    iput-object v0, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    iget-object v0, p0, Lzg/c;->z:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v3

    new-instance v5, Lorg/videolan/libvlc/MediaPlayer;

    iget-object v0, p0, Lzg/c;->s:Lorg/videolan/libvlc/LibVLC;

    invoke-direct {v5, v0}, Lorg/videolan/libvlc/MediaPlayer;-><init>(Lorg/videolan/libvlc/interfaces/ILibVLC;)V

    const/4 v7, 0x1

    :try_start_1d
    invoke-virtual {v5, p0}, Lorg/videolan/libvlc/MediaPlayer;->setEventListener(Lorg/videolan/libvlc/MediaPlayer$EventListener;)V

    invoke-virtual {v5}, Lorg/videolan/libvlc/MediaPlayer;->getVLCVout()Lorg/videolan/libvlc/interfaces/IVLCVout;

    move-result-object v0

    invoke-interface {v0}, Lorg/videolan/libvlc/interfaces/IVLCVout;->areViewsAttached()Z

    move-result v1

    if-nez v1, :cond_68

    iget-object v1, p0, Log/i0;->c:Landroid/view/SurfaceView;

    invoke-interface {v0, v1}, Lorg/videolan/libvlc/interfaces/IVLCVout;->setVideoView(Landroid/view/SurfaceView;)V

    iget-object v1, p0, Lzg/c;->r:Landroid/view/SurfaceView;

    invoke-virtual {v1, v7}, Landroid/view/SurfaceView;->setZOrderMediaOverlay(Z)V

    iget-object v1, p0, Lzg/c;->r:Landroid/view/SurfaceView;

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    const/4 v4, -0x2

    invoke-interface {v1, v4}, Landroid/view/SurfaceHolder;->setFormat(I)V

    sget-object v1, Lkg/g3;->P3:Lkg/g3;

    invoke-virtual {v1, v7}, Lkg/g3;->t(Z)J

    move-result-wide v8

    long-to-int v1, v8

    if-ltz v1, :cond_4f

    iget-object v1, p0, Lzg/c;->r:Landroid/view/SurfaceView;

    invoke-interface {v0, v1}, Lorg/videolan/libvlc/interfaces/IVLCVout;->setSubtitlesView(Landroid/view/SurfaceView;)V

    goto :goto_4f

    :catch_4d
    move-exception v0

    goto :goto_65

    :cond_4f
    :goto_4f
    iget-wide v8, p0, Log/i0;->e:D

    invoke-static {v8, v9}, La4/b;->l(D)I

    move-result v1

    iget-wide v8, p0, Log/i0;->f:D

    invoke-static {v8, v9}, La4/b;->l(D)I

    move-result v4

    invoke-interface {v0, v1, v4}, Lorg/videolan/libvlc/interfaces/IVLCVout;->setWindowSize(II)V

    invoke-interface {v0, p0}, Lorg/videolan/libvlc/interfaces/IVLCVout;->addCallback(Lorg/videolan/libvlc/interfaces/IVLCVout$Callback;)V

    invoke-interface {v0, p0}, Lorg/videolan/libvlc/interfaces/IVLCVout;->attachViews(Lorg/videolan/libvlc/interfaces/IVLCVout$OnNewVideoLayoutListener;)V
    :try_end_64
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_64} :catch_4d

    goto :goto_68

    :goto_65
    invoke-static {v0}, Log/b0;->b(Ljava/lang/Exception;)V

    :cond_68
    :goto_68
    iput-boolean v7, p0, Lzg/c;->y:Z

    new-instance v1, Lzg/a;

    move-object v4, p0

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lzg/a;-><init>(Lorg/videolan/libvlc/MediaPlayer;ILzg/c;Lorg/videolan/libvlc/MediaPlayer;Ljava/lang/String;)V

    sget-object p1, Lhg/b;->a:Lcc/n;

    invoke-virtual {v1}, Lzg/a;->invoke()Ljava/lang/Object;

    return v7
.end method

.method public final z(Z)V
    .registers 3

    invoke-super {p0, p1}, Log/i0;->z(Z)V

    const/4 v0, 0x1

    if-ne p1, v0, :cond_14

    iget-boolean p1, p0, Lzg/c;->y:Z

    if-eqz p1, :cond_13

    iget-object p1, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lorg/videolan/libvlc/MediaPlayer;->pause()V

    :cond_11
    iput-boolean v0, p0, Lzg/c;->w:Z

    :cond_13
    return-void

    :cond_14
    iget-object p1, p0, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Lorg/videolan/libvlc/MediaPlayer;->play()V

    :cond_1b
    const/4 p1, 0x0

    iput-boolean p1, p0, Lzg/c;->w:Z

    return-void
.end method

###### Class zg.a (zg.a)
.class public final synthetic Lzg/a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lorg/videolan/libvlc/MediaPlayer;

.field public final synthetic b:I

.field public final synthetic c:Lzg/c;

.field public final synthetic d:Lorg/videolan/libvlc/MediaPlayer;

.field public final synthetic e:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lorg/videolan/libvlc/MediaPlayer;ILzg/c;Lorg/videolan/libvlc/MediaPlayer;Ljava/lang/String;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lzg/a;->a:Lorg/videolan/libvlc/MediaPlayer;

    iput p2, p0, Lzg/a;->b:I

    iput-object p3, p0, Lzg/a;->c:Lzg/c;

    iput-object p4, p0, Lzg/a;->d:Lorg/videolan/libvlc/MediaPlayer;

    iput-object p5, p0, Lzg/a;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Lzg/a;->a:Lorg/videolan/libvlc/MediaPlayer;

    iget v1, p0, Lzg/a;->b:I

    iget-object v2, p0, Lzg/a;->c:Lzg/c;

    iget-object v3, p0, Lzg/a;->d:Lorg/videolan/libvlc/MediaPlayer;

    iget-object v4, p0, Lzg/a;->e:Ljava/lang/String;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->stop()V

    :cond_f
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->release()V

    :cond_14
    iget-object v0, v2, Lzg/c;->z:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-eq v1, v0, :cond_22

    invoke-virtual {v3}, Lorg/videolan/libvlc/MediaPlayer;->release()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_22
    iput-object v3, v2, Lzg/c;->t:Lorg/videolan/libvlc/MediaPlayer;

    new-instance v0, Lorg/videolan/libvlc/Media;

    iget-object v1, v2, Lzg/c;->s:Lorg/videolan/libvlc/LibVLC;

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v0, v1, v4}, Lorg/videolan/libvlc/Media;-><init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Landroid/net/Uri;)V

    iget-object v1, v2, Lzg/c;->x:Ljava/lang/String;

    if-eqz v1, :cond_3c

    const-string v2, ":http-user-agent="

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/videolan/libvlc/Media;->addOption(Ljava/lang/String;)V

    :cond_3c
    invoke-virtual {v3, v0}, Lorg/videolan/libvlc/MediaPlayer;->setMedia(Lorg/videolan/libvlc/interfaces/IMedia;)V

    invoke-virtual {v3}, Lorg/videolan/libvlc/MediaPlayer;->play()V

    sget-object v0, Lkg/g3;->s1:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_5a

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->g()I

    move-result v0

    goto :goto_5c

    :cond_5a
    const/16 v0, 0x64

    :goto_5c
    invoke-virtual {v3, v0}, Lorg/videolan/libvlc/MediaPlayer;->setVolume(I)I

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
