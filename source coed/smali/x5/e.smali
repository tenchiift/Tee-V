###### Class x5.e (x5.e)
.class public final Lx5/e;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Landroid/media/MediaCodecInfo$CodecCapabilities;

.field public final e:Z

.field public final f:Z

.field public final g:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;ZZ)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lx5/e;->a:Ljava/lang/String;

    iput-object p2, p0, Lx5/e;->b:Ljava/lang/String;

    iput-object p3, p0, Lx5/e;->c:Ljava/lang/String;

    iput-object p4, p0, Lx5/e;->d:Landroid/media/MediaCodecInfo$CodecCapabilities;

    iput-boolean p5, p0, Lx5/e;->e:Z

    iput-boolean p6, p0, Lx5/e;->f:Z

    invoke-static {p2}, Ld7/s;->l(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lx5/e;->g:Z

    return-void
.end method

.method public static a(Landroid/media/MediaCodecInfo$VideoCapabilities;IID)Z
    .registers 8

    invoke-virtual {p0}, Landroid/media/MediaCodecInfo$VideoCapabilities;->getWidthAlignment()I

    move-result v0

    invoke-virtual {p0}, Landroid/media/MediaCodecInfo$VideoCapabilities;->getHeightAlignment()I

    move-result v1

    new-instance v2, Landroid/graphics/Point;

    invoke-static {p1, v0}, Ld7/j0;->g(II)I

    move-result p1

    mul-int p1, p1, v0

    invoke-static {p2, v1}, Ld7/j0;->g(II)I

    move-result p2

    mul-int p2, p2, v1

    invoke-direct {v2, p1, p2}, Landroid/graphics/Point;-><init>(II)V

    iget p1, v2, Landroid/graphics/Point;->x:I

    iget p2, v2, Landroid/graphics/Point;->y:I

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    cmpl-double v2, p3, v0

    if-eqz v2, :cond_33

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpg-double v2, p3, v0

    if-gez v2, :cond_2a

    goto :goto_33

    :cond_2a
    invoke-static {p3, p4}, Ljava/lang/Math;->floor(D)D

    move-result-wide p3

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/media/MediaCodecInfo$VideoCapabilities;->areSizeAndRateSupported(IID)Z

    move-result p0

    return p0

    :cond_33
    :goto_33
    invoke-virtual {p0, p1, p2}, Landroid/media/MediaCodecInfo$VideoCapabilities;->isSizeSupported(II)Z

    move-result p0

    return p0
.end method

.method public static f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;Z)Lx5/e;
    .registers 12

    new-instance v0, Lx5/e;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p3, :cond_3d

    sget v3, Ld7/j0;->a:I

    const/16 v4, 0x13

    if-lt v3, v4, :cond_3d

    const-string v4, "adaptive-playback"

    invoke-virtual {p3, v4}, Landroid/media/MediaCodecInfo$CodecCapabilities;->isFeatureSupported(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const/16 v4, 0x16

    if-gt v3, v4, :cond_3b

    sget-object v3, Ld7/j0;->d:Ljava/lang/String;

    const-string v4, "ODROID-XU3"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2a

    const-string v4, "Nexus 10"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3b

    :cond_2a
    const-string v3, "OMX.Exynos.AVC.Decoder"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3d

    const-string v3, "OMX.Exynos.AVC.Decoder.secure"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3b

    goto :goto_3d

    :cond_3b
    const/4 v5, 0x1

    goto :goto_3e

    :cond_3d
    :goto_3d
    const/4 v5, 0x0

    :goto_3e
    const/16 v3, 0x15

    if-eqz p3, :cond_4c

    sget v4, Ld7/j0;->a:I

    if-lt v4, v3, :cond_4c

    const-string v4, "tunneled-playback"

    invoke-virtual {p3, v4}, Landroid/media/MediaCodecInfo$CodecCapabilities;->isFeatureSupported(Ljava/lang/String;)Z

    move-result v4

    :cond_4c
    if-nez p4, :cond_63

    if-eqz p3, :cond_5d

    sget p4, Ld7/j0;->a:I

    if-lt p4, v3, :cond_5d

    const-string p4, "secure-playback"

    invoke-virtual {p3, p4}, Landroid/media/MediaCodecInfo$CodecCapabilities;->isFeatureSupported(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_5d

    goto :goto_63

    :cond_5d
    const/4 v6, 0x0

    :goto_5e
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    goto :goto_65

    :cond_63
    :goto_63
    const/4 v6, 0x1

    goto :goto_5e

    :goto_65
    invoke-direct/range {v0 .. v6}, Lx5/e;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;ZZ)V

    return-object v0
.end method


# virtual methods
.method public final b(Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;)Lf5/h;
    .registers 11

    iget-object v0, p1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    iget-object v1, p2, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {v0, v1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    const/16 v0, 0x8

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    iget-boolean v1, p0, Lx5/e;->g:Z

    if-eqz v1, :cond_71

    iget v1, p1, Lcom/google/android/exoplayer2/Format;->t:I

    iget v2, p2, Lcom/google/android/exoplayer2/Format;->t:I

    if-eq v1, v2, :cond_1a

    or-int/lit16 v0, v0, 0x400

    :cond_1a
    iget-boolean v1, p0, Lx5/e;->e:Z

    if-nez v1, :cond_2c

    iget v1, p1, Lcom/google/android/exoplayer2/Format;->q:I

    iget v2, p2, Lcom/google/android/exoplayer2/Format;->q:I

    if-ne v1, v2, :cond_2a

    iget v1, p1, Lcom/google/android/exoplayer2/Format;->r:I

    iget v2, p2, Lcom/google/android/exoplayer2/Format;->r:I

    if-eq v1, v2, :cond_2c

    :cond_2a
    or-int/lit16 v0, v0, 0x200

    :cond_2c
    iget-object v1, p1, Lcom/google/android/exoplayer2/Format;->x:Lcom/google/android/exoplayer2/video/ColorInfo;

    iget-object v2, p2, Lcom/google/android/exoplayer2/Format;->x:Lcom/google/android/exoplayer2/video/ColorInfo;

    invoke-static {v1, v2}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    or-int/lit16 v0, v0, 0x800

    :cond_38
    sget-object v1, Ld7/j0;->d:Ljava/lang/String;

    const-string v2, "SM-T230"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_54

    const-string v1, "OMX.MARVELL.VIDEO.HW.CODA7542DECODER"

    iget-object v2, p0, Lx5/e;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_54

    invoke-virtual {p1, p2}, Lcom/google/android/exoplayer2/Format;->c(Lcom/google/android/exoplayer2/Format;)Z

    move-result v1

    if-nez v1, :cond_54

    or-int/lit8 v0, v0, 0x2

    :cond_54
    if-nez v0, :cond_6c

    new-instance v1, Lf5/h;

    invoke-virtual {p1, p2}, Lcom/google/android/exoplayer2/Format;->c(Lcom/google/android/exoplayer2/Format;)Z

    move-result v0

    if-eqz v0, :cond_61

    const/4 v0, 0x3

    const/4 v5, 0x3

    goto :goto_63

    :cond_61
    const/4 v0, 0x2

    const/4 v5, 0x2

    :goto_63
    const/4 v6, 0x0

    iget-object v2, p0, Lx5/e;->a:Ljava/lang/String;

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, Lf5/h;-><init>(Ljava/lang/String;Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;II)V

    return-object v1

    :cond_6c
    move-object v4, p1

    move-object v5, p2

    :cond_6e
    move v7, v0

    goto/16 :goto_e2

    :cond_71
    move-object v4, p1

    move-object v5, p2

    iget p1, v4, Lcom/google/android/exoplayer2/Format;->y:I

    iget p2, v5, Lcom/google/android/exoplayer2/Format;->y:I

    if-eq p1, p2, :cond_7b

    or-int/lit16 v0, v0, 0x1000

    :cond_7b
    iget p1, v4, Lcom/google/android/exoplayer2/Format;->z:I

    iget p2, v5, Lcom/google/android/exoplayer2/Format;->z:I

    if-eq p1, p2, :cond_83

    or-int/lit16 v0, v0, 0x2000

    :cond_83
    iget p1, v4, Lcom/google/android/exoplayer2/Format;->A:I

    iget p2, v5, Lcom/google/android/exoplayer2/Format;->A:I

    if-eq p1, p2, :cond_8b

    or-int/lit16 v0, v0, 0x4000

    :cond_8b
    iget-object p1, p0, Lx5/e;->b:Ljava/lang/String;

    if-nez v0, :cond_c3

    const-string p2, "audio/mp4a-latm"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_c3

    invoke-static {v4}, Lx5/i;->c(Lcom/google/android/exoplayer2/Format;)Landroid/util/Pair;

    move-result-object p2

    invoke-static {v5}, Lx5/i;->c(Lcom/google/android/exoplayer2/Format;)Landroid/util/Pair;

    move-result-object v1

    if-eqz p2, :cond_c3

    if-eqz v1, :cond_c3

    iget-object p2, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x2a

    if-ne p2, v2, :cond_c3

    if-ne v1, v2, :cond_c3

    new-instance v2, Lf5/h;

    const/4 v6, 0x3

    const/4 v7, 0x0

    iget-object v3, p0, Lx5/e;->a:Ljava/lang/String;

    invoke-direct/range {v2 .. v7}, Lf5/h;-><init>(Ljava/lang/String;Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;II)V

    return-object v2

    :cond_c3
    invoke-virtual {v4, v5}, Lcom/google/android/exoplayer2/Format;->c(Lcom/google/android/exoplayer2/Format;)Z

    move-result p2

    if-nez p2, :cond_cb

    or-int/lit8 v0, v0, 0x20

    :cond_cb
    const-string p2, "audio/opus"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d6

    or-int/lit8 p1, v0, 0x2

    move v0, p1

    :cond_d6
    if-nez v0, :cond_6e

    new-instance v2, Lf5/h;

    const/4 v6, 0x1

    const/4 v7, 0x0

    iget-object v3, p0, Lx5/e;->a:Ljava/lang/String;

    invoke-direct/range {v2 .. v7}, Lf5/h;-><init>(Ljava/lang/String;Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;II)V

    return-object v2

    :goto_e2
    new-instance v2, Lf5/h;

    iget-object v3, p0, Lx5/e;->a:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v7}, Lf5/h;-><init>(Ljava/lang/String;Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;II)V

    return-object v2
.end method

.method public final c(Lcom/google/android/exoplayer2/Format;)Z
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lx5/i$b;
        }
    .end annotation

    iget-object v0, p1, Lcom/google/android/exoplayer2/Format;->i:Ljava/lang/String;

    const/16 v1, 0x10

    iget-boolean v2, p0, Lx5/e;->g:Z

    iget-object v3, p0, Lx5/e;->d:Landroid/media/MediaCodecInfo$CodecCapabilities;

    iget-object v4, p0, Lx5/e;->b:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v0, :cond_e5

    if-nez v4, :cond_12

    goto/16 :goto_e5

    :cond_12
    invoke-static {v0}, Ld7/s;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1a

    goto/16 :goto_e5

    :cond_1a
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    sget p1, Ld7/j0;->a:I

    return v5

    :cond_23
    invoke-static {p1}, Lx5/i;->c(Lcom/google/android/exoplayer2/Format;)Landroid/util/Pair;

    move-result-object v0

    if-nez v0, :cond_2b

    goto/16 :goto_e5

    :cond_2b
    iget-object v7, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v2, :cond_43

    const/16 v8, 0x2a

    if-eq v7, v8, :cond_43

    goto/16 :goto_e5

    :cond_43
    if-eqz v3, :cond_49

    iget-object v8, v3, Landroid/media/MediaCodecInfo$CodecCapabilities;->profileLevels:[Landroid/media/MediaCodecInfo$CodecProfileLevel;

    if-nez v8, :cond_4b

    :cond_49
    new-array v8, v5, [Landroid/media/MediaCodecInfo$CodecProfileLevel;

    :cond_4b
    sget v9, Ld7/j0;->a:I

    const/16 v10, 0x17

    if-gt v9, v10, :cond_d0

    const-string v9, "video/x-vnd.on2.vp9"

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_d0

    array-length v9, v8

    if-nez v9, :cond_d0

    if-eqz v3, :cond_73

    invoke-virtual {v3}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getVideoCapabilities()Landroid/media/MediaCodecInfo$VideoCapabilities;

    move-result-object v8

    if-eqz v8, :cond_73

    invoke-virtual {v8}, Landroid/media/MediaCodecInfo$VideoCapabilities;->getBitrateRange()Landroid/util/Range;

    move-result-object v8

    invoke-virtual {v8}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    goto :goto_74

    :cond_73
    const/4 v8, 0x0

    :goto_74
    const v9, 0xaba9500

    if-lt v8, v9, :cond_7c

    const/16 v8, 0x400

    goto :goto_c3

    :cond_7c
    const v9, 0x7270e00

    if-lt v8, v9, :cond_84

    const/16 v8, 0x200

    goto :goto_c3

    :cond_84
    const v9, 0x3938700

    if-lt v8, v9, :cond_8c

    const/16 v8, 0x100

    goto :goto_c3

    :cond_8c
    const v9, 0x1c9c380

    if-lt v8, v9, :cond_94

    const/16 v8, 0x80

    goto :goto_c3

    :cond_94
    const v9, 0x112a880

    if-lt v8, v9, :cond_9c

    const/16 v8, 0x40

    goto :goto_c3

    :cond_9c
    const v9, 0xb71b00

    if-lt v8, v9, :cond_a4

    const/16 v8, 0x20

    goto :goto_c3

    :cond_a4
    const v9, 0x6ddd00

    if-lt v8, v9, :cond_ac

    const/16 v8, 0x10

    goto :goto_c3

    :cond_ac
    const v9, 0x36ee80

    if-lt v8, v9, :cond_b4

    const/16 v8, 0x8

    goto :goto_c3

    :cond_b4
    const v9, 0x1b7740

    if-lt v8, v9, :cond_bb

    const/4 v8, 0x4

    goto :goto_c3

    :cond_bb
    const v9, 0xc3500

    if-lt v8, v9, :cond_c2

    const/4 v8, 0x2

    goto :goto_c3

    :cond_c2
    const/4 v8, 0x1

    :goto_c3
    new-instance v9, Landroid/media/MediaCodecInfo$CodecProfileLevel;

    invoke-direct {v9}, Landroid/media/MediaCodecInfo$CodecProfileLevel;-><init>()V

    iput v6, v9, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    iput v8, v9, Landroid/media/MediaCodecInfo$CodecProfileLevel;->level:I

    new-array v8, v6, [Landroid/media/MediaCodecInfo$CodecProfileLevel;

    aput-object v9, v8, v5

    :cond_d0
    array-length v9, v8

    const/4 v10, 0x0

    :goto_d2
    if-ge v10, v9, :cond_e2

    aget-object v11, v8, v10

    iget v12, v11, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    if-ne v12, v7, :cond_df

    iget v11, v11, Landroid/media/MediaCodecInfo$CodecProfileLevel;->level:I

    if-lt v11, v0, :cond_df

    goto :goto_e5

    :cond_df
    add-int/lit8 v10, v10, 0x1

    goto :goto_d2

    :cond_e2
    sget p1, Ld7/j0;->a:I

    return v5

    :cond_e5
    :goto_e5
    const/16 v0, 0x15

    if-eqz v2, :cond_109

    iget v1, p1, Lcom/google/android/exoplayer2/Format;->q:I

    if-lez v1, :cond_1e0

    iget v2, p1, Lcom/google/android/exoplayer2/Format;->r:I

    if-gtz v2, :cond_f3

    goto/16 :goto_1e0

    :cond_f3
    sget v3, Ld7/j0;->a:I

    if-lt v3, v0, :cond_ff

    iget p1, p1, Lcom/google/android/exoplayer2/Format;->s:F

    float-to-double v3, p1

    invoke-virtual {p0, v1, v2, v3, v4}, Lx5/e;->e(IID)Z

    move-result p1

    return p1

    :cond_ff
    mul-int v1, v1, v2

    invoke-static {}, Lx5/i;->h()I

    move-result p1

    if-gt v1, p1, :cond_1df

    goto/16 :goto_1e0

    :cond_109
    sget v2, Ld7/j0;->a:I

    if-lt v2, v0, :cond_1e0

    iget v0, p1, Lcom/google/android/exoplayer2/Format;->z:I

    const/4 v7, -0x1

    if-eq v0, v7, :cond_126

    if-nez v3, :cond_116

    goto/16 :goto_1df

    :cond_116
    invoke-virtual {v3}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getAudioCapabilities()Landroid/media/MediaCodecInfo$AudioCapabilities;

    move-result-object v8

    if-nez v8, :cond_11e

    goto/16 :goto_1df

    :cond_11e
    invoke-virtual {v8, v0}, Landroid/media/MediaCodecInfo$AudioCapabilities;->isSampleRateSupported(I)Z

    move-result v0

    if-nez v0, :cond_126

    goto/16 :goto_1df

    :cond_126
    iget p1, p1, Lcom/google/android/exoplayer2/Format;->y:I

    if-eq p1, v7, :cond_1e0

    if-nez v3, :cond_12e

    goto/16 :goto_1df

    :cond_12e
    invoke-virtual {v3}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getAudioCapabilities()Landroid/media/MediaCodecInfo$AudioCapabilities;

    move-result-object v0

    if-nez v0, :cond_136

    goto/16 :goto_1df

    :cond_136
    invoke-virtual {v0}, Landroid/media/MediaCodecInfo$AudioCapabilities;->getMaxInputChannelCount()I

    move-result v0

    if-gt v0, v6, :cond_1dd

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_144

    if-lez v0, :cond_144

    goto/16 :goto_1dd

    :cond_144
    const-string v2, "audio/mpeg"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1dd

    const-string v2, "audio/3gpp"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1dd

    const-string v2, "audio/amr-wb"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1dd

    const-string v2, "audio/mp4a-latm"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1dd

    const-string v2, "audio/vorbis"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1dd

    const-string v2, "audio/opus"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1dd

    const-string v2, "audio/raw"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1dd

    const-string v2, "audio/flac"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1dd

    const-string v2, "audio/g711-alaw"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1dd

    const-string v2, "audio/g711-mlaw"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1dd

    const-string v2, "audio/gsm"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19d

    goto :goto_1dd

    :cond_19d
    const-string v2, "audio/ac3"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a7

    const/4 v1, 0x6

    goto :goto_1b2

    :cond_1a7
    const-string v2, "audio/eac3"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b0

    goto :goto_1b2

    :cond_1b0
    const/16 v1, 0x1e

    :goto_1b2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "AssumedMaxChannelAdjustment: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lx5/e;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " to "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MediaCodecInfo"

    invoke-static {v2, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    move v0, v1

    :cond_1dd
    :goto_1dd
    if-ge v0, p1, :cond_1e0

    :cond_1df
    :goto_1df
    return v5

    :cond_1e0
    :goto_1e0
    return v6
.end method

.method public final d(Lcom/google/android/exoplayer2/Format;)Z
    .registers 3

    iget-boolean v0, p0, Lx5/e;->g:Z

    if-eqz v0, :cond_7

    iget-boolean p1, p0, Lx5/e;->e:Z

    return p1

    :cond_7
    invoke-static {p1}, Lx5/i;->c(Lcom/google/android/exoplayer2/Format;)Landroid/util/Pair;

    move-result-object p1

    if-eqz p1, :cond_1b

    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/16 v0, 0x2a

    if-ne p1, v0, :cond_1b

    const/4 p1, 0x1

    return p1

    :cond_1b
    const/4 p1, 0x0

    return p1
.end method

.method public final e(IID)Z
    .registers 9

    const/4 v0, 0x0

    iget-object v1, p0, Lx5/e;->d:Landroid/media/MediaCodecInfo$CodecCapabilities;

    if-nez v1, :cond_8

    sget p1, Ld7/j0;->a:I

    return v0

    :cond_8
    invoke-virtual {v1}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getVideoCapabilities()Landroid/media/MediaCodecInfo$VideoCapabilities;

    move-result-object v1

    if-nez v1, :cond_11

    sget p1, Ld7/j0;->a:I

    return v0

    :cond_11
    invoke-static {v1, p1, p2, p3, p4}, Lx5/e;->a(Landroid/media/MediaCodecInfo$VideoCapabilities;IID)Z

    move-result v2

    if-nez v2, :cond_3b

    if-ge p1, p2, :cond_38

    iget-object v2, p0, Lx5/e;->a:Ljava/lang/String;

    const-string v3, "OMX.MTK.VIDEO.DECODER.HEVC"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    const-string v2, "mcv5a"

    sget-object v3, Ld7/j0;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    goto :goto_38

    :cond_2e
    invoke-static {v1, p2, p1, p3, p4}, Lx5/e;->a(Landroid/media/MediaCodecInfo$VideoCapabilities;IID)Z

    move-result p1

    if-nez p1, :cond_35

    goto :goto_38

    :cond_35
    sget p1, Ld7/j0;->a:I

    goto :goto_3b

    :cond_38
    :goto_38
    sget p1, Ld7/j0;->a:I

    return v0

    :cond_3b
    :goto_3b
    const/4 p1, 0x1

    return p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lx5/e;->a:Ljava/lang/String;

    return-object v0
.end method
