###### Class com.ctc.wstx.sw.AsciiXmlWriter (com.ctc.wstx.sw.AsciiXmlWriter)
.class public final Lcom/ctc/wstx/sw/AsciiXmlWriter;
.super Lcom/ctc/wstx/sw/EncodingXmlWriter;


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;Lcom/ctc/wstx/api/WriterConfig;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "US-ASCII"

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/ctc/wstx/sw/EncodingXmlWriter;-><init>(Ljava/io/OutputStream;Lcom/ctc/wstx/api/WriterConfig;Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public handleInvalidAsciiChar(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flush()V

    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid XML character (0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "); can only be output using character entity when using US-ASCII encoding"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public writeAttrValue(Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_8
    if-lez v0, :cond_b7

    iget-object v4, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v4, v4

    sub-int/2addr v4, v1

    const/4 v5, 0x1

    if-ge v4, v5, :cond_1a

    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flushBuffer()V

    iget-object v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v4, v1

    const/4 v1, 0x0

    :cond_1a
    iget v5, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    if-eqz v5, :cond_32

    add-int/lit8 v4, v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->calcSurrogate(I)I

    move-result v3

    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAsEntity(I)I

    move-result v1

    add-int/lit8 v0, v0, -0x1

    move v3, v4

    goto :goto_8

    :cond_32
    if-le v4, v0, :cond_35

    move v4, v0

    :cond_35
    add-int v5, v3, v4

    :goto_37
    if-ge v3, v5, :cond_b4

    add-int/lit8 v6, v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x20

    if-ge v7, v8, :cond_73

    const/16 v3, 0xd

    if-ne v7, v3, :cond_55

    iget-boolean v3, p0, Lcom/ctc/wstx/sw/XmlWriter;->mEscapeCR:Z

    if-nez v3, :cond_a6

    iget-object v3, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    add-int/lit8 v8, v1, 0x1

    int-to-byte v7, v7

    aput-byte v7, v3, v1

    :goto_52
    move v3, v6

    move v1, v8

    goto :goto_37

    :cond_55
    const/16 v3, 0xa

    if-eq v7, v3, :cond_a6

    const/16 v3, 0x9

    if-eq v7, v3, :cond_a6

    iget-boolean v3, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckContent:Z

    if-eqz v3, :cond_a6

    iget-boolean v3, p0, Lcom/ctc/wstx/sw/XmlWriter;->mXml11:Z

    if-eqz v3, :cond_67

    if-nez v7, :cond_a6

    :cond_67
    invoke-virtual {p0, v7}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result v3

    iget-object v7, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    add-int/lit8 v8, v1, 0x1

    int-to-byte v3, v3

    aput-byte v3, v7, v1

    goto :goto_52

    :cond_73
    const/16 v8, 0x7f

    if-ge v7, v8, :cond_8b

    const/16 v3, 0x3c

    if-eq v7, v3, :cond_a6

    const/16 v3, 0x26

    if-eq v7, v3, :cond_a6

    const/16 v3, 0x22

    if-eq v7, v3, :cond_a6

    iget-object v3, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    add-int/lit8 v8, v1, 0x1

    int-to-byte v7, v7

    aput-byte v7, v3, v1

    goto :goto_52

    :cond_8b
    const v8, 0xd800

    if-lt v7, v8, :cond_a6

    const v8, 0xdfff

    if-gt v7, v8, :cond_a6

    iput v7, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    if-ne v6, v5, :cond_9b

    move v3, v6

    goto :goto_b4

    :cond_9b
    add-int/lit8 v3, v3, 0x2

    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->calcSurrogate(I)I

    move-result v7

    goto :goto_a7

    :cond_a6
    move v3, v6

    :goto_a7
    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0, v7}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAsEntity(I)I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v3

    goto/16 :goto_8

    :cond_b4
    :goto_b4
    sub-int/2addr v0, v4

    goto/16 :goto_8

    :cond_b7
    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    return-void
.end method

.method public writeAttrValue([CII)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    :goto_2
    if-lez p3, :cond_a7

    iget-object v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v1, v1

    sub-int/2addr v1, v0

    const/4 v2, 0x1

    if-ge v1, v2, :cond_14

    iput v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flushBuffer()V

    iget-object v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v1, v0

    const/4 v0, 0x0

    :cond_14
    iget v2, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    if-eqz v2, :cond_2a

    add-int/lit8 v1, p2, 0x1

    aget-char p2, p1, p2

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->calcSurrogate(I)I

    move-result p2

    iput v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAsEntity(I)I

    move-result v0

    add-int/lit8 p3, p3, -0x1

    move p2, v1

    goto :goto_2

    :cond_2a
    if-le v1, p3, :cond_2d

    move v1, p3

    :cond_2d
    add-int v2, p2, v1

    :goto_2f
    if-ge p2, v2, :cond_a4

    add-int/lit8 v3, p2, 0x1

    aget-char v4, p1, p2

    const/16 v5, 0x20

    if-ge v4, v5, :cond_69

    const/16 p2, 0xd

    if-ne v4, p2, :cond_4b

    iget-boolean p2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mEscapeCR:Z

    if-nez p2, :cond_9a

    iget-object p2, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    add-int/lit8 v5, v0, 0x1

    int-to-byte v4, v4

    aput-byte v4, p2, v0

    :goto_48
    move p2, v3

    move v0, v5

    goto :goto_2f

    :cond_4b
    const/16 p2, 0xa

    if-eq v4, p2, :cond_9a

    const/16 p2, 0x9

    if-eq v4, p2, :cond_9a

    iget-boolean p2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckContent:Z

    if-eqz p2, :cond_9a

    iget-boolean p2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mXml11:Z

    if-eqz p2, :cond_5d

    if-nez v4, :cond_9a

    :cond_5d
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result p2

    iget-object v4, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    add-int/lit8 v5, v0, 0x1

    int-to-byte p2, p2

    aput-byte p2, v4, v0

    goto :goto_48

    :cond_69
    const/16 v5, 0x7f

    if-ge v4, v5, :cond_81

    const/16 p2, 0x3c

    if-eq v4, p2, :cond_9a

    const/16 p2, 0x26

    if-eq v4, p2, :cond_9a

    const/16 p2, 0x22

    if-eq v4, p2, :cond_9a

    iget-object p2, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    add-int/lit8 v5, v0, 0x1

    int-to-byte v4, v4

    aput-byte v4, p2, v0

    goto :goto_48

    :cond_81
    const v5, 0xd800

    if-lt v4, v5, :cond_9a

    const v5, 0xdfff

    if-gt v4, v5, :cond_9a

    iput v4, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    if-ne v3, v2, :cond_91

    :goto_8f
    move p2, v3

    goto :goto_a4

    :cond_91
    add-int/lit8 p2, p2, 0x2

    aget-char v3, p1, v3

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->calcSurrogate(I)I

    move-result v4

    move v3, p2

    :cond_9a
    iput v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAsEntity(I)I

    move-result p2

    sub-int/2addr v2, v3

    sub-int/2addr v1, v2

    move v0, p2

    goto :goto_8f

    :cond_a4
    :goto_a4
    sub-int/2addr p3, v1

    goto/16 :goto_2

    :cond_a7
    iput v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    return-void
.end method

.method public writeCDataContent(Ljava/lang/String;)I
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget-boolean v1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckContent:Z

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-nez v1, :cond_e

    invoke-virtual {p0, p1, v3, v0}, Lcom/ctc/wstx/sw/AsciiXmlWriter;->writeRaw(Ljava/lang/String;II)V

    return v2

    :cond_e
    iget v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    const/4 v4, 0x0

    :goto_11
    if-lez v0, :cond_a0

    iget-object v5, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v5, v5

    sub-int/2addr v5, v1

    const/4 v6, 0x1

    if-ge v5, v6, :cond_23

    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flushBuffer()V

    iget-object v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v5, v1

    const/4 v1, 0x0

    :cond_23
    if-le v5, v0, :cond_26

    move v5, v0

    :cond_26
    add-int v6, v4, v5

    :goto_28
    if-ge v4, v6, :cond_9d

    add-int/lit8 v7, v4, 0x1

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x20

    if-ge v8, v9, :cond_49

    const/16 v4, 0xa

    if-ne v8, v4, :cond_39

    goto :goto_93

    :cond_39
    const/16 v4, 0xd

    if-ne v8, v4, :cond_3e

    goto :goto_93

    :cond_3e
    const/16 v4, 0x9

    if-eq v8, v4, :cond_93

    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0, v8}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result v8

    goto :goto_93

    :cond_49
    const/16 v9, 0x7e

    if-le v8, v9, :cond_60

    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    const/16 v4, 0x7f

    if-le v8, v4, :cond_57

    invoke-virtual {p0, v8}, Lcom/ctc/wstx/sw/AsciiXmlWriter;->handleInvalidAsciiChar(I)V

    goto :goto_93

    :cond_57
    iget-boolean v4, p0, Lcom/ctc/wstx/sw/XmlWriter;->mXml11:Z

    if-eqz v4, :cond_93

    invoke-virtual {p0, v8}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result v8

    goto :goto_93

    :cond_60
    const/16 v9, 0x3e

    if-ne v8, v9, :cond_93

    const/4 v10, 0x2

    if-le v7, v10, :cond_93

    add-int/lit8 v10, v4, -0x1

    invoke-virtual {p1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    const/16 v11, 0x5d

    if-ne v10, v11, :cond_93

    add-int/lit8 v4, v4, -0x2

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-ne v10, v11, :cond_93

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mFixContent:Z

    if-nez v0, :cond_7e

    return v4

    :cond_7e
    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeCDataEnd()V

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeCDataStart()V

    invoke-virtual {p0, v9}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    iget v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v7

    move v4, v7

    goto/16 :goto_11

    :cond_93
    :goto_93
    iget-object v4, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    add-int/lit8 v9, v1, 0x1

    int-to-byte v8, v8

    aput-byte v8, v4, v1

    move v4, v7

    move v1, v9

    goto :goto_28

    :cond_9d
    sub-int/2addr v0, v5

    goto/16 :goto_11

    :cond_a0
    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    return v2
.end method

.method public writeCDataContent([CII)I
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckContent:Z

    const/4 v1, -0x1

    if-nez v0, :cond_9

    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/sw/AsciiXmlWriter;->writeRaw([CII)V

    return v1

    :cond_9
    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    move v2, p2

    :goto_c
    if-lez p3, :cond_92

    iget-object v3, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v3, v3

    sub-int/2addr v3, v0

    const/4 v4, 0x1

    if-ge v3, v4, :cond_1e

    iput v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flushBuffer()V

    iget-object v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v3, v0

    const/4 v0, 0x0

    :cond_1e
    if-le v3, p3, :cond_21

    move v3, p3

    :cond_21
    add-int v4, v2, v3

    :goto_23
    if-ge v2, v4, :cond_8f

    add-int/lit8 v5, v2, 0x1

    aget-char v6, p1, v2

    const/16 v7, 0x20

    if-ge v6, v7, :cond_42

    const/16 v2, 0xa

    if-ne v6, v2, :cond_32

    goto :goto_85

    :cond_32
    const/16 v2, 0xd

    if-ne v6, v2, :cond_37

    goto :goto_85

    :cond_37
    const/16 v2, 0x9

    if-eq v6, v2, :cond_85

    iput v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result v6

    goto :goto_85

    :cond_42
    const/16 v7, 0x7e

    if-le v6, v7, :cond_59

    iput v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    const/16 v2, 0x7f

    if-le v6, v2, :cond_50

    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sw/AsciiXmlWriter;->handleInvalidAsciiChar(I)V

    goto :goto_85

    :cond_50
    iget-boolean v2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mXml11:Z

    if-eqz v2, :cond_85

    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result v6

    goto :goto_85

    :cond_59
    const/16 v7, 0x3e

    if-ne v6, v7, :cond_85

    add-int/lit8 v8, p2, 0x3

    if-lt v5, v8, :cond_85

    add-int/lit8 v8, v2, -0x1

    aget-char v8, p1, v8

    const/16 v9, 0x5d

    if-ne v8, v9, :cond_85

    add-int/lit8 v2, v2, -0x2

    aget-char v8, p1, v2

    if-ne v8, v9, :cond_85

    iget-boolean v6, p0, Lcom/ctc/wstx/sw/XmlWriter;->mFixContent:Z

    if-nez v6, :cond_74

    return v2

    :cond_74
    iput v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeCDataEnd()V

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeCDataStart()V

    invoke-virtual {p0, v7}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAscii(B)V

    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    sub-int/2addr v4, v5

    sub-int/2addr v3, v4

    move v2, v5

    goto :goto_8f

    :cond_85
    :goto_85
    iget-object v2, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    add-int/lit8 v7, v0, 0x1

    int-to-byte v6, v6

    aput-byte v6, v2, v0

    move v2, v5

    move v0, v7

    goto :goto_23

    :cond_8f
    :goto_8f
    sub-int/2addr p3, v3

    goto/16 :goto_c

    :cond_92
    iput v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    return v1
.end method

.method public writeCommentContent(Ljava/lang/String;)I
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget-boolean v1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckContent:Z

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-nez v1, :cond_e

    invoke-virtual {p0, p1, v3, v0}, Lcom/ctc/wstx/sw/AsciiXmlWriter;->writeRaw(Ljava/lang/String;II)V

    return v2

    :cond_e
    iget v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    const/4 v4, 0x0

    :goto_11
    if-lez v0, :cond_9a

    iget-object v5, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v5, v5

    sub-int/2addr v5, v1

    const/4 v6, 0x1

    if-ge v5, v6, :cond_23

    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flushBuffer()V

    iget-object v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v5, v1

    const/4 v1, 0x0

    :cond_23
    if-le v5, v0, :cond_26

    move v5, v0

    :cond_26
    add-int v7, v4, v5

    :goto_28
    if-ge v4, v7, :cond_97

    add-int/lit8 v8, v4, 0x1

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x20

    if-ge v9, v10, :cond_49

    const/16 v4, 0xa

    if-ne v9, v4, :cond_39

    goto :goto_8d

    :cond_39
    const/16 v4, 0xd

    if-ne v9, v4, :cond_3e

    goto :goto_8d

    :cond_3e
    const/16 v4, 0x9

    if-eq v9, v4, :cond_8d

    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0, v9}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result v9

    goto :goto_8d

    :cond_49
    const/16 v11, 0x7e

    if-le v9, v11, :cond_60

    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    const/16 v4, 0x7f

    if-le v9, v4, :cond_57

    invoke-virtual {p0, v9}, Lcom/ctc/wstx/sw/AsciiXmlWriter;->handleInvalidAsciiChar(I)V

    goto :goto_8d

    :cond_57
    iget-boolean v4, p0, Lcom/ctc/wstx/sw/XmlWriter;->mXml11:Z

    if-eqz v4, :cond_8d

    invoke-virtual {p0, v9}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result v9

    goto :goto_8d

    :cond_60
    const/16 v11, 0x2d

    if-ne v9, v11, :cond_8d

    if-le v8, v6, :cond_8d

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-ne v12, v11, :cond_8d

    iget-boolean v6, p0, Lcom/ctc/wstx/sw/XmlWriter;->mFixContent:Z

    if-nez v6, :cond_73

    return v4

    :cond_73
    iget-object v4, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    add-int/lit8 v6, v1, 0x1

    aput-byte v10, v4, v1

    array-length v1, v4

    if-lt v6, v1, :cond_82

    iput v6, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flushBuffer()V

    const/4 v6, 0x0

    :cond_82
    iget-object v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    add-int/lit8 v4, v6, 0x1

    aput-byte v11, v1, v6

    sub-int/2addr v7, v8

    sub-int/2addr v5, v7

    move v1, v4

    move v4, v8

    goto :goto_97

    :cond_8d
    :goto_8d
    iget-object v4, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    add-int/lit8 v10, v1, 0x1

    int-to-byte v9, v9

    aput-byte v9, v4, v1

    move v4, v8

    move v1, v10

    goto :goto_28

    :cond_97
    :goto_97
    sub-int/2addr v0, v5

    goto/16 :goto_11

    :cond_9a
    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    return v2
.end method

.method public writePIData(Ljava/lang/String;)I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget-boolean v1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckContent:Z

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-nez v1, :cond_e

    invoke-virtual {p0, p1, v3, v0}, Lcom/ctc/wstx/sw/AsciiXmlWriter;->writeRaw(Ljava/lang/String;II)V

    return v2

    :cond_e
    iget v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    const/4 v4, 0x0

    :goto_11
    if-lez v0, :cond_7e

    iget-object v5, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v5, v5

    sub-int/2addr v5, v1

    const/4 v6, 0x1

    if-ge v5, v6, :cond_23

    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flushBuffer()V

    iget-object v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v5, v1

    const/4 v1, 0x0

    :cond_23
    if-le v5, v0, :cond_26

    move v5, v0

    :cond_26
    add-int v6, v4, v5

    :goto_28
    if-ge v4, v6, :cond_7c

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x20

    if-ge v7, v8, :cond_47

    const/16 v8, 0xa

    if-ne v7, v8, :cond_37

    goto :goto_71

    :cond_37
    const/16 v8, 0xd

    if-ne v7, v8, :cond_3c

    goto :goto_71

    :cond_3c
    const/16 v8, 0x9

    if-eq v7, v8, :cond_71

    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0, v7}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result v7

    goto :goto_71

    :cond_47
    const/16 v8, 0x7e

    if-le v7, v8, :cond_5e

    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    const/16 v8, 0x7f

    if-le v7, v8, :cond_55

    invoke-virtual {p0, v7}, Lcom/ctc/wstx/sw/AsciiXmlWriter;->handleInvalidAsciiChar(I)V

    goto :goto_71

    :cond_55
    iget-boolean v8, p0, Lcom/ctc/wstx/sw/XmlWriter;->mXml11:Z

    if-eqz v8, :cond_71

    invoke-virtual {p0, v7}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result v7

    goto :goto_71

    :cond_5e
    const/16 v8, 0x3e

    if-ne v7, v8, :cond_71

    if-lez v4, :cond_71

    add-int/lit8 v8, v4, -0x1

    invoke-virtual {p1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x3f

    if-ne v8, v9, :cond_71

    add-int/lit8 v4, v4, -0x2

    return v4

    :cond_71
    :goto_71
    iget-object v8, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    add-int/lit8 v9, v1, 0x1

    int-to-byte v7, v7

    aput-byte v7, v8, v1

    add-int/lit8 v4, v4, 0x1

    move v1, v9

    goto :goto_28

    :cond_7c
    sub-int/2addr v0, v5

    goto :goto_11

    :cond_7e
    iput v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    return v2
.end method

.method public writeRaw(Ljava/lang/String;II)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->throwUnpairedSurrogate()V

    :cond_7
    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    :goto_9
    if-lez p3, :cond_79

    iget-object v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v1, v1

    sub-int/2addr v1, v0

    const/4 v2, 0x1

    if-ge v1, v2, :cond_1b

    iput v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flushBuffer()V

    iget-object v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v1, v0

    const/4 v0, 0x0

    :cond_1b
    if-le v1, p3, :cond_1e

    move v1, p3

    :cond_1e
    iget-boolean v2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckContent:Z

    if-eqz v2, :cond_64

    add-int v2, p2, v1

    :goto_24
    if-ge p2, v2, :cond_77

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x20

    if-ge v3, v4, :cond_43

    const/16 v4, 0xa

    if-ne v3, v4, :cond_33

    goto :goto_59

    :cond_33
    const/16 v4, 0xd

    if-ne v3, v4, :cond_38

    goto :goto_59

    :cond_38
    const/16 v4, 0x9

    if-eq v3, v4, :cond_59

    iput v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result v3

    goto :goto_59

    :cond_43
    const/16 v4, 0x7e

    if-le v3, v4, :cond_59

    iput v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    const/16 v4, 0x7f

    if-le v3, v4, :cond_51

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sw/AsciiXmlWriter;->handleInvalidAsciiChar(I)V

    goto :goto_59

    :cond_51
    iget-boolean v4, p0, Lcom/ctc/wstx/sw/XmlWriter;->mXml11:Z

    if-eqz v4, :cond_59

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result v3

    :cond_59
    :goto_59
    iget-object v4, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    add-int/lit8 v5, v0, 0x1

    int-to-byte v3, v3

    aput-byte v3, v4, v0

    add-int/lit8 p2, p2, 0x1

    move v0, v5

    goto :goto_24

    :cond_64
    add-int v2, p2, v1

    :goto_66
    if-ge p2, v2, :cond_77

    iget-object v3, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    add-int/lit8 v4, v0, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    int-to-byte v5, v5

    aput-byte v5, v3, v0

    add-int/lit8 p2, p2, 0x1

    move v0, v4

    goto :goto_66

    :cond_77
    sub-int/2addr p3, v1

    goto :goto_9

    :cond_79
    iput v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    return-void
.end method

.method public writeRaw([CII)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->throwUnpairedSurrogate()V

    :cond_7
    iget v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    :goto_9
    if-lez p3, :cond_75

    iget-object v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v1, v1

    sub-int/2addr v1, v0

    const/4 v2, 0x1

    if-ge v1, v2, :cond_1b

    iput v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flushBuffer()V

    iget-object v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v1, v0

    const/4 v0, 0x0

    :cond_1b
    if-le v1, p3, :cond_1e

    move v1, p3

    :cond_1e
    iget-boolean v2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckContent:Z

    if-eqz v2, :cond_62

    add-int v2, p2, v1

    :goto_24
    if-ge p2, v2, :cond_73

    aget-char v3, p1, p2

    const/16 v4, 0x20

    if-ge v3, v4, :cond_41

    const/16 v4, 0xa

    if-ne v3, v4, :cond_31

    goto :goto_57

    :cond_31
    const/16 v4, 0xd

    if-ne v3, v4, :cond_36

    goto :goto_57

    :cond_36
    const/16 v4, 0x9

    if-eq v3, v4, :cond_57

    iput v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result v3

    goto :goto_57

    :cond_41
    const/16 v4, 0x7e

    if-le v3, v4, :cond_57

    iput v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    const/16 v4, 0x7f

    if-le v3, v4, :cond_4f

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sw/AsciiXmlWriter;->handleInvalidAsciiChar(I)V

    goto :goto_57

    :cond_4f
    iget-boolean v4, p0, Lcom/ctc/wstx/sw/XmlWriter;->mXml11:Z

    if-eqz v4, :cond_57

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result v3

    :cond_57
    :goto_57
    iget-object v4, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    add-int/lit8 v5, v0, 0x1

    int-to-byte v3, v3

    aput-byte v3, v4, v0

    add-int/lit8 p2, p2, 0x1

    move v0, v5

    goto :goto_24

    :cond_62
    add-int v2, p2, v1

    :goto_64
    if-ge p2, v2, :cond_73

    iget-object v3, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    add-int/lit8 v4, v0, 0x1

    aget-char v5, p1, p2

    int-to-byte v5, v5

    aput-byte v5, v3, v0

    add-int/lit8 p2, p2, 0x1

    move v0, v4

    goto :goto_64

    :cond_73
    sub-int/2addr p3, v1

    goto :goto_9

    :cond_75
    iput v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    return-void
.end method

.method public writeTextContent(Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-lez v0, :cond_d1

    iget-object v2, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v2, v2

    iget v3, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    sub-int/2addr v2, v3

    const/4 v3, 0x1

    if-ge v2, v3, :cond_16

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flushBuffer()V

    iget-object v2, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v2, v2

    :cond_16
    iget v4, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    if-eqz v4, :cond_2b

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->calcSurrogate(I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAsEntity(I)I

    add-int/lit8 v0, v0, -0x1

    move v1, v2

    goto :goto_5

    :cond_2b
    if-le v2, v0, :cond_2e

    move v2, v0

    :cond_2e
    add-int v4, v1, v2

    :goto_30
    if-ge v1, v4, :cond_ce

    add-int/lit8 v5, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x20

    if-ge v6, v7, :cond_7f

    const/16 v1, 0xa

    if-eq v6, v1, :cond_73

    const/16 v1, 0x9

    if-ne v6, v1, :cond_45

    goto :goto_73

    :cond_45
    const/16 v1, 0xd

    if-ne v6, v1, :cond_59

    iget-boolean v1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mEscapeCR:Z

    if-nez v1, :cond_c3

    iget-object v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    iget v7, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    add-int/lit8 v8, v7, 0x1

    iput v8, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    int-to-byte v6, v6

    aput-byte v6, v1, v7

    goto :goto_a6

    :cond_59
    iget-boolean v1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mXml11:Z

    if-eqz v1, :cond_5f

    if-nez v6, :cond_c3

    :cond_5f
    iget-boolean v1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckContent:Z

    if-eqz v1, :cond_c3

    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result v1

    iget-object v6, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    iget v7, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    add-int/lit8 v8, v7, 0x1

    iput v8, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    int-to-byte v1, v1

    aput-byte v1, v6, v7

    goto :goto_a6

    :cond_73
    :goto_73
    iget-object v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    iget v7, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    add-int/lit8 v8, v7, 0x1

    iput v8, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    int-to-byte v6, v6

    aput-byte v6, v1, v7

    goto :goto_a6

    :cond_7f
    const/16 v7, 0x7f

    if-ge v6, v7, :cond_a8

    const/16 v7, 0x3c

    if-eq v6, v7, :cond_c3

    const/16 v7, 0x26

    if-eq v6, v7, :cond_c3

    const/16 v7, 0x3e

    if-ne v6, v7, :cond_9b

    if-le v5, v3, :cond_c3

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v7, 0x5d

    if-eq v1, v7, :cond_c3

    :cond_9b
    iget-object v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    iget v7, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    add-int/lit8 v8, v7, 0x1

    iput v8, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    int-to-byte v6, v6

    aput-byte v6, v1, v7

    :goto_a6
    move v1, v5

    goto :goto_30

    :cond_a8
    const v3, 0xd800

    if-lt v6, v3, :cond_c3

    const v3, 0xdfff

    if-gt v6, v3, :cond_c3

    iput v6, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    if-ne v5, v4, :cond_b8

    move v1, v5

    goto :goto_ce

    :cond_b8
    add-int/lit8 v1, v1, 0x2

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->calcSurrogate(I)I

    move-result v6

    goto :goto_c4

    :cond_c3
    move v1, v5

    :goto_c4
    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAsEntity(I)I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    goto/16 :goto_5

    :cond_ce
    :goto_ce
    sub-int/2addr v0, v2

    goto/16 :goto_5

    :cond_d1
    return-void
.end method

.method public writeTextContent([CII)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    if-lez p3, :cond_bf

    iget-object v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v0, v0

    iget v1, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    sub-int/2addr v0, v1

    const/4 v1, 0x1

    if-ge v0, v1, :cond_11

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->flushBuffer()V

    iget-object v0, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    array-length v0, v0

    :cond_11
    iget v2, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    if-eqz v2, :cond_24

    add-int/lit8 v0, p2, 0x1

    aget-char p2, p1, p2

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->calcSurrogate(I)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAsEntity(I)I

    add-int/lit8 p3, p3, -0x1

    move p2, v0

    goto :goto_0

    :cond_24
    if-le v0, p3, :cond_27

    move v0, p3

    :cond_27
    add-int v2, p2, v0

    :goto_29
    if-ge p2, v2, :cond_bc

    add-int/lit8 v3, p2, 0x1

    aget-char v4, p1, p2

    const/16 v5, 0x20

    if-ge v4, v5, :cond_76

    const/16 p2, 0xa

    if-eq v4, p2, :cond_6a

    const/16 p2, 0x9

    if-ne v4, p2, :cond_3c

    goto :goto_6a

    :cond_3c
    const/16 p2, 0xd

    if-ne v4, p2, :cond_50

    iget-boolean p2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mEscapeCR:Z

    if-nez p2, :cond_b6

    iget-object p2, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    iget v5, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    int-to-byte v4, v4

    aput-byte v4, p2, v5

    goto :goto_9b

    :cond_50
    iget-boolean p2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mXml11:Z

    if-eqz p2, :cond_56

    if-nez v4, :cond_b6

    :cond_56
    iget-boolean p2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckContent:Z

    if-eqz p2, :cond_b6

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result p2

    iget-object v4, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    iget v5, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    int-to-byte p2, p2

    aput-byte p2, v4, v5

    goto :goto_9b

    :cond_6a
    :goto_6a
    iget-object p2, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    iget v5, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    int-to-byte v4, v4

    aput-byte v4, p2, v5

    goto :goto_9b

    :cond_76
    const/16 v5, 0x7f

    if-ge v4, v5, :cond_9d

    const/16 v5, 0x3c

    if-eq v4, v5, :cond_b6

    const/16 v5, 0x26

    if-eq v4, v5, :cond_b6

    const/16 v5, 0x3e

    if-ne v4, v5, :cond_90

    if-le v3, v1, :cond_b6

    add-int/lit8 p2, p2, -0x1

    aget-char p2, p1, p2

    const/16 v5, 0x5d

    if-eq p2, v5, :cond_b6

    :cond_90
    iget-object p2, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputBuffer:[B

    iget v5, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mOutputPtr:I

    int-to-byte v4, v4

    aput-byte v4, p2, v5

    :goto_9b
    move p2, v3

    goto :goto_29

    :cond_9d
    const v1, 0xd800

    if-lt v4, v1, :cond_b6

    const v1, 0xdfff

    if-gt v4, v1, :cond_b6

    iput v4, p0, Lcom/ctc/wstx/sw/EncodingXmlWriter;->mSurrogate:I

    if-ne v3, v2, :cond_ad

    :goto_ab
    move p2, v3

    goto :goto_bc

    :cond_ad
    add-int/lit8 p2, p2, 0x2

    aget-char v1, p1, v3

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->calcSurrogate(I)I

    move-result v4

    move v3, p2

    :cond_b6
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sw/EncodingXmlWriter;->writeAsEntity(I)I

    sub-int/2addr v2, v3

    sub-int/2addr v0, v2

    goto :goto_ab

    :cond_bc
    :goto_bc
    sub-int/2addr p3, v0

    goto/16 :goto_0

    :cond_bf
    return-void
.end method
