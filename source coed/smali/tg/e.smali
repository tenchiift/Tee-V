###### Class tg.e (tg.e)
.class public final Ltg/e;
.super Ltg/h;


# instance fields
.field public h:Landroid/media/MediaPlayer;

.field public i:Z


# virtual methods
.method public final a()V
    .registers 1

    return-void
.end method

.method public final b()V
    .registers 1

    return-void
.end method

.method public final c()Ljava/lang/Integer;
    .registers 7

    iget-object v0, p0, Ltg/e;->h:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getTrackInfo()[Landroid/media/MediaPlayer$TrackInfo;

    move-result-object v0

    if-nez v0, :cond_b

    goto :goto_23

    :cond_b
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_e
    if-ge v2, v1, :cond_1e

    aget-object v4, v0, v2

    invoke-virtual {v4}, Landroid/media/MediaPlayer$TrackInfo;->getTrackType()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_1b

    add-int/lit8 v3, v3, 0x1

    :cond_1b
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_1e
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :cond_23
    :goto_23
    const/4 v0, 0x0

    return-object v0
.end method

.method public final d()V
    .registers 2

    iget-object v0, p0, Ltg/h;->d:Landroid/widget/VideoView;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V

    :cond_7
    return-void
.end method

.method public final e()V
    .registers 2

    iget-object v0, p0, Ltg/h;->d:Landroid/widget/VideoView;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V

    :cond_7
    return-void
.end method

.method public final f()V
    .registers 2

    iget-object v0, p0, Ltg/h;->d:Landroid/widget/VideoView;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    :cond_7
    return-void
.end method

.method public final g()Lcc/o;
    .registers 8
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

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Ltg/e;->h:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_50

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v1

    iget-object v2, p0, Ltg/e;->h:Landroid/media/MediaPlayer;

    if-eqz v2, :cond_50

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v2

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1a

    if-lt v3, v4, :cond_2c

    iget-object v3, p0, Ltg/e;->h:Landroid/media/MediaPlayer;

    if-eqz v3, :cond_2c

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->getMetrics()Landroid/os/PersistableBundle;

    move-result-object v3

    if-eqz v3, :cond_2c

    const-string v4, "android.media.mediaplayer.frames"

    invoke-virtual {v3, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_2d

    :cond_2c
    move-object v3, v0

    :goto_2d
    new-instance v4, Lcc/o;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v3, :cond_4b

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/16 v6, 0x14

    if-le v5, v6, :cond_4b

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-double v5, v3

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    goto :goto_4c

    :cond_4b
    move-object v3, v0

    :goto_4c
    invoke-direct {v4, v1, v2, v3}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_4f} :catch_50

    return-object v4

    :catch_50
    :cond_50
    return-object v0
.end method

.method public final i(Ljava/lang/String;Lng/e;)V
    .registers 7

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, p0, Ltg/h;->c:Landroid/view/SurfaceView;

    if-eqz v0, :cond_b

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setVisibility(I)V

    :cond_b
    :try_start_b
    iget-object v0, p0, Ltg/h;->d:Landroid/widget/VideoView;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_12} :catch_13

    goto :goto_14

    :catch_13
    nop

    :cond_14
    :goto_14
    invoke-static {p2}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v0

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "User-Agent"

    const/4 v3, 0x0

    invoke-static {v0, v3, v3, p2, v3}, Lqg/e;->a(Log/m;Ljava/lang/String;Ljava/util/HashMap;Lng/e;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v0, :cond_34

    invoke-virtual {v0, p2}, Log/m;->j(Lng/e;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_34

    const-string v0, "Referer"

    invoke-virtual {v1, v0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_34
    iget-object p2, p0, Ltg/h;->d:Landroid/widget/VideoView;

    if-eqz p2, :cond_3f

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p2, p1, v1}, Landroid/widget/VideoView;->setVideoURI(Landroid/net/Uri;Ljava/util/Map;)V

    :cond_3f
    iget-object p1, p0, Ltg/h;->d:Landroid/widget/VideoView;

    if-eqz p1, :cond_4b

    new-instance p2, Ltg/c;

    invoke-direct {p2, p0}, Ltg/c;-><init>(Ltg/e;)V

    invoke-virtual {p1, p2}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    :cond_4b
    iget-object p1, p0, Ltg/h;->d:Landroid/widget/VideoView;

    if-eqz p1, :cond_57

    new-instance p2, Ltg/d;

    invoke-direct {p2, p0}, Ltg/d;-><init>(Ltg/e;)V

    invoke-virtual {p1, p2}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    :cond_57
    iget-object p1, p0, Ltg/h;->d:Landroid/widget/VideoView;

    if-eqz p1, :cond_5e

    invoke-virtual {p1}, Landroid/widget/VideoView;->start()V

    :cond_5e
    return-void
.end method

.method public final j()V
    .registers 2

    :try_start_0
    iget-object v0, p0, Ltg/h;->d:Landroid/widget/VideoView;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_7

    :catch_7
    :cond_7
    return-void
.end method

.method public final k()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final l()V
    .registers 3

    iget-boolean v0, p0, Ltg/e;->i:Z

    xor-int/lit8 v1, v0, 0x1

    iput-boolean v1, p0, Ltg/e;->i:Z

    if-eqz v0, :cond_12

    iget-object v0, p0, Ltg/e;->h:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1d

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    return-void

    :cond_12
    const/4 v0, 0x1

    if-ne v1, v0, :cond_1e

    iget-object v0, p0, Ltg/e;->h:Landroid/media/MediaPlayer;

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

.method public final m(F)V
    .registers 3

    const v0, 0x3c23d70a    # 0.01f

    cmpg-float v0, p1, v0

    if-gez v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    iput-boolean v0, p0, Ltg/e;->i:Z

    iget-object v0, p0, Ltg/e;->h:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_13

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    :cond_13
    return-void
.end method

###### Class tg.c (tg.c)
.class public final synthetic Ltg/c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# instance fields
.field public final synthetic a:Ltg/e;


# direct methods
.method public synthetic constructor <init>(Ltg/e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltg/c;->a:Ltg/e;

    return-void
.end method


# virtual methods
.method public final onPrepared(Landroid/media/MediaPlayer;)V
    .registers 4

    iget-object v0, p0, Ltg/c;->a:Ltg/e;

    iput-object p1, v0, Ltg/e;->h:Landroid/media/MediaPlayer;

    iget-boolean v1, v0, Ltg/h;->e:Z

    if-eqz v1, :cond_f

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    const/4 p1, 0x1

    iput-boolean p1, v0, Ltg/e;->i:Z

    :cond_f
    iget-object p1, v0, Ltg/h;->b:Lpc/a;

    if-eqz p1, :cond_16

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_16
    return-void
.end method

###### Class tg.d (tg.d)
.class public final synthetic Ltg/d;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic a:Ltg/e;


# direct methods
.method public synthetic constructor <init>(Ltg/e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltg/d;->a:Ltg/e;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .registers 4

    sget-object p1, Lag/g0;->c:Lcc/n;

    iget-object p1, p0, Ltg/d;->a:Ltg/e;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ltg/h;->h(Z)V

    return p2
.end method
