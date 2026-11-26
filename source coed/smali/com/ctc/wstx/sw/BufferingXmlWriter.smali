###### Class com.ctc.wstx.sw.BufferingXmlWriter (com.ctc.wstx.sw.BufferingXmlWriter)
.class public final Lcom/ctc/wstx/sw/BufferingXmlWriter;
.super Lcom/ctc/wstx/sw/XmlWriter;

# interfaces
.implements Ljavax/xml/stream/XMLStreamConstants;


# static fields
.field static final DEFAULT_BUFFER_SIZE:I = 0x3e8

.field static final DEFAULT_SMALL_SIZE:I = 0x100

.field protected static final HIGHEST_ENCODABLE_ATTR_CHAR:I = 0x3c

.field protected static final HIGHEST_ENCODABLE_TEXT_CHAR:I = 0x3e

.field protected static final QUOTABLE_TEXT_CHARS:[I


# instance fields
.field private final mEncHighChar:I

.field final mEncQuoteChar:C

.field final mEncQuoteEntity:Ljava/lang/String;

.field protected final mOut:Ljava/io/Writer;

.field protected mOutputBufLen:I

.field protected mOutputBuffer:[C

.field protected mOutputPtr:I

.field protected final mSmallWriteSize:I

.field protected final mUnderlyingStream:Ljava/io/OutputStream;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    const/16 v0, 0x1000

    new-array v0, v0, [I

    const/4 v1, 0x0

    const/16 v2, 0x20

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Ljava/util/Arrays;->fill([IIII)V

    const/16 v2, 0x7f

    const/16 v4, 0xa0

    invoke-static {v0, v2, v4, v3}, Ljava/util/Arrays;->fill([IIII)V

    const/16 v2, 0x9

    aput v1, v0, v2

    const/16 v2, 0xa

    aput v1, v0, v2

    const/16 v1, 0x3c

    aput v3, v0, v1

    const/16 v1, 0x3e

    aput v3, v0, v1

    const/16 v1, 0x26

    aput v3, v0, v1

    sput-object v0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->QUOTABLE_TEXT_CHARS:[I

    return-void
.end method

.method public constructor <init>(Ljava/io/Writer;Lcom/ctc/wstx/api/WriterConfig;Ljava/lang/String;ZLjava/io/OutputStream;I)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p2, p3, p4}, Lcom/ctc/wstx/sw/XmlWriter;-><init>(Lcom/ctc/wstx/api/WriterConfig;Ljava/lang/String;Z)V

    iput-object p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    const/16 p1, 0x3e8

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/api/WriterConfig;->allocFullCBuffer(I)[C

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    array-length p1, p1

    iput p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    const/16 p1, 0x100

    iput p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mSmallWriteSize:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    iput-object p5, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mUnderlyingStream:Ljava/io/OutputStream;

    const/16 p1, 0x22

    iput-char p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mEncQuoteChar:C

    const-string p1, "&quot;"

    iput-object p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mEncQuoteEntity:Ljava/lang/String;

    const/4 p1, 0x1

    if-ge p6, p1, :cond_28

    invoke-static {p3}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->guessEncodingBitSize(Ljava/lang/String;)I

    move-result p6

    :cond_28
    const/16 p2, 0x10

    if-ge p6, p2, :cond_2e

    shl-int/2addr p1, p6

    goto :goto_31

    :cond_2e
    const p1, 0xfffe

    :goto_31
    iput p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mEncHighChar:I

    return-void
.end method

.method private final fastWriteRaw(C)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    if-lt v0, v1, :cond_e

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-direct {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flushBuffer()V

    :cond_e
    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    aput-char p1, v0, v1

    return-void
.end method

.method private final fastWriteRaw(CC)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    add-int/lit8 v0, v0, 0x1

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    if-lt v0, v1, :cond_10

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    if-nez v0, :cond_d

    return-void

    :cond_d
    invoke-direct {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flushBuffer()V

    :cond_10
    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    aput-char p1, v0, v1

    add-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    aput-char p2, v0, v2

    return-void
.end method

.method private final fastWriteRaw(Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    add-int v2, v1, v0

    iget v3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    if-lt v2, v3, :cond_1c

    iget-object v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    if-nez v1, :cond_11

    return-void

    :cond_11
    if-le v0, v3, :cond_17

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw(Ljava/lang/String;)V

    return-void

    :cond_17
    invoke-direct {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flushBuffer()V

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    :cond_1c
    const/4 v2, 0x0

    iget-object v3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    invoke-virtual {p1, v2, v0, v3, v1}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v1, v0

    iput v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    return-void
.end method

.method private final flushBuffer()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    if-lez v0, :cond_1a

    iget-object v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    if-eqz v1, :cond_1a

    iget v2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mLocPastChars:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mLocPastChars:I

    iget v2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mLocRowStartOffset:I

    sub-int/2addr v2, v0

    iput v2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mLocRowStartOffset:I

    const/4 v2, 0x0

    iput v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    iget-object v3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    invoke-virtual {v3, v1, v2, v0}, Ljava/io/Writer;->write([CII)V

    :cond_1a
    return-void
.end method

.method public static guessEncodingBitSize(Ljava/lang/String;)I
    .registers 4

    const/16 v0, 0x10

    if-eqz p0, :cond_37

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_b

    goto :goto_37

    :cond_b
    invoke-static {p0}, Lcom/ctc/wstx/io/CharsetNames;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "UTF-8"

    if-ne p0, v1, :cond_14

    return v0

    :cond_14
    const-string v1, "ISO-8859-1"

    const/16 v2, 0x8

    if-ne p0, v1, :cond_1b

    return v2

    :cond_1b
    const-string v1, "US-ASCII"

    if-ne p0, v1, :cond_21

    const/4 p0, 0x7

    return p0

    :cond_21
    const-string v1, "UTF-16"

    if-eq p0, v1, :cond_37

    const-string v1, "UTF-16BE"

    if-eq p0, v1, :cond_37

    const-string v1, "UTF-16LE"

    if-eq p0, v1, :cond_37

    const-string v1, "UTF-32BE"

    if-eq p0, v1, :cond_37

    const-string v1, "UTF-32LE"

    if-ne p0, v1, :cond_36

    goto :goto_37

    :cond_36
    return v2

    :cond_37
    :goto_37
    return v0
.end method

.method private final writeAttrValue(Ljava/lang/String;I)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-char v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mEncQuoteChar:C

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mEncHighChar:I

    const/4 v2, 0x0

    :goto_5
    if-lt v2, p2, :cond_8

    return-void

    :cond_8
    add-int/lit8 v3, v2, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x3c

    if-gt v4, v5, :cond_43

    const/16 v6, 0x20

    if-ge v4, v6, :cond_32

    const/16 v5, 0xd

    if-ne v4, v5, :cond_1f

    iget-boolean v5, p0, Lcom/ctc/wstx/sw/XmlWriter;->mEscapeCR:Z

    if-eqz v5, :cond_54

    goto :goto_45

    :cond_1f
    const/16 v5, 0xa

    if-eq v4, v5, :cond_45

    const/16 v5, 0x9

    if-eq v4, v5, :cond_45

    iget-boolean v5, p0, Lcom/ctc/wstx/sw/XmlWriter;->mXml11:Z

    if-eqz v5, :cond_2d

    if-nez v4, :cond_45

    :cond_2d
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result v4

    goto :goto_54

    :cond_32
    if-ne v4, v0, :cond_37

    iget-object v4, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mEncQuoteEntity:Ljava/lang/String;

    goto :goto_46

    :cond_37
    if-ne v4, v5, :cond_3c

    const-string v4, "&lt;"

    goto :goto_46

    :cond_3c
    const/16 v5, 0x26

    if-ne v4, v5, :cond_54

    const-string v4, "&amp;"

    goto :goto_46

    :cond_43
    if-lt v4, v1, :cond_54

    :cond_45
    :goto_45
    const/4 v4, 0x0

    :goto_46
    if-eqz v4, :cond_4c

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw(Ljava/lang/String;)V

    goto :goto_67

    :cond_4c
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeAsEntity(I)V

    goto :goto_67

    :cond_54
    :goto_54
    iget v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    iget v5, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    if-lt v2, v5, :cond_5d

    invoke-direct {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flushBuffer()V

    :cond_5d
    iget-object v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    iget v5, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    aput-char v4, v2, v5

    :goto_67
    move v2, v3

    goto :goto_5
.end method

.method private final writeAttrValue([CII)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    add-int/2addr p3, p2

    iget-char v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mEncQuoteChar:C

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mEncHighChar:I

    :goto_5
    if-lt p2, p3, :cond_8

    return-void

    :cond_8
    add-int/lit8 v2, p2, 0x1

    aget-char v3, p1, p2

    const/16 v4, 0x3c

    if-gt v3, v4, :cond_41

    const/16 v5, 0x20

    if-ge v3, v5, :cond_30

    const/16 v4, 0xd

    if-ne v3, v4, :cond_1d

    iget-boolean v4, p0, Lcom/ctc/wstx/sw/XmlWriter;->mEscapeCR:Z

    if-eqz v4, :cond_50

    goto :goto_43

    :cond_1d
    const/16 v4, 0xa

    if-eq v3, v4, :cond_43

    const/16 v4, 0x9

    if-eq v3, v4, :cond_43

    iget-boolean v4, p0, Lcom/ctc/wstx/sw/XmlWriter;->mXml11:Z

    if-eqz v4, :cond_2b

    if-nez v3, :cond_43

    :cond_2b
    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result v3

    goto :goto_50

    :cond_30
    if-ne v3, v0, :cond_35

    iget-object v3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mEncQuoteEntity:Ljava/lang/String;

    goto :goto_44

    :cond_35
    if-ne v3, v4, :cond_3a

    const-string v3, "&lt;"

    goto :goto_44

    :cond_3a
    const/16 v4, 0x26

    if-ne v3, v4, :cond_50

    const-string v3, "&amp;"

    goto :goto_44

    :cond_41
    if-lt v3, v1, :cond_50

    :cond_43
    :goto_43
    const/4 v3, 0x0

    :goto_44
    if-eqz v3, :cond_4a

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw(Ljava/lang/String;)V

    goto :goto_63

    :cond_4a
    aget-char p2, p1, p2

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeAsEntity(I)V

    goto :goto_63

    :cond_50
    :goto_50
    iget p2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    iget v4, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    if-lt p2, v4, :cond_59

    invoke-direct {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flushBuffer()V

    :cond_59
    iget-object p2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    iget v4, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    aput-char v3, p2, v4

    :goto_63
    move p2, v2

    goto :goto_5
.end method


# virtual methods
.method public close(Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flush()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mTextWriter:Ljava/io/Writer;

    iput-object v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mAttrValueWriter:Ljava/io/Writer;

    iget-object v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    if-eqz v1, :cond_13

    iput-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/api/WriterConfig;->freeFullCBuffer([C)V

    :cond_13
    if-nez p1, :cond_1b

    iget-boolean p1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mAutoCloseOutput:Z

    if-eqz p1, :cond_1a

    goto :goto_1b

    :cond_1a
    return-void

    :cond_1b
    :goto_1b
    iget-object p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    instance-of v0, p1, Lcom/ctc/wstx/io/CompletelyCloseable;

    if-eqz v0, :cond_27

    check-cast p1, Lcom/ctc/wstx/io/CompletelyCloseable;

    invoke-interface {p1}, Lcom/ctc/wstx/io/CompletelyCloseable;->closeCompletely()V

    return-void

    :cond_27
    invoke-virtual {p1}, Ljava/io/Writer;->close()V

    return-void
.end method

.method public final flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flushBuffer()V

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->flush()V

    return-void
.end method

.method public getOutputPtr()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    return v0
.end method

.method public final getOutputStream()Ljava/io/OutputStream;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mUnderlyingStream:Ljava/io/OutputStream;

    return-object v0
.end method

.method public final getWriter()Ljava/io/Writer;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    return-object v0
.end method

.method public verifyCDataContent(Ljava/lang/String;)I
    .registers 4

    if-eqz p1, :cond_18

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_18

    const/16 v0, 0x5d

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_18

    const-string v1, "]]>"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p1

    return p1

    :cond_18
    const/4 p1, -0x1

    return p1
.end method

.method public verifyCDataContent([CII)I
    .registers 7

    if-eqz p1, :cond_20

    :cond_2
    add-int/lit8 p2, p2, 0x2

    :goto_4
    if-ge p2, p3, :cond_20

    aget-char v0, p1, p2

    const/16 v1, 0x5d

    if-ne v0, v1, :cond_f

    add-int/lit8 p2, p2, 0x1

    goto :goto_4

    :cond_f
    const/16 v2, 0x3e

    if-ne v0, v2, :cond_2

    add-int/lit8 v0, p2, -0x1

    aget-char v0, p1, v0

    if-ne v0, v1, :cond_2

    add-int/lit8 v0, p2, -0x2

    aget-char v2, p1, v0

    if-ne v2, v1, :cond_2

    return v0

    :cond_20
    const/4 p1, -0x1

    return p1
.end method

.method public verifyCommentContent(Ljava/lang/String;)I
    .registers 4

    const/16 v0, 0x2d

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_17

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_17

    const-string v1, "--"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p1

    return p1

    :cond_17
    return v0
.end method

.method public final writeAsEntity(I)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    add-int/lit8 v2, v1, 0xa

    array-length v3, v0

    if-lt v2, v3, :cond_e

    invoke-direct {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flushBuffer()V

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    :cond_e
    add-int/lit8 v2, v1, 0x1

    const/16 v3, 0x26

    aput-char v3, v0, v1

    const/16 v4, 0x100

    const/16 v5, 0x78

    const/16 v6, 0x23

    const/16 v7, 0xa

    if-ge p1, v4, :cond_b3

    const/16 v4, 0x70

    const/16 v8, 0x61

    if-ne p1, v3, :cond_34

    add-int/lit8 p1, v1, 0x2

    aput-char v8, v0, v2

    add-int/lit8 v2, v1, 0x3

    const/16 v3, 0x6d

    aput-char v3, v0, p1

    add-int/lit8 v1, v1, 0x4

    aput-char v4, v0, v2

    goto/16 :goto_e5

    :cond_34
    const/16 v3, 0x3c

    const/16 v9, 0x74

    if-ne p1, v3, :cond_46

    add-int/lit8 p1, v1, 0x2

    const/16 v3, 0x6c

    aput-char v3, v0, v2

    add-int/lit8 v1, v1, 0x3

    aput-char v9, v0, p1

    goto/16 :goto_e5

    :cond_46
    const/16 v3, 0x3e

    if-ne p1, v3, :cond_56

    add-int/lit8 p1, v1, 0x2

    const/16 v3, 0x67

    aput-char v3, v0, v2

    add-int/lit8 v1, v1, 0x3

    aput-char v9, v0, p1

    goto/16 :goto_e5

    :cond_56
    const/16 v3, 0x27

    const/16 v10, 0x6f

    if-ne p1, v3, :cond_70

    add-int/lit8 p1, v1, 0x2

    aput-char v8, v0, v2

    add-int/lit8 v2, v1, 0x3

    aput-char v4, v0, p1

    add-int/lit8 p1, v1, 0x4

    aput-char v10, v0, v2

    add-int/lit8 v1, v1, 0x5

    const/16 v2, 0x73

    aput-char v2, v0, p1

    goto/16 :goto_e5

    :cond_70
    const/16 v3, 0x22

    if-ne p1, v3, :cond_89

    add-int/lit8 p1, v1, 0x2

    const/16 v3, 0x71

    aput-char v3, v0, v2

    add-int/lit8 v2, v1, 0x3

    const/16 v3, 0x75

    aput-char v3, v0, p1

    add-int/lit8 p1, v1, 0x4

    aput-char v10, v0, v2

    add-int/lit8 v1, v1, 0x5

    aput-char v9, v0, p1

    goto :goto_e5

    :cond_89
    add-int/lit8 v3, v1, 0x2

    aput-char v6, v0, v2

    add-int/lit8 v2, v1, 0x3

    aput-char v5, v0, v3

    const/16 v3, 0x10

    if-lt p1, v3, :cond_a6

    shr-int/lit8 v3, p1, 0x4

    add-int/lit8 v1, v1, 0x4

    if-ge v3, v7, :cond_9e

    add-int/lit8 v3, v3, 0x30

    goto :goto_a0

    :cond_9e
    add-int/lit8 v3, v3, 0x57

    :goto_a0
    int-to-char v3, v3

    aput-char v3, v0, v2

    and-int/lit8 p1, p1, 0xf

    move v2, v1

    :cond_a6
    add-int/lit8 v1, v2, 0x1

    if-ge p1, v7, :cond_ad

    add-int/lit8 p1, p1, 0x30

    goto :goto_af

    :cond_ad
    add-int/lit8 p1, p1, 0x57

    :goto_af
    int-to-char p1, p1

    aput-char p1, v0, v2

    goto :goto_e5

    :cond_b3
    add-int/lit8 v3, v1, 0x2

    aput-char v6, v0, v2

    add-int/lit8 v1, v1, 0x3

    aput-char v5, v0, v3

    const/16 v2, 0x14

    move v3, v1

    :cond_be
    shr-int v4, p1, v2

    and-int/lit8 v4, v4, 0xf

    if-gtz v4, :cond_c6

    if-eq v3, v1, :cond_d3

    :cond_c6
    add-int/lit8 v5, v3, 0x1

    if-ge v4, v7, :cond_cd

    add-int/lit8 v4, v4, 0x30

    goto :goto_cf

    :cond_cd
    add-int/lit8 v4, v4, 0x57

    :goto_cf
    int-to-char v4, v4

    aput-char v4, v0, v3

    move v3, v5

    :cond_d3
    add-int/lit8 v2, v2, -0x4

    if-gtz v2, :cond_be

    and-int/lit8 p1, p1, 0xf

    add-int/lit8 v1, v3, 0x1

    if-ge p1, v7, :cond_e0

    add-int/lit8 p1, p1, 0x30

    goto :goto_e2

    :cond_e0
    add-int/lit8 p1, p1, 0x57

    :goto_e2
    int-to-char p1, p1

    aput-char p1, v0, v3

    :goto_e5
    add-int/lit8 p1, v1, 0x1

    const/16 v2, 0x3b

    aput-char v2, v0, v1

    iput p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    return-void
.end method

.method public writeAttribute(Ljava/lang/String;Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckNames:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mNsAware:Z

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/XmlWriter;->verifyNameValidity(Ljava/lang/String;Z)V

    :cond_e
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    iget v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    sub-int/2addr v1, v2

    add-int/lit8 v3, v0, 0x3

    sub-int/2addr v1, v3

    const/16 v3, 0x3d

    const/16 v4, 0x20

    const/4 v5, 0x0

    const/16 v6, 0x22

    if-gez v1, :cond_2d

    invoke-direct {p0, v4}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-direct {p0, v3, v6}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(CC)V

    goto :goto_41

    :cond_2d
    iget-object v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    add-int/lit8 v7, v2, 0x1

    aput-char v4, v1, v2

    invoke-virtual {p1, v5, v0, v1, v7}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v7, v0

    add-int/lit8 p1, v7, 0x1

    aput-char v3, v1, v7

    add-int/lit8 v7, v7, 0x2

    aput-char v6, v1, p1

    iput v7, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    :goto_41
    if-nez p2, :cond_45

    const/4 p1, 0x0

    goto :goto_49

    :cond_45
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    :goto_49
    if-lez p1, :cond_56

    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mAttrValueWriter:Ljava/io/Writer;

    if-eqz v0, :cond_53

    invoke-virtual {v0, p2, v5, p1}, Ljava/io/Writer;->write(Ljava/lang/String;II)V

    goto :goto_56

    :cond_53
    invoke-direct {p0, p2, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeAttrValue(Ljava/lang/String;I)V

    :cond_56
    :goto_56
    invoke-direct {p0, v6}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    return-void
.end method

.method public writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckNames:Z

    if-eqz v0, :cond_13

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mNsAware:Z

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/XmlWriter;->verifyNameValidity(Ljava/lang/String;Z)V

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mNsAware:Z

    invoke-virtual {p0, p2, v0}, Lcom/ctc/wstx/sw/XmlWriter;->verifyNameValidity(Ljava/lang/String;Z)V

    :cond_13
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    iget v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    sub-int/2addr v1, v2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x4

    add-int/2addr v2, v0

    sub-int/2addr v1, v2

    const/16 v2, 0x3d

    const/16 v3, 0x3a

    const/16 v4, 0x20

    const/16 v5, 0x22

    const/4 v6, 0x0

    if-gez v1, :cond_41

    invoke-direct {p0, v4}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    if-lez v0, :cond_3a

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    :cond_3a
    invoke-direct {p0, p2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-direct {p0, v2, v5}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(CC)V

    goto :goto_63

    :cond_41
    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    iget-object v7, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    add-int/lit8 v8, v1, 0x1

    aput-char v4, v7, v1

    invoke-virtual {p1, v6, v0, v7, v8}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v8, v0

    add-int/lit8 p1, v8, 0x1

    aput-char v3, v7, v8

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p2, v6, v0, v7, p1}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v0, p1

    add-int/lit8 p1, v0, 0x1

    aput-char v2, v7, v0

    add-int/lit8 v0, v0, 0x2

    aput-char v5, v7, p1

    iput v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    :goto_63
    if-nez p3, :cond_67

    const/4 p1, 0x0

    goto :goto_6b

    :cond_67
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p1

    :goto_6b
    if-lez p1, :cond_78

    iget-object p2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mAttrValueWriter:Ljava/io/Writer;

    if-eqz p2, :cond_75

    invoke-virtual {p2, p3, v6, p1}, Ljava/io/Writer;->write(Ljava/lang/String;II)V

    goto :goto_78

    :cond_75
    invoke-direct {p0, p3, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeAttrValue(Ljava/lang/String;I)V

    :cond_78
    :goto_78
    invoke-direct {p0, v5}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    return-void
.end method

.method public writeAttribute(Ljava/lang/String;Ljava/lang/String;[CII)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckNames:Z

    if-eqz v0, :cond_13

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mNsAware:Z

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/XmlWriter;->verifyNameValidity(Ljava/lang/String;Z)V

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mNsAware:Z

    invoke-virtual {p0, p2, v0}, Lcom/ctc/wstx/sw/XmlWriter;->verifyNameValidity(Ljava/lang/String;Z)V

    :cond_13
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    iget v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    sub-int/2addr v1, v2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x4

    add-int/2addr v2, v0

    sub-int/2addr v1, v2

    const/16 v2, 0x3d

    const/16 v3, 0x3a

    const/16 v4, 0x20

    const/16 v5, 0x22

    if-gez v1, :cond_40

    invoke-direct {p0, v4}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    if-lez v0, :cond_39

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    :cond_39
    invoke-direct {p0, p2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-direct {p0, v2, v5}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(CC)V

    goto :goto_63

    :cond_40
    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    iget-object v6, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    add-int/lit8 v7, v1, 0x1

    aput-char v4, v6, v1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0, v6, v7}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v7, v0

    add-int/lit8 p1, v7, 0x1

    aput-char v3, v6, v7

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p2, v1, v0, v6, p1}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v0, p1

    add-int/lit8 p1, v0, 0x1

    aput-char v2, v6, v0

    add-int/lit8 v0, v0, 0x2

    aput-char v5, v6, p1

    iput v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    :goto_63
    if-lez p5, :cond_70

    iget-object p1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mAttrValueWriter:Ljava/io/Writer;

    if-eqz p1, :cond_6d

    invoke-virtual {p1, p3, p4, p5}, Ljava/io/Writer;->write([CII)V

    goto :goto_70

    :cond_6d
    invoke-direct {p0, p3, p4, p5}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeAttrValue([CII)V

    :cond_70
    :goto_70
    invoke-direct {p0, v5}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    return-void
.end method

.method public writeAttribute(Ljava/lang/String;[CII)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckNames:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mNsAware:Z

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/XmlWriter;->verifyNameValidity(Ljava/lang/String;Z)V

    :cond_e
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    iget v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    sub-int/2addr v1, v2

    add-int/lit8 v3, v0, 0x3

    sub-int/2addr v1, v3

    const/16 v3, 0x3d

    const/16 v4, 0x20

    const/16 v5, 0x22

    if-gez v1, :cond_2c

    invoke-direct {p0, v4}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-direct {p0, v3, v5}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(CC)V

    goto :goto_41

    :cond_2c
    iget-object v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    add-int/lit8 v6, v2, 0x1

    aput-char v4, v1, v2

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v1, v6}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v6, v0

    add-int/lit8 p1, v6, 0x1

    aput-char v3, v1, v6

    add-int/lit8 v6, v6, 0x2

    aput-char v5, v1, p1

    iput v6, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    :goto_41
    if-lez p4, :cond_4e

    iget-object p1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mAttrValueWriter:Ljava/io/Writer;

    if-eqz p1, :cond_4b

    invoke-virtual {p1, p2, p3, p4}, Ljava/io/Writer;->write([CII)V

    goto :goto_4e

    :cond_4b
    invoke-direct {p0, p2, p3, p4}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeAttrValue([CII)V

    :cond_4e
    :goto_4e
    invoke-direct {p0, v5}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    return-void
.end method

.method public writeCData(Ljava/lang/String;)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckContent:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_14

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->verifyCDataContent(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_14

    iget-boolean v2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mFixContent:Z

    if-nez v2, :cond_10

    return v0

    :cond_10
    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeSegmentedCData(Ljava/lang/String;I)V

    return v1

    :cond_14
    const-string v0, "<![CDATA["

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p0, p1, v0, v2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw(Ljava/lang/String;II)V

    const-string p1, "]]>"

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    return v1
.end method

.method public writeCData([CII)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckContent:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_14

    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->verifyCDataContent([CII)I

    move-result v0

    if-ltz v0, :cond_14

    iget-boolean v2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mFixContent:Z

    if-nez v2, :cond_10

    return v0

    :cond_10
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeSegmentedCData([CIII)V

    return v1

    :cond_14
    const-string v0, "<![CDATA["

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw([CII)V

    const-string p1, "]]>"

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    return v1
.end method

.method public final writeCDataEnd()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "]]>"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    return-void
.end method

.method public final writeCDataStart()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "<![CDATA["

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    return-void
.end method

.method public writeCharacters(Ljava/lang/String;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    if-nez v0, :cond_5

    goto :goto_1e

    :cond_5
    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mTextWriter:Ljava/io/Writer;

    if-eqz v0, :cond_d

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    :cond_d
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sget-object v1, Lcom/ctc/wstx/sw/BufferingXmlWriter;->QUOTABLE_TEXT_CHARS:[I

    iget v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mEncHighChar:I

    array-length v3, v1

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    :goto_1b
    const/4 v5, 0x0

    :goto_1c
    if-lt v4, v0, :cond_1f

    :goto_1e
    return-void

    :cond_1f
    add-int/lit8 v6, v4, 0x1

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ge v7, v3, :cond_77

    aget v8, v1, v7

    if-eqz v8, :cond_88

    const/16 v8, 0x20

    if-ge v7, v8, :cond_50

    const/16 v8, 0xa

    if-eq v7, v8, :cond_88

    const/16 v8, 0x9

    if-eq v7, v8, :cond_88

    const/16 v8, 0xd

    if-ne v7, v8, :cond_40

    iget-boolean v8, p0, Lcom/ctc/wstx/sw/XmlWriter;->mEscapeCR:Z

    if-eqz v8, :cond_88

    goto :goto_79

    :cond_40
    iget-boolean v8, p0, Lcom/ctc/wstx/sw/XmlWriter;->mXml11:Z

    if-eqz v8, :cond_46

    if-nez v7, :cond_79

    :cond_46
    invoke-virtual {p0, v7}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    move-object v5, v4

    goto :goto_88

    :cond_50
    const/16 v8, 0x3c

    if-ne v7, v8, :cond_57

    const-string v5, "&lt;"

    goto :goto_79

    :cond_57
    const/16 v8, 0x26

    if-ne v7, v8, :cond_5e

    const-string v5, "&amp;"

    goto :goto_79

    :cond_5e
    const/16 v8, 0x3e

    if-ne v7, v8, :cond_72

    const/4 v8, 0x2

    if-lt v6, v8, :cond_6f

    add-int/lit8 v8, v4, -0x1

    invoke-virtual {p1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x5d

    if-ne v8, v9, :cond_88

    :cond_6f
    const-string v5, "&gt;"

    goto :goto_79

    :cond_72
    const/16 v8, 0x7f

    if-lt v7, v8, :cond_88

    goto :goto_79

    :cond_77
    if-lt v7, v2, :cond_88

    :cond_79
    :goto_79
    if-eqz v5, :cond_7f

    invoke-virtual {p0, v5}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw(Ljava/lang/String;)V

    goto :goto_86

    :cond_7f
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeAsEntity(I)V

    :goto_86
    move v4, v6

    goto :goto_1b

    :cond_88
    :goto_88
    iget v4, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    iget v8, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    if-lt v4, v8, :cond_91

    invoke-direct {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flushBuffer()V

    :cond_91
    iget-object v4, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    iget v8, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    add-int/lit8 v9, v8, 0x1

    iput v9, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    aput-char v7, v4, v8

    move v4, v6

    goto/16 :goto_1c
.end method

.method public writeCharacters([CII)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    if-nez v0, :cond_6

    goto/16 :goto_8b

    :cond_6
    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mTextWriter:Ljava/io/Writer;

    if-eqz v0, :cond_e

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->write([CII)V

    return-void

    :cond_e
    sget-object v0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->QUOTABLE_TEXT_CHARS:[I

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mEncHighChar:I

    array-length v2, v0

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    add-int/2addr p3, p2

    :cond_18
    const/4 v3, 0x0

    move v4, p2

    :goto_1a
    const/4 v5, 0x0

    if-ge v4, p3, :cond_75

    aget-char v3, p1, v4

    if-ge v3, v2, :cond_6f

    aget v6, v0, v3

    if-eqz v6, :cond_72

    const/16 v6, 0x3c

    if-ne v3, v6, :cond_2c

    const-string v5, "&lt;"

    goto :goto_75

    :cond_2c
    const/16 v6, 0x26

    if-ne v3, v6, :cond_33

    const-string v5, "&amp;"

    goto :goto_75

    :cond_33
    const/16 v6, 0x3e

    if-ne v3, v6, :cond_44

    if-eq v4, p2, :cond_41

    add-int/lit8 v5, v4, -0x1

    aget-char v5, p1, v5

    const/16 v6, 0x5d

    if-ne v5, v6, :cond_72

    :cond_41
    const-string v5, "&gt;"

    goto :goto_75

    :cond_44
    const/16 v6, 0x20

    if-ge v3, v6, :cond_6a

    const/16 v6, 0xa

    if-eq v3, v6, :cond_72

    const/16 v6, 0x9

    if-ne v3, v6, :cond_51

    goto :goto_72

    :cond_51
    const/16 v6, 0xd

    if-ne v3, v6, :cond_5a

    iget-boolean v6, p0, Lcom/ctc/wstx/sw/XmlWriter;->mEscapeCR:Z

    if-eqz v6, :cond_72

    goto :goto_75

    :cond_5a
    iget-boolean v6, p0, Lcom/ctc/wstx/sw/XmlWriter;->mXml11:Z

    if-eqz v6, :cond_60

    if-nez v3, :cond_75

    :cond_60
    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sw/XmlWriter;->handleInvalidChar(I)C

    move-result v3

    int-to-char v5, v3

    invoke-static {v5}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v5

    goto :goto_75

    :cond_6a
    const/16 v6, 0x7f

    if-lt v3, v6, :cond_72

    goto :goto_75

    :cond_6f
    if-lt v3, v1, :cond_72

    goto :goto_75

    :cond_72
    :goto_72
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    :cond_75
    :goto_75
    sub-int v6, v4, p2

    if-lez v6, :cond_7c

    invoke-virtual {p0, p1, p2, v6}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw([CII)V

    :cond_7c
    if-eqz v5, :cond_82

    invoke-virtual {p0, v5}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw(Ljava/lang/String;)V

    goto :goto_87

    :cond_82
    if-ge v4, p3, :cond_87

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeAsEntity(I)V

    :cond_87
    :goto_87
    add-int/lit8 p2, v4, 0x1

    if-lt p2, p3, :cond_18

    :goto_8b
    return-void
.end method

.method public writeComment(Ljava/lang/String;)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckContent:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_14

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->verifyCommentContent(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_14

    iget-boolean v2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mFixContent:Z

    if-nez v2, :cond_10

    return v0

    :cond_10
    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeSegmentedComment(Ljava/lang/String;I)V

    return v1

    :cond_14
    const-string v0, "<!--"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw(Ljava/lang/String;)V

    const-string p1, "-->"

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    return v1
.end method

.method public final writeCommentEnd()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "-->"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    return-void
.end method

.method public final writeCommentStart()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "<!--"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    return-void
.end method

.method public writeDTD(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw(Ljava/lang/String;)V

    return-void
.end method

.method public writeDTD(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string v0, "<!DOCTYPE "

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckNames:Z

    if-eqz v0, :cond_d

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/XmlWriter;->verifyNameValidity(Ljava/lang/String;Z)V

    :cond_d
    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    if-eqz p2, :cond_2f

    if-eqz p3, :cond_22

    const-string p1, " PUBLIC \""

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-direct {p0, p3}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    const-string p1, "\" \""

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    goto :goto_27

    :cond_22
    const-string p1, " SYSTEM \""

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    :goto_27
    invoke-direct {p0, p2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    const/16 p1, 0x22

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    :cond_2f
    if-eqz p4, :cond_46

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_46

    const/16 p1, 0x20

    const/16 p2, 0x5b

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(CC)V

    invoke-direct {p0, p4}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    const/16 p1, 0x5d

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    :cond_46
    const/16 p1, 0x3e

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    return-void
.end method

.method public writeEndTag(Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    sub-int/2addr v1, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x3

    sub-int/2addr v1, v2

    const/16 v2, 0x3e

    const/16 v3, 0x2f

    const/16 v4, 0x3c

    if-gez v1, :cond_1e

    invoke-direct {p0, v4, v3}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(CC)V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-direct {p0, v2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    return-void

    :cond_1e
    iget-object v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    add-int/lit8 v5, v0, 0x1

    aput-char v4, v1, v0

    add-int/lit8 v0, v0, 0x2

    aput-char v3, v1, v5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p1, v4, v3, v1, v0}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v3, v0

    add-int/lit8 p1, v3, 0x1

    aput-char v2, v1, v3

    iput p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    return-void
.end method

.method public writeEndTag(Ljava/lang/String;Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_56

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_56

    :cond_9
    iget v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    iget v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    sub-int/2addr v2, v0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x4

    add-int/2addr v3, v1

    sub-int/2addr v2, v3

    const/16 v3, 0x3e

    const/16 v4, 0x3a

    const/16 v5, 0x2f

    const/16 v6, 0x3c

    if-gez v2, :cond_34

    invoke-direct {p0, v6, v5}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(CC)V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-direct {p0, v4}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    invoke-direct {p0, p2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    return-void

    :cond_34
    iget-object v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    add-int/lit8 v7, v0, 0x1

    aput-char v6, v2, v0

    add-int/lit8 v0, v0, 0x2

    aput-char v5, v2, v7

    const/4 v5, 0x0

    invoke-virtual {p1, v5, v1, v2, v0}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v0, v1

    add-int/lit8 p1, v0, 0x1

    aput-char v4, v2, v0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p2, v5, v0, v2, p1}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v0, p1

    add-int/lit8 p1, v0, 0x1

    aput-char v3, v2, v0

    iput p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    return-void

    :cond_56
    :goto_56
    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeEndTag(Ljava/lang/String;)V

    return-void
.end method

.method public writeEntityReference(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckNames:Z

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mNsAware:Z

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/XmlWriter;->verifyNameValidity(Ljava/lang/String;Z)V

    :cond_9
    const/16 v0, 0x26

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    const/16 p1, 0x3b

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    return-void
.end method

.method public writePI(Ljava/lang/String;Ljava/lang/String;)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckNames:Z

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mNsAware:Z

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/XmlWriter;->verifyNameValidity(Ljava/lang/String;Z)V

    :cond_9
    const/16 v0, 0x3c

    const/16 v1, 0x3f

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(CC)V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    if-eqz p2, :cond_36

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_36

    iget-boolean p1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckContent:Z

    if-eqz p1, :cond_2e

    invoke-virtual {p2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    if-ltz p1, :cond_2e

    const-string v0, "?>"

    invoke-virtual {p2, v0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p1

    if-ltz p1, :cond_2e

    return p1

    :cond_2e
    const/16 p1, 0x20

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw(Ljava/lang/String;)V

    :cond_36
    const/16 p1, 0x3e

    invoke-direct {p0, v1, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(CC)V

    const/4 p1, -0x1

    return p1
.end method

.method public final writePIEnd()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x3f

    const/16 v1, 0x3e

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(CC)V

    return-void
.end method

.method public final writePIStart(Ljava/lang/String;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x3c

    const/16 v1, 0x3f

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(CC)V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    if-eqz p2, :cond_11

    const/16 p1, 0x20

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    :cond_11
    return-void
.end method

.method public final writePrefixedName(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x20

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_13

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    const/16 p1, 0x3a

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    :cond_13
    invoke-direct {p0, p2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    return-void
.end method

.method public writeRaw(Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mSmallWriteSize:I

    const/4 v2, 0x0

    if-ge v0, v1, :cond_25

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    add-int/2addr v1, v0

    iget v3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    if-lt v1, v3, :cond_18

    invoke-direct {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flushBuffer()V

    :cond_18
    iget-object v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    iget v3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    invoke-virtual {p1, v2, v0, v1, v3}, Ljava/lang/String;->getChars(II[CI)V

    iget p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    return-void

    :cond_25
    invoke-virtual {p0, p1, v2, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw(Ljava/lang/String;II)V

    return-void
.end method

.method public writeRaw(Ljava/lang/String;II)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mSmallWriteSize:I

    if-ge p3, v0, :cond_22

    iget v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    add-int/2addr v0, p3

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    if-lt v0, v1, :cond_13

    invoke-direct {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flushBuffer()V

    :cond_13
    add-int v0, p2, p3

    iget-object v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    invoke-virtual {p1, p2, v0, v1, v2}, Ljava/lang/String;->getChars(II[CI)V

    iget p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    return-void

    :cond_22
    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    if-lez v1, :cond_38

    if-ge v1, v0, :cond_35

    sub-int/2addr v0, v1

    add-int v2, p2, v0

    iget-object v3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    invoke-virtual {p1, p2, v2, v3, v1}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v1, v0

    iput v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    sub-int/2addr p3, v0

    move p2, v2

    :cond_35
    invoke-direct {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flushBuffer()V

    :cond_38
    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->write(Ljava/lang/String;II)V

    return-void
.end method

.method public writeRaw([CII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mSmallWriteSize:I

    if-ge p3, v0, :cond_20

    iget v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    add-int/2addr v0, p3

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    if-le v0, v1, :cond_13

    invoke-direct {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flushBuffer()V

    :cond_13
    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    return-void

    :cond_20
    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    if-lez v1, :cond_34

    if-ge v1, v0, :cond_31

    sub-int/2addr v0, v1

    iget-object v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    invoke-static {p1, p2, v2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v1, v0

    iput v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    sub-int/2addr p3, v0

    add-int/2addr p2, v0

    :cond_31
    invoke-direct {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flushBuffer()V

    :cond_34
    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->write([CII)V

    return-void
.end method

.method public final writeRawAscii([CII)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw([CII)V

    return-void
.end method

.method public writeSegmentedCData(Ljava/lang/String;I)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    const-string v1, "<![CDATA["

    const-string v2, "]]>"

    if-ltz p2, :cond_1c

    invoke-direct {p0, v1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    add-int/lit8 p2, p2, 0x2

    sub-int v1, p2, v0

    invoke-virtual {p0, p1, v0, v1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw(Ljava/lang/String;II)V

    invoke-direct {p0, v2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-virtual {p1, v2, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    move v3, v0

    move v0, p2

    move p2, v3

    goto :goto_1

    :cond_1c
    invoke-direct {p0, v1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    sub-int/2addr p2, v0

    invoke-virtual {p0, p1, v0, p2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw(Ljava/lang/String;II)V

    invoke-direct {p0, v2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    return-void
.end method

.method public writeSegmentedCData([CIII)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    add-int/2addr p3, p2

    :goto_1
    const-string v0, "]]>"

    const-string v1, "<![CDATA["

    if-ltz p4, :cond_1c

    invoke-direct {p0, v1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    add-int/lit8 p4, p4, 0x2

    sub-int v1, p4, p2

    invoke-virtual {p0, p1, p2, v1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw([CII)V

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p4, p3}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->verifyCDataContent([CII)I

    move-result p2

    move v2, p4

    move p4, p2

    move p2, v2

    goto :goto_1

    :cond_1c
    invoke-direct {p0, v1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    sub-int/2addr p3, p2

    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw([CII)V

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    return-void
.end method

.method public writeSegmentedComment(Ljava/lang/String;I)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v1, v0, -0x1

    const-string v2, "<!--"

    if-ne p2, v1, :cond_16

    invoke-direct {p0, v2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw(Ljava/lang/String;)V

    const-string p1, " -->"

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    return-void

    :cond_16
    invoke-direct {p0, v2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    const/4 v2, 0x0

    :goto_1a
    const/16 v3, 0x20

    if-ltz p2, :cond_32

    add-int/lit8 p2, p2, 0x1

    sub-int v4, p2, v2

    invoke-virtual {p0, p1, v2, v4}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw(Ljava/lang/String;II)V

    invoke-direct {p0, v3}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    const-string v2, "--"

    invoke-virtual {p1, v2, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    move v5, v2

    move v2, p2

    move p2, v5

    goto :goto_1a

    :cond_32
    sub-int/2addr v0, v2

    invoke-virtual {p0, p1, v2, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeRaw(Ljava/lang/String;II)V

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 p2, 0x2d

    if-ne p1, p2, :cond_41

    invoke-direct {p0, v3}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    :cond_41
    const-string p1, "-->"

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    return-void
.end method

.method public writeStartTagEmptyEnd()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    add-int/lit8 v1, v0, 0x3

    iget v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    if-lt v1, v2, :cond_12

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    if-nez v0, :cond_d

    return-void

    :cond_d
    invoke-direct {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flushBuffer()V

    iget v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    :cond_12
    iget-object v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    iget-boolean v2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mAddSpaceAfterEmptyElem:Z

    if-eqz v2, :cond_1f

    add-int/lit8 v2, v0, 0x1

    const/16 v3, 0x20

    aput-char v3, v1, v0

    move v0, v2

    :cond_1f
    add-int/lit8 v2, v0, 0x1

    const/16 v3, 0x2f

    aput-char v3, v1, v0

    add-int/lit8 v0, v0, 0x2

    const/16 v3, 0x3e

    aput-char v3, v1, v2

    iput v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    return-void
.end method

.method public writeStartTagEnd()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x3e

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    return-void
.end method

.method public writeStartTagStart(Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckNames:Z

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mNsAware:Z

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/XmlWriter;->verifyNameValidity(Ljava/lang/String;Z)V

    :cond_9
    iget v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    sub-int/2addr v1, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    sub-int/2addr v1, v2

    const/16 v2, 0x3c

    if-gez v1, :cond_20

    invoke-direct {p0, v2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    return-void

    :cond_20
    iget-object v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    add-int/lit8 v3, v0, 0x1

    aput-char v2, v1, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v1, v3}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v0, v3

    iput v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    return-void
.end method

.method public writeStartTagStart(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p1, :cond_55

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_55

    :cond_9
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckNames:Z

    if-eqz v0, :cond_17

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mNsAware:Z

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/XmlWriter;->verifyNameValidity(Ljava/lang/String;Z)V

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mNsAware:Z

    invoke-virtual {p0, p2, v0}, Lcom/ctc/wstx/sw/XmlWriter;->verifyNameValidity(Ljava/lang/String;Z)V

    :cond_17
    iget v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    iget v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    sub-int/2addr v2, v0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v1

    sub-int/2addr v2, v3

    const/16 v3, 0x3a

    const/16 v4, 0x3c

    if-gez v2, :cond_3b

    invoke-direct {p0, v4}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    invoke-direct {p0, p2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    return-void

    :cond_3b
    iget-object v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    add-int/lit8 v5, v0, 0x1

    aput-char v4, v2, v0

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v1, v2, v5}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v5, v1

    add-int/lit8 p1, v5, 0x1

    aput-char v3, v2, v5

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p2, v0, v1, v2, p1}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v1, p1

    iput v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    return-void

    :cond_55
    :goto_55
    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writeStartTagStart(Ljava/lang/String;)V

    return-void
.end method

.method public writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;Lorg/codehaus/stax2/validation/XMLValidator;[C)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object p6, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    if-nez p6, :cond_5

    return-void

    :cond_5
    const-string p6, ""

    if-nez p1, :cond_b

    move-object v3, p6

    goto :goto_c

    :cond_b
    move-object v3, p1

    :goto_c
    if-nez p3, :cond_10

    move-object v2, p6

    goto :goto_11

    :cond_10
    move-object v2, p3

    :goto_11
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p1

    iget-boolean p3, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckNames:Z

    if-eqz p3, :cond_25

    if-lez p1, :cond_20

    iget-boolean p3, p0, Lcom/ctc/wstx/sw/XmlWriter;->mNsAware:Z

    invoke-virtual {p0, v3, p3}, Lcom/ctc/wstx/sw/XmlWriter;->verifyNameValidity(Ljava/lang/String;Z)V

    :cond_20
    iget-boolean p3, p0, Lcom/ctc/wstx/sw/XmlWriter;->mNsAware:Z

    invoke-virtual {p0, p2, p3}, Lcom/ctc/wstx/sw/XmlWriter;->verifyNameValidity(Ljava/lang/String;Z)V

    :cond_25
    iget p3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    iget p6, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    sub-int/2addr p3, p6

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p6

    add-int/lit8 p6, p6, 0x4

    add-int/2addr p6, p1

    sub-int/2addr p3, p6

    const/16 p6, 0x3d

    const/16 v7, 0x22

    if-gez p3, :cond_3f

    invoke-virtual {p0, v3, p2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writePrefixedName(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p6, v7}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(CC)V

    goto :goto_69

    :cond_3f
    iget p3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    add-int/lit8 v1, p3, 0x1

    const/16 v4, 0x20

    aput-char v4, v0, p3

    const/4 p3, 0x0

    if-lez p1, :cond_57

    invoke-virtual {v3, p3, p1, v0, v1}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v1, p1

    add-int/lit8 p1, v1, 0x1

    const/16 v4, 0x3a

    aput-char v4, v0, v1

    move v1, p1

    :cond_57
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p2, p3, p1, v0, v1}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr p1, v1

    add-int/lit8 p3, p1, 0x1

    aput-char p6, v0, p1

    add-int/lit8 p1, p1, 0x2

    aput-char v7, v0, p3

    iput p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    :goto_69
    iget p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    iget p3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    sub-int/2addr p1, p3

    invoke-virtual {p4, p1}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->bufferNeedsFlush(I)Z

    move-result p1

    if-eqz p1, :cond_77

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flush()V

    :cond_77
    iget v5, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    iget-object p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    iget p3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    invoke-virtual {p4, p1, v5, p3}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->encodeMore([CII)I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    invoke-virtual {p4}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->isCompleted()Z

    move-result p1

    if-eqz p1, :cond_96

    iget-object v4, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    iget v6, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    move-object v1, p2

    move-object v0, p5

    invoke-virtual/range {v0 .. v6}, Lorg/codehaus/stax2/validation/XMLValidator;->validateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[CII)Ljava/lang/String;

    invoke-direct {p0, v7}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    return-void

    :cond_96
    move-object v1, p2

    move-object v0, p5

    new-instance p1, Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    array-length p2, p2

    shl-int/lit8 p2, p2, 0x1

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(I)V

    iget-object p2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    iget p3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    sub-int/2addr p3, v5

    invoke-virtual {p1, p2, v5, p3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    :cond_aa
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flush()V

    iget p2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    iget-object p3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    iget p5, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    invoke-virtual {p4, p3, p2, p5}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->encodeMore([CII)I

    move-result p3

    iput p3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    iget-object p5, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    sub-int/2addr p3, p2

    invoke-virtual {p1, p5, p2, p3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->isCompleted()Z

    move-result p2

    if-eqz p2, :cond_aa

    invoke-direct {p0, v7}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, v2, v3, p1}, Lorg/codehaus/stax2/validation/XMLValidator;->validateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckNames:Z

    if-eqz v0, :cond_13

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mNsAware:Z

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/XmlWriter;->verifyNameValidity(Ljava/lang/String;Z)V

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mNsAware:Z

    invoke-virtual {p0, p2, v0}, Lcom/ctc/wstx/sw/XmlWriter;->verifyNameValidity(Ljava/lang/String;Z)V

    :cond_13
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    iget v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    add-int/lit8 v3, v2, 0x4

    add-int/2addr v3, v0

    add-int/2addr v3, v1

    iget v4, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    const/16 v5, 0x3d

    const/16 v6, 0x22

    if-le v3, v4, :cond_30

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->writePrefixedName(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v5, v6}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(CC)V

    goto :goto_54

    :cond_30
    iget-object v3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    add-int/lit8 v4, v2, 0x1

    const/16 v7, 0x20

    aput-char v7, v3, v2

    const/4 v2, 0x0

    if-lez v0, :cond_46

    invoke-virtual {p1, v2, v0, v3, v4}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v4, v0

    add-int/lit8 p1, v4, 0x1

    const/16 v0, 0x3a

    aput-char v0, v3, v4

    move v4, p1

    :cond_46
    invoke-virtual {p2, v2, v1, v3, v4}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v4, v1

    add-int/lit8 p1, v4, 0x1

    aput-char v5, v3, v4

    add-int/lit8 v4, v4, 0x2

    aput-char v6, v3, p1

    iput v4, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    :goto_54
    iget p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    iget p2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    sub-int/2addr p1, p2

    invoke-virtual {p3, p1}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->bufferNeedsFlush(I)Z

    move-result p1

    if-eqz p1, :cond_62

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flush()V

    :cond_62
    :goto_62
    iget-object p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    iget p2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    iget v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    invoke-virtual {p3, p1, p2, v0}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->encodeMore([CII)I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    invoke-virtual {p3}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->isCompleted()Z

    move-result p1

    if-eqz p1, :cond_78

    invoke-direct {p0, v6}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    return-void

    :cond_78
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flush()V

    goto :goto_62
.end method

.method public writeTypedAttribute(Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckNames:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mNsAware:Z

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/XmlWriter;->verifyNameValidity(Ljava/lang/String;Z)V

    :cond_e
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    add-int/lit8 v2, v1, 0x3

    add-int/2addr v2, v0

    iget v3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    const/16 v4, 0x3d

    const/16 v5, 0x20

    const/16 v6, 0x22

    if-le v2, v3, :cond_2b

    invoke-direct {p0, v5}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-direct {p0, v4, v6}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(CC)V

    goto :goto_40

    :cond_2b
    iget-object v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    add-int/lit8 v3, v1, 0x1

    aput-char v5, v2, v1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0, v2, v3}, Ljava/lang/String;->getChars(II[CI)V

    add-int/2addr v3, v0

    add-int/lit8 p1, v3, 0x1

    aput-char v4, v2, v3

    add-int/lit8 v3, v3, 0x2

    aput-char v6, v2, p1

    iput v3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    :goto_40
    iget p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    iget v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    sub-int/2addr p1, v0

    invoke-virtual {p2, p1}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->bufferNeedsFlush(I)Z

    move-result p1

    if-eqz p1, :cond_4e

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flush()V

    :cond_4e
    :goto_4e
    iget-object p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    iget v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    invoke-virtual {p2, p1, v0, v1}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->encodeMore([CII)I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    invoke-virtual {p2}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->isCompleted()Z

    move-result p1

    if-eqz p1, :cond_64

    invoke-direct {p0, v6}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    return-void

    :cond_64
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flush()V

    goto :goto_4e
.end method

.method public final writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    if-nez v0, :cond_5

    goto :goto_25

    :cond_5
    iget v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->bufferNeedsFlush(I)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flush()V

    :cond_13
    :goto_13
    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    iget v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    invoke-virtual {p1, v0, v1, v2}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->encodeMore([CII)I

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    invoke-virtual {p1}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_26

    :goto_25
    return-void

    :cond_26
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flush()V

    goto :goto_13
.end method

.method public final writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;Lorg/codehaus/stax2/validation/XMLValidator;[C)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object p3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOut:Ljava/io/Writer;

    if-nez p3, :cond_5

    goto :goto_2d

    :cond_5
    iget p3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    iget v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    sub-int/2addr p3, v0

    invoke-virtual {p1, p3}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->bufferNeedsFlush(I)Z

    move-result p3

    if-eqz p3, :cond_13

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flush()V

    :cond_13
    iget p3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    :goto_15
    iget-object v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    iget v2, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBufLen:I

    invoke-virtual {p1, v0, v1, v2}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->encodeMore([CII)I

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    iget-object v1, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputBuffer:[C

    const/4 v2, 0x0

    invoke-virtual {p2, v1, p3, v0, v2}, Lorg/codehaus/stax2/validation/XMLValidator;->validateText([CIIZ)V

    invoke-virtual {p1}, Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;->isCompleted()Z

    move-result p3

    if-eqz p3, :cond_2e

    :goto_2d
    return-void

    :cond_2e
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->flush()V

    iget p3, p0, Lcom/ctc/wstx/sw/BufferingXmlWriter;->mOutputPtr:I

    goto :goto_15
.end method

.method public writeXmlDeclaration(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mUseDoubleQuotesInXmlDecl:Z

    if-eqz v0, :cond_7

    const/16 v0, 0x22

    goto :goto_9

    :cond_7
    const/16 v0, 0x27

    :goto_9
    const-string v1, "<?xml version="

    invoke-direct {p0, v1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    if-eqz p2, :cond_2d

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_2d

    const-string p1, " encoding="

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    invoke-direct {p0, p2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    :cond_2d
    if-eqz p3, :cond_3d

    const-string p1, " standalone="

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    invoke-direct {p0, p3}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(C)V

    :cond_3d
    const/16 p1, 0x3f

    const/16 p2, 0x3e

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/sw/BufferingXmlWriter;->fastWriteRaw(CC)V

    return-void
.end method
