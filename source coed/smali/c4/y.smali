###### Class c4.y (c4.y)
.class public final Lc4/y;
.super Lc4/w;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc4/y$c;
    }
.end annotation


# instance fields
.field public final T:Lc4/i0;

.field public final U:Lc4/y$c;

.field public final V:J

.field public final W:I

.field public final X:I

.field public Y:Landroid/view/Surface;

.field public Z:Z

.field public a0:Z

.field public b0:J

.field public c0:J

.field public d0:I

.field public e0:I

.field public f0:I

.field public g0:F

.field public h0:I

.field public i0:I

.field public j0:I

.field public k0:F

.field public l0:I

.field public m0:I

.field public n0:I

.field public o0:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Lc4/d0;ZLandroid/os/Handler;Lc4/y$c;)V
    .registers 9

    const/4 v0, 0x1

    new-array v1, v0, [Lc4/d0;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    invoke-direct {p0, v1, p3, p4, p5}, Lc4/w;-><init>([Lc4/d0;ZLandroid/os/Handler;Lc4/w$b;)V

    new-instance p2, Lc4/i0;

    invoke-direct {p2, p1}, Lc4/i0;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lc4/y;->T:Lc4/i0;

    iput v0, p0, Lc4/y;->W:I

    const-wide/32 p1, 0x4c4b40

    iput-wide p1, p0, Lc4/y;->V:J

    iput-object p5, p0, Lc4/y;->U:Lc4/y$c;

    const/16 p1, 0x32

    iput p1, p0, Lc4/y;->X:I

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lc4/y;->b0:J

    const/4 p1, -0x1

    iput p1, p0, Lc4/y;->h0:I

    iput p1, p0, Lc4/y;->i0:I

    const/high16 p2, -0x40800000    # -1.0f

    iput p2, p0, Lc4/y;->k0:F

    iput p2, p0, Lc4/y;->g0:F

    iput p1, p0, Lc4/y;->l0:I

    iput p1, p0, Lc4/y;->m0:I

    iput p2, p0, Lc4/y;->o0:F

    return-void
.end method


# virtual methods
.method public final B(Lc4/a0;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    invoke-super {p0, p1}, Lc4/w;->B(Lc4/a0;)V

    iget-object p1, p1, Lc4/a0;->a:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/exoplayer/MediaFormat;

    iget v0, p1, Lcom/google/android/exoplayer/MediaFormat;->m:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v1, v0, v1

    if-nez v1, :cond_11

    const/high16 v0, 0x3f800000    # 1.0f

    :cond_11
    iput v0, p0, Lc4/y;->g0:F

    iget p1, p1, Lcom/google/android/exoplayer/MediaFormat;->l:I

    const/4 v0, -0x1

    if-ne p1, v0, :cond_19

    const/4 p1, 0x0

    :cond_19
    iput p1, p0, Lc4/y;->f0:I

    return-void
.end method

.method public final C(Landroid/media/MediaCodec;Landroid/media/MediaFormat;)V
    .registers 9

    const-string v0, "crop-right"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "crop-top"

    const-string v3, "crop-bottom"

    const-string v4, "crop-left"

    const/4 v5, 0x1

    if-eqz v1, :cond_23

    invoke-virtual {p2, v4}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-virtual {p2, v3}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-virtual {p2, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_23

    const/4 v1, 0x1

    goto :goto_24

    :cond_23
    const/4 v1, 0x0

    :goto_24
    if-eqz v1, :cond_31

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v4}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v4

    sub-int/2addr v0, v4

    add-int/2addr v0, v5

    goto :goto_37

    :cond_31
    const-string v0, "width"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    :goto_37
    iput v0, p0, Lc4/y;->h0:I

    if-eqz v1, :cond_46

    invoke-virtual {p2, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p2

    sub-int/2addr v0, p2

    add-int/2addr v0, v5

    goto :goto_4c

    :cond_46
    const-string v0, "height"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    :goto_4c
    iput v0, p0, Lc4/y;->i0:I

    iget p2, p0, Lc4/y;->g0:F

    iput p2, p0, Lc4/y;->k0:F

    sget v1, Lb5/r;->a:I

    const/16 v2, 0x15

    if-lt v1, v2, :cond_6e

    iget v1, p0, Lc4/y;->f0:I

    const/16 v2, 0x5a

    if-eq v1, v2, :cond_62

    const/16 v2, 0x10e

    if-ne v1, v2, :cond_72

    :cond_62
    iget v1, p0, Lc4/y;->h0:I

    iput v0, p0, Lc4/y;->h0:I

    iput v1, p0, Lc4/y;->i0:I

    const/high16 v0, 0x3f800000    # 1.0f

    div-float/2addr v0, p2

    iput v0, p0, Lc4/y;->k0:F

    goto :goto_72

    :cond_6e
    iget p2, p0, Lc4/y;->f0:I

    iput p2, p0, Lc4/y;->j0:I

    :cond_72
    :goto_72
    iget p2, p0, Lc4/y;->W:I

    invoke-virtual {p1, p2}, Landroid/media/MediaCodec;->setVideoScalingMode(I)V

    return-void
.end method

.method public final F(JJLandroid/media/MediaCodec;Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;IZ)Z
    .registers 32

    move-object/from16 v0, p0

    move-object/from16 v1, p5

    move-object/from16 v2, p7

    move/from16 v3, p8

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz p9, :cond_17

    invoke-virtual {v1, v3, v5}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    iget-object v1, v0, Lc4/w;->h:Lc4/c;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput v5, v0, Lc4/y;->e0:I

    return v4

    :cond_17
    iget-boolean v6, v0, Lc4/y;->a0:Z

    const/16 v7, 0x15

    if-nez v6, :cond_75

    sget v2, Lb5/r;->a:I

    if-lt v2, v7, :cond_4c

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    invoke-virtual {v0}, Lc4/y;->J()V

    invoke-virtual {v1, v3, v6, v7}, Landroid/media/MediaCodec;->releaseOutputBuffer(IJ)V

    iget-object v1, v0, Lc4/w;->h:Lc4/c;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-boolean v4, v0, Lc4/y;->a0:Z

    iget-object v1, v0, Lc4/w;->p:Landroid/os/Handler;

    if-eqz v1, :cond_72

    iget-object v2, v0, Lc4/y;->U:Lc4/y$c;

    if-eqz v2, :cond_72

    iget-boolean v2, v0, Lc4/y;->Z:Z

    if-eqz v2, :cond_3f

    goto :goto_72

    :cond_3f
    iget-object v2, v0, Lc4/y;->Y:Landroid/view/Surface;

    new-instance v3, Lc4/z;

    invoke-direct {v3, v0, v2}, Lc4/z;-><init>(Lc4/y;Landroid/view/Surface;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iput-boolean v4, v0, Lc4/y;->Z:Z

    goto :goto_72

    :cond_4c
    invoke-virtual {v0}, Lc4/y;->J()V

    invoke-virtual {v1, v3, v4}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    iget-object v1, v0, Lc4/w;->h:Lc4/c;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-boolean v4, v0, Lc4/y;->a0:Z

    iget-object v1, v0, Lc4/w;->p:Landroid/os/Handler;

    if-eqz v1, :cond_72

    iget-object v2, v0, Lc4/y;->U:Lc4/y$c;

    if-eqz v2, :cond_72

    iget-boolean v2, v0, Lc4/y;->Z:Z

    if-eqz v2, :cond_66

    goto :goto_72

    :cond_66
    iget-object v2, v0, Lc4/y;->Y:Landroid/view/Surface;

    new-instance v3, Lc4/z;

    invoke-direct {v3, v0, v2}, Lc4/z;-><init>(Lc4/y;Landroid/view/Surface;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iput-boolean v4, v0, Lc4/y;->Z:Z

    :cond_72
    :goto_72
    iput v5, v0, Lc4/y;->e0:I

    return v4

    :cond_75
    iget v6, v0, Lc4/h0;->a:I

    const/4 v8, 0x3

    if-eq v6, v8, :cond_7d

    :cond_7a
    const/4 v9, 0x0

    goto/16 :goto_1fa

    :cond_7d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    const-wide/16 v10, 0x3e8

    mul-long v8, v8, v10

    sub-long v8, v8, p3

    iget-wide v12, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    sub-long v12, v12, p1

    sub-long/2addr v12, v8

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    mul-long v12, v12, v10

    add-long/2addr v12, v8

    iget-object v6, v0, Lc4/y;->T:Lc4/i0;

    iget-wide v14, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    move-wide/from16 v16, v10

    mul-long v10, v14, v16

    iget-boolean v2, v6, Lc4/i0;->h:Z

    move-wide/from16 p1, v8

    if-eqz v2, :cond_f9

    iget-wide v7, v6, Lc4/i0;->e:J

    cmp-long v2, v14, v7

    if-eqz v2, :cond_b3

    iget-wide v7, v6, Lc4/i0;->k:J

    const-wide/16 v18, 0x1

    add-long v7, v7, v18

    iput-wide v7, v6, Lc4/i0;->k:J

    iget-wide v7, v6, Lc4/i0;->g:J

    iput-wide v7, v6, Lc4/i0;->f:J

    :cond_b3
    iget-wide v7, v6, Lc4/i0;->k:J

    const-wide/16 v18, 0x6

    const-wide/32 v20, 0x1312d00

    cmp-long v2, v7, v18

    if-ltz v2, :cond_e5

    iget-wide v4, v6, Lc4/i0;->j:J

    sub-long v18, v10, v4

    div-long v18, v18, v7

    iget-wide v7, v6, Lc4/i0;->f:J

    add-long v7, v7, v18

    sub-long v4, v7, v4

    iget-wide v2, v6, Lc4/i0;->i:J

    sub-long v2, v12, v2

    sub-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    cmp-long v4, v2, v20

    if-lez v4, :cond_dd

    const/4 v9, 0x0

    iput-boolean v9, v6, Lc4/i0;->h:Z

    move-wide v7, v10

    move-wide v2, v12

    goto :goto_e3

    :cond_dd
    iget-wide v2, v6, Lc4/i0;->i:J

    add-long/2addr v2, v7

    iget-wide v4, v6, Lc4/i0;->j:J

    sub-long/2addr v2, v4

    :goto_e3
    move-wide v3, v2

    goto :goto_fb

    :cond_e5
    iget-wide v2, v6, Lc4/i0;->j:J

    sub-long v2, v10, v2

    iget-wide v4, v6, Lc4/i0;->i:J

    sub-long v4, v12, v4

    sub-long/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    cmp-long v4, v2, v20

    if-lez v4, :cond_f9

    const/4 v9, 0x0

    iput-boolean v9, v6, Lc4/i0;->h:Z

    :cond_f9
    move-wide v7, v10

    move-wide v3, v12

    :goto_fb
    iget-boolean v2, v6, Lc4/i0;->h:Z

    move-wide/from16 v18, v3

    move v4, v2

    const-wide/16 v2, 0x0

    if-nez v4, :cond_10d

    iput-wide v10, v6, Lc4/i0;->j:J

    iput-wide v12, v6, Lc4/i0;->i:J

    iput-wide v2, v6, Lc4/i0;->k:J

    const/4 v4, 0x1

    iput-boolean v4, v6, Lc4/i0;->h:Z

    :cond_10d
    iput-wide v14, v6, Lc4/i0;->e:J

    iput-wide v7, v6, Lc4/i0;->g:J

    iget-object v5, v6, Lc4/i0;->a:Lc4/i0$a;

    if-eqz v5, :cond_141

    iget-wide v7, v5, Lc4/i0$a;->a:J

    cmp-long v5, v7, v2

    if-nez v5, :cond_11c

    goto :goto_141

    :cond_11c
    iget-object v2, v6, Lc4/i0;->a:Lc4/i0$a;

    iget-wide v2, v2, Lc4/i0$a;->a:J

    iget-wide v7, v6, Lc4/i0;->c:J

    sub-long v10, v18, v2

    div-long/2addr v10, v7

    mul-long v10, v10, v7

    add-long/2addr v10, v2

    cmp-long v2, v18, v10

    if-gtz v2, :cond_12f

    sub-long v2, v10, v7

    goto :goto_132

    :cond_12f
    add-long/2addr v7, v10

    move-wide v2, v10

    move-wide v10, v7

    :goto_132
    sub-long v7, v10, v18

    sub-long v12, v18, v2

    cmp-long v5, v7, v12

    if-gez v5, :cond_13b

    goto :goto_13c

    :cond_13b
    move-wide v10, v2

    :goto_13c
    iget-wide v2, v6, Lc4/i0;->d:J

    sub-long v2, v10, v2

    goto :goto_143

    :cond_141
    :goto_141
    move-wide/from16 v2, v18

    :goto_143
    sub-long v5, v2, p1

    div-long v5, v5, v16

    const-wide/16 v7, -0x7530

    cmp-long v10, v5, v7

    if-gez v10, :cond_175

    move/from16 v7, p8

    const/4 v9, 0x0

    invoke-virtual {v1, v7, v9}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    iget-object v1, v0, Lc4/w;->h:Lc4/c;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v2, v0, Lc4/y;->d0:I

    const/4 v4, 0x1

    add-int/2addr v2, v4

    iput v2, v0, Lc4/y;->d0:I

    iget v2, v0, Lc4/y;->e0:I

    add-int/2addr v2, v4

    iput v2, v0, Lc4/y;->e0:I

    iget v3, v1, Lc4/c;->a:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v1, Lc4/c;->a:I

    iget v1, v0, Lc4/y;->d0:I

    iget v2, v0, Lc4/y;->X:I

    if-ne v1, v2, :cond_174

    invoke-virtual {v0}, Lc4/y;->I()V

    :cond_174
    return v4

    :cond_175
    move/from16 v7, p8

    const/4 v4, 0x1

    sget v8, Lb5/r;->a:I

    const/16 v10, 0x15

    if-lt v8, v10, :cond_1b1

    const-wide/32 v10, 0xc350

    cmp-long v8, v5, v10

    if-gez v8, :cond_7a

    invoke-virtual {v0}, Lc4/y;->J()V

    invoke-virtual {v1, v7, v2, v3}, Landroid/media/MediaCodec;->releaseOutputBuffer(IJ)V

    iget-object v1, v0, Lc4/w;->h:Lc4/c;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-boolean v4, v0, Lc4/y;->a0:Z

    iget-object v1, v0, Lc4/w;->p:Landroid/os/Handler;

    if-eqz v1, :cond_19e

    iget-object v3, v0, Lc4/y;->U:Lc4/y$c;

    if-eqz v3, :cond_19e

    iget-boolean v3, v0, Lc4/y;->Z:Z

    if-eqz v3, :cond_1a0

    :cond_19e
    const/4 v2, 0x1

    goto :goto_1ad

    :cond_1a0
    iget-object v3, v0, Lc4/y;->Y:Landroid/view/Surface;

    new-instance v4, Lc4/z;

    invoke-direct {v4, v0, v3}, Lc4/z;-><init>(Lc4/y;Landroid/view/Surface;)V

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 v2, 0x1

    iput-boolean v2, v0, Lc4/y;->Z:Z

    :goto_1ad
    const/4 v9, 0x0

    iput v9, v0, Lc4/y;->e0:I

    return v2

    :cond_1b1
    const-wide/16 v3, 0x7530

    cmp-long v8, v5, v3

    if-gez v8, :cond_7a

    const-wide/16 v3, 0x2af8

    cmp-long v8, v5, v3

    if-lez v8, :cond_1cd

    const-wide/16 v3, 0x2710

    sub-long/2addr v5, v3

    :try_start_1c0
    div-long v5, v5, v16

    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1c5
    .catch Ljava/lang/InterruptedException; {:try_start_1c0 .. :try_end_1c5} :catch_1c6

    goto :goto_1cd

    :catch_1c6
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->interrupt()V

    :cond_1cd
    :goto_1cd
    invoke-virtual {v0}, Lc4/y;->J()V

    const/4 v2, 0x1

    invoke-virtual {v1, v7, v2}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    iget-object v1, v0, Lc4/w;->h:Lc4/c;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-boolean v2, v0, Lc4/y;->a0:Z

    iget-object v1, v0, Lc4/w;->p:Landroid/os/Handler;

    if-eqz v1, :cond_1e7

    iget-object v3, v0, Lc4/y;->U:Lc4/y$c;

    if-eqz v3, :cond_1e7

    iget-boolean v3, v0, Lc4/y;->Z:Z

    if-eqz v3, :cond_1e9

    :cond_1e7
    const/4 v2, 0x1

    goto :goto_1f6

    :cond_1e9
    iget-object v3, v0, Lc4/y;->Y:Landroid/view/Surface;

    new-instance v4, Lc4/z;

    invoke-direct {v4, v0, v3}, Lc4/z;-><init>(Lc4/y;Landroid/view/Surface;)V

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 v2, 0x1

    iput-boolean v2, v0, Lc4/y;->Z:Z

    :goto_1f6
    const/4 v9, 0x0

    iput v9, v0, Lc4/y;->e0:I

    return v2

    :goto_1fa
    return v9
.end method

.method public final H()Z
    .registers 2

    invoke-super {p0}, Lc4/w;->H()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lc4/y;->Y:Landroid/view/Surface;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public final I()V
    .registers 8

    iget-object v0, p0, Lc4/w;->p:Landroid/os/Handler;

    if-eqz v0, :cond_24

    iget-object v1, p0, Lc4/y;->U:Lc4/y$c;

    if-eqz v1, :cond_24

    iget v1, p0, Lc4/y;->d0:I

    if-nez v1, :cond_d

    goto :goto_24

    :cond_d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget v3, p0, Lc4/y;->d0:I

    iget-wide v4, p0, Lc4/y;->c0:J

    sub-long v4, v1, v4

    new-instance v6, Lc4/y$b;

    invoke-direct {v6, p0, v3, v4, v5}, Lc4/y$b;-><init>(Lc4/y;IJ)V

    invoke-virtual {v0, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    iput v0, p0, Lc4/y;->d0:I

    iput-wide v1, p0, Lc4/y;->c0:J

    :cond_24
    :goto_24
    return-void
.end method

.method public final J()V
    .registers 9

    iget-object v0, p0, Lc4/w;->p:Landroid/os/Handler;

    if-eqz v0, :cond_22

    iget-object v1, p0, Lc4/y;->U:Lc4/y$c;

    if-eqz v1, :cond_22

    iget v1, p0, Lc4/y;->l0:I

    iget v4, p0, Lc4/y;->h0:I

    if-ne v1, v4, :cond_24

    iget v1, p0, Lc4/y;->m0:I

    iget v2, p0, Lc4/y;->i0:I

    if-ne v1, v2, :cond_24

    iget v1, p0, Lc4/y;->n0:I

    iget v2, p0, Lc4/y;->j0:I

    if-ne v1, v2, :cond_24

    iget v1, p0, Lc4/y;->o0:F

    iget v2, p0, Lc4/y;->k0:F

    cmpl-float v1, v1, v2

    if-nez v1, :cond_24

    :cond_22
    move-object v3, p0

    goto :goto_3b

    :cond_24
    iget v5, p0, Lc4/y;->i0:I

    iget v6, p0, Lc4/y;->j0:I

    iget v7, p0, Lc4/y;->k0:F

    new-instance v2, Lc4/y$a;

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lc4/y$a;-><init>(Lc4/y;IIIF)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iput v4, v3, Lc4/y;->l0:I

    iput v5, v3, Lc4/y;->m0:I

    iput v6, v3, Lc4/y;->n0:I

    iput v7, v3, Lc4/y;->o0:F

    :goto_3b
    return-void
.end method

.method public final handleMessage(ILjava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1d

    check-cast p2, Landroid/view/Surface;

    iget-object p1, p0, Lc4/y;->Y:Landroid/view/Surface;

    if-ne p1, p2, :cond_a

    goto :goto_1d

    :cond_a
    iput-object p2, p0, Lc4/y;->Y:Landroid/view/Surface;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lc4/y;->Z:Z

    iget p1, p0, Lc4/h0;->a:I

    const/4 p2, 0x2

    if-eq p1, p2, :cond_17

    const/4 p2, 0x3

    if-ne p1, p2, :cond_1d

    :cond_17
    invoke-virtual {p0}, Lc4/w;->G()V

    invoke-virtual {p0}, Lc4/w;->z()V

    :cond_1d
    :goto_1d
    return-void
.end method

.method public final i()Z
    .registers 10

    invoke-super {p0}, Lc4/w;->i()Z

    move-result v0

    const/4 v1, 0x1

    const-wide/16 v2, -0x1

    if-eqz v0, :cond_19

    iget-boolean v0, p0, Lc4/y;->a0:Z

    if-nez v0, :cond_16

    iget-object v0, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    if-eqz v0, :cond_16

    iget v0, p0, Lc4/w;->N:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_19

    :cond_16
    iput-wide v2, p0, Lc4/y;->b0:J

    return v1

    :cond_19
    iget-wide v4, p0, Lc4/y;->b0:J

    const/4 v0, 0x0

    cmp-long v6, v4, v2

    if-nez v6, :cond_21

    return v0

    :cond_21
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    mul-long v4, v4, v6

    iget-wide v6, p0, Lc4/y;->b0:J

    cmp-long v8, v4, v6

    if-gez v8, :cond_30

    return v1

    :cond_30
    iput-wide v2, p0, Lc4/y;->b0:J

    return v0
.end method

.method public final k()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    const/4 v0, -0x1

    iput v0, p0, Lc4/y;->h0:I

    iput v0, p0, Lc4/y;->i0:I

    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lc4/y;->k0:F

    iput v1, p0, Lc4/y;->g0:F

    iput v0, p0, Lc4/y;->l0:I

    iput v0, p0, Lc4/y;->m0:I

    iput v1, p0, Lc4/y;->o0:F

    iget-object v0, p0, Lc4/y;->T:Lc4/i0;

    iget-boolean v1, v0, Lc4/i0;->b:Z

    if-eqz v1, :cond_1f

    iget-object v0, v0, Lc4/i0;->a:Lc4/i0$a;

    iget-object v0, v0, Lc4/i0$a;->b:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_1f
    invoke-super {p0}, Lc4/w;->k()V

    return-void
.end method

.method public final l(IJZ)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3, p4}, Lc4/e0;->l(IJZ)V

    if-eqz p4, :cond_18

    const-wide/16 p1, 0x0

    iget-wide p3, p0, Lc4/y;->V:J

    cmp-long v0, p3, p1

    if-lez v0, :cond_18

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    const-wide/16 v0, 0x3e8

    mul-long p1, p1, v0

    add-long/2addr p1, p3

    iput-wide p1, p0, Lc4/y;->b0:J

    :cond_18
    const/4 p1, 0x0

    iget-object p2, p0, Lc4/y;->T:Lc4/i0;

    iput-boolean p1, p2, Lc4/i0;->h:Z

    iget-boolean p1, p2, Lc4/i0;->b:Z

    if-eqz p1, :cond_29

    iget-object p1, p2, Lc4/i0;->a:Lc4/i0$a;

    iget-object p1, p1, Lc4/i0$a;->b:Landroid/os/Handler;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_29
    return-void
.end method

.method public final n()V
    .registers 3

    const/4 v0, 0x0

    iput v0, p0, Lc4/y;->d0:I

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lc4/y;->c0:J

    return-void
.end method

.method public final o()V
    .registers 3

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lc4/y;->b0:J

    invoke-virtual {p0}, Lc4/y;->I()V

    return-void
.end method

.method public final s(J)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lc4/w;->s(J)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lc4/y;->a0:Z

    iput p1, p0, Lc4/y;->e0:I

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lc4/y;->b0:J

    return-void
.end method

.method public final t(ZLcom/google/android/exoplayer/MediaFormat;Lcom/google/android/exoplayer/MediaFormat;)Z
    .registers 6

    iget-object v0, p3, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    iget-object v1, p2, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    if-nez p1, :cond_18

    iget p1, p2, Lcom/google/android/exoplayer/MediaFormat;->h:I

    iget v0, p3, Lcom/google/android/exoplayer/MediaFormat;->h:I

    if-ne p1, v0, :cond_1a

    iget p1, p2, Lcom/google/android/exoplayer/MediaFormat;->i:I

    iget p2, p3, Lcom/google/android/exoplayer/MediaFormat;->i:I

    if-ne p1, p2, :cond_1a

    :cond_18
    const/4 p1, 0x1

    return p1

    :cond_1a
    const/4 p1, 0x0

    return p1
.end method

.method public final u(Landroid/media/MediaCodec;ZLandroid/media/MediaFormat;Landroid/media/MediaCrypto;)V
    .registers 14

    const-string v0, "max-input-size"

    invoke-virtual {p3, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_b

    goto/16 :goto_bb

    :cond_b
    const-string v1, "height"

    invoke-virtual {p3, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v1

    if-eqz p2, :cond_23

    const-string v3, "max-height"

    invoke-virtual {p3, v3}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_23

    invoke-virtual {p3, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    :cond_23
    const-string v3, "width"

    invoke-virtual {p3, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v3

    if-eqz p2, :cond_3b

    const-string p2, "max-width"

    invoke-virtual {p3, p2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3b

    invoke-virtual {p3, p2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p2

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result v3

    :cond_3b
    const-string p2, "mime"

    invoke-virtual {p3, p2}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, 0x4

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v8, -0x1

    sparse-switch v4, :sswitch_data_c2

    goto :goto_91

    :sswitch_50
    const-string v4, "video/x-vnd.on2.vp9"

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_59

    goto :goto_91

    :cond_59
    const/4 v8, 0x5

    goto :goto_91

    :sswitch_5b
    const-string v4, "video/x-vnd.on2.vp8"

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_64

    goto :goto_91

    :cond_64
    const/4 v8, 0x4

    goto :goto_91

    :sswitch_66
    const-string v4, "video/avc"

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6f

    goto :goto_91

    :cond_6f
    const/4 v8, 0x3

    goto :goto_91

    :sswitch_71
    const-string v4, "video/mp4v-es"

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7a

    goto :goto_91

    :cond_7a
    const/4 v8, 0x2

    goto :goto_91

    :sswitch_7c
    const-string v4, "video/hevc"

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_85

    goto :goto_91

    :cond_85
    const/4 v8, 0x1

    goto :goto_91

    :sswitch_87
    const-string v4, "video/3gpp"

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_90

    goto :goto_91

    :cond_90
    const/4 v8, 0x0

    :goto_91
    packed-switch v8, :pswitch_data_dc

    goto :goto_bb

    :pswitch_95
    mul-int v3, v3, v1

    :goto_97
    const/4 v5, 0x2

    goto :goto_b3

    :pswitch_99
    const-string p2, "BRAVIA 4K 2015"

    sget-object v4, Lb5/r;->d:Ljava/lang/String;

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a4

    goto :goto_bb

    :cond_a4
    add-int/lit8 v3, v3, 0xf

    div-int/lit8 v3, v3, 0x10

    add-int/lit8 v1, v1, 0xf

    div-int/lit8 v1, v1, 0x10

    mul-int v1, v1, v3

    mul-int/lit16 v3, v1, 0x100

    goto :goto_97

    :pswitch_b1
    mul-int v3, v3, v1

    :goto_b3
    mul-int/lit8 v3, v3, 0x3

    mul-int/lit8 v5, v5, 0x2

    div-int/2addr v3, v5

    invoke-virtual {p3, v0, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    :goto_bb
    iget-object p2, p0, Lc4/y;->Y:Landroid/view/Surface;

    invoke-virtual {p1, p3, p2, p4, v2}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    return-void

    nop

    :sswitch_data_c2
    .sparse-switch
        -0x63306f58 -> :sswitch_87
        -0x63185e82 -> :sswitch_7c
        0x46cdc642 -> :sswitch_71
        0x4f62373a -> :sswitch_66
        0x5f50bed8 -> :sswitch_5b
        0x5f50bed9 -> :sswitch_50
    .end sparse-switch

    :pswitch_data_dc
    .packed-switch 0x0
        :pswitch_95
        :pswitch_b1
        :pswitch_95
        :pswitch_99
        :pswitch_95
        :pswitch_b1
    .end packed-switch
.end method

.method public final y(Lc4/s$a;Lcom/google/android/exoplayer/MediaFormat;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/x$b;
        }
    .end annotation

    iget-object p2, p2, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    invoke-static {p2}, Lb5/i;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "video"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    const-string v0, "video/x-unknown"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2, v1}, Lc4/x;->a(Ljava/lang/String;Z)Lc4/e;

    move-result-object p1

    if-eqz p1, :cond_22

    :cond_20
    const/4 p1, 0x1

    return p1

    :cond_22
    return v1
.end method

###### Class c4.y.a (c4.y$a)
.class public final Lc4/y$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:I

.field public final synthetic d:F

.field public final synthetic e:Lc4/y;


# direct methods
.method public constructor <init>(Lc4/y;IIIF)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc4/y$a;->e:Lc4/y;

    iput p2, p0, Lc4/y$a;->a:I

    iput p3, p0, Lc4/y$a;->b:I

    iput p4, p0, Lc4/y$a;->c:I

    iput p5, p0, Lc4/y$a;->d:F

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Lc4/y$a;->e:Lc4/y;

    iget-object v0, v0, Lc4/y;->U:Lc4/y$c;

    iget v1, p0, Lc4/y$a;->c:I

    iget v2, p0, Lc4/y$a;->d:F

    iget v3, p0, Lc4/y$a;->a:I

    iget v4, p0, Lc4/y$a;->b:I

    invoke-interface {v0, v3, v2, v4, v1}, Lc4/y$c;->b(IFII)V

    return-void
.end method

###### Class c4.y.b (c4.y$b)
.class public final Lc4/y$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:I

.field public final synthetic b:J

.field public final synthetic c:Lc4/y;


# direct methods
.method public constructor <init>(Lc4/y;IJ)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc4/y$b;->c:Lc4/y;

    iput p2, p0, Lc4/y$b;->a:I

    iput-wide p3, p0, Lc4/y$b;->b:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lc4/y$b;->c:Lc4/y;

    iget-object v0, v0, Lc4/y;->U:Lc4/y$c;

    iget v1, p0, Lc4/y$b;->a:I

    iget-wide v2, p0, Lc4/y$b;->b:J

    invoke-interface {v0, v1, v2, v3}, Lc4/y$c;->q(IJ)V

    return-void
.end method

###### Class c4.y.c (c4.y$c)
.class public interface abstract Lc4/y$c;
.super Ljava/lang/Object;

# interfaces
.implements Lc4/w$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation


# virtual methods
.method public abstract b(IFII)V
.end method

.method public abstract i()V
.end method

.method public abstract q(IJ)V
.end method
