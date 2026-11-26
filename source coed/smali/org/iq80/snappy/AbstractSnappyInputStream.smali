###### Class org.iq80.snappy.AbstractSnappyInputStream (org.iq80.snappy.AbstractSnappyInputStream)
.class abstract Lorg/iq80/snappy/AbstractSnappyInputStream;
.super Ljava/io/InputStream;


# instance fields
.field private buffer:[B

.field private closed:Z

.field private eof:Z

.field private final frameHeader:[B

.field private final in:Ljava/io/InputStream;

.field private input:[B

.field private position:I

.field private final recycler:Lorg/iq80/snappy/BufferRecycler;

.field private uncompressed:[B

.field private valid:I

.field private final verifyChecksums:Z


# direct methods
.method public constructor <init>(Ljava/io/InputStream;IIZ[B)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    iput-object p1, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->in:Ljava/io/InputStream;

    iput-boolean p4, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->verifyChecksums:Z

    invoke-static {}, Lorg/iq80/snappy/BufferRecycler;->instance()Lorg/iq80/snappy/BufferRecycler;

    move-result-object p4

    iput-object p4, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->recycler:Lorg/iq80/snappy/BufferRecycler;

    add-int/lit8 p2, p2, 0x5

    invoke-direct {p0, p2}, Lorg/iq80/snappy/AbstractSnappyInputStream;->allocateBuffersBasedOnSize(I)V

    new-array p2, p3, [B

    iput-object p2, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->frameHeader:[B

    array-length p2, p5

    new-array p3, p2, [B

    const/4 p4, 0x0

    invoke-static {p1, p3, p4, p2}, Lorg/iq80/snappy/SnappyInternalUtils;->readBytes(Ljava/io/InputStream;[BII)I

    move-result p1

    array-length p2, p5

    if-lt p1, p2, :cond_30

    invoke-static {p5, p3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_28

    return-void

    :cond_28
    new-instance p1, Ljava/io/IOException;

    const-string p2, "invalid stream header"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_30
    new-instance p1, Ljava/io/EOFException;

    const-string p2, "encountered EOF while reading stream header"

    invoke-direct {p1, p2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private allocateBuffersBasedOnSize(I)V
    .registers 3

    iget-object v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->recycler:Lorg/iq80/snappy/BufferRecycler;

    invoke-virtual {v0, p1}, Lorg/iq80/snappy/BufferRecycler;->allocInputBuffer(I)[B

    move-result-object v0

    iput-object v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->input:[B

    iget-object v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->recycler:Lorg/iq80/snappy/BufferRecycler;

    invoke-virtual {v0, p1}, Lorg/iq80/snappy/BufferRecycler;->allocDecodeBuffer(I)[B

    move-result-object p1

    iput-object p1, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->uncompressed:[B

    return-void
.end method

.method private ensureBuffer()Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/iq80/snappy/AbstractSnappyInputStream;->available()I

    move-result v0

    const/4 v1, 0x1

    if-lez v0, :cond_8

    return v1

    :cond_8
    iget-boolean v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->eof:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_e

    return v2

    :cond_e
    invoke-direct {p0}, Lorg/iq80/snappy/AbstractSnappyInputStream;->readBlockHeader()Z

    move-result v0

    if-nez v0, :cond_17

    iput-boolean v1, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->eof:Z

    return v2

    :cond_17
    iget-object v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->frameHeader:[B

    invoke-virtual {p0, v0}, Lorg/iq80/snappy/AbstractSnappyInputStream;->getFrameMetaData([B)Lorg/iq80/snappy/AbstractSnappyInputStream$FrameMetaData;

    move-result-object v0

    sget-object v3, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;->SKIP:Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    iget-object v4, v0, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameMetaData;->frameAction:Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    if-ne v3, v4, :cond_2f

    iget-object v1, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->in:Ljava/io/InputStream;

    iget v0, v0, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameMetaData;->length:I

    invoke-static {v1, v0}, Lorg/iq80/snappy/SnappyInternalUtils;->skip(Ljava/io/InputStream;I)I

    invoke-direct {p0}, Lorg/iq80/snappy/AbstractSnappyInputStream;->ensureBuffer()Z

    move-result v0

    return v0

    :cond_2f
    iget v3, v0, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameMetaData;->length:I

    iget-object v4, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->input:[B

    array-length v4, v4

    if-le v3, v4, :cond_39

    invoke-direct {p0, v3}, Lorg/iq80/snappy/AbstractSnappyInputStream;->allocateBuffersBasedOnSize(I)V

    :cond_39
    iget-object v3, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->in:Ljava/io/InputStream;

    iget-object v4, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->input:[B

    iget v5, v0, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameMetaData;->length:I

    invoke-static {v3, v4, v2, v5}, Lorg/iq80/snappy/SnappyInternalUtils;->readBytes(Ljava/io/InputStream;[BII)I

    move-result v3

    iget v4, v0, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameMetaData;->length:I

    if-ne v3, v4, :cond_a5

    iget-object v4, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->frameHeader:[B

    iget-object v5, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->input:[B

    invoke-virtual {p0, v4, v5, v3}, Lorg/iq80/snappy/AbstractSnappyInputStream;->getFrameData([B[BI)Lorg/iq80/snappy/AbstractSnappyInputStream$FrameData;

    move-result-object v4

    sget-object v5, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;->UNCOMPRESS:Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    iget-object v0, v0, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameMetaData;->frameAction:Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    if-ne v5, v0, :cond_7e

    iget-object v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->input:[B

    iget v5, v4, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameData;->offset:I

    invoke-static {v0, v5}, Lorg/iq80/snappy/Snappy;->getUncompressedLength([BI)I

    move-result v0

    iget-object v5, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->uncompressed:[B

    array-length v5, v5

    if-le v0, v5, :cond_6a

    iget-object v5, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->recycler:Lorg/iq80/snappy/BufferRecycler;

    invoke-virtual {v5, v0}, Lorg/iq80/snappy/BufferRecycler;->allocDecodeBuffer(I)[B

    move-result-object v0

    iput-object v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->uncompressed:[B

    :cond_6a
    iget-object v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->input:[B

    iget v5, v4, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameData;->offset:I

    sub-int/2addr v3, v5

    iget-object v6, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->uncompressed:[B

    invoke-static {v0, v5, v3, v6, v2}, Lorg/iq80/snappy/Snappy;->uncompress([BII[BI)I

    move-result v0

    iput v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->valid:I

    iget-object v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->uncompressed:[B

    iput-object v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->buffer:[B

    iput v2, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->position:I

    goto :goto_88

    :cond_7e
    iget v0, v4, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameData;->offset:I

    iput v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->position:I

    iget-object v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->input:[B

    iput-object v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->buffer:[B

    iput v3, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->valid:I

    :goto_88
    iget-boolean v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->verifyChecksums:Z

    if-eqz v0, :cond_a4

    iget-object v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->buffer:[B

    iget v2, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->position:I

    iget v3, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->valid:I

    sub-int/2addr v3, v2

    invoke-static {v0, v2, v3}, Lorg/iq80/snappy/Crc32C;->maskedCrc32c([BII)I

    move-result v0

    iget v2, v4, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameData;->checkSum:I

    if-ne v2, v0, :cond_9c

    goto :goto_a4

    :cond_9c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Corrupt input: invalid checksum"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a4
    :goto_a4
    return v1

    :cond_a5
    new-instance v0, Ljava/io/EOFException;

    const-string v1, "unexpectd EOF when reading frame"

    invoke-direct {v0, v1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private readBlockHeader()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->in:Ljava/io/InputStream;

    iget-object v1, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->frameHeader:[B

    array-length v2, v1

    const/4 v3, 0x0

    invoke-static {v0, v1, v3, v2}, Lorg/iq80/snappy/SnappyInternalUtils;->readBytes(Ljava/io/InputStream;[BII)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_e

    return v3

    :cond_e
    iget-object v1, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->frameHeader:[B

    array-length v1, v1

    if-lt v0, v1, :cond_15

    const/4 v0, 0x1

    return v0

    :cond_15
    new-instance v0, Ljava/io/EOFException;

    const-string v1, "encountered EOF while reading block header"

    invoke-direct {v0, v1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public available()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->closed:Z

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    iget v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->valid:I

    iget v1, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->position:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public close()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    :try_start_1
    iget-object v1, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_1b

    iget-boolean v1, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->closed:Z

    if-nez v1, :cond_1a

    iput-boolean v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->closed:Z

    iget-object v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->recycler:Lorg/iq80/snappy/BufferRecycler;

    iget-object v1, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->input:[B

    invoke-virtual {v0, v1}, Lorg/iq80/snappy/BufferRecycler;->releaseInputBuffer([B)V

    iget-object v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->recycler:Lorg/iq80/snappy/BufferRecycler;

    iget-object v1, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->uncompressed:[B

    invoke-virtual {v0, v1}, Lorg/iq80/snappy/BufferRecycler;->releaseDecodeBuffer([B)V

    :cond_1a
    return-void

    :catchall_1b
    move-exception v1

    iget-boolean v2, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->closed:Z

    if-nez v2, :cond_30

    iput-boolean v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->closed:Z

    iget-object v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->recycler:Lorg/iq80/snappy/BufferRecycler;

    iget-object v2, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->input:[B

    invoke-virtual {v0, v2}, Lorg/iq80/snappy/BufferRecycler;->releaseInputBuffer([B)V

    iget-object v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->recycler:Lorg/iq80/snappy/BufferRecycler;

    iget-object v2, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->uncompressed:[B

    invoke-virtual {v0, v2}, Lorg/iq80/snappy/BufferRecycler;->releaseDecodeBuffer([B)V

    :cond_30
    throw v1
.end method

.method public abstract getFrameData([B[BI)Lorg/iq80/snappy/AbstractSnappyInputStream$FrameData;
.end method

.method public abstract getFrameMetaData([B)Lorg/iq80/snappy/AbstractSnappyInputStream$FrameMetaData;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public read()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->closed:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_6

    return v1

    :cond_6
    invoke-direct {p0}, Lorg/iq80/snappy/AbstractSnappyInputStream;->ensureBuffer()Z

    move-result v0

    if-nez v0, :cond_d

    return v1

    :cond_d
    iget-object v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->buffer:[B

    iget v1, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->position:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->position:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public read([BII)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "output is null"

    invoke-static {p1, v2, v1}, Lorg/iq80/snappy/SnappyInternalUtils;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    add-int v1, p2, p3

    array-length v2, p1

    invoke-static {p2, v1, v2}, Lorg/iq80/snappy/SnappyInternalUtils;->checkPositionIndexes(III)V

    iget-boolean v1, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->closed:Z

    if-nez v1, :cond_32

    if-nez p3, :cond_15

    return v0

    :cond_15
    invoke-direct {p0}, Lorg/iq80/snappy/AbstractSnappyInputStream;->ensureBuffer()Z

    move-result v0

    if-nez v0, :cond_1d

    const/4 p1, -0x1

    return p1

    :cond_1d
    invoke-virtual {p0}, Lorg/iq80/snappy/AbstractSnappyInputStream;->available()I

    move-result v0

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    iget-object v0, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->buffer:[B

    iget v1, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->position:I

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->position:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/iq80/snappy/AbstractSnappyInputStream;->position:I

    return p3

    :cond_32
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Stream is closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class org.iq80.snappy.AbstractSnappyInputStream.FrameAction (org.iq80.snappy.AbstractSnappyInputStream$FrameAction)
.class final enum Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FrameAction"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

.field public static final enum RAW:Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

.field public static final enum SKIP:Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

.field public static final enum UNCOMPRESS:Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    const-string v1, "RAW"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;->RAW:Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    new-instance v1, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    const-string v3, "SKIP"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;->SKIP:Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    new-instance v3, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    const-string v5, "UNCOMPRESS"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;->UNCOMPRESS:Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;->$VALUES:[Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;
    .registers 2

    const-class v0, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    return-object p0
.end method

.method public static values()[Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;
    .registers 1

    sget-object v0, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;->$VALUES:[Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    invoke-virtual {v0}, [Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    return-object v0
.end method

###### Class org.iq80.snappy.AbstractSnappyInputStream.FrameData (org.iq80.snappy.AbstractSnappyInputStream$FrameData)
.class public final Lorg/iq80/snappy/AbstractSnappyInputStream$FrameData;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FrameData"
.end annotation


# instance fields
.field final checkSum:I

.field final offset:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameData;->checkSum:I

    iput p2, p0, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameData;->offset:I

    return-void
.end method

###### Class org.iq80.snappy.AbstractSnappyInputStream.FrameMetaData (org.iq80.snappy.AbstractSnappyInputStream$FrameMetaData)
.class public final Lorg/iq80/snappy/AbstractSnappyInputStream$FrameMetaData;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FrameMetaData"
.end annotation


# instance fields
.field final frameAction:Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

.field final length:I


# direct methods
.method public constructor <init>(Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameMetaData;->frameAction:Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    iput p2, p0, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameMetaData;->length:I

    return-void
.end method
