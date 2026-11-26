###### Class com.ctc.wstx.io.BaseReader (com.ctc.wstx.io.BaseReader)
.class abstract Lcom/ctc/wstx/io/BaseReader;
.super Ljava/io/Reader;


# static fields
.field static final CHAR_DEL:C = '\u007f'

.field protected static final CONVERT_LSEP_TO:C = '\n'

.field protected static final CONVERT_NEL_TO:C = '\n'

.field protected static final NULL_BYTE:C

.field protected static final NULL_CHAR:C


# instance fields
.field protected mByteBuffer:[B

.field protected mByteBufferEnd:I

.field protected mBytePtr:I

.field protected final mConfig:Lcom/ctc/wstx/api/ReaderConfig;

.field private mIn:Ljava/io/InputStream;

.field private final mRecycleBuffer:Z

.field protected mTmpBuf:[C


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;[BIIZ)V
    .registers 8

    invoke-direct {p0}, Ljava/io/Reader;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/io/BaseReader;->mTmpBuf:[C

    iput-object p1, p0, Lcom/ctc/wstx/io/BaseReader;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    iput-object p2, p0, Lcom/ctc/wstx/io/BaseReader;->mIn:Ljava/io/InputStream;

    iput-object p3, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBuffer:[B

    iput p4, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    iput p5, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBufferEnd:I

    iput-boolean p6, p0, Lcom/ctc/wstx/io/BaseReader;->mRecycleBuffer:Z

    return-void
.end method


# virtual methods
.method public final canModifyBuffer()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/io/BaseReader;->mRecycleBuffer:Z

    return v0
.end method

.method public close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/BaseReader;->mIn:Ljava/io/InputStream;

    if-eqz v0, :cond_d

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ctc/wstx/io/BaseReader;->mIn:Ljava/io/InputStream;

    invoke-virtual {p0}, Lcom/ctc/wstx/io/BaseReader;->freeBuffers()V

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_d
    return-void
.end method

.method public final freeBuffers()V
    .registers 3

    iget-boolean v0, p0, Lcom/ctc/wstx/io/BaseReader;->mRecycleBuffer:Z

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBuffer:[B

    if-eqz v0, :cond_12

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBuffer:[B

    iget-object v1, p0, Lcom/ctc/wstx/io/BaseReader;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    if-eqz v1, :cond_12

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/api/ReaderConfig;->freeFullBBuffer([B)V

    :cond_12
    return-void
.end method

.method public final getStream()Ljava/io/InputStream;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/io/BaseReader;->mIn:Ljava/io/InputStream;

    return-object v0
.end method

.method public read()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/BaseReader;->mTmpBuf:[C

    const/4 v1, 0x1

    if-nez v0, :cond_9

    new-array v0, v1, [C

    iput-object v0, p0, Lcom/ctc/wstx/io/BaseReader;->mTmpBuf:[C

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/io/BaseReader;->mTmpBuf:[C

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Ljava/io/Reader;->read([CII)I

    move-result v0

    if-ge v0, v1, :cond_14

    const/4 v0, -0x1

    return v0

    :cond_14
    iget-object v0, p0, Lcom/ctc/wstx/io/BaseReader;->mTmpBuf:[C

    aget-char v0, v0, v2

    return v0
.end method

.method public final readBytes()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    iput v0, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBufferEnd:I

    iget-object v1, p0, Lcom/ctc/wstx/io/BaseReader;->mIn:Ljava/io/InputStream;

    if-eqz v1, :cond_15

    iget-object v2, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBuffer:[B

    array-length v3, v2

    invoke-virtual {v1, v2, v0, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-lez v0, :cond_14

    iput v0, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBufferEnd:I

    :cond_14
    return v0

    :cond_15
    const/4 v0, -0x1

    return v0
.end method

.method public final readBytesAt(I)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/BaseReader;->mIn:Ljava/io/InputStream;

    if-eqz v0, :cond_14

    iget-object v1, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBuffer:[B

    array-length v2, v1

    sub-int/2addr v2, p1

    invoke-virtual {v0, v1, p1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    if-lez p1, :cond_13

    iget v0, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBufferEnd:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBufferEnd:I

    :cond_13
    return p1

    :cond_14
    const/4 p1, -0x1

    return p1
.end method

.method public reportBounds([CII)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    const-string v1, ","

    const-string v2, "), cbuf["

    const-string v3, "read(buf,"

    invoke-static {v3, p2, v1, p3, v2}, Landroidx/appcompat/widget/z;->f(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    array-length p1, p1

    const-string p3, "]"

    invoke-static {p2, p1, p3}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public reportInvalidXml11(III)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/CharConversionException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid character 0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", can only be included in xml 1.1 using character entities (at char #"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", byte #"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-static {v1, p2, p1}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/CharConversionException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public reportStrangeStream()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Strange I/O stream, returned 0 bytes on read"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract setXmlCompliancy(I)V
.end method
