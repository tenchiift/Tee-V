###### Class com.google.android.exoplayer2.ext.ffmpeg.FfmpegAudioRenderer (com.google.android.exoplayer2.ext.ffmpeg.FfmpegAudioRenderer)
.class public final Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioRenderer;
.super Le5/s;


# static fields
.field private static final DEFAULT_INPUT_BUFFER_SIZE:I = 0x1680

.field private static final NUM_BUFFERS:I = 0x10

.field private static final TAG:Ljava/lang/String; = "FfmpegAudioRenderer"


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    new-array v0, v0, [Le5/g;

    const/4 v1, 0x0

    invoke-direct {p0, v1, v1, v0}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioRenderer;-><init>(Landroid/os/Handler;Le5/l;[Le5/g;)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Le5/l;Le5/m;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Le5/s;-><init>(Landroid/os/Handler;Le5/l;Le5/m;)V

    return-void
.end method

.method public varargs constructor <init>(Landroid/os/Handler;Le5/l;[Le5/g;)V
    .registers 6

    new-instance v0, Le5/t;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p3}, Le5/t;-><init>(Le5/e;[Le5/g;)V

    invoke-direct {p0, p1, p2, v0}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioRenderer;-><init>(Landroid/os/Handler;Le5/l;Le5/m;)V

    return-void
.end method

.method private shouldOutputFloat(Lcom/google/android/exoplayer2/Format;)Z
    .registers 7

    const/4 v0, 0x2

    invoke-direct {p0, p1, v0}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioRenderer;->sinkSupportsFormat(Lcom/google/android/exoplayer2/Format;I)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_9

    return v2

    :cond_9
    iget v1, p1, Lcom/google/android/exoplayer2/Format;->y:I

    iget v3, p1, Lcom/google/android/exoplayer2/Format;->z:I

    const/4 v4, 0x4

    invoke-static {v4, v1, v3}, Ld7/j0;->w(III)Lcom/google/android/exoplayer2/Format;

    move-result-object v1

    invoke-virtual {p0, v1}, Le5/s;->getSinkFormatSupport(Lcom/google/android/exoplayer2/Format;)I

    move-result v1

    if-eq v1, v0, :cond_1a

    const/4 p1, 0x0

    return p1

    :cond_1a
    const-string v0, "audio/ac3"

    iget-object p1, p1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v2

    return p1
.end method

.method private sinkSupportsFormat(Lcom/google/android/exoplayer2/Format;I)Z
    .registers 4

    iget v0, p1, Lcom/google/android/exoplayer2/Format;->y:I

    iget p1, p1, Lcom/google/android/exoplayer2/Format;->z:I

    invoke-static {p2, v0, p1}, Ld7/j0;->w(III)Lcom/google/android/exoplayer2/Format;

    move-result-object p1

    invoke-virtual {p0, p1}, Le5/s;->sinkSupportsFormat(Lcom/google/android/exoplayer2/Format;)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public createDecoder(Lcom/google/android/exoplayer2/Format;Lh5/i;)Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioDecoder;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegDecoderException;
        }
    .end annotation

    const-string p2, "createFfmpegAudioDecoder"

    invoke-static {p2}, La4/c;->c(Ljava/lang/String;)V

    iget p2, p1, Lcom/google/android/exoplayer2/Format;->m:I

    const/4 v0, -0x1

    if-eq p2, v0, :cond_c

    move v4, p2

    goto :goto_10

    :cond_c
    const/16 p2, 0x1680

    const/16 v4, 0x1680

    :goto_10
    new-instance v0, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioDecoder;

    const/16 v3, 0x10

    invoke-direct {p0, p1}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioRenderer;->shouldOutputFloat(Lcom/google/android/exoplayer2/Format;)Z

    move-result v5

    const/16 v2, 0x10

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioDecoder;-><init>(Lcom/google/android/exoplayer2/Format;IIIZ)V

    invoke-static {}, La4/c;->h()V

    return-object v0
.end method

.method public bridge synthetic createDecoder(Lcom/google/android/exoplayer2/Format;Lh5/i;)Lf5/d;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lf5/f;
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioRenderer;->createDecoder(Lcom/google/android/exoplayer2/Format;Lh5/i;)Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioDecoder;

    move-result-object p1

    return-object p1
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    const-string v0, "FfmpegAudioRenderer"

    return-object v0
.end method

.method public getOutputFormat(Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioDecoder;)Lcom/google/android/exoplayer2/Format;
    .registers 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const-string v1, "audio/raw"

    iput-object v1, v0, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioDecoder;->getChannelCount()I

    move-result v1

    iput v1, v0, Lcom/google/android/exoplayer2/Format$b;->x:I

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioDecoder;->getSampleRate()I

    move-result v1

    iput v1, v0, Lcom/google/android/exoplayer2/Format$b;->y:I

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioDecoder;->getEncoding()I

    move-result p1

    iput p1, v0, Lcom/google/android/exoplayer2/Format$b;->z:I

    new-instance p1, Lcom/google/android/exoplayer2/Format;

    invoke-direct {p1, v0}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    return-object p1
.end method

.method public bridge synthetic getOutputFormat(Lf5/d;)Lcom/google/android/exoplayer2/Format;
    .registers 2

    check-cast p1, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioDecoder;

    invoke-virtual {p0, p1}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioRenderer;->getOutputFormat(Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioDecoder;)Lcom/google/android/exoplayer2/Format;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic setPlaybackSpeed(FF)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    return-void
.end method

.method public supportsFormatInternal(Lcom/google/android/exoplayer2/Format;)I
    .registers 5

    iget-object v0, p1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-static {v0}, Ld7/s;->j(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_12

    goto :goto_2f

    :cond_12
    invoke-static {v0}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;->supportsFormat(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2d

    const/4 v0, 0x2

    invoke-direct {p0, p1, v0}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioRenderer;->sinkSupportsFormat(Lcom/google/android/exoplayer2/Format;I)Z

    move-result v1

    const/4 v2, 0x4

    if-nez v1, :cond_27

    invoke-direct {p0, p1, v2}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegAudioRenderer;->sinkSupportsFormat(Lcom/google/android/exoplayer2/Format;I)Z

    move-result v1

    if-nez v1, :cond_27

    goto :goto_2d

    :cond_27
    iget-object p1, p1, Lcom/google/android/exoplayer2/Format;->E:Ljava/lang/Class;

    if-eqz p1, :cond_2c

    return v0

    :cond_2c
    return v2

    :cond_2d
    :goto_2d
    const/4 p1, 0x1

    return p1

    :cond_2f
    :goto_2f
    const/4 p1, 0x0

    return p1
.end method

.method public final supportsMixedMimeTypeAdaptation()I
    .registers 2

    const/16 v0, 0x8

    return v0
.end method
