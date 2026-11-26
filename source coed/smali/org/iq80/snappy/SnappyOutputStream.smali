###### Class org.iq80.snappy.SnappyOutputStream (org.iq80.snappy.SnappyOutputStream)
.class public Lorg/iq80/snappy/SnappyOutputStream;
.super Lorg/iq80/snappy/AbstractSnappyOutputStream;


# static fields
.field static final MAX_BLOCK_SIZE:I = 0x8000

.field public static final MIN_COMPRESSION_RATIO:D = 0.875

.field static final STREAM_HEADER:[B


# instance fields
.field private final calculateChecksum:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x7

    new-array v0, v0, [B

    fill-array-data v0, :array_a

    sput-object v0, Lorg/iq80/snappy/SnappyOutputStream;->STREAM_HEADER:[B

    return-void

    nop

    :array_a
    .array-data 1
        0x73t
        0x6et
        0x61t
        0x70t
        0x70t
        0x79t
        0x0t
    .end array-data
.end method

.method public constructor <init>(Ljava/io/OutputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lorg/iq80/snappy/SnappyOutputStream;-><init>(Ljava/io/OutputStream;Z)V

    return-void
.end method

.method private constructor <init>(Ljava/io/OutputStream;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0x8000

    const-wide/high16 v1, 0x3fec000000000000L    # 0.875

    invoke-direct {p0, p1, v0, v1, v2}, Lorg/iq80/snappy/AbstractSnappyOutputStream;-><init>(Ljava/io/OutputStream;ID)V

    iput-boolean p2, p0, Lorg/iq80/snappy/SnappyOutputStream;->calculateChecksum:Z

    return-void
.end method

.method public static newChecksumFreeBenchmarkOutputStream(Ljava/io/OutputStream;)Lorg/iq80/snappy/SnappyOutputStream;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/iq80/snappy/SnappyOutputStream;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/iq80/snappy/SnappyOutputStream;-><init>(Ljava/io/OutputStream;Z)V

    return-object v0
.end method


# virtual methods
.method public calculateCRC32C([BII)I
    .registers 5

    iget-boolean v0, p0, Lorg/iq80/snappy/SnappyOutputStream;->calculateChecksum:Z

    if-eqz v0, :cond_9

    invoke-super {p0, p1, p2, p3}, Lorg/iq80/snappy/AbstractSnappyOutputStream;->calculateCRC32C([BII)I

    move-result p1

    return p1

    :cond_9
    const/4 p1, 0x0

    return p1
.end method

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
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1, p5}, Ljava/io/OutputStream;->write(I)V

    ushr-int/lit8 p5, p4, 0x8

    invoke-virtual {p1, p5}, Ljava/io/OutputStream;->write(I)V

    invoke-virtual {p1, p4}, Ljava/io/OutputStream;->write(I)V

    ushr-int/lit8 p5, p6, 0x18

    invoke-virtual {p1, p5}, Ljava/io/OutputStream;->write(I)V

    ushr-int/lit8 p5, p6, 0x10

    invoke-virtual {p1, p5}, Ljava/io/OutputStream;->write(I)V

    ushr-int/lit8 p5, p6, 0x8

    invoke-virtual {p1, p5}, Ljava/io/OutputStream;->write(I)V

    invoke-virtual {p1, p6}, Ljava/io/OutputStream;->write(I)V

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

    sget-object v0, Lorg/iq80/snappy/SnappyOutputStream;->STREAM_HEADER:[B

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method
