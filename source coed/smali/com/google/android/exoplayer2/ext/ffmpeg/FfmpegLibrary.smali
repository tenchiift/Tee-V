###### Class com.google.android.exoplayer2.ext.ffmpeg.FfmpegLibrary (com.google.android.exoplayer2.ext.ffmpeg.FfmpegLibrary)
.class public final Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;
.super Ljava/lang/Object;


# static fields
.field private static final LOADER:Ld7/l;

.field private static final TAG:Ljava/lang/String; = "FfmpegLibrary"

.field private static inputBufferPaddingSize:I

.field private static version:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "goog.exo.ffmpeg"

    invoke-static {v0}, Lc5/n0;->a(Ljava/lang/String;)V

    new-instance v0, Ld7/l;

    const-string v1, "ffmpegJNI"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Ld7/l;->a:[Ljava/lang/String;

    sput-object v0, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;->LOADER:Ld7/l;

    const/4 v0, -0x1

    sput v0, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;->inputBufferPaddingSize:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native ffmpegGetInputBufferPaddingSize()I
.end method

.method private static native ffmpegGetVersion()Ljava/lang/String;
.end method

.method private static native ffmpegHasDecoder(Ljava/lang/String;)Z
.end method

.method public static getCodecName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_120

    goto/16 :goto_f0

    :sswitch_d
    const-string v0, "audio/g711-mlaw"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_17

    goto/16 :goto_f0

    :cond_17
    const/16 v1, 0x11

    goto/16 :goto_f0

    :sswitch_1b
    const-string v0, "audio/g711-alaw"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_25

    goto/16 :goto_f0

    :cond_25
    const/16 v1, 0x10

    goto/16 :goto_f0

    :sswitch_29
    const-string v0, "audio/true-hd"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_33

    goto/16 :goto_f0

    :cond_33
    const/16 v1, 0xf

    goto/16 :goto_f0

    :sswitch_37
    const-string v0, "audio/vnd.dts.hd"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_41

    goto/16 :goto_f0

    :cond_41
    const/16 v1, 0xe

    goto/16 :goto_f0

    :sswitch_45
    const-string v0, "audio/opus"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4f

    goto/16 :goto_f0

    :cond_4f
    const/16 v1, 0xd

    goto/16 :goto_f0

    :sswitch_53
    const-string v0, "audio/mpeg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5d

    goto/16 :goto_f0

    :cond_5d
    const/16 v1, 0xc

    goto/16 :goto_f0

    :sswitch_61
    const-string v0, "audio/flac"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6b

    goto/16 :goto_f0

    :cond_6b
    const/16 v1, 0xb

    goto/16 :goto_f0

    :sswitch_6f
    const-string v0, "audio/eac3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_79

    goto/16 :goto_f0

    :cond_79
    const/16 v1, 0xa

    goto/16 :goto_f0

    :sswitch_7d
    const-string v0, "audio/alac"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_87

    goto/16 :goto_f0

    :cond_87
    const/16 v1, 0x9

    goto/16 :goto_f0

    :sswitch_8b
    const-string v0, "audio/3gpp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_95

    goto/16 :goto_f0

    :cond_95
    const/16 v1, 0x8

    goto/16 :goto_f0

    :sswitch_99
    const-string v0, "audio/ac3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a2

    goto :goto_f0

    :cond_a2
    const/4 v1, 0x7

    goto :goto_f0

    :sswitch_a4
    const-string v0, "audio/mp4a-latm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_ad

    goto :goto_f0

    :cond_ad
    const/4 v1, 0x6

    goto :goto_f0

    :sswitch_af
    const-string v0, "audio/mpeg-L2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b8

    goto :goto_f0

    :cond_b8
    const/4 v1, 0x5

    goto :goto_f0

    :sswitch_ba
    const-string v0, "audio/mpeg-L1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c3

    goto :goto_f0

    :cond_c3
    const/4 v1, 0x4

    goto :goto_f0

    :sswitch_c5
    const-string v0, "audio/vorbis"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_ce

    goto :goto_f0

    :cond_ce
    const/4 v1, 0x3

    goto :goto_f0

    :sswitch_d0
    const-string v0, "audio/vnd.dts"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_d9

    goto :goto_f0

    :cond_d9
    const/4 v1, 0x2

    goto :goto_f0

    :sswitch_db
    const-string v0, "audio/amr-wb"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_e4

    goto :goto_f0

    :cond_e4
    const/4 v1, 0x1

    goto :goto_f0

    :sswitch_e6
    const-string v0, "audio/eac3-joc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_ef

    goto :goto_f0

    :cond_ef
    const/4 v1, 0x0

    :goto_f0
    packed-switch v1, :pswitch_data_16a

    const/4 p0, 0x0

    return-object p0

    :pswitch_f5
    const-string p0, "pcm_mulaw"

    return-object p0

    :pswitch_f8
    const-string p0, "pcm_alaw"

    return-object p0

    :pswitch_fb
    const-string p0, "truehd"

    return-object p0

    :pswitch_fe
    const-string p0, "opus"

    return-object p0

    :pswitch_101
    const-string p0, "flac"

    return-object p0

    :pswitch_104
    const-string p0, "alac"

    return-object p0

    :pswitch_107
    const-string p0, "amrnb"

    return-object p0

    :pswitch_10a
    const-string p0, "ac3"

    return-object p0

    :pswitch_10d
    const-string p0, "aac"

    return-object p0

    :pswitch_110
    const-string p0, "mp3"

    return-object p0

    :pswitch_113
    const-string p0, "vorbis"

    return-object p0

    :pswitch_116
    const-string p0, "dca"

    return-object p0

    :pswitch_119
    const-string p0, "amrwb"

    return-object p0

    :pswitch_11c
    const-string p0, "eac3"

    return-object p0

    nop

    :sswitch_data_120
    .sparse-switch
        -0x7e929daa -> :sswitch_e6
        -0x5fc6f775 -> :sswitch_db
        -0x41455b98 -> :sswitch_d0
        -0x3bd43e14 -> :sswitch_c5
        -0x19cc928c -> :sswitch_ba
        -0x19cc928b -> :sswitch_af
        -0x3313c2e -> :sswitch_a4
        0xb269698 -> :sswitch_99
        0x59976a2d -> :sswitch_8b
        0x59ac6426 -> :sswitch_7d
        0x59ae0c65 -> :sswitch_6f
        0x59aeaa01 -> :sswitch_61
        0x59b1e81e -> :sswitch_53
        0x59b2d2d8 -> :sswitch_45
        0x59c2dc42 -> :sswitch_37
        0x5cc95062 -> :sswitch_29
        0x71710385 -> :sswitch_1b
        0x717677f9 -> :sswitch_d
    .end sparse-switch

    :pswitch_data_16a
    .packed-switch 0x0
        :pswitch_11c
        :pswitch_119
        :pswitch_116
        :pswitch_113
        :pswitch_110
        :pswitch_110
        :pswitch_10d
        :pswitch_10a
        :pswitch_107
        :pswitch_104
        :pswitch_11c
        :pswitch_101
        :pswitch_110
        :pswitch_fe
        :pswitch_116
        :pswitch_fb
        :pswitch_f8
        :pswitch_f5
    .end packed-switch
.end method

.method public static getInputBufferPaddingSize()I
    .registers 2

    invoke-static {}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;->isAvailable()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_8

    return v1

    :cond_8
    sget v0, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;->inputBufferPaddingSize:I

    if-ne v0, v1, :cond_12

    invoke-static {}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;->ffmpegGetInputBufferPaddingSize()I

    move-result v0

    sput v0, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;->inputBufferPaddingSize:I

    :cond_12
    sget v0, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;->inputBufferPaddingSize:I

    return v0
.end method

.method public static getVersion()Ljava/lang/String;
    .registers 1

    invoke-static {}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return-object v0

    :cond_8
    sget-object v0, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;->version:Ljava/lang/String;

    if-nez v0, :cond_12

    invoke-static {}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;->ffmpegGetVersion()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;->version:Ljava/lang/String;

    :cond_12
    sget-object v0, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;->version:Ljava/lang/String;

    return-object v0
.end method

.method public static isAvailable()Z
    .registers 6

    sget-object v0, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;->LOADER:Ld7/l;

    monitor-enter v0

    :try_start_3
    iget-boolean v1, v0, Ld7/l;->b:Z

    if-eqz v1, :cond_d

    iget-boolean v1, v0, Ld7/l;->c:Z
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_b

    monitor-exit v0

    return v1

    :catchall_b
    move-exception v1

    goto :goto_41

    :cond_d
    const/4 v1, 0x1

    :try_start_e
    iput-boolean v1, v0, Ld7/l;->b:Z
    :try_end_10
    .catchall {:try_start_e .. :try_end_10} :catchall_b

    :try_start_10
    iget-object v2, v0, Ld7/l;->a:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_14
    if-ge v4, v3, :cond_1e

    aget-object v5, v2, v4

    invoke-static {v5}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    :cond_1e
    iput-boolean v1, v0, Ld7/l;->c:Z
    :try_end_20
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_10 .. :try_end_20} :catch_21
    .catchall {:try_start_10 .. :try_end_20} :catchall_b

    goto :goto_3d

    :catch_21
    :try_start_21
    const-string v1, "LibraryLoader"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to load "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Ld7/l;->a:[Ljava/lang/String;

    invoke-static {v3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3d
    iget-boolean v1, v0, Ld7/l;->c:Z
    :try_end_3f
    .catchall {:try_start_21 .. :try_end_3f} :catchall_b

    monitor-exit v0

    return v1

    :goto_41
    :try_start_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_b

    throw v1
.end method

.method public static varargs setLibraries([Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;->LOADER:Ld7/l;

    monitor-enter v0

    :try_start_3
    iget-boolean v1, v0, Ld7/l;->b:Z

    const-string v2, "Cannot set libraries after loading"

    if-nez v1, :cond_f

    iput-object p0, v0, Ld7/l;->a:[Ljava/lang/String;
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_d

    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    goto :goto_15

    :cond_f
    :try_start_f
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_f .. :try_end_16} :catchall_d

    throw p0
.end method

.method public static supportsFormat(Ljava/lang/String;)Z
    .registers 4

    invoke-static {}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;->isAvailable()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    invoke-static {p0}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;->getCodecName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_f

    return v1

    :cond_f
    invoke-static {p0}, Lcom/google/android/exoplayer2/ext/ffmpeg/FfmpegLibrary;->ffmpegHasDecoder(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2e

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "No "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " decoder available. Check the FFmpeg build configuration."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "FfmpegLibrary"

    invoke-static {v0, p0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_2e
    const/4 p0, 0x1

    return p0
.end method
