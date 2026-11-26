###### Class com.ctc.wstx.sw.BaseNsStreamWriter (com.ctc.wstx.sw.BaseNsStreamWriter)
.class public abstract Lcom/ctc/wstx/sw/BaseNsStreamWriter;
.super Lcom/ctc/wstx/sw/TypedStreamWriter;


# static fields
.field protected static final ERR_NSDECL_WRONG_STATE:Ljava/lang/String; = "Trying to write a namespace declaration when there is no open start element."

.field static final MAX_POOL_SIZE:I = 0x8

.field protected static final sPrefixXml:Ljava/lang/String;

.field protected static final sPrefixXmlns:Ljava/lang/String;


# instance fields
.field protected final mAutomaticNS:Z

.field protected mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

.field protected final mEmptyElementHandler:Lcom/ctc/wstx/api/EmptyElementHandler;

.field protected mOutputElemPool:Lcom/ctc/wstx/sw/SimpleOutputElement;

.field protected mPoolSize:I

.field protected mRootNsContext:Ljavax/xml/namespace/NamespaceContext;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    invoke-static {}, Lcom/ctc/wstx/util/DefaultXmlSymbolTable;->getXmlSymbol()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->sPrefixXml:Ljava/lang/String;

    invoke-static {}, Lcom/ctc/wstx/util/DefaultXmlSymbolTable;->getXmlnsSymbol()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->sPrefixXmlns:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/sw/XmlWriter;Ljava/lang/String;Lcom/ctc/wstx/api/WriterConfig;Z)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Lcom/ctc/wstx/sw/TypedStreamWriter;-><init>(Lcom/ctc/wstx/sw/XmlWriter;Ljava/lang/String;Lcom/ctc/wstx/api/WriterConfig;)V

    invoke-static {}, Lcom/ctc/wstx/sw/SimpleOutputElement;->createRoot()Lcom/ctc/wstx/sw/SimpleOutputElement;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    iput-object p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mOutputElemPool:Lcom/ctc/wstx/sw/SimpleOutputElement;

    const/4 p1, 0x0

    iput p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mPoolSize:I

    iput-boolean p4, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mAutomaticNS:Z

    invoke-virtual {p3}, Lcom/ctc/wstx/api/WriterConfig;->getEmptyElementHandler()Lcom/ctc/wstx/api/EmptyElementHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mEmptyElementHandler:Lcom/ctc/wstx/api/EmptyElementHandler;

    return-void
.end method


# virtual methods
.method public checkStartElement(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v0, :cond_a

    iget-boolean p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->closeStartElement(Z)V

    return-void

    :cond_a
    iget v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_13

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/sw/BaseStreamWriter;->verifyRootElement(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_13
    const/4 v1, 0x3

    if-ne v0, v1, :cond_31

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    if-eqz v0, :cond_2e

    if-eqz p2, :cond_29

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_23

    goto :goto_29

    :cond_23
    const-string v0, ":"

    invoke-static {p2, v0, p1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_29
    :goto_29
    sget-object p2, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_PROLOG_SECOND_ROOT:Ljava/lang/String;

    invoke-static {p2, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfStructure(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2e
    const/4 p1, 0x2

    iput p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    :cond_31
    return-void
.end method

.method public closeStartElement(Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz p1, :cond_d

    :try_start_5
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0}, Lcom/ctc/wstx/sw/XmlWriter;->writeStartTagEmptyEnd()V

    goto :goto_12

    :catch_b
    move-exception p1

    goto :goto_59

    :cond_d
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0}, Lcom/ctc/wstx/sw/XmlWriter;->writeStartTagEnd()V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_12} :catch_b

    :goto_12
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementAndAttributes()I

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    :cond_1c
    if-eqz p1, :cond_58

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {p1}, Lcom/ctc/wstx/sw/SimpleOutputElement;->getParent()Lcom/ctc/wstx/sw/SimpleOutputElement;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0}, Lcom/ctc/wstx/sw/SimpleOutputElement;->isRoot()Z

    move-result v0

    if-eqz v0, :cond_2f

    const/4 v0, 0x3

    iput v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    :cond_2f
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v0, :cond_45

    invoke-virtual {p1}, Lcom/ctc/wstx/sw/SimpleOutputElement;->getLocalName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/ctc/wstx/sw/SimpleOutputElement;->getNamespaceURI()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/ctc/wstx/sw/SimpleOutputElement;->getPrefix()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementEnd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    :cond_45
    iget v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mPoolSize:I

    const/16 v1, 0x8

    if-ge v0, v1, :cond_58

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mOutputElemPool:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/sw/SimpleOutputElement;->addToPool(Lcom/ctc/wstx/sw/SimpleOutputElement;)V

    iput-object p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mOutputElemPool:Lcom/ctc/wstx/sw/SimpleOutputElement;

    iget p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mPoolSize:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mPoolSize:I

    :cond_58
    return-void

    :goto_59
    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public abstract doSetPrefix(Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public final doWriteAttr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckAttrs:Z

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0, p2, p1}, Lcom/ctc/wstx/sw/SimpleOutputElement;->checkAttrWrite(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v0, :cond_10

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/codehaus/stax2/validation/XMLValidator;->validateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    :cond_10
    :try_start_10
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v6

    const/16 p2, 0xc

    if-lt v6, p2, :cond_4a

    iget-object p2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCopyBuffer:[C

    if-nez p2, :cond_26

    iget-object p2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    const/16 v0, 0x200

    invoke-virtual {p2, v0}, Lcom/ctc/wstx/api/WriterConfig;->allocMediumCBuffer(I)[C

    move-result-object p2

    iput-object p2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCopyBuffer:[C

    :cond_26
    move-object v4, p2

    goto :goto_2b

    :catch_28
    move-exception v0

    move-object p1, v0

    goto :goto_60

    :goto_2b
    array-length p2, v4

    if-gt v6, p2, :cond_4a

    const/4 p2, 0x0

    invoke-virtual {p4, p2, v6, v4, p2}, Ljava/lang/String;->getChars(II[CI)V

    if-eqz p3, :cond_43

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p4

    if-lez p4, :cond_43

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    const/4 v5, 0x0

    move-object v3, p1

    move-object v2, p3

    invoke-virtual/range {v1 .. v6}, Lcom/ctc/wstx/sw/XmlWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;[CII)V

    return-void

    :cond_43
    move-object v3, p1

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1, v3, v4, p2, v6}, Lcom/ctc/wstx/sw/XmlWriter;->writeAttribute(Ljava/lang/String;[CII)V

    return-void

    :cond_4a
    move-object v3, p1

    move-object v2, p3

    if-eqz v2, :cond_5a

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_5a

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1, v2, v3, p4}, Lcom/ctc/wstx/sw/XmlWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_5a
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1, v3, p4}, Lcom/ctc/wstx/sw/XmlWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5f
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_5f} :catch_28

    return-void

    :goto_60
    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2
.end method

.method public final doWriteAttr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[CII)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckAttrs:Z

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0, p2, p1}, Lcom/ctc/wstx/sw/SimpleOutputElement;->checkAttrWrite(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v1, :cond_19

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    move v7, p6

    invoke-virtual/range {v1 .. v7}, Lorg/codehaus/stax2/validation/XMLValidator;->validateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[CII)Ljava/lang/String;

    move-object p3, v2

    move-object p2, v4

    goto :goto_1b

    :cond_19
    move-object p2, p3

    move-object p3, p1

    :goto_1b
    if-eqz p2, :cond_2c

    :try_start_1d
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_2c

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual/range {p1 .. p6}, Lcom/ctc/wstx/sw/XmlWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;[CII)V

    return-void

    :catch_29
    move-exception v0

    move-object p1, v0

    goto :goto_32

    :cond_2c
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1, p3, p4, p5, p6}, Lcom/ctc/wstx/sw/XmlWriter;->writeAttribute(Ljava/lang/String;[CII)V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_31} :catch_29

    return-void

    :goto_32
    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2
.end method

.method public doWriteDefaultNs(Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_5

    const/4 v1, 0x0

    goto :goto_9

    :cond_5
    :try_start_5
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_9} :catch_1e

    :goto_9
    const/16 v2, 0xc

    const-string v3, "xmlns"

    if-lt v1, v2, :cond_2c

    :try_start_f
    iget-object v2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCopyBuffer:[C

    if-nez v2, :cond_20

    iget-object v2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    const/16 v4, 0x200

    invoke-virtual {v2, v4}, Lcom/ctc/wstx/api/WriterConfig;->allocMediumCBuffer(I)[C

    move-result-object v2

    iput-object v2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCopyBuffer:[C

    goto :goto_20

    :catch_1e
    move-exception p1

    goto :goto_32

    :cond_20
    :goto_20
    array-length v4, v2

    if-gt v1, v4, :cond_2c

    invoke-virtual {p1, v0, v1, v2, v0}, Ljava/lang/String;->getChars(II[CI)V

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1, v3, v2, v0, v1}, Lcom/ctc/wstx/sw/XmlWriter;->writeAttribute(Ljava/lang/String;[CII)V

    return-void

    :cond_2c
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, v3, p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_31} :catch_1e

    return-void

    :goto_32
    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public doWriteEndTag(Ljavax/xml/namespace/QName;Z)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_f

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    if-eqz v0, :cond_f

    iput-boolean v2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->closeStartElement(Z)V

    :cond_f
    iget v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    const/4 v3, 0x2

    if-eq v0, v3, :cond_19

    const-string v0, "No open start element, when trying to write end element"

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfStructure(Ljava/lang/String;)V

    :cond_19
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0}, Lcom/ctc/wstx/sw/SimpleOutputElement;->getPrefix()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lcom/ctc/wstx/sw/SimpleOutputElement;->getLocalName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/ctc/wstx/sw/SimpleOutputElement;->getNamespaceURI()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/ctc/wstx/sw/SimpleOutputElement;->getParent()Lcom/ctc/wstx/sw/SimpleOutputElement;

    move-result-object v6

    iput-object v6, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    iget v6, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mPoolSize:I

    const/16 v7, 0x8

    if-ge v6, v7, :cond_3f

    iget-object v6, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mOutputElemPool:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0, v6}, Lcom/ctc/wstx/sw/SimpleOutputElement;->addToPool(Lcom/ctc/wstx/sw/SimpleOutputElement;)V

    iput-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mOutputElemPool:Lcom/ctc/wstx/sw/SimpleOutputElement;

    iget v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mPoolSize:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mPoolSize:I

    :cond_3f
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    if-eqz v0, :cond_6a

    if-eqz p1, :cond_6a

    invoke-virtual {p1}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6a

    const-string v0, "Mismatching close element local name, \'"

    const-string v1, "\'; expected \'"

    invoke-static {v0, v4, v1}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfStructure(Ljava/lang/String;)V

    :cond_6a
    iget-boolean p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    const/4 v0, 0x3

    if-eqz p1, :cond_ae

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz p1, :cond_79

    invoke-virtual {p1}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementAndAttributes()I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    :cond_79
    iput-boolean v2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    :try_start_7b
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mEmptyElementHandler:Lcom/ctc/wstx/api/EmptyElementHandler;

    if-eqz p1, :cond_86

    invoke-interface {p1, v3, v4, v5, p2}, Lcom/ctc/wstx/api/EmptyElementHandler;->allowEmptyElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p2

    goto :goto_86

    :catch_84
    move-exception p1

    goto :goto_a8

    :cond_86
    :goto_86
    if-eqz p2, :cond_a2

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeStartTagEmptyEnd()V

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {p1}, Lcom/ctc/wstx/sw/SimpleOutputElement;->isRoot()Z

    move-result p1

    if-eqz p1, :cond_97

    iput v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    :cond_97
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz p1, :cond_c7

    invoke-virtual {p1, v4, v5, v3}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementEnd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    return-void

    :cond_a2
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeStartTagEnd()V
    :try_end_a7
    .catch Ljava/io/IOException; {:try_start_7b .. :try_end_a7} :catch_84

    goto :goto_ae

    :goto_a8
    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2

    :cond_ae
    :goto_ae
    :try_start_ae
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1, v3, v4}, Lcom/ctc/wstx/sw/XmlWriter;->writeEndTag(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_b3
    .catch Ljava/io/IOException; {:try_start_ae .. :try_end_b3} :catch_c8

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {p1}, Lcom/ctc/wstx/sw/SimpleOutputElement;->isRoot()Z

    move-result p1

    if-eqz p1, :cond_bd

    iput v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    :cond_bd
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz p1, :cond_c7

    invoke-virtual {p1, v4, v5, v3}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementEnd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    :cond_c7
    return-void

    :catch_c8
    move-exception p1

    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2
.end method

.method public doWriteNamespace(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v0, 0xc

    if-lt v5, v0, :cond_2c

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCopyBuffer:[C

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    const/16 v1, 0x200

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/api/WriterConfig;->allocMediumCBuffer(I)[C

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCopyBuffer:[C

    :cond_16
    move-object v3, v0

    goto :goto_1b

    :catch_18
    move-exception v0

    move-object p1, v0

    goto :goto_35

    :goto_1b
    array-length v0, v3

    if-gt v5, v0, :cond_2c

    const/4 v0, 0x0

    invoke-virtual {p2, v0, v5, v3, v0}, Ljava/lang/String;->getChars(II[CI)V

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    const-string v1, "xmlns"

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/sw/XmlWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;[CII)V

    return-void

    :cond_2c
    move-object v2, p1

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    const-string v0, "xmlns"

    invoke-virtual {p1, v0, v2, p2}, Lcom/ctc/wstx/sw/XmlWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_34
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_34} :catch_18

    return-void

    :goto_35
    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2
.end method

.method public final doWriteStartTag(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    :try_start_5
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeStartTagStart(Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_a} :catch_b

    return-void

    :catch_b
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public final doWriteStartTag(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz p1, :cond_15

    :try_start_7
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_15

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/sw/XmlWriter;->writeStartTagStart(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_13
    move-exception p1

    goto :goto_1b

    :cond_15
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/sw/XmlWriter;->writeStartTagStart(Ljava/lang/String;)V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_1a} :catch_13

    return-void

    :goto_1b
    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2
.end method

.method public getCurrentElementName()Ljavax/xml/namespace/QName;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0}, Lcom/ctc/wstx/sw/SimpleOutputElement;->getName()Ljavax/xml/namespace/QName;

    move-result-object v0

    return-object v0
.end method

.method public getNamespaceContext()Ljavax/xml/namespace/NamespaceContext;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    return-object v0
.end method

.method public getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/OutputElementBase;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getPrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/OutputElementBase;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getTopElementDesc()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0}, Lcom/ctc/wstx/sw/SimpleOutputElement;->getNameDesc()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public abstract setDefaultNamespace(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public setNamespaceContext(Ljavax/xml/namespace/NamespaceContext;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_a

    const-string v0, "Called setNamespaceContext() after having already output root element."

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;)V

    :cond_a
    iput-object p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/SimpleOutputElement;->setRootNsContext(Ljavax/xml/namespace/NamespaceContext;)V

    return-void
.end method

.method public setPrefix(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p1, :cond_6c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->setDefaultNamespace(Ljava/lang/String;)V

    return-void

    :cond_c
    if-eqz p2, :cond_64

    sget-object v0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->sPrefixXml:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "http://www.w3.org/XML/1998/namespace"

    if-eqz v0, :cond_24

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_51

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NS_REDECL_XML:Ljava/lang/String;

    invoke-static {v0, p2}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_51

    :cond_24
    sget-object v0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->sPrefixXmlns:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "http://www.w3.org/2000/xmlns/"

    if-eqz v0, :cond_3a

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_51

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NS_REDECL_XMLNS:Ljava/lang/String;

    invoke-static {v0, p2}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_51

    :cond_3a
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NS_REDECL_XML_URI:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_51

    :cond_46
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_51

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NS_REDECL_XMLNS_URI:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_51
    :goto_51
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mXml11:Z

    if-nez v0, :cond_60

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_60

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NS_EMPTY:Ljava/lang/String;

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;)V

    :cond_60
    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doSetPrefix(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_64
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Can not pass null \'uri\' value"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6c
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Can not pass null \'prefix\' value"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public writeAttribute(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-nez v0, :cond_d

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    if-eqz v0, :cond_d

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_ATTR_NO_ELEM:Ljava/lang/String;

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfStructure(Ljava/lang/String;)V

    :cond_d
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0, p2}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteAttr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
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

.method public abstract writeDefaultNamespace(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public writeEmptyElement(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->checkStartElement(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v0, :cond_d

    const-string v1, ""

    invoke-virtual {v0, p1, v1, v1}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mOutputElemPool:Lcom/ctc/wstx/sw/SimpleOutputElement;

    if-eqz v1, :cond_24

    iget-object v2, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v1, v2, p1}, Lcom/ctc/wstx/sw/SimpleOutputElement;->reuseAsChild(Lcom/ctc/wstx/sw/SimpleOutputElement;Ljava/lang/String;)Lcom/ctc/wstx/sw/SimpleOutputElement;

    move-result-object v2

    iput-object v2, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mOutputElemPool:Lcom/ctc/wstx/sw/SimpleOutputElement;

    iget v2, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mPoolSize:I

    sub-int/2addr v2, v0

    iput v2, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mPoolSize:I

    iput-object v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    goto :goto_2c

    :cond_24
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/SimpleOutputElement;->createChild(Ljava/lang/String;)Lcom/ctc/wstx/sw/SimpleOutputElement;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    :goto_2c
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteStartTag(Ljava/lang/String;)V

    return-void
.end method

.method public writeEmptyElement(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p2, p1}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->writeStartOrEmpty(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    return-void
.end method

.method public writeEmptyElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->writeStartOrEmpty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    return-void
.end method

.method public writeEndElement()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    iget-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCfgAutomaticEmptyElems:Z

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteEndTag(Ljavax/xml/namespace/QName;Z)V

    return-void
.end method

.method public writeEndElement(Ljavax/xml/namespace/QName;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    if-eqz v0, :cond_5

    goto :goto_6

    :cond_5
    const/4 p1, 0x0

    :goto_6
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCfgAutomaticEmptyElems:Z

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteEndTag(Ljavax/xml/namespace/QName;Z)V

    return-void
.end method

.method public writeFullEndElement()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteEndTag(Ljavax/xml/namespace/QName;Z)V

    return-void
.end method

.method public abstract writeNamespace(Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public writeStartElement(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->checkStartElement(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v0, :cond_d

    const-string v1, ""

    invoke-virtual {v0, p1, v1, v1}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mOutputElemPool:Lcom/ctc/wstx/sw/SimpleOutputElement;

    if-eqz v0, :cond_25

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/sw/SimpleOutputElement;->reuseAsChild(Lcom/ctc/wstx/sw/SimpleOutputElement;Ljava/lang/String;)Lcom/ctc/wstx/sw/SimpleOutputElement;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mOutputElemPool:Lcom/ctc/wstx/sw/SimpleOutputElement;

    iget v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mPoolSize:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mPoolSize:I

    iput-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    goto :goto_2d

    :cond_25
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/SimpleOutputElement;->createChild(Ljava/lang/String;)Lcom/ctc/wstx/sw/SimpleOutputElement;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    :goto_2d
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteStartTag(Ljava/lang/String;)V

    return-void
.end method

.method public writeStartElement(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p2, p1}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->writeStartOrEmpty(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    return-void
.end method

.method public writeStartElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->writeStartOrEmpty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    return-void
.end method

.method public abstract writeStartElement(Ljavax/xml/stream/events/StartElement;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeStartOrEmpty(Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeStartOrEmpty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-nez v0, :cond_9

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_ATTR_NO_ELEM:Ljava/lang/String;

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;)V

    :cond_9
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckAttrs:Z

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0, p2, p3}, Lcom/ctc/wstx/sw/SimpleOutputElement;->checkAttrWrite(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    :try_start_12
    iget-object v6, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-nez v6, :cond_2e

    if-eqz p1, :cond_28

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_1f

    goto :goto_28

    :cond_1f
    iget-object p2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p2, p1, p3, p4}, Lcom/ctc/wstx/sw/XmlWriter;->writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void

    :catch_25
    move-exception v0

    move-object p1, v0

    goto :goto_3c

    :cond_28
    :goto_28
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1, p3, p4}, Lcom/ctc/wstx/sw/XmlWriter;->writeTypedAttribute(Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void

    :cond_2e
    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->getCopyBuffer()[C

    move-result-object v7

    move-object v2, p1

    move-object v4, p2

    move-object v3, p3

    move-object v5, p4

    invoke-virtual/range {v1 .. v7}, Lcom/ctc/wstx/sw/XmlWriter;->writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;Lorg/codehaus/stax2/validation/XMLValidator;[C)V
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_3b} :catch_25

    return-void

    :goto_3c
    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2
.end method
