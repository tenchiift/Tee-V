###### Class tg.f (tg.f)
.class public final Ltg/f;
.super Ltg/h;


# static fields
.field public static final synthetic j:I


# instance fields
.field public h:Lorg/videolan/libvlc/LibVLC;

.field public i:Lorg/videolan/libvlc/MediaPlayer;


# virtual methods
.method public final a()V
    .registers 5

    sget-object v0, Lhg/b;->a:Lcc/n;

    invoke-static {}, Lqg/b;->c()I

    move-result v0

    new-instance v1, Ljg/f;

    const/4 v2, 0x7

    invoke-direct {v1, p0, v2}, Ljg/f;-><init>(Ljava/lang/Object;I)V

    iget-object v2, p0, Ltg/h;->a:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-static {v2, v3, v0, v1}, Lhg/b;->d(Landroid/content/Context;IILpc/l;)V

    return-void
.end method

.method public final b()V
    .registers 2

    iget-object v0, p0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->release()V

    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    return-void
.end method

.method public final c()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->getAudioTracks()[Lorg/videolan/libvlc/MediaPlayer$TrackDescription;

    move-result-object v0

    if-eqz v0, :cond_10

    array-length v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :cond_10
    const/4 v0, 0x0

    return-object v0
.end method

.method public final d()V
    .registers 2

    iget-object v0, p0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->stop()V

    :cond_7
    iget-object v0, p0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->getVLCVout()Lorg/videolan/libvlc/interfaces/IVLCVout;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-interface {v0}, Lorg/videolan/libvlc/interfaces/IVLCVout;->detachViews()V

    :cond_14
    return-void
.end method

.method public final e()V
    .registers 2

    iget-object v0, p0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->pause()V

    :cond_7
    return-void
.end method

.method public final f()V
    .registers 2

    iget-object v0, p0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->play()V

    :cond_7
    return-void
.end method

.method public final g()Lcc/o;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcc/o<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->getCurrentVideoTrack()Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;

    move-result-object v0

    if-nez v0, :cond_c

    goto :goto_2d

    :cond_c
    iget v2, v0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->frameRateDen:I

    if-lez v2, :cond_1b

    iget v3, v0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->frameRateNum:I

    if-lez v3, :cond_1b

    int-to-double v3, v3

    int-to-double v1, v2

    div-double/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    :cond_1b
    new-instance v2, Lcc/o;

    iget v3, v0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->width:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v0, v0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->height:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {v2, v3, v0, v1}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2

    :cond_2d
    :goto_2d
    return-object v1
.end method

.method public final i(Ljava/lang/String;Lng/e;)V
    .registers 7

    iget-object v0, p0, Ltg/f;->h:Lorg/videolan/libvlc/LibVLC;

    if-nez v0, :cond_6

    goto/16 :goto_80

    :cond_6
    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, p0, Ltg/h;->d:Landroid/widget/VideoView;

    if-eqz v0, :cond_11

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_11
    iget-object v0, p0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->getVLCVout()Lorg/videolan/libvlc/interfaces/IVLCVout;

    move-result-object v0

    goto :goto_1c

    :cond_1b
    move-object v0, v1

    :goto_1c
    if-eqz v0, :cond_31

    invoke-interface {v0}, Lorg/videolan/libvlc/interfaces/IVLCVout;->areViewsAttached()Z

    move-result v2

    if-nez v2, :cond_31

    iget-object v2, p0, Ltg/h;->c:Landroid/view/SurfaceView;

    invoke-interface {v0, v2}, Lorg/videolan/libvlc/interfaces/IVLCVout;->setVideoView(Landroid/view/SurfaceView;)V

    new-instance v2, Landroidx/appcompat/widget/a0;

    invoke-direct {v2}, Landroidx/appcompat/widget/a0;-><init>()V

    invoke-interface {v0, v2}, Lorg/videolan/libvlc/interfaces/IVLCVout;->attachViews(Lorg/videolan/libvlc/interfaces/IVLCVout$OnNewVideoLayoutListener;)V

    :cond_31
    iget-object v0, p0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_38

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->stop()V

    :cond_38
    invoke-static {p2}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v0

    invoke-static {}, Lhg/b;->e()Ljava/lang/String;

    move-result-object v2

    const-string v3, "VLC/"

    invoke-static {v3, v2}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v1, p2, v2}, Lqg/e;->a(Log/m;Ljava/lang/String;Ljava/util/HashMap;Lng/e;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lorg/videolan/libvlc/Media;

    iget-object v1, p0, Ltg/f;->h:Lorg/videolan/libvlc/LibVLC;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lorg/videolan/libvlc/Media;-><init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Landroid/net/Uri;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, ":http-user-agent="

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/videolan/libvlc/Media;->addOption(Ljava/lang/String;)V

    iget-object p1, p0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz p1, :cond_6d

    invoke-virtual {p1, v0}, Lorg/videolan/libvlc/MediaPlayer;->setMedia(Lorg/videolan/libvlc/interfaces/IMedia;)V

    :cond_6d
    iget-object p1, p0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz p1, :cond_74

    invoke-virtual {p1}, Lorg/videolan/libvlc/MediaPlayer;->play()V

    :cond_74
    iget-boolean p1, p0, Ltg/h;->e:Z

    if-eqz p1, :cond_80

    iget-object p1, p0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz p1, :cond_80

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lorg/videolan/libvlc/MediaPlayer;->setVolume(I)I

    :cond_80
    :goto_80
    return-void
.end method

.method public final j()V
    .registers 2

    iget-object v0, p0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->stop()V

    :cond_7
    return-void
.end method

.method public final l()V
    .registers 3

    iget-object v0, p0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaPlayer;->getVolume()I

    move-result v0

    if-nez v0, :cond_14

    iget-object v0, p0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_1c

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Lorg/videolan/libvlc/MediaPlayer;->setVolume(I)I

    return-void

    :cond_14
    iget-object v0, p0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_1c

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/videolan/libvlc/MediaPlayer;->setVolume(I)I

    :cond_1c
    return-void
.end method

.method public final m(F)V
    .registers 4

    iget-object v0, p0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    if-eqz v0, :cond_d

    const/16 v1, 0x64

    int-to-float v1, v1

    mul-float p1, p1, v1

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Lorg/videolan/libvlc/MediaPlayer;->setVolume(I)I

    :cond_d
    return-void
.end method
