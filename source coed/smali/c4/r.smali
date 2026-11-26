###### Class c4.r (c4.r)
.class public final Lc4/r;
.super Lc4/w;

# interfaces
.implements Lc4/n;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc4/r$a;
    }
.end annotation


# instance fields
.field public final T:Lc4/r$a;

.field public final U:Ld4/b;

.field public V:Z

.field public W:Landroid/media/MediaFormat;

.field public X:I

.field public Y:I

.field public Z:J

.field public a0:Z

.field public b0:Z

.field public c0:J


# direct methods
.method public constructor <init>(Lc4/d0;Landroid/os/Handler;Lc4/r$a;Ld4/a;)V
    .registers 7

    const/4 v0, 0x1

    new-array v0, v0, [Lc4/d0;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-direct {p0, v0, p2, p3, p4}, Lc4/r;-><init>([Lc4/d0;Landroid/os/Handler;Lc4/r$a;Ld4/a;)V

    return-void
.end method

.method public constructor <init>([Lc4/d0;Landroid/os/Handler;Lc4/r$a;Ld4/a;)V
    .registers 6

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0, p2, p3}, Lc4/w;-><init>([Lc4/d0;ZLandroid/os/Handler;Lc4/w$b;)V

    iput-object p3, p0, Lc4/r;->T:Lc4/r$a;

    const/4 p1, 0x0

    iput p1, p0, Lc4/r;->Y:I

    new-instance p1, Ld4/b;

    invoke-direct {p1, p4}, Ld4/b;-><init>(Ld4/a;)V

    iput-object p1, p0, Lc4/r;->U:Ld4/b;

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

    iget-object v0, p1, Lc4/a0;->a:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/exoplayer/MediaFormat;

    iget-object v0, v0, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    const-string v1, "audio/raw"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object p1, p1, Lc4/a0;->a:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/exoplayer/MediaFormat;

    iget p1, p1, Lcom/google/android/exoplayer/MediaFormat;->s:I

    goto :goto_19

    :cond_18
    const/4 p1, 0x2

    :goto_19
    iput p1, p0, Lc4/r;->X:I

    return-void
.end method

.method public final C(Landroid/media/MediaCodec;Landroid/media/MediaFormat;)V
    .registers 19

    move-object/from16 v0, p0

    iget-object v1, v0, Lc4/r;->W:Landroid/media/MediaFormat;

    const/4 v3, 0x1

    if-eqz v1, :cond_9

    const/4 v4, 0x1

    goto :goto_a

    :cond_9
    const/4 v4, 0x0

    :goto_a
    const-string v5, "audio/raw"

    if-eqz v4, :cond_15

    const-string v6, "mime"

    invoke-virtual {v1, v6}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_16

    :cond_15
    move-object v1, v5

    :goto_16
    if-eqz v4, :cond_1b

    iget-object v4, v0, Lc4/r;->W:Landroid/media/MediaFormat;

    goto :goto_1d

    :cond_1b
    move-object/from16 v4, p2

    :goto_1d
    const-string v6, "channel-count"

    invoke-virtual {v4, v6}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v6

    const-string v7, "sample-rate"

    invoke-virtual {v4, v7}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v4

    iget v7, v0, Lc4/r;->X:I

    iget-object v8, v0, Lc4/r;->U:Ld4/b;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v10, 0xfc

    packed-switch v6, :pswitch_data_184

    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Unsupported channel count: "

    invoke-static {v6, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_41
    sget v11, Lc4/b;->a:I

    goto :goto_57

    :pswitch_44
    const/16 v11, 0x4fc

    goto :goto_57

    :pswitch_47
    const/16 v11, 0xfc

    goto :goto_57

    :pswitch_4a
    const/16 v11, 0xdc

    goto :goto_57

    :pswitch_4d
    const/16 v11, 0xcc

    goto :goto_57

    :pswitch_50
    const/16 v11, 0x1c

    goto :goto_57

    :pswitch_53
    const/16 v11, 0xc

    goto :goto_57

    :pswitch_56
    const/4 v11, 0x4

    :goto_57
    sget v12, Lb5/r;->a:I

    const/16 v13, 0x17

    const/4 v14, 0x3

    const/4 v15, 0x7

    const/4 v2, 0x5

    if-gt v12, v13, :cond_7e

    const-string v13, "foster"

    sget-object v9, Lb5/r;->b:Ljava/lang/String;

    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7e

    const-string v9, "NVIDIA"

    sget-object v13, Lb5/r;->c:Ljava/lang/String;

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7e

    if-eq v6, v14, :cond_7f

    if-eq v6, v2, :cond_7f

    if-eq v6, v15, :cond_7b

    goto :goto_7e

    :cond_7b
    sget v10, Lc4/b;->a:I

    goto :goto_7f

    :cond_7e
    :goto_7e
    move v10, v11

    :cond_7f
    :goto_7f
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    xor-int/lit8 v9, v5, 0x1

    const/16 v11, 0x19

    if-gt v12, v11, :cond_99

    const-string v11, "fugu"

    sget-object v12, Lb5/r;->b:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_99

    if-nez v5, :cond_99

    if-ne v6, v3, :cond_99

    const/16 v10, 0xc

    :cond_99
    const/4 v11, 0x2

    const/4 v12, 0x6

    if-nez v5, :cond_e3

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v7

    const/4 v13, -0x1

    sparse-switch v7, :sswitch_data_198

    :goto_a8
    const/4 v14, -0x1

    goto :goto_d3

    :sswitch_aa
    const-string v7, "audio/vnd.dts.hd"

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d3

    goto :goto_a8

    :sswitch_b3
    const-string v7, "audio/eac3"

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_bc

    goto :goto_a8

    :cond_bc
    const/4 v14, 0x2

    goto :goto_d3

    :sswitch_be
    const-string v7, "audio/ac3"

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c7

    goto :goto_a8

    :cond_c7
    const/4 v14, 0x1

    goto :goto_d3

    :sswitch_c9
    const-string v7, "audio/vnd.dts"

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d2

    goto :goto_a8

    :cond_d2
    const/4 v14, 0x0

    :cond_d3
    :goto_d3
    packed-switch v14, :pswitch_data_1aa

    const/4 v7, 0x0

    goto :goto_fc

    :pswitch_d8
    const/16 v1, 0x8

    const/16 v7, 0x8

    goto :goto_fc

    :pswitch_dd
    const/4 v7, 0x6

    goto :goto_fc

    :pswitch_df
    const/4 v7, 0x5

    goto :goto_fc

    :pswitch_e1
    const/4 v7, 0x7

    goto :goto_fc

    :cond_e3
    if-eq v7, v14, :cond_fc

    if-eq v7, v11, :cond_fc

    const/high16 v1, -0x80000000

    if-eq v7, v1, :cond_fc

    const/high16 v1, 0x40000000    # 2.0f

    if-ne v7, v1, :cond_f0

    goto :goto_fc

    :cond_f0
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Unsupported PCM encoding: "

    invoke-static {v7, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_fc
    :goto_fc
    invoke-virtual {v8}, Ld4/b;->d()Z

    move-result v1

    if-eqz v1, :cond_10f

    iget v1, v8, Ld4/b;->i:I

    if-ne v1, v7, :cond_10f

    iget v1, v8, Ld4/b;->f:I

    if-ne v1, v4, :cond_10f

    iget v1, v8, Ld4/b;->g:I

    if-ne v1, v10, :cond_10f

    return-void

    :cond_10f
    invoke-virtual {v8}, Ld4/b;->f()V

    iput v7, v8, Ld4/b;->i:I

    iput-boolean v9, v8, Ld4/b;->k:Z

    iput v4, v8, Ld4/b;->f:I

    iput v10, v8, Ld4/b;->g:I

    if-nez v5, :cond_11d

    goto :goto_11e

    :cond_11d
    const/4 v7, 0x2

    :goto_11e
    iput v7, v8, Ld4/b;->j:I

    mul-int/lit8 v6, v6, 0x2

    iput v6, v8, Ld4/b;->l:I

    const-wide/32 v13, 0xf4240

    if-nez v5, :cond_139

    if-eq v7, v2, :cond_134

    if-ne v7, v12, :cond_12e

    goto :goto_134

    :cond_12e
    const v1, 0xc000

    iput v1, v8, Ld4/b;->m:I

    goto :goto_16f

    :cond_134
    :goto_134
    const/16 v1, 0x5000

    iput v1, v8, Ld4/b;->m:I

    goto :goto_16f

    :cond_139
    invoke-static {v4, v10, v7}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v1

    const/4 v2, -0x2

    if-eq v1, v2, :cond_142

    const/4 v2, 0x1

    goto :goto_143

    :cond_142
    const/4 v2, 0x0

    :goto_143
    invoke-static {v2}, La1/h;->f(Z)V

    mul-int/lit8 v2, v1, 0x4

    iget v3, v8, Ld4/b;->f:I

    int-to-long v6, v3

    const-wide/32 v9, 0x3d090

    mul-long v9, v9, v6

    div-long/2addr v9, v13

    long-to-int v4, v9

    iget v6, v8, Ld4/b;->l:I

    mul-int v4, v4, v6

    int-to-long v9, v1

    const-wide/32 p1, 0xb71b0

    int-to-long v11, v3

    mul-long v11, v11, p1

    div-long/2addr v11, v13

    int-to-long v6, v6

    mul-long v11, v11, v6

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    long-to-int v1, v6

    if-ge v2, v4, :cond_16a

    move v2, v4

    goto :goto_16d

    :cond_16a
    if-le v2, v1, :cond_16d

    move v2, v1

    :cond_16d
    :goto_16d
    iput v2, v8, Ld4/b;->m:I

    :goto_16f
    if-nez v5, :cond_174

    const-wide/16 v1, -0x1

    goto :goto_181

    :cond_174
    iget v1, v8, Ld4/b;->m:I

    int-to-long v1, v1

    iget v3, v8, Ld4/b;->l:I

    int-to-long v3, v3

    div-long/2addr v1, v3

    mul-long v1, v1, v13

    iget v3, v8, Ld4/b;->f:I

    int-to-long v3, v3

    div-long/2addr v1, v3

    :goto_181
    iput-wide v1, v8, Ld4/b;->n:J

    return-void

    :pswitch_data_184
    .packed-switch 0x1
        :pswitch_56
        :pswitch_53
        :pswitch_50
        :pswitch_4d
        :pswitch_4a
        :pswitch_47
        :pswitch_44
        :pswitch_41
    .end packed-switch

    :sswitch_data_198
    .sparse-switch
        -0x41455b98 -> :sswitch_c9
        0xb269698 -> :sswitch_be
        0x59ae0c65 -> :sswitch_b3
        0x59c2dc42 -> :sswitch_aa
    .end sparse-switch

    :pswitch_data_1aa
    .packed-switch 0x0
        :pswitch_e1
        :pswitch_df
        :pswitch_dd
        :pswitch_d8
    .end packed-switch
.end method

.method public final D()V
    .registers 9

    iget-object v0, p0, Lc4/r;->U:Ld4/b;

    invoke-virtual {v0}, Ld4/b;->d()Z

    move-result v1

    if-eqz v1, :cond_2e

    iget-object v1, v0, Ld4/b;->d:Ld4/b$b;

    iget-boolean v2, v0, Ld4/b;->k:Z

    if-eqz v2, :cond_11

    iget-wide v2, v0, Ld4/b;->w:J

    goto :goto_17

    :cond_11
    iget-wide v2, v0, Ld4/b;->v:J

    iget v0, v0, Ld4/b;->l:I

    int-to-long v4, v0

    div-long/2addr v2, v4

    :goto_17
    invoke-virtual {v1}, Ld4/b$b;->a()J

    move-result-wide v4

    iput-wide v4, v1, Ld4/b$b;->h:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    mul-long v4, v4, v6

    iput-wide v4, v1, Ld4/b$b;->g:J

    iput-wide v2, v1, Ld4/b$b;->i:J

    iget-object v0, v1, Ld4/b$b;->a:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->stop()V

    :cond_2e
    return-void
.end method

.method public final F(JJLandroid/media/MediaCodec;Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;IZ)Z
    .registers 32
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v7, p5

    move-object/from16 v8, p7

    move/from16 v9, p8

    iget-boolean v0, v1, Lc4/r;->V:Z

    const/4 v10, 0x2

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-eqz v0, :cond_18

    iget v0, v8, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/2addr v0, v10

    if-eqz v0, :cond_18

    invoke-virtual {v7, v9, v11}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    return v12

    :cond_18
    iget-object v13, v1, Lc4/w;->h:Lc4/c;

    iget-object v0, v1, Lc4/r;->U:Ld4/b;

    if-eqz p9, :cond_2b

    invoke-virtual {v7, v9, v11}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v2, v0, Ld4/b;->y:I

    if-ne v2, v12, :cond_2a

    iput v10, v0, Ld4/b;->y:I

    :cond_2a
    return v12

    :cond_2b
    invoke-virtual {v0}, Ld4/b;->d()Z

    move-result v2

    const-wide/16 v3, 0x3e8

    const/4 v5, 0x3

    iget-object v14, v1, Lc4/r;->T:Lc4/r$a;

    iget-object v15, v1, Lc4/w;->p:Landroid/os/Handler;

    if-nez v2, :cond_73

    :try_start_38
    iget v2, v1, Lc4/r;->Y:I

    if-eqz v2, :cond_42

    invoke-virtual {v0, v2}, Ld4/b;->c(I)I

    goto :goto_48

    :catch_40
    move-exception v0

    goto :goto_61

    :cond_42
    invoke-virtual {v0, v11}, Ld4/b;->c(I)I

    move-result v2

    iput v2, v1, Lc4/r;->Y:I

    :goto_48
    iput-boolean v11, v1, Lc4/r;->b0:Z
    :try_end_4a
    .catch Ld4/b$e; {:try_start_38 .. :try_end_4a} :catch_40

    iget v2, v1, Lc4/h0;->a:I

    if-ne v2, v5, :cond_a8

    invoke-virtual {v0}, Ld4/b;->d()Z

    move-result v2

    if-eqz v2, :cond_a8

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    div-long/2addr v5, v3

    iput-wide v5, v0, Ld4/b;->A:J

    iget-object v0, v0, Ld4/b;->e:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->play()V

    goto :goto_a8

    :goto_61
    if-eqz v15, :cond_6d

    if-eqz v14, :cond_6d

    new-instance v2, Lc4/o;

    invoke-direct {v2, v1, v0}, Lc4/o;-><init>(Lc4/r;Ld4/b$e;)V

    invoke-virtual {v15, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_6d
    new-instance v2, Lc4/h;

    invoke-direct {v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :cond_73
    iget-boolean v2, v1, Lc4/r;->b0:Z

    invoke-virtual {v0}, Ld4/b;->b()Z

    move-result v6

    iput-boolean v6, v1, Lc4/r;->b0:Z

    if-eqz v2, :cond_a8

    if-nez v6, :cond_a8

    iget v2, v1, Lc4/h0;->a:I

    if-ne v2, v5, :cond_a8

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    move-wide/from16 p1, v3

    iget-wide v3, v1, Lc4/r;->c0:J

    sub-long/2addr v5, v3

    iget-wide v2, v0, Ld4/b;->n:J

    const-wide/16 v16, -0x1

    cmp-long v4, v2, v16

    if-nez v4, :cond_97

    :goto_94
    move-wide/from16 v3, v16

    goto :goto_9a

    :cond_97
    div-long v16, v2, p1

    goto :goto_94

    :goto_9a
    iget v2, v0, Ld4/b;->m:I

    if-eqz v15, :cond_a8

    if-eqz v14, :cond_a8

    new-instance v0, Lc4/q;

    invoke-direct/range {v0 .. v6}, Lc4/q;-><init>(Lc4/r;IJJ)V

    invoke-virtual {v15, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_a8
    :goto_a8
    :try_start_a8
    iget-object v0, v1, Lc4/r;->U:Ld4/b;

    iget v2, v8, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v3, v8, Landroid/media/MediaCodec$BufferInfo;->size:I

    iget-wide v4, v8, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    move-object/from16 v21, p6

    move-object/from16 v16, v0

    move/from16 v19, v2

    move/from16 v20, v3

    move-wide/from16 v17, v4

    invoke-virtual/range {v16 .. v21}, Ld4/b;->a(JIILjava/nio/ByteBuffer;)I

    move-result v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v1, Lc4/r;->c0:J
    :try_end_c4
    .catch Ld4/b$f; {:try_start_a8 .. :try_end_c4} :catch_d5

    and-int/lit8 v2, v0, 0x1

    if-eqz v2, :cond_ca

    iput-boolean v12, v1, Lc4/r;->a0:Z

    :cond_ca
    and-int/2addr v0, v10

    if-eqz v0, :cond_d4

    invoke-virtual {v7, v9, v11}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return v12

    :cond_d4
    return v11

    :catch_d5
    move-exception v0

    if-eqz v15, :cond_e2

    if-eqz v14, :cond_e2

    new-instance v2, Lc4/p;

    invoke-direct {v2, v1, v0}, Lc4/p;-><init>(Lc4/r;Ld4/b$f;)V

    invoke-virtual {v15, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_e2
    new-instance v2, Lc4/h;

    invoke-direct {v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw v2
.end method

.method public final f()Lc4/n;
    .registers 1

    return-object p0
.end method

.method public final getPositionUs()J
    .registers 30

    move-object/from16 v0, p0

    invoke-virtual {v0}, Lc4/r;->h()Z

    move-result v1

    iget-object v2, v0, Lc4/r;->U:Ld4/b;

    iget-object v3, v2, Ld4/b;->d:Ld4/b$b;

    invoke-virtual {v2}, Ld4/b;->d()Z

    move-result v4

    if-eqz v4, :cond_1bd

    iget v4, v2, Ld4/b;->y:I

    if-eqz v4, :cond_1bd

    iget-object v4, v2, Ld4/b;->e:Landroid/media/AudioTrack;

    invoke-virtual {v4}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v4

    const/4 v8, 0x3

    const-wide/32 v9, 0xf4240

    const-wide/16 v11, 0x3e8

    if-ne v4, v8, :cond_167

    iget-object v4, v2, Ld4/b;->c:[J

    invoke-virtual {v3}, Ld4/b$b;->a()J

    move-result-wide v13

    mul-long v13, v13, v9

    iget v8, v3, Ld4/b$b;->c:I

    const-wide/high16 v15, -0x8000000000000000L

    int-to-long v5, v8

    div-long/2addr v13, v5

    const-wide/16 v5, 0x0

    cmp-long v8, v13, v5

    if-nez v8, :cond_3e

    move/from16 v28, v1

    move-wide/from16 v19, v9

    move-wide/from16 v17, v11

    goto/16 :goto_16f

    :cond_3e
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v17

    move-wide/from16 v19, v9

    div-long v9, v17, v11

    move-wide/from16 v17, v11

    iget-wide v11, v2, Ld4/b;->r:J

    sub-long v11, v9, v11

    const-wide/16 v21, 0x7530

    cmp-long v8, v11, v21

    if-ltz v8, :cond_80

    iget v8, v2, Ld4/b;->o:I

    sub-long v11, v13, v9

    aput-wide v11, v4, v8

    add-int/lit8 v8, v8, 0x1

    const/16 v11, 0xa

    rem-int/2addr v8, v11

    iput v8, v2, Ld4/b;->o:I

    iget v8, v2, Ld4/b;->p:I

    if-ge v8, v11, :cond_67

    add-int/lit8 v8, v8, 0x1

    iput v8, v2, Ld4/b;->p:I

    :cond_67
    iput-wide v9, v2, Ld4/b;->r:J

    iput-wide v5, v2, Ld4/b;->q:J

    const/4 v8, 0x0

    :goto_6c
    iget v11, v2, Ld4/b;->p:I

    if-ge v8, v11, :cond_80

    iget-wide v5, v2, Ld4/b;->q:J

    aget-wide v23, v4, v8

    int-to-long v11, v11

    div-long v23, v23, v11

    add-long v5, v23, v5

    iput-wide v5, v2, Ld4/b;->q:J

    add-int/lit8 v8, v8, 0x1

    const-wide/16 v5, 0x0

    goto :goto_6c

    :cond_80
    invoke-virtual {v2}, Ld4/b;->e()Z

    move-result v4

    if-eqz v4, :cond_8a

    :cond_86
    move/from16 v28, v1

    goto/16 :goto_16f

    :cond_8a
    iget-wide v4, v2, Ld4/b;->t:J

    sub-long v4, v9, v4

    const-wide/32 v11, 0x7a120

    cmp-long v6, v4, v11

    if-ltz v6, :cond_86

    invoke-virtual {v3}, Ld4/b$b;->g()Z

    move-result v4

    iput-boolean v4, v2, Ld4/b;->s:Z

    const-string v5, "AudioTrack"

    if-eqz v4, :cond_118

    invoke-virtual {v3}, Ld4/b$b;->d()J

    move-result-wide v23

    const-wide/32 v25, 0x4c4b40

    div-long v11, v23, v17

    invoke-virtual {v3}, Ld4/b$b;->c()J

    move-result-wide v7

    move-object v6, v5

    iget-wide v4, v2, Ld4/b;->A:J

    cmp-long v24, v11, v4

    if-gez v24, :cond_b9

    const/4 v4, 0x0

    iput-boolean v4, v2, Ld4/b;->s:Z

    :goto_b6
    move/from16 v28, v1

    goto :goto_11e

    :cond_b9
    sub-long v23, v11, v9

    invoke-static/range {v23 .. v24}, Ljava/lang/Math;->abs(J)J

    move-result-wide v23

    const-string v5, ", "

    cmp-long v27, v23, v25

    if-lez v27, :cond_e5

    const-string v4, "Spurious audio timestamp (system clock mismatch): "

    invoke-static {v4, v7, v8, v5}, Lcom/applovin/impl/mediation/ads/d;->d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x0

    iput-boolean v4, v2, Ld4/b;->s:Z

    goto :goto_b6

    :cond_e5
    mul-long v23, v7, v19

    iget v4, v2, Ld4/b;->f:I

    move/from16 v28, v1

    int-to-long v0, v4

    div-long v23, v23, v0

    sub-long v23, v23, v13

    invoke-static/range {v23 .. v24}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    cmp-long v4, v0, v25

    if-lez v4, :cond_11e

    const-string v0, "Spurious audio timestamp (frame position mismatch): "

    invoke-static {v0, v7, v8, v5}, Lcom/applovin/impl/mediation/ads/d;->d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x0

    iput-boolean v4, v2, Ld4/b;->s:Z

    goto :goto_11e

    :cond_118
    move/from16 v28, v1

    move-object v6, v5

    const-wide/32 v25, 0x4c4b40

    :cond_11e
    :goto_11e
    iget-object v0, v2, Ld4/b;->u:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_164

    iget-boolean v1, v2, Ld4/b;->k:Z

    if-nez v1, :cond_164

    const/4 v1, 0x0

    :try_start_127
    iget-object v5, v2, Ld4/b;->e:Landroid/media/AudioTrack;

    invoke-virtual {v0, v5, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v7, v0

    mul-long v7, v7, v17

    iget-wide v11, v2, Ld4/b;->n:J

    sub-long/2addr v7, v11

    iput-wide v7, v2, Ld4/b;->B:J

    const-wide/16 v11, 0x0

    invoke-static {v7, v8, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    iput-wide v7, v2, Ld4/b;->B:J

    cmp-long v0, v7, v25

    if-lez v0, :cond_164

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Ignoring impossibly large audio latency: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v7, v2, Ld4/b;->B:J

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v11, 0x0

    iput-wide v11, v2, Ld4/b;->B:J
    :try_end_161
    .catch Ljava/lang/Exception; {:try_start_127 .. :try_end_161} :catch_162

    goto :goto_164

    :catch_162
    iput-object v1, v2, Ld4/b;->u:Ljava/lang/reflect/Method;

    :cond_164
    :goto_164
    iput-wide v9, v2, Ld4/b;->t:J

    goto :goto_16f

    :cond_167
    move/from16 v28, v1

    move-wide/from16 v19, v9

    move-wide/from16 v17, v11

    const-wide/high16 v15, -0x8000000000000000L

    :goto_16f
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    div-long v0, v0, v17

    iget-boolean v5, v2, Ld4/b;->s:Z

    if-eqz v5, :cond_19e

    invoke-virtual {v3}, Ld4/b$b;->d()J

    move-result-wide v5

    div-long v5, v5, v17

    sub-long/2addr v0, v5

    long-to-float v0, v0

    invoke-virtual {v3}, Ld4/b$b;->b()F

    move-result v1

    mul-float v1, v1, v0

    float-to-long v0, v1

    iget v5, v2, Ld4/b;->f:I

    int-to-long v5, v5

    mul-long v0, v0, v5

    div-long v0, v0, v19

    invoke-virtual {v3}, Ld4/b$b;->c()J

    move-result-wide v5

    add-long/2addr v5, v0

    mul-long v5, v5, v19

    iget v0, v2, Ld4/b;->f:I

    int-to-long v0, v0

    div-long/2addr v5, v0

    iget-wide v0, v2, Ld4/b;->z:J

    add-long/2addr v5, v0

    goto :goto_1c0

    :cond_19e
    iget v5, v2, Ld4/b;->p:I

    if-nez v5, :cond_1b1

    invoke-virtual {v3}, Ld4/b$b;->a()J

    move-result-wide v0

    mul-long v0, v0, v19

    iget v3, v3, Ld4/b$b;->c:I

    int-to-long v5, v3

    div-long/2addr v0, v5

    iget-wide v5, v2, Ld4/b;->z:J

    :goto_1ae
    add-long/2addr v0, v5

    move-wide v5, v0

    goto :goto_1b7

    :cond_1b1
    iget-wide v5, v2, Ld4/b;->q:J

    add-long/2addr v0, v5

    iget-wide v5, v2, Ld4/b;->z:J

    goto :goto_1ae

    :goto_1b7
    if-nez v28, :cond_1c0

    iget-wide v0, v2, Ld4/b;->B:J

    sub-long/2addr v5, v0

    goto :goto_1c0

    :cond_1bd
    const-wide/high16 v15, -0x8000000000000000L

    move-wide v5, v15

    :cond_1c0
    :goto_1c0
    cmp-long v0, v5, v15

    if-eqz v0, :cond_1d7

    move-object/from16 v0, p0

    iget-boolean v1, v0, Lc4/r;->a0:Z

    if-eqz v1, :cond_1cb

    goto :goto_1d1

    :cond_1cb
    iget-wide v1, v0, Lc4/r;->Z:J

    invoke-static {v1, v2, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    :goto_1d1
    iput-wide v5, v0, Lc4/r;->Z:J

    const/4 v4, 0x0

    iput-boolean v4, v0, Lc4/r;->a0:Z

    goto :goto_1d9

    :cond_1d7
    move-object/from16 v0, p0

    :goto_1d9
    iget-wide v1, v0, Lc4/r;->Z:J

    return-wide v1
.end method

.method public final h()Z
    .registers 2

    iget-boolean v0, p0, Lc4/w;->P:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Lc4/r;->U:Ld4/b;

    invoke-virtual {v0}, Ld4/b;->b()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public final handleMessage(ILjava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    const/4 v0, 0x1

    iget-object v1, p0, Lc4/r;->U:Ld4/b;

    if-eq p1, v0, :cond_28

    const/4 v0, 0x2

    if-eq p1, v0, :cond_20

    const/4 v0, 0x3

    if-eq p1, v0, :cond_c

    goto :goto_52

    :cond_c
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget p2, v1, Ld4/b;->h:I

    if-ne p2, p1, :cond_17

    goto :goto_52

    :cond_17
    iput p1, v1, Ld4/b;->h:I

    invoke-virtual {v1}, Ld4/b;->f()V

    const/4 p1, 0x0

    iput p1, p0, Lc4/r;->Y:I

    return-void

    :cond_20
    check-cast p2, Landroid/media/PlaybackParams;

    iget-object p1, v1, Ld4/b;->d:Ld4/b$b;

    invoke-virtual {p1, p2}, Ld4/b$b;->f(Landroid/media/PlaybackParams;)V

    return-void

    :cond_28
    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget p2, v1, Ld4/b;->C:F

    cmpl-float p2, p2, p1

    if-eqz p2, :cond_52

    iput p1, v1, Ld4/b;->C:F

    invoke-virtual {v1}, Ld4/b;->d()Z

    move-result p1

    if-nez p1, :cond_3d

    goto :goto_52

    :cond_3d
    sget p1, Lb5/r;->a:I

    const/16 p2, 0x15

    if-lt p1, p2, :cond_4b

    iget-object p1, v1, Ld4/b;->e:Landroid/media/AudioTrack;

    iget p2, v1, Ld4/b;->C:F

    invoke-virtual {p1, p2}, Landroid/media/AudioTrack;->setVolume(F)I

    return-void

    :cond_4b
    iget-object p1, v1, Ld4/b;->e:Landroid/media/AudioTrack;

    iget p2, v1, Ld4/b;->C:F

    invoke-virtual {p1, p2, p2}, Landroid/media/AudioTrack;->setStereoVolume(FF)I

    :cond_52
    :goto_52
    return-void
.end method

.method public final i()Z
    .registers 2

    iget-object v0, p0, Lc4/r;->U:Ld4/b;

    invoke-virtual {v0}, Ld4/b;->b()Z

    move-result v0

    if-nez v0, :cond_11

    invoke-super {p0}, Lc4/w;->i()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    return v0

    :cond_11
    :goto_11
    const/4 v0, 0x1

    return v0
.end method

.method public final k()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    const/4 v0, 0x0

    iput v0, p0, Lc4/r;->Y:I

    :try_start_3
    iget-object v0, p0, Lc4/r;->U:Ld4/b;

    invoke-virtual {v0}, Ld4/b;->f()V
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_c

    invoke-super {p0}, Lc4/w;->k()V

    return-void

    :catchall_c
    move-exception v0

    invoke-super {p0}, Lc4/w;->k()V

    throw v0
.end method

.method public final n()V
    .registers 6

    iget-object v0, p0, Lc4/r;->U:Ld4/b;

    invoke-virtual {v0}, Ld4/b;->d()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    iput-wide v1, v0, Ld4/b;->A:J

    iget-object v0, v0, Ld4/b;->e:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->play()V

    :cond_16
    return-void
.end method

.method public final o()V
    .registers 7

    iget-object v0, p0, Lc4/r;->U:Ld4/b;

    invoke-virtual {v0}, Ld4/b;->d()Z

    move-result v1

    if-eqz v1, :cond_27

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Ld4/b;->q:J

    const/4 v3, 0x0

    iput v3, v0, Ld4/b;->p:I

    iput v3, v0, Ld4/b;->o:I

    iput-wide v1, v0, Ld4/b;->r:J

    iput-boolean v3, v0, Ld4/b;->s:Z

    iput-wide v1, v0, Ld4/b;->t:J

    iget-object v0, v0, Ld4/b;->d:Ld4/b$b;

    iget-wide v1, v0, Ld4/b$b;->g:J

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_22

    goto :goto_27

    :cond_22
    iget-object v0, v0, Ld4/b$b;->a:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->pause()V

    :cond_27
    :goto_27
    return-void
.end method

.method public final s(J)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lc4/w;->s(J)V

    iget-object v0, p0, Lc4/r;->U:Ld4/b;

    invoke-virtual {v0}, Ld4/b;->f()V

    iput-wide p1, p0, Lc4/r;->Z:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lc4/r;->a0:Z

    return-void
.end method

.method public final u(Landroid/media/MediaCodec;ZLandroid/media/MediaFormat;Landroid/media/MediaCrypto;)V
    .registers 9

    const-string p2, "mime"

    invoke-virtual {p3, p2}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p0, Lc4/r;->V:Z

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_1a

    const-string v1, "audio/raw"

    invoke-virtual {p3, p2, v1}, Landroid/media/MediaFormat;->setString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, p3, v3, p4, v2}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    invoke-virtual {p3, p2, v0}, Landroid/media/MediaFormat;->setString(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p3, p0, Lc4/r;->W:Landroid/media/MediaFormat;

    return-void

    :cond_1a
    invoke-virtual {p1, p3, v3, p4, v2}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    iput-object v3, p0, Lc4/r;->W:Landroid/media/MediaFormat;

    return-void
.end method

.method public final w(Lc4/s$a;Ljava/lang/String;Z)Lc4/e;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/x$b;
        }
    .end annotation

    iget-object v0, p0, Lc4/r;->U:Ld4/b;

    iget-object v0, v0, Ld4/b;->a:Ld4/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_5e

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, -0x1

    sparse-switch v2, :sswitch_data_68

    goto :goto_3f

    :sswitch_14
    const-string v2, "audio/vnd.dts.hd"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1d

    goto :goto_3f

    :cond_1d
    const/4 v4, 0x3

    goto :goto_3f

    :sswitch_1f
    const-string v2, "audio/eac3"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_28

    goto :goto_3f

    :cond_28
    const/4 v4, 0x2

    goto :goto_3f

    :sswitch_2a
    const-string v2, "audio/ac3"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_33

    goto :goto_3f

    :cond_33
    const/4 v4, 0x1

    goto :goto_3f

    :sswitch_35
    const-string v2, "audio/vnd.dts"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3e

    goto :goto_3f

    :cond_3e
    const/4 v4, 0x0

    :goto_3f
    packed-switch v4, :pswitch_data_7a

    const/4 v2, 0x0

    goto :goto_4c

    :pswitch_44
    const/16 v2, 0x8

    goto :goto_4c

    :pswitch_47
    const/4 v2, 0x6

    goto :goto_4c

    :pswitch_49
    const/4 v2, 0x5

    goto :goto_4c

    :pswitch_4b
    const/4 v2, 0x7

    :goto_4c
    iget-object v0, v0, Ld4/a;->a:[I

    invoke-static {v0, v2}, Ljava/util/Arrays;->binarySearch([II)I

    move-result v0

    if-ltz v0, :cond_5e

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lc4/x;->a:Lc4/e;

    if-eqz v0, :cond_5e

    iput-boolean v3, p0, Lc4/r;->V:Z

    return-object v0

    :cond_5e
    iput-boolean v1, p0, Lc4/r;->V:Z

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2, p3}, Lc4/x;->a(Ljava/lang/String;Z)Lc4/e;

    move-result-object p1

    return-object p1

    :sswitch_data_68
    .sparse-switch
        -0x41455b98 -> :sswitch_35
        0xb269698 -> :sswitch_2a
        0x59ae0c65 -> :sswitch_1f
        0x59c2dc42 -> :sswitch_14
    .end sparse-switch

    :pswitch_data_7a
    .packed-switch 0x0
        :pswitch_4b
        :pswitch_49
        :pswitch_47
        :pswitch_44
    .end packed-switch
.end method

.method public final y(Lc4/s$a;Lcom/google/android/exoplayer/MediaFormat;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/x$b;
        }
    .end annotation

    iget-object p2, p2, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    invoke-static {p2}, Lb5/i;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_78

    const-string v0, "audio/x-unknown"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_77

    iget-object v0, p0, Lc4/r;->U:Ld4/b;

    iget-object v0, v0, Ld4/b;->a:Ld4/a;

    if-eqz v0, :cond_6e

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, -0x1

    sparse-switch v3, :sswitch_data_7a

    goto :goto_52

    :sswitch_27
    const-string v3, "audio/vnd.dts.hd"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_30

    goto :goto_52

    :cond_30
    const/4 v4, 0x3

    goto :goto_52

    :sswitch_32
    const-string v3, "audio/eac3"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3b

    goto :goto_52

    :cond_3b
    const/4 v4, 0x2

    goto :goto_52

    :sswitch_3d
    const-string v3, "audio/ac3"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_46

    goto :goto_52

    :cond_46
    const/4 v4, 0x1

    goto :goto_52

    :sswitch_48
    const-string v3, "audio/vnd.dts"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_51

    goto :goto_52

    :cond_51
    const/4 v4, 0x0

    :goto_52
    packed-switch v4, :pswitch_data_8c

    const/4 v3, 0x0

    goto :goto_5f

    :pswitch_57
    const/16 v3, 0x8

    goto :goto_5f

    :pswitch_5a
    const/4 v3, 0x6

    goto :goto_5f

    :pswitch_5c
    const/4 v3, 0x5

    goto :goto_5f

    :pswitch_5e
    const/4 v3, 0x7

    :goto_5f
    iget-object v0, v0, Ld4/a;->a:[I

    invoke-static {v0, v3}, Ljava/util/Arrays;->binarySearch([II)I

    move-result v0

    if-ltz v0, :cond_6e

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lc4/x;->a:Lc4/e;

    if-nez v0, :cond_77

    :cond_6e
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2, v1}, Lc4/x;->a(Ljava/lang/String;Z)Lc4/e;

    move-result-object p1

    if-eqz p1, :cond_78

    :cond_77
    return v2

    :cond_78
    return v1

    nop

    :sswitch_data_7a
    .sparse-switch
        -0x41455b98 -> :sswitch_48
        0xb269698 -> :sswitch_3d
        0x59ae0c65 -> :sswitch_32
        0x59c2dc42 -> :sswitch_27
    .end sparse-switch

    :pswitch_data_8c
    .packed-switch 0x0
        :pswitch_5e
        :pswitch_5c
        :pswitch_5a
        :pswitch_57
    .end packed-switch
.end method

###### Class c4.r.a (c4.r$a)
.class public interface abstract Lc4/r$a;
.super Ljava/lang/Object;

# interfaces
.implements Lc4/w$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract m(Ld4/b$f;)V
.end method

.method public abstract o(IJJ)V
.end method

.method public abstract r(Ld4/b$e;)V
.end method
