###### Class com.ctc.wstx.io.AsciiReader (com.ctc.wstx.io.AsciiReader)
.class public final Lcom/ctc/wstx/io/AsciiReader;
.super Lcom/ctc/wstx/io/BaseReader;


# instance fields
.field mCharCount:I

.field mXml11:Z


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;[BIIZ)V
    .registers 7

    invoke-direct/range {p0 .. p6}, Lcom/ctc/wstx/io/BaseReader;-><init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;[BIIZ)V

    move-object p1, p0

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/ctc/wstx/io/AsciiReader;->mXml11:Z

    iput p2, p1, Lcom/ctc/wstx/io/AsciiReader;->mCharCount:I

    return-void
.end method

.method private reportInvalidAscii(C)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/CharConversionException;

    const-string v1, "Invalid ascii byte; value above 7-bit ascii range ("

    const-string v2, "; at pos #"

    invoke-static {p1, v1, v2}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, p0, Lcom/ctc/wstx/io/AsciiReader;->mCharCount:I

    iget v2, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    add-int/2addr v1, v2

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/CharConversionException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public bridge synthetic close()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0}, Lcom/ctc/wstx/io/BaseReader;->close()V

    return-void
.end method

.method public bridge synthetic read()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-super {p0}, Lcom/ctc/wstx/io/BaseReader;->read()I

    move-result v0

    return v0
.end method

.method public read([CII)I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p2, :cond_7

    add-int v0, p2, p3

    array-length v1, p1

    if-le v0, v1, :cond_a

    :cond_7
    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/io/BaseReader;->reportBounds([CII)V

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBuffer:[B

    const/4 v1, -0x1

    if-nez v0, :cond_10

    return v1

    :cond_10
    const/4 v0, 0x1

    if-ge p3, v0, :cond_15

    const/4 p1, 0x0

    return p1

    :cond_15
    iget v0, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBufferEnd:I

    iget v2, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    sub-int v2, v0, v2

    if-gtz v2, :cond_31

    iget v2, p0, Lcom/ctc/wstx/io/AsciiReader;->mCharCount:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/ctc/wstx/io/AsciiReader;->mCharCount:I

    invoke-virtual {p0}, Lcom/ctc/wstx/io/BaseReader;->readBytes()I

    move-result v2

    if-gtz v2, :cond_31

    if-nez v2, :cond_2d

    invoke-virtual {p0}, Lcom/ctc/wstx/io/BaseReader;->reportStrangeStream()V

    :cond_2d
    invoke-virtual {p0}, Lcom/ctc/wstx/io/BaseReader;->freeBuffers()V

    return v1

    :cond_31
    if-le p3, v2, :cond_34

    move p3, v2

    :cond_34
    iget v0, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    add-int v1, v0, p3

    :goto_38
    if-ge v0, v1, :cond_5e

    iget-object v2, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBuffer:[B

    add-int/lit8 v3, v0, 0x1

    aget-byte v0, v2, v0

    int-to-char v0, v0

    const/16 v2, 0x7f

    if-lt v0, v2, :cond_57

    if-le v0, v2, :cond_4b

    invoke-direct {p0, v0}, Lcom/ctc/wstx/io/AsciiReader;->reportInvalidAscii(C)V

    goto :goto_57

    :cond_4b
    iget-boolean v2, p0, Lcom/ctc/wstx/io/AsciiReader;->mXml11:Z

    if-eqz v2, :cond_57

    iget v2, p0, Lcom/ctc/wstx/io/AsciiReader;->mCharCount:I

    iget v4, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    add-int/2addr v2, v4

    invoke-virtual {p0, v0, v2, v2}, Lcom/ctc/wstx/io/BaseReader;->reportInvalidXml11(III)V

    :cond_57
    :goto_57
    add-int/lit8 v2, p2, 0x1

    aput-char v0, p1, p2

    move p2, v2

    move v0, v3

    goto :goto_38

    :cond_5e
    iput v1, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    return p3
.end method

.method public setXmlCompliancy(I)V
    .registers 3

    const/16 v0, 0x110

    if-ne p1, v0, :cond_6

    const/4 p1, 0x1

    goto :goto_7

    :cond_6
    const/4 p1, 0x0

    :goto_7
    iput-boolean p1, p0, Lcom/ctc/wstx/io/AsciiReader;->mXml11:Z

    return-void
.end method
