###### Class f7.b (f7.b)
.class public final Lf7/b;
.super Lcom/google/android/exoplayer2/a;


# instance fields
.field public final a:Lf5/g;

.field public final b:Ld7/x;

.field public c:J

.field public d:Lf7/a;

.field public e:J


# direct methods
.method public constructor <init>()V
    .registers 4

    const/4 v0, 0x6

    invoke-direct {p0, v0}, Lcom/google/android/exoplayer2/a;-><init>(I)V

    new-instance v0, Lf5/g;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lf5/g;-><init>(II)V

    iput-object v0, p0, Lf7/b;->a:Lf5/g;

    new-instance v0, Ld7/x;

    invoke-direct {v0}, Ld7/x;-><init>()V

    iput-object v0, p0, Lf7/b;->b:Ld7/x;

    return-void
.end method


# virtual methods
.method public final getName()Ljava/lang/String;
    .registers 2

    const-string v0, "CameraMotionRenderer"

    return-object v0
.end method

.method public final handleMessage(ILjava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    const/4 v0, 0x7

    if-ne p1, v0, :cond_8

    check-cast p2, Lf7/a;

    iput-object p2, p0, Lf7/b;->d:Lf7/a;

    return-void

    :cond_8
    invoke-super {p0, p1, p2}, Lcom/google/android/exoplayer2/a;->handleMessage(ILjava/lang/Object;)V

    return-void
.end method

.method public final isReady()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final onDisabled()V
    .registers 2

    iget-object v0, p0, Lf7/b;->d:Lf7/a;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lf7/a;->c()V

    :cond_7
    return-void
.end method

.method public final onPositionReset(JZ)V
    .registers 4

    const-wide/high16 p1, -0x8000000000000000L

    iput-wide p1, p0, Lf7/b;->e:J

    iget-object p1, p0, Lf7/b;->d:Lf7/a;

    if-eqz p1, :cond_b

    invoke-interface {p1}, Lf7/a;->c()V

    :cond_b
    return-void
.end method

.method public final onStreamChanged([Lcom/google/android/exoplayer2/Format;JJ)V
    .registers 6

    iput-wide p4, p0, Lf7/b;->c:J

    return-void
.end method

.method public final render(JJ)V
    .registers 9

    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->hasReadStreamToEnd()Z

    move-result p3

    if-nez p3, :cond_82

    iget-wide p3, p0, Lf7/b;->e:J

    const-wide/32 v0, 0x186a0

    add-long/2addr v0, p1

    cmp-long v2, p3, v0

    if-gez v2, :cond_82

    iget-object p3, p0, Lf7/b;->a:Lf5/g;

    invoke-virtual {p3}, Lf5/g;->f()V

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->getFormatHolder()Lc5/p0;

    move-result-object p4

    const/4 v0, 0x0

    invoke-virtual {p0, p4, p3, v0}, Lcom/google/android/exoplayer2/a;->readSource(Lc5/p0;Lf5/g;I)I

    move-result p4

    const/4 v1, -0x4

    if-ne p4, v1, :cond_82

    const/4 p4, 0x4

    invoke-virtual {p3, p4}, Lf5/a;->g(I)Z

    move-result v1

    if-eqz v1, :cond_29

    goto :goto_82

    :cond_29
    iget-wide v1, p3, Lf5/g;->e:J

    iput-wide v1, p0, Lf7/b;->e:J

    iget-object v1, p0, Lf7/b;->d:Lf7/a;

    if-eqz v1, :cond_0

    const/high16 v1, -0x80000000

    invoke-virtual {p3, v1}, Lf5/a;->g(I)Z

    move-result v1

    if-eqz v1, :cond_3a

    goto :goto_0

    :cond_3a
    invoke-virtual {p3}, Lf5/g;->j()V

    iget-object p3, p3, Lf5/g;->c:Ljava/nio/ByteBuffer;

    sget v1, Ld7/j0;->a:I

    invoke-virtual {p3}, Ljava/nio/Buffer;->remaining()I

    move-result v1

    const/16 v2, 0x10

    if-eq v1, v2, :cond_4b

    const/4 p3, 0x0

    goto :goto_73

    :cond_4b
    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {p3}, Ljava/nio/Buffer;->limit()I

    move-result v2

    iget-object v3, p0, Lf7/b;->b:Ld7/x;

    invoke-virtual {v3, v2, v1}, Ld7/x;->y(I[B)V

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result p3

    add-int/2addr p3, p4

    invoke-virtual {v3, p3}, Ld7/x;->A(I)V

    const/4 p3, 0x3

    new-array p4, p3, [F

    :goto_63
    if-ge v0, p3, :cond_72

    invoke-virtual {v3}, Ld7/x;->f()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    aput v1, p4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_63

    :cond_72
    move-object p3, p4

    :goto_73
    if-nez p3, :cond_76

    goto :goto_0

    :cond_76
    iget-object p4, p0, Lf7/b;->d:Lf7/a;

    iget-wide v0, p0, Lf7/b;->e:J

    iget-wide v2, p0, Lf7/b;->c:J

    sub-long/2addr v0, v2

    invoke-interface {p4, v0, v1, p3}, Lf7/a;->b(J[F)V

    goto/16 :goto_0

    :cond_82
    :goto_82
    return-void
.end method

.method public final supportsFormat(Lcom/google/android/exoplayer2/Format;)I
    .registers 3

    const-string v0, "application/x-camera-motion"

    iget-object p1, p1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 p1, 0x4

    return p1

    :cond_c
    const/4 p1, 0x0

    return p1
.end method
