###### Class i4.b (i4.b)
.class public final Li4/b;
.super Ljava/lang/Object;


# static fields
.field public static final g:[B


# instance fields
.field public final a:La5/e;

.field public final b:J

.field public c:J

.field public d:[B

.field public e:I

.field public f:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x1000

    new-array v0, v0, [B

    sput-object v0, Li4/b;->g:[B

    return-void
.end method

.method public constructor <init>(La5/e;JJ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li4/b;->a:La5/e;

    iput-wide p2, p0, Li4/b;->c:J

    iput-wide p4, p0, Li4/b;->b:J

    const/16 p1, 0x2000

    new-array p1, p1, [B

    iput-object p1, p0, Li4/b;->d:[B

    return-void
.end method


# virtual methods
.method public final a(IZ)Z
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget v0, p0, Li4/b;->e:I

    add-int/2addr v0, p1

    iget-object v1, p0, Li4/b;->d:[B

    array-length v2, v1

    if-le v0, v2, :cond_15

    array-length v2, v1

    mul-int/lit8 v2, v2, 0x2

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    iput-object v0, p0, Li4/b;->d:[B

    :cond_15
    iget v0, p0, Li4/b;->f:I

    iget v1, p0, Li4/b;->e:I

    sub-int/2addr v0, v1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    move v5, v0

    :goto_1f
    if-ge v5, p1, :cond_34

    iget-object v2, p0, Li4/b;->d:[B

    iget v3, p0, Li4/b;->e:I

    move-object v1, p0

    move v4, p1

    move v6, p2

    invoke-virtual/range {v1 .. v6}, Li4/b;->d([BIIIZ)I

    move-result v5

    const/4 p1, -0x1

    if-ne v5, p1, :cond_31

    const/4 p1, 0x0

    return p1

    :cond_31
    move p1, v4

    move p2, v6

    goto :goto_1f

    :cond_34
    move-object v1, p0

    move v4, p1

    iget p1, v1, Li4/b;->e:I

    add-int/2addr p1, v4

    iput p1, v1, Li4/b;->e:I

    iget p2, v1, Li4/b;->f:I

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v1, Li4/b;->f:I

    const/4 p1, 0x1

    return p1
.end method

.method public final b([BIIZ)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    invoke-virtual {p0, p3, p4}, Li4/b;->a(IZ)Z

    move-result p4

    if-nez p4, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    iget-object p4, p0, Li4/b;->d:[B

    iget v0, p0, Li4/b;->e:I

    sub-int/2addr v0, p3

    invoke-static {p4, v0, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 p1, 0x1

    return p1
.end method

.method public final c([BII)I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget v0, p0, Li4/b;->f:I

    const/4 v1, 0x0

    if-nez v0, :cond_6

    goto :goto_1c

    :cond_6
    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v2, p0, Li4/b;->d:[B

    invoke-static {v2, v1, p1, p2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v2, p0, Li4/b;->f:I

    sub-int/2addr v2, v0

    iput v2, p0, Li4/b;->f:I

    iput v1, p0, Li4/b;->e:I

    iget-object v3, p0, Li4/b;->d:[B

    invoke-static {v3, v0, v3, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move v1, v0

    :goto_1c
    if-nez v1, :cond_29

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    invoke-virtual/range {v2 .. v7}, Li4/b;->d([BIIIZ)I

    move-result v1

    goto :goto_2a

    :cond_29
    move-object v2, p0

    :goto_2a
    const/4 p1, -0x1

    if-eq v1, p1, :cond_33

    iget-wide p1, v2, Li4/b;->c:J

    int-to-long v3, v1

    add-long/2addr p1, v3

    iput-wide p1, v2, Li4/b;->c:J

    :cond_33
    return v1
.end method

.method public final d([BIIIZ)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_1e

    add-int/2addr p2, p4

    sub-int/2addr p3, p4

    iget-object v0, p0, Li4/b;->a:La5/e;

    invoke-interface {v0, p1, p2, p3}, La5/e;->read([BII)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_1c

    if-nez p4, :cond_16

    if-eqz p5, :cond_16

    return p2

    :cond_16
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_1c
    add-int/2addr p4, p1

    return p4

    :cond_1e
    new-instance p1, Ljava/lang/InterruptedException;

    invoke-direct {p1}, Ljava/lang/InterruptedException;-><init>()V

    throw p1
.end method

.method public final e([BIIZ)Z
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget v0, p0, Li4/b;->f:I

    const/4 v1, 0x0

    if-nez v0, :cond_7

    const/4 v0, 0x0

    goto :goto_1c

    :cond_7
    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v2, p0, Li4/b;->d:[B

    invoke-static {v2, v1, p1, p2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v2, p0, Li4/b;->f:I

    sub-int/2addr v2, v0

    iput v2, p0, Li4/b;->f:I

    iput v1, p0, Li4/b;->e:I

    iget-object v3, p0, Li4/b;->d:[B

    invoke-static {v3, v0, v3, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_1c
    move v6, v0

    :goto_1d
    const/4 v0, -0x1

    if-ge v6, p3, :cond_2c

    if-eq v6, v0, :cond_2c

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v7, p4

    invoke-virtual/range {v2 .. v7}, Li4/b;->d([BIIIZ)I

    move-result v6

    goto :goto_1d

    :cond_2c
    move-object v2, p0

    if-eq v6, v0, :cond_35

    iget-wide p1, v2, Li4/b;->c:J

    int-to-long p3, v6

    add-long/2addr p1, p3

    iput-wide p1, v2, Li4/b;->c:J

    :cond_35
    if-eq v6, v0, :cond_39

    const/4 p1, 0x1

    return p1

    :cond_39
    return v1
.end method

.method public final f(I)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget v0, p0, Li4/b;->f:I

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget v1, p0, Li4/b;->f:I

    sub-int/2addr v1, v0

    iput v1, p0, Li4/b;->f:I

    const/4 v2, 0x0

    iput v2, p0, Li4/b;->e:I

    iget-object v3, p0, Li4/b;->d:[B

    invoke-static {v3, v0, v3, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move v8, v0

    :goto_14
    const/4 v0, -0x1

    if-ge v8, p1, :cond_29

    if-eq v8, v0, :cond_29

    neg-int v6, v8

    add-int/lit16 v0, v8, 0x1000

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result v7

    sget-object v5, Li4/b;->g:[B

    const/4 v9, 0x0

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Li4/b;->d([BIIIZ)I

    move-result v8

    goto :goto_14

    :cond_29
    move-object v4, p0

    if-eq v8, v0, :cond_32

    iget-wide v0, v4, Li4/b;->c:J

    int-to-long v2, v8

    add-long/2addr v0, v2

    iput-wide v0, v4, Li4/b;->c:J

    :cond_32
    return-void
.end method
