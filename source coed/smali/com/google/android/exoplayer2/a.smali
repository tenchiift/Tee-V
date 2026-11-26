###### Class com.google.android.exoplayer2.a (com.google.android.exoplayer2.a)
.class public abstract Lcom/google/android/exoplayer2/a;
.super Ljava/lang/Object;

# interfaces
.implements Lc5/j1;
.implements Lc5/k1;


# instance fields
.field private configuration:Lc5/l1;

.field private final formatHolder:Lc5/p0;

.field private index:I

.field private lastResetPositionUs:J

.field private readingPositionUs:J

.field private state:I

.field private stream:Lg6/a0;

.field private streamFormats:[Lcom/google/android/exoplayer2/Format;

.field private streamIsFinal:Z

.field private streamOffsetUs:J

.field private throwRendererExceptionIsExecuting:Z

.field private final trackType:I


# direct methods
.method public constructor <init>(I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/android/exoplayer2/a;->trackType:I

    new-instance p1, Lc5/p0;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/a;->formatHolder:Lc5/p0;

    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lcom/google/android/exoplayer2/a;->readingPositionUs:J

    return-void
.end method


# virtual methods
.method public final createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;I)Lc5/m;
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;ZI)Lc5/m;

    move-result-object p1

    return-object p1
.end method

.method public final createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;ZI)Lc5/m;
    .registers 15

    const/4 v0, 0x4

    if-eqz p2, :cond_1a

    iget-boolean v1, p0, Lcom/google/android/exoplayer2/a;->throwRendererExceptionIsExecuting:Z

    if-nez v1, :cond_1a

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/google/android/exoplayer2/a;->throwRendererExceptionIsExecuting:Z

    const/4 v1, 0x0

    :try_start_b
    invoke-interface {p0, p2}, Lc5/k1;->supportsFormat(Lcom/google/android/exoplayer2/Format;)I

    move-result v2
    :try_end_f
    .catch Lc5/m; {:try_start_b .. :try_end_f} :catch_18
    .catchall {:try_start_b .. :try_end_f} :catchall_14

    and-int/lit8 v2, v2, 0x7

    iput-boolean v1, p0, Lcom/google/android/exoplayer2/a;->throwRendererExceptionIsExecuting:Z

    goto :goto_1b

    :catchall_14
    move-exception v0

    iput-boolean v1, p0, Lcom/google/android/exoplayer2/a;->throwRendererExceptionIsExecuting:Z

    throw v0

    :catch_18
    iput-boolean v1, p0, Lcom/google/android/exoplayer2/a;->throwRendererExceptionIsExecuting:Z

    :cond_1a
    const/4 v2, 0x4

    :goto_1b
    invoke-interface {p0}, Lc5/j1;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->getIndex()I

    move-result v6

    new-instance v1, Lc5/m;

    if-nez p2, :cond_29

    const/4 v8, 0x4

    goto :goto_2a

    :cond_29
    move v8, v2

    :goto_2a
    const/4 v2, 0x1

    move-object v3, p1

    move-object v7, p2

    move v9, p3

    move v4, p4

    invoke-direct/range {v1 .. v9}, Lc5/m;-><init>(ILjava/lang/Throwable;ILjava/lang/String;ILcom/google/android/exoplayer2/Format;IZ)V

    return-object v1
.end method

.method public final disable()V
    .registers 4

    iget v0, p0, Lcom/google/android/exoplayer2/a;->state:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_7

    goto :goto_8

    :cond_7
    const/4 v2, 0x0

    :goto_8
    invoke-static {v2}, Ld7/a;->d(Z)V

    iget-object v0, p0, Lcom/google/android/exoplayer2/a;->formatHolder:Lc5/p0;

    const/4 v2, 0x0

    iput-object v2, v0, Lc5/p0;->a:Lcom/google/android/exoplayer2/drm/c;

    iput-object v2, v0, Lc5/p0;->b:Lcom/google/android/exoplayer2/Format;

    iput v1, p0, Lcom/google/android/exoplayer2/a;->state:I

    iput-object v2, p0, Lcom/google/android/exoplayer2/a;->stream:Lg6/a0;

    iput-object v2, p0, Lcom/google/android/exoplayer2/a;->streamFormats:[Lcom/google/android/exoplayer2/Format;

    iput-boolean v1, p0, Lcom/google/android/exoplayer2/a;->streamIsFinal:Z

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->onDisabled()V

    return-void
.end method

.method public final enable(Lc5/l1;[Lcom/google/android/exoplayer2/Format;Lg6/a0;JZZJJ)V
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    move v7, p6

    iget v1, p0, Lcom/google/android/exoplayer2/a;->state:I

    const/4 v2, 0x1

    if-nez v1, :cond_8

    const/4 v1, 0x1

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    invoke-static {v1}, Ld7/a;->d(Z)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/a;->configuration:Lc5/l1;

    iput v2, p0, Lcom/google/android/exoplayer2/a;->state:I

    iput-wide p4, p0, Lcom/google/android/exoplayer2/a;->lastResetPositionUs:J

    move v1, p7

    invoke-virtual {p0, p6, p7}, Lcom/google/android/exoplayer2/a;->onEnabled(ZZ)V

    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move-wide/from16 v3, p8

    move-wide/from16 v5, p10

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/exoplayer2/a;->replaceStream([Lcom/google/android/exoplayer2/Format;Lg6/a0;JJ)V

    invoke-virtual {p0, p4, p5, p6}, Lcom/google/android/exoplayer2/a;->onPositionReset(JZ)V

    return-void
.end method

.method public final getCapabilities()Lc5/k1;
    .registers 1

    return-object p0
.end method

.method public final getConfiguration()Lc5/l1;
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/a;->configuration:Lc5/l1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v0
.end method

.method public final getFormatHolder()Lc5/p0;
    .registers 3

    iget-object v0, p0, Lcom/google/android/exoplayer2/a;->formatHolder:Lc5/p0;

    const/4 v1, 0x0

    iput-object v1, v0, Lc5/p0;->a:Lcom/google/android/exoplayer2/drm/c;

    iput-object v1, v0, Lc5/p0;->b:Lcom/google/android/exoplayer2/Format;

    return-object v0
.end method

.method public final getIndex()I
    .registers 2

    iget v0, p0, Lcom/google/android/exoplayer2/a;->index:I

    return v0
.end method

.method public final getLastResetPositionUs()J
    .registers 3

    iget-wide v0, p0, Lcom/google/android/exoplayer2/a;->lastResetPositionUs:J

    return-wide v0
.end method

.method public getMediaClock()Ld7/r;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getReadingPositionUs()J
    .registers 3

    iget-wide v0, p0, Lcom/google/android/exoplayer2/a;->readingPositionUs:J

    return-wide v0
.end method

.method public final getState()I
    .registers 2

    iget v0, p0, Lcom/google/android/exoplayer2/a;->state:I

    return v0
.end method

.method public final getStream()Lg6/a0;
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/a;->stream:Lg6/a0;

    return-object v0
.end method

.method public final getStreamFormats()[Lcom/google/android/exoplayer2/Format;
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/a;->streamFormats:[Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v0
.end method

.method public final getTrackType()I
    .registers 2

    iget v0, p0, Lcom/google/android/exoplayer2/a;->trackType:I

    return v0
.end method

.method public handleMessage(ILjava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    return-void
.end method

.method public final hasReadStreamToEnd()Z
    .registers 6

    iget-wide v0, p0, Lcom/google/android/exoplayer2/a;->readingPositionUs:J

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v4, v0, v2

    if-nez v4, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final isCurrentStreamFinal()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/a;->streamIsFinal:Z

    return v0
.end method

.method public isEnded()Z
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->hasReadStreamToEnd()Z

    move-result v0

    return v0
.end method

.method public final isSourceReady()Z
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->hasReadStreamToEnd()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/a;->streamIsFinal:Z

    return v0

    :cond_9
    iget-object v0, p0, Lcom/google/android/exoplayer2/a;->stream:Lg6/a0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0}, Lg6/a0;->isReady()Z

    move-result v0

    return v0
.end method

.method public final maybeThrowStreamError()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/a;->stream:Lg6/a0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0}, Lg6/a0;->a()V

    return-void
.end method

.method public onDisabled()V
    .registers 1

    return-void
.end method

.method public onEnabled(ZZ)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    return-void
.end method

.method public onPositionReset(JZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    return-void
.end method

.method public onReset()V
    .registers 1

    return-void
.end method

.method public onStarted()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    return-void
.end method

.method public onStopped()V
    .registers 1

    return-void
.end method

.method public onStreamChanged([Lcom/google/android/exoplayer2/Format;JJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    return-void
.end method

.method public final readSource(Lc5/p0;Lf5/g;I)I
    .registers 9

    iget-object v0, p0, Lcom/google/android/exoplayer2/a;->stream:Lg6/a0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0, p1, p2, p3}, Lg6/a0;->b(Lc5/p0;Lf5/g;I)I

    move-result p3

    const/4 v0, -0x4

    if-ne p3, v0, :cond_2e

    const/4 p1, 0x4

    invoke-virtual {p2, p1}, Lf5/a;->g(I)Z

    move-result p1

    if-eqz p1, :cond_1e

    const-wide/high16 p1, -0x8000000000000000L

    iput-wide p1, p0, Lcom/google/android/exoplayer2/a;->readingPositionUs:J

    iget-boolean p1, p0, Lcom/google/android/exoplayer2/a;->streamIsFinal:Z

    if-eqz p1, :cond_1c

    return v0

    :cond_1c
    const/4 p1, -0x3

    return p1

    :cond_1e
    iget-wide v0, p2, Lf5/g;->e:J

    iget-wide v2, p0, Lcom/google/android/exoplayer2/a;->streamOffsetUs:J

    add-long/2addr v0, v2

    iput-wide v0, p2, Lf5/g;->e:J

    iget-wide p1, p0, Lcom/google/android/exoplayer2/a;->readingPositionUs:J

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/google/android/exoplayer2/a;->readingPositionUs:J

    return p3

    :cond_2e
    const/4 p2, -0x5

    if-ne p3, p2, :cond_51

    iget-object p2, p1, Lc5/p0;->b:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v0, p2, Lcom/google/android/exoplayer2/Format;->p:J

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v4, v0, v2

    if-eqz v4, :cond_51

    invoke-virtual {p2}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object p2

    iget-wide v2, p0, Lcom/google/android/exoplayer2/a;->streamOffsetUs:J

    add-long/2addr v0, v2

    iput-wide v0, p2, Lcom/google/android/exoplayer2/Format$b;->o:J

    new-instance v0, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v0, p2}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iput-object v0, p1, Lc5/p0;->b:Lcom/google/android/exoplayer2/Format;

    :cond_51
    return p3
.end method

.method public final replaceStream([Lcom/google/android/exoplayer2/Format;Lg6/a0;JJ)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/a;->streamIsFinal:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ld7/a;->d(Z)V

    iput-object p2, p0, Lcom/google/android/exoplayer2/a;->stream:Lg6/a0;

    iget-wide v0, p0, Lcom/google/android/exoplayer2/a;->readingPositionUs:J

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long p2, v0, v2

    if-nez p2, :cond_13

    iput-wide p3, p0, Lcom/google/android/exoplayer2/a;->readingPositionUs:J

    :cond_13
    iput-object p1, p0, Lcom/google/android/exoplayer2/a;->streamFormats:[Lcom/google/android/exoplayer2/Format;

    iput-wide p5, p0, Lcom/google/android/exoplayer2/a;->streamOffsetUs:J

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p3

    move-wide v4, p5

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/exoplayer2/a;->onStreamChanged([Lcom/google/android/exoplayer2/Format;JJ)V

    return-void
.end method

.method public final reset()V
    .registers 3

    iget v0, p0, Lcom/google/android/exoplayer2/a;->state:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ld7/a;->d(Z)V

    iget-object v0, p0, Lcom/google/android/exoplayer2/a;->formatHolder:Lc5/p0;

    const/4 v1, 0x0

    iput-object v1, v0, Lc5/p0;->a:Lcom/google/android/exoplayer2/drm/c;

    iput-object v1, v0, Lc5/p0;->b:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->onReset()V

    return-void
.end method

.method public final resetPosition(J)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/exoplayer2/a;->streamIsFinal:Z

    iput-wide p1, p0, Lcom/google/android/exoplayer2/a;->lastResetPositionUs:J

    iput-wide p1, p0, Lcom/google/android/exoplayer2/a;->readingPositionUs:J

    invoke-virtual {p0, p1, p2, v0}, Lcom/google/android/exoplayer2/a;->onPositionReset(JZ)V

    return-void
.end method

.method public final setCurrentStreamFinal()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/exoplayer2/a;->streamIsFinal:Z

    return-void
.end method

.method public final setIndex(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/exoplayer2/a;->index:I

    return-void
.end method

.method public synthetic setPlaybackSpeed(FF)V
    .registers 3

    return-void
.end method

.method public skipSource(J)I
    .registers 6

    iget-object v0, p0, Lcom/google/android/exoplayer2/a;->stream:Lg6/a0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v1, p0, Lcom/google/android/exoplayer2/a;->streamOffsetUs:J

    sub-long/2addr p1, v1

    invoke-interface {v0, p1, p2}, Lg6/a0;->e(J)I

    move-result p1

    return p1
.end method

.method public final start()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget v0, p0, Lcom/google/android/exoplayer2/a;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    invoke-static {v1}, Ld7/a;->d(Z)V

    const/4 v0, 0x2

    iput v0, p0, Lcom/google/android/exoplayer2/a;->state:I

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->onStarted()V

    return-void
.end method

.method public final stop()V
    .registers 4

    iget v0, p0, Lcom/google/android/exoplayer2/a;->state:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {v0}, Ld7/a;->d(Z)V

    iput v2, p0, Lcom/google/android/exoplayer2/a;->state:I

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->onStopped()V

    return-void
.end method

.method public supportsMixedMimeTypeAdaptation()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    const/4 v0, 0x0

    return v0
.end method
