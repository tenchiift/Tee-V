###### Class com.ctc.wstx.sax.WstxSAXParser (com.ctc.wstx.sax.WstxSAXParser)
.class public Lcom/ctc/wstx/sax/WstxSAXParser;
.super Ljavax/xml/parsers/SAXParser;

# interfaces
.implements Lorg/xml/sax/Parser;
.implements Lorg/xml/sax/XMLReader;
.implements Lorg/xml/sax/ext/Attributes2;
.implements Lorg/xml/sax/ext/Locator2;
.implements Lcom/ctc/wstx/dtd/DTDEventListener;


# static fields
.field static final FEAT_DEFAULT_NS_PREFIXES:Z


# instance fields
.field protected mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

.field protected mAttrCount:I

.field protected final mConfig:Lcom/ctc/wstx/api/ReaderConfig;

.field protected mContentHandler:Lorg/xml/sax/ContentHandler;

.field protected mDTDHandler:Lorg/xml/sax/DTDHandler;

.field protected mDeclHandler:Lorg/xml/sax/ext/DeclHandler;

.field protected mElemStack:Lcom/ctc/wstx/sr/InputElementStack;

.field protected mEncoding:Ljava/lang/String;

.field protected mEntityResolver:Lorg/xml/sax/EntityResolver;

.field protected mErrorHandler:Lorg/xml/sax/ErrorHandler;

.field protected mFeatNsPrefixes:Z

.field protected mLexicalHandler:Lorg/xml/sax/ext/LexicalHandler;

.field protected mNsCount:I

.field protected mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

.field protected mStandalone:Z

.field protected final mStaxFactory:Lcom/ctc/wstx/stax/WstxInputFactory;

.field protected mXmlVersion:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lcom/ctc/wstx/stax/WstxInputFactory;

    invoke-direct {v0}, Lcom/ctc/wstx/stax/WstxInputFactory;-><init>()V

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/sax/WstxSAXParser;-><init>(Lcom/ctc/wstx/stax/WstxInputFactory;Z)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/stax/WstxInputFactory;Z)V
    .registers 4

    invoke-direct {p0}, Ljavax/xml/parsers/SAXParser;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mNsCount:I

    iput-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mStaxFactory:Lcom/ctc/wstx/stax/WstxInputFactory;

    iput-boolean p2, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mFeatNsPrefixes:Z

    invoke-virtual {p1}, Lcom/ctc/wstx/stax/WstxInputFactory;->createPrivateConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/api/ReaderConfig;->doSupportDTDs(Z)V

    new-instance p2, Lcom/ctc/wstx/sax/WstxSAXParser$ResolverProxy;

    invoke-direct {p2, p0}, Lcom/ctc/wstx/sax/WstxSAXParser$ResolverProxy;-><init>(Lcom/ctc/wstx/sax/WstxSAXParser;)V

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/api/ReaderConfig;->setDtdResolver(Ljavax/xml/stream/XMLResolver;)V

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/api/ReaderConfig;->setEntityResolver(Ljavax/xml/stream/XMLResolver;)V

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/api/ReaderConfig;->setDTDEventListener(Lcom/ctc/wstx/dtd/DTDEventListener;)V

    return-void
.end method

.method private final fireAuxEvent(IZ)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x3

    if-eq p1, v0, :cond_cc

    const/16 v0, 0x9

    if-eq p1, v0, :cond_8f

    const/4 v0, 0x5

    if-eq p1, v0, :cond_87

    const/4 v0, 0x6

    if-eq p1, v0, :cond_7d

    const/16 v0, 0xb

    if-eq p1, v0, :cond_51

    const/16 v0, 0xc

    if-eq p1, v0, :cond_35

    const/16 v0, 0x8

    if-ne p1, v0, :cond_29

    if-eqz p2, :cond_1e

    const-string p2, "tree"

    goto :goto_20

    :cond_1e
    const-string p2, "prolog"

    :goto_20
    const-string v0, "Unexpected end-of-input in "

    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/ctc/wstx/sax/WstxSAXParser;->throwSaxException(Ljava/lang/String;)V

    :cond_29
    new-instance p2, Ljava/lang/RuntimeException;

    const-string v0, "Internal error: unexpected type, "

    invoke-static {p1, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_35
    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mLexicalHandler:Lorg/xml/sax/ext/LexicalHandler;

    if-eqz p1, :cond_49

    invoke-interface {p1}, Lorg/xml/sax/ext/LexicalHandler;->startCDATA()V

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    iget-object p2, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mContentHandler:Lorg/xml/sax/ContentHandler;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/sr/BasicStreamReader;->fireSaxCharacterEvents(Lorg/xml/sax/ContentHandler;)V

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mLexicalHandler:Lorg/xml/sax/ext/LexicalHandler;

    invoke-interface {p1}, Lorg/xml/sax/ext/LexicalHandler;->endCDATA()V

    return-void

    :cond_49
    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    iget-object p2, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mContentHandler:Lorg/xml/sax/ContentHandler;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/sr/BasicStreamReader;->fireSaxCharacterEvents(Lorg/xml/sax/ContentHandler;)V

    return-void

    :cond_51
    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mLexicalHandler:Lorg/xml/sax/ext/LexicalHandler;

    if-eqz p1, :cond_cb

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->getDTDRootName()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    invoke-virtual {p2}, Lcom/ctc/wstx/sr/BasicStreamReader;->getDTDSystemId()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->getDTDPublicId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mLexicalHandler:Lorg/xml/sax/ext/LexicalHandler;

    invoke-interface {v1, p1, v0, p2}, Lorg/xml/sax/ext/LexicalHandler;->startDTD(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :try_start_6c
    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->getDTDInfo()Lorg/codehaus/stax2/DTDInfo;
    :try_end_71
    .catch Lcom/ctc/wstx/sax/WrappedSaxException; {:try_start_6c .. :try_end_71} :catch_77

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mLexicalHandler:Lorg/xml/sax/ext/LexicalHandler;

    invoke-interface {p1}, Lorg/xml/sax/ext/LexicalHandler;->endDTD()V

    return-void

    :catch_77
    move-exception p1

    invoke-virtual {p1}, Lcom/ctc/wstx/sax/WrappedSaxException;->getSaxException()Lorg/xml/sax/SAXException;

    move-result-object p1

    throw p1

    :cond_7d
    if-eqz p2, :cond_cb

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    iget-object p2, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mContentHandler:Lorg/xml/sax/ContentHandler;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/sr/BasicStreamReader;->fireSaxSpaceEvents(Lorg/xml/sax/ContentHandler;)V

    return-void

    :cond_87
    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    iget-object p2, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mLexicalHandler:Lorg/xml/sax/ext/LexicalHandler;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/sr/BasicStreamReader;->fireSaxCommentEvent(Lorg/xml/sax/ext/LexicalHandler;)V

    return-void

    :cond_8f
    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mLexicalHandler:Lorg/xml/sax/ext/LexicalHandler;

    if-eqz p1, :cond_be

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->getText()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mLexicalHandler:Lorg/xml/sax/ext/LexicalHandler;

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->getLocalName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Lorg/xml/sax/ext/LexicalHandler;->startEntity(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mContentHandler:Lorg/xml/sax/ContentHandler;

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-interface {p2, v0, v1, p1}, Lorg/xml/sax/ContentHandler;->characters([CII)V

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mLexicalHandler:Lorg/xml/sax/ext/LexicalHandler;

    iget-object p2, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    invoke-virtual {p2}, Lcom/ctc/wstx/sr/BasicStreamReader;->getLocalName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/xml/sax/ext/LexicalHandler;->endEntity(Ljava/lang/String;)V

    return-void

    :cond_be
    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mContentHandler:Lorg/xml/sax/ContentHandler;

    if-eqz p1, :cond_cb

    iget-object p2, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    invoke-virtual {p2}, Lcom/ctc/wstx/sr/BasicStreamReader;->getLocalName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/xml/sax/ContentHandler;->skippedEntity(Ljava/lang/String;)V

    :cond_cb
    return-void

    :cond_cc
    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    iget-object p2, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mContentHandler:Lorg/xml/sax/ContentHandler;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/sr/BasicStreamReader;->fireSaxPIEvent(Lorg/xml/sax/ContentHandler;)V

    return-void
.end method

.method private final fireEvents()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/api/ReaderConfig;->doParseLazily(Z)V

    :goto_6
    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->next()I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_13

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/sax/WstxSAXParser;->fireAuxEvent(IZ)V

    goto :goto_6

    :cond_13
    invoke-direct {p0}, Lcom/ctc/wstx/sax/WstxSAXParser;->fireStartTag()V

    const/4 v0, 0x1

    :cond_17
    :goto_17
    iget-object v3, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    invoke-virtual {v3}, Lcom/ctc/wstx/sr/BasicStreamReader;->next()I

    move-result v3

    if-ne v3, v2, :cond_25

    invoke-direct {p0}, Lcom/ctc/wstx/sax/WstxSAXParser;->fireStartTag()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    :cond_25
    const/4 v4, 0x2

    if-ne v3, v4, :cond_46

    iget-object v3, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    iget-object v4, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mContentHandler:Lorg/xml/sax/ContentHandler;

    invoke-virtual {v3, v4}, Lcom/ctc/wstx/sr/BasicStreamReader;->fireSaxEndElement(Lorg/xml/sax/ContentHandler;)V

    add-int/lit8 v0, v0, -0x1

    if-ge v0, v2, :cond_17

    :goto_33
    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->next()I

    move-result v0

    const/16 v2, 0x8

    if-ne v0, v2, :cond_3e

    return-void

    :cond_3e
    const/4 v2, 0x6

    if-ne v0, v2, :cond_42

    goto :goto_33

    :cond_42
    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/sax/WstxSAXParser;->fireAuxEvent(IZ)V

    goto :goto_33

    :cond_46
    const/4 v4, 0x4

    if-ne v3, v4, :cond_51

    iget-object v3, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    iget-object v4, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mContentHandler:Lorg/xml/sax/ContentHandler;

    invoke-virtual {v3, v4}, Lcom/ctc/wstx/sr/BasicStreamReader;->fireSaxCharacterEvents(Lorg/xml/sax/ContentHandler;)V

    goto :goto_17

    :cond_51
    invoke-direct {p0, v3, v2}, Lcom/ctc/wstx/sax/WstxSAXParser;->fireAuxEvent(IZ)V

    goto :goto_17
.end method

.method private final fireStartTag()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/AttributeCollector;->getCount()I

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mAttrCount:I

    iget-boolean v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mFeatNsPrefixes:Z

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mElemStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->getCurrentNsCount()I

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mNsCount:I

    :cond_14
    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    iget-object v1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mContentHandler:Lorg/xml/sax/ContentHandler;

    invoke-virtual {v0, v1, p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->fireSaxStartElement(Lorg/xml/sax/ContentHandler;Lorg/xml/sax/Attributes;)V

    return-void
.end method

.method private throwNoSuchAttribute(I)V
    .registers 5

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "No attribute with index "

    const-string v2, " (have "

    invoke-static {p1, v1, v2}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mAttrCount:I

    iget v2, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mNsCount:I

    add-int/2addr v1, v2

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " attributes)"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private throwSaxException(Ljava/lang/Exception;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    instance-of v0, p1, Lorg/xml/sax/SAXParseException;

    if-eqz v0, :cond_7

    check-cast p1, Lorg/xml/sax/SAXParseException;

    goto :goto_14

    :cond_7
    new-instance v0, Lorg/xml/sax/SAXParseException;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0, p1}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;Ljava/lang/Exception;)V

    invoke-static {v0, p1}, Lcom/ctc/wstx/util/ExceptionUtil;->setInitCause(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    move-object p1, v0

    :goto_14
    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mErrorHandler:Lorg/xml/sax/ErrorHandler;

    if-eqz v0, :cond_1b

    invoke-interface {v0, p1}, Lorg/xml/sax/ErrorHandler;->fatalError(Lorg/xml/sax/SAXParseException;)V

    :cond_1b
    throw p1
.end method

.method private throwSaxException(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    new-instance v0, Lorg/xml/sax/SAXParseException;

    invoke-direct {v0, p1, p0}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;)V

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mErrorHandler:Lorg/xml/sax/ErrorHandler;

    if-eqz p1, :cond_c

    invoke-interface {p1, v0}, Lorg/xml/sax/ErrorHandler;->fatalError(Lorg/xml/sax/SAXParseException;)V

    :cond_c
    throw v0
.end method


# virtual methods
.method public attributeDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mDeclHandler:Lorg/xml/sax/ext/DeclHandler;

    if-eqz v0, :cond_15

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    :try_start_9
    invoke-interface/range {v0 .. v5}, Lorg/xml/sax/ext/DeclHandler;->attributeDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_c
    .catch Lorg/xml/sax/SAXException; {:try_start_9 .. :try_end_c} :catch_d

    return-void

    :catch_d
    move-exception v0

    move-object p1, v0

    new-instance p2, Lcom/ctc/wstx/sax/WrappedSaxException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/sax/WrappedSaxException;-><init>(Lorg/xml/sax/SAXException;)V

    throw p2

    :cond_15
    return-void
.end method

.method public dtdComment([CII)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mLexicalHandler:Lorg/xml/sax/ext/LexicalHandler;

    if-eqz v0, :cond_f

    :try_start_4
    invoke-interface {v0, p1, p2, p3}, Lorg/xml/sax/ext/LexicalHandler;->comment([CII)V
    :try_end_7
    .catch Lorg/xml/sax/SAXException; {:try_start_4 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception p1

    new-instance p2, Lcom/ctc/wstx/sax/WrappedSaxException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/sax/WrappedSaxException;-><init>(Lorg/xml/sax/SAXException;)V

    throw p2

    :cond_f
    return-void
.end method

.method public dtdElementDecl(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mDeclHandler:Lorg/xml/sax/ext/DeclHandler;

    if-eqz v0, :cond_f

    :try_start_4
    invoke-interface {v0, p1, p2}, Lorg/xml/sax/ext/DeclHandler;->elementDecl(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catch Lorg/xml/sax/SAXException; {:try_start_4 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception p1

    new-instance p2, Lcom/ctc/wstx/sax/WrappedSaxException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/sax/WrappedSaxException;-><init>(Lorg/xml/sax/SAXException;)V

    throw p2

    :cond_f
    return-void
.end method

.method public dtdExternalEntityDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mDeclHandler:Lorg/xml/sax/ext/DeclHandler;

    if-eqz v0, :cond_f

    :try_start_4
    invoke-interface {v0, p1, p2, p3}, Lorg/xml/sax/ext/DeclHandler;->externalEntityDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catch Lorg/xml/sax/SAXException; {:try_start_4 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception p1

    new-instance p2, Lcom/ctc/wstx/sax/WrappedSaxException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/sax/WrappedSaxException;-><init>(Lorg/xml/sax/SAXException;)V

    throw p2

    :cond_f
    return-void
.end method

.method public dtdInternalEntityDecl(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mDeclHandler:Lorg/xml/sax/ext/DeclHandler;

    if-eqz v0, :cond_f

    :try_start_4
    invoke-interface {v0, p1, p2}, Lorg/xml/sax/ext/DeclHandler;->internalEntityDecl(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catch Lorg/xml/sax/SAXException; {:try_start_4 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception p1

    new-instance p2, Lcom/ctc/wstx/sax/WrappedSaxException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/sax/WrappedSaxException;-><init>(Lorg/xml/sax/SAXException;)V

    throw p2

    :cond_f
    return-void
.end method

.method public dtdNotationDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mDTDHandler:Lorg/xml/sax/DTDHandler;

    if-eqz v0, :cond_2b

    if-eqz p3, :cond_1e

    const/16 v0, 0x3a

    invoke-virtual {p3, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_1e

    :try_start_e
    invoke-static {p3, p4}, Lcom/ctc/wstx/util/URLUtil;->urlFromSystemId(Ljava/lang/String;Ljava/net/URL;)Ljava/net/URL;

    move-result-object p3

    invoke-virtual {p3}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object p3
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_16} :catch_17

    goto :goto_1e

    :catch_17
    move-exception p1

    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2

    :cond_1e
    :goto_1e
    :try_start_1e
    iget-object p4, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mDTDHandler:Lorg/xml/sax/DTDHandler;

    invoke-interface {p4, p1, p2, p3}, Lorg/xml/sax/DTDHandler;->notationDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_23
    .catch Lorg/xml/sax/SAXException; {:try_start_1e .. :try_end_23} :catch_24

    return-void

    :catch_24
    move-exception p1

    new-instance p2, Lcom/ctc/wstx/sax/WrappedSaxException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/sax/WrappedSaxException;-><init>(Lorg/xml/sax/SAXException;)V

    throw p2

    :cond_2b
    return-void
.end method

.method public dtdProcessingInstruction(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mContentHandler:Lorg/xml/sax/ContentHandler;

    if-eqz v0, :cond_f

    :try_start_4
    invoke-interface {v0, p1, p2}, Lorg/xml/sax/ContentHandler;->processingInstruction(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catch Lorg/xml/sax/SAXException; {:try_start_4 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception p1

    new-instance p2, Lcom/ctc/wstx/sax/WrappedSaxException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/sax/WrappedSaxException;-><init>(Lorg/xml/sax/SAXException;)V

    throw p2

    :cond_f
    return-void
.end method

.method public dtdReportComments()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mLexicalHandler:Lorg/xml/sax/ext/LexicalHandler;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public dtdSkippedEntity(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mContentHandler:Lorg/xml/sax/ContentHandler;

    if-eqz v0, :cond_f

    :try_start_4
    invoke-interface {v0, p1}, Lorg/xml/sax/ContentHandler;->skippedEntity(Ljava/lang/String;)V
    :try_end_7
    .catch Lorg/xml/sax/SAXException; {:try_start_4 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/sax/WrappedSaxException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/sax/WrappedSaxException;-><init>(Lorg/xml/sax/SAXException;)V

    throw v0

    :cond_f
    return-void
.end method

.method public dtdUnparsedEntityDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mDTDHandler:Lorg/xml/sax/DTDHandler;

    if-eqz v0, :cond_29

    const/16 v0, 0x3a

    invoke-virtual {p3, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_1c

    :try_start_c
    invoke-static {p3, p5}, Lcom/ctc/wstx/util/URLUtil;->urlFromSystemId(Ljava/lang/String;Ljava/net/URL;)Ljava/net/URL;

    move-result-object p3

    invoke-virtual {p3}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object p3
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_14} :catch_15

    goto :goto_1c

    :catch_15
    move-exception p1

    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2

    :cond_1c
    :goto_1c
    :try_start_1c
    iget-object p5, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mDTDHandler:Lorg/xml/sax/DTDHandler;

    invoke-interface {p5, p1, p2, p3, p4}, Lorg/xml/sax/DTDHandler;->unparsedEntityDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_21
    .catch Lorg/xml/sax/SAXException; {:try_start_1c .. :try_end_21} :catch_22

    return-void

    :catch_22
    move-exception p1

    new-instance p2, Lcom/ctc/wstx/sax/WrappedSaxException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/sax/WrappedSaxException;-><init>(Lorg/xml/sax/SAXException;)V

    throw p2

    :cond_29
    return-void
.end method

.method public getColumnNumber()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    invoke-interface {v0}, Ljavax/xml/stream/Location;->getColumnNumber()I

    move-result v0

    return v0

    :cond_d
    const/4 v0, -0x1

    return v0
.end method

.method public getContentHandler()Lorg/xml/sax/ContentHandler;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mContentHandler:Lorg/xml/sax/ContentHandler;

    return-object v0
.end method

.method public getDTDHandler()Lorg/xml/sax/DTDHandler;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mDTDHandler:Lorg/xml/sax/DTDHandler;

    return-object v0
.end method

.method public getEncoding()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mEncoding:Ljava/lang/String;

    return-object v0
.end method

.method public getEntityResolver()Lorg/xml/sax/EntityResolver;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mEntityResolver:Lorg/xml/sax/EntityResolver;

    return-object v0
.end method

.method public getErrorHandler()Lorg/xml/sax/ErrorHandler;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mErrorHandler:Lorg/xml/sax/ErrorHandler;

    return-object v0
.end method

.method public getFeature(Ljava/lang/String;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;
        }
    .end annotation

    invoke-static {p1}, Lcom/ctc/wstx/sax/SAXFeature;->findByUri(Ljava/lang/String;)Lcom/ctc/wstx/sax/SAXFeature;

    move-result-object v0

    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->EXTERNAL_GENERAL_ENTITIES:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_f

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->willSupportExternalEntities()Z

    move-result p1

    return p1

    :cond_f
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->EXTERNAL_PARAMETER_ENTITIES:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_1a

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->willSupportExternalEntities()Z

    move-result p1

    return p1

    :cond_1a
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->IS_STANDALONE:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_21

    iget-boolean p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mStandalone:Z

    return p1

    :cond_21
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->LEXICAL_HANDLER_PARAMETER_ENTITIES:Lcom/ctc/wstx/sax/SAXFeature;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_27

    return v2

    :cond_27
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->NAMESPACES:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_32

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->willSupportNamespaces()Z

    move-result p1

    return p1

    :cond_32
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->NAMESPACE_PREFIXES:Lcom/ctc/wstx/sax/SAXFeature;

    const/4 v3, 0x1

    if-ne v0, v1, :cond_3f

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->willSupportNamespaces()Z

    move-result p1

    xor-int/2addr p1, v3

    return p1

    :cond_3f
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->RESOLVE_DTD_URIS:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_44

    return v2

    :cond_44
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->STRING_INTERNING:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_49

    return v3

    :cond_49
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->UNICODE_NORMALIZATION_CHECKING:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_4e

    return v2

    :cond_4e
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->USE_ATTRIBUTES2:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_53

    return v3

    :cond_53
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->USE_LOCATOR2:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_58

    return v3

    :cond_58
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->USE_ENTITY_RESOLVER2:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_5d

    return v3

    :cond_5d
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->VALIDATION:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_68

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->willValidateWithDTD()Z

    move-result p1

    return p1

    :cond_68
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->XMLNS_URIS:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_6d

    return v3

    :cond_6d
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->XML_1_1:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_72

    return v3

    :cond_72
    new-instance v0, Lorg/xml/sax/SAXNotRecognizedException;

    const-string v1, "Feature \'"

    const-string v2, "\' not recognized"

    invoke-static {v1, p1, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/xml/sax/SAXNotRecognizedException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getIndex(Ljava/lang/String;)I
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mElemStack:Lcom/ctc/wstx/sr/InputElementStack;

    if-nez v0, :cond_6

    const/4 p1, -0x1

    return p1

    :cond_6
    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/sr/InputElementStack;->findAttributeIndex(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public getIndex(Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mElemStack:Lcom/ctc/wstx/sr/InputElementStack;

    if-nez v0, :cond_6

    const/4 p1, -0x1

    return p1

    :cond_6
    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/sr/InputElementStack;->findAttributeIndex(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public getLength()I
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mAttrCount:I

    iget v1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mNsCount:I

    add-int/2addr v0, v1

    return v0
.end method

.method public getLineNumber()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    invoke-interface {v0}, Ljavax/xml/stream/Location;->getLineNumber()I

    move-result v0

    return v0

    :cond_d
    const/4 v0, -0x1

    return v0
.end method

.method public getLocalName(I)Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mAttrCount:I

    const/4 v1, 0x0

    if-ge p1, v0, :cond_f

    if-gez p1, :cond_8

    return-object v1

    :cond_8
    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getLocalName(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_f
    sub-int/2addr p1, v0

    iget v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mNsCount:I

    if-ge p1, v0, :cond_27

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mElemStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/InputElementStack;->getLocalNsPrefix(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_24

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_23

    goto :goto_24

    :cond_23
    return-object p1

    :cond_24
    :goto_24
    const-string p1, "xmlns"

    return-object p1

    :cond_27
    return-object v1
.end method

.method public final getParser()Lorg/xml/sax/Parser;
    .registers 1

    return-object p0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;,
            Lorg/xml/sax/SAXNotSupportedException;
        }
    .end annotation

    invoke-static {p1}, Lcom/ctc/wstx/sax/SAXProperty;->findByUri(Ljava/lang/String;)Lcom/ctc/wstx/sax/SAXProperty;

    move-result-object v0

    sget-object v1, Lcom/ctc/wstx/sax/SAXProperty;->DECLARATION_HANDLER:Lcom/ctc/wstx/sax/SAXProperty;

    if-ne v0, v1, :cond_b

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mDeclHandler:Lorg/xml/sax/ext/DeclHandler;

    return-object p1

    :cond_b
    sget-object v1, Lcom/ctc/wstx/sax/SAXProperty;->DOCUMENT_XML_VERSION:Lcom/ctc/wstx/sax/SAXProperty;

    if-ne v0, v1, :cond_12

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mXmlVersion:Ljava/lang/String;

    return-object p1

    :cond_12
    sget-object v1, Lcom/ctc/wstx/sax/SAXProperty;->DOM_NODE:Lcom/ctc/wstx/sax/SAXProperty;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_18

    return-object v2

    :cond_18
    sget-object v1, Lcom/ctc/wstx/sax/SAXProperty;->LEXICAL_HANDLER:Lcom/ctc/wstx/sax/SAXProperty;

    if-ne v0, v1, :cond_1f

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mLexicalHandler:Lorg/xml/sax/ext/LexicalHandler;

    return-object p1

    :cond_1f
    sget-object v1, Lcom/ctc/wstx/sax/SAXProperty;->XML_STRING:Lcom/ctc/wstx/sax/SAXProperty;

    if-ne v0, v1, :cond_24

    return-object v2

    :cond_24
    new-instance v0, Lorg/xml/sax/SAXNotRecognizedException;

    const-string v1, "Property \'"

    const-string v2, "\' not recognized"

    invoke-static {v1, p1, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/xml/sax/SAXNotRecognizedException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getPublicId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    invoke-interface {v0}, Ljavax/xml/stream/Location;->getPublicId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const/4 v0, 0x0

    return-object v0
.end method

.method public getQName(I)Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mAttrCount:I

    const/4 v1, 0x0

    if-ge p1, v0, :cond_24

    if-gez p1, :cond_8

    return-object v1

    :cond_8
    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getPrefix(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getLocalName(I)Ljava/lang/String;

    move-result-object p1

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1d

    goto :goto_23

    :cond_1d
    const-string v1, ":"

    invoke-static {v0, v1, p1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_23
    :goto_23
    return-object p1

    :cond_24
    sub-int/2addr p1, v0

    iget v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mNsCount:I

    if-ge p1, v0, :cond_42

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mElemStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/InputElementStack;->getLocalNsPrefix(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3f

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_38

    goto :goto_3f

    :cond_38
    const-string v0, "xmlns:"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3f
    :goto_3f
    const-string p1, "xmlns"

    return-object p1

    :cond_42
    return-object v1
.end method

.method public final getStaxConfig()Lcom/ctc/wstx/api/ReaderConfig;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    return-object v0
.end method

.method public getSystemId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    invoke-interface {v0}, Ljavax/xml/stream/Location;->getSystemId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const/4 v0, 0x0

    return-object v0
.end method

.method public getType(I)Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mAttrCount:I

    const/4 v1, 0x0

    if-ge p1, v0, :cond_15

    if-gez p1, :cond_8

    return-object v1

    :cond_8
    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mElemStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/InputElementStack;->getAttributeType(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "ENUMERATED"

    if-ne p1, v0, :cond_14

    const-string p1, "NMTOKEN"

    :cond_14
    return-object p1

    :cond_15
    sub-int/2addr p1, v0

    iget v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mNsCount:I

    if-ge p1, v0, :cond_1d

    const-string p1, "CDATA"

    return-object p1

    :cond_1d
    return-object v1
.end method

.method public getType(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sax/WstxSAXParser;->getIndex(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sax/WstxSAXParser;->getType(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getType(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/sax/WstxSAXParser;->getIndex(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sax/WstxSAXParser;->getType(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getURI(I)Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mAttrCount:I

    const/4 v1, 0x0

    if-ge p1, v0, :cond_13

    if-gez p1, :cond_8

    return-object v1

    :cond_8
    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getURI(I)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_12

    const-string p1, ""

    :cond_12
    return-object p1

    :cond_13
    sub-int/2addr p1, v0

    iget v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mNsCount:I

    if-ge p1, v0, :cond_1b

    const-string p1, "http://www.w3.org/2000/xmlns/"

    return-object p1

    :cond_1b
    return-object v1
.end method

.method public getValue(I)Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mAttrCount:I

    const/4 v1, 0x0

    if-ge p1, v0, :cond_f

    if-gez p1, :cond_8

    return-object v1

    :cond_8
    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_f
    sub-int/2addr p1, v0

    iget v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mNsCount:I

    if-ge p1, v0, :cond_1f

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mElemStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/InputElementStack;->getLocalNsURI(I)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1e

    const-string p1, ""

    :cond_1e
    return-object p1

    :cond_1f
    return-object v1
.end method

.method public getValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sax/WstxSAXParser;->getIndex(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sax/WstxSAXParser;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/sax/WstxSAXParser;->getIndex(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sax/WstxSAXParser;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getXMLReader()Lorg/xml/sax/XMLReader;
    .registers 1

    return-object p0
.end method

.method public getXMLVersion()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mXmlVersion:Ljava/lang/String;

    return-object v0
.end method

.method public isDeclared(I)Z
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mAttrCount:I

    const/4 v1, 0x1

    if-ge p1, v0, :cond_8

    if-ltz p1, :cond_e

    return v1

    :cond_8
    sub-int/2addr p1, v0

    iget v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mNsCount:I

    if-ge p1, v0, :cond_e

    return v1

    :cond_e
    invoke-direct {p0, p1}, Lcom/ctc/wstx/sax/WstxSAXParser;->throwNoSuchAttribute(I)V

    const/4 p1, 0x0

    return p1
.end method

.method public isDeclared(Ljava/lang/String;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public isDeclared(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

.method public isNamespaceAware()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->willSupportNamespaces()Z

    move-result v0

    return v0
.end method

.method public isSpecified(I)Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mAttrCount:I

    if-ge p1, v0, :cond_d

    if-ltz p1, :cond_14

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->isSpecified(I)Z

    move-result p1

    return p1

    :cond_d
    sub-int/2addr p1, v0

    iget v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mNsCount:I

    if-ge p1, v0, :cond_14

    const/4 p1, 0x1

    return p1

    :cond_14
    invoke-direct {p0, p1}, Lcom/ctc/wstx/sax/WstxSAXParser;->throwNoSuchAttribute(I)V

    const/4 p1, 0x0

    return p1
.end method

.method public isSpecified(Ljava/lang/String;)Z
    .registers 5

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sax/WstxSAXParser;->getIndex(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_b

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sax/WstxSAXParser;->isSpecified(I)Z

    move-result p1

    return p1

    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "No attribute with qName \'"

    const-string v2, "\'"

    invoke-static {v1, p1, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public isSpecified(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/sax/WstxSAXParser;->getIndex(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_b

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sax/WstxSAXParser;->isSpecified(I)Z

    move-result p1

    return p1

    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, ", local name \'"

    const-string v2, "\'"

    const-string v3, "No attribute with uri "

    invoke-static {v3, p1, v1, p2, v2}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public isValidating()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->willValidateWithDTD()Z

    move-result v0

    return v0
.end method

.method public parse(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    new-instance v0, Lorg/xml/sax/InputSource;

    invoke-direct {v0, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sax/WstxSAXParser;->parse(Lorg/xml/sax/InputSource;)V

    return-void
.end method

.method public parse(Lorg/xml/sax/InputSource;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    invoke-virtual {p1}, Lorg/xml/sax/InputSource;->getSystemId()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {p1}, Lorg/xml/sax/InputSource;->getCharacterStream()Ljava/io/Reader;

    move-result-object v2

    if-nez v2, :cond_37

    invoke-virtual {p1}, Lorg/xml/sax/InputSource;->getByteStream()Ljava/io/InputStream;

    move-result-object v4

    if-nez v4, :cond_34

    if-eqz v0, :cond_2c

    :try_start_17
    invoke-static {v0}, Lcom/ctc/wstx/util/URLUtil;->urlFromSystemId(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v4

    invoke-static {v4}, Lcom/ctc/wstx/util/URLUtil;->inputStreamFromURL(Ljava/net/URL;)Ljava/io/InputStream;

    move-result-object v5
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_1f} :catch_21

    move-object v8, v5

    goto :goto_39

    :catch_21
    move-exception v0

    move-object p1, v0

    new-instance v0, Lorg/xml/sax/SAXException;

    invoke-direct {v0, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/Exception;)V

    invoke-static {v0, p1}, Lcom/ctc/wstx/util/ExceptionUtil;->setInitCause(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    throw v0

    :cond_2c
    new-instance p1, Lorg/xml/sax/SAXException;

    const-string v0, "Invalid InputSource passed: neither character or byte stream passed, nor system id specified"

    invoke-direct {p1, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_34
    move-object v8, v4

    move-object v4, v1

    goto :goto_39

    :cond_37
    move-object v4, v1

    move-object v8, v4

    :goto_39
    invoke-virtual {v3}, Lcom/ctc/wstx/api/ReaderConfig;->resetState()V

    :try_start_3c
    invoke-virtual {p1}, Lorg/xml/sax/InputSource;->getEncoding()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lorg/xml/sax/InputSource;->getPublicId()Ljava/lang/String;

    move-result-object p1

    if-nez v2, :cond_53

    if-eqz v5, :cond_53

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_53

    const/4 v6, 0x0

    invoke-static {v3, v8, v6, v5}, Lcom/ctc/wstx/io/DefaultInputResolver;->constructOptimizedReader(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;ZLjava/lang/String;)Ljava/io/Reader;

    move-result-object v2
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_53} :catch_59
    .catchall {:try_start_3c .. :try_end_53} :catchall_55

    :cond_53
    move-object v9, v2

    goto :goto_5d

    :catchall_55
    move-exception v0

    move-object p1, v0

    goto/16 :goto_106

    :catch_59
    move-exception v0

    move-object p1, v0

    goto/16 :goto_e6

    :goto_5d
    :try_start_5d
    invoke-static {v0, v4}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/lang/String;Ljava/net/URL;)Lcom/ctc/wstx/io/SystemId;

    move-result-object v4

    if-eqz v9, :cond_7d

    invoke-static {p1, v4, v9, v5}, Lcom/ctc/wstx/io/ReaderBootstrapper;->getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;Ljava/lang/String;)Lcom/ctc/wstx/io/ReaderBootstrapper;

    move-result-object v5

    iget-object v2, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mStaxFactory:Lcom/ctc/wstx/stax/WstxInputFactory;

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/SystemId;Lcom/ctc/wstx/io/InputBootstrapper;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/sr/BasicStreamReader;

    iput-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    goto :goto_8d

    :catchall_74
    move-exception v0

    move-object p1, v0

    move-object v2, v9

    goto/16 :goto_106

    :catch_79
    move-exception v0

    move-object p1, v0

    move-object v2, v9

    goto :goto_e6

    :cond_7d
    invoke-static {p1, v4, v8}, Lcom/ctc/wstx/io/StreamBootstrapper;->getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;)Lcom/ctc/wstx/io/StreamBootstrapper;

    move-result-object v5

    iget-object v2, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mStaxFactory:Lcom/ctc/wstx/stax/WstxInputFactory;

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/SystemId;Lcom/ctc/wstx/io/InputBootstrapper;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/sr/BasicStreamReader;

    iput-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    :goto_8d
    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->getEncoding()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_9b

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->getCharacterEncodingScheme()Ljava/lang/String;

    move-result-object p1

    :cond_9b
    iput-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mEncoding:Ljava/lang/String;

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->getVersion()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mXmlVersion:Ljava/lang/String;

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->standaloneSet()Z

    move-result p1

    iput-boolean p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mStandalone:Z

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->getAttributeCollector()Lcom/ctc/wstx/sr/AttributeCollector;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->getInputElementStack()Lcom/ctc/wstx/sr/InputElementStack;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mElemStack:Lcom/ctc/wstx/sr/InputElementStack;

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mContentHandler:Lorg/xml/sax/ContentHandler;

    if-eqz p1, :cond_c9

    invoke-interface {p1, p0}, Lorg/xml/sax/ContentHandler;->setDocumentLocator(Lorg/xml/sax/Locator;)V

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mContentHandler:Lorg/xml/sax/ContentHandler;

    invoke-interface {p1}, Lorg/xml/sax/ContentHandler;->startDocument()V

    :cond_c9
    invoke-direct {p0}, Lcom/ctc/wstx/sax/WstxSAXParser;->fireEvents()V
    :try_end_cc
    .catch Ljava/lang/Exception; {:try_start_5d .. :try_end_cc} :catch_79
    .catchall {:try_start_5d .. :try_end_cc} :catchall_74

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    if-eqz p1, :cond_d7

    iput-object v1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    :try_start_d2
    invoke-virtual {p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->close()V
    :try_end_d5
    .catch Ljavax/xml/stream/XMLStreamException; {:try_start_d2 .. :try_end_d5} :catch_d6

    goto :goto_d7

    :catch_d6
    nop

    :cond_d7
    :goto_d7
    if-eqz v9, :cond_de

    :try_start_d9
    invoke-virtual {v9}, Ljava/io/Reader;->close()V
    :try_end_dc
    .catch Ljava/io/IOException; {:try_start_d9 .. :try_end_dc} :catch_dd

    goto :goto_de

    :catch_dd
    nop

    :cond_de
    :goto_de
    if-eqz v8, :cond_fe

    :goto_e0
    :try_start_e0
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_e3
    .catch Ljava/io/IOException; {:try_start_e0 .. :try_end_e3} :catch_e4

    goto :goto_fe

    :catch_e4
    nop

    goto :goto_fe

    :goto_e6
    :try_start_e6
    invoke-direct {p0, p1}, Lcom/ctc/wstx/sax/WstxSAXParser;->throwSaxException(Ljava/lang/Exception;)V
    :try_end_e9
    .catchall {:try_start_e6 .. :try_end_e9} :catchall_55

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    if-eqz p1, :cond_f4

    iput-object v1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    :try_start_ef
    invoke-virtual {p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->close()V
    :try_end_f2
    .catch Ljavax/xml/stream/XMLStreamException; {:try_start_ef .. :try_end_f2} :catch_f3

    goto :goto_f4

    :catch_f3
    nop

    :cond_f4
    :goto_f4
    if-eqz v2, :cond_fb

    :try_start_f6
    invoke-virtual {v2}, Ljava/io/Reader;->close()V
    :try_end_f9
    .catch Ljava/io/IOException; {:try_start_f6 .. :try_end_f9} :catch_fa

    goto :goto_fb

    :catch_fa
    nop

    :cond_fb
    :goto_fb
    if-eqz v8, :cond_fe

    goto :goto_e0

    :cond_fe
    :goto_fe
    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mContentHandler:Lorg/xml/sax/ContentHandler;

    if-eqz p1, :cond_105

    invoke-interface {p1}, Lorg/xml/sax/ContentHandler;->endDocument()V

    :cond_105
    return-void

    :goto_106
    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    if-eqz v0, :cond_111

    iput-object v1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mScanner:Lcom/ctc/wstx/sr/BasicStreamReader;

    :try_start_10c
    invoke-virtual {v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->close()V
    :try_end_10f
    .catch Ljavax/xml/stream/XMLStreamException; {:try_start_10c .. :try_end_10f} :catch_110

    goto :goto_111

    :catch_110
    nop

    :cond_111
    :goto_111
    if-eqz v2, :cond_118

    :try_start_113
    invoke-virtual {v2}, Ljava/io/Reader;->close()V
    :try_end_116
    .catch Ljava/io/IOException; {:try_start_113 .. :try_end_116} :catch_117

    goto :goto_118

    :catch_117
    nop

    :cond_118
    :goto_118
    if-eqz v8, :cond_11d

    :try_start_11a
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_11d
    .catch Ljava/io/IOException; {:try_start_11a .. :try_end_11d} :catch_11d

    :catch_11d
    :cond_11d
    throw p1
.end method

.method public parse(Lorg/xml/sax/InputSource;Lorg/xml/sax/HandlerBase;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_1e

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mContentHandler:Lorg/xml/sax/ContentHandler;

    if-nez v0, :cond_9

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sax/WstxSAXParser;->setDocumentHandler(Lorg/xml/sax/DocumentHandler;)V

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mEntityResolver:Lorg/xml/sax/EntityResolver;

    if-nez v0, :cond_10

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sax/WstxSAXParser;->setEntityResolver(Lorg/xml/sax/EntityResolver;)V

    :cond_10
    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mErrorHandler:Lorg/xml/sax/ErrorHandler;

    if-nez v0, :cond_17

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sax/WstxSAXParser;->setErrorHandler(Lorg/xml/sax/ErrorHandler;)V

    :cond_17
    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mDTDHandler:Lorg/xml/sax/DTDHandler;

    if-nez v0, :cond_1e

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sax/WstxSAXParser;->setDTDHandler(Lorg/xml/sax/DTDHandler;)V

    :cond_1e
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sax/WstxSAXParser;->parse(Lorg/xml/sax/InputSource;)V

    return-void
.end method

.method public parse(Lorg/xml/sax/InputSource;Lorg/xml/sax/helpers/DefaultHandler;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_1e

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mContentHandler:Lorg/xml/sax/ContentHandler;

    if-nez v0, :cond_9

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sax/WstxSAXParser;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mEntityResolver:Lorg/xml/sax/EntityResolver;

    if-nez v0, :cond_10

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sax/WstxSAXParser;->setEntityResolver(Lorg/xml/sax/EntityResolver;)V

    :cond_10
    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mErrorHandler:Lorg/xml/sax/ErrorHandler;

    if-nez v0, :cond_17

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sax/WstxSAXParser;->setErrorHandler(Lorg/xml/sax/ErrorHandler;)V

    :cond_17
    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mDTDHandler:Lorg/xml/sax/DTDHandler;

    if-nez v0, :cond_1e

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sax/WstxSAXParser;->setDTDHandler(Lorg/xml/sax/DTDHandler;)V

    :cond_1e
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sax/WstxSAXParser;->parse(Lorg/xml/sax/InputSource;)V

    return-void
.end method

.method public setContentHandler(Lorg/xml/sax/ContentHandler;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mContentHandler:Lorg/xml/sax/ContentHandler;

    return-void
.end method

.method public setDTDHandler(Lorg/xml/sax/DTDHandler;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mDTDHandler:Lorg/xml/sax/DTDHandler;

    return-void
.end method

.method public setDocumentHandler(Lorg/xml/sax/DocumentHandler;)V
    .registers 3

    new-instance v0, Lcom/ctc/wstx/sax/WstxSAXParser$DocHandlerWrapper;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/sax/WstxSAXParser$DocHandlerWrapper;-><init>(Lorg/xml/sax/DocumentHandler;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sax/WstxSAXParser;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    return-void
.end method

.method public setEntityResolver(Lorg/xml/sax/EntityResolver;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mEntityResolver:Lorg/xml/sax/EntityResolver;

    return-void
.end method

.method public setErrorHandler(Lorg/xml/sax/ErrorHandler;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mErrorHandler:Lorg/xml/sax/ErrorHandler;

    return-void
.end method

.method public setFeature(Ljava/lang/String;Z)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;,
            Lorg/xml/sax/SAXNotSupportedException;
        }
    .end annotation

    invoke-static {p1}, Lcom/ctc/wstx/sax/SAXFeature;->findByUri(Ljava/lang/String;)Lcom/ctc/wstx/sax/SAXFeature;

    move-result-object v0

    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->EXTERNAL_GENERAL_ENTITIES:Lcom/ctc/wstx/sax/SAXFeature;

    const-string v2, "Feature \'"

    const/4 v3, 0x0

    if-ne v0, v1, :cond_11

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0, p2}, Lcom/ctc/wstx/api/ReaderConfig;->doSupportExternalEntities(Z)V

    goto :goto_5e

    :cond_11
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->EXTERNAL_PARAMETER_ENTITIES:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_16

    goto :goto_5e

    :cond_16
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->IS_STANDALONE:Lcom/ctc/wstx/sax/SAXFeature;

    const/4 v4, 0x1

    if-ne v0, v1, :cond_1e

    :goto_1b
    const/4 v0, 0x0

    const/4 v3, 0x1

    goto :goto_6a

    :cond_1e
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->LEXICAL_HANDLER_PARAMETER_ENTITIES:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_23

    goto :goto_5e

    :cond_23
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->NAMESPACES:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_2d

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0, p2}, Lcom/ctc/wstx/api/ReaderConfig;->doSupportNamespaces(Z)V

    goto :goto_5e

    :cond_2d
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->NAMESPACE_PREFIXES:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_34

    iput-boolean p2, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mFeatNsPrefixes:Z

    goto :goto_5e

    :cond_34
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->RESOLVE_DTD_URIS:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_39

    goto :goto_5e

    :cond_39
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->STRING_INTERNING:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_40

    :goto_3d
    xor-int/lit8 v0, p2, 0x1

    goto :goto_6a

    :cond_40
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->UNICODE_NORMALIZATION_CHECKING:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_46

    move v0, p2

    goto :goto_6a

    :cond_46
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->USE_ATTRIBUTES2:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_4b

    goto :goto_1b

    :cond_4b
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->USE_LOCATOR2:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_50

    goto :goto_1b

    :cond_50
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->USE_ENTITY_RESOLVER2:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_55

    goto :goto_1b

    :cond_55
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->VALIDATION:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_60

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0, p2}, Lcom/ctc/wstx/api/ReaderConfig;->doValidateWithDTD(Z)V

    :goto_5e
    const/4 v0, 0x0

    goto :goto_6a

    :cond_60
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->XMLNS_URIS:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_65

    goto :goto_3d

    :cond_65
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->XML_1_1:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_9c

    goto :goto_1b

    :goto_6a
    if-nez v3, :cond_90

    if-nez v0, :cond_6f

    return-void

    :cond_6f
    new-instance v0, Lorg/xml/sax/SAXNotSupportedException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Trying to set invalid value for feature \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\', \'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/xml/sax/SAXNotSupportedException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_90
    new-instance p2, Lorg/xml/sax/SAXNotSupportedException;

    const-string v0, "\' is read-only, can not be modified"

    invoke-static {v2, p1, v0}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/xml/sax/SAXNotSupportedException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_9c
    new-instance p2, Lorg/xml/sax/SAXNotRecognizedException;

    const-string v0, "\' not recognized"

    invoke-static {v2, p1, v0}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/xml/sax/SAXNotRecognizedException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public setLocale(Ljava/util/Locale;)V
    .registers 2

    return-void
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;,
            Lorg/xml/sax/SAXNotSupportedException;
        }
    .end annotation

    invoke-static {p1}, Lcom/ctc/wstx/sax/SAXProperty;->findByUri(Ljava/lang/String;)Lcom/ctc/wstx/sax/SAXProperty;

    move-result-object v0

    sget-object v1, Lcom/ctc/wstx/sax/SAXProperty;->DECLARATION_HANDLER:Lcom/ctc/wstx/sax/SAXProperty;

    if-ne v0, v1, :cond_d

    check-cast p2, Lorg/xml/sax/ext/DeclHandler;

    iput-object p2, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mDeclHandler:Lorg/xml/sax/ext/DeclHandler;

    return-void

    :cond_d
    sget-object v1, Lcom/ctc/wstx/sax/SAXProperty;->DOCUMENT_XML_VERSION:Lcom/ctc/wstx/sax/SAXProperty;

    const-string v2, "Property \'"

    if-eq v0, v1, :cond_31

    sget-object v1, Lcom/ctc/wstx/sax/SAXProperty;->DOM_NODE:Lcom/ctc/wstx/sax/SAXProperty;

    if-eq v0, v1, :cond_31

    sget-object v1, Lcom/ctc/wstx/sax/SAXProperty;->LEXICAL_HANDLER:Lcom/ctc/wstx/sax/SAXProperty;

    if-ne v0, v1, :cond_20

    check-cast p2, Lorg/xml/sax/ext/LexicalHandler;

    iput-object p2, p0, Lcom/ctc/wstx/sax/WstxSAXParser;->mLexicalHandler:Lorg/xml/sax/ext/LexicalHandler;

    return-void

    :cond_20
    sget-object p2, Lcom/ctc/wstx/sax/SAXProperty;->XML_STRING:Lcom/ctc/wstx/sax/SAXProperty;

    if-ne v0, p2, :cond_25

    goto :goto_31

    :cond_25
    new-instance p2, Lorg/xml/sax/SAXNotRecognizedException;

    const-string v0, "\' not recognized"

    invoke-static {v2, p1, v0}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/xml/sax/SAXNotRecognizedException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_31
    :goto_31
    new-instance p2, Lorg/xml/sax/SAXNotSupportedException;

    const-string v0, "\' is read-only, can not be modified"

    invoke-static {v2, p1, v0}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/xml/sax/SAXNotSupportedException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

###### Class com.ctc.wstx.sax.WstxSAXParser.AttributesWrapper (com.ctc.wstx.sax.WstxSAXParser$AttributesWrapper)
.class final Lcom/ctc/wstx/sax/WstxSAXParser$AttributesWrapper;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xml/sax/AttributeList;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AttributesWrapper"
.end annotation


# instance fields
.field mAttrs:Lorg/xml/sax/Attributes;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getLength()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser$AttributesWrapper;->mAttrs:Lorg/xml/sax/Attributes;

    invoke-interface {v0}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v0

    return v0
.end method

.method public getName(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser$AttributesWrapper;->mAttrs:Lorg/xml/sax/Attributes;

    invoke-interface {v0, p1}, Lorg/xml/sax/Attributes;->getQName(I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser$AttributesWrapper;->mAttrs:Lorg/xml/sax/Attributes;

    invoke-interface {v0, p1}, Lorg/xml/sax/Attributes;->getLocalName(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_f
    return-object v0
.end method

.method public getType(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser$AttributesWrapper;->mAttrs:Lorg/xml/sax/Attributes;

    invoke-interface {v0, p1}, Lorg/xml/sax/Attributes;->getType(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getType(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser$AttributesWrapper;->mAttrs:Lorg/xml/sax/Attributes;

    invoke-interface {v0, p1}, Lorg/xml/sax/Attributes;->getType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getValue(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser$AttributesWrapper;->mAttrs:Lorg/xml/sax/Attributes;

    invoke-interface {v0, p1}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser$AttributesWrapper;->mAttrs:Lorg/xml/sax/Attributes;

    invoke-interface {v0, p1}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setAttributes(Lorg/xml/sax/Attributes;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser$AttributesWrapper;->mAttrs:Lorg/xml/sax/Attributes;

    return-void
.end method

###### Class com.ctc.wstx.sax.WstxSAXParser.DocHandlerWrapper (com.ctc.wstx.sax.WstxSAXParser$DocHandlerWrapper)
.class final Lcom/ctc/wstx/sax/WstxSAXParser$DocHandlerWrapper;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xml/sax/ContentHandler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DocHandlerWrapper"
.end annotation


# instance fields
.field final mAttrWrapper:Lcom/ctc/wstx/sax/WstxSAXParser$AttributesWrapper;

.field final mDocHandler:Lorg/xml/sax/DocumentHandler;


# direct methods
.method public constructor <init>(Lorg/xml/sax/DocumentHandler;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/ctc/wstx/sax/WstxSAXParser$AttributesWrapper;

    invoke-direct {v0}, Lcom/ctc/wstx/sax/WstxSAXParser$AttributesWrapper;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser$DocHandlerWrapper;->mAttrWrapper:Lcom/ctc/wstx/sax/WstxSAXParser$AttributesWrapper;

    iput-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser$DocHandlerWrapper;->mDocHandler:Lorg/xml/sax/DocumentHandler;

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser$DocHandlerWrapper;->mDocHandler:Lorg/xml/sax/DocumentHandler;

    invoke-interface {v0, p1, p2, p3}, Lorg/xml/sax/DocumentHandler;->characters([CII)V

    return-void
.end method

.method public endDocument()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser$DocHandlerWrapper;->mDocHandler:Lorg/xml/sax/DocumentHandler;

    invoke-interface {v0}, Lorg/xml/sax/DocumentHandler;->endDocument()V

    return-void
.end method

.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    if-nez p3, :cond_3

    goto :goto_4

    :cond_3
    move-object p2, p3

    :goto_4
    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser$DocHandlerWrapper;->mDocHandler:Lorg/xml/sax/DocumentHandler;

    invoke-interface {p1, p2}, Lorg/xml/sax/DocumentHandler;->endElement(Ljava/lang/String;)V

    return-void
.end method

.method public endPrefixMapping(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public ignorableWhitespace([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser$DocHandlerWrapper;->mDocHandler:Lorg/xml/sax/DocumentHandler;

    invoke-interface {v0, p1, p2, p3}, Lorg/xml/sax/DocumentHandler;->ignorableWhitespace([CII)V

    return-void
.end method

.method public processingInstruction(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser$DocHandlerWrapper;->mDocHandler:Lorg/xml/sax/DocumentHandler;

    invoke-interface {v0, p1, p2}, Lorg/xml/sax/DocumentHandler;->processingInstruction(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setDocumentLocator(Lorg/xml/sax/Locator;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser$DocHandlerWrapper;->mDocHandler:Lorg/xml/sax/DocumentHandler;

    invoke-interface {v0, p1}, Lorg/xml/sax/DocumentHandler;->setDocumentLocator(Lorg/xml/sax/Locator;)V

    return-void
.end method

.method public skippedEntity(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public startDocument()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParser$DocHandlerWrapper;->mDocHandler:Lorg/xml/sax/DocumentHandler;

    invoke-interface {v0}, Lorg/xml/sax/DocumentHandler;->startDocument()V

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    if-nez p3, :cond_3

    goto :goto_4

    :cond_3
    move-object p2, p3

    :goto_4
    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser$DocHandlerWrapper;->mAttrWrapper:Lcom/ctc/wstx/sax/WstxSAXParser$AttributesWrapper;

    invoke-virtual {p1, p4}, Lcom/ctc/wstx/sax/WstxSAXParser$AttributesWrapper;->setAttributes(Lorg/xml/sax/Attributes;)V

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser$DocHandlerWrapper;->mDocHandler:Lorg/xml/sax/DocumentHandler;

    iget-object p3, p0, Lcom/ctc/wstx/sax/WstxSAXParser$DocHandlerWrapper;->mAttrWrapper:Lcom/ctc/wstx/sax/WstxSAXParser$AttributesWrapper;

    invoke-interface {p1, p2, p3}, Lorg/xml/sax/DocumentHandler;->startElement(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V

    return-void
.end method

.method public startPrefixMapping(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

###### Class com.ctc.wstx.sax.WstxSAXParser.ResolverProxy (com.ctc.wstx.sax.WstxSAXParser$ResolverProxy)
.class final Lcom/ctc/wstx/sax/WstxSAXParser$ResolverProxy;
.super Ljava/lang/Object;

# interfaces
.implements Ljavax/xml/stream/XMLResolver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ResolverProxy"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/sax/WstxSAXParser;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/sax/WstxSAXParser;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParser$ResolverProxy;->this$0:Lcom/ctc/wstx/sax/WstxSAXParser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public resolveEntity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object p4, p0, Lcom/ctc/wstx/sax/WstxSAXParser$ResolverProxy;->this$0:Lcom/ctc/wstx/sax/WstxSAXParser;

    iget-object p4, p4, Lcom/ctc/wstx/sax/WstxSAXParser;->mEntityResolver:Lorg/xml/sax/EntityResolver;

    const/4 v0, 0x0

    if-eqz p4, :cond_42

    :try_start_7
    new-instance p4, Ljava/net/URL;

    invoke-direct {p4, p3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    new-instance p3, Ljava/net/URL;

    invoke-direct {p3, p4, p2}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object p2

    iget-object p3, p0, Lcom/ctc/wstx/sax/WstxSAXParser$ResolverProxy;->this$0:Lcom/ctc/wstx/sax/WstxSAXParser;

    iget-object p3, p3, Lcom/ctc/wstx/sax/WstxSAXParser;->mEntityResolver:Lorg/xml/sax/EntityResolver;

    invoke-interface {p3, p1, p2}, Lorg/xml/sax/EntityResolver;->resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;

    move-result-object p1

    if-eqz p1, :cond_31

    invoke-virtual {p1}, Lorg/xml/sax/InputSource;->getByteStream()Ljava/io/InputStream;

    move-result-object p2

    if-eqz p2, :cond_26

    return-object p2

    :cond_26
    invoke-virtual {p1}, Lorg/xml/sax/InputSource;->getCharacterStream()Ljava/io/Reader;

    move-result-object p1
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_2a} :catch_2f
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_2a} :catch_2d

    if-eqz p1, :cond_31

    return-object p1

    :catch_2d
    move-exception p1

    goto :goto_32

    :catch_2f
    move-exception p1

    goto :goto_3c

    :cond_31
    return-object v0

    :goto_32
    new-instance p2, Ljavax/xml/stream/XMLStreamException;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :goto_3c
    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2

    :cond_42
    return-object v0
.end method
