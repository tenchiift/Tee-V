###### Class org.iq80.snappy.SnappyDecompressor (org.iq80.snappy.SnappyDecompressor)
.class final Lorg/iq80/snappy/SnappyDecompressor;
.super Ljava/lang/Object;


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final MAX_INCREMENT_COPY_OVERFLOW:I = 0x14

.field private static final opLookupTable:[S

.field private static final wordmask:[I


# direct methods
.method static constructor <clinit>()V
    .registers 5

    const v0, 0xffffff

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/16 v3, 0xff

    const v4, 0xffff

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lorg/iq80/snappy/SnappyDecompressor;->wordmask:[I

    const/16 v0, 0x100

    new-array v0, v0, [S

    fill-array-data v0, :array_1a

    sput-object v0, Lorg/iq80/snappy/SnappyDecompressor;->opLookupTable:[S

    return-void

    :array_1a
    .array-data 2
        0x1s
        0x804s
        0x1001s
        0x2001s
        0x2s
        0x805s
        0x1002s
        0x2002s
        0x3s
        0x806s
        0x1003s
        0x2003s
        0x4s
        0x807s
        0x1004s
        0x2004s
        0x5s
        0x808s
        0x1005s
        0x2005s
        0x6s
        0x809s
        0x1006s
        0x2006s
        0x7s
        0x80as
        0x1007s
        0x2007s
        0x8s
        0x80bs
        0x1008s
        0x2008s
        0x9s
        0x904s
        0x1009s
        0x2009s
        0xas
        0x905s
        0x100as
        0x200as
        0xbs
        0x906s
        0x100bs
        0x200bs
        0xcs
        0x907s
        0x100cs
        0x200cs
        0xds
        0x908s
        0x100ds
        0x200ds
        0xes
        0x909s
        0x100es
        0x200es
        0xfs
        0x90as
        0x100fs
        0x200fs
        0x10s
        0x90bs
        0x1010s
        0x2010s
        0x11s
        0xa04s
        0x1011s
        0x2011s
        0x12s
        0xa05s
        0x1012s
        0x2012s
        0x13s
        0xa06s
        0x1013s
        0x2013s
        0x14s
        0xa07s
        0x1014s
        0x2014s
        0x15s
        0xa08s
        0x1015s
        0x2015s
        0x16s
        0xa09s
        0x1016s
        0x2016s
        0x17s
        0xa0as
        0x1017s
        0x2017s
        0x18s
        0xa0bs
        0x1018s
        0x2018s
        0x19s
        0xb04s
        0x1019s
        0x2019s
        0x1as
        0xb05s
        0x101as
        0x201as
        0x1bs
        0xb06s
        0x101bs
        0x201bs
        0x1cs
        0xb07s
        0x101cs
        0x201cs
        0x1ds
        0xb08s
        0x101ds
        0x201ds
        0x1es
        0xb09s
        0x101es
        0x201es
        0x1fs
        0xb0as
        0x101fs
        0x201fs
        0x20s
        0xb0bs
        0x1020s
        0x2020s
        0x21s
        0xc04s
        0x1021s
        0x2021s
        0x22s
        0xc05s
        0x1022s
        0x2022s
        0x23s
        0xc06s
        0x1023s
        0x2023s
        0x24s
        0xc07s
        0x1024s
        0x2024s
        0x25s
        0xc08s
        0x1025s
        0x2025s
        0x26s
        0xc09s
        0x1026s
        0x2026s
        0x27s
        0xc0as
        0x1027s
        0x2027s
        0x28s
        0xc0bs
        0x1028s
        0x2028s
        0x29s
        0xd04s
        0x1029s
        0x2029s
        0x2as
        0xd05s
        0x102as
        0x202as
        0x2bs
        0xd06s
        0x102bs
        0x202bs
        0x2cs
        0xd07s
        0x102cs
        0x202cs
        0x2ds
        0xd08s
        0x102ds
        0x202ds
        0x2es
        0xd09s
        0x102es
        0x202es
        0x2fs
        0xd0as
        0x102fs
        0x202fs
        0x30s
        0xd0bs
        0x1030s
        0x2030s
        0x31s
        0xe04s
        0x1031s
        0x2031s
        0x32s
        0xe05s
        0x1032s
        0x2032s
        0x33s
        0xe06s
        0x1033s
        0x2033s
        0x34s
        0xe07s
        0x1034s
        0x2034s
        0x35s
        0xe08s
        0x1035s
        0x2035s
        0x36s
        0xe09s
        0x1036s
        0x2036s
        0x37s
        0xe0as
        0x1037s
        0x2037s
        0x38s
        0xe0bs
        0x1038s
        0x2038s
        0x39s
        0xf04s
        0x1039s
        0x2039s
        0x3as
        0xf05s
        0x103as
        0x203as
        0x3bs
        0xf06s
        0x103bs
        0x203bs
        0x3cs
        0xf07s
        0x103cs
        0x203cs
        0x801s
        0xf08s
        0x103ds
        0x203ds
        0x1001s
        0xf09s
        0x103es
        0x203es
        0x1801s
        0xf0as
        0x103fs
        0x203fs
        0x2001s
        0xf0bs
        0x1040s
        0x2040s
    .end array-data
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static copyLiteral([BI[BII)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/iq80/snappy/CorruptionException;
        }
    .end annotation

    array-length v0, p2

    sub-int/2addr v0, p3

    array-length v1, p0

    sub-int/2addr v1, p1

    if-lt v1, p4, :cond_45

    if-lt v0, p4, :cond_45

    const/16 v2, 0x10

    if-gt p4, v2, :cond_1b

    if-lt v0, v2, :cond_1b

    if-lt v1, v2, :cond_1b

    invoke-static {p0, p1, p2, p3}, Lorg/iq80/snappy/SnappyInternalUtils;->copyLong([BI[BI)V

    add-int/lit8 p1, p1, 0x8

    add-int/lit8 p3, p3, 0x8

    invoke-static {p0, p1, p2, p3}, Lorg/iq80/snappy/SnappyInternalUtils;->copyLong([BI[BI)V

    return-void

    :cond_1b
    and-int/lit8 v0, p4, -0x8

    const/16 v1, 0x40

    if-gt v0, v1, :cond_41

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_23
    if-ge v2, v0, :cond_2f

    add-int v3, p1, v2

    add-int v4, p3, v2

    invoke-static {p0, v3, p2, v4}, Lorg/iq80/snappy/SnappyInternalUtils;->copyLong([BI[BI)V

    add-int/lit8 v2, v2, 0x8

    goto :goto_23

    :cond_2f
    and-int/lit8 p4, p4, 0x7

    :goto_31
    if-ge v1, p4, :cond_40

    add-int v2, p3, v0

    add-int/2addr v2, v1

    add-int v3, p1, v0

    add-int/2addr v3, v1

    aget-byte v3, p0, v3

    aput-byte v3, p2, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_31

    :cond_40
    return-void

    :cond_41
    invoke-static {p0, p1, p2, p3, p4}, Lorg/iq80/snappy/SnappyInternalUtils;->copyMemory([BI[BII)V

    return-void

    :cond_45
    new-instance p0, Lorg/iq80/snappy/CorruptionException;

    const-string p1, "Corrupt literal length"

    invoke-direct {p0, p1}, Lorg/iq80/snappy/CorruptionException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static decompressAllTags([BII[BI)I
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/iq80/snappy/CorruptionException;
        }
    .end annotation

    array-length v3, p3

    add-int/2addr p2, p1

    move v0, p4

    :goto_3
    add-int/lit8 v1, p2, -0x5

    const/4 v6, 0x1

    if-ge p1, v1, :cond_69

    add-int/lit8 v1, p1, 0x1

    invoke-static {p0, p1}, Lorg/iq80/snappy/SnappyInternalUtils;->loadByte([BI)I

    move-result p1

    sget-object v2, Lorg/iq80/snappy/SnappyDecompressor;->opLookupTable:[S

    invoke-static {v2, p1}, Lorg/iq80/snappy/SnappyInternalUtils;->lookupShort([SI)I

    move-result v2

    ushr-int/lit8 v4, v2, 0xb

    invoke-static {p0, v1, v4}, Lorg/iq80/snappy/SnappyDecompressor;->readTrailer([BII)I

    move-result v5

    add-int/2addr v1, v4

    and-int/lit16 v7, v2, 0xff

    and-int/lit8 p1, p1, 0x3

    if-nez p1, :cond_29

    add-int/2addr v7, v5

    invoke-static {p0, v1, p3, v0, v7}, Lorg/iq80/snappy/SnappyDecompressor;->copyLiteral([BI[BII)V

    add-int/2addr v1, v7

    :goto_26
    add-int/2addr v0, v7

    move p1, v1

    goto :goto_3

    :cond_29
    and-int/lit16 p1, v2, 0x700

    add-int/2addr p1, v5

    sub-int v2, v3, v0

    sub-int v5, v0, p1

    if-lt v5, p4, :cond_53

    const/16 v4, 0x10

    if-gt v7, v4, :cond_47

    const/16 v6, 0x8

    if-lt p1, v6, :cond_47

    if-lt v2, v4, :cond_47

    invoke-static {p3, v5, p3, v0}, Lorg/iq80/snappy/SnappyInternalUtils;->copyLong([BI[BI)V

    add-int/lit8 v5, v5, 0x8

    add-int/lit8 p1, v0, 0x8

    invoke-static {p3, v5, p3, p1}, Lorg/iq80/snappy/SnappyInternalUtils;->copyLong([BI[BI)V

    goto :goto_26

    :cond_47
    add-int/lit8 p1, v7, 0x14

    if-lt v2, p1, :cond_4f

    invoke-static {p3, v5, v0, v7}, Lorg/iq80/snappy/SnappyDecompressor;->incrementalCopyFastPath([BIII)V

    goto :goto_26

    :cond_4f
    invoke-static {p3, v5, p3, v0, v7}, Lorg/iq80/snappy/SnappyDecompressor;->incrementalCopy([BI[BII)V

    goto :goto_26

    :cond_53
    new-instance p0, Lorg/iq80/snappy/CorruptionException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Invalid copy offset for opcode starting at "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sub-int/2addr v1, v4

    sub-int/2addr v1, v6

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/iq80/snappy/CorruptionException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_69
    move v1, p1

    move v5, v0

    :goto_6b
    if-ge v1, p2, :cond_7b

    move-object v0, p0

    move-object v2, p3

    move v4, p4

    invoke-static/range {v0 .. v5}, Lorg/iq80/snappy/SnappyDecompressor;->decompressTagSlow([BI[BIII)[I

    move-result-object p0

    const/4 p1, 0x0

    aget v1, p0, p1

    aget v5, p0, v6

    move-object p0, v0

    goto :goto_6b

    :cond_7b
    move v4, p4

    sub-int/2addr v5, v4

    return v5
.end method

.method private static decompressTagSlow([BI[BIII)[I
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/iq80/snappy/CorruptionException;
        }
    .end annotation

    move/from16 v1, p5

    add-int/lit8 v2, p1, 0x1

    invoke-static/range {p0 .. p1}, Lorg/iq80/snappy/SnappyInternalUtils;->loadByte([BI)I

    move-result v3

    sget-object v4, Lorg/iq80/snappy/SnappyDecompressor;->opLookupTable:[S

    invoke-static {v4, v3}, Lorg/iq80/snappy/SnappyInternalUtils;->lookupShort([SI)I

    move-result v4

    ushr-int/lit8 v5, v4, 0xb

    const/16 v6, 0x10

    const/4 v7, 0x3

    const/16 v8, 0x8

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eq v5, v9, :cond_39

    const/4 v11, 0x2

    if-eq v5, v11, :cond_32

    if-eq v5, v7, :cond_2a

    const/4 v12, 0x4

    if-eq v5, v12, :cond_22

    goto :goto_3e

    :cond_22
    add-int/lit8 v10, p1, 0x4

    aget-byte v10, p0, v10

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x18

    :cond_2a
    add-int/lit8 v12, p1, 0x3

    aget-byte v12, p0, v12

    and-int/lit16 v12, v12, 0xff

    shl-int/2addr v12, v6

    or-int/2addr v10, v12

    :cond_32
    add-int/2addr p1, v11

    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    shl-int/2addr p1, v8

    or-int/2addr v10, p1

    :cond_39
    aget-byte p1, p0, v2

    and-int/lit16 p1, p1, 0xff

    or-int/2addr v10, p1

    :goto_3e
    add-int/2addr v2, v5

    and-int/lit16 p1, v4, 0xff

    and-int/2addr v3, v7

    if-nez v3, :cond_4c

    add-int/2addr p1, v10

    invoke-static {p0, v2, p2, v1, p1}, Lorg/iq80/snappy/SnappyDecompressor;->copyLiteral([BI[BII)V

    add-int/2addr v2, p1

    :goto_49
    add-int p0, v1, p1

    goto :goto_73

    :cond_4c
    and-int/lit16 p0, v4, 0x700

    add-int/2addr p0, v10

    sub-int v3, p3, v1

    sub-int v4, v1, p0

    move/from16 v7, p4

    if-lt v4, v7, :cond_78

    if-gt p1, v6, :cond_67

    if-lt p0, v8, :cond_67

    if-lt v3, v6, :cond_67

    invoke-static {p2, v4, p2, v1}, Lorg/iq80/snappy/SnappyInternalUtils;->copyLong([BI[BI)V

    add-int/2addr v4, v8

    add-int/lit8 p0, v1, 0x8

    invoke-static {p2, v4, p2, p0}, Lorg/iq80/snappy/SnappyInternalUtils;->copyLong([BI[BI)V

    goto :goto_49

    :cond_67
    add-int/lit8 p0, p1, 0x14

    if-lt v3, p0, :cond_6f

    invoke-static {p2, v4, v1, p1}, Lorg/iq80/snappy/SnappyDecompressor;->incrementalCopyFastPath([BIII)V

    goto :goto_49

    :cond_6f
    invoke-static {p2, v4, p2, v1, p1}, Lorg/iq80/snappy/SnappyDecompressor;->incrementalCopy([BI[BII)V

    goto :goto_49

    :goto_73
    filled-new-array {v2, p0}, [I

    move-result-object p0

    return-object p0

    :cond_78
    new-instance p0, Lorg/iq80/snappy/CorruptionException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Invalid copy offset for opcode starting at "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sub-int/2addr v2, v5

    sub-int/2addr v2, v9

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/iq80/snappy/CorruptionException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getUncompressedLength([BI)I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/iq80/snappy/CorruptionException;
        }
    .end annotation

    invoke-static {p0, p1}, Lorg/iq80/snappy/SnappyDecompressor;->readUncompressedLength([BI)[I

    move-result-object p0

    const/4 p1, 0x0

    aget p0, p0, p1

    return p0
.end method

.method private static incrementalCopy([BI[BII)V
    .registers 7

    :goto_0
    add-int/lit8 v0, p3, 0x1

    add-int/lit8 v1, p1, 0x1

    aget-byte p1, p0, p1

    aput-byte p1, p2, p3

    add-int/lit8 p4, p4, -0x1

    if-gtz p4, :cond_d

    return-void

    :cond_d
    move p3, v0

    move p1, v1

    goto :goto_0
.end method

.method private static incrementalCopyFastPath([BIII)V
    .registers 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    add-int v2, p2, v1

    sub-int v3, v2, p1

    const/16 v4, 0x8

    if-ge v3, v4, :cond_f

    invoke-static {p0, p1, p0, v2}, Lorg/iq80/snappy/SnappyInternalUtils;->copyLong([BI[BI)V

    add-int/2addr v1, v3

    goto :goto_2

    :cond_f
    :goto_f
    sub-int p2, p3, v1

    if-ge v0, p2, :cond_1d

    add-int p2, p1, v0

    add-int v3, v2, v0

    invoke-static {p0, p2, p0, v3}, Lorg/iq80/snappy/SnappyInternalUtils;->copyLong([BI[BI)V

    add-int/lit8 v0, v0, 0x8

    goto :goto_f

    :cond_1d
    return-void
.end method

.method private static readTrailer([BII)I
    .registers 3

    invoke-static {p0, p1}, Lorg/iq80/snappy/SnappyInternalUtils;->loadInt([BI)I

    move-result p0

    sget-object p1, Lorg/iq80/snappy/SnappyDecompressor;->wordmask:[I

    aget p1, p1, p2

    and-int/2addr p0, p1

    return p0
.end method

.method private static readUncompressedLength([BI)[I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/iq80/snappy/CorruptionException;
        }
    .end annotation

    aget-byte v0, p0, p1

    and-int/lit8 v1, v0, 0x7f

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_4a

    add-int/lit8 v0, p1, 0x1

    aget-byte v0, p0, v0

    and-int/lit8 v2, v0, 0x7f

    shl-int/lit8 v2, v2, 0x7

    or-int/2addr v1, v2

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_48

    add-int/lit8 v0, p1, 0x2

    aget-byte v0, p0, v0

    and-int/lit8 v2, v0, 0x7f

    shl-int/lit8 v2, v2, 0xe

    or-int/2addr v1, v2

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_46

    add-int/lit8 v0, p1, 0x3

    aget-byte v0, p0, v0

    and-int/lit8 v2, v0, 0x7f

    shl-int/lit8 v2, v2, 0x15

    or-int/2addr v1, v2

    and-int/lit16 v0, v0, 0x80

    const/4 v2, 0x4

    if-eqz v0, :cond_4b

    add-int/2addr p1, v2

    aget-byte p0, p0, p1

    and-int/lit8 p1, p0, 0x7f

    shl-int/lit8 p1, p1, 0x1c

    or-int/2addr v1, p1

    and-int/lit16 p0, p0, 0x80

    if-nez p0, :cond_3e

    const/4 v2, 0x5

    goto :goto_4b

    :cond_3e
    new-instance p0, Lorg/iq80/snappy/CorruptionException;

    const-string p1, "last byte of compressed length int has high bit set"

    invoke-direct {p0, p1}, Lorg/iq80/snappy/CorruptionException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_46
    const/4 v2, 0x3

    goto :goto_4b

    :cond_48
    const/4 v2, 0x2

    goto :goto_4b

    :cond_4a
    const/4 v2, 0x1

    :cond_4b
    :goto_4b
    filled-new-array {v1, v2}, [I

    move-result-object p0

    return-object p0
.end method

.method public static uncompress([BII[BI)I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/iq80/snappy/CorruptionException;
        }
    .end annotation

    invoke-static {p0, p1}, Lorg/iq80/snappy/SnappyDecompressor;->readUncompressedLength([BI)[I

    move-result-object v0

    const/4 v1, 0x0

    aget v2, v0, v1

    const/4 v3, 0x1

    aget v0, v0, v3

    add-int/2addr p1, v0

    sub-int/2addr p2, v0

    array-length v0, p3

    sub-int/2addr v0, p4

    if-gt v2, v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    array-length v5, p3

    sub-int/2addr v5, p4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v1

    aput-object v5, v6, v3

    const-string v1, "Uncompressed length %s must be less than %s"

    invoke-static {v0, v1, v6}, Lorg/iq80/snappy/SnappyInternalUtils;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0, p1, p2, p3, p4}, Lorg/iq80/snappy/SnappyDecompressor;->decompressAllTags([BII[BI)I

    move-result p0

    if-ne v2, p0, :cond_30

    return v2

    :cond_30
    new-instance p1, Lorg/iq80/snappy/CorruptionException;

    const-string p2, " bytes but actual length after decompression is "

    const-string p3, " bytes "

    const-string p4, "Recorded length is "

    invoke-static {p4, v2, p2, p0, p3}, Landroidx/mediarouter/media/x;->c(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lorg/iq80/snappy/CorruptionException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static uncompress([BII)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/iq80/snappy/CorruptionException;
        }
    .end annotation

    invoke-static {p0, p1}, Lorg/iq80/snappy/SnappyDecompressor;->readUncompressedLength([BI)[I

    move-result-object v0

    const/4 v1, 0x0

    aget v2, v0, v1

    const/4 v3, 0x1

    aget v0, v0, v3

    add-int/2addr p1, v0

    sub-int/2addr p2, v0

    new-array v0, v2, [B

    invoke-static {p0, p1, p2, v0, v1}, Lorg/iq80/snappy/SnappyDecompressor;->decompressAllTags([BII[BI)I

    move-result p0

    if-ne v2, p0, :cond_15

    return-object v0

    :cond_15
    new-instance p1, Lorg/iq80/snappy/CorruptionException;

    const-string p2, " bytes but actual length after decompression is "

    const-string v0, " bytes "

    const-string v1, "Recorded length is "

    invoke-static {v1, v2, p2, p0, v0}, Landroidx/mediarouter/media/x;->c(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lorg/iq80/snappy/CorruptionException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
