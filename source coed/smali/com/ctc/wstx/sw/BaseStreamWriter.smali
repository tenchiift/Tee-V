###### Class com.ctc.wstx.sw.BaseStreamWriter (com.ctc.wstx.sw.BaseStreamWriter)
.class public abstract Lcom/ctc/wstx/sw/BaseStreamWriter;
.super Lorg/codehaus/stax2/ri/Stax2WriterImpl;

# interfaces
.implements Lorg/codehaus/stax2/validation/ValidationContext;
.implements Lcom/ctc/wstx/cfg/OutputConfigFlags;


# static fields
.field protected static final ATTR_MIN_ARRAYCOPY:I = 0xc

.field protected static final CHAR_SPACE:C = ' '

.field protected static final DEFAULT_COPYBUFFER_LEN:I = 0x200

.field protected static final MIN_ARRAYCOPY:I = 0xc

.field protected static final STATE_EPILOG:I = 0x3

.field protected static final STATE_PROLOG:I = 0x1

.field protected static final STATE_TREE:I = 0x2


# instance fields
.field protected mAnyOutput:Z

.field protected final mCfgAutomaticEmptyElems:Z

.field protected final mCfgCDataAsText:Z

.field protected final mCfgCopyDefaultAttrs:Z

.field protected mCheckAttrs:Z

.field protected mCheckStructure:Z

.field protected final mConfig:Lcom/ctc/wstx/api/WriterConfig;

.field protected mCopyBuffer:[C

.field protected mDtdRootElem:Ljava/lang/String;

.field protected mEmptyElement:Z

.field protected mEncoding:Ljava/lang/String;

.field protected mReturnNullForDefaultNamespace:Z

.field protected mStartElementOpen:Z

.field protected mState:I

.field protected mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

.field protected mVldContent:I

.field protected mVldProbHandler:Lorg/codehaus/stax2/validation/ValidationProblemHandler;

.field protected final mWriter:Lcom/ctc/wstx/sw/XmlWriter;

.field protected mXml11:Z


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/sw/XmlWriter;Ljava/lang/String;Lcom/ctc/wstx/api/WriterConfig;)V
    .registers 8

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/Stax2WriterImpl;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCopyBuffer:[C

    iput-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mXml11:Z

    iput-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldProbHandler:Lorg/codehaus/stax2/validation/ValidationProblemHandler;

    const/4 v2, 0x1

    iput v2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    iput-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iput-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    iput-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    const/4 v3, 0x4

    iput v3, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    iput-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mDtdRootElem:Ljava/lang/String;

    iput-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    iput-object p2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEncoding:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {p3}, Lcom/ctc/wstx/api/WriterConfig;->getConfigFlags()I

    move-result p1

    and-int/lit16 p2, p1, 0x100

    if-eqz p2, :cond_2b

    const/4 p2, 0x1

    goto :goto_2c

    :cond_2b
    const/4 p2, 0x0

    :goto_2c
    iput-boolean p2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    and-int/lit16 p2, p1, 0x800

    if-eqz p2, :cond_34

    const/4 p2, 0x1

    goto :goto_35

    :cond_34
    const/4 p2, 0x0

    :goto_35
    iput-boolean p2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckAttrs:Z

    and-int/lit8 p2, p1, 0x4

    if-eqz p2, :cond_3d

    const/4 p2, 0x1

    goto :goto_3e

    :cond_3d
    const/4 p2, 0x0

    :goto_3e
    iput-boolean p2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCfgAutomaticEmptyElems:Z

    and-int/lit8 p2, p1, 0x8

    if-eqz p2, :cond_46

    const/4 p2, 0x1

    goto :goto_47

    :cond_46
    const/4 p2, 0x0

    :goto_47
    iput-boolean p2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCfgCDataAsText:Z

    and-int/lit8 p1, p1, 0x10

    if-eqz p1, :cond_4e

    const/4 v1, 0x1

    :cond_4e
    iput-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCfgCopyDefaultAttrs:Z

    invoke-virtual {p3}, Lcom/ctc/wstx/api/WriterConfig;->returnNullForDefaultNamespace()Z

    move-result p1

    iput-boolean p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mReturnNullForDefaultNamespace:Z

    return-void
.end method

.method private final _finishDocument(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2d

    iget-boolean v2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    if-eqz v2, :cond_11

    const/4 v2, 0x1

    if-ne v0, v2, :cond_11

    const-string v0, "Trying to write END_DOCUMENT when document has no root (ie. trying to output empty document)."

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfStructure(Ljava/lang/String;)V

    :cond_11
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v0, :cond_1a

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->closeStartElement(Z)V

    :cond_1a
    iget v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    if-eq v0, v1, :cond_2d

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/WriterConfig;->automaticEndElementsEnabled()Z

    move-result v0

    if-eqz v0, :cond_2d

    :cond_26
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeEndElement()V

    iget v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    if-ne v0, v1, :cond_26

    :cond_2d
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCopyBuffer:[C

    if-eqz v0, :cond_39

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCopyBuffer:[C

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/api/WriterConfig;->freeMediumCBuffer([C)V

    :cond_39
    :try_start_39
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/XmlWriter;->close(Z)V
    :try_end_3e
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_3e} :catch_3f

    return-void

    :catch_3f
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public static reportIllegalArg(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static reportIllegalMethod(Ljava/lang/String;)V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;)V

    return-void
.end method

.method public static reportNwfAttr(Ljava/lang/String;)V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;)V

    return-void
.end method

.method public static reportNwfAttr(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {p0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static reportNwfContent(Ljava/lang/String;)V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;)V

    return-void
.end method

.method public static reportNwfContent(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {p0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static reportNwfStructure(Ljava/lang/String;)V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;)V

    return-void
.end method

.method public static reportNwfStructure(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {p0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private resetValidationFlags()V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/WriterConfig;->getConfigFlags()I

    move-result v0

    and-int/lit16 v1, v0, 0x100

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_e

    const/4 v1, 0x1

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    :goto_f
    iput-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    and-int/lit16 v0, v0, 0x800

    if-eqz v0, :cond_16

    const/4 v2, 0x1

    :cond_16
    iput-boolean v2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckAttrs:Z

    return-void
.end method

.method public static throwFromIOE(Ljava/io/IOException;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public static throwOutputError(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Ljavax/xml/stream/XMLStreamException;

    invoke-direct {v0, p0}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static throwOutputError(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-static {p0, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public addDefaultAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .registers 5

    const/4 p1, -0x1

    return p1
.end method

.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->_finishDocument(Z)V

    return-void
.end method

.method public closeCompletely()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->_finishDocument(Z)V

    return-void
.end method

.method public abstract closeStartElement(Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public copyEventFromReader(Lorg/codehaus/stax2/XMLStreamReader2;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :try_start_0
    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getEventType()I

    move-result v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_31

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_14a

    :pswitch_8
    new-instance p2, Ljavax/xml/stream/XMLStreamException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unrecognized event type ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getEventType()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "); not sure how to copy"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw p2

    :pswitch_25
    :try_start_25
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v0, :cond_34

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeCData(Ljava/lang/String;)V

    return-void

    :catch_31
    move-exception p1

    goto/16 :goto_144

    :cond_34
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCfgCDataAsText:Z

    if-nez v0, :cond_ea

    iput-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v0, :cond_43

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->closeStartElement(Z)V

    :cond_43
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    if-eqz v0, :cond_52

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->inPrologOrEpilog()Z

    move-result v0

    if-eqz v0, :cond_52

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_PROLOG_CDATA:Ljava/lang/String;

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfStructure(Ljava/lang/String;)V

    :cond_52
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0}, Lcom/ctc/wstx/sw/XmlWriter;->writeCDataStart()V

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->wrapAsRawWriter()Ljava/io/Writer;

    move-result-object v0

    invoke-interface {p1, v0, p2}, Lorg/codehaus/stax2/XMLStreamReader2;->getText(Ljava/io/Writer;Z)I

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeCDataEnd()V

    return-void

    :pswitch_64
    invoke-interface {p1}, Lorg/codehaus/stax2/XMLStreamReader2;->getDTDInfo()Lorg/codehaus/stax2/DTDInfo;

    move-result-object p1

    if-nez p1, :cond_6f

    const-string p2, "Current state DOCTYPE, but not DTDInfo Object returned -- reader doesn\'t support DTDs?"

    invoke-static {p2}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;)V

    :cond_6f
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeDTD(Lorg/codehaus/stax2/DTDInfo;)V

    return-void

    :pswitch_73
    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getLocalName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeEntityRef(Ljava/lang/String;)V

    return-void

    :pswitch_7b
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeEndDocument()V

    return-void

    :pswitch_7f
    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getVersion()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_ad

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_8c

    goto :goto_ad

    :cond_8c
    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->standaloneSet()Z

    move-result p2

    if-eqz p2, :cond_a2

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getVersion()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getCharacterEncodingScheme()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->isStandalone()Z

    move-result p1

    invoke-virtual {p0, p2, v0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeStartDocument(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    :cond_a2
    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getCharacterEncodingScheme()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getVersion()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeStartDocument(Ljava/lang/String;Ljava/lang/String;)V

    :cond_ad
    :goto_ad
    return-void

    :pswitch_ae
    iput-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v0, :cond_b9

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->closeStartElement(Z)V

    :cond_b9
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v0, :cond_c5

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeSpace(Ljava/lang/String;)V

    return-void

    :cond_c5
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->wrapAsRawWriter()Ljava/io/Writer;

    move-result-object v0

    invoke-interface {p1, v0, p2}, Lorg/codehaus/stax2/XMLStreamReader2;->getText(Ljava/io/Writer;Z)I

    return-void

    :pswitch_cd
    iput-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v0, :cond_d8

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->closeStartElement(Z)V

    :cond_d8
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0}, Lcom/ctc/wstx/sw/XmlWriter;->writeCommentStart()V

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->wrapAsRawWriter()Ljava/io/Writer;

    move-result-object v0

    invoke-interface {p1, v0, p2}, Lorg/codehaus/stax2/XMLStreamReader2;->getText(Ljava/io/Writer;Z)I

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeCommentEnd()V

    return-void

    :cond_ea
    :pswitch_ea
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v0, :cond_f6

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeCharacters(Ljava/lang/String;)V

    return-void

    :cond_f6
    iput-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v0, :cond_101

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->closeStartElement(Z)V

    :cond_101
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->wrapAsTextWriter()Ljava/io/Writer;

    move-result-object v0

    invoke-interface {p1, v0, p2}, Lorg/codehaus/stax2/XMLStreamReader2;->getText(Ljava/io/Writer;Z)I

    return-void

    :pswitch_109
    iput-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v0, :cond_114

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->closeStartElement(Z)V

    :cond_114
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getPITarget()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lcom/ctc/wstx/sw/XmlWriter;->writePIStart(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->wrapAsRawWriter()Ljava/io/Writer;

    move-result-object v0

    invoke-interface {p1, v0, p2}, Lorg/codehaus/stax2/XMLStreamReader2;->getText(Ljava/io/Writer;Z)I

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1}, Lcom/ctc/wstx/sw/XmlWriter;->writePIEnd()V

    return-void

    :pswitch_12a
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeEndElement()V

    return-void

    :pswitch_12e
    instance-of p2, p1, Lcom/ctc/wstx/sr/StreamReaderImpl;

    if-eqz p2, :cond_140

    check-cast p1, Lcom/ctc/wstx/sr/StreamReaderImpl;

    invoke-interface {p1}, Lcom/ctc/wstx/sr/StreamReaderImpl;->getInputElementStack()Lcom/ctc/wstx/sr/InputElementStack;

    move-result-object p2

    invoke-interface {p1}, Lcom/ctc/wstx/sr/StreamReaderImpl;->getAttributeCollector()Lcom/ctc/wstx/sr/AttributeCollector;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->copyStartElement(Lcom/ctc/wstx/sr/InputElementStack;Lcom/ctc/wstx/sr/AttributeCollector;)V

    return-void

    :cond_140
    invoke-super {p0, p1}, Lorg/codehaus/stax2/ri/Stax2WriterImpl;->copyStartElement(Ljavax/xml/stream/XMLStreamReader;)V
    :try_end_143
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_143} :catch_31

    return-void

    :goto_144
    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2

    :pswitch_data_14a
    .packed-switch 0x1
        :pswitch_12e
        :pswitch_12a
        :pswitch_109
        :pswitch_ea
        :pswitch_cd
        :pswitch_ae
        :pswitch_7f
        :pswitch_7b
        :pswitch_73
        :pswitch_8
        :pswitch_64
        :pswitch_25
    .end packed-switch
.end method

.method public abstract copyStartElement(Lcom/ctc/wstx/sr/InputElementStack;Lcom/ctc/wstx/sr/AttributeCollector;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public doReportProblem(Ljavax/xml/stream/XMLReporter;Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/Location;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-nez p4, :cond_6

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->getLocation()Lorg/codehaus/stax2/XMLStreamLocation2;

    move-result-object p4

    :cond_6
    new-instance v0, Lorg/codehaus/stax2/validation/XMLValidationProblem;

    const/4 v1, 0x2

    invoke-direct {v0, p4, p3, v1, p2}, Lorg/codehaus/stax2/validation/XMLValidationProblem;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;ILjava/lang/String;)V

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->doReportProblem(Ljavax/xml/stream/XMLReporter;Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void
.end method

.method public doReportProblem(Ljavax/xml/stream/XMLReporter;Lorg/codehaus/stax2/validation/XMLValidationProblem;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p1, :cond_25

    invoke-virtual {p2}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    if-nez v0, :cond_f

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->getLocation()Lorg/codehaus/stax2/XMLStreamLocation2;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->setLocation(Ljavax/xml/stream/Location;)V

    :cond_f
    invoke-virtual {p2}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->getType()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1a

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->WT_VALIDATION:Ljava/lang/String;

    invoke-virtual {p2, v1}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->setType(Ljava/lang/String;)V

    :cond_1a
    invoke-virtual {p2}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v1, v2, p2, v0}, Ljavax/xml/stream/XMLReporter;->report(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljavax/xml/stream/Location;)V

    :cond_25
    return-void
.end method

.method public doWriteStartDocument(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    if-eqz v0, :cond_d

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    if-eqz v0, :cond_d

    const-string v0, "Can not output XML declaration, after other output has already been done."

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfStructure(Ljava/lang/String;)V

    :cond_d
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/WriterConfig;->willValidateContent()Z

    move-result v0

    const-string v1, "1.1"

    const-string v2, "1.0"

    if-eqz v0, :cond_46

    if-eqz p1, :cond_46

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_46

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_46

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_46

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Illegal version argument (\'"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\'); should only use \'1.0\' or \'1.1\'"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfContent(Ljava/lang/String;)V

    :cond_46
    if-eqz p1, :cond_4e

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_4f

    :cond_4e
    move-object p1, v2

    :cond_4f
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mXml11:Z

    if-eqz v0, :cond_5c

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0}, Lcom/ctc/wstx/sw/XmlWriter;->enableXml11()V

    :cond_5c
    if-eqz p2, :cond_70

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_70

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEncoding:Ljava/lang/String;

    if-eqz v0, :cond_6e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_70

    :cond_6e
    iput-object p2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEncoding:Ljava/lang/String;

    :cond_70
    :try_start_70
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1, p2, p3}, Lcom/ctc/wstx/sw/XmlWriter;->writeXmlDeclaration(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_75
    .catch Ljava/io/IOException; {:try_start_70 .. :try_end_75} :catch_76

    return-void

    :catch_76
    move-exception p1

    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2
.end method

.method public findAttributeIndex(Ljava/lang/String;Ljava/lang/String;)I
    .registers 3

    const/4 p1, -0x1

    return p1
.end method

.method public flush()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0}, Lcom/ctc/wstx/sw/XmlWriter;->flush()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    new-instance v1, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v1, v0}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public getAttributeCount()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getAttributeLocalName(I)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public getAttributeNamespace(I)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public getAttributePrefix(I)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public getAttributeType(I)Ljava/lang/String;
    .registers 2

    const-string p1, ""

    return-object p1
.end method

.method public getAttributeValue(I)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/4 p1, 0x0

    return-object p1
.end method

.method public getBaseUri()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getCopyBuffer()[C
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCopyBuffer:[C

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    const/16 v1, 0x200

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/api/WriterConfig;->allocMediumCBuffer(I)[C

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCopyBuffer:[C

    :cond_e
    return-object v0
.end method

.method public final getCopyBuffer(I)[C
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCopyBuffer:[C

    if-eqz v0, :cond_9

    array-length v1, v0

    if-le p1, v1, :cond_8

    goto :goto_9

    :cond_8
    return-object v0

    :cond_9
    :goto_9
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    const/16 v1, 0x200

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->allocMediumCBuffer(I)[C

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCopyBuffer:[C

    return-object p1
.end method

.method public abstract getCurrentElementName()Ljavax/xml/namespace/QName;
.end method

.method public getEncoding()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEncoding:Ljava/lang/String;

    return-object v0
.end method

.method public getLocation()Lorg/codehaus/stax2/XMLStreamLocation2;
    .registers 9

    new-instance v0, Lcom/ctc/wstx/io/WstxInputLocation;

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v1}, Lcom/ctc/wstx/sw/XmlWriter;->getAbsOffset()I

    move-result v1

    int-to-long v4, v1

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v1}, Lcom/ctc/wstx/sw/XmlWriter;->getRow()I

    move-result v6

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v1}, Lcom/ctc/wstx/sw/XmlWriter;->getColumn()I

    move-result v7

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v7}, Lcom/ctc/wstx/io/WstxInputLocation;-><init>(Lcom/ctc/wstx/io/WstxInputLocation;Ljava/lang/String;Ljava/lang/String;JII)V

    return-object v0
.end method

.method public abstract getNamespaceContext()Ljavax/xml/namespace/NamespaceContext;
.end method

.method public abstract getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract getPrefix(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    const-string v0, "com.ctc.wstx.outputUnderlyingStream"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1}, Lcom/ctc/wstx/sw/XmlWriter;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    return-object p1

    :cond_f
    const-string v0, "com.ctc.wstx.outputUnderlyingWriter"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1}, Lcom/ctc/wstx/sw/XmlWriter;->getWriter()Ljava/io/Writer;

    move-result-object p1

    return-object p1

    :cond_1e
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public abstract getTopElementDesc()Ljava/lang/String;
.end method

.method public getValidationLocation()Ljavax/xml/stream/Location;
    .registers 2

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->getLocation()Lorg/codehaus/stax2/XMLStreamLocation2;

    move-result-object v0

    return-object v0
.end method

.method public getXmlVersion()Ljava/lang/String;
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mXml11:Z

    if-eqz v0, :cond_7

    const-string v0, "1.1"

    return-object v0

    :cond_7
    const-string v0, "1.0"

    return-object v0
.end method

.method public final inPrologOrEpilog()Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_7

    const/4 v0, 0x1

    return v0

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public isNotationDeclared(Ljava/lang/String;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public isPropertySupported(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->isPropertySupported(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public isUnparsedEntityDeclared(Ljava/lang/String;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public isValidating()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public reportInvalidContent(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    if-eqz v0, :cond_37

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2d

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1f

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1f

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Internal error: trying to report invalid content for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportValidationProblem(Ljava/lang/String;)V

    return-void

    :cond_1f
    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_VLD_ANY:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->getTopElementDesc()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lcom/ctc/wstx/cfg/ErrorConsts;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, v1, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportValidationProblem(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_2d
    sget-object p1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_VLD_NON_MIXED:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->getTopElementDesc()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportValidationProblem(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_37
    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_VLD_EMPTY:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->getTopElementDesc()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lcom/ctc/wstx/cfg/ErrorConsts;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, v1, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportValidationProblem(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public reportProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldProbHandler:Lorg/codehaus/stax2/validation/ValidationProblemHandler;

    if-eqz v0, :cond_8

    invoke-interface {v0, p1}, Lorg/codehaus/stax2/validation/ValidationProblemHandler;->reportProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void

    :cond_8
    invoke-virtual {p1}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->getSeverity()I

    move-result v0

    const/4 v1, 0x2

    if-gt v0, v1, :cond_27

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/WriterConfig;->getProblemReporter()Ljavax/xml/stream/XMLReporter;

    move-result-object v0

    if-eqz v0, :cond_1b

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->doReportProblem(Ljavax/xml/stream/XMLReporter;Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void

    :cond_1b
    invoke-virtual {p1}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->getSeverity()I

    move-result v0

    if-ge v0, v1, :cond_22

    return-void

    :cond_22
    invoke-static {p1}, Lcom/ctc/wstx/exc/WstxValidationException;->create(Lorg/codehaus/stax2/validation/XMLValidationProblem;)Lcom/ctc/wstx/exc/WstxValidationException;

    move-result-object p1

    throw p1

    :cond_27
    invoke-static {p1}, Lcom/ctc/wstx/exc/WstxValidationException;->create(Lorg/codehaus/stax2/validation/XMLValidationProblem;)Lcom/ctc/wstx/exc/WstxValidationException;

    move-result-object p1

    throw p1
.end method

.method public reportValidationProblem(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lorg/codehaus/stax2/validation/XMLValidationProblem;

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->getValidationLocation()Ljavax/xml/stream/Location;

    move-result-object v1

    const/4 v2, 0x2

    invoke-direct {v0, v1, p1, v2}, Lorg/codehaus/stax2/validation/XMLValidationProblem;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;I)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void
.end method

.method public reportValidationProblem(Ljava/lang/String;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lorg/codehaus/stax2/validation/XMLValidationProblem;

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->getValidationLocation()Ljavax/xml/stream/Location;

    move-result-object v1

    invoke-direct {v0, v1, p1, p2}, Lorg/codehaus/stax2/validation/XMLValidationProblem;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;I)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void
.end method

.method public reportValidationProblem(Ljava/lang/String;Ljava/lang/Object;)V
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

    new-instance p2, Lorg/codehaus/stax2/validation/XMLValidationProblem;

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->getValidationLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Lorg/codehaus/stax2/validation/XMLValidationProblem;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void
.end method

.method public reportValidationProblem(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x1

    aput-object p3, v0, p2

    invoke-static {p1, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lorg/codehaus/stax2/validation/XMLValidationProblem;

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->getValidationLocation()Ljavax/xml/stream/Location;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Lorg/codehaus/stax2/validation/XMLValidationProblem;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void
.end method

.method public reportValidationProblem(Ljava/lang/String;Ljavax/xml/stream/Location;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lorg/codehaus/stax2/validation/XMLValidationProblem;

    invoke-direct {v0, p2, p1, p3}, Lorg/codehaus/stax2/validation/XMLValidationProblem;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;I)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void
.end method

.method public reportValidationProblem(Ljavax/xml/stream/Location;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lorg/codehaus/stax2/validation/XMLValidationProblem;

    invoke-direct {v0, p1, p2}, Lorg/codehaus/stax2/validation/XMLValidationProblem;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void
.end method

.method public abstract setDefaultNamespace(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract setNamespaceContext(Ljavax/xml/namespace/NamespaceContext;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract setPrefix(Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/api/WriterConfig;->setProperty(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public setValidationProblemHandler(Lorg/codehaus/stax2/validation/ValidationProblemHandler;)Lorg/codehaus/stax2/validation/ValidationProblemHandler;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldProbHandler:Lorg/codehaus/stax2/validation/ValidationProblemHandler;

    iput-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldProbHandler:Lorg/codehaus/stax2/validation/ValidationProblemHandler;

    return-object v0
.end method

.method public stopValidatingAgainst(Lorg/codehaus/stax2/validation/XMLValidationSchema;)Lorg/codehaus/stax2/validation/XMLValidator;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [Lorg/codehaus/stax2/validation/XMLValidator;

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    invoke-static {v1, p1, v0}, Lorg/codehaus/stax2/validation/ValidatorPair;->removeValidator(Lorg/codehaus/stax2/validation/XMLValidator;Lorg/codehaus/stax2/validation/XMLValidationSchema;[Lorg/codehaus/stax2/validation/XMLValidator;)Z

    move-result p1

    if-eqz p1, :cond_1e

    const/4 p1, 0x0

    aget-object v1, v0, p1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    iput-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    invoke-virtual {v1, p1}, Lorg/codehaus/stax2/validation/XMLValidator;->validationCompleted(Z)V

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-nez p1, :cond_1d

    invoke-direct {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->resetValidationFlags()V

    :cond_1d
    return-object v1

    :cond_1e
    const/4 p1, 0x0

    return-object p1
.end method

.method public stopValidatingAgainst(Lorg/codehaus/stax2/validation/XMLValidator;)Lorg/codehaus/stax2/validation/XMLValidator;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [Lorg/codehaus/stax2/validation/XMLValidator;

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    invoke-static {v1, p1, v0}, Lorg/codehaus/stax2/validation/ValidatorPair;->removeValidator(Lorg/codehaus/stax2/validation/XMLValidator;Lorg/codehaus/stax2/validation/XMLValidator;[Lorg/codehaus/stax2/validation/XMLValidator;)Z

    move-result p1

    if-eqz p1, :cond_1e

    const/4 p1, 0x0

    aget-object v1, v0, p1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    iput-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    invoke-virtual {v1, p1}, Lorg/codehaus/stax2/validation/XMLValidator;->validationCompleted(Z)V

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-nez p1, :cond_1d

    invoke-direct {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->resetValidationFlags()V

    :cond_1d
    return-object v1

    :cond_1e
    const/4 p1, 0x0

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[StreamWriter: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", underlying outputter: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    if-nez v1, :cond_1a

    const-string v1, "NULL"

    goto :goto_31

    :cond_1a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_31
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public validateAgainst(Lorg/codehaus/stax2/validation/XMLValidationSchema;)Lorg/codehaus/stax2/validation/XMLValidator;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-interface {p1, p0}, Lorg/codehaus/stax2/validation/XMLValidationSchema;->createValidator(Lorg/codehaus/stax2/validation/ValidationContext;)Lorg/codehaus/stax2/validation/XMLValidator;

    move-result-object p1

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-nez v0, :cond_10

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckAttrs:Z

    iput-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    return-object p1

    :cond_10
    new-instance v1, Lorg/codehaus/stax2/validation/ValidatorPair;

    invoke-direct {v1, v0, p1}, Lorg/codehaus/stax2/validation/ValidatorPair;-><init>(Lorg/codehaus/stax2/validation/XMLValidator;Lorg/codehaus/stax2/validation/XMLValidator;)V

    iput-object v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    return-object p1
.end method

.method public abstract validateQNamePrefix(Ljavax/xml/namespace/QName;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public verifyRootElement(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->isValidating()Z

    move-result v0

    if-eqz v0, :cond_5b

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mDtdRootElem:Ljava/lang/String;

    if-eqz v0, :cond_5b

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_5b

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mDtdRootElem:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_3a

    :cond_19
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mDtdRootElem:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v0, :cond_3c

    iget-object v2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mDtdRootElem:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3c

    iget-object v2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mDtdRootElem:Ljava/lang/String;

    sub-int/2addr v1, v0

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x3a

    if-ne v0, v1, :cond_3c

    :goto_3a
    const/4 p1, 0x0

    goto :goto_52

    :cond_3c
    if-nez p2, :cond_3f

    goto :goto_52

    :cond_3f
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_4c

    const-string p2, "[unknown]:"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_52

    :cond_4c
    const-string v0, ":"

    invoke-static {p2, v0, p1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_52
    if-eqz p1, :cond_5b

    sget-object p2, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_VLD_WRONG_ROOT:Ljava/lang/String;

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mDtdRootElem:Ljava/lang/String;

    invoke-virtual {p0, p2, p1, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportValidationProblem(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_5b
    const/4 p1, 0x2

    iput p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    return-void
.end method

.method public final verifyWriteCData()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->inPrologOrEpilog()Z

    move-result v0

    if-eqz v0, :cond_f

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_PROLOG_CDATA:Ljava/lang/String;

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfStructure(Ljava/lang/String;)V

    :cond_f
    iget v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    const/4 v1, 0x1

    if-gt v0, v1, :cond_19

    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportInvalidContent(I)V

    :cond_19
    return-void
.end method

.method public final verifyWriteDTD()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    if-eqz v0, :cond_2b

    iget v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_16

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mDtdRootElem:Ljava/lang/String;

    if-nez v0, :cond_e

    goto :goto_2b

    :cond_e
    new-instance v0, Ljavax/xml/stream/XMLStreamException;

    const-string v1, "Trying to write multiple DOCTYPE declarations"

    invoke-direct {v0, v1}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_16
    new-instance v0, Ljavax/xml/stream/XMLStreamException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can not write DOCTYPE declaration (DTD) when not in prolog any more (state "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    const-string v3, "; start element(s) written)"

    invoke-static {v1, v2, v3}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2b
    :goto_2b
    return-void
.end method

.method public final wrapAsRawWriter()Ljava/io/Writer;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0}, Lcom/ctc/wstx/sw/XmlWriter;->wrapAsRawWriter()Ljava/io/Writer;

    move-result-object v0

    return-object v0
.end method

.method public final wrapAsTextWriter()Ljava/io/Writer;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0}, Lcom/ctc/wstx/sw/XmlWriter;->wrapAsTextWriter()Ljava/io/Writer;

    move-result-object v0

    return-object v0
.end method

.method public abstract writeAttribute(Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public writeCData(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCfgCDataAsText:Z

    if-eqz v0, :cond_8

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeCharacters(Ljava/lang/String;)V

    return-void

    :cond_8
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v0, :cond_14

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->closeStartElement(Z)V

    :cond_14
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->verifyWriteCData()V

    iget v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_24

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v0, :cond_24

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/codehaus/stax2/validation/XMLValidator;->validateText(Ljava/lang/String;Z)V

    :cond_24
    :try_start_24
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeCData(Ljava/lang/String;)I

    move-result p1
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_2a} :catch_36

    if-ltz p1, :cond_35

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_CDATA_CONTENT:Ljava/lang/String;

    invoke-static {p1}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfContent(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_35
    return-void

    :catch_36
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public writeCData([CII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCfgCDataAsText:Z

    if-eqz v0, :cond_8

    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeCharacters([CII)V

    return-void

    :cond_8
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v0, :cond_14

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->closeStartElement(Z)V

    :cond_14
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->verifyWriteCData()V

    iget v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_26

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v0, :cond_26

    add-int v1, p2, p3

    const/4 v2, 0x0

    invoke-virtual {v0, p1, p2, v1, v2}, Lorg/codehaus/stax2/validation/XMLValidator;->validateText([CIIZ)V

    :cond_26
    :try_start_26
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1, p2, p3}, Lcom/ctc/wstx/sw/XmlWriter;->writeCData([CII)I

    move-result p1
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_2c} :catch_38

    if-ltz p1, :cond_37

    sget-object p2, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_CDATA_CONTENT:Ljava/lang/String;

    invoke-static {p1}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_37
    return-void

    :catch_38
    move-exception p1

    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2
.end method

.method public writeCharacters(Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iget-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v1, :cond_c

    iget-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->closeStartElement(Z)V

    :cond_c
    iget-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    if-eqz v1, :cond_21

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->inPrologOrEpilog()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-static {p1}, Lcom/ctc/wstx/util/StringUtil;->isAllWhitespace(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_21

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_PROLOG_NONWS_TEXT:Ljava/lang/String;

    invoke-static {v1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfStructure(Ljava/lang/String;)V

    :cond_21
    iget v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    const/4 v2, 0x0

    if-gt v1, v0, :cond_37

    const/4 v0, 0x4

    if-nez v1, :cond_2d

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportInvalidContent(I)V

    goto :goto_41

    :cond_2d
    invoke-static {p1}, Lcom/ctc/wstx/util/StringUtil;->isAllWhitespace(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_41

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportInvalidContent(I)V

    goto :goto_41

    :cond_37
    const/4 v0, 0x3

    if-ne v1, v0, :cond_41

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v0, :cond_41

    invoke-virtual {v0, p1, v2}, Lorg/codehaus/stax2/validation/XMLValidator;->validateText(Ljava/lang/String;Z)V

    :cond_41
    :goto_41
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->inPrologOrEpilog()Z

    move-result v0

    if-eqz v0, :cond_54

    :try_start_47
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeRaw(Ljava/lang/String;)V
    :try_end_4c
    .catch Ljava/io/IOException; {:try_start_47 .. :try_end_4c} :catch_4d

    return-void

    :catch_4d
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0

    :cond_54
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xc

    if-lt v0, v1, :cond_7e

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->getCopyBuffer()[C

    move-result-object v1

    const/4 v3, 0x0

    :goto_61
    if-lez v0, :cond_7d

    array-length v4, v1

    if-le v0, v4, :cond_68

    array-length v4, v1

    goto :goto_69

    :cond_68
    move v4, v0

    :goto_69
    add-int v5, v3, v4

    invoke-virtual {p1, v3, v5, v1, v2}, Ljava/lang/String;->getChars(II[CI)V

    :try_start_6e
    iget-object v3, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v3, v1, v2, v4}, Lcom/ctc/wstx/sw/XmlWriter;->writeCharacters([CII)V
    :try_end_73
    .catch Ljava/io/IOException; {:try_start_6e .. :try_end_73} :catch_76

    sub-int/2addr v0, v4

    move v3, v5

    goto :goto_61

    :catch_76
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0

    :cond_7d
    return-void

    :cond_7e
    :try_start_7e
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeCharacters(Ljava/lang/String;)V
    :try_end_83
    .catch Ljava/io/IOException; {:try_start_7e .. :try_end_83} :catch_84

    return-void

    :catch_84
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public writeCharacters(Ljavax/xml/stream/events/Characters;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->closeStartElement(Z)V

    :cond_9
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    if-eqz v0, :cond_24

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->inPrologOrEpilog()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-interface {p1}, Ljavax/xml/stream/events/Characters;->isIgnorableWhiteSpace()Z

    move-result v0

    if-nez v0, :cond_24

    invoke-interface {p1}, Ljavax/xml/stream/events/Characters;->isWhiteSpace()Z

    move-result v0

    if-nez v0, :cond_24

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_PROLOG_NONWS_TEXT:Ljava/lang/String;

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfStructure(Ljava/lang/String;)V

    :cond_24
    iget v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    const/4 v1, 0x1

    if-gt v0, v1, :cond_40

    const/4 v1, 0x4

    if-nez v0, :cond_30

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportInvalidContent(I)V

    goto :goto_4f

    :cond_30
    invoke-interface {p1}, Ljavax/xml/stream/events/Characters;->isIgnorableWhiteSpace()Z

    move-result v0

    if-nez v0, :cond_4f

    invoke-interface {p1}, Ljavax/xml/stream/events/Characters;->isWhiteSpace()Z

    move-result v0

    if-nez v0, :cond_4f

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportInvalidContent(I)V

    goto :goto_4f

    :cond_40
    const/4 v1, 0x3

    if-ne v0, v1, :cond_4f

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v0, :cond_4f

    invoke-interface {p1}, Ljavax/xml/stream/events/Characters;->getData()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/codehaus/stax2/validation/XMLValidator;->validateText(Ljava/lang/String;Z)V

    :cond_4f
    :goto_4f
    :try_start_4f
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-interface {p1}, Ljavax/xml/stream/events/Characters;->getData()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeCharacters(Ljava/lang/String;)V
    :try_end_58
    .catch Ljava/io/IOException; {:try_start_4f .. :try_end_58} :catch_59

    return-void

    :catch_59
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public writeCharacters([CII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iget-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v1, :cond_c

    iget-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->closeStartElement(Z)V

    :cond_c
    iget-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    if-eqz v1, :cond_21

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->inPrologOrEpilog()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-static {p1, p2, p3}, Lcom/ctc/wstx/util/StringUtil;->isAllWhitespace([CII)Z

    move-result v1

    if-nez v1, :cond_21

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_PROLOG_NONWS_TEXT:Ljava/lang/String;

    invoke-static {v1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfStructure(Ljava/lang/String;)V

    :cond_21
    iget v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    if-gt v1, v0, :cond_36

    const/4 v0, 0x4

    if-nez v1, :cond_2c

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportInvalidContent(I)V

    goto :goto_43

    :cond_2c
    invoke-static {p1, p2, p3}, Lcom/ctc/wstx/util/StringUtil;->isAllWhitespace([CII)Z

    move-result v1

    if-nez v1, :cond_43

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportInvalidContent(I)V

    goto :goto_43

    :cond_36
    const/4 v0, 0x3

    if-ne v1, v0, :cond_43

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v0, :cond_43

    add-int v1, p2, p3

    const/4 v2, 0x0

    invoke-virtual {v0, p1, p2, v1, v2}, Lorg/codehaus/stax2/validation/XMLValidator;->validateText([CIIZ)V

    :cond_43
    :goto_43
    if-lez p3, :cond_5f

    :try_start_45
    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->inPrologOrEpilog()Z

    move-result v0

    if-eqz v0, :cond_53

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1, p2, p3}, Lcom/ctc/wstx/sw/XmlWriter;->writeRaw([CII)V

    return-void

    :catch_51
    move-exception p1

    goto :goto_59

    :cond_53
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1, p2, p3}, Lcom/ctc/wstx/sw/XmlWriter;->writeCharacters([CII)V
    :try_end_58
    .catch Ljava/io/IOException; {:try_start_45 .. :try_end_58} :catch_51

    return-void

    :goto_59
    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2

    :cond_5f
    return-void
.end method

.method public writeComment(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->closeStartElement(Z)V

    :cond_c
    iget v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    if-nez v0, :cond_14

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportInvalidContent(I)V

    :cond_14
    :try_start_14
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeComment(Ljava/lang/String;)I

    move-result p1
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1a} :catch_26

    if-ltz p1, :cond_25

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_COMMENT_CONTENT:Ljava/lang/String;

    invoke-static {p1}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfContent(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_25
    return-void

    :catch_26
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public writeDTD(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->verifyWriteDTD()V

    const-string v0, ""

    iput-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mDtdRootElem:Ljava/lang/String;

    :try_start_7
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeDTD(Ljava/lang/String;)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_c} :catch_d

    return-void

    :catch_d
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public writeDTD(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->verifyWriteDTD()V

    iput-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mDtdRootElem:Ljava/lang/String;

    :try_start_5
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/ctc/wstx/sw/XmlWriter;->writeDTD(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_a} :catch_b

    return-void

    :catch_b
    move-exception p1

    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2
.end method

.method public writeDTD(Lorg/codehaus/stax2/DTDInfo;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-interface {p1}, Lorg/codehaus/stax2/DTDInfo;->getDTDRootName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lorg/codehaus/stax2/DTDInfo;->getDTDSystemId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Lorg/codehaus/stax2/DTDInfo;->getDTDPublicId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1}, Lorg/codehaus/stax2/DTDInfo;->getDTDInternalSubset()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, v1, v2, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeDTD(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public abstract writeDefaultNamespace(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeEmptyElement(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeEmptyElement(Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeEmptyElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public writeEndDocument()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->_finishDocument(Z)V

    return-void
.end method

.method public abstract writeEndElement()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeEndElement(Ljavax/xml/namespace/QName;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public writeEntityRef(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->closeStartElement(Z)V

    :cond_c
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    if-eqz v0, :cond_1b

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->inPrologOrEpilog()Z

    move-result v0

    if-eqz v0, :cond_1b

    const-string v0, "Trying to output an entity reference outside main element tree (in prolog or epilog)"

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfStructure(Ljava/lang/String;)V

    :cond_1b
    iget v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    if-nez v0, :cond_24

    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportInvalidContent(I)V

    :cond_24
    :try_start_24
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeEntityReference(Ljava/lang/String;)V
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_29} :catch_2a

    return-void

    :catch_2a
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public abstract writeFullEndElement()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeNamespace(Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public writeProcessingInstruction(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeProcessingInstruction(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public writeProcessingInstruction(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->closeStartElement(Z)V

    :cond_c
    iget v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    if-nez v0, :cond_14

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportInvalidContent(I)V

    :cond_14
    :try_start_14
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/sw/XmlWriter;->writePI(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1a} :catch_2b

    if-gez p1, :cond_1d

    return-void

    :cond_1d
    new-instance p2, Ljavax/xml/stream/XMLStreamException;

    const-string v0, "Illegal input: processing instruction content has embedded \'?>\' in it (index "

    const-string v1, ")"

    invoke-static {p1, v0, v1}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw p2

    :catch_2b
    move-exception p1

    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2
.end method

.method public writeRaw(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->closeStartElement(Z)V

    :cond_c
    :try_start_c
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v1}, Lcom/ctc/wstx/sw/XmlWriter;->writeRaw(Ljava/lang/String;II)V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public writeRaw(Ljava/lang/String;II)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->closeStartElement(Z)V

    :cond_c
    :try_start_c
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1, p2, p3}, Lcom/ctc/wstx/sw/XmlWriter;->writeRaw(Ljava/lang/String;II)V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_11} :catch_12

    return-void

    :catch_12
    move-exception p1

    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2
.end method

.method public writeRaw([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->closeStartElement(Z)V

    :cond_c
    :try_start_c
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1, p2, p3}, Lcom/ctc/wstx/sw/XmlWriter;->writeRaw([CII)V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_11} :catch_12

    return-void

    :catch_12
    move-exception p1

    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2
.end method

.method public writeSpace(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeRaw(Ljava/lang/String;)V

    return-void
.end method

.method public writeSpace([CII)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeRaw([CII)V

    return-void
.end method

.method public writeStartDocument()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEncoding:Ljava/lang/String;

    if-nez v0, :cond_8

    const-string v0, "UTF-8"

    iput-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEncoding:Ljava/lang/String;

    :cond_8
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEncoding:Ljava/lang/String;

    const-string v1, "1.0"

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeStartDocument(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public writeStartDocument(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEncoding:Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->writeStartDocument(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public writeStartDocument(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p2, p1, v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->doWriteStartDocument(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public writeStartDocument(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p3, :cond_5

    const-string p3, "yes"

    goto :goto_7

    :cond_5
    const-string p3, "no"

    :goto_7
    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/sw/BaseStreamWriter;->doWriteStartDocument(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public abstract writeStartElement(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeStartElement(Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeStartElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeStartElement(Ljavax/xml/stream/events/StartElement;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method
