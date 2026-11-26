###### Class wb.l (wb.l)
.class public final Lwb/l;
.super Ljava/lang/Object;


# instance fields
.field public a:[C

.field public b:[B

.field public c:I


# direct methods
.method public constructor <init>(I)V
    .registers 3

    new-array p1, p1, [B

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lwb/l;-><init>([BI)V

    return-void
.end method

.method public constructor <init>([BI)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lwb/l;->a:[C

    iput-object p1, p0, Lwb/l;->b:[B

    iput p2, p0, Lwb/l;->c:I

    return-void
.end method

.method public static i(Ljava/lang/String;)I
    .registers 7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v1, v0, :cond_30

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x80

    if-ge v4, v5, :cond_16

    add-int/lit8 v2, v2, 0x1

    :goto_14
    move v1, v3

    goto :goto_6

    :cond_16
    const/16 v5, 0x800

    if-ge v4, v5, :cond_1d

    add-int/lit8 v2, v2, 0x2

    goto :goto_14

    :cond_1d
    const v5, 0xd800

    if-lt v4, v5, :cond_2d

    const v5, 0xdfff

    if-le v4, v5, :cond_28

    goto :goto_2d

    :cond_28
    add-int/lit8 v1, v1, 0x2

    add-int/lit8 v2, v2, 0x4

    goto :goto_6

    :cond_2d
    :goto_2d
    add-int/lit8 v2, v2, 0x3

    goto :goto_14

    :cond_30
    return v2
.end method


# virtual methods
.method public final declared-synchronized a(I[BI)Ljava/lang/String;
    .registers 14

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lwb/l;->a:[C

    const/16 v1, 0x800

    if-nez v0, :cond_13

    const/16 v0, 0x100

    if-gt p3, v0, :cond_e

    new-array v0, v0, [C

    goto :goto_10

    :cond_e
    new-array v0, v1, [C

    :goto_10
    iput-object v0, p0, Lwb/l;->a:[C

    goto :goto_1a

    :cond_13
    array-length v2, v0

    if-ge v2, p3, :cond_1a

    new-array v0, v1, [C

    iput-object v0, p0, Lwb/l;->a:[C

    :cond_1a
    :goto_1a
    add-int/2addr p3, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_1d
    if-ge p1, p3, :cond_d8

    add-int/lit8 v3, p1, 0x1

    aget-byte v4, p2, p1

    if-lez v4, :cond_30

    add-int/lit8 p1, v2, 0x1

    int-to-char v4, v4

    aput-char v4, v0, v2

    move v2, p1

    move p1, v3

    goto :goto_1d

    :catchall_2d
    move-exception p1

    goto/16 :goto_e9

    :cond_30
    const/16 v5, -0x20

    const/16 v6, -0x41

    if-ge v4, v5, :cond_56

    add-int/lit8 p1, p1, 0x2

    aget-byte v3, p2, v3

    const/16 v5, -0x3e

    if-lt v4, v5, :cond_4e

    if-gt v3, v6, :cond_4e

    add-int/lit8 v5, v2, 0x1

    and-int/lit8 v4, v4, 0x1f

    shl-int/lit8 v4, v4, 0x6

    and-int/lit8 v3, v3, 0x3f

    or-int/2addr v3, v4

    int-to-char v3, v3

    aput-char v3, v0, v2

    :goto_4c
    move v2, v5

    goto :goto_1d

    :cond_4e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid String"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_56
    const/16 v7, -0x10

    if-ge v4, v7, :cond_8c

    add-int/lit8 v7, p1, 0x2

    aget-byte v3, p2, v3

    add-int/lit8 p1, p1, 0x3

    aget-byte v7, p2, v7

    const/16 v8, -0x60

    if-ne v4, v5, :cond_68

    if-lt v3, v8, :cond_84

    :cond_68
    const/16 v5, -0x13

    if-ne v4, v5, :cond_6e

    if-ge v3, v8, :cond_84

    :cond_6e
    if-gt v3, v6, :cond_84

    if-gt v7, v6, :cond_84

    add-int/lit8 v5, v2, 0x1

    and-int/lit8 v4, v4, 0xf

    shl-int/lit8 v4, v4, 0xc

    and-int/lit8 v3, v3, 0x3f

    shl-int/lit8 v3, v3, 0x6

    or-int/2addr v3, v4

    and-int/lit8 v4, v7, 0x3f

    or-int/2addr v3, v4

    int-to-char v3, v3

    aput-char v3, v0, v2

    goto :goto_4c

    :cond_84
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid String"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8c
    add-int/lit8 v5, p1, 0x2

    aget-byte v3, p2, v3

    add-int/lit8 v7, p1, 0x3

    aget-byte v5, p2, v5

    add-int/lit8 p1, p1, 0x4

    aget-byte v7, p2, v7

    if-gt v3, v6, :cond_d0

    shl-int/lit8 v8, v4, 0x1c

    add-int/lit8 v9, v3, 0x70

    add-int/2addr v9, v8

    shr-int/lit8 v8, v9, 0x1e

    if-nez v8, :cond_d0

    if-gt v5, v6, :cond_d0

    if-gt v7, v6, :cond_d0

    and-int/lit8 v4, v4, 0x7

    shl-int/lit8 v4, v4, 0x12

    and-int/lit8 v3, v3, 0x3f

    shl-int/lit8 v3, v3, 0xc

    or-int/2addr v3, v4

    and-int/lit8 v4, v5, 0x3f

    shl-int/lit8 v4, v4, 0x6

    or-int/2addr v3, v4

    and-int/lit8 v4, v7, 0x3f

    or-int/2addr v3, v4

    add-int/lit8 v4, v2, 0x1

    ushr-int/lit8 v5, v3, 0xa

    const v6, 0xd7c0

    add-int/2addr v5, v6

    int-to-char v5, v5

    aput-char v5, v0, v2

    add-int/lit8 v2, v2, 0x2

    and-int/lit16 v3, v3, 0x3ff

    const v5, 0xdc00

    add-int/2addr v3, v5

    int-to-char v3, v3

    aput-char v3, v0, v4

    goto/16 :goto_1d

    :cond_d0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid String"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_d8
    if-gt p1, p3, :cond_e1

    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0, v1, v2}, Ljava/lang/String;-><init>([CII)V
    :try_end_df
    .catchall {:try_start_1 .. :try_end_df} :catchall_2d

    monitor-exit p0

    return-object p1

    :cond_e1
    :try_start_e1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid String"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_e9
    monitor-exit p0
    :try_end_ea
    .catchall {:try_start_e1 .. :try_end_ea} :catchall_2d

    throw p1
.end method

.method public final b(II)J
    .registers 12

    const-wide/16 v0, 0x0

    if-gtz p2, :cond_5

    return-wide v0

    :cond_5
    shr-int/lit8 v2, p2, 0x3

    and-int/lit8 p2, p2, 0x7

    const/4 v3, 0x0

    move v5, p1

    const/4 v4, 0x0

    :goto_c
    if-ge v4, v2, :cond_18

    invoke-virtual {p0, v5}, Lwb/l;->e(I)J

    move-result-wide v6

    xor-long/2addr v0, v6

    add-int/lit8 v5, v5, 0x8

    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    :cond_18
    shl-int/lit8 p2, p2, 0x3

    :goto_1a
    if-ge v3, p2, :cond_2c

    iget-object v2, p0, Lwb/l;->b:[B

    add-int/lit8 v4, v5, 0x1

    aget-byte v2, v2, v5

    int-to-long v5, v2

    const-wide/16 v7, 0xff

    and-long/2addr v5, v7

    shl-long/2addr v5, v3

    xor-long/2addr v0, v5

    add-int/lit8 v3, v3, 0x8

    move v5, v4

    goto :goto_1a

    :cond_2c
    and-int/lit8 p1, p1, 0x7

    shl-int/lit8 p1, p1, 0x3

    shl-long v2, v0, p1

    rsub-int/lit8 p1, p1, 0x40

    ushr-long p1, v0, p1

    or-long/2addr p1, v2

    return-wide p1
.end method

.method public final c()I
    .registers 6

    iget-object v0, p0, Lwb/l;->b:[B

    iget v1, p0, Lwb/l;->c:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lwb/l;->c:I

    aget-byte v3, v0, v1

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v1, 0x2

    iput v4, p0, Lwb/l;->c:I

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v2, v3

    add-int/lit8 v3, v1, 0x3

    iput v3, p0, Lwb/l;->c:I

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v2, v4

    add-int/lit8 v1, v1, 0x4

    iput v1, p0, Lwb/l;->c:I

    aget-byte v0, v0, v3

    shl-int/lit8 v0, v0, 0x18

    or-int/2addr v0, v2

    return v0
.end method

.method public final d(I)I
    .registers 6

    iget-object v0, p0, Lwb/l;->b:[B

    add-int/lit8 v1, p1, 0x1

    aget-byte v2, v0, p1

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v3, p1, 0x2

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v1, v2

    add-int/lit8 p1, p1, 0x3

    aget-byte v2, v0, v3

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v1, v2

    aget-byte p1, v0, p1

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p1, v1

    return p1
.end method

.method public final e(I)J
    .registers 11

    iget-object v0, p0, Lwb/l;->b:[B

    add-int/lit8 v1, p1, 0x1

    aget-byte v2, v0, p1

    int-to-long v2, v2

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    add-int/lit8 v6, p1, 0x2

    aget-byte v1, v0, v1

    int-to-long v7, v1

    and-long/2addr v7, v4

    const/16 v1, 0x8

    shl-long/2addr v7, v1

    or-long/2addr v2, v7

    add-int/lit8 v1, p1, 0x3

    aget-byte v6, v0, v6

    int-to-long v6, v6

    and-long/2addr v6, v4

    const/16 v8, 0x10

    shl-long/2addr v6, v8

    or-long/2addr v2, v6

    add-int/lit8 v6, p1, 0x4

    aget-byte v1, v0, v1

    int-to-long v7, v1

    and-long/2addr v7, v4

    const/16 v1, 0x18

    shl-long/2addr v7, v1

    or-long/2addr v2, v7

    add-int/lit8 v1, p1, 0x5

    aget-byte v6, v0, v6

    int-to-long v6, v6

    and-long/2addr v6, v4

    const/16 v8, 0x20

    shl-long/2addr v6, v8

    or-long/2addr v2, v6

    add-int/lit8 v6, p1, 0x6

    aget-byte v1, v0, v1

    int-to-long v7, v1

    and-long/2addr v7, v4

    const/16 v1, 0x28

    shl-long/2addr v7, v1

    or-long/2addr v2, v7

    add-int/lit8 p1, p1, 0x7

    aget-byte v1, v0, v6

    int-to-long v6, v1

    and-long/2addr v4, v6

    const/16 v1, 0x30

    shl-long/2addr v4, v1

    or-long/2addr v2, v4

    aget-byte p1, v0, p1

    int-to-long v0, p1

    const/16 p1, 0x38

    shl-long/2addr v0, p1

    or-long/2addr v0, v2

    return-wide v0
.end method

.method public final f()S
    .registers 5

    iget-object v0, p0, Lwb/l;->b:[B

    iget v1, p0, Lwb/l;->c:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lwb/l;->c:I

    aget-byte v3, v0, v1

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v1, v1, 0x2

    iput v1, p0, Lwb/l;->c:I

    aget-byte v0, v0, v2

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v3

    int-to-short v0, v0

    return v0
.end method

.method public final g(I)Ljava/lang/String;
    .registers 6

    if-gez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    if-nez p1, :cond_9

    const-string p1, ""

    return-object p1

    :cond_9
    const/16 v0, 0x800

    if-le p1, v0, :cond_19

    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lwb/l;->b:[B

    iget v2, p0, Lwb/l;->c:I

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2, p1, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    goto :goto_21

    :cond_19
    iget-object v0, p0, Lwb/l;->b:[B

    iget v1, p0, Lwb/l;->c:I

    invoke-virtual {p0, v1, v0, p1}, Lwb/l;->a(I[BI)Ljava/lang/String;

    move-result-object v0

    :goto_21
    iget v1, p0, Lwb/l;->c:I

    add-int/2addr v1, p1

    iput v1, p0, Lwb/l;->c:I

    return-object v0
.end method

.method public final h(Lxb/a;I)Ljava/lang/String;
    .registers 6

    if-eqz p1, :cond_2c

    if-gtz p2, :cond_5

    goto :goto_2c

    :cond_5
    iget-object v0, p0, Lwb/l;->b:[B

    iget v1, p0, Lwb/l;->c:I

    add-int v2, v1, p2

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    invoke-interface {p1, v0}, Lxb/a;->d([B)[B

    move-result-object p1

    array-length v0, p1

    const/16 v1, 0x800

    if-le v0, v1, :cond_20

    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    goto :goto_26

    :cond_20
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, v0, p1, v1}, Lwb/l;->a(I[BI)Ljava/lang/String;

    move-result-object v0

    :goto_26
    iget p1, p0, Lwb/l;->c:I

    add-int/2addr p1, p2

    iput p1, p0, Lwb/l;->c:I

    return-object v0

    :cond_2c
    :goto_2c
    invoke-virtual {p0, p2}, Lwb/l;->g(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final j(B)V
    .registers 5

    iget-object v0, p0, Lwb/l;->b:[B

    iget v1, p0, Lwb/l;->c:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lwb/l;->c:I

    aput-byte p1, v0, v1

    return-void
.end method

.method public final k([B)V
    .registers 6

    array-length v0, p1

    if-lez v0, :cond_10

    iget-object v1, p0, Lwb/l;->b:[B

    iget v2, p0, Lwb/l;->c:I

    const/4 v3, 0x0

    invoke-static {p1, v3, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lwb/l;->c:I

    add-int/2addr p1, v0

    iput p1, p0, Lwb/l;->c:I

    :cond_10
    return-void
.end method

.method public final l(I)V
    .registers 7

    iget-object v0, p0, Lwb/l;->b:[B

    iget v1, p0, Lwb/l;->c:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lwb/l;->c:I

    int-to-byte v3, p1

    aput-byte v3, v0, v1

    add-int/lit8 v3, v1, 0x2

    iput v3, p0, Lwb/l;->c:I

    shr-int/lit8 v4, p1, 0x8

    int-to-byte v4, v4

    aput-byte v4, v0, v2

    add-int/lit8 v2, v1, 0x3

    iput v2, p0, Lwb/l;->c:I

    shr-int/lit8 v4, p1, 0x10

    int-to-byte v4, v4

    aput-byte v4, v0, v3

    add-int/lit8 v1, v1, 0x4

    iput v1, p0, Lwb/l;->c:I

    shr-int/lit8 p1, p1, 0x18

    int-to-byte p1, p1

    aput-byte p1, v0, v2

    return-void
.end method

.method public final m(II)V
    .registers 7

    iget-object v0, p0, Lwb/l;->b:[B

    add-int/lit8 v1, p1, 0x1

    int-to-byte v2, p2

    aput-byte v2, v0, p1

    add-int/lit8 v2, p1, 0x2

    shr-int/lit8 v3, p2, 0x8

    int-to-byte v3, v3

    aput-byte v3, v0, v1

    add-int/lit8 p1, p1, 0x3

    shr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    aput-byte v1, v0, v2

    shr-int/lit8 p2, p2, 0x18

    int-to-byte p2, p2

    aput-byte p2, v0, p1

    return-void
.end method

.method public final n(IJ)V
    .registers 9

    iget-object v0, p0, Lwb/l;->b:[B

    add-int/lit8 v1, p1, 0x1

    long-to-int v2, p2

    int-to-byte v2, v2

    aput-byte v2, v0, p1

    add-int/lit8 v2, p1, 0x2

    const/16 v3, 0x8

    shr-long v3, p2, v3

    long-to-int v4, v3

    int-to-byte v3, v4

    aput-byte v3, v0, v1

    add-int/lit8 v1, p1, 0x3

    const/16 v3, 0x10

    shr-long v3, p2, v3

    long-to-int v4, v3

    int-to-byte v3, v4

    aput-byte v3, v0, v2

    add-int/lit8 v2, p1, 0x4

    const/16 v3, 0x18

    shr-long v3, p2, v3

    long-to-int v4, v3

    int-to-byte v3, v4

    aput-byte v3, v0, v1

    add-int/lit8 v1, p1, 0x5

    const/16 v3, 0x20

    shr-long v3, p2, v3

    long-to-int v4, v3

    int-to-byte v3, v4

    aput-byte v3, v0, v2

    add-int/lit8 v2, p1, 0x6

    const/16 v3, 0x28

    shr-long v3, p2, v3

    long-to-int v4, v3

    int-to-byte v3, v4

    aput-byte v3, v0, v1

    add-int/lit8 p1, p1, 0x7

    const/16 v1, 0x30

    shr-long v3, p2, v1

    long-to-int v1, v3

    int-to-byte v1, v1

    aput-byte v1, v0, v2

    const/16 v1, 0x38

    shr-long/2addr p2, v1

    long-to-int p3, p2

    int-to-byte p2, p3

    aput-byte p2, v0, p1

    return-void
.end method

.method public final o(Ljava/lang/String;)V
    .registers 11

    if-eqz p1, :cond_97

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_97

    iget-object v0, p0, Lwb/l;->b:[B

    iget v1, p0, Lwb/l;->c:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    :goto_11
    if-ge v3, v2, :cond_95

    add-int/lit8 v4, v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x80

    if-ge v5, v6, :cond_25

    add-int/lit8 v3, v1, 0x1

    int-to-byte v5, v5

    aput-byte v5, v0, v1

    move v1, v3

    :goto_23
    move v3, v4

    goto :goto_11

    :cond_25
    const/16 v7, 0x800

    if-ge v5, v7, :cond_3b

    add-int/lit8 v3, v1, 0x1

    ushr-int/lit8 v7, v5, 0x6

    or-int/lit16 v7, v7, 0xc0

    int-to-byte v7, v7

    aput-byte v7, v0, v1

    add-int/lit8 v1, v1, 0x2

    and-int/lit8 v5, v5, 0x3f

    or-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, v0, v3

    goto :goto_23

    :cond_3b
    const v7, 0xd800

    if-lt v5, v7, :cond_79

    const v7, 0xdfff

    if-le v5, v7, :cond_46

    goto :goto_79

    :cond_46
    add-int/lit8 v3, v3, 0x2

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    shl-int/lit8 v5, v5, 0xa

    add-int/2addr v5, v4

    const v4, -0x35fdc00

    add-int/2addr v5, v4

    add-int/lit8 v4, v1, 0x1

    ushr-int/lit8 v7, v5, 0x12

    or-int/lit16 v7, v7, 0xf0

    int-to-byte v7, v7

    aput-byte v7, v0, v1

    add-int/lit8 v7, v1, 0x2

    ushr-int/lit8 v8, v5, 0xc

    and-int/lit8 v8, v8, 0x3f

    or-int/2addr v8, v6

    int-to-byte v8, v8

    aput-byte v8, v0, v4

    add-int/lit8 v4, v1, 0x3

    ushr-int/lit8 v8, v5, 0x6

    and-int/lit8 v8, v8, 0x3f

    or-int/2addr v8, v6

    int-to-byte v8, v8

    aput-byte v8, v0, v7

    add-int/lit8 v1, v1, 0x4

    and-int/lit8 v5, v5, 0x3f

    or-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    goto :goto_11

    :cond_79
    :goto_79
    add-int/lit8 v3, v1, 0x1

    ushr-int/lit8 v7, v5, 0xc

    or-int/lit16 v7, v7, 0xe0

    int-to-byte v7, v7

    aput-byte v7, v0, v1

    add-int/lit8 v7, v1, 0x2

    ushr-int/lit8 v8, v5, 0x6

    and-int/lit8 v8, v8, 0x3f

    or-int/2addr v8, v6

    int-to-byte v8, v8

    aput-byte v8, v0, v3

    add-int/lit8 v1, v1, 0x3

    and-int/lit8 v3, v5, 0x3f

    or-int/2addr v3, v6

    int-to-byte v3, v3

    aput-byte v3, v0, v7

    goto :goto_23

    :cond_95
    iput v1, p0, Lwb/l;->c:I

    :cond_97
    return-void
.end method
