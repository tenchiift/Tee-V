###### Class com.ctc.wstx.io.UTF8Reader (com.ctc.wstx.io.UTF8Reader)
.class public final Lcom/ctc/wstx/io/UTF8Reader;
.super Lcom/ctc/wstx/io/BaseReader;


# instance fields
.field mByteCount:I

.field mCharCount:I

.field mSurrogate:C

.field mXml11:Z


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;[BIIZ)V
    .registers 7

    invoke-direct/range {p0 .. p6}, Lcom/ctc/wstx/io/BaseReader;-><init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;[BIIZ)V

    move-object p1, p0

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/ctc/wstx/io/UTF8Reader;->mXml11:Z

    iput-char p2, p1, Lcom/ctc/wstx/io/UTF8Reader;->mSurrogate:C

    iput p2, p1, Lcom/ctc/wstx/io/UTF8Reader;->mCharCount:I

    iput p2, p1, Lcom/ctc/wstx/io/UTF8Reader;->mByteCount:I

    return-void
.end method

.method private loadMore(I)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/UTF8Reader;->mByteCount:I

    iget v1, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBufferEnd:I

    sub-int/2addr v1, p1

    add-int/2addr v1, v0

    iput v1, p0, Lcom/ctc/wstx/io/UTF8Reader;->mByteCount:I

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
    iget-object p1, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBuffer:[B

    iget v2, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    aget-byte p1, p1, v2

    if-ltz p1, :cond_42

    return v1

    :cond_42
    and-int/lit16 v2, p1, 0xe0

    const/16 v3, 0xc0

    if-ne v2, v3, :cond_4a

    const/4 p1, 0x2

    goto :goto_60

    :cond_4a
    and-int/lit16 v2, p1, 0xf0

    const/16 v3, 0xe0

    if-ne v2, v3, :cond_52

    const/4 p1, 0x3

    goto :goto_60

    :cond_52
    and-int/lit16 v2, p1, 0xf8

    const/16 v3, 0xf0

    if-ne v2, v3, :cond_5a

    const/4 p1, 0x4

    goto :goto_60

    :cond_5a
    and-int/lit16 p1, p1, 0xff

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/io/UTF8Reader;->reportInvalidInitial(II)V

    const/4 p1, 0x1

    :cond_60
    :goto_60
    iget v0, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    add-int/2addr v0, p1

    iget v2, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBufferEnd:I

    if-le v0, v2, :cond_7b

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/io/BaseReader;->readBytesAt(I)I

    move-result v0

    if-ge v0, v1, :cond_60

    if-gez v0, :cond_77

    invoke-virtual {p0}, Lcom/ctc/wstx/io/BaseReader;->freeBuffers()V

    iget v0, p0, Lcom/ctc/wstx/io/BaseReader;->mByteBufferEnd:I

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/io/UTF8Reader;->reportUnexpectedEOF(II)V

    :cond_77
    invoke-virtual {p0}, Lcom/ctc/wstx/io/BaseReader;->reportStrangeStream()V

    goto :goto_60

    :cond_7b
    return v1
.end method

.method private reportInvalid(IILjava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/UTF8Reader;->mByteCount:I

    iget v1, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    iget v1, p0, Lcom/ctc/wstx/io/UTF8Reader;->mCharCount:I

    add-int/2addr v1, p2

    new-instance p2, Ljava/io/CharConversionException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid UTF-8 character 0x"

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

.method private reportInvalidInitial(II)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/UTF8Reader;->mByteCount:I

    iget v1, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    iget v1, p0, Lcom/ctc/wstx/io/UTF8Reader;->mCharCount:I

    add-int/2addr v1, p2

    add-int/lit8 v1, v1, 0x1

    new-instance p2, Ljava/io/CharConversionException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid UTF-8 start byte 0x"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " (at char #"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", byte #"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-static {v2, v0, p1}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/CharConversionException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private reportInvalidOther(II)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/UTF8Reader;->mByteCount:I

    iget v1, p0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    iget v1, p0, Lcom/ctc/wstx/io/UTF8Reader;->mCharCount:I

    add-int/2addr v1, p2

    new-instance p2, Ljava/io/CharConversionException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid UTF-8 middle byte 0x"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " (at char #"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", byte #"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-static {v2, v0, p1}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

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

    iget v0, p0, Lcom/ctc/wstx/io/UTF8Reader;->mByteCount:I

    add-int/2addr v0, p1

    iget v1, p0, Lcom/ctc/wstx/io/UTF8Reader;->mCharCount:I

    new-instance v2, Ljava/io/CharConversionException;

    const-string v3, ", needed "

    const-string v4, ", at char #"

    const-string v5, "Unexpected EOF in the middle of a multi-byte char: got "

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
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    if-ltz v2, :cond_f

    add-int v4, v2, v3

    array-length v5, v1

    if-le v4, v5, :cond_12

    :cond_f
    invoke-virtual/range {p0 .. p3}, Lcom/ctc/wstx/io/BaseReader;->reportBounds([CII)V

    :cond_12
    iget-object v4, v0, Lcom/ctc/wstx/io/BaseReader;->mByteBuffer:[B

    const/4 v5, -0x1

    if-nez v4, :cond_18

    return v5

    :cond_18
    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ge v3, v7, :cond_1d

    return v6

    :cond_1d
    add-int/2addr v3, v2

    iget-char v8, v0, Lcom/ctc/wstx/io/UTF8Reader;->mSurrogate:C

    if-eqz v8, :cond_34

    add-int/lit8 v4, v2, 0x1

    aput-char v8, v1, v2

    iput-char v6, v0, Lcom/ctc/wstx/io/UTF8Reader;->mSurrogate:C

    iget v6, v0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    iget v8, v0, Lcom/ctc/wstx/io/BaseReader;->mByteBufferEnd:I

    if-lt v6, v8, :cond_4a

    iget v1, v0, Lcom/ctc/wstx/io/UTF8Reader;->mCharCount:I

    add-int/2addr v1, v7

    iput v1, v0, Lcom/ctc/wstx/io/UTF8Reader;->mCharCount:I

    return v7

    :cond_34
    iget v6, v0, Lcom/ctc/wstx/io/BaseReader;->mByteBufferEnd:I

    iget v8, v0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    sub-int/2addr v6, v8

    const/4 v9, 0x4

    if-ge v6, v9, :cond_49

    if-lt v6, v7, :cond_42

    aget-byte v4, v4, v8

    if-gez v4, :cond_49

    :cond_42
    invoke-direct {v0, v6}, Lcom/ctc/wstx/io/UTF8Reader;->loadMore(I)Z

    move-result v4

    if-nez v4, :cond_49

    return v5

    :cond_49
    move v4, v2

    :cond_4a
    iget-object v6, v0, Lcom/ctc/wstx/io/BaseReader;->mByteBuffer:[B

    iget v8, v0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    iget v9, v0, Lcom/ctc/wstx/io/BaseReader;->mByteBufferEnd:I

    :cond_50
    :goto_50
    if-ge v4, v3, :cond_1c8

    add-int/lit8 v10, v8, 0x1

    aget-byte v8, v6, v8

    const/16 v11, 0x7f

    if-ltz v8, :cond_ab

    if-ne v8, v11, :cond_6c

    iget-boolean v12, v0, Lcom/ctc/wstx/io/UTF8Reader;->mXml11:Z

    if-eqz v12, :cond_6c

    iget v12, v0, Lcom/ctc/wstx/io/UTF8Reader;->mByteCount:I

    add-int/2addr v12, v10

    sub-int/2addr v12, v7

    iget v13, v0, Lcom/ctc/wstx/io/UTF8Reader;->mCharCount:I

    sub-int v14, v4, v2

    add-int/2addr v14, v13

    invoke-virtual {v0, v8, v12, v14}, Lcom/ctc/wstx/io/BaseReader;->reportInvalidXml11(III)V

    :cond_6c
    add-int/lit8 v12, v4, 0x1

    int-to-char v8, v8

    aput-char v8, v1, v4

    sub-int v4, v3, v12

    sub-int v8, v9, v10

    if-ge v8, v4, :cond_78

    move v4, v8

    :cond_78
    add-int v13, v10, v4

    :goto_7a
    move v8, v10

    move v4, v12

    if-lt v8, v13, :cond_80

    goto/16 :goto_1c8

    :cond_80
    add-int/lit8 v10, v8, 0x1

    aget-byte v8, v6, v8

    and-int/lit16 v8, v8, 0xff

    if-lt v8, v11, :cond_a5

    if-ne v8, v11, :cond_ab

    iget-boolean v11, v0, Lcom/ctc/wstx/io/UTF8Reader;->mXml11:Z

    if-eqz v11, :cond_9a

    iget v11, v0, Lcom/ctc/wstx/io/UTF8Reader;->mByteCount:I

    add-int/2addr v11, v10

    sub-int/2addr v11, v7

    iget v12, v0, Lcom/ctc/wstx/io/UTF8Reader;->mCharCount:I

    sub-int v14, v4, v2

    add-int/2addr v14, v12

    invoke-virtual {v0, v8, v11, v14}, Lcom/ctc/wstx/io/BaseReader;->reportInvalidXml11(III)V

    :cond_9a
    add-int/lit8 v11, v4, 0x1

    int-to-char v8, v8

    aput-char v8, v1, v4

    move v8, v10

    move v4, v11

    if-lt v10, v13, :cond_50

    goto/16 :goto_1c8

    :cond_a5
    add-int/lit8 v12, v4, 0x1

    int-to-char v8, v8

    aput-char v8, v1, v4

    goto :goto_7a

    :cond_ab
    and-int/lit16 v12, v8, 0xe0

    const/16 v14, 0xc0

    if-ne v12, v14, :cond_b5

    and-int/lit8 v8, v8, 0x1f

    :goto_b3
    const/4 v12, 0x1

    goto :goto_d1

    :cond_b5
    and-int/lit16 v12, v8, 0xf0

    const/16 v14, 0xe0

    if-ne v12, v14, :cond_bf

    and-int/lit8 v8, v8, 0xf

    const/4 v12, 0x2

    goto :goto_d1

    :cond_bf
    and-int/lit16 v12, v8, 0xf8

    const/16 v14, 0xf0

    if-ne v12, v14, :cond_c9

    and-int/lit8 v8, v8, 0xf

    const/4 v12, 0x3

    goto :goto_d1

    :cond_c9
    and-int/lit16 v12, v8, 0xff

    sub-int v14, v4, v2

    invoke-direct {v0, v12, v14}, Lcom/ctc/wstx/io/UTF8Reader;->reportInvalidInitial(II)V

    goto :goto_b3

    :goto_d1
    sub-int v14, v9, v10

    if-ge v14, v12, :cond_d9

    add-int/lit8 v8, v10, -0x1

    goto/16 :goto_1c8

    :cond_d9
    add-int/lit8 v14, v10, 0x1

    aget-byte v15, v6, v10

    and-int/lit16 v5, v15, 0xc0

    const/16 v11, 0x80

    if-eq v5, v11, :cond_ea

    and-int/lit16 v5, v15, 0xff

    sub-int v13, v4, v2

    invoke-direct {v0, v5, v13}, Lcom/ctc/wstx/io/UTF8Reader;->reportInvalidOther(II)V

    :cond_ea
    shl-int/lit8 v5, v8, 0x6

    and-int/lit8 v8, v15, 0x3f

    or-int/2addr v5, v8

    const/16 v8, 0xa

    if-le v12, v7, :cond_198

    add-int/lit8 v13, v10, 0x2

    aget-byte v14, v6, v14

    and-int/lit16 v15, v14, 0xc0

    if-eq v15, v11, :cond_105

    and-int/lit16 v15, v14, 0xff

    const/16 v16, 0x1

    sub-int v7, v4, v2

    invoke-direct {v0, v15, v7}, Lcom/ctc/wstx/io/UTF8Reader;->reportInvalidOther(II)V

    goto :goto_107

    :cond_105
    const/16 v16, 0x1

    :goto_107
    shl-int/lit8 v5, v5, 0x6

    and-int/lit8 v7, v14, 0x3f

    or-int/2addr v5, v7

    const v7, 0xd800

    const/4 v14, 0x2

    if-le v12, v14, :cond_162

    add-int/lit8 v8, v10, 0x3

    aget-byte v10, v6, v13

    and-int/lit16 v12, v10, 0xc0

    if-eq v12, v11, :cond_121

    and-int/lit16 v11, v10, 0xff

    sub-int v12, v4, v2

    invoke-direct {v0, v11, v12}, Lcom/ctc/wstx/io/UTF8Reader;->reportInvalidOther(II)V

    :cond_121
    shl-int/lit8 v5, v5, 0x6

    and-int/lit8 v10, v10, 0x3f

    or-int/2addr v5, v10

    const v10, 0x10ffff

    if-le v5, v10, :cond_147

    sub-int v11, v4, v2

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "(above "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v10}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ") "

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v5, v11, v10}, Lcom/ctc/wstx/io/UTF8Reader;->reportInvalid(IILjava/lang/String;)V

    :cond_147
    const/high16 v10, 0x10000

    sub-int/2addr v5, v10

    add-int/lit8 v10, v4, 0x1

    shr-int/lit8 v11, v5, 0xa

    add-int/2addr v11, v7

    int-to-char v7, v11

    aput-char v7, v1, v4

    and-int/lit16 v4, v5, 0x3ff

    const v5, 0xdc00

    or-int/2addr v5, v4

    if-lt v10, v3, :cond_160

    int-to-char v1, v5

    iput-char v1, v0, Lcom/ctc/wstx/io/UTF8Reader;->mSurrogate:C

    move v4, v10

    goto/16 :goto_1c8

    :cond_160
    move v4, v10

    goto :goto_1ba

    :cond_162
    if-lt v5, v7, :cond_17e

    const v7, 0xe000

    if-ge v5, v7, :cond_171

    sub-int v7, v4, v2

    const-string v8, "(a surrogate character) "

    invoke-direct {v0, v5, v7, v8}, Lcom/ctc/wstx/io/UTF8Reader;->reportInvalid(IILjava/lang/String;)V

    goto :goto_196

    :cond_171
    const v7, 0xfffe

    if-lt v5, v7, :cond_196

    sub-int v7, v4, v2

    const-string v8, ""

    invoke-direct {v0, v5, v7, v8}, Lcom/ctc/wstx/io/UTF8Reader;->reportInvalid(IILjava/lang/String;)V

    goto :goto_196

    :cond_17e
    iget-boolean v7, v0, Lcom/ctc/wstx/io/UTF8Reader;->mXml11:Z

    if-eqz v7, :cond_196

    const/16 v7, 0x2028

    if-ne v5, v7, :cond_196

    if-le v4, v2, :cond_192

    add-int/lit8 v5, v4, -0x1

    aget-char v7, v1, v5

    const/16 v10, 0xd

    if-ne v7, v10, :cond_192

    aput-char v8, v1, v5

    :cond_192
    move v8, v13

    :goto_193
    const/16 v5, 0xa

    goto :goto_1ba

    :cond_196
    :goto_196
    move v8, v13

    goto :goto_1ba

    :cond_198
    const/16 v16, 0x1

    iget-boolean v7, v0, Lcom/ctc/wstx/io/UTF8Reader;->mXml11:Z

    if-eqz v7, :cond_1b9

    const/16 v7, 0x9f

    if-gt v5, v7, :cond_1b9

    const/16 v7, 0x85

    if-ne v5, v7, :cond_1a8

    move v8, v14

    goto :goto_193

    :cond_1a8
    const/16 v7, 0x7f

    if-lt v5, v7, :cond_1b9

    iget v7, v0, Lcom/ctc/wstx/io/UTF8Reader;->mByteCount:I

    add-int/2addr v7, v14

    add-int/lit8 v7, v7, -0x1

    iget v8, v0, Lcom/ctc/wstx/io/UTF8Reader;->mCharCount:I

    sub-int v10, v4, v2

    add-int/2addr v10, v8

    invoke-virtual {v0, v5, v7, v10}, Lcom/ctc/wstx/io/BaseReader;->reportInvalidXml11(III)V

    :cond_1b9
    move v8, v14

    :goto_1ba
    add-int/lit8 v7, v4, 0x1

    int-to-char v5, v5

    aput-char v5, v1, v4

    if-lt v8, v9, :cond_1c3

    move v4, v7

    goto :goto_1c8

    :cond_1c3
    move v4, v7

    const/4 v5, -0x1

    const/4 v7, 0x1

    goto/16 :goto_50

    :cond_1c8
    :goto_1c8
    iput v8, v0, Lcom/ctc/wstx/io/BaseReader;->mBytePtr:I

    sub-int/2addr v4, v2

    iget v1, v0, Lcom/ctc/wstx/io/UTF8Reader;->mCharCount:I

    add-int/2addr v1, v4

    iput v1, v0, Lcom/ctc/wstx/io/UTF8Reader;->mCharCount:I

    return v4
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
    iput-boolean p1, p0, Lcom/ctc/wstx/io/UTF8Reader;->mXml11:Z

    return-void
.end method
