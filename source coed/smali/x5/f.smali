###### Class x5.f (x5.f)
.class public abstract Lx5/f;
.super Lcom/google/android/exoplayer2/a;


# static fields
.field public static final u0:[B


# instance fields
.field public A:Lcom/google/android/exoplayer2/Format;

.field public B:Landroid/media/MediaFormat;

.field public C:Z

.field public D:F

.field public E:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lx5/e;",
            ">;"
        }
    .end annotation
.end field

.field public F:Lx5/f$a;

.field public G:Lx5/e;

.field public H:I

.field public I:Z

.field public J:Z

.field public K:Z

.field public L:Z

.field public M:Z

.field public N:Z

.field public O:Z

.field public P:Z

.field public Q:Z

.field public R:Z

.field public S:Lx5/b;

.field public T:J

.field public U:I

.field public V:I

.field public W:Ljava/nio/ByteBuffer;

.field public X:Z

.field public Y:Z

.field public Z:Z

.field public final a:Lx5/k$a;

.field public a0:Z

.field public final b:La9/b;

.field public b0:Z

.field public final c:Z

.field public c0:Z

.field public final d:F

.field public d0:I

.field public final e:Lf5/g;

.field public e0:I

.field public final f:Lf5/g;

.field public f0:I

.field public final g:Lf5/g;

.field public g0:Z

.field public final h:Lx5/a;

.field public h0:Z

.field public final i:Ld7/f0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld7/f0<",
            "Lcom/google/android/exoplayer2/Format;",
            ">;"
        }
    .end annotation
.end field

.field public i0:Z

.field public final j:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public j0:J

.field public final k:Landroid/media/MediaCodec$BufferInfo;

.field public k0:J

.field public final l:[J

.field public l0:Z

.field public final m:[J

.field public m0:Z

.field public final n:[J

.field public n0:Z

.field public o:Lcom/google/android/exoplayer2/Format;

.field public o0:Z

.field public p:Lcom/google/android/exoplayer2/Format;

.field public p0:Lc5/m;

.field public q:Lcom/google/android/exoplayer2/drm/c;

.field public q0:Lf5/e;

.field public r:Lcom/google/android/exoplayer2/drm/c;

.field public r0:J

.field public s:Landroid/media/MediaCrypto;

.field public s0:J

.field public t:Z

.field public t0:I

.field public u:Z

.field public v:Lh5/a;

.field public final w:J

.field public x:F

.field public y:F

.field public z:Lx5/c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x26

    new-array v0, v0, [B

    fill-array-data v0, :array_a

    sput-object v0, Lx5/f;->u0:[B

    return-void

    :array_a
    .array-data 1
        0x0t
        0x0t
        0x1t
        0x67t
        0x42t
        -0x40t
        0xbt
        -0x26t
        0x25t
        -0x70t
        0x0t
        0x0t
        0x1t
        0x68t
        -0x32t
        0xft
        0x13t
        0x20t
        0x0t
        0x0t
        0x1t
        0x65t
        -0x78t
        -0x7ct
        0xdt
        -0x32t
        0x71t
        0x18t
        -0x60t
        0x0t
        0x2ft
        -0x41t
        0x1ct
        0x31t
        -0x3dt
        0x27t
        0x5dt
        0x78t
    .end array-data
.end method

.method public constructor <init>(ZIF)V
    .registers 7

    invoke-direct {p0, p2}, Lcom/google/android/exoplayer2/a;-><init>(I)V

    sget-object p2, Lx5/c$b;->a:Lx5/k$a;

    iput-object p2, p0, Lx5/f;->a:Lx5/k$a;

    sget-object p2, Lx5/g;->a9:La9/b;

    iput-object p2, p0, Lx5/f;->b:La9/b;

    iput-boolean p1, p0, Lx5/f;->c:Z

    iput p3, p0, Lx5/f;->d:F

    new-instance p1, Lf5/g;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p2}, Lf5/g;-><init>(II)V

    iput-object p1, p0, Lx5/f;->e:Lf5/g;

    new-instance p1, Lf5/g;

    invoke-direct {p1, p2, p2}, Lf5/g;-><init>(II)V

    iput-object p1, p0, Lx5/f;->f:Lf5/g;

    new-instance p1, Lf5/g;

    const/4 p3, 0x2

    invoke-direct {p1, p3, p2}, Lf5/g;-><init>(II)V

    iput-object p1, p0, Lx5/f;->g:Lf5/g;

    new-instance p1, Lx5/a;

    invoke-direct {p1, p3, p2}, Lf5/g;-><init>(II)V

    const/16 p3, 0x20

    iput p3, p1, Lx5/a;->k:I

    iput-object p1, p0, Lx5/f;->h:Lx5/a;

    new-instance p3, Ld7/f0;

    invoke-direct {p3}, Ld7/f0;-><init>()V

    iput-object p3, p0, Lx5/f;->i:Ld7/f0;

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lx5/f;->j:Ljava/util/ArrayList;

    new-instance p3, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {p3}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object p3, p0, Lx5/f;->k:Landroid/media/MediaCodec$BufferInfo;

    const/high16 p3, 0x3f800000    # 1.0f

    iput p3, p0, Lx5/f;->x:F

    iput p3, p0, Lx5/f;->y:F

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lx5/f;->w:J

    const/16 p3, 0xa

    new-array v2, p3, [J

    iput-object v2, p0, Lx5/f;->l:[J

    new-array v2, p3, [J

    iput-object v2, p0, Lx5/f;->m:[J

    new-array p3, p3, [J

    iput-object p3, p0, Lx5/f;->n:[J

    iput-wide v0, p0, Lx5/f;->r0:J

    iput-wide v0, p0, Lx5/f;->s0:J

    invoke-virtual {p1, p2}, Lf5/g;->i(I)V

    iget-object p1, p1, Lf5/g;->c:Ljava/nio/ByteBuffer;

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/high16 p1, -0x40800000    # -1.0f

    iput p1, p0, Lx5/f;->D:F

    iput p2, p0, Lx5/f;->H:I

    iput p2, p0, Lx5/f;->d0:I

    const/4 p1, -0x1

    iput p1, p0, Lx5/f;->U:I

    iput p1, p0, Lx5/f;->V:I

    iput-wide v0, p0, Lx5/f;->T:J

    iput-wide v0, p0, Lx5/f;->j0:J

    iput-wide v0, p0, Lx5/f;->k0:J

    iput p2, p0, Lx5/f;->e0:I

    iput p2, p0, Lx5/f;->f0:I

    return-void
.end method


# virtual methods
.method public final A(I)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->getFormatHolder()Lc5/p0;

    move-result-object v0

    iget-object v1, p0, Lx5/f;->e:Lf5/g;

    invoke-virtual {v1}, Lf5/g;->f()V

    const/4 v2, 0x4

    or-int/2addr p1, v2

    invoke-virtual {p0, v0, v1, p1}, Lcom/google/android/exoplayer2/a;->readSource(Lc5/p0;Lf5/g;I)I

    move-result p1

    const/4 v3, -0x5

    const/4 v4, 0x1

    if-ne p1, v3, :cond_17

    invoke-virtual {p0, v0}, Lx5/f;->v(Lc5/p0;)Lf5/h;

    return v4

    :cond_17
    const/4 v0, -0x4

    if-ne p1, v0, :cond_25

    invoke-virtual {v1, v2}, Lf5/a;->g(I)Z

    move-result p1

    if-eqz p1, :cond_25

    iput-boolean v4, p0, Lx5/f;->l0:Z

    invoke-virtual {p0}, Lx5/f;->processEndOfStream()V

    :cond_25
    const/4 p1, 0x0

    return p1
.end method

.method public final B()V
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lx5/f;->z:Lx5/c;

    if-eqz v1, :cond_17

    invoke-interface {v1}, Lx5/c;->release()V

    iget-object v1, p0, Lx5/f;->q0:Lf5/e;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, Lx5/f;->G:Lx5/e;

    iget-object v1, v1, Lx5/e;->a:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lx5/f;->u(Ljava/lang/String;)V
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_15

    goto :goto_17

    :catchall_15
    move-exception v1

    goto :goto_35

    :cond_17
    :goto_17
    iput-object v0, p0, Lx5/f;->z:Lx5/c;

    :try_start_19
    iget-object v1, p0, Lx5/f;->s:Landroid/media/MediaCrypto;

    if-eqz v1, :cond_23

    invoke-virtual {v1}, Landroid/media/MediaCrypto;->release()V
    :try_end_20
    .catchall {:try_start_19 .. :try_end_20} :catchall_21

    goto :goto_23

    :catchall_21
    move-exception v1

    goto :goto_2c

    :cond_23
    :goto_23
    iput-object v0, p0, Lx5/f;->s:Landroid/media/MediaCrypto;

    invoke-virtual {p0, v0}, Lx5/f;->F(Lcom/google/android/exoplayer2/drm/c;)V

    invoke-virtual {p0}, Lx5/f;->E()V

    return-void

    :goto_2c
    iput-object v0, p0, Lx5/f;->s:Landroid/media/MediaCrypto;

    invoke-virtual {p0, v0}, Lx5/f;->F(Lcom/google/android/exoplayer2/drm/c;)V

    invoke-virtual {p0}, Lx5/f;->E()V

    throw v1

    :goto_35
    iput-object v0, p0, Lx5/f;->z:Lx5/c;

    :try_start_37
    iget-object v2, p0, Lx5/f;->s:Landroid/media/MediaCrypto;

    if-eqz v2, :cond_41

    invoke-virtual {v2}, Landroid/media/MediaCrypto;->release()V
    :try_end_3e
    .catchall {:try_start_37 .. :try_end_3e} :catchall_3f

    goto :goto_41

    :catchall_3f
    move-exception v1

    goto :goto_4a

    :cond_41
    :goto_41
    iput-object v0, p0, Lx5/f;->s:Landroid/media/MediaCrypto;

    invoke-virtual {p0, v0}, Lx5/f;->F(Lcom/google/android/exoplayer2/drm/c;)V

    invoke-virtual {p0}, Lx5/f;->E()V

    throw v1

    :goto_4a
    iput-object v0, p0, Lx5/f;->s:Landroid/media/MediaCrypto;

    invoke-virtual {p0, v0}, Lx5/f;->F(Lcom/google/android/exoplayer2/drm/c;)V

    invoke-virtual {p0}, Lx5/f;->E()V

    throw v1
.end method

.method public C()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    return-void
.end method

.method public D()V
    .registers 6

    const/4 v0, -0x1

    iput v0, p0, Lx5/f;->U:I

    iget-object v1, p0, Lx5/f;->f:Lf5/g;

    const/4 v2, 0x0

    iput-object v2, v1, Lf5/g;->c:Ljava/nio/ByteBuffer;

    iput v0, p0, Lx5/f;->V:I

    iput-object v2, p0, Lx5/f;->W:Ljava/nio/ByteBuffer;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lx5/f;->T:J

    const/4 v2, 0x0

    iput-boolean v2, p0, Lx5/f;->h0:Z

    iput-boolean v2, p0, Lx5/f;->g0:Z

    iput-boolean v2, p0, Lx5/f;->P:Z

    iput-boolean v2, p0, Lx5/f;->Q:Z

    iput-boolean v2, p0, Lx5/f;->X:Z

    iput-boolean v2, p0, Lx5/f;->Y:Z

    iget-object v3, p0, Lx5/f;->j:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    iput-wide v0, p0, Lx5/f;->j0:J

    iput-wide v0, p0, Lx5/f;->k0:J

    iget-object v0, p0, Lx5/f;->S:Lx5/b;

    if-eqz v0, :cond_35

    const-wide/16 v3, 0x0

    iput-wide v3, v0, Lx5/b;->a:J

    iput-wide v3, v0, Lx5/b;->b:J

    iput-boolean v2, v0, Lx5/b;->c:Z

    :cond_35
    iput v2, p0, Lx5/f;->e0:I

    iput v2, p0, Lx5/f;->f0:I

    iget-boolean v0, p0, Lx5/f;->c0:Z

    iput v0, p0, Lx5/f;->d0:I

    return-void
.end method

.method public final E()V
    .registers 4

    invoke-virtual {p0}, Lx5/f;->D()V

    const/4 v0, 0x0

    iput-object v0, p0, Lx5/f;->p0:Lc5/m;

    iput-object v0, p0, Lx5/f;->S:Lx5/b;

    iput-object v0, p0, Lx5/f;->E:Ljava/util/ArrayDeque;

    iput-object v0, p0, Lx5/f;->G:Lx5/e;

    iput-object v0, p0, Lx5/f;->A:Lcom/google/android/exoplayer2/Format;

    iput-object v0, p0, Lx5/f;->B:Landroid/media/MediaFormat;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lx5/f;->C:Z

    iput-boolean v1, p0, Lx5/f;->i0:Z

    const/high16 v2, -0x40800000    # -1.0f

    iput v2, p0, Lx5/f;->D:F

    iput v1, p0, Lx5/f;->H:I

    iput-boolean v1, p0, Lx5/f;->I:Z

    iput-boolean v1, p0, Lx5/f;->J:Z

    iput-boolean v1, p0, Lx5/f;->K:Z

    iput-boolean v1, p0, Lx5/f;->L:Z

    iput-boolean v1, p0, Lx5/f;->M:Z

    iput-boolean v1, p0, Lx5/f;->N:Z

    iput-boolean v1, p0, Lx5/f;->O:Z

    iput-boolean v1, p0, Lx5/f;->R:Z

    iput-boolean v1, p0, Lx5/f;->c0:Z

    iput v1, p0, Lx5/f;->d0:I

    iput-boolean v1, p0, Lx5/f;->t:Z

    iput-boolean v1, p0, Lx5/f;->u:Z

    iput-object v0, p0, Lx5/f;->v:Lh5/a;

    return-void
.end method

.method public final F(Lcom/google/android/exoplayer2/drm/c;)V
    .registers 3

    iget-object v0, p0, Lx5/f;->q:Lcom/google/android/exoplayer2/drm/c;

    invoke-static {v0, p1}, Landroidx/appcompat/widget/x;->h(Lcom/google/android/exoplayer2/drm/c;Lcom/google/android/exoplayer2/drm/c;)V

    iput-object p1, p0, Lx5/f;->q:Lcom/google/android/exoplayer2/drm/c;

    return-void
.end method

.method public G(Lx5/e;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public H(Lcom/google/android/exoplayer2/Format;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public abstract I(La9/b;Lcom/google/android/exoplayer2/Format;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lx5/i$b;
        }
    .end annotation
.end method

.method public final J(Lcom/google/android/exoplayer2/Format;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    sget p1, Ld7/j0;->a:I

    const/16 v0, 0x17

    const/4 v1, 0x1

    if-ge p1, v0, :cond_8

    goto :goto_5b

    :cond_8
    iget-object p1, p0, Lx5/f;->z:Lx5/c;

    if-eqz p1, :cond_5b

    iget p1, p0, Lx5/f;->f0:I

    const/4 v0, 0x3

    if-eq p1, v0, :cond_5b

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->getState()I

    move-result p1

    if-nez p1, :cond_18

    goto :goto_5b

    :cond_18
    iget p1, p0, Lx5/f;->y:F

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->getStreamFormats()[Lcom/google/android/exoplayer2/Format;

    move-result-object v2

    invoke-virtual {p0, p1, v2}, Lx5/f;->k(F[Lcom/google/android/exoplayer2/Format;)F

    move-result p1

    iget v2, p0, Lx5/f;->D:F

    cmpl-float v3, v2, p1

    if-nez v3, :cond_29

    goto :goto_5b

    :cond_29
    const/high16 v3, -0x40800000    # -1.0f

    cmpl-float v4, p1, v3

    if-nez v4, :cond_40

    iget-boolean p1, p0, Lx5/f;->g0:Z

    if-eqz p1, :cond_38

    iput v1, p0, Lx5/f;->e0:I

    iput v0, p0, Lx5/f;->f0:I

    goto :goto_3e

    :cond_38
    invoke-virtual {p0}, Lx5/f;->B()V

    invoke-virtual {p0}, Lx5/f;->q()V

    :goto_3e
    const/4 p1, 0x0

    return p1

    :cond_40
    cmpl-float v0, v2, v3

    if-nez v0, :cond_4a

    iget v0, p0, Lx5/f;->d:F

    cmpl-float v0, p1, v0

    if-lez v0, :cond_5b

    :cond_4a
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v2, "operating-rate"

    invoke-virtual {v0, v2, p1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    iget-object v2, p0, Lx5/f;->z:Lx5/c;

    invoke-interface {v2, v0}, Lx5/c;->g(Landroid/os/Bundle;)V

    iput p1, p0, Lx5/f;->D:F

    :cond_5b
    :goto_5b
    return v1
.end method

.method public final K()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lx5/f;->s:Landroid/media/MediaCrypto;

    iget-object v1, p0, Lx5/f;->r:Lcom/google/android/exoplayer2/drm/c;

    invoke-virtual {p0, v1}, Lx5/f;->m(Lcom/google/android/exoplayer2/drm/c;)Lh5/j;

    move-result-object v1

    iget-object v1, v1, Lh5/j;->b:[B

    invoke-virtual {v0, v1}, Landroid/media/MediaCrypto;->setMediaDrmSession([B)V
    :try_end_d
    .catch Landroid/media/MediaCryptoException; {:try_start_0 .. :try_end_d} :catch_18

    iget-object v0, p0, Lx5/f;->r:Lcom/google/android/exoplayer2/drm/c;

    invoke-virtual {p0, v0}, Lx5/f;->F(Lcom/google/android/exoplayer2/drm/c;)V

    const/4 v0, 0x0

    iput v0, p0, Lx5/f;->e0:I

    iput v0, p0, Lx5/f;->f0:I

    return-void

    :catch_18
    move-exception v0

    iget-object v1, p0, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    const/16 v2, 0x1776

    invoke-virtual {p0, v0, v1, v2}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;I)Lc5/m;

    move-result-object v0

    throw v0
.end method

.method public final L(J)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-object v0, p0, Lx5/f;->i:Ld7/f0;

    invoke-virtual {v0, p1, p2}, Ld7/f0;->e(J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/exoplayer2/Format;

    if-nez p1, :cond_22

    iget-boolean p2, p0, Lx5/f;->C:Z

    if-eqz p2, :cond_22

    iget-object p2, p0, Lx5/f;->i:Ld7/f0;

    monitor-enter p2

    :try_start_11
    iget p1, p2, Ld7/f0;->d:I

    if-nez p1, :cond_17

    const/4 p1, 0x0

    goto :goto_1b

    :cond_17
    invoke-virtual {p2}, Ld7/f0;->f()Ljava/lang/Object;

    move-result-object p1
    :try_end_1b
    .catchall {:try_start_11 .. :try_end_1b} :catchall_1f

    :goto_1b
    monitor-exit p2

    check-cast p1, Lcom/google/android/exoplayer2/Format;

    goto :goto_22

    :catchall_1f
    move-exception p1

    :try_start_20
    monitor-exit p2
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_1f

    throw p1

    :cond_22
    :goto_22
    if-eqz p1, :cond_27

    iput-object p1, p0, Lx5/f;->p:Lcom/google/android/exoplayer2/Format;

    goto :goto_2f

    :cond_27
    iget-boolean p1, p0, Lx5/f;->C:Z

    if-eqz p1, :cond_39

    iget-object p1, p0, Lx5/f;->p:Lcom/google/android/exoplayer2/Format;

    if-eqz p1, :cond_39

    :goto_2f
    iget-object p1, p0, Lx5/f;->p:Lcom/google/android/exoplayer2/Format;

    iget-object p2, p0, Lx5/f;->B:Landroid/media/MediaFormat;

    invoke-virtual {p0, p1, p2}, Lx5/f;->w(Lcom/google/android/exoplayer2/Format;Landroid/media/MediaFormat;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lx5/f;->C:Z

    :cond_39
    return-void
.end method

.method public final a(JJ)Z
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-boolean v1, v0, Lx5/f;->m0:Z

    const/4 v15, 0x1

    xor-int/2addr v1, v15

    invoke-static {v1}, Ld7/a;->d(Z)V

    iget-object v1, v0, Lx5/f;->h:Lx5/a;

    iget v9, v1, Lx5/a;->j:I

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-lez v9, :cond_3c

    iget-object v6, v1, Lf5/g;->c:Ljava/nio/ByteBuffer;

    iget v7, v0, Lx5/f;->V:I

    iget-wide v10, v1, Lf5/g;->e:J

    const/high16 v4, -0x80000000

    invoke-virtual {v1, v4}, Lf5/a;->g(I)Z

    move-result v12

    invoke-virtual {v1, v2}, Lf5/a;->g(I)Z

    move-result v13

    iget-object v14, v0, Lx5/f;->p:Lcom/google/android/exoplayer2/Format;

    const/4 v5, 0x0

    const/4 v8, 0x0

    move-wide/from16 v3, p3

    move-object v15, v1

    move-wide/from16 v1, p1

    invoke-virtual/range {v0 .. v14}, Lx5/f;->z(JJLx5/c;Ljava/nio/ByteBuffer;IIIJZZLcom/google/android/exoplayer2/Format;)Z

    move-result v1

    if-eqz v1, :cond_39

    iget-wide v1, v15, Lx5/a;->i:J

    invoke-virtual {v0, v1, v2}, Lx5/f;->x(J)V

    invoke-virtual {v15}, Lx5/a;->f()V

    goto :goto_3d

    :cond_39
    const/4 v1, 0x0

    goto/16 :goto_dd

    :cond_3c
    move-object v15, v1

    :goto_3d
    iget-boolean v1, v0, Lx5/f;->l0:Z

    if-eqz v1, :cond_46

    const/4 v1, 0x1

    iput-boolean v1, v0, Lx5/f;->m0:Z

    const/4 v1, 0x0

    return v1

    :cond_46
    const/4 v1, 0x0

    iget-boolean v2, v0, Lx5/f;->a0:Z

    iget-object v3, v0, Lx5/f;->g:Lf5/g;

    if-eqz v2, :cond_56

    invoke-virtual {v15, v3}, Lx5/a;->k(Lf5/g;)Z

    move-result v2

    invoke-static {v2}, Ld7/a;->d(Z)V

    iput-boolean v1, v0, Lx5/f;->a0:Z

    :cond_56
    iget-boolean v2, v0, Lx5/f;->b0:Z

    if-eqz v2, :cond_71

    iget v2, v15, Lx5/a;->j:I

    if-lez v2, :cond_61

    const/16 v16, 0x1

    return v16

    :cond_61
    const/16 v16, 0x1

    invoke-virtual {v0}, Lx5/f;->d()V

    iput-boolean v1, v0, Lx5/f;->b0:Z

    invoke-virtual {v0}, Lx5/f;->q()V

    iget-boolean v2, v0, Lx5/f;->Z:Z

    if-nez v2, :cond_73

    goto/16 :goto_dd

    :cond_71
    const/16 v16, 0x1

    :cond_73
    iget-boolean v2, v0, Lx5/f;->l0:Z

    xor-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ld7/a;->d(Z)V

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/a;->getFormatHolder()Lc5/p0;

    move-result-object v2

    invoke-virtual {v3}, Lf5/g;->f()V

    :cond_81
    invoke-virtual {v3}, Lf5/g;->f()V

    invoke-virtual {v0, v2, v3, v1}, Lcom/google/android/exoplayer2/a;->readSource(Lc5/p0;Lf5/g;I)I

    move-result v4

    const/4 v5, -0x5

    if-eq v4, v5, :cond_c1

    const/4 v5, -0x4

    if-eq v4, v5, :cond_98

    const/4 v2, -0x3

    if-ne v4, v2, :cond_92

    goto :goto_c4

    :cond_92
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :cond_98
    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Lf5/a;->g(I)Z

    move-result v5

    if-eqz v5, :cond_a3

    const/4 v5, 0x1

    iput-boolean v5, v0, Lx5/f;->l0:Z

    goto :goto_c4

    :cond_a3
    iget-boolean v5, v0, Lx5/f;->n0:Z

    if-eqz v5, :cond_b4

    iget-object v5, v0, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v5, v0, Lx5/f;->p:Lcom/google/android/exoplayer2/Format;

    const/4 v6, 0x0

    invoke-virtual {v0, v5, v6}, Lx5/f;->w(Lcom/google/android/exoplayer2/Format;Landroid/media/MediaFormat;)V

    iput-boolean v1, v0, Lx5/f;->n0:Z

    :cond_b4
    invoke-virtual {v3}, Lf5/g;->j()V

    invoke-virtual {v15, v3}, Lx5/a;->k(Lf5/g;)Z

    move-result v5

    if-nez v5, :cond_81

    const/4 v5, 0x1

    iput-boolean v5, v0, Lx5/f;->a0:Z

    goto :goto_c4

    :cond_c1
    invoke-virtual {v0, v2}, Lx5/f;->v(Lc5/p0;)Lf5/h;

    :goto_c4
    iget v2, v15, Lx5/a;->j:I

    if-lez v2, :cond_cb

    invoke-virtual {v15}, Lf5/g;->j()V

    :cond_cb
    iget v2, v15, Lx5/a;->j:I

    if-lez v2, :cond_d2

    const/16 v16, 0x1

    return v16

    :cond_d2
    const/16 v16, 0x1

    iget-boolean v2, v0, Lx5/f;->l0:Z

    if-nez v2, :cond_de

    iget-boolean v2, v0, Lx5/f;->b0:Z

    if-eqz v2, :cond_dd

    goto :goto_de

    :cond_dd
    :goto_dd
    return v1

    :cond_de
    :goto_de
    return v16
.end method

.method public abstract b(Lx5/e;Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;)Lf5/h;
.end method

.method public c(Ljava/lang/IllegalStateException;Lx5/e;)Lx5/d;
    .registers 4

    new-instance v0, Lx5/d;

    invoke-direct {v0, p1, p2}, Lx5/d;-><init>(Ljava/lang/IllegalStateException;Lx5/e;)V

    return-object v0
.end method

.method public final d()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lx5/f;->b0:Z

    iget-object v1, p0, Lx5/f;->h:Lx5/a;

    invoke-virtual {v1}, Lx5/a;->f()V

    iget-object v1, p0, Lx5/f;->g:Lf5/g;

    invoke-virtual {v1}, Lf5/g;->f()V

    iput-boolean v0, p0, Lx5/f;->a0:Z

    iput-boolean v0, p0, Lx5/f;->Z:Z

    return-void
.end method

.method public final e()Z
    .registers 3
    .annotation build Landroid/annotation/TargetApi;
        value = 0x17
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-boolean v0, p0, Lx5/f;->g0:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_19

    iput v1, p0, Lx5/f;->e0:I

    iget-boolean v0, p0, Lx5/f;->J:Z

    if-nez v0, :cond_14

    iget-boolean v0, p0, Lx5/f;->L:Z

    if-eqz v0, :cond_10

    goto :goto_14

    :cond_10
    const/4 v0, 0x2

    iput v0, p0, Lx5/f;->f0:I

    return v1

    :cond_14
    :goto_14
    const/4 v0, 0x3

    iput v0, p0, Lx5/f;->f0:I

    const/4 v0, 0x0

    return v0

    :cond_19
    invoke-virtual {p0}, Lx5/f;->K()V

    return v1
.end method

.method public final f(JJ)Z
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    move-object/from16 v0, p0

    iget v1, v0, Lx5/f;->V:I

    const/4 v15, 0x1

    const/4 v2, 0x0

    iget-object v3, v0, Lx5/f;->k:Landroid/media/MediaCodec$BufferInfo;

    if-ltz v1, :cond_c

    goto/16 :goto_fd

    :cond_c
    iget-boolean v1, v0, Lx5/f;->M:Z

    if-eqz v1, :cond_2a

    iget-boolean v1, v0, Lx5/f;->h0:Z

    if-eqz v1, :cond_2a

    :try_start_14
    iget-object v1, v0, Lx5/f;->z:Lx5/c;

    invoke-interface {v1, v3}, Lx5/c;->k(Landroid/media/MediaCodec$BufferInfo;)I

    move-result v1
    :try_end_1a
    .catch Ljava/lang/IllegalStateException; {:try_start_14 .. :try_end_1a} :catch_1b

    goto :goto_30

    :catch_1b
    nop

    invoke-virtual {v0}, Lx5/f;->processEndOfStream()V

    iget-boolean v1, v0, Lx5/f;->m0:Z

    if-eqz v1, :cond_26

    invoke-virtual {v0}, Lx5/f;->B()V

    :cond_26
    const/16 v16, 0x0

    goto/16 :goto_16e

    :cond_2a
    iget-object v1, v0, Lx5/f;->z:Lx5/c;

    invoke-interface {v1, v3}, Lx5/c;->k(Landroid/media/MediaCodec$BufferInfo;)I

    move-result v1

    :goto_30
    if-gez v1, :cond_75

    const/4 v3, -0x2

    if-ne v1, v3, :cond_64

    iput-boolean v15, v0, Lx5/f;->i0:Z

    iget-object v1, v0, Lx5/f;->z:Lx5/c;

    invoke-interface {v1}, Lx5/c;->a()Landroid/media/MediaFormat;

    move-result-object v1

    iget v2, v0, Lx5/f;->H:I

    if-eqz v2, :cond_56

    const-string v2, "width"

    invoke-virtual {v1, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    const/16 v3, 0x20

    if-ne v2, v3, :cond_56

    const-string v2, "height"

    invoke-virtual {v1, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    if-ne v2, v3, :cond_56

    iput-boolean v15, v0, Lx5/f;->Q:Z

    return v15

    :cond_56
    iget-boolean v2, v0, Lx5/f;->O:Z

    if-eqz v2, :cond_5f

    const-string v2, "channel-count"

    invoke-virtual {v1, v2, v15}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    :cond_5f
    iput-object v1, v0, Lx5/f;->B:Landroid/media/MediaFormat;

    iput-boolean v15, v0, Lx5/f;->C:Z

    return v15

    :cond_64
    iget-boolean v1, v0, Lx5/f;->R:Z

    if-eqz v1, :cond_26

    iget-boolean v1, v0, Lx5/f;->l0:Z

    if-nez v1, :cond_71

    iget v1, v0, Lx5/f;->e0:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_26

    :cond_71
    invoke-virtual {v0}, Lx5/f;->processEndOfStream()V

    return v2

    :cond_75
    iget-boolean v4, v0, Lx5/f;->Q:Z

    if-eqz v4, :cond_81

    iput-boolean v2, v0, Lx5/f;->Q:Z

    iget-object v3, v0, Lx5/f;->z:Lx5/c;

    invoke-interface {v3, v1, v2}, Lx5/c;->l(IZ)V

    return v15

    :cond_81
    iget v4, v3, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-nez v4, :cond_8f

    iget v4, v3, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v4, v4, 0x4

    if-eqz v4, :cond_8f

    invoke-virtual {v0}, Lx5/f;->processEndOfStream()V

    return v2

    :cond_8f
    iput v1, v0, Lx5/f;->V:I

    iget-object v4, v0, Lx5/f;->z:Lx5/c;

    invoke-interface {v4, v1}, Lx5/c;->m(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, v0, Lx5/f;->W:Ljava/nio/ByteBuffer;

    if-eqz v1, :cond_aa

    iget v4, v3, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v1, v0, Lx5/f;->W:Ljava/nio/ByteBuffer;

    iget v4, v3, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v5, v3, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v4, v5

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    :cond_aa
    iget-boolean v1, v0, Lx5/f;->N:Z

    if-eqz v1, :cond_c9

    iget-wide v4, v3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    if-nez v1, :cond_c9

    iget v1, v3, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_c9

    iget-wide v4, v0, Lx5/f;->j0:J

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v4, v6

    if-eqz v1, :cond_c9

    iput-wide v4, v3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    :cond_c9
    iget-wide v4, v3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-object v1, v0, Lx5/f;->j:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x0

    :goto_d2
    if-ge v7, v6, :cond_ea

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    cmp-long v10, v8, v4

    if-nez v10, :cond_e7

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    const/4 v1, 0x1

    goto :goto_eb

    :cond_e7
    add-int/lit8 v7, v7, 0x1

    goto :goto_d2

    :cond_ea
    const/4 v1, 0x0

    :goto_eb
    iput-boolean v1, v0, Lx5/f;->X:Z

    iget-wide v4, v0, Lx5/f;->k0:J

    iget-wide v6, v3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    cmp-long v1, v4, v6

    if-nez v1, :cond_f7

    const/4 v1, 0x1

    goto :goto_f8

    :cond_f7
    const/4 v1, 0x0

    :goto_f8
    iput-boolean v1, v0, Lx5/f;->Y:Z

    invoke-virtual {v0, v6, v7}, Lx5/f;->L(J)V

    :goto_fd
    iget-boolean v1, v0, Lx5/f;->M:Z

    if-eqz v1, :cond_134

    iget-boolean v1, v0, Lx5/f;->h0:Z

    if-eqz v1, :cond_134

    :try_start_105
    iget-object v5, v0, Lx5/f;->z:Lx5/c;

    iget-object v6, v0, Lx5/f;->W:Ljava/nio/ByteBuffer;

    iget v7, v0, Lx5/f;->V:I

    iget v8, v3, Landroid/media/MediaCodec$BufferInfo;->flags:I

    iget-wide v10, v3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-boolean v12, v0, Lx5/f;->X:Z

    iget-boolean v13, v0, Lx5/f;->Y:Z

    iget-object v14, v0, Lx5/f;->p:Lcom/google/android/exoplayer2/Format;
    :try_end_115
    .catch Ljava/lang/IllegalStateException; {:try_start_105 .. :try_end_115} :catch_126

    const/4 v9, 0x1

    move-wide/from16 v1, p1

    move-object v15, v3

    const/16 v16, 0x0

    const/16 v17, 0x1

    move-wide/from16 v3, p3

    :try_start_11f
    invoke-virtual/range {v0 .. v14}, Lx5/f;->z(JJLx5/c;Ljava/nio/ByteBuffer;IIIJZZLcom/google/android/exoplayer2/Format;)Z

    move-result v1
    :try_end_123
    .catch Ljava/lang/IllegalStateException; {:try_start_11f .. :try_end_123} :catch_124

    goto :goto_152

    :catch_124
    :goto_124
    nop

    goto :goto_129

    :catch_126
    const/16 v16, 0x0

    goto :goto_124

    :goto_129
    invoke-virtual {v0}, Lx5/f;->processEndOfStream()V

    iget-boolean v1, v0, Lx5/f;->m0:Z

    if-eqz v1, :cond_16e

    invoke-virtual {v0}, Lx5/f;->B()V

    goto :goto_16e

    :cond_134
    move-object v15, v3

    const/16 v16, 0x0

    const/16 v17, 0x1

    iget-object v5, v0, Lx5/f;->z:Lx5/c;

    iget-object v6, v0, Lx5/f;->W:Ljava/nio/ByteBuffer;

    iget v7, v0, Lx5/f;->V:I

    iget v8, v15, Landroid/media/MediaCodec$BufferInfo;->flags:I

    iget-wide v10, v15, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-boolean v12, v0, Lx5/f;->X:Z

    iget-boolean v13, v0, Lx5/f;->Y:Z

    iget-object v14, v0, Lx5/f;->p:Lcom/google/android/exoplayer2/Format;

    const/4 v9, 0x1

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    invoke-virtual/range {v0 .. v14}, Lx5/f;->z(JJLx5/c;Ljava/nio/ByteBuffer;IIIJZZLcom/google/android/exoplayer2/Format;)Z

    move-result v1

    :goto_152
    if-eqz v1, :cond_16e

    iget-wide v1, v15, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v0, v1, v2}, Lx5/f;->x(J)V

    iget v1, v15, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_161

    const/4 v2, 0x1

    goto :goto_162

    :cond_161
    const/4 v2, 0x0

    :goto_162
    const/4 v1, -0x1

    iput v1, v0, Lx5/f;->V:I

    const/4 v1, 0x0

    iput-object v1, v0, Lx5/f;->W:Ljava/nio/ByteBuffer;

    if-nez v2, :cond_16b

    return v17

    :cond_16b
    invoke-virtual {v0}, Lx5/f;->processEndOfStream()V

    :cond_16e
    :goto_16e
    return v16
.end method

.method public final feedInputBuffer()Z
    .registers 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    move-object/from16 v1, p0

    iget-object v0, v1, Lx5/f;->z:Lx5/c;

    const/4 v2, 0x0

    if-eqz v0, :cond_2b3

    iget v3, v1, Lx5/f;->e0:I

    const/4 v4, 0x2

    if-eq v3, v4, :cond_2b3

    iget-boolean v3, v1, Lx5/f;->l0:Z

    if-eqz v3, :cond_12

    goto/16 :goto_2b3

    :cond_12
    iget v3, v1, Lx5/f;->U:I

    iget-object v5, v1, Lx5/f;->f:Lf5/g;

    if-gez v3, :cond_2d

    invoke-interface {v0}, Lx5/c;->j()I

    move-result v0

    iput v0, v1, Lx5/f;->U:I

    if-gez v0, :cond_22

    goto/16 :goto_2b3

    :cond_22
    iget-object v3, v1, Lx5/f;->z:Lx5/c;

    invoke-interface {v3, v0}, Lx5/c;->c(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, v5, Lf5/g;->c:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Lf5/g;->f()V

    :cond_2d
    iget v0, v1, Lx5/f;->e0:I

    const/4 v3, 0x0

    const/4 v6, -0x1

    const/4 v7, 0x1

    if-ne v0, v7, :cond_4d

    iget-boolean v0, v1, Lx5/f;->R:Z

    if-eqz v0, :cond_39

    goto :goto_4a

    :cond_39
    iput-boolean v7, v1, Lx5/f;->h0:Z

    iget-object v8, v1, Lx5/f;->z:Lx5/c;

    iget v11, v1, Lx5/f;->U:I

    const-wide/16 v9, 0x0

    const/4 v13, 0x4

    const/4 v12, 0x0

    invoke-interface/range {v8 .. v13}, Lx5/c;->h(JIII)V

    iput v6, v1, Lx5/f;->U:I

    iput-object v3, v5, Lf5/g;->c:Ljava/nio/ByteBuffer;

    :goto_4a
    iput v4, v1, Lx5/f;->e0:I

    return v2

    :cond_4d
    iget-boolean v0, v1, Lx5/f;->P:Z

    if-eqz v0, :cond_6d

    iput-boolean v2, v1, Lx5/f;->P:Z

    iget-object v0, v5, Lf5/g;->c:Ljava/nio/ByteBuffer;

    sget-object v2, Lx5/f;->u0:[B

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    iget-object v8, v1, Lx5/f;->z:Lx5/c;

    iget v11, v1, Lx5/f;->U:I

    const-wide/16 v9, 0x0

    const/4 v13, 0x0

    const/16 v12, 0x26

    invoke-interface/range {v8 .. v13}, Lx5/c;->h(JIII)V

    iput v6, v1, Lx5/f;->U:I

    iput-object v3, v5, Lf5/g;->c:Ljava/nio/ByteBuffer;

    iput-boolean v7, v1, Lx5/f;->g0:Z

    return v7

    :cond_6d
    iget v0, v1, Lx5/f;->d0:I

    if-ne v0, v7, :cond_90

    const/4 v0, 0x0

    :goto_72
    iget-object v8, v1, Lx5/f;->A:Lcom/google/android/exoplayer2/Format;

    iget-object v8, v8, Lcom/google/android/exoplayer2/Format;->n:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v0, v8, :cond_8e

    iget-object v8, v1, Lx5/f;->A:Lcom/google/android/exoplayer2/Format;

    iget-object v8, v8, Lcom/google/android/exoplayer2/Format;->n:Ljava/util/List;

    invoke-interface {v8, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    iget-object v9, v5, Lf5/g;->c:Ljava/nio/ByteBuffer;

    invoke-virtual {v9, v8}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_72

    :cond_8e
    iput v4, v1, Lx5/f;->d0:I

    :cond_90
    iget-object v0, v5, Lf5/g;->c:Ljava/nio/ByteBuffer;

    iget-object v8, v5, Lf5/g;->b:Lf5/c;

    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v0

    invoke-virtual {v1}, Lcom/google/android/exoplayer2/a;->getFormatHolder()Lc5/p0;

    move-result-object v9

    :try_start_9c
    invoke-virtual {v1, v9, v5, v2}, Lcom/google/android/exoplayer2/a;->readSource(Lc5/p0;Lf5/g;I)I

    move-result v10
    :try_end_a0
    .catch Lf5/g$a; {:try_start_9c .. :try_end_a0} :catch_2a6

    invoke-virtual {v1}, Lcom/google/android/exoplayer2/a;->hasReadStreamToEnd()Z

    move-result v11

    if-eqz v11, :cond_aa

    iget-wide v11, v1, Lx5/f;->j0:J

    iput-wide v11, v1, Lx5/f;->k0:J

    :cond_aa
    const/4 v11, -0x3

    if-ne v10, v11, :cond_af

    goto/16 :goto_2b3

    :cond_af
    const/4 v11, -0x5

    if-ne v10, v11, :cond_bf

    iget v0, v1, Lx5/f;->d0:I

    if-ne v0, v4, :cond_bb

    invoke-virtual {v5}, Lf5/g;->f()V

    iput v7, v1, Lx5/f;->d0:I

    :cond_bb
    invoke-virtual {v1, v9}, Lx5/f;->v(Lc5/p0;)Lf5/h;

    return v7

    :cond_bf
    const/4 v9, 0x4

    invoke-virtual {v5, v9}, Lf5/a;->g(I)Z

    move-result v10

    if-eqz v10, :cond_101

    iget v0, v1, Lx5/f;->d0:I

    if-ne v0, v4, :cond_cf

    invoke-virtual {v5}, Lf5/g;->f()V

    iput v7, v1, Lx5/f;->d0:I

    :cond_cf
    iput-boolean v7, v1, Lx5/f;->l0:Z

    iget-boolean v0, v1, Lx5/f;->g0:Z

    if-nez v0, :cond_d9

    invoke-virtual {v1}, Lx5/f;->processEndOfStream()V

    return v2

    :cond_d9
    :try_start_d9
    iget-boolean v0, v1, Lx5/f;->R:Z

    if-eqz v0, :cond_df

    goto/16 :goto_2b3

    :cond_df
    iput-boolean v7, v1, Lx5/f;->h0:Z

    iget-object v8, v1, Lx5/f;->z:Lx5/c;

    iget v11, v1, Lx5/f;->U:I

    const-wide/16 v9, 0x0

    const/4 v13, 0x4

    const/4 v12, 0x0

    invoke-interface/range {v8 .. v13}, Lx5/c;->h(JIII)V

    iput v6, v1, Lx5/f;->U:I

    iput-object v3, v5, Lf5/g;->c:Ljava/nio/ByteBuffer;
    :try_end_f0
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_d9 .. :try_end_f0} :catch_f1

    return v2

    :catch_f1
    move-exception v0

    iget-object v2, v1, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v0}, Landroid/media/MediaCodec$CryptoException;->getErrorCode()I

    move-result v3

    invoke-static {v3}, Lc5/f;->a(I)I

    move-result v3

    invoke-virtual {v1, v0, v2, v3}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;I)Lc5/m;

    move-result-object v0

    throw v0

    :cond_101
    iget-boolean v10, v1, Lx5/f;->g0:Z

    if-nez v10, :cond_115

    invoke-virtual {v5, v7}, Lf5/a;->g(I)Z

    move-result v10

    if-nez v10, :cond_115

    invoke-virtual {v5}, Lf5/g;->f()V

    iget v0, v1, Lx5/f;->d0:I

    if-ne v0, v4, :cond_1a1

    iput v7, v1, Lx5/f;->d0:I

    return v7

    :cond_115
    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v5, v4}, Lf5/a;->g(I)Z

    move-result v4

    if-eqz v4, :cond_136

    if-nez v0, :cond_123

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_136

    :cond_123
    iget-object v10, v8, Lf5/c;->c:[I

    if-nez v10, :cond_12f

    new-array v10, v7, [I

    iput-object v10, v8, Lf5/c;->c:[I

    iget-object v11, v8, Lf5/c;->h:Landroid/media/MediaCodec$CryptoInfo;

    iput-object v10, v11, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfClearData:[I

    :cond_12f
    iget-object v10, v8, Lf5/c;->c:[I

    aget v11, v10, v2

    add-int/2addr v11, v0

    aput v11, v10, v2

    :cond_136
    :goto_136
    iget-boolean v0, v1, Lx5/f;->u:Z

    if-eqz v0, :cond_151

    if-eqz v4, :cond_151

    iget-object v0, v1, Lx5/f;->v:Lh5/a;

    if-eqz v0, :cond_151

    :try_start_140
    iget-object v4, v5, Lf5/g;->c:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v4, v8}, Lh5/a;->b(Ljava/nio/ByteBuffer;Lf5/c;)V
    :try_end_145
    .catch Lh5/b; {:try_start_140 .. :try_end_145} :catch_147

    const/4 v4, 0x0

    goto :goto_151

    :catch_147
    move-exception v0

    iget-object v2, v1, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    const/16 v3, 0x1776

    invoke-virtual {v1, v0, v2, v3}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;I)Lc5/m;

    move-result-object v0

    throw v0

    :cond_151
    :goto_151
    iget-boolean v0, v1, Lx5/f;->I:Z

    if-eqz v0, :cond_1a4

    if-nez v4, :cond_1a4

    iget-object v0, v5, Lf5/g;->c:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_15f
    add-int/lit8 v13, v11, 0x1

    if-ge v13, v10, :cond_196

    invoke-virtual {v0, v11}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v14

    and-int/lit16 v14, v14, 0xff

    const/4 v15, 0x3

    if-ne v12, v15, :cond_18c

    if-ne v14, v7, :cond_190

    invoke-virtual {v0, v13}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v16

    const/16 v17, 0x3

    and-int/lit8 v15, v16, 0x1f

    const/4 v3, 0x7

    if-ne v15, v3, :cond_190

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v3

    add-int/lit8 v11, v11, -0x3

    invoke-virtual {v3, v11}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v3, v10}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    goto :goto_199

    :cond_18c
    if-nez v14, :cond_190

    add-int/lit8 v12, v12, 0x1

    :cond_190
    if-eqz v14, :cond_193

    const/4 v12, 0x0

    :cond_193
    move v11, v13

    const/4 v3, 0x0

    goto :goto_15f

    :cond_196
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    :goto_199
    iget-object v0, v5, Lf5/g;->c:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v0

    if-nez v0, :cond_1a2

    :cond_1a1
    return v7

    :cond_1a2
    iput-boolean v2, v1, Lx5/f;->I:Z

    :cond_1a4
    iget-wide v10, v5, Lf5/g;->e:J

    iget-object v0, v1, Lx5/f;->S:Lx5/b;

    if-eqz v0, :cond_22a

    iget-object v3, v1, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    iget-wide v12, v0, Lx5/b;->b:J

    const-wide/16 v14, 0x0

    cmp-long v17, v12, v14

    if-nez v17, :cond_1b6

    iput-wide v10, v0, Lx5/b;->a:J

    :cond_1b6
    iget-boolean v12, v0, Lx5/b;->c:Z

    const-wide/32 v17, 0xf4240

    const-wide/16 v19, 0x211

    if-eqz v12, :cond_1c0

    goto :goto_205

    :cond_1c0
    iget-object v10, v5, Lf5/g;->c:Ljava/nio/ByteBuffer;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_1c7
    if-ge v11, v9, :cond_1d5

    shl-int/lit8 v12, v12, 0x8

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v13

    and-int/lit16 v13, v13, 0xff

    or-int/2addr v12, v13

    add-int/lit8 v11, v11, 0x1

    goto :goto_1c7

    :cond_1d5
    invoke-static {v12}, Le5/x;->b(I)I

    move-result v9

    if-ne v9, v6, :cond_1ed

    iput-boolean v7, v0, Lx5/b;->c:Z

    iput-wide v14, v0, Lx5/b;->b:J

    iget-wide v9, v5, Lf5/g;->e:J

    iput-wide v9, v0, Lx5/b;->a:J

    const-string v0, "C2Mp3TimestampTracker"

    const-string v3, "MPEG audio header is invalid."

    invoke-static {v0, v3}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v10, v5, Lf5/g;->e:J

    goto :goto_205

    :cond_1ed
    iget v3, v3, Lcom/google/android/exoplayer2/Format;->z:I

    int-to-long v10, v3

    iget-wide v12, v0, Lx5/b;->a:J

    iget-wide v6, v0, Lx5/b;->b:J

    sub-long v6, v6, v19

    mul-long v6, v6, v17

    div-long/2addr v6, v10

    invoke-static {v14, v15, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    add-long v10, v6, v12

    iget-wide v6, v0, Lx5/b;->b:J

    int-to-long v12, v9

    add-long/2addr v6, v12

    iput-wide v6, v0, Lx5/b;->b:J

    :goto_205
    iget-wide v6, v1, Lx5/f;->j0:J

    iget-object v0, v1, Lx5/f;->S:Lx5/b;

    iget-object v9, v1, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v9, v9, Lcom/google/android/exoplayer2/Format;->z:I

    int-to-long v12, v9

    move v9, v4

    iget-wide v3, v0, Lx5/b;->a:J

    move-wide/from16 v21, v3

    iget-wide v2, v0, Lx5/b;->b:J

    sub-long v2, v2, v19

    mul-long v2, v2, v17

    div-long/2addr v2, v12

    invoke-static {v14, v15, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    add-long v2, v2, v21

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, v1, Lx5/f;->j0:J

    goto :goto_22b

    :cond_22a
    move v9, v4

    :goto_22b
    const/high16 v0, -0x80000000

    invoke-virtual {v5, v0}, Lf5/a;->g(I)Z

    move-result v0

    if-eqz v0, :cond_23c

    iget-object v0, v1, Lx5/f;->j:Ljava/util/ArrayList;

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_23c
    iget-boolean v0, v1, Lx5/f;->n0:Z

    if-eqz v0, :cond_24a

    iget-object v0, v1, Lx5/f;->i:Ld7/f0;

    iget-object v2, v1, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v0, v2, v10, v11}, Ld7/f0;->a(Ljava/lang/Object;J)V

    const/4 v2, 0x0

    iput-boolean v2, v1, Lx5/f;->n0:Z

    :cond_24a
    iget-wide v2, v1, Lx5/f;->j0:J

    invoke-static {v2, v3, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, v1, Lx5/f;->j0:J

    invoke-virtual {v5}, Lf5/g;->j()V

    const/high16 v0, 0x10000000

    invoke-virtual {v5, v0}, Lf5/a;->g(I)Z

    move-result v0

    if-eqz v0, :cond_260

    invoke-virtual {v1, v5}, Lx5/f;->o(Lf5/g;)V

    :cond_260
    invoke-virtual {v1, v5}, Lx5/f;->onQueueInputBuffer(Lf5/g;)V

    if-eqz v9, :cond_270

    :try_start_265
    iget-object v0, v1, Lx5/f;->z:Lx5/c;

    iget v2, v1, Lx5/f;->U:I

    invoke-interface {v0, v2, v8, v10, v11}, Lx5/c;->f(ILf5/c;J)V

    :goto_26c
    const/4 v0, -0x1

    goto :goto_286

    :catch_26e
    move-exception v0

    goto :goto_297

    :cond_270
    iget-object v0, v1, Lx5/f;->z:Lx5/c;

    iget v2, v1, Lx5/f;->U:I

    iget-object v3, v5, Lf5/g;->c:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/Buffer;->limit()I

    move-result v25

    const/16 v26, 0x0

    move-object/from16 v21, v0

    move/from16 v24, v2

    move-wide/from16 v22, v10

    invoke-interface/range {v21 .. v26}, Lx5/c;->h(JIII)V
    :try_end_285
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_265 .. :try_end_285} :catch_26e

    goto :goto_26c

    :goto_286
    iput v0, v1, Lx5/f;->U:I

    const/4 v0, 0x0

    iput-object v0, v5, Lf5/g;->c:Ljava/nio/ByteBuffer;

    const/4 v3, 0x1

    iput-boolean v3, v1, Lx5/f;->g0:Z

    const/4 v2, 0x0

    iput v2, v1, Lx5/f;->d0:I

    iget-object v0, v1, Lx5/f;->q0:Lf5/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return v3

    :goto_297
    iget-object v2, v1, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v0}, Landroid/media/MediaCodec$CryptoException;->getErrorCode()I

    move-result v3

    invoke-static {v3}, Lc5/f;->a(I)I

    move-result v3

    invoke-virtual {v1, v0, v2, v3}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;I)Lc5/m;

    move-result-object v0

    throw v0

    :catch_2a6
    move-exception v0

    invoke-virtual {v1, v0}, Lx5/f;->s(Ljava/lang/Exception;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lx5/f;->A(I)Z

    invoke-virtual {v1}, Lx5/f;->g()V

    const/4 v3, 0x1

    return v3

    :cond_2b3
    :goto_2b3
    return v2
.end method

.method public final g()V
    .registers 2

    :try_start_0
    iget-object v0, p0, Lx5/f;->z:Lx5/c;

    invoke-interface {v0}, Lx5/c;->flush()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_9

    invoke-virtual {p0}, Lx5/f;->D()V

    return-void

    :catchall_9
    move-exception v0

    invoke-virtual {p0}, Lx5/f;->D()V

    throw v0
.end method

.method public final h()Z
    .registers 4

    iget-object v0, p0, Lx5/f;->z:Lx5/c;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    iget v0, p0, Lx5/f;->f0:I

    const/4 v2, 0x3

    if-eq v0, v2, :cond_24

    iget-boolean v0, p0, Lx5/f;->J:Z

    if-nez v0, :cond_24

    iget-boolean v0, p0, Lx5/f;->K:Z

    if-eqz v0, :cond_17

    iget-boolean v0, p0, Lx5/f;->i0:Z

    if-eqz v0, :cond_24

    :cond_17
    iget-boolean v0, p0, Lx5/f;->L:Z

    if-eqz v0, :cond_20

    iget-boolean v0, p0, Lx5/f;->h0:Z

    if-eqz v0, :cond_20

    goto :goto_24

    :cond_20
    invoke-virtual {p0}, Lx5/f;->g()V

    return v1

    :cond_24
    :goto_24
    invoke-virtual {p0}, Lx5/f;->B()V

    const/4 v0, 0x1

    return v0
.end method

.method public final i(Z)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Lx5/e;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lx5/i$b;
        }
    .end annotation

    iget-object v0, p0, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    iget-object v1, p0, Lx5/f;->b:La9/b;

    invoke-virtual {p0, v1, v0, p1}, Lx5/f;->l(Lx5/g;Lcom/google/android/exoplayer2/Format;Z)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_42

    if-eqz p1, :cond_42

    iget-object p1, p0, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    const/4 v0, 0x0

    invoke-virtual {p0, v1, p1, v0}, Lx5/f;->l(Lx5/g;Lcom/google/android/exoplayer2/Format;Z)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_41

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Drm session requires secure decoder for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    iget-object v1, v1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", but no secure decoder available. Trying to proceed with "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaCodecRenderer"

    invoke-static {v1, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_41
    return-object p1

    :cond_42
    return-object v0
.end method

.method public isEnded()Z
    .registers 2

    iget-boolean v0, p0, Lx5/f;->m0:Z

    return v0
.end method

.method public isReady()Z
    .registers 6

    iget-object v0, p0, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    if-eqz v0, :cond_26

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->isSourceReady()Z

    move-result v0

    if-nez v0, :cond_24

    iget v0, p0, Lx5/f;->V:I

    if-ltz v0, :cond_f

    goto :goto_24

    :cond_f
    iget-wide v0, p0, Lx5/f;->T:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-eqz v4, :cond_26

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lx5/f;->T:J

    cmp-long v4, v0, v2

    if-gez v4, :cond_26

    :cond_24
    :goto_24
    const/4 v0, 0x1

    return v0

    :cond_26
    const/4 v0, 0x0

    return v0
.end method

.method public j()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public abstract k(F[Lcom/google/android/exoplayer2/Format;)F
.end method

.method public abstract l(Lx5/g;Lcom/google/android/exoplayer2/Format;Z)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lx5/g;",
            "Lcom/google/android/exoplayer2/Format;",
            "Z)",
            "Ljava/util/List<",
            "Lx5/e;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lx5/i$b;
        }
    .end annotation
.end method

.method public final m(Lcom/google/android/exoplayer2/drm/c;)Lh5/j;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    invoke-interface {p1}, Lcom/google/android/exoplayer2/drm/c;->e()Lh5/i;

    move-result-object p1

    if-eqz p1, :cond_27

    instance-of v0, p1, Lh5/j;

    if-eqz v0, :cond_b

    goto :goto_27

    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expecting FrameworkMediaCrypto but found: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    const/16 v1, 0x1771

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;I)Lc5/m;

    move-result-object p1

    throw p1

    :cond_27
    :goto_27
    check-cast p1, Lh5/j;

    return-object p1
.end method

.method public abstract n(Lx5/e;Lcom/google/android/exoplayer2/Format;Landroid/media/MediaCrypto;F)Lx5/c$a;
.end method

.method public o(Lf5/g;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    return-void
.end method

.method public onDisabled()V
    .registers 3

    const/4 v0, 0x0

    iput-object v0, p0, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lx5/f;->r0:J

    iput-wide v0, p0, Lx5/f;->s0:J

    const/4 v0, 0x0

    iput v0, p0, Lx5/f;->t0:I

    invoke-virtual {p0}, Lx5/f;->h()Z

    return-void
.end method

.method public onEnabled(ZZ)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    new-instance p1, Lf5/e;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx5/f;->q0:Lf5/e;

    return-void
.end method

.method public onPositionReset(JZ)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    const/4 p1, 0x0

    iput-boolean p1, p0, Lx5/f;->l0:Z

    iput-boolean p1, p0, Lx5/f;->m0:Z

    iput-boolean p1, p0, Lx5/f;->o0:Z

    iget-boolean p2, p0, Lx5/f;->Z:Z

    if-eqz p2, :cond_18

    iget-object p2, p0, Lx5/f;->h:Lx5/a;

    invoke-virtual {p2}, Lx5/a;->f()V

    iget-object p2, p0, Lx5/f;->g:Lf5/g;

    invoke-virtual {p2}, Lf5/g;->f()V

    iput-boolean p1, p0, Lx5/f;->a0:Z

    goto :goto_21

    :cond_18
    invoke-virtual {p0}, Lx5/f;->h()Z

    move-result p2

    if-eqz p2, :cond_21

    invoke-virtual {p0}, Lx5/f;->q()V

    :cond_21
    :goto_21
    iget-object p2, p0, Lx5/f;->i:Ld7/f0;

    monitor-enter p2

    :try_start_24
    iget p3, p2, Ld7/f0;->d:I
    :try_end_26
    .catchall {:try_start_24 .. :try_end_26} :catchall_45

    monitor-exit p2

    const/4 p2, 0x1

    if-lez p3, :cond_2c

    iput-boolean p2, p0, Lx5/f;->n0:Z

    :cond_2c
    iget-object p3, p0, Lx5/f;->i:Ld7/f0;

    invoke-virtual {p3}, Ld7/f0;->b()V

    iget p3, p0, Lx5/f;->t0:I

    if-eqz p3, :cond_44

    iget-object v0, p0, Lx5/f;->m:[J

    sub-int/2addr p3, p2

    aget-wide v1, v0, p3

    iput-wide v1, p0, Lx5/f;->s0:J

    iget-object p2, p0, Lx5/f;->l:[J

    aget-wide v0, p2, p3

    iput-wide v0, p0, Lx5/f;->r0:J

    iput p1, p0, Lx5/f;->t0:I

    :cond_44
    return-void

    :catchall_45
    move-exception p1

    :try_start_46
    monitor-exit p2
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_45

    throw p1
.end method

.method public abstract onQueueInputBuffer(Lf5/g;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation
.end method

.method public onReset()V
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Lx5/f;->d()V

    invoke-virtual {p0}, Lx5/f;->B()V
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_f

    iget-object v1, p0, Lx5/f;->r:Lcom/google/android/exoplayer2/drm/c;

    invoke-static {v1, v0}, Landroidx/appcompat/widget/x;->h(Lcom/google/android/exoplayer2/drm/c;Lcom/google/android/exoplayer2/drm/c;)V

    iput-object v0, p0, Lx5/f;->r:Lcom/google/android/exoplayer2/drm/c;

    return-void

    :catchall_f
    move-exception v1

    iget-object v2, p0, Lx5/f;->r:Lcom/google/android/exoplayer2/drm/c;

    invoke-static {v2, v0}, Landroidx/appcompat/widget/x;->h(Lcom/google/android/exoplayer2/drm/c;Lcom/google/android/exoplayer2/drm/c;)V

    iput-object v0, p0, Lx5/f;->r:Lcom/google/android/exoplayer2/drm/c;

    throw v1
.end method

.method public final onStreamChanged([Lcom/google/android/exoplayer2/Format;JJ)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-wide v0, p0, Lx5/f;->s0:J

    const/4 p1, 0x1

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-nez v4, :cond_1c

    iget-wide v0, p0, Lx5/f;->r0:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_13

    goto :goto_14

    :cond_13
    const/4 p1, 0x0

    :goto_14
    invoke-static {p1}, Ld7/a;->d(Z)V

    iput-wide p2, p0, Lx5/f;->r0:J

    iput-wide p4, p0, Lx5/f;->s0:J

    return-void

    :cond_1c
    iget v0, p0, Lx5/f;->t0:I

    iget-object v1, p0, Lx5/f;->m:[J

    array-length v2, v1

    if-ne v0, v2, :cond_3c

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Too many stream changes, so dropping offset: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lx5/f;->t0:I

    sub-int/2addr v2, p1

    aget-wide v2, v1, v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MediaCodecRenderer"

    invoke-static {v2, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3f

    :cond_3c
    add-int/2addr v0, p1

    iput v0, p0, Lx5/f;->t0:I

    :goto_3f
    iget v0, p0, Lx5/f;->t0:I

    add-int/lit8 v2, v0, -0x1

    iget-object v3, p0, Lx5/f;->l:[J

    aput-wide p2, v3, v2

    add-int/lit8 p2, v0, -0x1

    aput-wide p4, v1, p2

    sub-int/2addr v0, p1

    iget-wide p1, p0, Lx5/f;->j0:J

    iget-object p3, p0, Lx5/f;->n:[J

    aput-wide p1, p3, v0

    return-void
.end method

.method public final p(Lx5/e;Landroid/media/MediaCrypto;)V
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget-object v6, v0, Lx5/e;->a:Ljava/lang/String;

    sget v2, Ld7/j0;->a:I

    const/high16 v3, -0x40800000    # -1.0f

    const/16 v4, 0x17

    if-ge v2, v4, :cond_11

    const/high16 v5, -0x40800000    # -1.0f

    goto :goto_1b

    :cond_11
    iget v5, v1, Lx5/f;->y:F

    invoke-virtual {v1}, Lcom/google/android/exoplayer2/a;->getStreamFormats()[Lcom/google/android/exoplayer2/Format;

    move-result-object v7

    invoke-virtual {v1, v5, v7}, Lx5/f;->k(F[Lcom/google/android/exoplayer2/Format;)F

    move-result v5

    :goto_1b
    iget v7, v1, Lx5/f;->d:F

    cmpg-float v7, v5, v7

    if-gtz v7, :cond_22

    goto :goto_23

    :cond_22
    move v3, v5

    :goto_23
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v9, "createCodec:"

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, La4/c;->c(Ljava/lang/String;)V

    iget-object v5, v1, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    move-object/from16 v9, p2

    invoke-virtual {v1, v0, v5, v9, v3}, Lx5/f;->n(Lx5/e;Lcom/google/android/exoplayer2/Format;Landroid/media/MediaCrypto;F)Lx5/c$a;

    move-result-object v5

    iget-object v9, v1, Lx5/f;->a:Lx5/k$a;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v9, 0x0

    :try_start_46
    invoke-static {v5}, Lx5/k$a;->a(Lx5/c$a;)Landroid/media/MediaCodec;

    move-result-object v9

    const-string v10, "configureCodec"

    invoke-static {v10}, La4/c;->c(Ljava/lang/String;)V

    iget-object v10, v5, Lx5/c$a;->b:Landroid/media/MediaFormat;

    iget-object v11, v5, Lx5/c$a;->c:Landroid/view/Surface;

    iget-object v5, v5, Lx5/c$a;->d:Landroid/media/MediaCrypto;

    const/4 v12, 0x0

    invoke-virtual {v9, v10, v11, v5, v12}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    invoke-static {}, La4/c;->h()V

    const-string v5, "startCodec"

    invoke-static {v5}, La4/c;->c(Ljava/lang/String;)V

    invoke-virtual {v9}, Landroid/media/MediaCodec;->start()V

    invoke-static {}, La4/c;->h()V

    new-instance v5, Lx5/k;

    invoke-direct {v5, v9}, Lx5/k;-><init>(Landroid/media/MediaCodec;)V
    :try_end_6c
    .catch Ljava/io/IOException; {:try_start_46 .. :try_end_6c} :catch_267
    .catch Ljava/lang/RuntimeException; {:try_start_46 .. :try_end_6c} :catch_265

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    iput-object v5, v1, Lx5/f;->z:Lx5/c;

    iput-object v0, v1, Lx5/f;->G:Lx5/e;

    iput v3, v1, Lx5/f;->D:F

    iget-object v3, v1, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    iput-object v3, v1, Lx5/f;->A:Lcom/google/android/exoplayer2/Format;

    const-string v5, "OMX.Exynos.avc.dec.secure"

    const/16 v11, 0x19

    const/4 v13, 0x1

    if-gt v2, v11, :cond_ab

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_ab

    sget-object v14, Ld7/j0;->d:Ljava/lang/String;

    const-string v15, "SM-T585"

    invoke-virtual {v14, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_a9

    const-string v15, "SM-A510"

    invoke-virtual {v14, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_a9

    const-string v15, "SM-A520"

    invoke-virtual {v14, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_a9

    const-string v15, "SM-J700"

    invoke-virtual {v14, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_ab

    :cond_a9
    const/4 v14, 0x2

    goto :goto_e4

    :cond_ab
    const/16 v14, 0x18

    if-ge v2, v14, :cond_e3

    const-string v14, "OMX.Nvidia.h264.decode"

    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_bf

    const-string v14, "OMX.Nvidia.h264.decode.secure"

    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_e3

    :cond_bf
    sget-object v14, Ld7/j0;->b:Ljava/lang/String;

    const-string v15, "flounder"

    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_e1

    const-string v15, "flounder_lte"

    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_e1

    const-string v15, "grouper"

    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_e1

    const-string v15, "tilapia"

    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_e3

    :cond_e1
    const/4 v14, 0x1

    goto :goto_e4

    :cond_e3
    const/4 v14, 0x0

    :goto_e4
    iput v14, v1, Lx5/f;->H:I

    iget-object v14, v1, Lx5/f;->A:Lcom/google/android/exoplayer2/Format;

    const/16 v15, 0x15

    if-ge v2, v15, :cond_fe

    iget-object v14, v14, Lcom/google/android/exoplayer2/Format;->n:Ljava/util/List;

    invoke-interface {v14}, Ljava/util/List;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_fe

    const-string v14, "OMX.MTK.VIDEO.DECODER.AVC"

    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_fe

    const/4 v14, 0x1

    goto :goto_ff

    :cond_fe
    const/4 v14, 0x0

    :goto_ff
    iput-boolean v14, v1, Lx5/f;->I:Z

    const/16 v14, 0x13

    const/16 v12, 0x12

    if-lt v2, v12, :cond_136

    if-ne v2, v12, :cond_119

    const-string v3, "OMX.SEC.avc.dec"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_136

    const-string v3, "OMX.SEC.avc.dec.secure"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_136

    :cond_119
    if-ne v2, v14, :cond_134

    sget-object v3, Ld7/j0;->d:Ljava/lang/String;

    const-string v11, "SM-G800"

    invoke-virtual {v3, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_134

    const-string v3, "OMX.Exynos.avc.dec"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_136

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_134

    goto :goto_136

    :cond_134
    const/4 v3, 0x0

    goto :goto_137

    :cond_136
    :goto_136
    const/4 v3, 0x1

    :goto_137
    iput-boolean v3, v1, Lx5/f;->J:Z

    const/16 v3, 0x1d

    if-ne v2, v3, :cond_147

    const-string v5, "c2.android.aac.decoder"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_147

    const/4 v5, 0x1

    goto :goto_148

    :cond_147
    const/4 v5, 0x0

    :goto_148
    iput-boolean v5, v1, Lx5/f;->K:Z

    if-gt v2, v4, :cond_154

    const-string v4, "OMX.google.vorbis.decoder"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_178

    :cond_154
    if-gt v2, v14, :cond_17a

    sget-object v4, Ld7/j0;->b:Ljava/lang/String;

    const-string v5, "hb2000"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_168

    const-string v5, "stvm8"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17a

    :cond_168
    const-string v4, "OMX.amlogic.avc.decoder.awesome"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_178

    const-string v4, "OMX.amlogic.avc.decoder.awesome.secure"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17a

    :cond_178
    const/4 v4, 0x1

    goto :goto_17b

    :cond_17a
    const/4 v4, 0x0

    :goto_17b
    iput-boolean v4, v1, Lx5/f;->L:Z

    if-ne v2, v15, :cond_189

    const-string v4, "OMX.google.aac.decoder"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_189

    const/4 v4, 0x1

    goto :goto_18a

    :cond_189
    const/4 v4, 0x0

    :goto_18a
    iput-boolean v4, v1, Lx5/f;->M:Z

    if-ge v2, v15, :cond_1d4

    const-string v4, "OMX.SEC.mp3.dec"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1d4

    const-string v4, "samsung"

    sget-object v5, Ld7/j0;->c:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1d4

    sget-object v4, Ld7/j0;->b:Ljava/lang/String;

    const-string v5, "baffin"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1d2

    const-string v5, "grand"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1d2

    const-string v5, "fortuna"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1d2

    const-string v5, "gprimelte"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1d2

    const-string v5, "j2y18lte"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1d2

    const-string v5, "ms01"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1d4

    :cond_1d2
    const/4 v4, 0x1

    goto :goto_1d5

    :cond_1d4
    const/4 v4, 0x0

    :goto_1d5
    iput-boolean v4, v1, Lx5/f;->N:Z

    iget-object v4, v1, Lx5/f;->A:Lcom/google/android/exoplayer2/Format;

    if-gt v2, v12, :cond_1e9

    iget v4, v4, Lcom/google/android/exoplayer2/Format;->y:I

    if-ne v4, v13, :cond_1e9

    const-string v4, "OMX.MTK.AUDIO.DECODER.MP3"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1e9

    const/4 v4, 0x1

    goto :goto_1ea

    :cond_1e9
    const/4 v4, 0x0

    :goto_1ea
    iput-boolean v4, v1, Lx5/f;->O:Z

    const/16 v4, 0x19

    if-gt v2, v4, :cond_1f8

    const-string v4, "OMX.rk.video_decoder.avc"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_235

    :cond_1f8
    const/16 v4, 0x11

    if-gt v2, v4, :cond_204

    const-string v4, "OMX.allwinner.video.decoder.avc"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_235

    :cond_204
    if-gt v2, v3, :cond_216

    const-string v2, "OMX.broadcom.video_decoder.tunnel"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_235

    const-string v2, "OMX.broadcom.video_decoder.tunnel.secure"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_235

    :cond_216
    const-string v2, "Amazon"

    sget-object v3, Ld7/j0;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22f

    const-string v2, "AFTS"

    sget-object v3, Ld7/j0;->d:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22f

    iget-boolean v0, v0, Lx5/e;->f:Z

    if-eqz v0, :cond_22f

    goto :goto_235

    :cond_22f
    invoke-virtual {v1}, Lx5/f;->j()Z

    move-result v0

    if-eqz v0, :cond_237

    :cond_235
    :goto_235
    const/4 v12, 0x1

    goto :goto_238

    :cond_237
    const/4 v12, 0x0

    :goto_238
    iput-boolean v12, v1, Lx5/f;->R:Z

    const-string v0, "c2.android.mp3.decoder"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_249

    new-instance v0, Lx5/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, Lx5/f;->S:Lx5/b;

    :cond_249
    invoke-virtual {v1}, Lcom/google/android/exoplayer2/a;->getState()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_259

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    add-long/2addr v2, v4

    iput-wide v2, v1, Lx5/f;->T:J

    :cond_259
    iget-object v0, v1, Lx5/f;->q0:Lf5/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sub-long v4, v9, v7

    move-wide v2, v9

    invoke-virtual/range {v1 .. v6}, Lx5/f;->t(JJLjava/lang/String;)V

    return-void

    :catch_265
    move-exception v0

    goto :goto_268

    :catch_267
    move-exception v0

    :goto_268
    if-eqz v9, :cond_26d

    invoke-virtual {v9}, Landroid/media/MediaCodec;->release()V

    :cond_26d
    throw v0
.end method

.method public final processEndOfStream()V
    .registers 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0x17
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget v0, p0, Lx5/f;->f0:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1f

    const/4 v2, 0x2

    if-eq v0, v2, :cond_18

    const/4 v2, 0x3

    if-eq v0, v2, :cond_11

    iput-boolean v1, p0, Lx5/f;->m0:Z

    invoke-virtual {p0}, Lx5/f;->C()V

    return-void

    :cond_11
    invoke-virtual {p0}, Lx5/f;->B()V

    invoke-virtual {p0}, Lx5/f;->q()V

    return-void

    :cond_18
    invoke-virtual {p0}, Lx5/f;->g()V

    invoke-virtual {p0}, Lx5/f;->K()V

    return-void

    :cond_1f
    invoke-virtual {p0}, Lx5/f;->g()V

    return-void
.end method

.method public final q()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-object v0, p0, Lx5/f;->z:Lx5/c;

    if-nez v0, :cond_fa

    iget-boolean v0, p0, Lx5/f;->Z:Z

    if-nez v0, :cond_fa

    iget-object v0, p0, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    if-nez v0, :cond_e

    goto/16 :goto_fa

    :cond_e
    iget-object v1, p0, Lx5/f;->r:Lcom/google/android/exoplayer2/drm/c;

    const/4 v2, 0x1

    if-nez v1, :cond_4a

    invoke-virtual {p0, v0}, Lx5/f;->H(Lcom/google/android/exoplayer2/Format;)Z

    move-result v0

    if-eqz v0, :cond_4a

    iget-object v0, p0, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p0}, Lx5/f;->d()V

    iget-object v0, v0, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    const-string v1, "audio/mp4a-latm"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    iget-object v3, p0, Lx5/f;->h:Lx5/a;

    if-nez v1, :cond_40

    const-string v1, "audio/mpeg"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_40

    const-string v1, "audio/opus"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_40

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput v2, v3, Lx5/a;->k:I

    goto :goto_47

    :cond_40
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v0, 0x20

    iput v0, v3, Lx5/a;->k:I

    :goto_47
    iput-boolean v2, p0, Lx5/f;->Z:Z

    return-void

    :cond_4a
    iget-object v0, p0, Lx5/f;->r:Lcom/google/android/exoplayer2/drm/c;

    invoke-virtual {p0, v0}, Lx5/f;->F(Lcom/google/android/exoplayer2/drm/c;)V

    iget-object v0, p0, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    iget-object v0, v0, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    iget-object v1, p0, Lx5/f;->q:Lcom/google/android/exoplayer2/drm/c;

    const/16 v3, 0xfa1

    if-eqz v1, :cond_ea

    iget-object v4, p0, Lx5/f;->s:Landroid/media/MediaCrypto;

    if-nez v4, :cond_c8

    invoke-virtual {p0, v1}, Lx5/f;->m(Lcom/google/android/exoplayer2/drm/c;)Lh5/j;

    move-result-object v1

    if-nez v1, :cond_6c

    iget-object v0, p0, Lx5/f;->q:Lcom/google/android/exoplayer2/drm/c;

    invoke-interface {v0}, Lcom/google/android/exoplayer2/drm/c;->getError()Lcom/google/android/exoplayer2/drm/c$a;

    move-result-object v0

    if-eqz v0, :cond_fa

    goto :goto_c8

    :cond_6c
    iget-object v4, v1, Lh5/j;->a:Ljava/util/UUID;

    sget-object v5, Lc5/f;->c:Ljava/util/UUID;

    invoke-virtual {v5, v4}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_a7

    iget-object v5, p0, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    iget-object v5, v5, Lcom/google/android/exoplayer2/Format;->o:Lcom/google/android/exoplayer2/drm/DrmInitData;

    if-eqz v5, :cond_a7

    const-string v7, "cbcs"

    iget-object v5, v5, Lcom/google/android/exoplayer2/drm/DrmInitData;->c:Ljava/lang/String;

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a7

    sget-object v5, Lh5/a;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    if-eqz v5, :cond_a7

    iput-boolean v2, p0, Lx5/f;->u:Z

    new-instance v0, Lh5/a;

    invoke-direct {v0, v5}, Lh5/a;-><init>([B)V

    iput-object v0, p0, Lx5/f;->v:Lh5/a;

    const/4 v0, 0x0

    :try_start_9b
    invoke-virtual {p0, v0, v6}, Lx5/f;->r(Landroid/media/MediaCrypto;Z)V
    :try_end_9e
    .catch Lx5/f$a; {:try_start_9b .. :try_end_9e} :catch_9f

    return-void

    :catch_9f
    move-exception v0

    iget-object v1, p0, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0, v1, v3}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;I)Lc5/m;

    move-result-object v0

    throw v0

    :cond_a7
    :try_start_a7
    new-instance v5, Landroid/media/MediaCrypto;

    iget-object v7, v1, Lh5/j;->b:[B

    invoke-direct {v5, v4, v7}, Landroid/media/MediaCrypto;-><init>(Ljava/util/UUID;[B)V

    iput-object v5, p0, Lx5/f;->s:Landroid/media/MediaCrypto;
    :try_end_b0
    .catch Landroid/media/MediaCryptoException; {:try_start_a7 .. :try_end_b0} :catch_be

    iget-boolean v1, v1, Lh5/j;->c:Z

    if-nez v1, :cond_bb

    invoke-virtual {v5, v0}, Landroid/media/MediaCrypto;->requiresSecureDecoderComponent(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_bb

    const/4 v6, 0x1

    :cond_bb
    iput-boolean v6, p0, Lx5/f;->t:Z

    goto :goto_c8

    :catch_be
    move-exception v0

    iget-object v1, p0, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    const/16 v2, 0x1776

    invoke-virtual {p0, v0, v1, v2}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;I)Lc5/m;

    move-result-object v0

    throw v0

    :cond_c8
    :goto_c8
    sget-boolean v0, Lh5/j;->d:Z

    if-eqz v0, :cond_ea

    iget-object v0, p0, Lx5/f;->q:Lcom/google/android/exoplayer2/drm/c;

    invoke-interface {v0}, Lcom/google/android/exoplayer2/drm/c;->getState()I

    move-result v0

    if-eq v0, v2, :cond_d8

    const/4 v1, 0x4

    if-eq v0, v1, :cond_ea

    goto :goto_fa

    :cond_d8
    iget-object v0, p0, Lx5/f;->q:Lcom/google/android/exoplayer2/drm/c;

    invoke-interface {v0}, Lcom/google/android/exoplayer2/drm/c;->getError()Lcom/google/android/exoplayer2/drm/c$a;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    iget v2, v0, Lcom/google/android/exoplayer2/drm/c$a;->a:I

    invoke-virtual {p0, v0, v1, v2}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;I)Lc5/m;

    move-result-object v0

    throw v0

    :cond_ea
    :try_start_ea
    iget-object v0, p0, Lx5/f;->s:Landroid/media/MediaCrypto;

    iget-boolean v1, p0, Lx5/f;->t:Z

    invoke-virtual {p0, v0, v1}, Lx5/f;->r(Landroid/media/MediaCrypto;Z)V
    :try_end_f1
    .catch Lx5/f$a; {:try_start_ea .. :try_end_f1} :catch_f2

    return-void

    :catch_f2
    move-exception v0

    iget-object v1, p0, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0, v1, v3}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;I)Lc5/m;

    move-result-object v0

    throw v0

    :cond_fa
    :goto_fa
    return-void
.end method

.method public final r(Landroid/media/MediaCrypto;Z)V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lx5/f$a;
        }
    .end annotation

    move-object/from16 v1, p0

    move/from16 v6, p2

    iget-object v0, v1, Lx5/f;->E:Ljava/util/ArrayDeque;

    const/4 v9, 0x0

    if-nez v0, :cond_3e

    :try_start_9
    invoke-virtual {v1, v6}, Lx5/f;->i(Z)Ljava/util/List;

    move-result-object v0

    new-instance v2, Ljava/util/ArrayDeque;

    invoke-direct {v2}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v2, v1, Lx5/f;->E:Ljava/util/ArrayDeque;

    iget-boolean v3, v1, Lx5/f;->c:Z

    if-eqz v3, :cond_1e

    invoke-virtual {v2, v0}, Ljava/util/ArrayDeque;->addAll(Ljava/util/Collection;)Z

    goto :goto_30

    :catch_1c
    move-exception v0

    goto :goto_33

    :cond_1e
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_30

    iget-object v2, v1, Lx5/f;->E:Ljava/util/ArrayDeque;

    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx5/e;

    invoke-virtual {v2, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    :cond_30
    :goto_30
    iput-object v9, v1, Lx5/f;->F:Lx5/f$a;
    :try_end_32
    .catch Lx5/i$b; {:try_start_9 .. :try_end_32} :catch_1c

    goto :goto_3e

    :goto_33
    new-instance v2, Lx5/f$a;

    iget-object v3, v1, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    const v4, -0xc34e

    invoke-direct {v2, v3, v0, v6, v4}, Lx5/f$a;-><init>(Lcom/google/android/exoplayer2/Format;Lx5/i$b;ZI)V

    throw v2

    :cond_3e
    :goto_3e
    iget-object v0, v1, Lx5/f;->E:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e6

    :goto_46
    iget-object v0, v1, Lx5/f;->z:Lx5/c;

    if-nez v0, :cond_e3

    iget-object v0, v1, Lx5/f;->E:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lx5/e;

    invoke-virtual {v1, v7}, Lx5/f;->G(Lx5/e;)Z

    move-result v0

    if-nez v0, :cond_5a

    return-void

    :cond_5a
    move-object/from16 v10, p1

    :try_start_5c
    invoke-virtual {v1, v7, v10}, Lx5/f;->p(Lx5/e;Landroid/media/MediaCrypto;)V
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_5f} :catch_60

    goto :goto_46

    :catch_60
    move-exception v0

    move-object v4, v0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Failed to initialize decoder: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MediaCodecRenderer"

    invoke-static {v4, v2, v0}, Ld7/p;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Lx5/f;->E:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    new-instance v2, Lx5/f$a;

    iget-object v0, v1, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Decoder init failed: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v7, Lx5/e;->a:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v5, v0, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    sget v0, Ld7/j0;->a:I

    const/16 v8, 0x15

    if-lt v0, v8, :cond_ad

    instance-of v0, v4, Landroid/media/MediaCodec$CodecException;

    if-eqz v0, :cond_aa

    move-object v0, v4

    check-cast v0, Landroid/media/MediaCodec$CodecException;

    invoke-virtual {v0}, Landroid/media/MediaCodec$CodecException;->getDiagnosticInfo()Ljava/lang/String;

    move-result-object v0

    goto :goto_ab

    :cond_aa
    move-object v0, v9

    :goto_ab
    move-object v8, v0

    goto :goto_ae

    :cond_ad
    move-object v8, v9

    :goto_ae
    invoke-direct/range {v2 .. v8}, Lx5/f$a;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;ZLx5/e;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lx5/f;->s(Ljava/lang/Exception;)V

    iget-object v0, v1, Lx5/f;->F:Lx5/f$a;

    if-nez v0, :cond_bb

    iput-object v2, v1, Lx5/f;->F:Lx5/f$a;

    goto :goto_d6

    :cond_bb
    new-instance v11, Lx5/f$a;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v13

    iget-object v14, v0, Lx5/f$a;->a:Ljava/lang/String;

    iget-boolean v15, v0, Lx5/f$a;->b:Z

    iget-object v2, v0, Lx5/f$a;->c:Lx5/e;

    iget-object v0, v0, Lx5/f$a;->d:Ljava/lang/String;

    move-object/from16 v17, v0

    move-object/from16 v16, v2

    invoke-direct/range {v11 .. v17}, Lx5/f$a;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;ZLx5/e;Ljava/lang/String;)V

    iput-object v11, v1, Lx5/f;->F:Lx5/f$a;

    :goto_d6
    iget-object v0, v1, Lx5/f;->E:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e0

    goto/16 :goto_46

    :cond_e0
    iget-object v0, v1, Lx5/f;->F:Lx5/f$a;

    throw v0

    :cond_e3
    iput-object v9, v1, Lx5/f;->E:Ljava/util/ArrayDeque;

    return-void

    :cond_e6
    new-instance v0, Lx5/f$a;

    iget-object v2, v1, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    const v3, -0xc34f

    invoke-direct {v0, v2, v9, v6, v3}, Lx5/f$a;-><init>(Lcom/google/android/exoplayer2/Format;Lx5/i$b;ZI)V

    throw v0
.end method

.method public final render(JJ)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-boolean v0, p0, Lx5/f;->o0:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    iput-boolean v1, p0, Lx5/f;->o0:Z

    invoke-virtual {p0}, Lx5/f;->processEndOfStream()V

    :cond_a
    iget-object v0, p0, Lx5/f;->p0:Lc5/m;

    if-nez v0, :cond_e5

    const/4 v0, 0x1

    :try_start_f
    iget-boolean v2, p0, Lx5/f;->m0:Z

    if-eqz v2, :cond_1a

    invoke-virtual {p0}, Lx5/f;->C()V

    return-void

    :catch_17
    move-exception p1

    goto/16 :goto_9b

    :cond_1a
    iget-object v2, p0, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    if-nez v2, :cond_26

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Lx5/f;->A(I)Z

    move-result v2

    if-nez v2, :cond_26

    return-void

    :cond_26
    invoke-virtual {p0}, Lx5/f;->q()V

    iget-boolean v2, p0, Lx5/f;->Z:Z

    if-eqz v2, :cond_3d

    const-string v2, "bypassRender"

    invoke-static {v2}, La4/c;->c(Ljava/lang/String;)V

    :goto_32
    invoke-virtual {p0, p1, p2, p3, p4}, Lx5/f;->a(JJ)Z

    move-result v2

    if-eqz v2, :cond_39

    goto :goto_32

    :cond_39
    invoke-static {}, La4/c;->h()V

    goto :goto_96

    :cond_3d
    iget-object v2, p0, Lx5/f;->z:Lx5/c;

    if-eqz v2, :cond_8b

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-string v4, "drainAndFeed"

    invoke-static {v4}, La4/c;->c(Ljava/lang/String;)V

    :goto_4a
    invoke-virtual {p0, p1, p2, p3, p4}, Lx5/f;->f(JJ)Z

    move-result v4

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v4, :cond_6b

    iget-wide v7, p0, Lx5/f;->w:J

    cmp-long v4, v7, v5

    if-eqz v4, :cond_67

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    sub-long/2addr v9, v2

    cmp-long v4, v9, v7

    if-gez v4, :cond_65

    goto :goto_67

    :cond_65
    const/4 v4, 0x0

    goto :goto_68

    :cond_67
    :goto_67
    const/4 v4, 0x1

    :goto_68
    if-eqz v4, :cond_6b

    goto :goto_4a

    :cond_6b
    :goto_6b
    invoke-virtual {p0}, Lx5/f;->feedInputBuffer()Z

    move-result p1

    if-eqz p1, :cond_87

    iget-wide p1, p0, Lx5/f;->w:J

    cmp-long p3, p1, v5

    if-eqz p3, :cond_83

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p3

    sub-long/2addr p3, v2

    cmp-long v4, p3, p1

    if-gez v4, :cond_81

    goto :goto_83

    :cond_81
    const/4 p1, 0x0

    goto :goto_84

    :cond_83
    :goto_83
    const/4 p1, 0x1

    :goto_84
    if-eqz p1, :cond_87

    goto :goto_6b

    :cond_87
    invoke-static {}, La4/c;->h()V

    goto :goto_96

    :cond_8b
    iget-object p3, p0, Lx5/f;->q0:Lf5/e;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0, p1, p2}, Lcom/google/android/exoplayer2/a;->skipSource(J)I

    invoke-virtual {p0, v0}, Lx5/f;->A(I)Z

    :goto_96
    iget-object p1, p0, Lx5/f;->q0:Lf5/e;

    monitor-enter p1

    monitor-exit p1
    :try_end_9a
    .catch Ljava/lang/IllegalStateException; {:try_start_f .. :try_end_9a} :catch_17

    return-void

    :goto_9b
    sget p2, Ld7/j0;->a:I

    const/16 p3, 0x15

    if-lt p2, p3, :cond_a6

    instance-of p4, p1, Landroid/media/MediaCodec$CodecException;

    if-eqz p4, :cond_a6

    goto :goto_bb

    :cond_a6
    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p4

    array-length v2, p4

    if-lez v2, :cond_e4

    aget-object p4, p4, v1

    invoke-virtual {p4}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object p4

    const-string v2, "android.media.MediaCodec"

    invoke-virtual {p4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_e4

    :goto_bb
    invoke-virtual {p0, p1}, Lx5/f;->s(Ljava/lang/Exception;)V

    if-lt p2, p3, :cond_d0

    instance-of p2, p1, Landroid/media/MediaCodec$CodecException;

    if-eqz p2, :cond_cc

    move-object p2, p1

    check-cast p2, Landroid/media/MediaCodec$CodecException;

    invoke-virtual {p2}, Landroid/media/MediaCodec$CodecException;->isRecoverable()Z

    move-result p2

    goto :goto_cd

    :cond_cc
    const/4 p2, 0x0

    :goto_cd
    if-eqz p2, :cond_d0

    const/4 v1, 0x1

    :cond_d0
    if-eqz v1, :cond_d5

    invoke-virtual {p0}, Lx5/f;->B()V

    :cond_d5
    iget-object p2, p0, Lx5/f;->G:Lx5/e;

    invoke-virtual {p0, p1, p2}, Lx5/f;->c(Ljava/lang/IllegalStateException;Lx5/e;)Lx5/d;

    move-result-object p1

    iget-object p2, p0, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    const/16 p3, 0xfa3

    invoke-virtual {p0, p1, p2, v1, p3}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;ZI)Lc5/m;

    move-result-object p1

    throw p1

    :cond_e4
    throw p1

    :cond_e5
    const/4 p1, 0x0

    iput-object p1, p0, Lx5/f;->p0:Lc5/m;

    throw v0
.end method

.method public abstract s(Ljava/lang/Exception;)V
.end method

.method public setPlaybackSpeed(FF)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iput p1, p0, Lx5/f;->x:F

    iput p2, p0, Lx5/f;->y:F

    iget-object p1, p0, Lx5/f;->A:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p0, p1}, Lx5/f;->J(Lcom/google/android/exoplayer2/Format;)Z

    return-void
.end method

.method public final supportsFormat(Lcom/google/android/exoplayer2/Format;)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lx5/f;->b:La9/b;

    invoke-virtual {p0, v0, p1}, Lx5/f;->I(La9/b;Lcom/google/android/exoplayer2/Format;)I

    move-result p1
    :try_end_6
    .catch Lx5/i$b; {:try_start_0 .. :try_end_6} :catch_7

    return p1

    :catch_7
    move-exception v0

    const/16 v1, 0xfa2

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;I)Lc5/m;

    move-result-object p1

    throw p1
.end method

.method public final supportsMixedMimeTypeAdaptation()I
    .registers 2

    const/16 v0, 0x8

    return v0
.end method

.method public abstract t(JJLjava/lang/String;)V
.end method

.method public abstract u(Ljava/lang/String;)V
.end method

.method public v(Lc5/p0;)Lf5/h;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lx5/f;->n0:Z

    iget-object v4, p1, Lc5/p0;->b:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v4, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    if-eqz v1, :cond_169

    iget-object p1, p1, Lc5/p0;->a:Lcom/google/android/exoplayer2/drm/c;

    iget-object v2, p0, Lx5/f;->r:Lcom/google/android/exoplayer2/drm/c;

    invoke-static {v2, p1}, Landroidx/appcompat/widget/x;->h(Lcom/google/android/exoplayer2/drm/c;Lcom/google/android/exoplayer2/drm/c;)V

    iput-object p1, p0, Lx5/f;->r:Lcom/google/android/exoplayer2/drm/c;

    iput-object v4, p0, Lx5/f;->o:Lcom/google/android/exoplayer2/Format;

    iget-boolean v2, p0, Lx5/f;->Z:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_1f

    iput-boolean v0, p0, Lx5/f;->b0:Z

    return-object v3

    :cond_1f
    iget-object v2, p0, Lx5/f;->z:Lx5/c;

    if-nez v2, :cond_29

    iput-object v3, p0, Lx5/f;->E:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Lx5/f;->q()V

    return-object v3

    :cond_29
    iget-object v3, p0, Lx5/f;->G:Lx5/e;

    move-object v5, v3

    iget-object v3, p0, Lx5/f;->A:Lcom/google/android/exoplayer2/Format;

    iget-object v6, p0, Lx5/f;->q:Lcom/google/android/exoplayer2/drm/c;

    const/16 v7, 0x17

    const/4 v8, 0x0

    if-ne v6, p1, :cond_37

    :cond_35
    :goto_35
    const/4 p1, 0x0

    goto :goto_8e

    :cond_37
    if-eqz p1, :cond_48

    if-nez v6, :cond_3c

    goto :goto_48

    :cond_3c
    iget-boolean v9, p0, Lx5/f;->u:Z

    if-eqz v9, :cond_44

    invoke-virtual {p0, p1}, Lx5/f;->F(Lcom/google/android/exoplayer2/drm/c;)V

    goto :goto_35

    :cond_44
    sget v9, Ld7/j0;->a:I

    if-ge v9, v7, :cond_4a

    :cond_48
    :goto_48
    const/4 p1, 0x1

    goto :goto_8e

    :cond_4a
    sget-object v9, Lc5/f;->e:Ljava/util/UUID;

    invoke-interface {v6}, Lcom/google/android/exoplayer2/drm/c;->c()Ljava/util/UUID;

    move-result-object v6

    invoke-virtual {v9, v6}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_48

    invoke-interface {p1}, Lcom/google/android/exoplayer2/drm/c;->c()Ljava/util/UUID;

    move-result-object v6

    invoke-virtual {v9, v6}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_61

    goto :goto_48

    :cond_61
    invoke-virtual {p0, p1}, Lx5/f;->m(Lcom/google/android/exoplayer2/drm/c;)Lh5/j;

    move-result-object p1

    if-nez p1, :cond_68

    goto :goto_48

    :cond_68
    iget-boolean v6, v5, Lx5/e;->f:Z

    if-nez v6, :cond_35

    iget-boolean v6, p1, Lh5/j;->c:Z

    if-eqz v6, :cond_72

    const/4 p1, 0x0

    goto :goto_8b

    :cond_72
    :try_start_72
    new-instance v6, Landroid/media/MediaCrypto;

    iget-object v9, p1, Lh5/j;->a:Ljava/util/UUID;

    iget-object p1, p1, Lh5/j;->b:[B

    invoke-direct {v6, v9, p1}, Landroid/media/MediaCrypto;-><init>(Ljava/util/UUID;[B)V
    :try_end_7b
    .catch Landroid/media/MediaCryptoException; {:try_start_72 .. :try_end_7b} :catch_89

    :try_start_7b
    invoke-virtual {v6, v1}, Landroid/media/MediaCrypto;->requiresSecureDecoderComponent(Ljava/lang/String;)Z

    move-result p1
    :try_end_7f
    .catchall {:try_start_7b .. :try_end_7f} :catchall_83

    invoke-virtual {v6}, Landroid/media/MediaCrypto;->release()V

    goto :goto_8b

    :catchall_83
    move-exception v0

    move-object p1, v0

    invoke-virtual {v6}, Landroid/media/MediaCrypto;->release()V

    throw p1

    :catch_89
    nop

    const/4 p1, 0x1

    :goto_8b
    if-eqz p1, :cond_35

    goto :goto_48

    :goto_8e
    const/4 v1, 0x3

    if-eqz p1, :cond_ab

    iget-boolean p1, p0, Lx5/f;->g0:Z

    if-eqz p1, :cond_9a

    iput v0, p0, Lx5/f;->e0:I

    iput v1, p0, Lx5/f;->f0:I

    goto :goto_a0

    :cond_9a
    invoke-virtual {p0}, Lx5/f;->B()V

    invoke-virtual {p0}, Lx5/f;->q()V

    :goto_a0
    new-instance v1, Lf5/h;

    iget-object v2, v5, Lx5/e;->a:Ljava/lang/String;

    const/4 v5, 0x0

    const/16 v6, 0x80

    invoke-direct/range {v1 .. v6}, Lf5/h;-><init>(Ljava/lang/String;Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;II)V

    return-object v1

    :cond_ab
    iget-object p1, p0, Lx5/f;->r:Lcom/google/android/exoplayer2/drm/c;

    iget-object v6, p0, Lx5/f;->q:Lcom/google/android/exoplayer2/drm/c;

    if-eq p1, v6, :cond_b3

    const/4 p1, 0x1

    goto :goto_b4

    :cond_b3
    const/4 p1, 0x0

    :goto_b4
    if-eqz p1, :cond_bd

    sget v6, Ld7/j0;->a:I

    if-lt v6, v7, :cond_bb

    goto :goto_bd

    :cond_bb
    const/4 v6, 0x0

    goto :goto_be

    :cond_bd
    :goto_bd
    const/4 v6, 0x1

    :goto_be
    invoke-static {v6}, Ld7/a;->d(Z)V

    invoke-virtual {p0, v5, v3, v4}, Lx5/f;->b(Lx5/e;Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;)Lf5/h;

    move-result-object v6

    iget v7, v6, Lf5/h;->d:I

    if-eqz v7, :cond_145

    const/16 v9, 0x10

    const/4 v10, 0x2

    if-eq v7, v0, :cond_11b

    if-eq v7, v10, :cond_ef

    if-ne v7, v1, :cond_e9

    invoke-virtual {p0, v4}, Lx5/f;->J(Lcom/google/android/exoplayer2/Format;)Z

    move-result v0

    if-nez v0, :cond_dc

    :goto_d8
    const/16 v8, 0x10

    goto/16 :goto_154

    :cond_dc
    iput-object v4, p0, Lx5/f;->A:Lcom/google/android/exoplayer2/Format;

    if-eqz p1, :cond_154

    invoke-virtual {p0}, Lx5/f;->e()Z

    move-result p1

    if-nez p1, :cond_154

    :goto_e6
    const/4 v8, 0x2

    goto/16 :goto_154

    :cond_e9
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_ef
    invoke-virtual {p0, v4}, Lx5/f;->J(Lcom/google/android/exoplayer2/Format;)Z

    move-result v11

    if-nez v11, :cond_f6

    goto :goto_d8

    :cond_f6
    iput-boolean v0, p0, Lx5/f;->c0:Z

    iput v0, p0, Lx5/f;->d0:I

    iget v9, p0, Lx5/f;->H:I

    if-eq v9, v10, :cond_10e

    if-ne v9, v0, :cond_10d

    iget v9, v4, Lcom/google/android/exoplayer2/Format;->q:I

    iget v11, v3, Lcom/google/android/exoplayer2/Format;->q:I

    if-ne v9, v11, :cond_10d

    iget v9, v4, Lcom/google/android/exoplayer2/Format;->r:I

    iget v11, v3, Lcom/google/android/exoplayer2/Format;->r:I

    if-ne v9, v11, :cond_10d

    goto :goto_10e

    :cond_10d
    const/4 v0, 0x0

    :cond_10e
    :goto_10e
    iput-boolean v0, p0, Lx5/f;->P:Z

    iput-object v4, p0, Lx5/f;->A:Lcom/google/android/exoplayer2/Format;

    if-eqz p1, :cond_154

    invoke-virtual {p0}, Lx5/f;->e()Z

    move-result p1

    if-nez p1, :cond_154

    goto :goto_e6

    :cond_11b
    invoke-virtual {p0, v4}, Lx5/f;->J(Lcom/google/android/exoplayer2/Format;)Z

    move-result v11

    if-nez v11, :cond_122

    goto :goto_d8

    :cond_122
    iput-object v4, p0, Lx5/f;->A:Lcom/google/android/exoplayer2/Format;

    if-eqz p1, :cond_12d

    invoke-virtual {p0}, Lx5/f;->e()Z

    move-result p1

    if-nez p1, :cond_154

    goto :goto_e6

    :cond_12d
    iget-boolean p1, p0, Lx5/f;->g0:Z

    if-eqz p1, :cond_142

    iput v0, p0, Lx5/f;->e0:I

    iget-boolean p1, p0, Lx5/f;->J:Z

    if-nez p1, :cond_13f

    iget-boolean p1, p0, Lx5/f;->L:Z

    if-eqz p1, :cond_13c

    goto :goto_13f

    :cond_13c
    iput v0, p0, Lx5/f;->f0:I

    goto :goto_142

    :cond_13f
    :goto_13f
    iput v1, p0, Lx5/f;->f0:I

    const/4 v0, 0x0

    :cond_142
    :goto_142
    if-nez v0, :cond_154

    goto :goto_e6

    :cond_145
    iget-boolean p1, p0, Lx5/f;->g0:Z

    if-eqz p1, :cond_14e

    iput v0, p0, Lx5/f;->e0:I

    iput v1, p0, Lx5/f;->f0:I

    goto :goto_154

    :cond_14e
    invoke-virtual {p0}, Lx5/f;->B()V

    invoke-virtual {p0}, Lx5/f;->q()V

    :cond_154
    :goto_154
    if-eqz v7, :cond_168

    iget-object p1, p0, Lx5/f;->z:Lx5/c;

    if-ne p1, v2, :cond_15e

    iget p1, p0, Lx5/f;->f0:I

    if-ne p1, v1, :cond_168

    :cond_15e
    new-instance v1, Lf5/h;

    iget-object v2, v5, Lx5/e;->a:Ljava/lang/String;

    const/4 v5, 0x0

    move v6, v8

    invoke-direct/range {v1 .. v6}, Lf5/h;-><init>(Ljava/lang/String;Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;II)V

    return-object v1

    :cond_168
    return-object v6

    :cond_169
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    const/16 v0, 0xfa5

    invoke-virtual {p0, p1, v4, v0}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;I)Lc5/m;

    move-result-object p1

    throw p1
.end method

.method public abstract w(Lcom/google/android/exoplayer2/Format;Landroid/media/MediaFormat;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation
.end method

.method public x(J)V
    .registers 10

    :goto_0
    iget v0, p0, Lx5/f;->t0:I

    if-eqz v0, :cond_2f

    iget-object v1, p0, Lx5/f;->n:[J

    const/4 v2, 0x0

    aget-wide v3, v1, v2

    cmp-long v5, p1, v3

    if-ltz v5, :cond_2f

    iget-object v3, p0, Lx5/f;->l:[J

    aget-wide v4, v3, v2

    iput-wide v4, p0, Lx5/f;->r0:J

    iget-object v4, p0, Lx5/f;->m:[J

    aget-wide v5, v4, v2

    iput-wide v5, p0, Lx5/f;->s0:J

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lx5/f;->t0:I

    const/4 v5, 0x1

    invoke-static {v3, v5, v3, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v0, p0, Lx5/f;->t0:I

    invoke-static {v4, v5, v4, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v0, p0, Lx5/f;->t0:I

    invoke-static {v1, v5, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {p0}, Lx5/f;->y()V

    goto :goto_0

    :cond_2f
    return-void
.end method

.method public abstract y()V
.end method

.method public abstract z(JJLx5/c;Ljava/nio/ByteBuffer;IIIJZZLcom/google/android/exoplayer2/Format;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation
.end method

###### Class x5.f.a (x5.f$a)
.class public final Lx5/f$a;
.super Ljava/lang/Exception;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Z

.field public final c:Lx5/e;

.field public final d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/Format;Lx5/i$b;ZI)V
    .registers 14

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Decoder init failed: ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "], "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v5, p1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    if-gez p4, :cond_1d

    const-string p1, "neg_"

    goto :goto_1f

    :cond_1d
    const-string p1, ""

    :goto_1f
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "com.google.android.exoplayer2.mediacodec.MediaCodecRenderer_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v7, 0x0

    move-object v2, p0

    move-object v4, p2

    move v6, p3

    invoke-direct/range {v2 .. v8}, Lx5/f$a;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;ZLx5/e;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;ZLx5/e;Ljava/lang/String;)V
    .registers 7

    invoke-direct {p0, p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iput-object p3, p0, Lx5/f$a;->a:Ljava/lang/String;

    iput-boolean p4, p0, Lx5/f$a;->b:Z

    iput-object p5, p0, Lx5/f$a;->c:Lx5/e;

    iput-object p6, p0, Lx5/f$a;->d:Ljava/lang/String;

    return-void
.end method
