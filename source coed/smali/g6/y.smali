###### Class g6.y (g6.y)
.class public final Lg6/y;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lc7/m;

.field public final b:I

.field public final c:Ld7/x;

.field public d:Lg6/y$a;

.field public e:Lg6/y$a;

.field public f:Lg6/y$a;

.field public g:J


# direct methods
.method public constructor <init>(Lc7/m;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg6/y;->a:Lc7/m;

    iget p1, p1, Lc7/m;->b:I

    iput p1, p0, Lg6/y;->b:I

    new-instance v0, Ld7/x;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Ld7/x;-><init>(I)V

    iput-object v0, p0, Lg6/y;->c:Ld7/x;

    new-instance v0, Lg6/y$a;

    const-wide/16 v1, 0x0

    invoke-direct {v0, p1, v1, v2}, Lg6/y$a;-><init>(IJ)V

    iput-object v0, p0, Lg6/y;->d:Lg6/y$a;

    iput-object v0, p0, Lg6/y;->e:Lg6/y$a;

    iput-object v0, p0, Lg6/y;->f:Lg6/y$a;

    return-void
.end method

.method public static d(Lg6/y$a;JLjava/nio/ByteBuffer;I)Lg6/y$a;
    .registers 10

    :goto_0
    iget-wide v0, p0, Lg6/y$a;->b:J

    cmp-long v2, p1, v0

    if-ltz v2, :cond_9

    iget-object p0, p0, Lg6/y$a;->e:Lg6/y$a;

    goto :goto_0

    :cond_9
    :goto_9
    if-lez p4, :cond_2e

    iget-wide v0, p0, Lg6/y$a;->b:J

    sub-long/2addr v0, p1

    long-to-int v1, v0

    invoke-static {p4, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lg6/y$a;->d:Lc7/a;

    iget-object v2, v1, Lc7/a;->a:[B

    iget-wide v3, p0, Lg6/y$a;->a:J

    sub-long v3, p1, v3

    long-to-int v4, v3

    iget v1, v1, Lc7/a;->b:I

    add-int/2addr v4, v1

    invoke-virtual {p3, v2, v4, v0}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    sub-int/2addr p4, v0

    int-to-long v0, v0

    add-long/2addr p1, v0

    iget-wide v0, p0, Lg6/y$a;->b:J

    cmp-long v2, p1, v0

    if-nez v2, :cond_9

    iget-object p0, p0, Lg6/y$a;->e:Lg6/y$a;

    goto :goto_9

    :cond_2e
    return-object p0
.end method

.method public static e(Lg6/y$a;J[BI)Lg6/y$a;
    .registers 11

    :goto_0
    iget-wide v0, p0, Lg6/y$a;->b:J

    cmp-long v2, p1, v0

    if-ltz v2, :cond_9

    iget-object p0, p0, Lg6/y$a;->e:Lg6/y$a;

    goto :goto_0

    :cond_9
    move v0, p4

    :cond_a
    :goto_a
    if-lez v0, :cond_31

    iget-wide v1, p0, Lg6/y$a;->b:J

    sub-long/2addr v1, p1

    long-to-int v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v2, p0, Lg6/y$a;->d:Lc7/a;

    iget-object v3, v2, Lc7/a;->a:[B

    iget-wide v4, p0, Lg6/y$a;->a:J

    sub-long v4, p1, v4

    long-to-int v5, v4

    iget v2, v2, Lc7/a;->b:I

    add-int/2addr v5, v2

    sub-int v2, p4, v0

    invoke-static {v3, v5, p3, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sub-int/2addr v0, v1

    int-to-long v1, v1

    add-long/2addr p1, v1

    iget-wide v1, p0, Lg6/y$a;->b:J

    cmp-long v3, p1, v1

    if-nez v3, :cond_a

    iget-object p0, p0, Lg6/y$a;->e:Lg6/y$a;

    goto :goto_a

    :cond_31
    return-object p0
.end method

.method public static f(Lg6/y$a;Lf5/g;Lg6/z$a;Ld7/x;)Lg6/y$a;
    .registers 16

    const/high16 v0, 0x40000000    # 2.0f

    invoke-virtual {p1, v0}, Lf5/a;->g(I)Z

    move-result v0

    if-eqz v0, :cond_d6

    iget-wide v0, p2, Lg6/z$a;->b:J

    const/4 v2, 0x1

    invoke-virtual {p3, v2}, Ld7/x;->x(I)V

    iget-object v3, p3, Ld7/x;->a:[B

    invoke-static {p0, v0, v1, v3, v2}, Lg6/y;->e(Lg6/y$a;J[BI)Lg6/y$a;

    move-result-object p0

    const-wide/16 v3, 0x1

    add-long/2addr v0, v3

    iget-object v3, p3, Ld7/x;->a:[B

    const/4 v4, 0x0

    aget-byte v3, v3, v4

    and-int/lit16 v5, v3, 0x80

    if-eqz v5, :cond_22

    const/4 v5, 0x1

    goto :goto_23

    :cond_22
    const/4 v5, 0x0

    :goto_23
    and-int/lit8 v3, v3, 0x7f

    iget-object v6, p1, Lf5/g;->b:Lf5/c;

    iget-object v7, v6, Lf5/c;->a:[B

    if-nez v7, :cond_32

    const/16 v7, 0x10

    new-array v7, v7, [B

    iput-object v7, v6, Lf5/c;->a:[B

    goto :goto_35

    :cond_32
    invoke-static {v7, v4}, Ljava/util/Arrays;->fill([BB)V

    :goto_35
    iget-object v7, v6, Lf5/c;->a:[B

    invoke-static {p0, v0, v1, v7, v3}, Lg6/y;->e(Lg6/y$a;J[BI)Lg6/y$a;

    move-result-object p0

    int-to-long v7, v3

    add-long/2addr v0, v7

    if-eqz v5, :cond_50

    const/4 v2, 0x2

    invoke-virtual {p3, v2}, Ld7/x;->x(I)V

    iget-object v3, p3, Ld7/x;->a:[B

    invoke-static {p0, v0, v1, v3, v2}, Lg6/y;->e(Lg6/y$a;J[BI)Lg6/y$a;

    move-result-object p0

    const-wide/16 v2, 0x2

    add-long/2addr v0, v2

    invoke-virtual {p3}, Ld7/x;->v()I

    move-result v2

    :cond_50
    iget-object v3, v6, Lf5/c;->c:[I

    if-eqz v3, :cond_57

    array-length v7, v3

    if-ge v7, v2, :cond_59

    :cond_57
    new-array v3, v2, [I

    :cond_59
    iget-object v7, v6, Lf5/c;->d:[I

    if-eqz v7, :cond_60

    array-length v8, v7

    if-ge v8, v2, :cond_62

    :cond_60
    new-array v7, v2, [I

    :cond_62
    if-eqz v5, :cond_85

    mul-int/lit8 v5, v2, 0x6

    invoke-virtual {p3, v5}, Ld7/x;->x(I)V

    iget-object v8, p3, Ld7/x;->a:[B

    invoke-static {p0, v0, v1, v8, v5}, Lg6/y;->e(Lg6/y$a;J[BI)Lg6/y$a;

    move-result-object p0

    int-to-long v8, v5

    add-long/2addr v0, v8

    invoke-virtual {p3, v4}, Ld7/x;->A(I)V

    :goto_74
    if-ge v4, v2, :cond_91

    invoke-virtual {p3}, Ld7/x;->v()I

    move-result v5

    aput v5, v3, v4

    invoke-virtual {p3}, Ld7/x;->t()I

    move-result v5

    aput v5, v7, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_74

    :cond_85
    aput v4, v3, v4

    iget v5, p2, Lg6/z$a;->a:I

    iget-wide v8, p2, Lg6/z$a;->b:J

    sub-long v8, v0, v8

    long-to-int v9, v8

    sub-int/2addr v5, v9

    aput v5, v7, v4

    :cond_91
    iget-object v4, p2, Lg6/z$a;->c:Ll5/w$a;

    sget v5, Ld7/j0;->a:I

    iget-object v5, v4, Ll5/w$a;->b:[B

    iget-object v8, v6, Lf5/c;->a:[B

    iget v9, v4, Ll5/w$a;->a:I

    iget v10, v4, Ll5/w$a;->c:I

    iget v4, v4, Ll5/w$a;->d:I

    iput v2, v6, Lf5/c;->e:I

    iput-object v3, v6, Lf5/c;->c:[I

    iput-object v7, v6, Lf5/c;->d:[I

    iput-object v5, v6, Lf5/c;->b:[B

    iput-object v8, v6, Lf5/c;->a:[B

    iput v10, v6, Lf5/c;->f:I

    iput v4, v6, Lf5/c;->g:I

    iget-object v11, v6, Lf5/c;->h:Landroid/media/MediaCodec$CryptoInfo;

    iput v2, v11, Landroid/media/MediaCodec$CryptoInfo;->numSubSamples:I

    iput-object v3, v11, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfClearData:[I

    iput-object v7, v11, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfEncryptedData:[I

    iput-object v5, v11, Landroid/media/MediaCodec$CryptoInfo;->key:[B

    iput-object v8, v11, Landroid/media/MediaCodec$CryptoInfo;->iv:[B

    iput v9, v11, Landroid/media/MediaCodec$CryptoInfo;->mode:I

    sget v2, Ld7/j0;->a:I

    const/16 v3, 0x18

    if-lt v2, v3, :cond_c9

    iget-object v2, v6, Lf5/c;->i:Lf5/c$a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v10, v4}, Lf5/c$a;->a(Lf5/c$a;II)V

    :cond_c9
    iget-wide v2, p2, Lg6/z$a;->b:J

    sub-long/2addr v0, v2

    long-to-int v1, v0

    int-to-long v4, v1

    add-long/2addr v2, v4

    iput-wide v2, p2, Lg6/z$a;->b:J

    iget v0, p2, Lg6/z$a;->a:I

    sub-int/2addr v0, v1

    iput v0, p2, Lg6/z$a;->a:I

    :cond_d6
    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Lf5/a;->g(I)Z

    move-result v0

    if-eqz v0, :cond_132

    const/4 v0, 0x4

    invoke-virtual {p3, v0}, Ld7/x;->x(I)V

    iget-wide v1, p2, Lg6/z$a;->b:J

    iget-object v3, p3, Ld7/x;->a:[B

    invoke-static {p0, v1, v2, v3, v0}, Lg6/y;->e(Lg6/y$a;J[BI)Lg6/y$a;

    move-result-object p0

    invoke-virtual {p3}, Ld7/x;->t()I

    move-result p3

    iget-wide v1, p2, Lg6/z$a;->b:J

    const-wide/16 v3, 0x4

    add-long/2addr v1, v3

    iput-wide v1, p2, Lg6/z$a;->b:J

    iget v1, p2, Lg6/z$a;->a:I

    sub-int/2addr v1, v0

    iput v1, p2, Lg6/z$a;->a:I

    invoke-virtual {p1, p3}, Lf5/g;->i(I)V

    iget-wide v0, p2, Lg6/z$a;->b:J

    iget-object v2, p1, Lf5/g;->c:Ljava/nio/ByteBuffer;

    invoke-static {p0, v0, v1, v2, p3}, Lg6/y;->d(Lg6/y$a;JLjava/nio/ByteBuffer;I)Lg6/y$a;

    move-result-object p0

    iget-wide v0, p2, Lg6/z$a;->b:J

    int-to-long v2, p3

    add-long/2addr v0, v2

    iput-wide v0, p2, Lg6/z$a;->b:J

    iget v0, p2, Lg6/z$a;->a:I

    sub-int/2addr v0, p3

    iput v0, p2, Lg6/z$a;->a:I

    iget-object p3, p1, Lf5/g;->f:Ljava/nio/ByteBuffer;

    if-eqz p3, :cond_121

    invoke-virtual {p3}, Ljava/nio/Buffer;->capacity()I

    move-result p3

    if-ge p3, v0, :cond_11b

    goto :goto_121

    :cond_11b
    iget-object p3, p1, Lf5/g;->f:Ljava/nio/ByteBuffer;

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    goto :goto_127

    :cond_121
    :goto_121
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p3

    iput-object p3, p1, Lf5/g;->f:Ljava/nio/ByteBuffer;

    :goto_127
    iget-wide v0, p2, Lg6/z$a;->b:J

    iget-object p1, p1, Lf5/g;->f:Ljava/nio/ByteBuffer;

    iget p2, p2, Lg6/z$a;->a:I

    invoke-static {p0, v0, v1, p1, p2}, Lg6/y;->d(Lg6/y$a;JLjava/nio/ByteBuffer;I)Lg6/y$a;

    move-result-object p0

    return-object p0

    :cond_132
    iget p3, p2, Lg6/z$a;->a:I

    invoke-virtual {p1, p3}, Lf5/g;->i(I)V

    iget-wide v0, p2, Lg6/z$a;->b:J

    iget-object p1, p1, Lf5/g;->c:Ljava/nio/ByteBuffer;

    iget p2, p2, Lg6/z$a;->a:I

    invoke-static {p0, v0, v1, p1, p2}, Lg6/y;->d(Lg6/y$a;JLjava/nio/ByteBuffer;I)Lg6/y$a;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(Lg6/y$a;)V
    .registers 8

    iget-boolean v0, p1, Lg6/y$a;->c:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lg6/y;->f:Lg6/y$a;

    iget-boolean v1, v0, Lg6/y$a;->c:Z

    iget-wide v2, v0, Lg6/y$a;->a:J

    iget-wide v4, p1, Lg6/y$a;->a:J

    sub-long/2addr v2, v4

    long-to-int v0, v2

    iget v2, p0, Lg6/y;->b:I

    div-int/2addr v0, v2

    add-int/2addr v0, v1

    new-array v1, v0, [Lc7/a;

    const/4 v2, 0x0

    :goto_16
    if-ge v2, v0, :cond_27

    iget-object v3, p1, Lg6/y$a;->d:Lc7/a;

    aput-object v3, v1, v2

    const/4 v3, 0x0

    iput-object v3, p1, Lg6/y$a;->d:Lc7/a;

    iget-object v4, p1, Lg6/y$a;->e:Lg6/y$a;

    iput-object v3, p1, Lg6/y$a;->e:Lg6/y$a;

    add-int/lit8 v2, v2, 0x1

    move-object p1, v4

    goto :goto_16

    :cond_27
    iget-object p1, p0, Lg6/y;->a:Lc7/m;

    invoke-virtual {p1, v1}, Lc7/m;->a([Lc7/a;)V

    return-void
.end method

.method public final b(J)V
    .registers 7

    const-wide/16 v0, -0x1

    cmp-long v2, p1, v0

    if-nez v2, :cond_7

    goto :goto_38

    :cond_7
    :goto_7
    iget-object v0, p0, Lg6/y;->d:Lg6/y$a;

    iget-wide v1, v0, Lg6/y$a;->b:J

    cmp-long v3, p1, v1

    if-ltz v3, :cond_2c

    iget-object v1, p0, Lg6/y;->a:Lc7/m;

    iget-object v0, v0, Lg6/y$a;->d:Lc7/a;

    monitor-enter v1

    :try_start_14
    iget-object v2, v1, Lc7/m;->d:[Lc7/a;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-virtual {v1, v2}, Lc7/m;->a([Lc7/a;)V
    :try_end_1c
    .catchall {:try_start_14 .. :try_end_1c} :catchall_29

    monitor-exit v1

    iget-object v0, p0, Lg6/y;->d:Lg6/y$a;

    const/4 v1, 0x0

    iput-object v1, v0, Lg6/y$a;->d:Lc7/a;

    iget-object v2, v0, Lg6/y$a;->e:Lg6/y$a;

    iput-object v1, v0, Lg6/y$a;->e:Lg6/y$a;

    iput-object v2, p0, Lg6/y;->d:Lg6/y$a;

    goto :goto_7

    :catchall_29
    move-exception p1

    :try_start_2a
    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_29

    throw p1

    :cond_2c
    iget-object p1, p0, Lg6/y;->e:Lg6/y$a;

    iget-wide p1, p1, Lg6/y$a;->a:J

    iget-wide v1, v0, Lg6/y$a;->a:J

    cmp-long v3, p1, v1

    if-gez v3, :cond_38

    iput-object v0, p0, Lg6/y;->e:Lg6/y$a;

    :cond_38
    :goto_38
    return-void
.end method

.method public final c(I)I
    .registers 9

    iget-object v0, p0, Lg6/y;->f:Lg6/y$a;

    iget-boolean v1, v0, Lg6/y$a;->c:Z

    if-nez v1, :cond_46

    iget-object v1, p0, Lg6/y;->a:Lc7/m;

    monitor-enter v1

    :try_start_9
    iget v2, v1, Lc7/m;->f:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, v1, Lc7/m;->f:I

    iget v2, v1, Lc7/m;->g:I

    if-lez v2, :cond_27

    iget-object v4, v1, Lc7/m;->h:[Lc7/a;

    sub-int/2addr v2, v3

    iput v2, v1, Lc7/m;->g:I

    aget-object v2, v4, v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v1, Lc7/m;->h:[Lc7/a;

    iget v5, v1, Lc7/m;->g:I

    const/4 v6, 0x0

    aput-object v6, v4, v5

    goto :goto_31

    :catchall_25
    move-exception p1

    goto :goto_44

    :cond_27
    new-instance v2, Lc7/a;

    iget v4, v1, Lc7/m;->b:I

    new-array v4, v4, [B

    const/4 v5, 0x0

    invoke-direct {v2, v4, v5}, Lc7/a;-><init>([BI)V
    :try_end_31
    .catchall {:try_start_9 .. :try_end_31} :catchall_25

    :goto_31
    monitor-exit v1

    new-instance v1, Lg6/y$a;

    iget-object v4, p0, Lg6/y;->f:Lg6/y$a;

    iget-wide v4, v4, Lg6/y$a;->b:J

    iget v6, p0, Lg6/y;->b:I

    invoke-direct {v1, v6, v4, v5}, Lg6/y$a;-><init>(IJ)V

    iput-object v2, v0, Lg6/y$a;->d:Lc7/a;

    iput-object v1, v0, Lg6/y$a;->e:Lg6/y$a;

    iput-boolean v3, v0, Lg6/y$a;->c:Z

    goto :goto_46

    :goto_44
    :try_start_44
    monitor-exit v1
    :try_end_45
    .catchall {:try_start_44 .. :try_end_45} :catchall_25

    throw p1

    :cond_46
    :goto_46
    iget-object v0, p0, Lg6/y;->f:Lg6/y$a;

    iget-wide v0, v0, Lg6/y$a;->b:J

    iget-wide v2, p0, Lg6/y;->g:J

    sub-long/2addr v0, v2

    long-to-int v1, v0

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

###### Class g6.y.a (g6.y$a)
.class public final Lg6/y$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:J

.field public final b:J

.field public c:Z

.field public d:Lc7/a;

.field public e:Lg6/y$a;


# direct methods
.method public constructor <init>(IJ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p2, p0, Lg6/y$a;->a:J

    int-to-long v0, p1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lg6/y$a;->b:J

    return-void
.end method
