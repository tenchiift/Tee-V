###### Class j6.f (j6.f)
.class public final Lj6/f;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/a0;


# instance fields
.field public final a:Lcom/google/android/exoplayer2/Format;

.field public final b:La6/b;

.field public c:[J

.field public d:Z

.field public e:Lk6/f;

.field public f:Z

.field public g:I

.field public h:J


# direct methods
.method public constructor <init>(Lk6/f;Lcom/google/android/exoplayer2/Format;Z)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lj6/f;->a:Lcom/google/android/exoplayer2/Format;

    iput-object p1, p0, Lj6/f;->e:Lk6/f;

    new-instance p2, La6/b;

    invoke-direct {p2}, La6/b;-><init>()V

    iput-object p2, p0, Lj6/f;->b:La6/b;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lj6/f;->h:J

    iget-object p2, p1, Lk6/f;->b:[J

    iput-object p2, p0, Lj6/f;->c:[J

    invoke-virtual {p0, p1, p3}, Lj6/f;->c(Lk6/f;Z)V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public final b(Lc5/p0;Lf5/g;I)I
    .registers 9

    iget v0, p0, Lj6/f;->g:I

    iget-object v1, p0, Lj6/f;->c:[J

    array-length v1, v1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_a

    const/4 v1, 0x1

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    const/4 v3, -0x4

    if-eqz v1, :cond_16

    iget-boolean v4, p0, Lj6/f;->d:Z

    if-nez v4, :cond_16

    const/4 p1, 0x4

    iput p1, p2, Lf5/a;->a:I

    return v3

    :cond_16
    and-int/lit8 p3, p3, 0x2

    if-nez p3, :cond_45

    iget-boolean p3, p0, Lj6/f;->f:Z

    if-nez p3, :cond_1f

    goto :goto_45

    :cond_1f
    if-eqz v1, :cond_23

    const/4 p1, -0x3

    return p1

    :cond_23
    add-int/lit8 p1, v0, 0x1

    iput p1, p0, Lj6/f;->g:I

    iget-object p1, p0, Lj6/f;->e:Lk6/f;

    iget-object p1, p1, Lk6/f;->a:[Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;

    aget-object p1, p1, v0

    iget-object p3, p0, Lj6/f;->b:La6/b;

    invoke-virtual {p3, p1}, La6/b;->a(Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;)[B

    move-result-object p1

    array-length p3, p1

    invoke-virtual {p2, p3}, Lf5/g;->i(I)V

    iget-object p3, p2, Lf5/g;->c:Ljava/nio/ByteBuffer;

    invoke-virtual {p3, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    iget-object p1, p0, Lj6/f;->c:[J

    aget-wide v0, p1, v0

    iput-wide v0, p2, Lf5/g;->e:J

    iput v2, p2, Lf5/a;->a:I

    return v3

    :cond_45
    :goto_45
    iget-object p2, p0, Lj6/f;->a:Lcom/google/android/exoplayer2/Format;

    iput-object p2, p1, Lc5/p0;->b:Lcom/google/android/exoplayer2/Format;

    iput-boolean v2, p0, Lj6/f;->f:Z

    const/4 p1, -0x5

    return p1
.end method

.method public final c(Lk6/f;Z)V
    .registers 12

    iget v0, p0, Lj6/f;->g:I

    const/4 v1, 0x1

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    if-nez v0, :cond_c

    move-wide v5, v2

    goto :goto_11

    :cond_c
    iget-object v4, p0, Lj6/f;->c:[J

    sub-int/2addr v0, v1

    aget-wide v5, v4, v0

    :goto_11
    iput-boolean p2, p0, Lj6/f;->d:Z

    iput-object p1, p0, Lj6/f;->e:Lk6/f;

    iget-object p1, p1, Lk6/f;->b:[J

    iput-object p1, p0, Lj6/f;->c:[J

    iget-wide v7, p0, Lj6/f;->h:J

    cmp-long p2, v7, v2

    if-eqz p2, :cond_32

    invoke-static {p1, v7, v8, v1}, Ld7/j0;->b([JJZ)I

    move-result p1

    iput p1, p0, Lj6/f;->g:I

    iget-boolean p2, p0, Lj6/f;->d:Z

    if-eqz p2, :cond_2f

    iget-object p2, p0, Lj6/f;->c:[J

    array-length p2, p2

    if-ne p1, p2, :cond_2f

    move-wide v2, v7

    :cond_2f
    iput-wide v2, p0, Lj6/f;->h:J

    return-void

    :cond_32
    cmp-long p2, v5, v2

    if-eqz p2, :cond_3d

    const/4 p2, 0x0

    invoke-static {p1, v5, v6, p2}, Ld7/j0;->b([JJZ)I

    move-result p1

    iput p1, p0, Lj6/f;->g:I

    :cond_3d
    return-void
.end method

.method public final e(J)I
    .registers 6

    iget v0, p0, Lj6/f;->g:I

    iget-object v1, p0, Lj6/f;->c:[J

    const/4 v2, 0x1

    invoke-static {v1, p1, p2, v2}, Ld7/j0;->b([JJZ)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget p2, p0, Lj6/f;->g:I

    sub-int p2, p1, p2

    iput p1, p0, Lj6/f;->g:I

    return p2
.end method

.method public final isReady()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
