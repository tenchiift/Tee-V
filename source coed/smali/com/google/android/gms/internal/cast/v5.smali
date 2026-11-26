###### Class com.google.android.gms.internal.cast.v5 (com.google.android.gms.internal.cast.v5)
.class public final Lcom/google/android/gms/internal/cast/v5;
.super Lcom/google/android/gms/internal/cast/x5;


# instance fields
.field public final f:[B

.field public final g:I

.field public h:I


# direct methods
.method public constructor <init>([BI)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    array-length v0, p1

    sub-int v1, v0, p2

    or-int/2addr v1, p2

    const/4 v2, 0x0

    if-ltz v1, :cond_11

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/v5;->f:[B

    iput v2, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    iput p2, p0, Lcom/google/android/gms/internal/cast/v5;->g:I

    return-void

    :cond_11
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    aput-object p2, v3, v0

    const-string p2, "Array range is invalid. Buffer.length=%d, offset=%d, length=%d"

    invoke-static {p2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final g(B)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/v5;->f:[B

    iget v1, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    aput-byte p1, v0, v1
    :try_end_a
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_a} :catch_b

    return-void

    :catch_b
    move-exception p1

    new-instance v0, Lcom/google/android/gms/internal/cast/w5;

    iget v1, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/google/android/gms/internal/cast/v5;->g:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v1, v5, v6

    aput-object v2, v5, v3

    const/4 v1, 0x2

    aput-object v4, v5, v1

    const-string v1, "Pos: %d, limit: %d, len: %d"

    invoke-static {v1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/google/android/gms/internal/cast/w5;-><init>(Ljava/lang/String;Ljava/lang/IndexOutOfBoundsException;)V

    throw v0
.end method

.method public final h(I[B)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/google/android/gms/internal/cast/v5;->f:[B

    iget v2, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    invoke-static {p2, v0, v1, v2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p2, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/google/android/gms/internal/cast/v5;->h:I
    :try_end_d
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_d} :catch_e

    return-void

    :catch_e
    move-exception p2

    new-instance v1, Lcom/google/android/gms/internal/cast/w5;

    iget v2, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Lcom/google/android/gms/internal/cast/v5;->g:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v2, v4, v0

    const/4 v0, 0x1

    aput-object v3, v4, v0

    const/4 v0, 0x2

    aput-object p1, v4, v0

    const-string p1, "Pos: %d, limit: %d, len: %d"

    invoke-static {p1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, p2}, Lcom/google/android/gms/internal/cast/w5;-><init>(Ljava/lang/String;Ljava/lang/IndexOutOfBoundsException;)V

    throw v1
.end method

.method public final i(IZ)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    shl-int/lit8 p1, p1, 0x3

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/v5;->t(I)V

    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/cast/v5;->g(B)V

    return-void
.end method

.method public final j(ILcom/google/android/gms/internal/cast/u5;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    shl-int/lit8 p1, p1, 0x3

    or-int/lit8 p1, p1, 0x2

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/v5;->t(I)V

    invoke-virtual {p2}, Lcom/google/android/gms/internal/cast/u5;->u()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/v5;->t(I)V

    invoke-virtual {p2, p0}, Lcom/google/android/gms/internal/cast/u5;->z(Lcom/google/android/gms/internal/cast/x5;)V

    return-void
.end method

.method public final k(II)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    shl-int/lit8 p1, p1, 0x3

    or-int/lit8 p1, p1, 0x5

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/v5;->t(I)V

    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/cast/v5;->l(I)V

    return-void
.end method

.method public final l(I)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/v5;->f:[B

    iget v1, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    and-int/lit16 v3, p1, 0xff

    int-to-byte v3, v3

    aput-byte v3, v0, v1

    add-int/lit8 v3, v1, 0x2

    iput v3, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    shr-int/lit8 v4, p1, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v0, v2

    add-int/lit8 v2, v1, 0x3

    iput v2, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    shr-int/lit8 v4, p1, 0x10

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v0, v3

    add-int/lit8 v1, v1, 0x4

    iput v1, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    shr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    aput-byte p1, v0, v2
    :try_end_2e
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p1

    new-instance v0, Lcom/google/android/gms/internal/cast/w5;

    iget v1, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/google/android/gms/internal/cast/v5;->g:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v1, v5, v6

    aput-object v2, v5, v3

    const/4 v1, 0x2

    aput-object v4, v5, v1

    const-string v1, "Pos: %d, limit: %d, len: %d"

    invoke-static {v1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/google/android/gms/internal/cast/w5;-><init>(Ljava/lang/String;Ljava/lang/IndexOutOfBoundsException;)V

    throw v0
.end method

.method public final m(IJ)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    shl-int/lit8 p1, p1, 0x3

    or-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/v5;->t(I)V

    invoke-virtual {p0, p2, p3}, Lcom/google/android/gms/internal/cast/v5;->n(J)V

    return-void
.end method

.method public final n(J)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/v5;->f:[B

    iget v1, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    long-to-int v3, p1

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v0, v1

    add-int/lit8 v3, v1, 0x2

    iput v3, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    const/16 v4, 0x8

    shr-long v5, p1, v4

    long-to-int v6, v5

    and-int/lit16 v5, v6, 0xff

    int-to-byte v5, v5

    aput-byte v5, v0, v2

    add-int/lit8 v2, v1, 0x3

    iput v2, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    const/16 v5, 0x10

    shr-long v5, p1, v5

    long-to-int v6, v5

    and-int/lit16 v5, v6, 0xff

    int-to-byte v5, v5

    aput-byte v5, v0, v3

    add-int/lit8 v3, v1, 0x4

    iput v3, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    const/16 v5, 0x18

    shr-long v5, p1, v5

    long-to-int v6, v5

    and-int/lit16 v5, v6, 0xff

    int-to-byte v5, v5

    aput-byte v5, v0, v2

    add-int/lit8 v2, v1, 0x5

    iput v2, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    const/16 v5, 0x20

    shr-long v5, p1, v5

    long-to-int v6, v5

    and-int/lit16 v5, v6, 0xff

    int-to-byte v5, v5

    aput-byte v5, v0, v3

    add-int/lit8 v3, v1, 0x6

    iput v3, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    const/16 v5, 0x28

    shr-long v5, p1, v5

    long-to-int v6, v5

    and-int/lit16 v5, v6, 0xff

    int-to-byte v5, v5

    aput-byte v5, v0, v2

    add-int/lit8 v2, v1, 0x7

    iput v2, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    const/16 v5, 0x30

    shr-long v5, p1, v5

    long-to-int v6, v5

    and-int/lit16 v5, v6, 0xff

    int-to-byte v5, v5

    aput-byte v5, v0, v3

    add-int/2addr v1, v4

    iput v1, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    const/16 v1, 0x38

    shr-long/2addr p1, v1

    long-to-int p2, p1

    and-int/lit16 p1, p2, 0xff

    int-to-byte p1, p1

    aput-byte p1, v0, v2
    :try_end_6e
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_6e} :catch_6f

    return-void

    :catch_6f
    move-exception p1

    new-instance p2, Lcom/google/android/gms/internal/cast/w5;

    iget v0, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/google/android/gms/internal/cast/v5;->g:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    aput-object v1, v4, v2

    const/4 v0, 0x2

    aput-object v3, v4, v0

    const-string v0, "Pos: %d, limit: %d, len: %d"

    invoke-static {v0, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Lcom/google/android/gms/internal/cast/w5;-><init>(Ljava/lang/String;Ljava/lang/IndexOutOfBoundsException;)V

    throw p2
.end method

.method public final o(II)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    shl-int/lit8 p1, p1, 0x3

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/v5;->t(I)V

    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/cast/v5;->p(I)V

    return-void
.end method

.method public final p(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_6

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/v5;->t(I)V

    return-void

    :cond_6
    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cast/v5;->v(J)V

    return-void
.end method

.method public final q(ILjava/lang/String;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    shl-int/lit8 p1, p1, 0x3

    or-int/lit8 p1, p1, 0x2

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/v5;->t(I)V

    iget p1, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    :try_start_9
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    mul-int/lit8 v0, v0, 0x3

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v1}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result v1
    :try_end_1b
    .catch Lcom/google/android/gms/internal/cast/q8; {:try_start_9 .. :try_end_1b} :catch_38
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_9 .. :try_end_1b} :catch_35

    iget v2, p0, Lcom/google/android/gms/internal/cast/v5;->g:I

    iget-object v3, p0, Lcom/google/android/gms/internal/cast/v5;->f:[B

    if-ne v1, v0, :cond_3b

    add-int v0, p1, v1

    :try_start_23
    iput v0, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    sub-int/2addr v2, v0

    invoke-static {v0, v2, p2, v3}, Lcom/google/android/gms/internal/cast/r8;->b(IILjava/lang/String;[B)I

    move-result v0

    iput p1, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    sub-int v2, v0, p1

    sub-int/2addr v2, v1

    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/cast/v5;->t(I)V

    iput v0, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    return-void

    :catch_35
    move-exception v0

    move-object p1, v0

    goto :goto_4c

    :catch_38
    move-exception v0

    move-object v6, v0

    goto :goto_52

    :cond_3b
    invoke-static {p2}, Lcom/google/android/gms/internal/cast/r8;->c(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/cast/v5;->t(I)V

    iget v0, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    sub-int/2addr v2, v0

    invoke-static {v0, v2, p2, v3}, Lcom/google/android/gms/internal/cast/r8;->b(IILjava/lang/String;[B)I

    move-result v0

    iput v0, p0, Lcom/google/android/gms/internal/cast/v5;->h:I
    :try_end_4b
    .catch Lcom/google/android/gms/internal/cast/q8; {:try_start_23 .. :try_end_4b} :catch_38
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_23 .. :try_end_4b} :catch_35

    return-void

    :goto_4c
    new-instance p2, Lcom/google/android/gms/internal/cast/w5;

    invoke-direct {p2, p1}, Lcom/google/android/gms/internal/cast/w5;-><init>(Ljava/lang/IndexOutOfBoundsException;)V

    throw p2

    :goto_52
    iput p1, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v4, "inefficientWriteStringNoTag"

    const-string v5, "Converting ill-formed UTF-16. Your Protocol Buffer will not round trip correctly!"

    sget-object v1, Lcom/google/android/gms/internal/cast/x5;->d:Ljava/util/logging/Logger;

    const-string v3, "com.google.protobuf.CodedOutputStream"

    invoke-virtual/range {v1 .. v6}, Ljava/util/logging/Logger;->logp(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    sget-object p1, Lcom/google/android/gms/internal/cast/p6;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    :try_start_67
    array-length p2, p1

    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/cast/v5;->t(I)V

    invoke-virtual {p0, p2, p1}, Lcom/google/android/gms/internal/cast/v5;->h(I[B)V
    :try_end_6e
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_67 .. :try_end_6e} :catch_72
    .catch Lcom/google/android/gms/internal/cast/w5; {:try_start_67 .. :try_end_6e} :catch_6f

    return-void

    :catch_6f
    move-exception v0

    move-object p1, v0

    goto :goto_75

    :catch_72
    move-exception v0

    move-object p1, v0

    goto :goto_76

    :goto_75
    throw p1

    :goto_76
    new-instance p2, Lcom/google/android/gms/internal/cast/w5;

    invoke-direct {p2, p1}, Lcom/google/android/gms/internal/cast/w5;-><init>(Ljava/lang/IndexOutOfBoundsException;)V

    throw p2
.end method

.method public final r(II)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    shl-int/lit8 p1, p1, 0x3

    or-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/v5;->t(I)V

    return-void
.end method

.method public final s(II)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    shl-int/lit8 p1, p1, 0x3

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/v5;->t(I)V

    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/cast/v5;->t(I)V

    return-void
.end method

.method public final t(I)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-boolean v0, Lcom/google/android/gms/internal/cast/x5;->e:Z

    if-eqz v0, :cond_6

    sget v0, Lcom/google/android/gms/internal/cast/p5;->a:I

    :cond_6
    :goto_6
    and-int/lit8 v0, p1, -0x80

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/v5;->f:[B

    if-nez v0, :cond_18

    :try_start_c
    iget v0, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    int-to-byte p1, p1

    aput-byte p1, v1, v0

    return-void

    :catch_16
    move-exception p1

    goto :goto_28

    :cond_18
    iget v0, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    and-int/lit8 v2, p1, 0x7f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    aput-byte v2, v1, v0
    :try_end_25
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_c .. :try_end_25} :catch_16

    ushr-int/lit8 p1, p1, 0x7

    goto :goto_6

    :goto_28
    new-instance v0, Lcom/google/android/gms/internal/cast/w5;

    iget v1, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/google/android/gms/internal/cast/v5;->g:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v1, v5, v6

    aput-object v2, v5, v3

    const/4 v1, 0x2

    aput-object v4, v5, v1

    const-string v1, "Pos: %d, limit: %d, len: %d"

    invoke-static {v1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/google/android/gms/internal/cast/w5;-><init>(Ljava/lang/String;Ljava/lang/IndexOutOfBoundsException;)V

    throw v0
.end method

.method public final u(IJ)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    shl-int/lit8 p1, p1, 0x3

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/v5;->t(I)V

    invoke-virtual {p0, p2, p3}, Lcom/google/android/gms/internal/cast/v5;->v(J)V

    return-void
.end method

.method public final v(J)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-boolean v0, Lcom/google/android/gms/internal/cast/x5;->e:Z

    const/4 v1, 0x7

    const-wide/16 v2, 0x0

    const-wide/16 v4, -0x80

    iget v6, p0, Lcom/google/android/gms/internal/cast/v5;->g:I

    iget-object v7, p0, Lcom/google/android/gms/internal/cast/v5;->f:[B

    if-eqz v0, :cond_44

    iget v0, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    sub-int v0, v6, v0

    const/16 v8, 0xa

    if-lt v0, v8, :cond_44

    :goto_15
    and-long v8, p1, v4

    cmp-long v0, v8, v2

    if-nez v0, :cond_2d

    iget v0, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    int-to-long v0, v0

    long-to-int p2, p1

    int-to-byte p1, p2

    sget-object p2, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    sget-wide v2, Lcom/google/android/gms/internal/cast/p8;->f:J

    add-long/2addr v2, v0

    invoke-virtual {p2, v7, v2, v3, p1}, Lcom/google/android/gms/internal/cast/o8;->d(Ljava/lang/Object;JB)V

    return-void

    :cond_2d
    iget v0, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    add-int/lit8 v6, v0, 0x1

    iput v6, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    int-to-long v8, v0

    long-to-int v0, p1

    and-int/lit8 v0, v0, 0x7f

    or-int/lit16 v0, v0, 0x80

    int-to-byte v0, v0

    sget-object v6, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    sget-wide v10, Lcom/google/android/gms/internal/cast/p8;->f:J

    add-long/2addr v10, v8

    invoke-virtual {v6, v7, v10, v11, v0}, Lcom/google/android/gms/internal/cast/o8;->d(Ljava/lang/Object;JB)V

    ushr-long/2addr p1, v1

    goto :goto_15

    :cond_44
    :goto_44
    and-long v8, p1, v4

    cmp-long v0, v8, v2

    if-nez v0, :cond_57

    :try_start_4a
    iget v0, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    long-to-int p2, p1

    int-to-byte p1, p2

    aput-byte p1, v7, v0

    return-void

    :catch_55
    move-exception p1

    goto :goto_67

    :cond_57
    iget v0, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    add-int/lit8 v8, v0, 0x1

    iput v8, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    long-to-int v8, p1

    and-int/lit8 v8, v8, 0x7f

    or-int/lit16 v8, v8, 0x80

    int-to-byte v8, v8

    aput-byte v8, v7, v0
    :try_end_65
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_4a .. :try_end_65} :catch_55

    ushr-long/2addr p1, v1

    goto :goto_44

    :goto_67
    new-instance p2, Lcom/google/android/gms/internal/cast/w5;

    iget v0, p0, Lcom/google/android/gms/internal/cast/v5;->h:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    aput-object v1, v4, v2

    const/4 v0, 0x2

    aput-object v3, v4, v0

    const-string v0, "Pos: %d, limit: %d, len: %d"

    invoke-static {v0, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Lcom/google/android/gms/internal/cast/w5;-><init>(Ljava/lang/String;Ljava/lang/IndexOutOfBoundsException;)V

    throw p2
.end method
