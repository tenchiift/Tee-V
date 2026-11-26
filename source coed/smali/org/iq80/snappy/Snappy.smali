###### Class org.iq80.snappy.Snappy (org.iq80.snappy.Snappy)
.class public final Lorg/iq80/snappy/Snappy;
.super Ljava/lang/Object;


# static fields
.field static final COPY_1_BYTE_OFFSET:I = 0x1

.field static final COPY_2_BYTE_OFFSET:I = 0x2

.field static final COPY_4_BYTE_OFFSET:I = 0x3

.field static final LITERAL:I

.field private static final MAX_HEADER_LENGTH:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    sget-object v0, Lorg/iq80/snappy/SnappyOutputStream;->STREAM_HEADER:[B

    array-length v0, v0

    sget-object v1, Lorg/iq80/snappy/SnappyFramed;->HEADER_BYTES:[B

    array-length v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lorg/iq80/snappy/Snappy;->MAX_HEADER_LENGTH:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static compress([BII[BI)I
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lorg/iq80/snappy/SnappyCompressor;->compress([BII[BI)I

    move-result p0

    return p0
.end method

.method public static compress([B)[B
    .registers 4

    array-length v0, p0

    invoke-static {v0}, Lorg/iq80/snappy/Snappy;->maxCompressedLength(I)I

    move-result v0

    new-array v0, v0, [B

    const/4 v1, 0x0

    array-length v2, p0

    invoke-static {p0, v1, v2, v0, v1}, Lorg/iq80/snappy/Snappy;->compress([BII[BI)I

    move-result p0

    invoke-static {v0, p0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    return-object p0
.end method

.method public static determineSnappyInputStream(Ljava/io/InputStream;Z)Ljava/io/InputStream;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "source is null"

    invoke-static {p0, v2, v1}, Lorg/iq80/snappy/SnappyInternalUtils;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/io/InputStream;->markSupported()Z

    move-result v1

    const-string v2, "source does not support mark/reset"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lorg/iq80/snappy/SnappyInternalUtils;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V

    sget v1, Lorg/iq80/snappy/Snappy;->MAX_HEADER_LENGTH:I

    invoke-virtual {p0, v1}, Ljava/io/InputStream;->mark(I)V

    new-array v2, v1, [B

    invoke-static {p0, v2, v0, v1}, Lorg/iq80/snappy/SnappyInternalUtils;->readBytes(Ljava/io/InputStream;[BII)I

    move-result v1

    invoke-virtual {p0}, Ljava/io/InputStream;->reset()V

    sget-object v3, Lorg/iq80/snappy/SnappyOutputStream;->STREAM_HEADER:[B

    array-length v4, v3

    const-string v5, "invalid header"

    if-ne v1, v4, :cond_5b

    sget-object v4, Lorg/iq80/snappy/SnappyFramed;->HEADER_BYTES:[B

    array-length v6, v4

    if-ne v1, v6, :cond_5b

    aget-byte v1, v2, v0

    aget-byte v6, v4, v0

    if-ne v1, v6, :cond_47

    array-length v1, v4

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    invoke-static {v1, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v5, v0}, Lorg/iq80/snappy/SnappyInternalUtils;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Lorg/iq80/snappy/SnappyFramedInputStream;

    invoke-direct {v0, p0, p1}, Lorg/iq80/snappy/SnappyFramedInputStream;-><init>(Ljava/io/InputStream;Z)V

    return-object v0

    :cond_47
    array-length v1, v3

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v5, v0}, Lorg/iq80/snappy/SnappyInternalUtils;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Lorg/iq80/snappy/SnappyInputStream;

    invoke-direct {v0, p0, p1}, Lorg/iq80/snappy/SnappyInputStream;-><init>(Ljava/io/InputStream;Z)V

    return-object v0

    :cond_5b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getUncompressedLength([BI)I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/iq80/snappy/CorruptionException;
        }
    .end annotation

    invoke-static {p0, p1}, Lorg/iq80/snappy/SnappyDecompressor;->getUncompressedLength([BI)I

    move-result p0

    return p0
.end method

.method public static maxCompressedLength(I)I
    .registers 1

    invoke-static {p0}, Lorg/iq80/snappy/SnappyCompressor;->maxCompressedLength(I)I

    move-result p0

    return p0
.end method

.method public static uncompress([BII[BI)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/iq80/snappy/CorruptionException;
        }
    .end annotation

    invoke-static {p0, p1, p2, p3, p4}, Lorg/iq80/snappy/SnappyDecompressor;->uncompress([BII[BI)I

    move-result p0

    return p0
.end method

.method public static uncompress([BII)[B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/iq80/snappy/CorruptionException;
        }
    .end annotation

    invoke-static {p0, p1, p2}, Lorg/iq80/snappy/SnappyDecompressor;->uncompress([BII)[B

    move-result-object p0

    return-object p0
.end method
