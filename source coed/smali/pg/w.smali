###### Class pg.w (pg.w)
.class public final Lpg/w;
.super Log/i0;


# instance fields
.field public r:Landroid/media/MediaPlayer;

.field public final s:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

.field public t:Ljava/lang/String;

.field public u:Ljava/lang/Object;

.field public v:Z

.field public w:Z

.field public x:Z


# direct methods
.method public constructor <init>(Lnh/u;)V
    .registers 10

    iget-object v0, p1, Lnh/u;->z:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnh/u$b;

    iget-object v0, v0, Lnh/u$b;->b:Landroid/widget/FrameLayout;

    iget-object v1, p1, Lnh/u;->z:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnh/u$b;

    iget-object v3, v2, Lnh/u$b;->g:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    const/4 v4, 0x0

    if-eqz v3, :cond_18

    goto :goto_33

    :cond_18
    new-instance v3, Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    iget-object v5, v2, Lnh/u$b;->a:Landroid/app/Activity;

    const/4 v6, 0x6

    invoke-direct {v3, v5, v4, v6}, Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iget-object v5, v2, Lnh/u$b;->b:Landroid/widget/FrameLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0x11

    iput v7, v6, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    sget-object v7, Lcc/r;->a:Lcc/r;

    invoke-virtual {v5, v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v3, v2, Lnh/u$b;->g:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    :goto_33
    invoke-direct {p0, p1, v0, v3}, Log/i0;-><init>(Lnh/u;Landroid/widget/FrameLayout;Landroid/view/SurfaceView;)V

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnh/u$b;

    iget-object v0, p1, Lnh/u$b;->c:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_4d

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceView;

    if-eqz v0, :cond_4d

    iget-object v1, p1, Lnh/u$b;->b:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_4d
    iput-object v4, p1, Lnh/u$b;->c:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Lnh/u$b;->c()V

    iget-object v0, p1, Lnh/u$b;->e:Lcom/google/android/exoplayer2/ui/SubtitleView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p1, Lnh/u$b;->g:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    if-eqz v0, :cond_61

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_61
    iget-object p1, p1, Lnh/u$b;->h:Lcom/google/android/exoplayer/text/SubtitleLayout;

    if-eqz p1, :cond_68

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_68
    iput-object v3, p0, Lpg/w;->s:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    sget-object p1, Ldc/v;->a:Ldc/v;

    iput-object p1, p0, Lpg/w;->u:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final A(J)V
    .registers 6

    iget-object v0, p0, Lpg/w;->r:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_d

    iget-object v1, p0, Log/i0;->a:Lnh/u;

    iget-wide v1, v1, Lnh/u;->f:J

    sub-long/2addr p1, v1

    long-to-int p2, p1

    invoke-virtual {v0, p2}, Landroid/media/MediaPlayer;->seekTo(I)V

    :cond_d
    return-void
.end method

.method public final B(Ljava/lang/String;)V
    .registers 2

    invoke-virtual {p0, p1}, Lpg/w;->y(Ljava/lang/String;)Z

    return-void
.end method

.method public final E(II)V
    .registers 3

    iget-object p1, p0, Lpg/w;->r:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_7

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->selectTrack(I)V

    :cond_7
    return-void
.end method

.method public final G(D)V
    .registers 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_15

    iget-object v0, p0, Lpg/w;->r:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getPlaybackParams()Landroid/media/PlaybackParams;

    move-result-object v1

    double-to-float p1, p1

    invoke-virtual {v1, p1}, Landroid/media/PlaybackParams;->setSpeed(F)Landroid/media/PlaybackParams;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setPlaybackParams(Landroid/media/PlaybackParams;)V

    :cond_15
    return-void
.end method

.method public final H()V
    .registers 2

    iget-object v0, p0, Lpg/w;->s:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V

    return-void
.end method

.method public final I()Lqg/a;
    .registers 12

    iget v0, p0, Log/i0;->g:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Log/i0;->h:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v3, Lcc/j;

    invoke-direct {v3, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    const/4 v2, 0x0

    if-lt v0, v1, :cond_55

    const-string v0, "channel-count"

    :try_start_1a
    iget-object v1, p0, Lpg/w;->r:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_55

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getTrackInfo()[Landroid/media/MediaPlayer$TrackInfo;

    move-result-object v1

    if-nez v1, :cond_25

    goto :goto_55

    :cond_25
    iget-object v4, p0, Lpg/w;->r:Landroid/media/MediaPlayer;

    if-eqz v4, :cond_55

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->getSelectedTrack(I)I

    move-result v4

    if-ltz v4, :cond_55

    array-length v5, v1

    if-ge v4, v5, :cond_55

    aget-object v5, v1, v4

    invoke-virtual {v5}, Landroid/media/MediaPlayer$TrackInfo;->getFormat()Landroid/media/MediaFormat;

    move-result-object v5

    if-eqz v5, :cond_55

    aget-object v5, v1, v4

    invoke-virtual {v5}, Landroid/media/MediaPlayer$TrackInfo;->getFormat()Landroid/media/MediaFormat;

    move-result-object v5

    invoke-virtual {v5, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_55

    aget-object v1, v1, v4

    invoke-virtual {v1}, Landroid/media/MediaPlayer$TrackInfo;->getFormat()Landroid/media/MediaFormat;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_55} :catch_55

    :catch_55
    :cond_55
    :goto_55
    move-object v6, v2

    invoke-virtual {p0}, Lpg/w;->g()D

    move-result-wide v0

    iget-object v2, p0, Log/i0;->a:Lnh/u;

    iget v4, v2, Lnh/u;->w:I

    iget v5, v2, Lnh/u;->v:I

    iget v2, v2, Lnh/u;->u:I

    move v7, v2

    new-instance v2, Lqg/a;

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v10, 0x382

    const/4 v4, 0x0

    move-object v5, v0

    move-object v7, v1

    invoke-direct/range {v2 .. v10}, Lqg/a;-><init>(Lcc/j;Ljava/lang/Integer;Ljava/lang/Double;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;I)V

    return-object v2
.end method

.method public final J()V
    .registers 3

    iget-boolean v0, p0, Lpg/w;->v:Z

    xor-int/lit8 v1, v0, 0x1

    iput-boolean v1, p0, Lpg/w;->v:Z

    if-eqz v0, :cond_12

    iget-object v0, p0, Lpg/w;->r:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1d

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    return-void

    :cond_12
    const/4 v0, 0x1

    if-ne v1, v0, :cond_1e

    iget-object v0, p0, Lpg/w;->r:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1d

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    :cond_1d
    return-void

    :cond_1e
    new-instance v0, Lcc/h;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0
.end method

.method public final K(Lnh/u;)Z
    .registers 4

    iget-boolean v0, p0, Lpg/w;->x:Z

    if-eqz v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    sget-object v0, Log/a0;->a:Log/a0;

    iget-object v0, p1, Lnh/u;->b:Lng/e;

    invoke-static {v0}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    iget-object p1, p1, Lnh/u;->b:Lng/e;

    invoke-virtual {v0, p1}, Log/m;->j(Lng/e;)Ljava/lang/String;

    move-result-object p1

    goto :goto_19

    :cond_18
    move-object p1, v1

    :goto_19
    iput-object p1, p0, Lpg/w;->t:Ljava/lang/String;

    sget-object p1, Lag/k;->a:Lcc/n;

    if-eqz v0, :cond_34

    iget-object p1, v0, Log/m;->a:Log/a0$a;

    if-eqz p1, :cond_24

    goto :goto_25

    :cond_24
    move-object p1, v1

    :goto_25
    if-eqz p1, :cond_34

    iget-object p1, p1, Log/a0$a;->m:Lag/z;

    if-eqz p1, :cond_34

    const-string v0, "http"

    invoke-virtual {p1, v0}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    :cond_34
    invoke-static {v1}, Lag/k;->j(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lpg/w;->u:Ljava/lang/Object;

    const/4 p1, 0x1

    return p1
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lpg/w;->x:Z

    return-void
.end method

.method public final c()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lpg/w;->r:Landroid/media/MediaPlayer;

    return-void
.end method

.method public final e()I
    .registers 2

    iget-object v0, p0, Lpg/w;->s:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getBufferPercentage()I

    move-result v0

    return v0
.end method

.method public final f()J
    .registers 4

    const-wide/16 v0, 0x0

    :try_start_2
    iget-object v2, p0, Lpg/w;->r:Landroid/media/MediaPlayer;

    if-eqz v2, :cond_b

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_a} :catch_b

    int-to-long v0, v0

    :catch_b
    :cond_b
    return-wide v0
.end method

.method public final g()D
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    const/4 v2, 0x0

    if-lt v0, v1, :cond_37

    :try_start_7
    iget-object v0, p0, Lpg/w;->r:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getMetrics()Landroid/os/PersistableBundle;

    move-result-object v0

    if-eqz v0, :cond_18

    const-string v1, "android.media.mediaplayer.frames"

    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_19

    :cond_18
    move-object v0, v2

    :goto_19
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_20

    check-cast v0, Ljava/lang/Integer;

    goto :goto_21

    :cond_20
    move-object v0, v2

    :goto_21
    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_30

    :catch_2d
    nop

    goto :goto_37

    :cond_2f
    move-object v0, v2

    :goto_30
    if-eqz v0, :cond_37

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_36} :catch_2d

    return-wide v0

    :cond_37
    :goto_37
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_57

    :try_start_3d
    iget-object v0, p0, Lpg/w;->r:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_50

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getSyncParams()Landroid/media/SyncParams;

    move-result-object v0

    if-eqz v0, :cond_50

    invoke-virtual {v0}, Landroid/media/SyncParams;->getFrameRate()F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    :cond_50
    if-eqz v2, :cond_57

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_56} :catch_57

    return-wide v0

    :catch_57
    :cond_57
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final k()D
    .registers 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    if-lt v0, v1, :cond_18

    :try_start_8
    iget-object v0, p0, Lpg/w;->r:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getPlaybackParams()Landroid/media/PlaybackParams;

    move-result-object v0

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Landroid/media/PlaybackParams;->getSpeed()F

    move-result v0
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_16} :catch_18

    float-to-double v0, v0

    return-wide v0

    :catch_18
    :cond_18
    return-wide v2
.end method

.method public final l(I)Ljava/util/List;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lqg/d;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lpg/w;->r:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_e

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getTrackInfo()[Landroid/media/MediaPlayer$TrackInfo;

    move-result-object v1
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_9} :catch_a

    goto :goto_f

    :catch_a
    move-exception v1

    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_e
    move-object v1, v0

    :goto_f
    if-nez v1, :cond_14

    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1

    :cond_14
    const/4 v2, -0x1

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eq p1, v3, :cond_27

    if-eq p1, v4, :cond_24

    const/4 v3, 0x3

    if-eq p1, v3, :cond_20

    const/4 p1, -0x1

    goto :goto_29

    :cond_20
    const/4 v2, 0x4

    const/4 p1, 0x4

    const/4 v2, 0x3

    goto :goto_29

    :cond_24
    const/4 p1, -0x1

    const/4 v2, 0x1

    goto :goto_29

    :cond_27
    const/4 p1, -0x1

    const/4 v2, 0x2

    :goto_29
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    array-length v4, v1

    const/4 v5, 0x0

    :goto_30
    if-ge v5, v4, :cond_6d

    aget-object v6, v1, v5

    invoke-virtual {v6}, Landroid/media/MediaPlayer$TrackInfo;->getTrackType()I

    move-result v7

    if-eq v7, v2, :cond_40

    invoke-virtual {v6}, Landroid/media/MediaPlayer$TrackInfo;->getTrackType()I

    move-result v7

    if-ne v7, p1, :cond_6a

    :cond_40
    new-instance v7, Lqg/d;

    invoke-virtual {v6}, Landroid/media/MediaPlayer$TrackInfo;->getLanguage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6}, Landroid/media/MediaPlayer$TrackInfo;->getFormat()Landroid/media/MediaFormat;

    move-result-object v6

    if-nez v6, :cond_4e

    const-string v6, ""

    :cond_4e
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " "

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/16 v8, 0xc

    invoke-direct {v7, v5, v6, v8, v0}, Lqg/d;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6a
    add-int/lit8 v5, v5, 0x1

    goto :goto_30

    :cond_6d
    return-object v3
.end method

.method public final m()Log/i0$c;
    .registers 2

    iget-object v0, p0, Lpg/w;->s:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object v0, Log/i0$c;->c:Log/i0$c;

    return-object v0

    :cond_b
    iget-boolean v0, p0, Lpg/w;->w:Z

    if-eqz v0, :cond_12

    sget-object v0, Log/i0$c;->b:Log/i0$c;

    return-object v0

    :cond_12
    sget-object v0, Log/i0$c;->a:Log/i0$c;

    return-object v0
.end method

.method public final q()Z
    .registers 2

    iget-object v0, p0, Lpg/w;->s:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final r()Z
    .registers 2

    iget-object v0, p0, Lpg/w;->r:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final s()V
    .registers 3

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->g()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    iget-object v1, p0, Lpg/w;->r:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_19

    invoke-virtual {v1, v0, v0}, Landroid/media/MediaPlayer;->setVolume(FF)V

    :cond_19
    return-void
.end method

.method public final t()V
    .registers 2

    iget-object v0, p0, Lpg/w;->s:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V

    return-void
.end method

.method public final w(Z)V
    .registers 3

    if-nez p1, :cond_b

    iget-object v0, p0, Lpg/w;->s:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    :cond_b
    invoke-super {p0, p1}, Log/i0;->w(Z)V

    return-void
.end method

.method public final y(Ljava/lang/String;)Z
    .registers 8

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, p0, Lpg/w;->s:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V

    const-string v1, "unknown"

    iput-object v1, p0, Log/i0;->m:Ljava/lang/String;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iget-object v2, p0, Lpg/w;->u:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    sget-object v2, Log/a0;->a:Log/a0;

    iget-object v2, p0, Log/i0;->a:Lnh/u;

    iget-object v3, v2, Lnh/u;->b:Lng/e;

    invoke-static {v3}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v3

    const/4 v4, 0x0

    iget-object v5, v2, Lnh/u;->b:Lng/e;

    invoke-static {v3, v4, v4, v5, v4}, Lqg/e;->a(Log/m;Ljava/lang/String;Ljava/util/HashMap;Lng/e;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "User-Agent"

    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, p0, Lpg/w;->t:Ljava/lang/String;

    if-eqz v3, :cond_34

    const-string v4, "Referer"

    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_34
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri;->getUserInfo()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_65

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_65

    const-string v4, "UTF-8"

    invoke-static {v3, v4}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    const/4 v5, 0x0

    invoke-static {v3, v5}, Landroid/util/Base64;->encode([BI)[B

    move-result-object v3

    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v3, "Basic "

    invoke-virtual {v3, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Authorization"

    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_65
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1, v1}, Landroid/widget/VideoView;->setVideoURI(Landroid/net/Uri;Ljava/util/Map;)V

    new-instance p1, Lpg/r;

    invoke-direct {p1, p0}, Lpg/r;-><init>(Lpg/w;)V

    invoke-virtual {v0, p1}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    new-instance p1, Lpg/s;

    invoke-direct {p1, p0}, Lpg/s;-><init>(Lpg/w;)V

    invoke-virtual {v0, p1}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    new-instance p1, Lpg/t;

    invoke-direct {p1, p0}, Lpg/t;-><init>(Lpg/w;)V

    invoke-virtual {v0, p1}, Landroid/widget/VideoView;->setOnInfoListener(Landroid/media/MediaPlayer$OnInfoListener;)V

    new-instance p1, Lpg/u;

    invoke-direct {p1, p0}, Lpg/u;-><init>(Lpg/w;)V

    invoke-virtual {v0, p1}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object p1, v2, Lnh/u;->z:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnh/u$b;

    invoke-virtual {p1}, Lnh/u$b;->a()Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;

    move-result-object p1

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->a()V

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    const/4 p1, 0x1

    return p1
.end method

.method public final z(Z)V
    .registers 3

    invoke-super {p0, p1}, Log/i0;->z(Z)V

    iget-object v0, p0, Lpg/w;->s:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    if-eqz p1, :cond_b

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V

    return-void

    :cond_b
    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    return-void
.end method

###### Class pg.w.a (pg.w$a)
.class public final Lpg/w$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lpg/w;


# direct methods
.method public constructor <init>(Lpg/w;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/w$a;->a:Lpg/w;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lpg/w$a;->a:Lpg/w;

    iget-object v0, v0, Log/i0;->a:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/PlayerActivity;->z()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class pg.r (pg.r)
.class public final synthetic Lpg/r;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# instance fields
.field public final synthetic a:Lpg/w;


# direct methods
.method public synthetic constructor <init>(Lpg/w;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/r;->a:Lpg/w;

    return-void
.end method


# virtual methods
.method public final onPrepared(Landroid/media/MediaPlayer;)V
    .registers 5

    iget-object v0, p0, Lpg/r;->a:Lpg/w;

    iput-object p1, v0, Lpg/w;->r:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v1

    iput v1, v0, Log/i0;->g:I

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v1

    iput v1, v0, Log/i0;->h:I

    iget v2, v0, Log/i0;->g:I

    iput v2, v0, Log/i0;->i:I

    iput v1, v0, Log/i0;->j:I

    const/4 v1, 0x1

    iput v1, v0, Log/i0;->l:I

    iput v1, v0, Log/i0;->k:I

    invoke-virtual {v0}, Log/i0;->a()V

    sget-object v2, Lkg/g3;->P3:Lkg/g3;

    invoke-virtual {v2, v1}, Lkg/g3;->t(Z)J

    move-result-wide v1

    long-to-int v2, v1

    if-ltz v2, :cond_2f

    new-instance v1, Lpg/v;

    invoke-direct {v1, v0}, Lpg/v;-><init>(Lpg/w;)V

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->setOnTimedTextListener(Landroid/media/MediaPlayer$OnTimedTextListener;)V

    :cond_2f
    return-void
.end method

###### Class pg.v (pg.v)
.class public final synthetic Lpg/v;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnTimedTextListener;


# instance fields
.field public final synthetic a:Lpg/w;


# direct methods
.method public synthetic constructor <init>(Lpg/w;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/v;->a:Lpg/w;

    return-void
.end method


# virtual methods
.method public final onTimedText(Landroid/media/MediaPlayer;Landroid/media/TimedText;)V
    .registers 6

    iget-object p1, p0, Lpg/v;->a:Lpg/w;

    iget-object p1, p1, Log/i0;->a:Lnh/u;

    const/4 v0, 0x0

    if-eqz p2, :cond_c

    invoke-virtual {p2}, Landroid/media/TimedText;->getText()Ljava/lang/String;

    move-result-object p2

    goto :goto_d

    :cond_c
    move-object p2, v0

    :goto_d
    invoke-static {p2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_15

    const-string p2, ""

    :cond_15
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_36

    iget-object p1, p1, Lnh/u;->z:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnh/u$b;

    invoke-virtual {p1}, Lnh/u$b;->a()Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;

    move-result-object p1

    new-instance v1, Lxg/e;

    const/16 v2, 0x1e

    invoke-direct {v1, p2, v0, v2}, Lxg/e;-><init>(Ljava/lang/CharSequence;Ljava/lang/Integer;I)V

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->b(Ljava/util/List;)V

    return-void

    :cond_36
    iget-object p1, p1, Lnh/u;->z:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnh/u$b;

    invoke-virtual {p1}, Lnh/u$b;->a()Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;

    move-result-object p1

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->a()V

    return-void
.end method

###### Class pg.s (pg.s)
.class public final synthetic Lpg/s;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic a:Lpg/w;


# direct methods
.method public synthetic constructor <init>(Lpg/w;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/s;->a:Lpg/w;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .registers 8

    iget-object p1, p0, Lpg/s;->a:Lpg/w;

    const-string v0, "?"

    const/4 v1, 0x1

    if-eq p2, v1, :cond_19

    const/16 v2, 0x64

    if-eq p2, v2, :cond_14

    const/16 v2, 0xc8

    if-eq p2, v2, :cond_11

    move-object v2, v0

    goto :goto_1b

    :cond_11
    const-string v2, "not valid progressive"

    goto :goto_1b

    :cond_14
    iput-boolean v1, p1, Lpg/w;->x:Z

    const-string v2, "server died"

    goto :goto_1b

    :cond_19
    const-string v2, "unspecified"

    :goto_1b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " ("

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, -0x7fffffff

    if-eq p3, v3, :cond_56

    const/16 v3, -0x3f2

    if-eq p3, v3, :cond_53

    const/16 v3, -0x3ef

    if-eq p3, v3, :cond_50

    const/16 v3, -0x3ec

    if-eq p3, v3, :cond_4d

    const/16 v3, -0x6e

    if-eq p3, v3, :cond_4a

    goto :goto_58

    :cond_4a
    const-string v0, "timeout"

    goto :goto_58

    :cond_4d
    const-string v0, "network io error"

    goto :goto_58

    :cond_50
    const-string v0, "malformed stream"

    goto :goto_58

    :cond_53
    const-string v0, "not supported"

    goto :goto_58

    :cond_56
    const-string v0, "system error"

    :goto_58
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " + ("

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sget-object p3, Lag/g0;->c:Lcc/n;

    iget-object p1, p1, Log/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const-string p3, "media error "

    const-string v0, " "

    invoke-static {p3, v2, v0, p2}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return v1
.end method

###### Class pg.t (pg.t)
.class public final synthetic Lpg/t;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnInfoListener;


# instance fields
.field public final synthetic a:Lpg/w;


# direct methods
.method public synthetic constructor <init>(Lpg/w;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/t;->a:Lpg/w;

    return-void
.end method


# virtual methods
.method public final onInfo(Landroid/media/MediaPlayer;II)Z
    .registers 8

    iget-object p1, p0, Lpg/t;->a:Lpg/w;

    iget-object p3, p1, Log/i0;->a:Lnh/u;

    const/4 v0, 0x3

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq p2, v0, :cond_34

    const/16 v0, 0x2bd

    if-eq p2, v0, :cond_31

    const/16 v0, 0x2be

    if-eq p2, v0, :cond_2e

    const/16 p1, 0x324

    if-eq p2, p1, :cond_24

    const/16 p1, 0x325

    if-eq p2, p1, :cond_1a

    return v1

    :cond_1a
    sget-object p1, Lag/g0;->c:Lcc/n;

    iget-object p1, p3, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const-string p2, "video stop"

    invoke-virtual {p1, p2, v2}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return v1

    :cond_24
    sget-object p1, Lag/g0;->c:Lcc/n;

    iget-object p1, p3, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const-string p2, "audio stop"

    invoke-virtual {p1, p2, v2}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return v1

    :cond_2e
    iput-boolean v2, p1, Lpg/w;->w:Z

    return v1

    :cond_31
    iput-boolean v1, p1, Lpg/w;->w:Z

    return v1

    :cond_34
    invoke-virtual {p1, v2}, Log/i0;->u(Z)V

    sget-object p2, Lag/g0;->c:Lcc/n;

    const/4 p2, -0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide p2

    new-instance v0, Lpg/w$a;

    invoke-direct {v0, p1}, Lpg/w$a;-><init>(Lpg/w;)V

    const-wide/16 v2, 0x0

    cmp-long p1, p2, v2

    if-gtz p1, :cond_59

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return v1

    :cond_59
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return v1
.end method

###### Class pg.u (pg.u)
.class public final synthetic Lpg/u;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# instance fields
.field public final synthetic a:Lpg/w;


# direct methods
.method public synthetic constructor <init>(Lpg/w;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/u;->a:Lpg/w;

    return-void
.end method


# virtual methods
.method public final onCompletion(Landroid/media/MediaPlayer;)V
    .registers 4

    sget-object p1, Lag/g0;->c:Lcc/n;

    iget-object p1, p0, Lpg/u;->a:Lpg/w;

    iget-object p1, p1, Log/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void
.end method
