###### Class org.iq80.snappy.SnappyFramedInputStream (org.iq80.snappy.SnappyFramedInputStream)
.class public Lorg/iq80/snappy/SnappyFramedInputStream;
.super Lorg/iq80/snappy/AbstractSnappyInputStream;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;Z)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v3, 0x4

    sget-object v5, Lorg/iq80/snappy/SnappyFramed;->HEADER_BYTES:[B

    const/high16 v2, 0x10000

    move-object v0, p0

    move-object v1, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, Lorg/iq80/snappy/AbstractSnappyInputStream;-><init>(Ljava/io/InputStream;IIZ[B)V

    return-void
.end method


# virtual methods
.method public bridge synthetic available()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0}, Lorg/iq80/snappy/AbstractSnappyInputStream;->available()I

    move-result v0

    return v0
.end method

.method public bridge synthetic close()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0}, Lorg/iq80/snappy/AbstractSnappyInputStream;->close()V

    return-void
.end method

.method public getFrameData([B[BI)Lorg/iq80/snappy/AbstractSnappyInputStream$FrameData;
    .registers 4

    const/4 p1, 0x3

    aget-byte p1, p2, p1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    const/4 p3, 0x2

    aget-byte p3, p2, p3

    and-int/lit16 p3, p3, 0xff

    shl-int/lit8 p3, p3, 0x10

    or-int/2addr p1, p3

    const/4 p3, 0x1

    aget-byte p3, p2, p3

    and-int/lit16 p3, p3, 0xff

    shl-int/lit8 p3, p3, 0x8

    or-int/2addr p1, p3

    const/4 p3, 0x0

    aget-byte p2, p2, p3

    and-int/lit16 p2, p2, 0xff

    or-int/2addr p1, p2

    new-instance p2, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameData;

    const/4 p3, 0x4

    invoke-direct {p2, p1, p3}, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameData;-><init>(II)V

    return-object p2
.end method

.method public getFrameMetaData([B)Lorg/iq80/snappy/AbstractSnappyInputStream$FrameMetaData;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    aget-byte v1, p1, v0

    const/16 v2, 0xff

    and-int/2addr v1, v2

    const/4 v3, 0x2

    aget-byte v3, p1, v3

    and-int/2addr v3, v2

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v1, v3

    const/4 v3, 0x3

    aget-byte v3, p1, v3

    and-int/2addr v3, v2

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v1, v3

    const/4 v3, 0x0

    aget-byte p1, p1, v3

    and-int/2addr p1, v2

    const/4 v4, 0x5

    if-eqz p1, :cond_54

    if-eq p1, v0, :cond_50

    if-eq p1, v2, :cond_3e

    const/16 v0, 0x7f

    if-le p1, v0, :cond_26

    sget-object v0, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;->SKIP:Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    goto :goto_57

    :cond_26
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unsupported unskippable chunk: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3e
    const/4 v3, 0x6

    if-ne v1, v3, :cond_44

    sget-object v0, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;->SKIP:Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    goto :goto_57

    :cond_44
    new-instance p1, Ljava/io/IOException;

    const-string v0, "stream identifier chunk with invalid length: "

    invoke-static {v1, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_50
    sget-object v0, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;->RAW:Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    :goto_52
    const/4 v3, 0x5

    goto :goto_57

    :cond_54
    sget-object v0, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;->UNCOMPRESS:Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;

    goto :goto_52

    :goto_57
    if-lt v1, v3, :cond_5f

    new-instance p1, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameMetaData;

    invoke-direct {p1, v0, v1}, Lorg/iq80/snappy/AbstractSnappyInputStream$FrameMetaData;-><init>(Lorg/iq80/snappy/AbstractSnappyInputStream$FrameAction;I)V

    return-object p1

    :cond_5f
    new-instance v0, Ljava/io/IOException;

    const-string v2, "invalid length: "

    const-string v3, " for chunk flag: "

    invoke-static {v1, v2, v3}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bridge synthetic read()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0}, Lorg/iq80/snappy/AbstractSnappyInputStream;->read()I

    move-result v0

    return v0
.end method

.method public bridge synthetic read([BII)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3}, Lorg/iq80/snappy/AbstractSnappyInputStream;->read([BII)I

    move-result p1

    return p1
.end method
