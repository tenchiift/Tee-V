###### Class org.iq80.snappy.SnappyCompressor (org.iq80.snappy.SnappyCompressor)
.class final Lorg/iq80/snappy/SnappyCompressor;
.super Ljava/lang/Object;


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final BLOCK_LOG:I = 0xf

.field private static final BLOCK_SIZE:I = 0x8000

.field private static final INPUT_MARGIN_BYTES:I = 0xf

.field private static final MAX_HASH_TABLE_BITS:I = 0xe

.field private static final MAX_HASH_TABLE_SIZE:I = 0x4000

.field private static final NATIVE_LITTLE_ENDIAN:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    sput-boolean v0, Lorg/iq80/snappy/SnappyCompressor;->NATIVE_LITTLE_ENDIAN:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static bytesBetweenHashLookups(I)I
    .registers 1

    ushr-int/lit8 p0, p0, 0x5

    return p0
.end method

.method public static compress([BII[BI)I
    .registers 15

    invoke-static {p3, p4, p2}, Lorg/iq80/snappy/SnappyCompressor;->writeUncompressedLength([BII)I

    move-result v0

    invoke-static {p2}, Lorg/iq80/snappy/SnappyCompressor;->getHashTableSize(I)I

    move-result v1

    invoke-static {}, Lorg/iq80/snappy/BufferRecycler;->instance()Lorg/iq80/snappy/BufferRecycler;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/iq80/snappy/BufferRecycler;->allocEncodingHash(I)[S

    move-result-object v8

    const/4 v1, 0x0

    move v7, v0

    const/4 v0, 0x0

    :goto_13
    if-ge v0, p2, :cond_2b

    invoke-static {v8, v1}, Ljava/util/Arrays;->fill([SS)V

    add-int v4, p1, v0

    sub-int v3, p2, v0

    const v9, 0x8000

    invoke-static {v3, v9}, Ljava/lang/Math;->min(II)I

    move-result v5

    move-object v3, p0

    move-object v6, p3

    invoke-static/range {v3 .. v8}, Lorg/iq80/snappy/SnappyCompressor;->compressFragment([BII[BI[S)I

    move-result v7

    add-int/2addr v0, v9

    goto :goto_13

    :cond_2b
    invoke-virtual {v2, v8}, Lorg/iq80/snappy/BufferRecycler;->releaseEncodingHash([S)V

    sub-int/2addr v7, p4

    return v7
.end method

.method private static compressFragment([BII[BI[S)I
    .registers 27

    move/from16 v2, p2

    add-int v9, p1, v2

    invoke-static {v2}, Lorg/iq80/snappy/SnappyCompressor;->getHashTableSize(I)I

    move-result v0

    invoke-static {v0}, Lorg/iq80/snappy/SnappyCompressor;->log2Floor(I)I

    move-result v0

    rsub-int/lit8 v14, v0, 0x20

    const/16 v0, 0xf

    if-lt v2, v0, :cond_5c

    add-int/lit8 v12, v9, -0xf

    move/from16 v11, p1

    move/from16 v4, p4

    :goto_18
    if-gt v11, v12, :cond_59

    const/16 v16, 0x20

    move-object/from16 v10, p0

    move/from16 v13, p1

    move-object/from16 v15, p5

    invoke-static/range {v10 .. v16}, Lorg/iq80/snappy/SnappyCompressor;->findCandidate([BIIII[SI)[I

    move-result-object v0

    const/4 v10, 0x0

    aget v1, v0, v10

    const/4 v13, 0x1

    aget v15, v0, v13

    const/4 v3, 0x2

    aget v0, v0, v3

    invoke-static {v0}, Lorg/iq80/snappy/SnappyCompressor;->bytesBetweenHashLookups(I)I

    move-result v0

    add-int/2addr v0, v1

    if-le v0, v12, :cond_37

    goto :goto_59

    :cond_37
    sub-int v7, v1, v11

    const/4 v8, 0x1

    move-object/from16 v5, p0

    move-object/from16 v3, p3

    move v6, v11

    invoke-static/range {v3 .. v8}, Lorg/iq80/snappy/SnappyCompressor;->emitLiteral([BI[BIIZ)I

    move-result v0

    move-object v4, v5

    move v5, v0

    move-object v0, v4

    move-object/from16 v6, p5

    move-object v4, v3

    move v7, v14

    move v8, v15

    move v3, v1

    move/from16 v1, p1

    invoke-static/range {v0 .. v8}, Lorg/iq80/snappy/SnappyCompressor;->emitCopies([BIII[BI[SII)[I

    move-result-object v3

    aget v11, v3, v10

    aget v4, v3, v13

    move/from16 v2, p2

    goto :goto_18

    :cond_59
    :goto_59
    move/from16 v16, v4

    goto :goto_60

    :cond_5c
    move/from16 v11, p1

    move/from16 v16, p4

    :goto_60
    if-ge v11, v9, :cond_71

    sub-int v19, v9, v11

    const/16 v20, 0x0

    move-object/from16 v17, p0

    move-object/from16 v15, p3

    move/from16 v18, v11

    invoke-static/range {v15 .. v20}, Lorg/iq80/snappy/SnappyCompressor;->emitLiteral([BI[BIIZ)I

    move-result v0

    return v0

    :cond_71
    return v16
.end method

.method private static emitCopies([BIII[BI[SII)[I
    .registers 12

    :goto_0
    add-int/lit8 v0, p8, 0x4

    add-int/lit8 v1, p3, 0x4

    add-int v2, p1, p2

    invoke-static {p0, v0, p0, v1, v2}, Lorg/iq80/snappy/SnappyCompressor;->findMatchLength([BI[BII)I

    move-result v0

    add-int/lit8 v0, v0, 0x4

    sub-int p8, p3, p8

    add-int/2addr p3, v0

    invoke-static {p4, p5, p8, v0}, Lorg/iq80/snappy/SnappyCompressor;->emitCopy([BIII)I

    move-result p5

    add-int/lit8 v2, v2, -0xf

    if-lt p3, v2, :cond_1c

    filled-new-array {p3, p5}, [I

    move-result-object p0

    return-object p0

    :cond_1c
    sget-boolean p8, Lorg/iq80/snappy/SnappyInternalUtils;->HAS_UNSAFE:Z

    if-eqz p8, :cond_2c

    add-int/lit8 p8, p3, -0x1

    invoke-static {p0, p8}, Lorg/iq80/snappy/SnappyInternalUtils;->loadLong([BI)J

    move-result-wide v0

    long-to-int p8, v0

    const/16 v2, 0x8

    ushr-long/2addr v0, v2

    long-to-int v1, v0

    goto :goto_36

    :cond_2c
    add-int/lit8 p8, p3, -0x1

    invoke-static {p0, p8}, Lorg/iq80/snappy/SnappyInternalUtils;->loadInt([BI)I

    move-result p8

    invoke-static {p0, p3}, Lorg/iq80/snappy/SnappyInternalUtils;->loadInt([BI)I

    move-result v1

    :goto_36
    invoke-static {p8, p7}, Lorg/iq80/snappy/SnappyCompressor;->hashBytes(II)I

    move-result p8

    sub-int v0, p3, p1

    add-int/lit8 v2, v0, -0x1

    int-to-short v2, v2

    aput-short v2, p6, p8

    invoke-static {v1, p7}, Lorg/iq80/snappy/SnappyCompressor;->hashBytes(II)I

    move-result p8

    aget-short v2, p6, p8

    add-int/2addr v2, p1

    int-to-short v0, v0

    aput-short v0, p6, p8

    invoke-static {p0, v2}, Lorg/iq80/snappy/SnappyInternalUtils;->loadInt([BI)I

    move-result p8

    if-eq v1, p8, :cond_56

    filled-new-array {p3, p5}, [I

    move-result-object p0

    return-object p0

    :cond_56
    move p8, v2

    goto :goto_0
.end method

.method private static emitCopy([BIII)I
    .registers 6

    :goto_0
    const/16 v0, 0x44

    const/16 v1, 0x40

    if-lt p3, v0, :cond_d

    invoke-static {p0, p1, p2, v1}, Lorg/iq80/snappy/SnappyCompressor;->emitCopyLessThan64([BIII)I

    move-result p1

    add-int/lit8 p3, p3, -0x40

    goto :goto_0

    :cond_d
    if-le p3, v1, :cond_17

    const/16 v0, 0x3c

    invoke-static {p0, p1, p2, v0}, Lorg/iq80/snappy/SnappyCompressor;->emitCopyLessThan64([BIII)I

    move-result p1

    add-int/lit8 p3, p3, -0x3c

    :cond_17
    invoke-static {p0, p1, p2, p3}, Lorg/iq80/snappy/SnappyCompressor;->emitCopyLessThan64([BIII)I

    move-result p0

    return p0
.end method

.method private static emitCopyLessThan64([BIII)I
    .registers 6

    const/16 v0, 0xc

    if-ge p3, v0, :cond_1e

    const/16 v0, 0x800

    if-ge p2, v0, :cond_1e

    add-int/lit8 p3, p3, -0x4

    add-int/lit8 v0, p1, 0x1

    shl-int/lit8 p3, p3, 0x2

    or-int/lit8 p3, p3, 0x1

    ushr-int/lit8 v1, p2, 0x8

    shl-int/lit8 v1, v1, 0x5

    or-int/2addr p3, v1

    int-to-byte p3, p3

    aput-byte p3, p0, p1

    add-int/lit8 p1, p1, 0x2

    int-to-byte p2, p2

    aput-byte p2, p0, v0

    return p1

    :cond_1e
    add-int/lit8 v0, p1, 0x1

    add-int/lit8 p3, p3, -0x1

    shl-int/lit8 p3, p3, 0x2

    or-int/lit8 p3, p3, 0x2

    int-to-byte p3, p3

    aput-byte p3, p0, p1

    add-int/lit8 p3, p1, 0x2

    int-to-byte v1, p2

    aput-byte v1, p0, v0

    add-int/lit8 p1, p1, 0x3

    ushr-int/lit8 p2, p2, 0x8

    int-to-byte p2, p2

    aput-byte p2, p0, p3

    return p1
.end method

.method private static emitLiteral([BI[BIIZ)I
    .registers 11

    add-int v0, p3, p4

    array-length v1, p2

    invoke-static {p3, v0, v1}, Lorg/iq80/snappy/SnappyInternalUtils;->checkPositionIndexes(III)V

    add-int/lit8 v1, p4, -0x1

    const/16 v2, 0x3c

    const/16 v3, 0x10

    if-ge v1, v2, :cond_25

    add-int/lit8 v2, p1, 0x1

    shl-int/lit8 v1, v1, 0x2

    int-to-byte v1, v1

    aput-byte v1, p0, p1

    if-eqz p5, :cond_8a

    if-gt p4, v3, :cond_8a

    invoke-static {p2, p3, p0, v2}, Lorg/iq80/snappy/SnappyInternalUtils;->copyLong([BI[BI)V

    add-int/lit8 p3, p3, 0x8

    add-int/lit8 p1, p1, 0x9

    invoke-static {p2, p3, p0, p1}, Lorg/iq80/snappy/SnappyInternalUtils;->copyLong([BI[BI)V

    :goto_23
    add-int/2addr v2, p4

    return v2

    :cond_25
    const/16 p5, 0x100

    if-ge v1, p5, :cond_35

    add-int/lit8 p5, p1, 0x1

    const/16 v2, -0x10

    aput-byte v2, p0, p1

    add-int/lit8 v2, p1, 0x2

    int-to-byte p1, v1

    aput-byte p1, p0, p5

    goto :goto_8a

    :cond_35
    const/high16 p5, 0x10000

    if-ge v1, p5, :cond_4d

    add-int/lit8 p5, p1, 0x1

    const/16 v2, -0xc

    aput-byte v2, p0, p1

    add-int/lit8 v2, p1, 0x2

    int-to-byte v3, v1

    aput-byte v3, p0, p5

    add-int/lit8 p1, p1, 0x3

    ushr-int/lit8 p5, v1, 0x8

    int-to-byte p5, p5

    aput-byte p5, p0, v2

    :goto_4b
    move v2, p1

    goto :goto_8a

    :cond_4d
    const/high16 p5, 0x1000000

    if-ge v1, p5, :cond_6a

    add-int/lit8 p5, p1, 0x1

    const/4 v2, -0x8

    aput-byte v2, p0, p1

    add-int/lit8 v2, p1, 0x2

    int-to-byte v4, v1

    aput-byte v4, p0, p5

    add-int/lit8 p5, p1, 0x3

    ushr-int/lit8 v4, v1, 0x8

    int-to-byte v4, v4

    aput-byte v4, p0, v2

    add-int/lit8 v2, p1, 0x4

    ushr-int/lit8 p1, v1, 0x10

    int-to-byte p1, p1

    aput-byte p1, p0, p5

    goto :goto_8a

    :cond_6a
    add-int/lit8 p5, p1, 0x1

    const/4 v2, -0x4

    aput-byte v2, p0, p1

    add-int/lit8 v2, p1, 0x2

    int-to-byte v3, v1

    aput-byte v3, p0, p5

    add-int/lit8 p5, p1, 0x3

    ushr-int/lit8 v3, v1, 0x8

    int-to-byte v3, v3

    aput-byte v3, p0, v2

    add-int/lit8 v2, p1, 0x4

    ushr-int/lit8 v3, v1, 0x10

    int-to-byte v3, v3

    aput-byte v3, p0, p5

    add-int/lit8 p1, p1, 0x5

    ushr-int/lit8 p5, v1, 0x18

    int-to-byte p5, p5

    aput-byte p5, p0, v2

    goto :goto_4b

    :cond_8a
    :goto_8a
    array-length p1, p2

    invoke-static {p3, v0, p1}, Lorg/iq80/snappy/SnappyInternalUtils;->checkPositionIndexes(III)V

    invoke-static {p2, p3, p0, v2, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_23
.end method

.method private static findCandidate([BIIII[SI)[I
    .registers 11

    add-int/lit8 p1, p1, 0x1

    const/4 v0, 0x0

    :goto_3
    invoke-static {p6}, Lorg/iq80/snappy/SnappyCompressor;->bytesBetweenHashLookups(I)I

    move-result v1

    add-int/2addr v1, p1

    if-gt v1, p2, :cond_2c

    invoke-static {p0, p1}, Lorg/iq80/snappy/SnappyInternalUtils;->loadInt([BI)I

    move-result v0

    invoke-static {v0, p4}, Lorg/iq80/snappy/SnappyCompressor;->hashBytes(II)I

    move-result v1

    aget-short v2, p5, v1

    add-int/2addr v2, p3

    sub-int v3, p1, p3

    int-to-short v3, v3

    aput-short v3, p5, v1

    invoke-static {p0, v2}, Lorg/iq80/snappy/SnappyInternalUtils;->loadInt([BI)I

    move-result v1

    if-ne v0, v1, :cond_22

    move v0, v2

    goto :goto_2c

    :cond_22
    add-int/lit8 v0, p6, 0x1

    invoke-static {p6}, Lorg/iq80/snappy/SnappyCompressor;->bytesBetweenHashLookups(I)I

    move-result p6

    add-int/2addr p1, p6

    move p6, v0

    move v0, v2

    goto :goto_3

    :cond_2c
    :goto_2c
    filled-new-array {p1, v0, p6}, [I

    move-result-object p0

    return-object p0
.end method

.method private static findMatchLength([BI[BII)I
    .registers 10

    sget-boolean v0, Lorg/iq80/snappy/SnappyInternalUtils;->HAS_UNSAFE:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_42

    :goto_5
    add-int v0, p3, v1

    add-int/lit8 v2, p4, -0x4

    if-gt v0, v2, :cond_1a

    invoke-static {p2, v0}, Lorg/iq80/snappy/SnappyInternalUtils;->loadInt([BI)I

    move-result v3

    add-int v4, p1, v1

    invoke-static {p0, v4}, Lorg/iq80/snappy/SnappyInternalUtils;->loadInt([BI)I

    move-result v4

    if-ne v3, v4, :cond_1a

    add-int/lit8 v1, v1, 0x4

    goto :goto_5

    :cond_1a
    sget-boolean v3, Lorg/iq80/snappy/SnappyCompressor;->NATIVE_LITTLE_ENDIAN:Z

    if-eqz v3, :cond_32

    if-gt v0, v2, :cond_32

    invoke-static {p2, v0}, Lorg/iq80/snappy/SnappyInternalUtils;->loadInt([BI)I

    move-result p2

    add-int/2addr p1, v1

    invoke-static {p0, p1}, Lorg/iq80/snappy/SnappyInternalUtils;->loadInt([BI)I

    move-result p0

    xor-int/2addr p0, p2

    invoke-static {p0}, Ljava/lang/Integer;->numberOfTrailingZeros(I)I

    move-result p0

    shr-int/lit8 p0, p0, 0x3

    add-int/2addr v1, p0

    return v1

    :cond_32
    :goto_32
    add-int v0, p3, v1

    if-ge v0, p4, :cond_41

    add-int v2, p1, v1

    aget-byte v2, p0, v2

    aget-byte v0, p2, v0

    if-ne v2, v0, :cond_41

    add-int/lit8 v1, v1, 0x1

    goto :goto_32

    :cond_41
    return v1

    :cond_42
    sub-int/2addr p4, p3

    :goto_43
    if-ge v1, p4, :cond_53

    add-int v0, p1, v1

    aget-byte v0, p0, v0

    add-int v2, p3, v1

    aget-byte v2, p2, v2

    if-eq v0, v2, :cond_50

    return v1

    :cond_50
    add-int/lit8 v1, v1, 0x1

    goto :goto_43

    :cond_53
    return p4
.end method

.method private static getHashTableSize(I)I
    .registers 3

    const/16 v0, 0x100

    :goto_2
    const/16 v1, 0x4000

    if-ge v0, v1, :cond_b

    if-ge v0, p0, :cond_b

    shl-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_b
    return v0
.end method

.method private static hashBytes(II)I
    .registers 3

    const v0, 0x1e35a7bd

    mul-int p0, p0, v0

    ushr-int/2addr p0, p1

    return p0
.end method

.method private static log2Floor(I)I
    .registers 1

    if-nez p0, :cond_4

    const/4 p0, -0x1

    return p0

    :cond_4
    invoke-static {p0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result p0

    xor-int/lit8 p0, p0, 0x1f

    return p0
.end method

.method public static maxCompressedLength(I)I
    .registers 2

    add-int/lit8 v0, p0, 0x20

    div-int/lit8 p0, p0, 0x6

    add-int/2addr p0, v0

    return p0
.end method

.method private static writeUncompressedLength([BII)I
    .registers 7

    const/16 v0, 0x80

    if-ge p2, v0, :cond_c

    if-ltz p2, :cond_c

    add-int/lit8 v0, p1, 0x1

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    return v0

    :cond_c
    const/16 v1, 0x4000

    if-ge p2, v1, :cond_21

    if-lez p2, :cond_21

    add-int/lit8 v0, p1, 0x1

    or-int/lit16 v1, p2, 0x80

    int-to-byte v1, v1

    aput-byte v1, p0, p1

    add-int/lit8 p1, p1, 0x2

    ushr-int/lit8 p2, p2, 0x7

    int-to-byte p2, p2

    aput-byte p2, p0, v0

    return p1

    :cond_21
    const/high16 v1, 0x200000

    if-ge p2, v1, :cond_3e

    if-lez p2, :cond_3e

    add-int/lit8 v1, p1, 0x1

    or-int/lit16 v2, p2, 0x80

    int-to-byte v2, v2

    aput-byte v2, p0, p1

    add-int/lit8 v2, p1, 0x2

    ushr-int/lit8 v3, p2, 0x7

    or-int/2addr v0, v3

    int-to-byte v0, v0

    aput-byte v0, p0, v1

    add-int/lit8 p1, p1, 0x3

    ushr-int/lit8 p2, p2, 0xe

    int-to-byte p2, p2

    aput-byte p2, p0, v2

    return p1

    :cond_3e
    const/high16 v1, 0x10000000

    if-ge p2, v1, :cond_63

    if-lez p2, :cond_63

    add-int/lit8 v1, p1, 0x1

    or-int/lit16 v2, p2, 0x80

    int-to-byte v2, v2

    aput-byte v2, p0, p1

    add-int/lit8 v2, p1, 0x2

    ushr-int/lit8 v3, p2, 0x7

    or-int/2addr v3, v0

    int-to-byte v3, v3

    aput-byte v3, p0, v1

    add-int/lit8 v1, p1, 0x3

    ushr-int/lit8 v3, p2, 0xe

    or-int/2addr v0, v3

    int-to-byte v0, v0

    aput-byte v0, p0, v2

    add-int/lit8 p1, p1, 0x4

    ushr-int/lit8 p2, p2, 0x15

    int-to-byte p2, p2

    aput-byte p2, p0, v1

    return p1

    :cond_63
    add-int/lit8 v1, p1, 0x1

    or-int/lit16 v2, p2, 0x80

    int-to-byte v2, v2

    aput-byte v2, p0, p1

    add-int/lit8 v2, p1, 0x2

    ushr-int/lit8 v3, p2, 0x7

    or-int/2addr v3, v0

    int-to-byte v3, v3

    aput-byte v3, p0, v1

    add-int/lit8 v1, p1, 0x3

    ushr-int/lit8 v3, p2, 0xe

    or-int/2addr v3, v0

    int-to-byte v3, v3

    aput-byte v3, p0, v2

    add-int/lit8 v2, p1, 0x4

    ushr-int/lit8 v3, p2, 0x15

    or-int/2addr v0, v3

    int-to-byte v0, v0

    aput-byte v0, p0, v1

    add-int/lit8 p1, p1, 0x5

    ushr-int/lit8 p2, p2, 0x1c

    int-to-byte p2, p2

    aput-byte p2, p0, v2

    return p1
.end method
