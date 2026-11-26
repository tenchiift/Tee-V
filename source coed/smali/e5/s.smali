###### Class e5.s (e5.s)
.class public abstract Le5/s;
.super Lcom/google/android/exoplayer2/a;

# interfaces
.implements Ld7/r;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lf5/d<",
        "Lf5/g;",
        "+",
        "Lf5/k;",
        "+",
        "Lf5/f;",
        ">;>",
        "Lcom/google/android/exoplayer2/a;",
        "Ld7/r;"
    }
.end annotation


# static fields
.field private static final REINITIALIZATION_STATE_NONE:I = 0x0

.field private static final REINITIALIZATION_STATE_SIGNAL_END_OF_STREAM:I = 0x1

.field private static final REINITIALIZATION_STATE_WAIT_END_OF_STREAM:I = 0x2

.field private static final TAG:Ljava/lang/String; = "DecoderAudioRenderer"


# instance fields
.field private allowFirstBufferPositionDiscontinuity:Z

.field private allowPositionDiscontinuity:Z

.field private final audioSink:Le5/m;

.field private audioTrackNeedsConfigure:Z

.field private currentPositionUs:J

.field private decoder:Lf5/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private decoderCounters:Lf5/e;

.field private decoderDrmSession:Lcom/google/android/exoplayer2/drm/c;

.field private decoderReceivedBuffers:Z

.field private decoderReinitializationState:I

.field private encoderDelay:I

.field private encoderPadding:I

.field private final eventDispatcher:Le5/l$a;

.field private experimentalKeepAudioTrackOnSeek:Z

.field private final flagsOnlyBuffer:Lf5/g;

.field private inputBuffer:Lf5/g;

.field private inputFormat:Lcom/google/android/exoplayer2/Format;

.field private inputStreamEnded:Z

.field private outputBuffer:Lf5/k;

.field private outputStreamEnded:Z

.field private sourceDrmSession:Lcom/google/android/exoplayer2/drm/c;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    new-array v0, v0, [Le5/g;

    const/4 v1, 0x0

    invoke-direct {p0, v1, v1, v0}, Le5/s;-><init>(Landroid/os/Handler;Le5/l;[Le5/g;)V

    return-void
.end method

.method public varargs constructor <init>(Landroid/os/Handler;Le5/l;Le5/e;[Le5/g;)V
    .registers 6

    new-instance v0, Le5/t;

    invoke-direct {v0, p3, p4}, Le5/t;-><init>(Le5/e;[Le5/g;)V

    invoke-direct {p0, p1, p2, v0}, Le5/s;-><init>(Landroid/os/Handler;Le5/l;Le5/m;)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Le5/l;Le5/m;)V
    .registers 6

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/google/android/exoplayer2/a;-><init>(I)V

    new-instance v1, Le5/l$a;

    invoke-direct {v1, p1, p2}, Le5/l$a;-><init>(Landroid/os/Handler;Le5/l;)V

    iput-object v1, p0, Le5/s;->eventDispatcher:Le5/l$a;

    iput-object p3, p0, Le5/s;->audioSink:Le5/m;

    new-instance p1, Le5/s$a;

    invoke-direct {p1, p0}, Le5/s$a;-><init>(Le5/s;)V

    invoke-interface {p3, p1}, Le5/m;->f(Le5/m$c;)V

    new-instance p1, Lf5/g;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p2}, Lf5/g;-><init>(II)V

    iput-object p1, p0, Le5/s;->flagsOnlyBuffer:Lf5/g;

    iput p2, p0, Le5/s;->decoderReinitializationState:I

    iput-boolean v0, p0, Le5/s;->audioTrackNeedsConfigure:Z

    return-void
.end method

.method public varargs constructor <init>(Landroid/os/Handler;Le5/l;[Le5/g;)V
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0, p3}, Le5/s;-><init>(Landroid/os/Handler;Le5/l;Le5/e;[Le5/g;)V

    return-void
.end method

.method public static synthetic access$100(Le5/s;)Le5/l$a;
    .registers 1

    iget-object p0, p0, Le5/s;->eventDispatcher:Le5/l$a;

    return-object p0
.end method

.method private drainOutputBuffer()Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;,
            Lf5/f;,
            Le5/m$a;,
            Le5/m$b;,
            Le5/m$e;
        }
    .end annotation

    iget-object v0, p0, Le5/s;->outputBuffer:Lf5/k;

    const/4 v1, 0x0

    if-nez v0, :cond_21

    iget-object v0, p0, Le5/s;->decoder:Lf5/d;

    invoke-interface {v0}, Lf5/d;->dequeueOutputBuffer()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lf5/k;

    iput-object v0, p0, Le5/s;->outputBuffer:Lf5/k;

    if-nez v0, :cond_13

    goto/16 :goto_8e

    :cond_13
    iget v0, v0, Lf5/i;->c:I

    if-lez v0, :cond_21

    iget-object v0, p0, Le5/s;->decoderCounters:Lf5/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Le5/s;->audioSink:Le5/m;

    invoke-interface {v0}, Le5/m;->m()V

    :cond_21
    iget-object v0, p0, Le5/s;->outputBuffer:Lf5/k;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Lf5/a;->g(I)Z

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_51

    iget v0, p0, Le5/s;->decoderReinitializationState:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_3a

    invoke-direct {p0}, Le5/s;->releaseDecoder()V

    invoke-direct {p0}, Le5/s;->maybeInitDecoder()V

    iput-boolean v3, p0, Le5/s;->audioTrackNeedsConfigure:Z

    return v1

    :cond_3a
    iget-object v0, p0, Le5/s;->outputBuffer:Lf5/k;

    invoke-virtual {v0}, Lf5/k;->h()V

    iput-object v2, p0, Le5/s;->outputBuffer:Lf5/k;

    :try_start_41
    invoke-direct {p0}, Le5/s;->processEndOfStream()V
    :try_end_44
    .catch Le5/m$e; {:try_start_41 .. :try_end_44} :catch_45

    return v1

    :catch_45
    move-exception v0

    iget-boolean v1, v0, Le5/m$e;->a:Z

    const/16 v2, 0x138a

    iget-object v3, v0, Le5/m$e;->b:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0, v3, v1, v2}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;ZI)Lc5/m;

    move-result-object v0

    throw v0

    :cond_51
    iget-boolean v0, p0, Le5/s;->audioTrackNeedsConfigure:Z

    if-eqz v0, :cond_73

    iget-object v0, p0, Le5/s;->decoder:Lf5/d;

    invoke-virtual {p0, v0}, Le5/s;->getOutputFormat(Lf5/d;)Lcom/google/android/exoplayer2/Format;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object v0

    iget v4, p0, Le5/s;->encoderDelay:I

    iput v4, v0, Lcom/google/android/exoplayer2/Format$b;->A:I

    iget v4, p0, Le5/s;->encoderPadding:I

    iput v4, v0, Lcom/google/android/exoplayer2/Format$b;->B:I

    new-instance v4, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v4, v0}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iget-object v0, p0, Le5/s;->audioSink:Le5/m;

    invoke-interface {v0, v4, v2}, Le5/m;->d(Lcom/google/android/exoplayer2/Format;[I)V

    iput-boolean v1, p0, Le5/s;->audioTrackNeedsConfigure:Z

    :cond_73
    iget-object v0, p0, Le5/s;->audioSink:Le5/m;

    iget-object v4, p0, Le5/s;->outputBuffer:Lf5/k;

    iget-object v5, v4, Lf5/k;->e:Ljava/nio/ByteBuffer;

    iget-wide v6, v4, Lf5/i;->b:J

    invoke-interface {v0, v5, v6, v7, v3}, Le5/m;->g(Ljava/nio/ByteBuffer;JI)Z

    move-result v0

    if-eqz v0, :cond_8e

    iget-object v0, p0, Le5/s;->decoderCounters:Lf5/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Le5/s;->outputBuffer:Lf5/k;

    invoke-virtual {v0}, Lf5/k;->h()V

    iput-object v2, p0, Le5/s;->outputBuffer:Lf5/k;

    return v3

    :cond_8e
    :goto_8e
    return v1
.end method

.method private feedInputBuffer()Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lf5/f;,
            Lc5/m;
        }
    .end annotation

    iget-object v0, p0, Le5/s;->decoder:Lf5/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_80

    iget v2, p0, Le5/s;->decoderReinitializationState:I

    const/4 v3, 0x2

    if-eq v2, v3, :cond_80

    iget-boolean v2, p0, Le5/s;->inputStreamEnded:Z

    if-eqz v2, :cond_f

    goto :goto_80

    :cond_f
    iget-object v2, p0, Le5/s;->inputBuffer:Lf5/g;

    if-nez v2, :cond_1e

    invoke-interface {v0}, Lf5/d;->dequeueInputBuffer()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lf5/g;

    iput-object v0, p0, Le5/s;->inputBuffer:Lf5/g;

    if-nez v0, :cond_1e

    goto :goto_80

    :cond_1e
    iget v0, p0, Le5/s;->decoderReinitializationState:I

    const/4 v2, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v0, v5, :cond_33

    iget-object v0, p0, Le5/s;->inputBuffer:Lf5/g;

    iput v2, v0, Lf5/a;->a:I

    iget-object v2, p0, Le5/s;->decoder:Lf5/d;

    invoke-interface {v2, v0}, Lf5/d;->queueInputBuffer(Ljava/lang/Object;)V

    iput-object v4, p0, Le5/s;->inputBuffer:Lf5/g;

    iput v3, p0, Le5/s;->decoderReinitializationState:I

    return v1

    :cond_33
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->getFormatHolder()Lc5/p0;

    move-result-object v0

    iget-object v3, p0, Le5/s;->inputBuffer:Lf5/g;

    invoke-virtual {p0, v0, v3, v1}, Lcom/google/android/exoplayer2/a;->readSource(Lc5/p0;Lf5/g;I)I

    move-result v3

    const/4 v6, -0x5

    if-eq v3, v6, :cond_7c

    const/4 v0, -0x4

    if-eq v3, v0, :cond_4d

    const/4 v0, -0x3

    if-ne v3, v0, :cond_47

    goto :goto_80

    :cond_47
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :cond_4d
    iget-object v0, p0, Le5/s;->inputBuffer:Lf5/g;

    invoke-virtual {v0, v2}, Lf5/a;->g(I)Z

    move-result v0

    if-eqz v0, :cond_61

    iput-boolean v5, p0, Le5/s;->inputStreamEnded:Z

    iget-object v0, p0, Le5/s;->decoder:Lf5/d;

    iget-object v2, p0, Le5/s;->inputBuffer:Lf5/g;

    invoke-interface {v0, v2}, Lf5/d;->queueInputBuffer(Ljava/lang/Object;)V

    iput-object v4, p0, Le5/s;->inputBuffer:Lf5/g;

    return v1

    :cond_61
    iget-object v0, p0, Le5/s;->inputBuffer:Lf5/g;

    invoke-virtual {v0}, Lf5/g;->j()V

    iget-object v0, p0, Le5/s;->inputBuffer:Lf5/g;

    invoke-virtual {p0, v0}, Le5/s;->onQueueInputBuffer(Lf5/g;)V

    iget-object v0, p0, Le5/s;->decoder:Lf5/d;

    iget-object v1, p0, Le5/s;->inputBuffer:Lf5/g;

    invoke-interface {v0, v1}, Lf5/d;->queueInputBuffer(Ljava/lang/Object;)V

    iput-boolean v5, p0, Le5/s;->decoderReceivedBuffers:Z

    iget-object v0, p0, Le5/s;->decoderCounters:Lf5/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v4, p0, Le5/s;->inputBuffer:Lf5/g;

    return v5

    :cond_7c
    invoke-direct {p0, v0}, Le5/s;->onInputFormatChanged(Lc5/p0;)V

    return v5

    :cond_80
    :goto_80
    return v1
.end method

.method private flushDecoder()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget v0, p0, Le5/s;->decoderReinitializationState:I

    if-eqz v0, :cond_b

    invoke-direct {p0}, Le5/s;->releaseDecoder()V

    invoke-direct {p0}, Le5/s;->maybeInitDecoder()V

    return-void

    :cond_b
    const/4 v0, 0x0

    iput-object v0, p0, Le5/s;->inputBuffer:Lf5/g;

    iget-object v1, p0, Le5/s;->outputBuffer:Lf5/k;

    if-eqz v1, :cond_17

    invoke-virtual {v1}, Lf5/k;->h()V

    iput-object v0, p0, Le5/s;->outputBuffer:Lf5/k;

    :cond_17
    iget-object v0, p0, Le5/s;->decoder:Lf5/d;

    invoke-interface {v0}, Lf5/d;->flush()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Le5/s;->decoderReceivedBuffers:Z

    return-void
.end method

.method private maybeInitDecoder()V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-object v0, p0, Le5/s;->decoder:Lf5/d;

    if-eqz v0, :cond_5

    goto :goto_1d

    :cond_5
    iget-object v0, p0, Le5/s;->sourceDrmSession:Lcom/google/android/exoplayer2/drm/c;

    invoke-direct {p0, v0}, Le5/s;->setDecoderDrmSession(Lcom/google/android/exoplayer2/drm/c;)V

    iget-object v0, p0, Le5/s;->decoderDrmSession:Lcom/google/android/exoplayer2/drm/c;

    if-eqz v0, :cond_1e

    invoke-interface {v0}, Lcom/google/android/exoplayer2/drm/c;->e()Lh5/i;

    move-result-object v0

    if-nez v0, :cond_1f

    iget-object v1, p0, Le5/s;->decoderDrmSession:Lcom/google/android/exoplayer2/drm/c;

    invoke-interface {v1}, Lcom/google/android/exoplayer2/drm/c;->getError()Lcom/google/android/exoplayer2/drm/c$a;

    move-result-object v1

    if-eqz v1, :cond_1d

    goto :goto_1f

    :cond_1d
    :goto_1d
    return-void

    :cond_1e
    const/4 v0, 0x0

    :cond_1f
    :goto_1f
    const/16 v1, 0xfa1

    :try_start_21
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-string v4, "createAudioDecoder"

    invoke-static {v4}, La4/c;->c(Ljava/lang/String;)V

    iget-object v4, p0, Le5/s;->inputFormat:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p0, v4, v0}, Le5/s;->createDecoder(Lcom/google/android/exoplayer2/Format;Lh5/i;)Lf5/d;

    move-result-object v0

    iput-object v0, p0, Le5/s;->decoder:Lf5/d;

    invoke-static {}, La4/c;->h()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    iget-object v5, p0, Le5/s;->eventDispatcher:Le5/l$a;

    iget-object v0, p0, Le5/s;->decoder:Lf5/d;

    invoke-interface {v0}, Lf5/d;->getName()Ljava/lang/String;

    move-result-object v6

    sub-long v9, v7, v2

    iget-object v0, v5, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v0, :cond_4f

    new-instance v4, Le5/j;

    invoke-direct/range {v4 .. v10}, Le5/j;-><init>(Le5/l$a;Ljava/lang/String;JJ)V

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_4f
    iget-object v0, p0, Le5/s;->decoderCounters:Lf5/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_54
    .catch Lf5/f; {:try_start_21 .. :try_end_54} :catch_57
    .catch Ljava/lang/OutOfMemoryError; {:try_start_21 .. :try_end_54} :catch_55

    return-void

    :catch_55
    move-exception v0

    goto :goto_59

    :catch_57
    move-exception v0

    goto :goto_60

    :goto_59
    iget-object v2, p0, Le5/s;->inputFormat:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0, v2, v1}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;I)Lc5/m;

    move-result-object v0

    throw v0

    :goto_60
    const-string v2, "DecoderAudioRenderer"

    const-string v3, "Audio codec error"

    invoke-static {v2, v3, v0}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v2, p0, Le5/s;->eventDispatcher:Le5/l$a;

    iget-object v3, v2, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v3, :cond_76

    new-instance v4, Lcom/applovin/impl/x9;

    const/4 v5, 0x2

    invoke-direct {v4, v5, v2, v0}, Lcom/applovin/impl/x9;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_76
    iget-object v2, p0, Le5/s;->inputFormat:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0, v2, v1}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;I)Lc5/m;

    move-result-object v0

    throw v0
.end method

.method private onInputFormatChanged(Lc5/p0;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-object v3, p1, Lc5/p0;->b:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p1, Lc5/p0;->a:Lcom/google/android/exoplayer2/drm/c;

    invoke-direct {p0, p1}, Le5/s;->setSourceDrmSession(Lcom/google/android/exoplayer2/drm/c;)V

    iget-object v2, p0, Le5/s;->inputFormat:Lcom/google/android/exoplayer2/Format;

    iput-object v3, p0, Le5/s;->inputFormat:Lcom/google/android/exoplayer2/Format;

    iget p1, v3, Lcom/google/android/exoplayer2/Format;->B:I

    iput p1, p0, Le5/s;->encoderDelay:I

    iget p1, v3, Lcom/google/android/exoplayer2/Format;->C:I

    iput p1, p0, Le5/s;->encoderPadding:I

    iget-object p1, p0, Le5/s;->decoder:Lf5/d;

    if-nez p1, :cond_30

    invoke-direct {p0}, Le5/s;->maybeInitDecoder()V

    iget-object p1, p0, Le5/s;->eventDispatcher:Le5/l$a;

    iget-object v0, p0, Le5/s;->inputFormat:Lcom/google/android/exoplayer2/Format;

    iget-object v1, p1, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v1, :cond_70

    new-instance v2, Lcom/applovin/impl/la;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-direct {v2, p1, v0, v4, v3}, Lcom/applovin/impl/la;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_30
    iget-object v0, p0, Le5/s;->sourceDrmSession:Lcom/google/android/exoplayer2/drm/c;

    iget-object v1, p0, Le5/s;->decoderDrmSession:Lcom/google/android/exoplayer2/drm/c;

    if-eq v0, v1, :cond_43

    new-instance v0, Lf5/h;

    invoke-interface {p1}, Lf5/d;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    const/16 v5, 0x80

    invoke-direct/range {v0 .. v5}, Lf5/h;-><init>(Ljava/lang/String;Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;II)V

    goto :goto_4b

    :cond_43
    invoke-interface {p1}, Lf5/d;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v2, v3}, Le5/s;->canReuseDecoder(Ljava/lang/String;Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;)Lf5/h;

    move-result-object v0

    :goto_4b
    iget p1, v0, Lf5/h;->d:I

    if-nez p1, :cond_5f

    iget-boolean p1, p0, Le5/s;->decoderReceivedBuffers:Z

    const/4 v1, 0x1

    if-eqz p1, :cond_57

    iput v1, p0, Le5/s;->decoderReinitializationState:I

    goto :goto_5f

    :cond_57
    invoke-direct {p0}, Le5/s;->releaseDecoder()V

    invoke-direct {p0}, Le5/s;->maybeInitDecoder()V

    iput-boolean v1, p0, Le5/s;->audioTrackNeedsConfigure:Z

    :cond_5f
    :goto_5f
    iget-object p1, p0, Le5/s;->eventDispatcher:Le5/l$a;

    iget-object v1, p0, Le5/s;->inputFormat:Lcom/google/android/exoplayer2/Format;

    iget-object v2, p1, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v2, :cond_70

    new-instance v3, Lcom/applovin/impl/la;

    const/4 v4, 0x2

    invoke-direct {v3, p1, v1, v0, v4}, Lcom/applovin/impl/la;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_70
    return-void
.end method

.method private processEndOfStream()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Le5/m$e;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Le5/s;->outputStreamEnded:Z

    iget-object v0, p0, Le5/s;->audioSink:Le5/m;

    invoke-interface {v0}, Le5/m;->k()V

    return-void
.end method

.method private releaseDecoder()V
    .registers 7

    const/4 v0, 0x0

    iput-object v0, p0, Le5/s;->inputBuffer:Lf5/g;

    iput-object v0, p0, Le5/s;->outputBuffer:Lf5/k;

    const/4 v1, 0x0

    iput v1, p0, Le5/s;->decoderReinitializationState:I

    iput-boolean v1, p0, Le5/s;->decoderReceivedBuffers:Z

    iget-object v1, p0, Le5/s;->decoder:Lf5/d;

    if-eqz v1, :cond_2d

    iget-object v2, p0, Le5/s;->decoderCounters:Lf5/e;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v1}, Lf5/d;->release()V

    iget-object v1, p0, Le5/s;->eventDispatcher:Le5/l$a;

    iget-object v2, p0, Le5/s;->decoder:Lf5/d;

    invoke-interface {v2}, Lf5/d;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v1, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v3, :cond_2b

    new-instance v4, Lcb/e;

    const/4 v5, 0x2

    invoke-direct {v4, v5, v1, v2}, Lcb/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2b
    iput-object v0, p0, Le5/s;->decoder:Lf5/d;

    :cond_2d
    invoke-direct {p0, v0}, Le5/s;->setDecoderDrmSession(Lcom/google/android/exoplayer2/drm/c;)V

    return-void
.end method

.method private setDecoderDrmSession(Lcom/google/android/exoplayer2/drm/c;)V
    .registers 3

    iget-object v0, p0, Le5/s;->decoderDrmSession:Lcom/google/android/exoplayer2/drm/c;

    invoke-static {v0, p1}, Landroidx/appcompat/widget/x;->h(Lcom/google/android/exoplayer2/drm/c;Lcom/google/android/exoplayer2/drm/c;)V

    iput-object p1, p0, Le5/s;->decoderDrmSession:Lcom/google/android/exoplayer2/drm/c;

    return-void
.end method

.method private setSourceDrmSession(Lcom/google/android/exoplayer2/drm/c;)V
    .registers 3

    iget-object v0, p0, Le5/s;->sourceDrmSession:Lcom/google/android/exoplayer2/drm/c;

    invoke-static {v0, p1}, Landroidx/appcompat/widget/x;->h(Lcom/google/android/exoplayer2/drm/c;Lcom/google/android/exoplayer2/drm/c;)V

    iput-object p1, p0, Le5/s;->sourceDrmSession:Lcom/google/android/exoplayer2/drm/c;

    return-void
.end method

.method private updateCurrentPosition()V
    .registers 6

    iget-object v0, p0, Le5/s;->audioSink:Le5/m;

    invoke-virtual {p0}, Le5/s;->isEnded()Z

    move-result v1

    invoke-interface {v0, v1}, Le5/m;->l(Z)J

    move-result-wide v0

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v4, v0, v2

    if-eqz v4, :cond_20

    iget-boolean v2, p0, Le5/s;->allowPositionDiscontinuity:Z

    if-eqz v2, :cond_15

    goto :goto_1b

    :cond_15
    iget-wide v2, p0, Le5/s;->currentPositionUs:J

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    :goto_1b
    iput-wide v0, p0, Le5/s;->currentPositionUs:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Le5/s;->allowPositionDiscontinuity:Z

    :cond_20
    return-void
.end method


# virtual methods
.method public canReuseDecoder(Ljava/lang/String;Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;)Lf5/h;
    .registers 10

    new-instance v0, Lf5/h;

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lf5/h;-><init>(Ljava/lang/String;Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;II)V

    return-object v0
.end method

.method public abstract createDecoder(Lcom/google/android/exoplayer2/Format;Lh5/i;)Lf5/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/exoplayer2/Format;",
            "Lh5/i;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lf5/f;
        }
    .end annotation
.end method

.method public experimentalSetEnableKeepAudioTrackOnSeek(Z)V
    .registers 2

    iput-boolean p1, p0, Le5/s;->experimentalKeepAudioTrackOnSeek:Z

    return-void
.end method

.method public getMediaClock()Ld7/r;
    .registers 1

    return-object p0
.end method

.method public abstract getOutputFormat(Lf5/d;)Lcom/google/android/exoplayer2/Format;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Lcom/google/android/exoplayer2/Format;"
        }
    .end annotation
.end method

.method public getPlaybackParameters()Lc5/f1;
    .registers 2

    iget-object v0, p0, Le5/s;->audioSink:Le5/m;

    invoke-interface {v0}, Le5/m;->getPlaybackParameters()Lc5/f1;

    move-result-object v0

    return-object v0
.end method

.method public getPositionUs()J
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->getState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_a

    invoke-direct {p0}, Le5/s;->updateCurrentPosition()V

    :cond_a
    iget-wide v0, p0, Le5/s;->currentPositionUs:J

    return-wide v0
.end method

.method public final getSinkFormatSupport(Lcom/google/android/exoplayer2/Format;)I
    .registers 3

    iget-object v0, p0, Le5/s;->audioSink:Le5/m;

    invoke-interface {v0, p1}, Le5/m;->h(Lcom/google/android/exoplayer2/Format;)I

    move-result p1

    return p1
.end method

.method public handleMessage(ILjava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3d

    const/4 v0, 0x3

    if-eq p1, v0, :cond_35

    const/4 v0, 0x5

    if-eq p1, v0, :cond_2d

    const/16 v0, 0x65

    if-eq p1, v0, :cond_21

    const/16 v0, 0x66

    if-eq p1, v0, :cond_15

    invoke-super {p0, p1, p2}, Lcom/google/android/exoplayer2/a;->handleMessage(ILjava/lang/Object;)V

    return-void

    :cond_15
    iget-object p1, p0, Le5/s;->audioSink:Le5/m;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-interface {p1, p2}, Le5/m;->c(I)V

    return-void

    :cond_21
    iget-object p1, p0, Le5/s;->audioSink:Le5/m;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-interface {p1, p2}, Le5/m;->p(Z)V

    return-void

    :cond_2d
    check-cast p2, Le5/p;

    iget-object p1, p0, Le5/s;->audioSink:Le5/m;

    invoke-interface {p1, p2}, Le5/m;->b(Le5/p;)V

    return-void

    :cond_35
    check-cast p2, Le5/d;

    iget-object p1, p0, Le5/s;->audioSink:Le5/m;

    invoke-interface {p1, p2}, Le5/m;->i(Le5/d;)V

    return-void

    :cond_3d
    iget-object p1, p0, Le5/s;->audioSink:Le5/m;

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-interface {p1, p2}, Le5/m;->n(F)V

    return-void
.end method

.method public isEnded()Z
    .registers 2

    iget-boolean v0, p0, Le5/s;->outputStreamEnded:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Le5/s;->audioSink:Le5/m;

    invoke-interface {v0}, Le5/m;->isEnded()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public isReady()Z
    .registers 2

    iget-object v0, p0, Le5/s;->audioSink:Le5/m;

    invoke-interface {v0}, Le5/m;->a()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, p0, Le5/s;->inputFormat:Lcom/google/android/exoplayer2/Format;

    if-eqz v0, :cond_17

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->isSourceReady()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, p0, Le5/s;->outputBuffer:Lf5/k;

    if-eqz v0, :cond_17

    goto :goto_19

    :cond_17
    const/4 v0, 0x0

    return v0

    :cond_19
    :goto_19
    const/4 v0, 0x1

    return v0
.end method

.method public onDisabled()V
    .registers 4

    const/4 v0, 0x0

    iput-object v0, p0, Le5/s;->inputFormat:Lcom/google/android/exoplayer2/Format;

    const/4 v1, 0x1

    iput-boolean v1, p0, Le5/s;->audioTrackNeedsConfigure:Z

    :try_start_6
    invoke-direct {p0, v0}, Le5/s;->setSourceDrmSession(Lcom/google/android/exoplayer2/drm/c;)V

    invoke-direct {p0}, Le5/s;->releaseDecoder()V

    iget-object v0, p0, Le5/s;->audioSink:Le5/m;

    invoke-interface {v0}, Le5/m;->reset()V
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_19

    iget-object v0, p0, Le5/s;->eventDispatcher:Le5/l$a;

    iget-object v1, p0, Le5/s;->decoderCounters:Lf5/e;

    invoke-virtual {v0, v1}, Le5/l$a;->a(Lf5/e;)V

    return-void

    :catchall_19
    move-exception v0

    iget-object v1, p0, Le5/s;->eventDispatcher:Le5/l$a;

    iget-object v2, p0, Le5/s;->decoderCounters:Lf5/e;

    invoke-virtual {v1, v2}, Le5/l$a;->a(Lf5/e;)V

    throw v0
.end method

.method public onEnabled(ZZ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    new-instance p1, Lf5/e;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le5/s;->decoderCounters:Lf5/e;

    iget-object p2, p0, Le5/s;->eventDispatcher:Le5/l$a;

    iget-object v0, p2, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v0, :cond_16

    new-instance v1, Landroidx/appcompat/app/l;

    const/4 v2, 0x4

    invoke-direct {v1, v2, p2, p1}, Landroidx/appcompat/app/l;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_16
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->getConfiguration()Lc5/l1;

    move-result-object p1

    iget-boolean p1, p1, Lc5/l1;->a:Z

    if-eqz p1, :cond_24

    iget-object p1, p0, Le5/s;->audioSink:Le5/m;

    invoke-interface {p1}, Le5/m;->o()V

    return-void

    :cond_24
    iget-object p1, p0, Le5/s;->audioSink:Le5/m;

    invoke-interface {p1}, Le5/m;->e()V

    return-void
.end method

.method public onPositionDiscontinuity()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Le5/s;->allowPositionDiscontinuity:Z

    return-void
.end method

.method public onPositionReset(JZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-boolean p3, p0, Le5/s;->experimentalKeepAudioTrackOnSeek:Z

    if-eqz p3, :cond_a

    iget-object p3, p0, Le5/s;->audioSink:Le5/m;

    invoke-interface {p3}, Le5/m;->j()V

    goto :goto_f

    :cond_a
    iget-object p3, p0, Le5/s;->audioSink:Le5/m;

    invoke-interface {p3}, Le5/m;->flush()V

    :goto_f
    iput-wide p1, p0, Le5/s;->currentPositionUs:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Le5/s;->allowFirstBufferPositionDiscontinuity:Z

    iput-boolean p1, p0, Le5/s;->allowPositionDiscontinuity:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Le5/s;->inputStreamEnded:Z

    iput-boolean p1, p0, Le5/s;->outputStreamEnded:Z

    iget-object p1, p0, Le5/s;->decoder:Lf5/d;

    if-eqz p1, :cond_22

    invoke-direct {p0}, Le5/s;->flushDecoder()V

    :cond_22
    return-void
.end method

.method public onQueueInputBuffer(Lf5/g;)V
    .registers 7

    iget-boolean v0, p0, Le5/s;->allowFirstBufferPositionDiscontinuity:Z

    if-eqz v0, :cond_23

    const/high16 v0, -0x80000000

    invoke-virtual {p1, v0}, Lf5/a;->g(I)Z

    move-result v0

    if-nez v0, :cond_23

    iget-wide v0, p1, Lf5/g;->e:J

    iget-wide v2, p0, Le5/s;->currentPositionUs:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/32 v2, 0x7a120

    cmp-long v4, v0, v2

    if-lez v4, :cond_20

    iget-wide v0, p1, Lf5/g;->e:J

    iput-wide v0, p0, Le5/s;->currentPositionUs:J

    :cond_20
    const/4 p1, 0x0

    iput-boolean p1, p0, Le5/s;->allowFirstBufferPositionDiscontinuity:Z

    :cond_23
    return-void
.end method

.method public onStarted()V
    .registers 2

    iget-object v0, p0, Le5/s;->audioSink:Le5/m;

    invoke-interface {v0}, Le5/m;->play()V

    return-void
.end method

.method public onStopped()V
    .registers 2

    invoke-direct {p0}, Le5/s;->updateCurrentPosition()V

    iget-object v0, p0, Le5/s;->audioSink:Le5/m;

    invoke-interface {v0}, Le5/m;->pause()V

    return-void
.end method

.method public render(JJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-boolean p1, p0, Le5/s;->outputStreamEnded:Z

    const/16 p2, 0x138a

    if-eqz p1, :cond_16

    :try_start_6
    iget-object p1, p0, Le5/s;->audioSink:Le5/m;

    invoke-interface {p1}, Le5/m;->k()V
    :try_end_b
    .catch Le5/m$e; {:try_start_6 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception p1

    iget-object p3, p1, Le5/m$e;->b:Lcom/google/android/exoplayer2/Format;

    iget-boolean p4, p1, Le5/m$e;->a:Z

    invoke-virtual {p0, p1, p3, p4, p2}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;ZI)Lc5/m;

    move-result-object p1

    throw p1

    :cond_16
    iget-object p1, p0, Le5/s;->inputFormat:Lcom/google/android/exoplayer2/Format;

    if-nez p1, :cond_4c

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->getFormatHolder()Lc5/p0;

    move-result-object p1

    iget-object p3, p0, Le5/s;->flagsOnlyBuffer:Lf5/g;

    invoke-virtual {p3}, Lf5/g;->f()V

    iget-object p3, p0, Le5/s;->flagsOnlyBuffer:Lf5/g;

    const/4 p4, 0x2

    invoke-virtual {p0, p1, p3, p4}, Lcom/google/android/exoplayer2/a;->readSource(Lc5/p0;Lf5/g;I)I

    move-result p3

    const/4 p4, -0x5

    if-ne p3, p4, :cond_31

    invoke-direct {p0, p1}, Le5/s;->onInputFormatChanged(Lc5/p0;)V

    goto :goto_4c

    :cond_31
    const/4 p1, -0x4

    if-ne p3, p1, :cond_b0

    iget-object p1, p0, Le5/s;->flagsOnlyBuffer:Lf5/g;

    const/4 p3, 0x4

    invoke-virtual {p1, p3}, Lf5/a;->g(I)Z

    move-result p1

    invoke-static {p1}, Ld7/a;->d(Z)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Le5/s;->inputStreamEnded:Z

    :try_start_41
    invoke-direct {p0}, Le5/s;->processEndOfStream()V
    :try_end_44
    .catch Le5/m$e; {:try_start_41 .. :try_end_44} :catch_45

    return-void

    :catch_45
    move-exception p1

    const/4 p3, 0x0

    invoke-virtual {p0, p1, p3, p2}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;I)Lc5/m;

    move-result-object p1

    throw p1

    :cond_4c
    :goto_4c
    invoke-direct {p0}, Le5/s;->maybeInitDecoder()V

    iget-object p1, p0, Le5/s;->decoder:Lf5/d;

    if-eqz p1, :cond_b0

    const/16 p1, 0x1389

    :try_start_55
    const-string p3, "drainAndFeed"

    invoke-static {p3}, La4/c;->c(Ljava/lang/String;)V

    :goto_5a
    invoke-direct {p0}, Le5/s;->drainOutputBuffer()Z

    move-result p3

    if-eqz p3, :cond_61

    goto :goto_5a

    :cond_61
    :goto_61
    invoke-direct {p0}, Le5/s;->feedInputBuffer()Z

    move-result p3

    if-eqz p3, :cond_68

    goto :goto_61

    :cond_68
    invoke-static {}, La4/c;->h()V
    :try_end_6b
    .catch Lf5/f; {:try_start_55 .. :try_end_6b} :catch_76
    .catch Le5/m$a; {:try_start_55 .. :try_end_6b} :catch_74
    .catch Le5/m$b; {:try_start_55 .. :try_end_6b} :catch_72
    .catch Le5/m$e; {:try_start_55 .. :try_end_6b} :catch_70

    iget-object p1, p0, Le5/s;->decoderCounters:Lf5/e;

    monitor-enter p1

    monitor-exit p1

    return-void

    :catch_70
    move-exception p1

    goto :goto_78

    :catch_72
    move-exception p2

    goto :goto_81

    :catch_74
    move-exception p2

    goto :goto_8a

    :catch_76
    move-exception p1

    goto :goto_91

    :goto_78
    iget-object p3, p1, Le5/m$e;->b:Lcom/google/android/exoplayer2/Format;

    iget-boolean p4, p1, Le5/m$e;->a:Z

    invoke-virtual {p0, p1, p3, p4, p2}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;ZI)Lc5/m;

    move-result-object p1

    throw p1

    :goto_81
    iget-object p3, p2, Le5/m$b;->b:Lcom/google/android/exoplayer2/Format;

    iget-boolean p4, p2, Le5/m$b;->a:Z

    invoke-virtual {p0, p2, p3, p4, p1}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;ZI)Lc5/m;

    move-result-object p1

    throw p1

    :goto_8a
    iget-object p3, p2, Le5/m$a;->a:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p0, p2, p3, p1}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;I)Lc5/m;

    move-result-object p1

    throw p1

    :goto_91
    const-string p2, "DecoderAudioRenderer"

    const-string p3, "Audio codec error"

    invoke-static {p2, p3, p1}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object p2, p0, Le5/s;->eventDispatcher:Le5/l$a;

    iget-object p3, p2, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz p3, :cond_a7

    new-instance p4, Lcom/applovin/impl/x9;

    const/4 v0, 0x2

    invoke-direct {p4, v0, p2, p1}, Lcom/applovin/impl/x9;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p3, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_a7
    iget-object p2, p0, Le5/s;->inputFormat:Lcom/google/android/exoplayer2/Format;

    const/16 p3, 0xfa3

    invoke-virtual {p0, p1, p2, p3}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;I)Lc5/m;

    move-result-object p1

    throw p1

    :cond_b0
    return-void
.end method

.method public setPlaybackParameters(Lc5/f1;)V
    .registers 3

    iget-object v0, p0, Le5/s;->audioSink:Le5/m;

    invoke-interface {v0, p1}, Le5/m;->setPlaybackParameters(Lc5/f1;)V

    return-void
.end method

.method public final sinkSupportsFormat(Lcom/google/android/exoplayer2/Format;)Z
    .registers 3

    iget-object v0, p0, Le5/s;->audioSink:Le5/m;

    invoke-interface {v0, p1}, Le5/m;->supportsFormat(Lcom/google/android/exoplayer2/Format;)Z

    move-result p1

    return p1
.end method

.method public final supportsFormat(Lcom/google/android/exoplayer2/Format;)I
    .registers 5

    iget-object v0, p1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {v0}, Ld7/s;->j(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    :cond_a
    invoke-virtual {p0, p1}, Le5/s;->supportsFormatInternal(Lcom/google/android/exoplayer2/Format;)I

    move-result p1

    const/4 v0, 0x2

    if-gt p1, v0, :cond_12

    return p1

    :cond_12
    sget v0, Ld7/j0;->a:I

    const/16 v2, 0x15

    if-lt v0, v2, :cond_1a

    const/16 v1, 0x20

    :cond_1a
    or-int/lit8 p1, p1, 0x8

    or-int/2addr p1, v1

    return p1
.end method

.method public abstract supportsFormatInternal(Lcom/google/android/exoplayer2/Format;)I
.end method

###### Class e5.s.a (e5.s$a)
.class public final Le5/s$a;
.super Ljava/lang/Object;

# interfaces
.implements Le5/m$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Le5/s;


# direct methods
.method public constructor <init>(Le5/s;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le5/s$a;->a:Le5/s;

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .registers 5

    iget-object v0, p0, Le5/s$a;->a:Le5/s;

    invoke-static {v0}, Le5/s;->access$100(Le5/s;)Le5/l$a;

    move-result-object v0

    iget-object v1, v0, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v1, :cond_12

    new-instance v2, Le5/i;

    invoke-direct {v2, v0, p1}, Le5/i;-><init>(Le5/l$a;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_12
    return-void
.end method

.method public final synthetic b(J)V
    .registers 3

    return-void
.end method

.method public final c(J)V
    .registers 6

    iget-object v0, p0, Le5/s$a;->a:Le5/s;

    invoke-static {v0}, Le5/s;->access$100(Le5/s;)Le5/l$a;

    move-result-object v0

    iget-object v1, v0, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v1, :cond_12

    new-instance v2, Le5/k;

    invoke-direct {v2, v0, p1, p2}, Le5/k;-><init>(Le5/l$a;J)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_12
    return-void
.end method

.method public final d(Ljava/lang/Exception;)V
    .registers 6

    const-string v0, "DecoderAudioRenderer"

    const-string v1, "Audio sink error"

    invoke-static {v0, v1, p1}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v0, p0, Le5/s$a;->a:Le5/s;

    invoke-static {v0}, Le5/s;->access$100(Le5/s;)Le5/l$a;

    move-result-object v0

    iget-object v1, v0, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v1, :cond_1a

    new-instance v2, Lcom/applovin/impl/p9;

    const/4 v3, 0x6

    invoke-direct {v2, v3, v0, p1}, Lcom/applovin/impl/p9;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1a
    return-void
.end method

.method public final e()V
    .registers 2

    iget-object v0, p0, Le5/s$a;->a:Le5/s;

    invoke-virtual {v0}, Le5/s;->onPositionDiscontinuity()V

    return-void
.end method

.method public final f(IJJ)V
    .registers 14

    iget-object v0, p0, Le5/s$a;->a:Le5/s;

    invoke-static {v0}, Le5/s;->access$100(Le5/s;)Le5/l$a;

    move-result-object v2

    iget-object v0, v2, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v0, :cond_15

    new-instance v1, Le5/h;

    move v3, p1

    move-wide v4, p2

    move-wide v6, p4

    invoke-direct/range {v1 .. v7}, Le5/h;-><init>(Le5/l$a;IJJ)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_15
    return-void
.end method

.method public final synthetic g()V
    .registers 1

    return-void
.end method
