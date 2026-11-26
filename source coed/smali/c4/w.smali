###### Class c4.w (c4.w)
.class public abstract Lc4/w;
.super Lc4/e0;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc4/w$a;,
        Lc4/w$b;
    }
.end annotation


# static fields
.field public static final S:[B


# instance fields
.field public A:Z

.field public B:Z

.field public C:Z

.field public D:[Ljava/nio/ByteBuffer;

.field public E:[Ljava/nio/ByteBuffer;

.field public F:J

.field public G:I

.field public H:I

.field public I:Z

.field public J:I

.field public K:I

.field public L:Z

.field public M:Z

.field public N:I

.field public O:Z

.field public P:Z

.field public Q:Z

.field public R:Z

.field public final h:Lc4/c;

.field public final i:Lc4/s$a;

.field public final j:Lc4/c0;

.field public final k:Lc4/a0;

.field public final l:Ljava/util/ArrayList;

.field public final m:Landroid/media/MediaCodec$BufferInfo;

.field public final n:Lc4/w$b;

.field public final o:Z

.field public final p:Landroid/os/Handler;

.field public q:Lcom/google/android/exoplayer/MediaFormat;

.field public r:Lh4/a;

.field public s:Landroid/media/MediaCodec;

.field public t:Z

.field public u:Z

.field public v:Z

.field public w:Z

.field public x:Z

.field public y:Z

.field public z:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "0000016742C00BDA259000000168CE0F13200000016588840DCE7118A0002FBF1C31C3275D78"

    invoke-static {v0}, Lb5/r;->f(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lc4/w;->S:[B

    return-void
.end method

.method public constructor <init>([Lc4/d0;ZLandroid/os/Handler;Lc4/w$b;)V
    .registers 7

    invoke-direct {p0, p1}, Lc4/e0;-><init>([Lc4/d0;)V

    sget p1, Lb5/r;->a:I

    const/16 p2, 0x10

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-lt p1, p2, :cond_d

    const/4 p2, 0x1

    goto :goto_e

    :cond_d
    const/4 p2, 0x0

    :goto_e
    invoke-static {p2}, La1/h;->f(Z)V

    sget-object p2, Lc4/s;->a:Lc4/s$a;

    iput-object p2, p0, Lc4/w;->i:Lc4/s$a;

    iput-object p3, p0, Lc4/w;->p:Landroid/os/Handler;

    iput-object p4, p0, Lc4/w;->n:Lc4/w$b;

    const/16 p2, 0x16

    if-gt p1, p2, :cond_32

    const-string p1, "foster"

    sget-object p2, Lb5/r;->b:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_32

    const-string p1, "NVIDIA"

    sget-object p2, Lb5/r;->c:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_32

    goto :goto_33

    :cond_32
    const/4 v0, 0x0

    :goto_33
    iput-boolean v0, p0, Lc4/w;->o:Z

    new-instance p1, Lc4/c;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc4/w;->h:Lc4/c;

    new-instance p1, Lc4/c0;

    invoke-direct {p1, v1}, Lc4/c0;-><init>(I)V

    iput-object p1, p0, Lc4/w;->j:Lc4/c0;

    new-instance p1, Lc4/a0;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc4/w;->k:Lc4/a0;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lc4/w;->l:Ljava/util/ArrayList;

    new-instance p1, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {p1}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object p1, p0, Lc4/w;->m:Landroid/media/MediaCodec$BufferInfo;

    iput v1, p0, Lc4/w;->J:I

    iput v1, p0, Lc4/w;->K:I

    return-void
.end method


# virtual methods
.method public final A(Lc4/w$a;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    iget-object v0, p0, Lc4/w;->p:Landroid/os/Handler;

    if-eqz v0, :cond_10

    iget-object v1, p0, Lc4/w;->n:Lc4/w$b;

    if-eqz v1, :cond_10

    new-instance v1, Lc4/t;

    invoke-direct {v1, p0, p1}, Lc4/t;-><init>(Lc4/w;Lc4/w$a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_10
    new-instance v0, Lc4/h;

    invoke-direct {v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public B(Lc4/a0;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    iget-object v0, p0, Lc4/w;->q:Lcom/google/android/exoplayer/MediaFormat;

    iget-object v1, p1, Lc4/a0;->a:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/exoplayer/MediaFormat;

    iput-object v1, p0, Lc4/w;->q:Lcom/google/android/exoplayer/MediaFormat;

    iget-object p1, p1, Lc4/a0;->b:Ljava/lang/Object;

    check-cast p1, Lh4/a;

    iput-object p1, p0, Lc4/w;->r:Lh4/a;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p1, :cond_14

    const/4 p1, 0x1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    :goto_15
    invoke-static {v1, v0}, Lb5/r;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    if-nez p1, :cond_1e

    return-void

    :cond_1e
    iget-object v1, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    if-eqz v1, :cond_48

    if-nez p1, :cond_48

    iget-boolean p1, p0, Lc4/w;->t:Z

    iget-object v1, p0, Lc4/w;->q:Lcom/google/android/exoplayer/MediaFormat;

    invoke-virtual {p0, p1, v0, v1}, Lc4/w;->t(ZLcom/google/android/exoplayer/MediaFormat;Lcom/google/android/exoplayer/MediaFormat;)Z

    move-result p1

    if-eqz p1, :cond_48

    iput-boolean v3, p0, Lc4/w;->I:Z

    iput v3, p0, Lc4/w;->J:I

    iget-boolean p1, p0, Lc4/w;->w:Z

    if-eqz p1, :cond_45

    iget-object p1, p0, Lc4/w;->q:Lcom/google/android/exoplayer/MediaFormat;

    iget v1, p1, Lcom/google/android/exoplayer/MediaFormat;->h:I

    iget v4, v0, Lcom/google/android/exoplayer/MediaFormat;->h:I

    if-ne v1, v4, :cond_45

    iget p1, p1, Lcom/google/android/exoplayer/MediaFormat;->i:I

    iget v0, v0, Lcom/google/android/exoplayer/MediaFormat;->i:I

    if-ne p1, v0, :cond_45

    const/4 v2, 0x1

    :cond_45
    iput-boolean v2, p0, Lc4/w;->B:Z

    return-void

    :cond_48
    iget-boolean p1, p0, Lc4/w;->L:Z

    if-eqz p1, :cond_4f

    iput v3, p0, Lc4/w;->K:I

    return-void

    :cond_4f
    invoke-virtual {p0}, Lc4/w;->G()V

    invoke-virtual {p0}, Lc4/w;->z()V

    return-void
.end method

.method public abstract C(Landroid/media/MediaCodec;Landroid/media/MediaFormat;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation
.end method

.method public D()V
    .registers 1

    return-void
.end method

.method public final E()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    iget v0, p0, Lc4/w;->K:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_c

    invoke-virtual {p0}, Lc4/w;->G()V

    invoke-virtual {p0}, Lc4/w;->z()V

    return-void

    :cond_c
    const/4 v0, 0x1

    iput-boolean v0, p0, Lc4/w;->P:Z

    invoke-virtual {p0}, Lc4/w;->D()V

    return-void
.end method

.method public abstract F(JJLandroid/media/MediaCodec;Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;IZ)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation
.end method

.method public final G()V
    .registers 4

    iget-object v0, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    if-eqz v0, :cond_59

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lc4/w;->F:J

    const/4 v0, -0x1

    iput v0, p0, Lc4/w;->G:I

    iput v0, p0, Lc4/w;->H:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc4/w;->Q:Z

    iget-object v1, p0, Lc4/w;->l:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    const/4 v1, 0x0

    iput-object v1, p0, Lc4/w;->D:[Ljava/nio/ByteBuffer;

    iput-object v1, p0, Lc4/w;->E:[Ljava/nio/ByteBuffer;

    iput-boolean v0, p0, Lc4/w;->I:Z

    iput-boolean v0, p0, Lc4/w;->L:Z

    iput-boolean v0, p0, Lc4/w;->t:Z

    iput-boolean v0, p0, Lc4/w;->u:Z

    iput-boolean v0, p0, Lc4/w;->v:Z

    iput-boolean v0, p0, Lc4/w;->w:Z

    iput-boolean v0, p0, Lc4/w;->x:Z

    iput-boolean v0, p0, Lc4/w;->y:Z

    iput-boolean v0, p0, Lc4/w;->A:Z

    iput-boolean v0, p0, Lc4/w;->B:Z

    iput-boolean v0, p0, Lc4/w;->C:Z

    iput-boolean v0, p0, Lc4/w;->M:Z

    iput v0, p0, Lc4/w;->J:I

    iput v0, p0, Lc4/w;->K:I

    iget-object v0, p0, Lc4/w;->h:Lc4/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_3b
    iget-object v0, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V
    :try_end_40
    .catchall {:try_start_3b .. :try_end_40} :catchall_4c

    :try_start_40
    iget-object v0, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V
    :try_end_45
    .catchall {:try_start_40 .. :try_end_45} :catchall_48

    iput-object v1, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    return-void

    :catchall_48
    move-exception v0

    iput-object v1, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    throw v0

    :catchall_4c
    move-exception v0

    :try_start_4d
    iget-object v2, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    invoke-virtual {v2}, Landroid/media/MediaCodec;->release()V
    :try_end_52
    .catchall {:try_start_4d .. :try_end_52} :catchall_55

    iput-object v1, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    throw v0

    :catchall_55
    move-exception v0

    iput-object v1, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    throw v0

    :cond_59
    return-void
.end method

.method public H()Z
    .registers 2

    iget-object v0, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    if-nez v0, :cond_a

    iget-object v0, p0, Lc4/w;->q:Lcom/google/android/exoplayer/MediaFormat;

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public h()Z
    .registers 2

    iget-boolean v0, p0, Lc4/w;->P:Z

    return v0
.end method

.method public i()Z
    .registers 7

    iget-object v0, p0, Lc4/w;->q:Lcom/google/android/exoplayer/MediaFormat;

    if-eqz v0, :cond_1f

    iget-boolean v0, p0, Lc4/w;->Q:Z

    if-nez v0, :cond_1f

    iget v0, p0, Lc4/w;->N:I

    if-nez v0, :cond_1d

    iget v0, p0, Lc4/w;->H:I

    if-gez v0, :cond_1d

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lc4/w;->F:J

    const-wide/16 v4, 0x3e8

    add-long/2addr v2, v4

    cmp-long v4, v0, v2

    if-gez v4, :cond_1f

    :cond_1d
    const/4 v0, 0x1

    return v0

    :cond_1f
    const/4 v0, 0x0

    return v0
.end method

.method public k()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    const/4 v0, 0x0

    iput-object v0, p0, Lc4/w;->q:Lcom/google/android/exoplayer/MediaFormat;

    iput-object v0, p0, Lc4/w;->r:Lh4/a;

    :try_start_5
    invoke-virtual {p0}, Lc4/w;->G()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_c

    invoke-super {p0}, Lc4/e0;->k()V

    return-void

    :catchall_c
    move-exception v0

    invoke-super {p0}, Lc4/e0;->k()V

    throw v0
.end method

.method public final q(JJZ)V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eqz p5, :cond_a

    iget v0, p0, Lc4/w;->N:I

    if-nez v0, :cond_b

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :cond_b
    :goto_b
    iput v0, p0, Lc4/w;->N:I

    iget-object v0, p0, Lc4/w;->q:Lcom/google/android/exoplayer/MediaFormat;

    if-nez v0, :cond_24

    iget-object v4, p0, Lc4/w;->k:Lc4/a0;

    iget-object v0, p0, Lc4/e0;->e:Lc4/d0$a;

    iget v1, p0, Lc4/e0;->f:I

    const/4 v5, 0x0

    move-wide/from16 v2, p1

    invoke-interface/range {v0 .. v5}, Lc4/d0$a;->p(IJLc4/a0;Lc4/c0;)I

    move-result v0

    const/4 v1, -0x4

    if-ne v0, v1, :cond_24

    invoke-virtual {p0, v4}, Lc4/w;->B(Lc4/a0;)V

    :cond_24
    invoke-virtual {p0}, Lc4/w;->z()V

    iget-object v0, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    if-eqz v0, :cond_15e

    :goto_2b
    iget-object v12, p0, Lc4/w;->l:Ljava/util/ArrayList;

    iget-object v0, p0, Lc4/w;->h:Lc4/c;

    iget-object v1, p0, Lc4/w;->m:Landroid/media/MediaCodec$BufferInfo;

    iget-boolean v2, p0, Lc4/w;->P:Z

    if-eqz v2, :cond_3a

    :cond_35
    :goto_35
    move-wide/from16 v1, p1

    :cond_37
    const/4 v3, 0x0

    goto/16 :goto_14d

    :cond_3a
    iget v2, p0, Lc4/w;->H:I

    if-gez v2, :cond_65

    iget-boolean v2, p0, Lc4/w;->z:Z

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_5d

    iget-boolean v2, p0, Lc4/w;->M:Z

    if-eqz v2, :cond_5d

    :try_start_48
    iget-object v2, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    invoke-virtual {v2, v1, v3, v4}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v2

    iput v2, p0, Lc4/w;->H:I
    :try_end_50
    .catch Ljava/lang/IllegalStateException; {:try_start_48 .. :try_end_50} :catch_51

    goto :goto_65

    :catch_51
    nop

    invoke-virtual {p0}, Lc4/w;->E()V

    iget-boolean v0, p0, Lc4/w;->P:Z

    if-eqz v0, :cond_35

    invoke-virtual {p0}, Lc4/w;->G()V

    goto :goto_35

    :cond_5d
    iget-object v2, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    invoke-virtual {v2, v1, v3, v4}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v2

    iput v2, p0, Lc4/w;->H:I

    :cond_65
    :goto_65
    iget v2, p0, Lc4/w;->H:I

    const/4 v3, -0x2

    if-ne v2, v3, :cond_9f

    iget-object v1, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    invoke-virtual {v1}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v1

    iget-boolean v2, p0, Lc4/w;->w:Z

    if-eqz v2, :cond_89

    const-string v2, "width"

    invoke-virtual {v1, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    const/16 v3, 0x20

    if-ne v2, v3, :cond_89

    const-string v2, "height"

    invoke-virtual {v1, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    if-ne v2, v3, :cond_89

    iput-boolean v11, p0, Lc4/w;->C:Z

    goto :goto_9a

    :cond_89
    iget-boolean v2, p0, Lc4/w;->A:Z

    if-eqz v2, :cond_92

    const-string v2, "channel-count"

    invoke-virtual {v1, v2, v11}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    :cond_92
    iget-object v2, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    invoke-virtual {p0, v2, v1}, Lc4/w;->C(Landroid/media/MediaCodec;Landroid/media/MediaFormat;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_9a
    move-wide/from16 v1, p1

    :goto_9c
    const/4 v3, 0x1

    goto/16 :goto_14d

    :cond_9f
    const/4 v3, -0x3

    if-ne v2, v3, :cond_ae

    iget-object v1, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    invoke-virtual {v1}, Landroid/media/MediaCodec;->getOutputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, p0, Lc4/w;->E:[Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_9a

    :cond_ae
    if-gez v2, :cond_c1

    iget-boolean v0, p0, Lc4/w;->x:Z

    if-eqz v0, :cond_35

    iget-boolean v0, p0, Lc4/w;->O:Z

    if-nez v0, :cond_bd

    iget v0, p0, Lc4/w;->K:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_35

    :cond_bd
    invoke-virtual {p0}, Lc4/w;->E()V

    goto :goto_9a

    :cond_c1
    iget-boolean v0, p0, Lc4/w;->C:Z

    const/4 v13, -0x1

    if-eqz v0, :cond_d0

    iput-boolean v10, p0, Lc4/w;->C:Z

    iget-object v0, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    invoke-virtual {v0, v2, v10}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    iput v13, p0, Lc4/w;->H:I

    goto :goto_9a

    :cond_d0
    iget v0, v1, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_db

    invoke-virtual {p0}, Lc4/w;->E()V

    goto/16 :goto_35

    :cond_db
    iget-wide v0, v1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_e2
    if-ge v3, v2, :cond_f7

    invoke-virtual {v12, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    cmp-long v6, v4, v0

    if-nez v6, :cond_f4

    move v14, v3

    goto :goto_f8

    :cond_f4
    add-int/lit8 v3, v3, 0x1

    goto :goto_e2

    :cond_f7
    const/4 v14, -0x1

    :goto_f8
    iget-boolean v0, p0, Lc4/w;->z:Z

    if-eqz v0, :cond_129

    iget-boolean v0, p0, Lc4/w;->M:Z

    if-eqz v0, :cond_129

    :try_start_100
    iget-object v5, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    iget-object v0, p0, Lc4/w;->E:[Ljava/nio/ByteBuffer;

    iget v8, p0, Lc4/w;->H:I

    aget-object v6, v0, v8

    iget-object v7, p0, Lc4/w;->m:Landroid/media/MediaCodec$BufferInfo;

    if-eq v14, v13, :cond_113

    const/4 v9, 0x1

    :goto_10d
    move-object v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    goto :goto_115

    :cond_113
    const/4 v9, 0x0

    goto :goto_10d

    :goto_115
    invoke-virtual/range {v0 .. v9}, Lc4/w;->F(JJLandroid/media/MediaCodec;Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;IZ)Z

    move-result v5
    :try_end_119
    .catch Ljava/lang/IllegalStateException; {:try_start_100 .. :try_end_119} :catch_11c

    move-wide/from16 v1, p1

    goto :goto_142

    :catch_11c
    nop

    invoke-virtual {p0}, Lc4/w;->E()V

    iget-boolean v1, p0, Lc4/w;->P:Z

    if-eqz v1, :cond_35

    invoke-virtual {p0}, Lc4/w;->G()V

    goto/16 :goto_35

    :cond_129
    iget-object v5, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    iget-object v1, p0, Lc4/w;->E:[Ljava/nio/ByteBuffer;

    iget v8, p0, Lc4/w;->H:I

    aget-object v6, v1, v8

    iget-object v7, p0, Lc4/w;->m:Landroid/media/MediaCodec$BufferInfo;

    if-eq v14, v13, :cond_13c

    const/4 v9, 0x1

    :goto_136
    move-object v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    goto :goto_13e

    :cond_13c
    const/4 v9, 0x0

    goto :goto_136

    :goto_13e
    invoke-virtual/range {v0 .. v9}, Lc4/w;->F(JJLandroid/media/MediaCodec;Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;IZ)Z

    move-result v5

    :goto_142
    if-eqz v5, :cond_37

    if-eq v14, v13, :cond_149

    invoke-virtual {v12, v14}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_149
    iput v13, p0, Lc4/w;->H:I

    goto/16 :goto_9c

    :goto_14d
    if-eqz v3, :cond_151

    goto/16 :goto_2b

    :cond_151
    invoke-virtual {p0, v1, v2, v11}, Lc4/w;->v(JZ)Z

    move-result v3

    if-eqz v3, :cond_15e

    :goto_157
    invoke-virtual {p0, v1, v2, v10}, Lc4/w;->v(JZ)Z

    move-result v3

    if-eqz v3, :cond_15e

    goto :goto_157

    :cond_15e
    iget-object v1, p0, Lc4/w;->h:Lc4/c;

    monitor-enter v1

    monitor-exit v1

    return-void
.end method

.method public final r(Lcom/google/android/exoplayer/MediaFormat;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/x$b;
        }
    .end annotation

    iget-object v0, p0, Lc4/w;->i:Lc4/s$a;

    invoke-virtual {p0, v0, p1}, Lc4/w;->y(Lc4/s$a;Lcom/google/android/exoplayer/MediaFormat;)Z

    move-result p1

    return p1
.end method

.method public s(J)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    const/4 p1, 0x0

    iput p1, p0, Lc4/w;->N:I

    iput-boolean p1, p0, Lc4/w;->O:Z

    iput-boolean p1, p0, Lc4/w;->P:Z

    iget-object p2, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    if-eqz p2, :cond_52

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lc4/w;->F:J

    const/4 p2, -0x1

    iput p2, p0, Lc4/w;->G:I

    iput p2, p0, Lc4/w;->H:I

    const/4 p2, 0x1

    iput-boolean p2, p0, Lc4/w;->R:Z

    iput-boolean p1, p0, Lc4/w;->Q:Z

    iget-object v0, p0, Lc4/w;->l:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iput-boolean p1, p0, Lc4/w;->B:Z

    iput-boolean p1, p0, Lc4/w;->C:Z

    iget-boolean v0, p0, Lc4/w;->v:Z

    if-nez v0, :cond_42

    iget-boolean v0, p0, Lc4/w;->y:Z

    if-eqz v0, :cond_2f

    iget-boolean v0, p0, Lc4/w;->M:Z

    if-eqz v0, :cond_2f

    goto :goto_42

    :cond_2f
    iget v0, p0, Lc4/w;->K:I

    if-eqz v0, :cond_3a

    invoke-virtual {p0}, Lc4/w;->G()V

    invoke-virtual {p0}, Lc4/w;->z()V

    goto :goto_48

    :cond_3a
    iget-object v0, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->flush()V

    iput-boolean p1, p0, Lc4/w;->L:Z

    goto :goto_48

    :cond_42
    :goto_42
    invoke-virtual {p0}, Lc4/w;->G()V

    invoke-virtual {p0}, Lc4/w;->z()V

    :goto_48
    iget-boolean p1, p0, Lc4/w;->I:Z

    if-eqz p1, :cond_52

    iget-object p1, p0, Lc4/w;->q:Lcom/google/android/exoplayer/MediaFormat;

    if-eqz p1, :cond_52

    iput p2, p0, Lc4/w;->J:I

    :cond_52
    return-void
.end method

.method public t(ZLcom/google/android/exoplayer/MediaFormat;Lcom/google/android/exoplayer/MediaFormat;)Z
    .registers 4

    const/4 p1, 0x0

    return p1
.end method

.method public abstract u(Landroid/media/MediaCodec;ZLandroid/media/MediaFormat;Landroid/media/MediaCrypto;)V
.end method

.method public final v(JZ)Z
    .registers 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    move-object/from16 v1, p0

    iget-boolean v0, v1, Lc4/w;->O:Z

    const/4 v2, 0x0

    if-nez v0, :cond_1ec

    iget v0, v1, Lc4/w;->K:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_e

    goto/16 :goto_1ec

    :cond_e
    iget v0, v1, Lc4/w;->G:I

    iget-object v9, v1, Lc4/w;->j:Lc4/c0;

    if-gez v0, :cond_2b

    iget-object v0, v1, Lc4/w;->s:Landroid/media/MediaCodec;

    const-wide/16 v4, 0x0

    invoke-virtual {v0, v4, v5}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v0

    iput v0, v1, Lc4/w;->G:I

    if-gez v0, :cond_22

    goto/16 :goto_1ec

    :cond_22
    iget-object v4, v1, Lc4/w;->D:[Ljava/nio/ByteBuffer;

    aget-object v0, v4, v0

    iput-object v0, v9, Lc4/c0;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v9}, Lc4/c0;->a()V

    :cond_2b
    iget v0, v1, Lc4/w;->K:I

    const/4 v10, -0x1

    const/4 v11, 0x1

    if-ne v0, v11, :cond_4a

    iget-boolean v0, v1, Lc4/w;->x:Z

    if-eqz v0, :cond_36

    goto :goto_47

    :cond_36
    iput-boolean v11, v1, Lc4/w;->M:Z

    iget-object v12, v1, Lc4/w;->s:Landroid/media/MediaCodec;

    iget v13, v1, Lc4/w;->G:I

    const-wide/16 v16, 0x0

    const/16 v18, 0x4

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-virtual/range {v12 .. v18}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    iput v10, v1, Lc4/w;->G:I

    :goto_47
    iput v3, v1, Lc4/w;->K:I

    return v2

    :cond_4a
    iget-boolean v0, v1, Lc4/w;->B:Z

    if-eqz v0, :cond_68

    iput-boolean v2, v1, Lc4/w;->B:Z

    iget-object v0, v9, Lc4/c0;->b:Ljava/nio/ByteBuffer;

    sget-object v2, Lc4/w;->S:[B

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    iget-object v3, v1, Lc4/w;->s:Landroid/media/MediaCodec;

    iget v4, v1, Lc4/w;->G:I

    array-length v6, v2

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v3 .. v9}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    iput v10, v1, Lc4/w;->G:I

    iput-boolean v11, v1, Lc4/w;->L:Z

    return v11

    :cond_68
    iget-boolean v0, v1, Lc4/w;->Q:Z

    const/4 v12, -0x2

    iget-object v8, v1, Lc4/w;->k:Lc4/a0;

    if-eqz v0, :cond_71

    const/4 v0, -0x3

    goto :goto_a8

    :cond_71
    iget v0, v1, Lc4/w;->J:I

    if-ne v0, v11, :cond_94

    const/4 v0, 0x0

    :goto_76
    iget-object v4, v1, Lc4/w;->q:Lcom/google/android/exoplayer/MediaFormat;

    iget-object v4, v4, Lcom/google/android/exoplayer/MediaFormat;->f:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v0, v4, :cond_92

    iget-object v4, v1, Lc4/w;->q:Lcom/google/android/exoplayer/MediaFormat;

    iget-object v4, v4, Lcom/google/android/exoplayer/MediaFormat;->f:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    iget-object v5, v9, Lc4/c0;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v5, v4}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_76

    :cond_92
    iput v3, v1, Lc4/w;->J:I

    :cond_94
    iget-object v4, v1, Lc4/e0;->e:Lc4/d0$a;

    iget v5, v1, Lc4/e0;->f:I

    move-wide/from16 v6, p1

    invoke-interface/range {v4 .. v9}, Lc4/d0$a;->p(IJLc4/a0;Lc4/c0;)I

    move-result v0

    if-eqz p3, :cond_a8

    iget v4, v1, Lc4/w;->N:I

    if-ne v4, v11, :cond_a8

    if-ne v0, v12, :cond_a8

    iput v3, v1, Lc4/w;->N:I

    :cond_a8
    :goto_a8
    if-ne v0, v12, :cond_ac

    goto/16 :goto_1ec

    :cond_ac
    const/4 v4, -0x4

    if-ne v0, v4, :cond_bc

    iget v0, v1, Lc4/w;->J:I

    if-ne v0, v3, :cond_b8

    invoke-virtual {v9}, Lc4/c0;->a()V

    iput v11, v1, Lc4/w;->J:I

    :cond_b8
    invoke-virtual {v1, v8}, Lc4/w;->B(Lc4/a0;)V

    return v11

    :cond_bc
    iget-object v4, v1, Lc4/w;->n:Lc4/w$b;

    iget-object v5, v1, Lc4/w;->p:Landroid/os/Handler;

    if-ne v0, v10, :cond_100

    iget v0, v1, Lc4/w;->J:I

    if-ne v0, v3, :cond_cb

    invoke-virtual {v9}, Lc4/c0;->a()V

    iput v11, v1, Lc4/w;->J:I

    :cond_cb
    iput-boolean v11, v1, Lc4/w;->O:Z

    iget-boolean v0, v1, Lc4/w;->L:Z

    if-nez v0, :cond_d5

    invoke-virtual {v1}, Lc4/w;->E()V

    return v2

    :cond_d5
    :try_start_d5
    iget-boolean v0, v1, Lc4/w;->x:Z

    if-eqz v0, :cond_db

    goto/16 :goto_1ec

    :cond_db
    iput-boolean v11, v1, Lc4/w;->M:Z

    iget-object v12, v1, Lc4/w;->s:Landroid/media/MediaCodec;

    iget v13, v1, Lc4/w;->G:I

    const-wide/16 v16, 0x0

    const/16 v18, 0x4

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-virtual/range {v12 .. v18}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    iput v10, v1, Lc4/w;->G:I
    :try_end_ec
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_d5 .. :try_end_ec} :catch_ed

    return v2

    :catch_ed
    move-exception v0

    if-eqz v5, :cond_fa

    if-eqz v4, :cond_fa

    new-instance v2, Lc4/u;

    invoke-direct {v2, v1, v0}, Lc4/u;-><init>(Lc4/w;Landroid/media/MediaCodec$CryptoException;)V

    invoke-virtual {v5, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_fa
    new-instance v2, Lc4/h;

    invoke-direct {v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :cond_100
    iget-boolean v0, v1, Lc4/w;->R:Z

    if-eqz v0, :cond_116

    iget v0, v9, Lc4/c0;->d:I

    and-int/2addr v0, v11

    if-eqz v0, :cond_10c

    iput-boolean v2, v1, Lc4/w;->R:Z

    goto :goto_116

    :cond_10c
    invoke-virtual {v9}, Lc4/c0;->a()V

    iget v0, v1, Lc4/w;->J:I

    if-ne v0, v3, :cond_16f

    iput v11, v1, Lc4/w;->J:I

    return v11

    :cond_116
    :goto_116
    iget v0, v9, Lc4/c0;->d:I

    and-int/2addr v0, v3

    if-eqz v0, :cond_11d

    const/4 v0, 0x1

    goto :goto_11e

    :cond_11d
    const/4 v0, 0x0

    :goto_11e
    iput-boolean v2, v1, Lc4/w;->Q:Z

    iget-boolean v3, v1, Lc4/w;->u:Z

    if-eqz v3, :cond_172

    if-nez v0, :cond_172

    iget-object v3, v9, Lc4/c0;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/Buffer;->position()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_12e
    add-int/lit8 v12, v7, 0x1

    if-ge v12, v6, :cond_164

    invoke-virtual {v3, v7}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v13

    and-int/lit16 v13, v13, 0xff

    const/4 v14, 0x3

    if-ne v8, v14, :cond_15b

    if-ne v13, v11, :cond_15f

    invoke-virtual {v3, v12}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v15

    and-int/lit8 v15, v15, 0x1f

    const/16 p1, 0x3

    const/4 v14, 0x7

    if-ne v15, v14, :cond_15f

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v8

    add-int/lit8 v7, v7, -0x3

    invoke-virtual {v8, v7}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v8, v6}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v3, v8}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    goto :goto_167

    :cond_15b
    if-nez v13, :cond_15f

    add-int/lit8 v8, v8, 0x1

    :cond_15f
    if-eqz v13, :cond_162

    const/4 v8, 0x0

    :cond_162
    move v7, v12

    goto :goto_12e

    :cond_164
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    :goto_167
    iget-object v3, v9, Lc4/c0;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/Buffer;->position()I

    move-result v3

    if-nez v3, :cond_170

    :cond_16f
    return v11

    :cond_170
    iput-boolean v2, v1, Lc4/w;->u:Z

    :cond_172
    :try_start_172
    iget-object v3, v9, Lc4/c0;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/Buffer;->position()I

    move-result v15

    iget v3, v9, Lc4/c0;->c:I

    sub-int v3, v15, v3

    iget-wide v6, v9, Lc4/c0;->e:J

    iget v8, v9, Lc4/c0;->d:I

    const/high16 v12, 0x8000000

    and-int/2addr v8, v12

    if-eqz v8, :cond_187

    const/4 v8, 0x1

    goto :goto_188

    :cond_187
    const/4 v8, 0x0

    :goto_188
    if-eqz v8, :cond_196

    iget-object v8, v1, Lc4/w;->l:Ljava/util/ArrayList;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_196

    :catch_194
    move-exception v0

    goto :goto_1da

    :cond_196
    :goto_196
    if-eqz v0, :cond_1c2

    iget-object v0, v9, Lc4/c0;->a:Lc4/d;

    iget-object v0, v0, Lc4/d;->d:Landroid/media/MediaCodec$CryptoInfo;

    if-nez v3, :cond_19f

    goto :goto_1ae

    :cond_19f
    iget-object v8, v0, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfClearData:[I

    if-nez v8, :cond_1a7

    new-array v8, v11, [I

    iput-object v8, v0, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfClearData:[I

    :cond_1a7
    iget-object v8, v0, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfClearData:[I

    aget v9, v8, v2

    add-int/2addr v9, v3

    aput v9, v8, v2

    :goto_1ae
    iget-object v3, v1, Lc4/w;->s:Landroid/media/MediaCodec;

    iget v8, v1, Lc4/w;->G:I

    const/16 v18, 0x0

    const/16 v22, 0x0

    move-object/from16 v19, v0

    move-object/from16 v16, v3

    move-wide/from16 v20, v6

    move/from16 v17, v8

    invoke-virtual/range {v16 .. v22}, Landroid/media/MediaCodec;->queueSecureInputBuffer(IILandroid/media/MediaCodec$CryptoInfo;JI)V

    goto :goto_1ce

    :cond_1c2
    move-wide/from16 v16, v6

    iget-object v12, v1, Lc4/w;->s:Landroid/media/MediaCodec;

    iget v13, v1, Lc4/w;->G:I

    const/4 v14, 0x0

    const/16 v18, 0x0

    invoke-virtual/range {v12 .. v18}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    :goto_1ce
    iput v10, v1, Lc4/w;->G:I

    iput-boolean v11, v1, Lc4/w;->L:Z

    iput v2, v1, Lc4/w;->J:I

    iget-object v0, v1, Lc4/w;->h:Lc4/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_1d9
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_172 .. :try_end_1d9} :catch_194

    return v11

    :goto_1da
    if-eqz v5, :cond_1e6

    if-eqz v4, :cond_1e6

    new-instance v2, Lc4/u;

    invoke-direct {v2, v1, v0}, Lc4/u;-><init>(Lc4/w;Landroid/media/MediaCodec$CryptoException;)V

    invoke-virtual {v5, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1e6
    new-instance v2, Lc4/h;

    invoke-direct {v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :cond_1ec
    :goto_1ec
    return v2
.end method

.method public w(Lc4/s$a;Ljava/lang/String;Z)Lc4/e;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/x$b;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2, p3}, Lc4/x;->a(Ljava/lang/String;Z)Lc4/e;

    move-result-object p1

    return-object p1
.end method

.method public final x(Lcom/google/android/exoplayer/MediaFormat;)Landroid/media/MediaFormat;
    .registers 9

    iget-object v0, p1, Lcom/google/android/exoplayer/MediaFormat;->f:Ljava/util/List;

    iget-object v1, p1, Lcom/google/android/exoplayer/MediaFormat;->y:Landroid/media/MediaFormat;

    const/4 v2, 0x0

    if-nez v1, :cond_b5

    new-instance v1, Landroid/media/MediaFormat;

    invoke-direct {v1}, Landroid/media/MediaFormat;-><init>()V

    const-string v3, "mime"

    iget-object v4, p1, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    invoke-virtual {v1, v3, v4}, Landroid/media/MediaFormat;->setString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p1, Lcom/google/android/exoplayer/MediaFormat;->v:Ljava/lang/String;

    if-eqz v3, :cond_1c

    const-string v4, "language"

    invoke-virtual {v1, v4, v3}, Landroid/media/MediaFormat;->setString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1c
    const-string v3, "max-input-size"

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->d:I

    invoke-static {v1, v3, v4}, Lcom/google/android/exoplayer/MediaFormat;->j(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    const-string v3, "width"

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->h:I

    invoke-static {v1, v3, v4}, Lcom/google/android/exoplayer/MediaFormat;->j(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    const-string v3, "height"

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->i:I

    invoke-static {v1, v3, v4}, Lcom/google/android/exoplayer/MediaFormat;->j(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    const-string v3, "rotation-degrees"

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->l:I

    invoke-static {v1, v3, v4}, Lcom/google/android/exoplayer/MediaFormat;->j(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    const-string v3, "max-width"

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->j:I

    invoke-static {v1, v3, v4}, Lcom/google/android/exoplayer/MediaFormat;->j(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    const-string v3, "max-height"

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->k:I

    invoke-static {v1, v3, v4}, Lcom/google/android/exoplayer/MediaFormat;->j(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    const-string v3, "channel-count"

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->q:I

    invoke-static {v1, v3, v4}, Lcom/google/android/exoplayer/MediaFormat;->j(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    const-string v3, "sample-rate"

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->r:I

    invoke-static {v1, v3, v4}, Lcom/google/android/exoplayer/MediaFormat;->j(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    const-string v3, "encoder-delay"

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->t:I

    invoke-static {v1, v3, v4}, Lcom/google/android/exoplayer/MediaFormat;->j(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    const-string v3, "encoder-padding"

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->u:I

    invoke-static {v1, v3, v4}, Lcom/google/android/exoplayer/MediaFormat;->j(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    const/4 v3, 0x0

    :goto_63
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_7f

    const-string v4, "csd-"

    invoke-static {v3, v4}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v5}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_63

    :cond_7f
    iget-wide v3, p1, Lcom/google/android/exoplayer/MediaFormat;->e:J

    const-wide/16 v5, -0x1

    cmp-long v0, v3, v5

    if-eqz v0, :cond_8c

    const-string v0, "durationUs"

    invoke-virtual {v1, v0, v3, v4}, Landroid/media/MediaFormat;->setLong(Ljava/lang/String;J)V

    :cond_8c
    iget-object v0, p1, Lcom/google/android/exoplayer/MediaFormat;->p:Lcom/google/android/exoplayer/ColorInfo;

    if-nez v0, :cond_91

    goto :goto_b3

    :cond_91
    const-string v3, "color-transfer"

    iget v4, v0, Lcom/google/android/exoplayer/ColorInfo;->c:I

    invoke-static {v1, v3, v4}, Lcom/google/android/exoplayer/MediaFormat;->j(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    const-string v3, "color-standard"

    iget v4, v0, Lcom/google/android/exoplayer/ColorInfo;->a:I

    invoke-static {v1, v3, v4}, Lcom/google/android/exoplayer/MediaFormat;->j(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    const-string v3, "color-range"

    iget v4, v0, Lcom/google/android/exoplayer/ColorInfo;->b:I

    invoke-static {v1, v3, v4}, Lcom/google/android/exoplayer/MediaFormat;->j(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    iget-object v0, v0, Lcom/google/android/exoplayer/ColorInfo;->d:[B

    if-eqz v0, :cond_b3

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    const-string v3, "hdr-static-info"

    invoke-virtual {v1, v3, v0}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    :cond_b3
    :goto_b3
    iput-object v1, p1, Lcom/google/android/exoplayer/MediaFormat;->y:Landroid/media/MediaFormat;

    :cond_b5
    iget-object p1, p1, Lcom/google/android/exoplayer/MediaFormat;->y:Landroid/media/MediaFormat;

    iget-boolean v0, p0, Lc4/w;->o:Z

    if-eqz v0, :cond_c0

    const-string v0, "auto-frc"

    invoke-virtual {p1, v0, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    :cond_c0
    return-object p1
.end method

.method public abstract y(Lc4/s$a;Lcom/google/android/exoplayer/MediaFormat;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/x$b;
        }
    .end annotation
.end method

.method public final z()V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    invoke-virtual {p0}, Lc4/w;->H()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lc4/w;->q:Lcom/google/android/exoplayer/MediaFormat;

    iget-object v0, v0, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    iget-object v1, p0, Lc4/w;->r:Lh4/a;

    if-nez v1, :cond_1ca

    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_11
    iget-object v3, p0, Lc4/w;->i:Lc4/s$a;

    invoke-virtual {p0, v3, v0, v2}, Lc4/w;->w(Lc4/s$a;Ljava/lang/String;Z)Lc4/e;

    move-result-object v0
    :try_end_17
    .catch Lc4/x$b; {:try_start_11 .. :try_end_17} :catch_1ba

    if-eqz v0, :cond_1ab

    iget-object v5, v0, Lc4/e;->a:Ljava/lang/String;

    iget-boolean v0, v0, Lc4/e;->c:Z

    const/16 v3, 0x13

    const/4 v10, 0x1

    if-eqz v0, :cond_43

    sget v4, Lb5/r;->a:I

    if-gt v4, v3, :cond_41

    sget-object v4, Lb5/r;->d:Ljava/lang/String;

    const-string v6, "ODROID-XU3"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_41

    const-string v4, "OMX.Exynos.AVC.Decoder"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_43

    const-string v4, "OMX.Exynos.AVC.Decoder.secure"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_41

    goto :goto_43

    :cond_41
    const/4 v4, 0x1

    goto :goto_44

    :cond_43
    :goto_43
    const/4 v4, 0x0

    :goto_44
    iput-boolean v4, p0, Lc4/w;->t:Z

    iget-object v4, p0, Lc4/w;->q:Lcom/google/android/exoplayer/MediaFormat;

    sget v6, Lb5/r;->a:I

    const/16 v7, 0x15

    if-ge v6, v7, :cond_60

    iget-object v4, v4, Lcom/google/android/exoplayer/MediaFormat;->f:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_60

    const-string v4, "OMX.MTK.VIDEO.DECODER.AVC"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_60

    const/4 v4, 0x1

    goto :goto_61

    :cond_60
    const/4 v4, 0x0

    :goto_61
    iput-boolean v4, p0, Lc4/w;->u:Z

    const/16 v4, 0x12

    if-lt v6, v4, :cond_98

    if-ne v6, v4, :cond_79

    const-string v8, "OMX.SEC.avc.dec"

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_98

    const-string v8, "OMX.SEC.avc.dec.secure"

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_98

    :cond_79
    if-ne v6, v3, :cond_96

    sget-object v8, Lb5/r;->d:Ljava/lang/String;

    const-string v9, "SM-G800"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_96

    const-string v8, "OMX.Exynos.avc.dec"

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_98

    const-string v8, "OMX.Exynos.avc.dec.secure"

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_96

    goto :goto_98

    :cond_96
    const/4 v8, 0x0

    goto :goto_99

    :cond_98
    :goto_98
    const/4 v8, 0x1

    :goto_99
    iput-boolean v8, p0, Lc4/w;->v:Z

    const/16 v8, 0x18

    if-ge v6, v8, :cond_d3

    const-string v8, "OMX.Nvidia.h264.decode"

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_af

    const-string v8, "OMX.Nvidia.h264.decode.secure"

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_d3

    :cond_af
    sget-object v8, Lb5/r;->b:Ljava/lang/String;

    const-string v9, "flounder"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_d1

    const-string v9, "flounder_lte"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_d1

    const-string v9, "grouper"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_d1

    const-string v9, "tilapia"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_d3

    :cond_d1
    const/4 v8, 0x1

    goto :goto_d4

    :cond_d3
    const/4 v8, 0x0

    :goto_d4
    iput-boolean v8, p0, Lc4/w;->w:Z

    const/16 v8, 0x11

    if-gt v6, v8, :cond_ec

    const-string v8, "OMX.rk.video_decoder.avc"

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_ea

    const-string v8, "OMX.allwinner.video.decoder.avc"

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_ec

    :cond_ea
    const/4 v8, 0x1

    goto :goto_ed

    :cond_ec
    const/4 v8, 0x0

    :goto_ed
    iput-boolean v8, p0, Lc4/w;->x:Z

    const/16 v8, 0x17

    if-gt v6, v8, :cond_fb

    const-string v8, "OMX.google.vorbis.decoder"

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_117

    :cond_fb
    if-gt v6, v3, :cond_119

    const-string v3, "hb2000"

    sget-object v8, Lb5/r;->b:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_119

    const-string v3, "OMX.amlogic.avc.decoder.awesome"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_117

    const-string v3, "OMX.amlogic.avc.decoder.awesome.secure"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_119

    :cond_117
    const/4 v3, 0x1

    goto :goto_11a

    :cond_119
    const/4 v3, 0x0

    :goto_11a
    iput-boolean v3, p0, Lc4/w;->y:Z

    if-ne v6, v7, :cond_128

    const-string v3, "OMX.google.aac.decoder"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_128

    const/4 v3, 0x1

    goto :goto_129

    :cond_128
    const/4 v3, 0x0

    :goto_129
    iput-boolean v3, p0, Lc4/w;->z:Z

    iget-object v3, p0, Lc4/w;->q:Lcom/google/android/exoplayer/MediaFormat;

    if-gt v6, v4, :cond_13d

    iget v3, v3, Lcom/google/android/exoplayer/MediaFormat;->q:I

    if-ne v3, v10, :cond_13d

    const-string v3, "OMX.MTK.AUDIO.DECODER.MP3"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13d

    const/4 v3, 0x1

    goto :goto_13e

    :cond_13d
    const/4 v3, 0x0

    :goto_13e
    iput-boolean v3, p0, Lc4/w;->A:Z

    :try_start_140
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-static {v5}, Landroid/media/MediaCodec;->createByCodecName(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v6

    iput-object v6, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    iget-object v7, p0, Lc4/w;->q:Lcom/google/android/exoplayer/MediaFormat;

    invoke-virtual {p0, v7}, Lc4/w;->x(Lcom/google/android/exoplayer/MediaFormat;)Landroid/media/MediaFormat;

    move-result-object v7

    invoke-virtual {p0, v6, v0, v7, v1}, Lc4/w;->u(Landroid/media/MediaCodec;ZLandroid/media/MediaFormat;Landroid/media/MediaCrypto;)V

    iget-object v0, p0, Lc4/w;->s:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->start()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long v8, v6, v3

    iget-object v0, p0, Lc4/w;->p:Landroid/os/Handler;

    if-eqz v0, :cond_170

    iget-object v3, p0, Lc4/w;->n:Lc4/w$b;

    if-eqz v3, :cond_170

    new-instance v3, Lc4/v;
    :try_end_168
    .catch Ljava/lang/Exception; {:try_start_140 .. :try_end_168} :catch_19e

    move-object v4, p0

    :try_start_169
    invoke-direct/range {v3 .. v9}, Lc4/v;-><init>(Lc4/w;Ljava/lang/String;JJ)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_171

    :cond_170
    move-object v4, p0

    :goto_171
    iget-object v0, v4, Lc4/w;->s:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->getInputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, v4, Lc4/w;->D:[Ljava/nio/ByteBuffer;

    iget-object v0, v4, Lc4/w;->s:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->getOutputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, v4, Lc4/w;->E:[Ljava/nio/ByteBuffer;
    :try_end_181
    .catch Ljava/lang/Exception; {:try_start_169 .. :try_end_181} :catch_19c

    iget v0, v4, Lc4/h0;->a:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_18b

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    goto :goto_18d

    :cond_18b
    const-wide/16 v0, -0x1

    :goto_18d
    iput-wide v0, v4, Lc4/w;->F:J

    const/4 v0, -0x1

    iput v0, v4, Lc4/w;->G:I

    iput v0, v4, Lc4/w;->H:I

    iput-boolean v10, v4, Lc4/w;->R:Z

    iget-object v0, v4, Lc4/w;->h:Lc4/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :catch_19c
    move-exception v0

    goto :goto_1a0

    :catch_19e
    move-exception v0

    move-object v4, p0

    :goto_1a0
    new-instance v3, Lc4/w$a;

    iget-object v6, v4, Lc4/w;->q:Lcom/google/android/exoplayer/MediaFormat;

    invoke-direct {v3, v6, v0, v2, v5}, Lc4/w$a;-><init>(Lcom/google/android/exoplayer/MediaFormat;Ljava/lang/Exception;ZLjava/lang/String;)V

    invoke-virtual {p0, v3}, Lc4/w;->A(Lc4/w$a;)V

    throw v1

    :cond_1ab
    move-object v4, p0

    new-instance v0, Lc4/w$a;

    iget-object v3, v4, Lc4/w;->q:Lcom/google/android/exoplayer/MediaFormat;

    const v5, -0xc34f

    invoke-direct {v0, v3, v1, v2, v5}, Lc4/w$a;-><init>(Lcom/google/android/exoplayer/MediaFormat;Lc4/x$b;ZI)V

    invoke-virtual {p0, v0}, Lc4/w;->A(Lc4/w$a;)V

    throw v1

    :catch_1ba
    move-exception v0

    move-object v4, p0

    new-instance v3, Lc4/w$a;

    iget-object v5, v4, Lc4/w;->q:Lcom/google/android/exoplayer/MediaFormat;

    const v6, -0xc34e

    invoke-direct {v3, v5, v0, v2, v6}, Lc4/w$a;-><init>(Lcom/google/android/exoplayer/MediaFormat;Lc4/x$b;ZI)V

    invoke-virtual {p0, v3}, Lc4/w;->A(Lc4/w$a;)V

    throw v1

    :cond_1ca
    move-object v4, p0

    new-instance v0, Lc4/h;

    const-string v1, "Media requires a DrmSessionManager"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class c4.w.a (c4.w$a)
.class public final Lc4/w$a;
.super Ljava/lang/Exception;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Z

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer/MediaFormat;Lc4/x$b;ZI)V
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Decoder init failed: ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "], "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object p1, p1, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    iput-object p1, p0, Lc4/w$a;->a:Ljava/lang/String;

    iput-boolean p3, p0, Lc4/w$a;->b:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lc4/w$a;->c:Ljava/lang/String;

    if-gez p4, :cond_27

    const-string p1, "neg_"

    goto :goto_29

    :cond_27
    const-string p1, ""

    :goto_29
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "com.google.android.exoplayer.MediaCodecTrackRenderer_"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lc4/w$a;->d:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/exoplayer/MediaFormat;Ljava/lang/Exception;ZLjava/lang/String;)V
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Decoder init failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object p1, p1, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    iput-object p1, p0, Lc4/w$a;->a:Ljava/lang/String;

    iput-boolean p3, p0, Lc4/w$a;->b:Z

    iput-object p4, p0, Lc4/w$a;->c:Ljava/lang/String;

    sget p1, Lb5/r;->a:I

    const/16 p3, 0x15

    const/4 p4, 0x0

    if-lt p1, p3, :cond_32

    instance-of p1, p2, Landroid/media/MediaCodec$CodecException;

    if-eqz p1, :cond_32

    check-cast p2, Landroid/media/MediaCodec$CodecException;

    invoke-virtual {p2}, Landroid/media/MediaCodec$CodecException;->getDiagnosticInfo()Ljava/lang/String;

    move-result-object p4

    :cond_32
    iput-object p4, p0, Lc4/w$a;->d:Ljava/lang/String;

    return-void
.end method

###### Class c4.w.b (c4.w$b)
.class public interface abstract Lc4/w$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract c(JJLjava/lang/String;)V
.end method

.method public abstract d(Lc4/w$a;)V
.end method

.method public abstract s(Landroid/media/MediaCodec$CryptoException;)V
.end method
