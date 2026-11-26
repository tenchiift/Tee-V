###### Class x5.k (x5.k)
.class public final Lx5/k;
.super Ljava/lang/Object;

# interfaces
.implements Lx5/c;


# instance fields
.field public final a:Landroid/media/MediaCodec;

.field public b:[Ljava/nio/ByteBuffer;

.field public c:[Ljava/nio/ByteBuffer;


# direct methods
.method public constructor <init>(Landroid/media/MediaCodec;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx5/k;->a:Landroid/media/MediaCodec;

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_17

    invoke-virtual {p1}, Landroid/media/MediaCodec;->getInputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lx5/k;->b:[Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Landroid/media/MediaCodec;->getOutputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lx5/k;->c:[Ljava/nio/ByteBuffer;

    :cond_17
    return-void
.end method


# virtual methods
.method public final a()Landroid/media/MediaFormat;
    .registers 2

    iget-object v0, p0, Lx5/k;->a:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v0

    return-object v0
.end method

.method public final b(I)V
    .registers 3

    iget-object v0, p0, Lx5/k;->a:Landroid/media/MediaCodec;

    invoke-virtual {v0, p1}, Landroid/media/MediaCodec;->setVideoScalingMode(I)V

    return-void
.end method

.method public final c(I)Ljava/nio/ByteBuffer;
    .registers 4

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_d

    iget-object v0, p0, Lx5/k;->a:Landroid/media/MediaCodec;

    invoke-virtual {v0, p1}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1

    :cond_d
    iget-object v0, p0, Lx5/k;->b:[Ljava/nio/ByteBuffer;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final d(Landroid/view/Surface;)V
    .registers 3

    iget-object v0, p0, Lx5/k;->a:Landroid/media/MediaCodec;

    invoke-virtual {v0, p1}, Landroid/media/MediaCodec;->setOutputSurface(Landroid/view/Surface;)V

    return-void
.end method

.method public final e(Le7/e$b;Landroid/os/Handler;)V
    .registers 4

    new-instance v0, Lx5/j;

    invoke-direct {v0, p0, p1}, Lx5/j;-><init>(Lx5/k;Le7/e$b;)V

    iget-object p1, p0, Lx5/k;->a:Landroid/media/MediaCodec;

    invoke-virtual {p1, v0, p2}, Landroid/media/MediaCodec;->setOnFrameRenderedListener(Landroid/media/MediaCodec$OnFrameRenderedListener;Landroid/os/Handler;)V

    return-void
.end method

.method public final f(ILf5/c;J)V
    .registers 12

    iget-object v0, p0, Lx5/k;->a:Landroid/media/MediaCodec;

    iget-object v3, p2, Lf5/c;->h:Landroid/media/MediaCodec$CryptoInfo;

    const/4 v2, 0x0

    const/4 v6, 0x0

    move v1, p1

    move-wide v4, p3

    invoke-virtual/range {v0 .. v6}, Landroid/media/MediaCodec;->queueSecureInputBuffer(IILandroid/media/MediaCodec$CryptoInfo;JI)V

    return-void
.end method

.method public final flush()V
    .registers 2

    iget-object v0, p0, Lx5/k;->a:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->flush()V

    return-void
.end method

.method public final g(Landroid/os/Bundle;)V
    .registers 3

    iget-object v0, p0, Lx5/k;->a:Landroid/media/MediaCodec;

    invoke-virtual {v0, p1}, Landroid/media/MediaCodec;->setParameters(Landroid/os/Bundle;)V

    return-void
.end method

.method public final h(JIII)V
    .registers 13

    const/4 v2, 0x0

    iget-object v0, p0, Lx5/k;->a:Landroid/media/MediaCodec;

    move-wide v4, p1

    move v1, p3

    move v3, p4

    move v6, p5

    invoke-virtual/range {v0 .. v6}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    return-void
.end method

.method public final i(IJ)V
    .registers 5

    iget-object v0, p0, Lx5/k;->a:Landroid/media/MediaCodec;

    invoke-virtual {v0, p1, p2, p3}, Landroid/media/MediaCodec;->releaseOutputBuffer(IJ)V

    return-void
.end method

.method public final j()I
    .registers 4

    iget-object v0, p0, Lx5/k;->a:Landroid/media/MediaCodec;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v0

    return v0
.end method

.method public final k(Landroid/media/MediaCodec$BufferInfo;)I
    .registers 7

    :cond_0
    const-wide/16 v0, 0x0

    iget-object v2, p0, Lx5/k;->a:Landroid/media/MediaCodec;

    invoke-virtual {v2, p1, v0, v1}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v0

    const/4 v1, -0x3

    if-ne v0, v1, :cond_17

    sget v3, Ld7/j0;->a:I

    const/16 v4, 0x15

    if-ge v3, v4, :cond_17

    invoke-virtual {v2}, Landroid/media/MediaCodec;->getOutputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, p0, Lx5/k;->c:[Ljava/nio/ByteBuffer;

    :cond_17
    if-eq v0, v1, :cond_0

    return v0
.end method

.method public final l(IZ)V
    .registers 4

    iget-object v0, p0, Lx5/k;->a:Landroid/media/MediaCodec;

    invoke-virtual {v0, p1, p2}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    return-void
.end method

.method public final m(I)Ljava/nio/ByteBuffer;
    .registers 4

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_d

    iget-object v0, p0, Lx5/k;->a:Landroid/media/MediaCodec;

    invoke-virtual {v0, p1}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1

    :cond_d
    iget-object v0, p0, Lx5/k;->c:[Ljava/nio/ByteBuffer;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final release()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lx5/k;->b:[Ljava/nio/ByteBuffer;

    iput-object v0, p0, Lx5/k;->c:[Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lx5/k;->a:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V

    return-void
.end method

###### Class x5.k.a (x5.k$a)
.class public final Lx5/k$a;
.super Ljava/lang/Object;

# interfaces
.implements Lx5/c$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public static a(Lx5/c$a;)Landroid/media/MediaCodec;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lx5/c$a;->a:Lx5/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lx5/c$a;->a:Lx5/e;

    iget-object p0, p0, Lx5/e;->a:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "createCodec:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, La4/c;->c(Ljava/lang/String;)V

    invoke-static {p0}, Landroid/media/MediaCodec;->createByCodecName(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object p0

    invoke-static {}, La4/c;->h()V

    return-object p0
.end method

###### Class x5.j (x5.j)
.class public final synthetic Lx5/j;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaCodec$OnFrameRenderedListener;


# instance fields
.field public final synthetic a:Le7/e$b;


# direct methods
.method public synthetic constructor <init>(Lx5/k;Le7/e$b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lx5/j;->a:Le7/e$b;

    return-void
.end method


# virtual methods
.method public final onFrameRendered(Landroid/media/MediaCodec;JJ)V
    .registers 8

    iget-object p1, p0, Lx5/j;->a:Le7/e$b;

    iget-object p4, p1, Le7/e$b;->a:Landroid/os/Handler;

    sget p5, Ld7/j0;->a:I

    const/16 v0, 0x1e

    if-ge p5, v0, :cond_19

    const/16 p1, 0x20

    shr-long v0, p2, p1

    long-to-int p1, v0

    long-to-int p3, p2

    const/4 p2, 0x0

    invoke-static {p4, p2, p1, p3}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p4, p1}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    return-void

    :cond_19
    iget-object p4, p1, Le7/e$b;->b:Le7/e;

    iget-object p5, p4, Le7/e;->c1:Le7/e$b;

    if-eq p1, p5, :cond_20

    return-void

    :cond_20
    const-wide v0, 0x7fffffffffffffffL

    cmp-long p1, p2, v0

    if-nez p1, :cond_2d

    const/4 p1, 0x1

    iput-boolean p1, p4, Lx5/f;->o0:Z

    return-void

    :cond_2d
    :try_start_2d
    invoke-virtual {p4, p2, p3}, Lx5/f;->L(J)V

    invoke-virtual {p4}, Le7/e;->U()V

    iget-object p1, p4, Lx5/f;->q0:Lf5/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Le7/e;->T()V

    invoke-virtual {p4, p2, p3}, Le7/e;->x(J)V
    :try_end_3e
    .catch Lc5/m; {:try_start_2d .. :try_end_3e} :catch_3f

    return-void

    :catch_3f
    move-exception p1

    iput-object p1, p4, Lx5/f;->p0:Lc5/m;

    return-void
.end method
