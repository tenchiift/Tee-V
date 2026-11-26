###### Class com.ctc.wstx.sw.XmlWriter (com.ctc.wstx.sw.XmlWriter)
.class public abstract Lcom/ctc/wstx/sw/XmlWriter;
.super Ljava/lang/Object;


# static fields
.field protected static final DEFAULT_QUOTE_CHAR:C = '\"'

.field protected static final SURR1_FIRST:I = 0xd800

.field protected static final SURR1_LAST:I = 0xdbff

.field protected static final SURR2_FIRST:I = 0xdc00

.field protected static final SURR2_LAST:I = 0xdfff


# instance fields
.field final mAddSpaceAfterEmptyElem:Z

.field protected mAttrValueWriter:Ljava/io/Writer;

.field protected final mAutoCloseOutput:Z

.field protected final mCheckContent:Z

.field protected final mCheckNames:Z

.field protected final mCheckStructure:Z

.field protected final mConfig:Lcom/ctc/wstx/api/WriterConfig;

.field protected final mEncoding:Ljava/lang/String;

.field final mEscapeCR:Z

.field protected final mFixContent:Z

.field protected mLocPastChars:I

.field protected mLocRowNr:I

.field protected mLocRowStartOffset:I

.field protected final mNsAware:Z

.field protected mRawWrapper:Lcom/ctc/wstx/sw/XmlWriterWrapper;

.field protected mTextWrapper:Lcom/ctc/wstx/sw/XmlWriterWrapper;

.field protected mTextWriter:Ljava/io/Writer;

.field final mUseDoubleQuotesInXmlDecl:Z

.field protected mXml11:Z


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/api/WriterConfig;Ljava/lang/String;Z)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mXml11:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mRawWrapper:Lcom/ctc/wstx/sw/XmlWriterWrapper;

    iput-object v1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mTextWrapper:Lcom/ctc/wstx/sw/XmlWriterWrapper;

    iput v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mLocPastChars:I

    const/4 v2, 0x1

    iput v2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mLocRowNr:I

    iput v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mLocRowStartOffset:I

    iput-object p1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    iput-object p2, p0, Lcom/ctc/wstx/sw/XmlWriter;->mEncoding:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/ctc/wstx/sw/XmlWriter;->mAutoCloseOutput:Z

    invoke-virtual {p1}, Lcom/ctc/wstx/api/WriterConfig;->getConfigFlags()I

    move-result p3

    and-int/lit8 v3, p3, 0x1

    if-eqz v3, :cond_22

    const/4 v3, 0x1

    goto :goto_23

    :cond_22
    const/4 v3, 0x0

    :goto_23
    iput-boolean v3, p0, Lcom/ctc/wstx/sw/XmlWriter;->mNsAware:Z

    and-int/lit16 v3, p3, 0x100

    if-eqz v3, :cond_2b

    const/4 v3, 0x1

    goto :goto_2c

    :cond_2b
    const/4 v3, 0x0

    :goto_2c
    iput-boolean v3, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckStructure:Z

    and-int/lit16 v3, p3, 0x200

    if-eqz v3, :cond_34

    const/4 v3, 0x1

    goto :goto_35

    :cond_34
    const/4 v3, 0x0

    :goto_35
    iput-boolean v3, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckContent:Z

    and-int/lit16 v3, p3, 0x400

    if-eqz v3, :cond_3d

    const/4 v3, 0x1

    goto :goto_3e

    :cond_3d
    const/4 v3, 0x0

    :goto_3e
    iput-boolean v3, p0, Lcom/ctc/wstx/sw/XmlWriter;->mCheckNames:Z

    and-int/lit16 v3, p3, 0x1000

    if-eqz v3, :cond_46

    const/4 v3, 0x1

    goto :goto_47

    :cond_46
    const/4 v3, 0x0

    :goto_47
    iput-boolean v3, p0, Lcom/ctc/wstx/sw/XmlWriter;->mFixContent:Z

    and-int/lit8 v3, p3, 0x20

    if-eqz v3, :cond_4f

    const/4 v3, 0x1

    goto :goto_50

    :cond_4f
    const/4 v3, 0x0

    :goto_50
    iput-boolean v3, p0, Lcom/ctc/wstx/sw/XmlWriter;->mEscapeCR:Z

    and-int/lit8 v3, p3, 0x40

    if-eqz v3, :cond_58

    const/4 v3, 0x1

    goto :goto_59

    :cond_58
    const/4 v3, 0x0

    :goto_59
    iput-boolean v3, p0, Lcom/ctc/wstx/sw/XmlWriter;->mAddSpaceAfterEmptyElem:Z

    and-int/lit16 p3, p3, 0x4000

    if-eqz p3, :cond_60

    const/4 v0, 0x1

    :cond_60
    iput-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mUseDoubleQuotesInXmlDecl:Z

    invoke-virtual {p1}, Lcom/ctc/wstx/api/WriterConfig;->getTextEscaperFactory()Lorg/codehaus/stax2/io/EscapingWriterFactory;

    move-result-object p3

    const-string v0, "UTF-8"

    if-nez p3, :cond_6d

    iput-object v1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mTextWriter:Ljava/io/Writer;

    goto :goto_83

    :cond_6d
    if-eqz p2, :cond_78

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_76

    goto :goto_78

    :cond_76
    move-object v2, p2

    goto :goto_79

    :cond_78
    :goto_78
    move-object v2, v0

    :goto_79
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/XmlWriter;->wrapAsRawWriter()Ljava/io/Writer;

    move-result-object v3

    invoke-interface {p3, v3, v2}, Lorg/codehaus/stax2/io/EscapingWriterFactory;->createEscapingWriterFor(Ljava/io/Writer;Ljava/lang/String;)Ljava/io/Writer;

    move-result-object p3

    iput-object p3, p0, Lcom/ctc/wstx/sw/XmlWriter;->mTextWriter:Ljava/io/Writer;

    :goto_83
    invoke-virtual {p1}, Lcom/ctc/wstx/api/WriterConfig;->getAttrValueEscaperFactory()Lorg/codehaus/stax2/io/EscapingWriterFactory;

    move-result-object p1

    if-nez p1, :cond_8c

    iput-object v1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mAttrValueWriter:Ljava/io/Writer;

    return-void

    :cond_8c
    if-eqz p2, :cond_94

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    if-nez p3, :cond_95

    :cond_94
    move-object p2, v0

    :cond_95
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/XmlWriter;->wrapAsRawWriter()Ljava/io/Writer;

    move-result-object p3

    invoke-interface {p1, p3, p2}, Lorg/codehaus/stax2/io/EscapingWriterFactory;->createEscapingWriterFor(Ljava/io/Writer;Ljava/lang/String;)Ljava/io/Writer;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mAttrValueWriter:Ljava/io/Writer;

    return-void
.end method


# virtual methods
.method public abstract close(Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public enableXml11()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mXml11:Z

    return-void
.end method

.method public abstract flush()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public getAbsOffset()I
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mLocPastChars:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/XmlWriter;->getOutputPtr()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public getColumn()I
    .registers 3

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/XmlWriter;->getOutputPtr()I

    move-result v0

    iget v1, p0, Lcom/ctc/wstx/sw/XmlWriter;->mLocRowStartOffset:I

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public abstract getOutputPtr()I
.end method

.method public abstract getOutputStream()Ljava/io/OutputStream;
.end method

.method public getRow()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mLocRowNr:I

    return v0
.end method

.method public abstract getWriter()Ljava/io/Writer;
.end method

.method public handleInvalidChar(I)C
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/XmlWriter;->flush()V

    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/WriterConfig;->getInvalidCharHandler()Lcom/ctc/wstx/api/InvalidCharHandler;

    move-result-object v0

    if-nez v0, :cond_f

    invoke-static {}, Lcom/ctc/wstx/api/InvalidCharHandler$FailingHandler;->getInstance()Lcom/ctc/wstx/api/InvalidCharHandler$FailingHandler;

    move-result-object v0

    :cond_f
    invoke-interface {v0, p1}, Lcom/ctc/wstx/api/InvalidCharHandler;->convertInvalidChar(I)C

    move-result p1

    return p1
.end method

.method public reportNwfContent(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/XmlWriter;->throwOutputError(Ljava/lang/String;)V

    return-void
.end method

.method public reportNwfName(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/XmlWriter;->throwOutputError(Ljava/lang/String;)V

    return-void
.end method

.method public throwOutputError(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :try_start_0
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/XmlWriter;->flush()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_9

    new-instance v0, Ljavax/xml/stream/XMLStreamException;

    invoke-direct {v0, p1}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_9
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public throwOutputError(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    invoke-static {p1, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/XmlWriter;->throwOutputError(Ljava/lang/String;)V

    return-void
.end method

.method public final verifyNameValidity(Ljava/lang/String;Z)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d

    :cond_8
    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_NAME_EMPTY:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/XmlWriter;->reportNwfName(Ljava/lang/String;)V

    :cond_d
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mXml11:Z

    invoke-static {p1, p2, v0}, Lcom/ctc/wstx/io/WstxInputData;->findIllegalNameChar(Ljava/lang/String;ZZ)I

    move-result p2

    if-ltz p2, :cond_4d

    const/4 v0, 0x1

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-nez p2, :cond_2f

    sget-object p2, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_NAME_ILLEGAL_FIRST_CHAR:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/ctc/wstx/io/WstxInputData;->getCharDesc(C)Ljava/lang/String;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v3, v1, v2

    aput-object p1, v1, v0

    invoke-static {p2, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_4a

    :cond_2f
    sget-object v3, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_NAME_ILLEGAL_CHAR:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/ctc/wstx/io/WstxInputData;->getCharDesc(C)Ljava/lang/String;

    move-result-object v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v4, v5, v2

    aput-object p1, v5, v0

    aput-object p2, v5, v1

    invoke-static {v3, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_4a
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/XmlWriter;->reportNwfName(Ljava/lang/String;)V

    :cond_4d
    return-void
.end method

.method public final wrapAsRawWriter()Ljava/io/Writer;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mRawWrapper:Lcom/ctc/wstx/sw/XmlWriterWrapper;

    if-nez v0, :cond_a

    invoke-static {p0}, Lcom/ctc/wstx/sw/XmlWriterWrapper;->wrapWriteRaw(Lcom/ctc/wstx/sw/XmlWriter;)Lcom/ctc/wstx/sw/XmlWriterWrapper;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mRawWrapper:Lcom/ctc/wstx/sw/XmlWriterWrapper;

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mRawWrapper:Lcom/ctc/wstx/sw/XmlWriterWrapper;

    return-object v0
.end method

.method public final wrapAsTextWriter()Ljava/io/Writer;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mTextWrapper:Lcom/ctc/wstx/sw/XmlWriterWrapper;

    if-nez v0, :cond_a

    invoke-static {p0}, Lcom/ctc/wstx/sw/XmlWriterWrapper;->wrapWriteCharacters(Lcom/ctc/wstx/sw/XmlWriter;)Lcom/ctc/wstx/sw/XmlWriterWrapper;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mTextWrapper:Lcom/ctc/wstx/sw/XmlWriterWrapper;

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/sw/XmlWriter;->mTextWrapper:Lcom/ctc/wstx/sw/XmlWriterWrapper;

    return-object v0
.end method

.method public abstract writeAttribute(Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeAttribute(Ljava/lang/String;Ljava/lang/String;[CII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeAttribute(Ljava/lang/String;[CII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeCData(Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeCData([CII)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeCDataEnd()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeCDataStart()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeCharacters(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeCharacters([CII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeComment(Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeCommentEnd()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeCommentStart()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeDTD(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeDTD(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeEndTag(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeEndTag(Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeEntityReference(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writePI(Ljava/lang/String;Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writePIEnd()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writePIStart(Ljava/lang/String;Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public writeRaw(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/ctc/wstx/sw/XmlWriter;->writeRaw(Ljava/lang/String;II)V

    return-void
.end method

.method public abstract writeRaw(Ljava/lang/String;II)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeRaw([CII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeRawAscii([CII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeStartTagEmptyEnd()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeStartTagEnd()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeStartTagStart(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeStartTagStart(Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;Lorg/codehaus/stax2/validation/XMLValidator;[C)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeTypedAttribute(Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeTypedElement(Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;Lorg/codehaus/stax2/validation/XMLValidator;[C)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeXmlDeclaration(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
