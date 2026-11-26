###### Class org.iq80.snappy.SnappyFramedOutputStream (org.iq80.snappy.SnappyFramedOutputStream)
.class public final Lorg/iq80/snappy/SnappyFramedOutputStream;
.super Lorg/iq80/snappy/AbstractSnappyOutputStream;


# static fields
.field public static final DEFAULT_BLOCK_SIZE:I = 0x10000

.field public static final DEFAULT_MIN_COMPRESSION_RATIO:D = 0.85

.field public static final MAX_BLOCK_SIZE:I = 0x10000


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/high16 v0, 0x10000

    const-wide v1, 0x3feb333333333333L    # 0.85

    invoke-direct {p0, p1, v0, v1, v2}, Lorg/iq80/snappy/SnappyFramedOutputStream;-><init>(Ljava/io/OutputStream;ID)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;ID)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/iq80/snappy/AbstractSnappyOutputStream;-><init>(Ljava/io/OutputStream;ID)V

    const/4 p1, 0x0

    const/4 p3, 0x1

    if-lez p2, :cond_d

    const/high16 p4, 0x10000

    if-gt p2, p4, :cond_d

    const/4 p4, 0x1

    goto :goto_e

    :cond_d
    const/4 p4, 0x0

    :goto_e
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-array p3, p3, [Ljava/lang/Object;

    aput-object p2, p3, p1

    const-string p1, "blockSize must be in (0, 65536]"

    invoke-static {p4, p1, p3}, Lorg/iq80/snappy/SnappyInternalUtils;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic write(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0, p1}, Lorg/iq80/snappy/AbstractSnappyOutputStream;->write(I)V

    return-void
.end method

.method public bridge synthetic write([BII)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3}, Lorg/iq80/snappy/AbstractSnappyOutputStream;->write([BII)V

    return-void
.end method

.method public writeBlock(Ljava/io/OutputStream;[BIIZI)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    xor-int/lit8 p5, p5, 0x1

    invoke-virtual {p1, p5}, Ljava/io/OutputStream;->write(I)V

    add-int/lit8 p5, p4, 0x4

    invoke-virtual {p1, p5}, Ljava/io/OutputStream;->write(I)V

    ushr-int/lit8 v0, p5, 0x8

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    ushr-int/lit8 p5, p5, 0x10

    invoke-virtual {p1, p5}, Ljava/io/OutputStream;->write(I)V

    invoke-virtual {p1, p6}, Ljava/io/OutputStream;->write(I)V

    ushr-int/lit8 p5, p6, 0x8

    invoke-virtual {p1, p5}, Ljava/io/OutputStream;->write(I)V

    ushr-int/lit8 p5, p6, 0x10

    invoke-virtual {p1, p5}, Ljava/io/OutputStream;->write(I)V

    ushr-int/lit8 p5, p6, 0x18

    invoke-virtual {p1, p5}, Ljava/io/OutputStream;->write(I)V

    invoke-virtual {p1, p2, p3, p4}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method

.method public writeHeader(Ljava/io/OutputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lorg/iq80/snappy/SnappyFramed;->HEADER_BYTES:[B

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method
