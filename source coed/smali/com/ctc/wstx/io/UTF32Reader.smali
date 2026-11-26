###### Class com.ctc.wstx.io.UTF32Reader (com.ctc.wstx.io.UTF32Reader)
.class public final Lcom/ctc/wstx/io/UTF32Reader;
.super Lcom/ctc/wstx/io/BaseReader;


# instance fields
.field protected final mBigEndian:Z

.field protected mByteCount:I

.field protected mCharCount:I

.field protected mSurrogate:C

.field protected mXml11:Z


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;[BIIZZ)V
    .registers 8

    invoke-direct/range {p0 .. p6}, Lcom/ctc/wstx/io/BaseReader;-><init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;[BIIZ)V

    move-object p1, p0

    const/4 p2, 0x0

    iput-char p2, p1, Lcom/ctc/wstx/io/UTF32Reader;->mSurrogate:C

    iput p2, p1, Lcom/ctc/wstx/io/UTF32Reader;->mCharCount:I

    iput p2, p1, Lcom/ctc/wstx/io/UTF32Reader;->mByteCount:I

    iput-boolean p7, p1, Lcom/ctc/wstx/io/UTF32Reader;->mBigEndian:Z

    return-void
.end method

.method private loadMore(I)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/UTF32Reader;->mByteCount:I

    iget v1, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBufferEnd:I

    sub-int/2addr v1, p1

    add-int/2addr v1, v0

    iput v1, p0, Lcom/ctc/wstx/io/UTF32Reader;->mByteCount:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-lez p1, :cond_2a

    iget v2, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    if-lez v2, :cond_39

    invoke-virtual {p0}, Lcom/ctc/wstx/io/BaseReader;->canModifyBuffer()Z

    move-result v2

    if-eqz v2, :cond_39

    const/4 v2, 0x0

    :goto_17
    if-ge v2, p1, :cond_25

    iget-object v3, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBuffer:[B

    iget v4, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    add-int/2addr v4, v2

    aget-byte v4, v3, v4

    aput-byte v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_25
    iput v0, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    iput p1, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBufferEnd:I

    goto :goto_39

    :cond_2a
    invoke-virtual {p0}, Lcom/ctc/wstx/io/BaseReader;->readBytes()I

    move-result p1

    if-ge p1, v1, :cond_39

    if-gez p1, :cond_36

    invoke-virtual {p0}, Lcom/ctc/wstx/io/BaseReader;->freeBuffers()V

    return v0

    :cond_36
    invoke-virtual {p0}, Lcom/ctc/wstx/io/BaseReader;->reportStrangeStream()V

    :cond_39
    :goto_39
    iget p1, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBufferEnd:I

    iget v0, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    sub-int v0, p1, v0

    const/4 v2, 0x4

    if-ge v0, v2, :cond_56

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/BaseReader;->readBytesAt(I)I

    move-result p1

    if-ge p1, v1, :cond_39

    if-gez p1, :cond_52

    invoke-virtual {p0}, Lcom/ctc/wstx/io/BaseReader;->freeBuffers()V

    iget p1, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBufferEnd:I

    invoke-direct {p0, p1, v2}, Lcom/ctc/wstx/io/UTF32Reader;->reportUnexpectedEOF(II)V

    :cond_52
    invoke-virtual {p0}, Lcom/ctc/wstx/io/BaseReader;->reportStrangeStream()V

    goto :goto_39

    :cond_56
    return v1
.end method

.method private reportInvalid(IILjava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/UTF32Reader;->mByteCount:I

    iget v1, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    iget v1, p0, Lcom/ctc/wstx/io/UTF32Reader;->mCharCount:I

    add-int/2addr v1, p2

    new-instance p2, Ljava/io/CharConversionException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid UTF-32 character 0x"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " at char #"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", byte #"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/CharConversionException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private reportUnexpectedEOF(II)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/UTF32Reader;->mByteCount:I

    add-int/2addr v0, p1

    iget v1, p0, Lcom/ctc/wstx/io/UTF32Reader;->mCharCount:I

    new-instance v2, Ljava/io/CharConversionException;

    const-string v3, ", needed "

    const-string v4, ", at char #"

    const-string v5, "Unexpected EOF in the middle of a 4-byte UTF-32 char: got "

    invoke-static {v5, p1, v3, p2, v4}, Landroidx/appcompat/widget/z;->f(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", byte #"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/io/CharConversionException;-><init>(Ljava/lang/String;)V

    throw v2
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
    .registers 13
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
    const/4 v0, 0x0

    const/4 v2, 0x1

    if-ge p3, v2, :cond_15

    return v0

    :cond_15
    add-int/2addr p3, p2

    iget-char v2, p0, Lcom/ctc/wstx/io/UTF32Reader;->mSurrogate:C

    const/4 v3, 0x4

    if-eqz v2, :cond_22

    add-int/lit8 v1, p2, 0x1

    aput-char v2, p1, p2

    iput-char v0, p0, Lcom/ctc/wstx/io/UTF32Reader;->mSurrogate:C

    goto :goto_3b

    :cond_22
    iget v0, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBufferEnd:I

    iget v2, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    sub-int/2addr v0, v2

    if-ge v0, v3, :cond_3a

    invoke-direct {p0, v0}, Lcom/ctc/wstx/io/UTF32Reader;->loadMore(I)Z

    move-result v2

    if-nez v2, :cond_3a

    if-nez v0, :cond_32

    return v1

    :cond_32
    iget v0, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBufferEnd:I

    iget v1, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    sub-int/2addr v0, v1

    invoke-direct {p0, v0, v3}, Lcom/ctc/wstx/io/UTF32Reader;->reportUnexpectedEOF(II)V

    :cond_3a
    move v1, p2

    :goto_3b
    iget-object v0, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBuffer:[B

    iget v2, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBufferEnd:I

    sub-int/2addr v2, v3

    :goto_40
    if-ge v1, p3, :cond_119

    iget v3, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    if-le v3, v2, :cond_48

    goto/16 :goto_119

    :cond_48
    iget-boolean v4, p0, Lcom/ctc/wstx/io/UTF32Reader;->mBigEndian:Z

    if-eqz v4, :cond_6a

    aget-byte v4, v0, v3

    shl-int/lit8 v4, v4, 0x18

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v4, v5

    add-int/lit8 v5, v3, 0x2

    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    add-int/lit8 v5, v3, 0x3

    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    :goto_68
    or-int/2addr v4, v5

    goto :goto_87

    :cond_6a
    aget-byte v4, v0, v3

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    add-int/lit8 v5, v3, 0x2

    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v4, v5

    add-int/lit8 v5, v3, 0x3

    aget-byte v5, v0, v5

    shl-int/lit8 v5, v5, 0x18

    goto :goto_68

    :goto_87
    add-int/lit8 v3, v3, 0x4

    iput v3, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    const/16 v3, 0x7f

    if-lt v4, v3, :cond_111

    const/16 v3, 0x9f

    const/16 v5, 0xa

    if-gt v4, v3, :cond_a8

    iget-boolean v3, p0, Lcom/ctc/wstx/io/UTF32Reader;->mXml11:Z

    if-eqz v3, :cond_111

    const/16 v3, 0x85

    if-eq v4, v3, :cond_a4

    sub-int v3, v1, p2

    const-string v6, "(can only be included via entity in xml 1.1)"

    invoke-direct {p0, v4, v3, v6}, Lcom/ctc/wstx/io/UTF32Reader;->reportInvalid(IILjava/lang/String;)V

    :cond_a4
    :goto_a4
    const/16 v4, 0xa

    goto/16 :goto_111

    :cond_a8
    const v3, 0xd800

    if-lt v4, v3, :cond_108

    const v5, 0x10ffff

    if-le v4, v5, :cond_ce

    sub-int v6, v1, p2

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "(above "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ") "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v4, v6, v5}, Lcom/ctc/wstx/io/UTF32Reader;->reportInvalid(IILjava/lang/String;)V

    :cond_ce
    const v5, 0xffff

    if-le v4, v5, :cond_ee

    const/high16 v5, 0x10000

    sub-int/2addr v4, v5

    add-int/lit8 v5, v1, 0x1

    shr-int/lit8 v6, v4, 0xa

    add-int/2addr v6, v3

    int-to-char v3, v6

    aput-char v3, p1, v1

    and-int/lit16 v1, v4, 0x3ff

    const v3, 0xdc00

    or-int v4, v1, v3

    if-lt v5, p3, :cond_ec

    int-to-char p1, v4

    iput-char p1, p0, Lcom/ctc/wstx/io/UTF32Reader;->mSurrogate:C

    move v1, v5

    goto :goto_119

    :cond_ec
    move v1, v5

    goto :goto_111

    :cond_ee
    const v3, 0xe000

    if-ge v4, v3, :cond_fb

    sub-int v3, v1, p2

    const-string v5, "(a surrogate char) "

    invoke-direct {p0, v4, v3, v5}, Lcom/ctc/wstx/io/UTF32Reader;->reportInvalid(IILjava/lang/String;)V

    goto :goto_111

    :cond_fb
    const v3, 0xfffe

    if-lt v4, v3, :cond_111

    sub-int v3, v1, p2

    const-string v5, ""

    invoke-direct {p0, v4, v3, v5}, Lcom/ctc/wstx/io/UTF32Reader;->reportInvalid(IILjava/lang/String;)V

    goto :goto_111

    :cond_108
    const/16 v3, 0x2028

    if-ne v4, v3, :cond_111

    iget-boolean v3, p0, Lcom/ctc/wstx/io/UTF32Reader;->mXml11:Z

    if-eqz v3, :cond_111

    goto :goto_a4

    :cond_111
    :goto_111
    add-int/lit8 v3, v1, 0x1

    int-to-char v4, v4

    aput-char v4, p1, v1

    move v1, v3

    goto/16 :goto_40

    :cond_119
    :goto_119
    sub-int/2addr v1, p2

    iget p1, p0, Lcom/ctc/wstx/io/UTF32Reader;->mCharCount:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/ctc/wstx/io/UTF32Reader;->mCharCount:I

    return v1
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
    iput-boolean p1, p0, Lcom/ctc/wstx/io/UTF32Reader;->mXml11:Z

    return-void
.end method
