###### Class com.ctc.wstx.shaded.msv.org_jp_gr_xml.sax.DOMSAXProducerVisitor (com.ctc.wstx.shaded.msv.org_jp_gr_xml.sax.DOMSAXProducerVisitor)
.class public Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;


# instance fields
.field private content_:Lorg/xml/sax/ContentHandler;

.field private decl_:Lorg/xml/sax/ext/DeclHandler;

.field private dtd_:Lorg/xml/sax/DTDHandler;

.field private error_:Lorg/xml/sax/ErrorHandler;

.field private lexical_:Lorg/xml/sax/ext/LexicalHandler;

.field private namespace_:Lorg/xml/sax/helpers/NamespaceSupport;

.field private publicID_:Ljava/lang/String;

.field private systemID_:Ljava/lang/String;

.field private throwException_:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lorg/xml/sax/helpers/DefaultHandler;

    invoke-direct {v0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->dtd_:Lorg/xml/sax/DTDHandler;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->content_:Lorg/xml/sax/ContentHandler;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->error_:Lorg/xml/sax/ErrorHandler;

    new-instance v0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/LexicalHandlerBase;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/LexicalHandlerBase;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->lexical_:Lorg/xml/sax/ext/LexicalHandler;

    new-instance v0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DeclHandlerBase;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DeclHandlerBase;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->decl_:Lorg/xml/sax/ext/DeclHandler;

    new-instance v0, Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-direct {v0}, Lorg/xml/sax/helpers/NamespaceSupport;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->namespace_:Lorg/xml/sax/helpers/NamespaceSupport;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->throwException_:Z

    return-void
.end method

.method private _errorReport(Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/DOMVisitorException;
        }
    .end annotation

    new-instance v0, Lorg/xml/sax/SAXParseException;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->publicID_:Ljava/lang/String;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->systemID_:Ljava/lang/String;

    const/4 v4, -0x1

    const/4 v5, -0x1

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_errorReport(Lorg/xml/sax/SAXException;)V

    return-void
.end method

.method private _errorReport(Lorg/xml/sax/SAXException;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/DOMVisitorException;
        }
    .end annotation

    :try_start_0
    instance-of v0, p1, Lorg/xml/sax/SAXParseException;

    if-eqz v0, :cond_9

    move-object v0, p1

    check-cast v0, Lorg/xml/sax/SAXParseException;

    move-object v7, p1

    goto :goto_1a

    :cond_9
    new-instance v1, Lorg/xml/sax/SAXParseException;

    invoke-virtual {p1}, Lorg/xml/sax/SAXException;->getMessage()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->publicID_:Ljava/lang/String;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->systemID_:Ljava/lang/String;

    const/4 v5, -0x1

    const/4 v6, -0x1

    move-object v7, p1

    invoke-direct/range {v1 .. v7}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Exception;)V

    move-object v0, v1

    :goto_1a
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->error_:Lorg/xml/sax/ErrorHandler;

    invoke-interface {p1, v0}, Lorg/xml/sax/ErrorHandler;->fatalError(Lorg/xml/sax/SAXParseException;)V

    iget-boolean p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->throwException_:Z

    if-nez p1, :cond_24

    goto :goto_2a

    :cond_24
    new-instance p1, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/DOMVisitorException;

    invoke-direct {p1, v7}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/DOMVisitorException;-><init>(Ljava/lang/Exception;)V

    throw p1
    :try_end_2a
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_2a} :catch_2a

    :catch_2a
    :goto_2a
    return-void
.end method

.method private _handleDoctype(Lorg/w3c/dom/DocumentType;)V
    .registers 7

    if-nez p1, :cond_3

    return-void

    :cond_3
    :try_start_3
    invoke-interface {p1}, Lorg/w3c/dom/DocumentType;->getSystemId()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lorg/w3c/dom/DocumentType;->getPublicId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Lorg/w3c/dom/DocumentType;->getInternalSubset()Ljava/lang/String;

    move-result-object v2

    if-eqz v0, :cond_30

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->lexical_:Lorg/xml/sax/ext/LexicalHandler;

    invoke-interface {p1}, Lorg/w3c/dom/DocumentType;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v1, v0}, Lorg/xml/sax/ext/LexicalHandler;->startDTD(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-nez v2, :cond_27

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->lexical_:Lorg/xml/sax/ext/LexicalHandler;

    invoke-interface {v0}, Lorg/xml/sax/ext/LexicalHandler;->endDTD()V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_handleEntities(Lorg/w3c/dom/DocumentType;)V

    return-void

    :catch_25
    move-exception p1

    goto :goto_34

    :cond_27
    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_handleEntities(Lorg/w3c/dom/DocumentType;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->lexical_:Lorg/xml/sax/ext/LexicalHandler;

    invoke-interface {p1}, Lorg/xml/sax/ext/LexicalHandler;->endDTD()V

    return-void

    :cond_30
    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_handleEntities(Lorg/w3c/dom/DocumentType;)V
    :try_end_33
    .catch Lorg/xml/sax/SAXException; {:try_start_3 .. :try_end_33} :catch_25

    return-void

    :goto_34
    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_errorReport(Lorg/xml/sax/SAXException;)V

    return-void
.end method

.method private _handleEntities(Lorg/w3c/dom/DocumentType;)V
    .registers 10

    :try_start_0
    invoke-interface {p1}, Lorg/w3c/dom/DocumentType;->getEntities()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v0

    invoke-interface {v0}, Lorg/w3c/dom/NamedNodeMap;->getLength()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v1, :cond_33

    invoke-interface {v0, v3}, Lorg/w3c/dom/NamedNodeMap;->item(I)Lorg/w3c/dom/Node;

    move-result-object v4

    check-cast v4, Lorg/w3c/dom/Entity;

    invoke-interface {v4}, Lorg/w3c/dom/Entity;->getPublicId()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4}, Lorg/w3c/dom/Entity;->getSystemId()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4}, Lorg/w3c/dom/Entity;->getNotationName()Ljava/lang/String;

    move-result-object v7

    if-nez v5, :cond_29

    if-eqz v6, :cond_23

    goto :goto_29

    :cond_23
    invoke-direct {p0, v4}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_handleInternalEntity(Lorg/w3c/dom/Entity;)V

    goto :goto_30

    :catch_27
    move-exception p1

    goto :goto_58

    :cond_29
    :goto_29
    invoke-interface {v4}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, v5, v6, v7}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_handleExternalEntity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_30
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_33
    invoke-interface {p1}, Lorg/w3c/dom/DocumentType;->getNotations()Lorg/w3c/dom/NamedNodeMap;

    move-result-object p1

    invoke-interface {p1}, Lorg/w3c/dom/NamedNodeMap;->getLength()I

    move-result v0

    :goto_3b
    if-ge v2, v0, :cond_57

    invoke-interface {p1, v2}, Lorg/w3c/dom/NamedNodeMap;->item(I)Lorg/w3c/dom/Node;

    move-result-object v1

    check-cast v1, Lorg/w3c/dom/Notation;

    invoke-interface {v1}, Lorg/w3c/dom/Notation;->getPublicId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1}, Lorg/w3c/dom/Notation;->getSystemId()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->dtd_:Lorg/xml/sax/DTDHandler;

    invoke-interface {v1}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v5, v1, v3, v4}, Lorg/xml/sax/DTDHandler;->notationDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_54
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_54} :catch_27

    add-int/lit8 v2, v2, 0x1

    goto :goto_3b

    :cond_57
    return-void

    :goto_58
    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_errorReport(Lorg/xml/sax/SAXException;)V

    return-void
.end method

.method private _handleExternalEntity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    if-nez p4, :cond_a

    :try_start_2
    iget-object p4, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->decl_:Lorg/xml/sax/ext/DeclHandler;

    invoke-interface {p4, p1, p2, p3}, Lorg/xml/sax/ext/DeclHandler;->externalEntityDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_8
    move-exception p1

    goto :goto_10

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->dtd_:Lorg/xml/sax/DTDHandler;

    invoke-interface {v0, p1, p2, p3, p4}, Lorg/xml/sax/DTDHandler;->unparsedEntityDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_f
    .catch Lorg/xml/sax/SAXException; {:try_start_2 .. :try_end_f} :catch_8

    return-void

    :goto_10
    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_errorReport(Lorg/xml/sax/SAXException;)V

    return-void
.end method

.method private _handleInternalEntity(Lorg/w3c/dom/Entity;)V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->decl_:Lorg/xml/sax/ext/DeclHandler;

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/UDOM;->getXMLText(Lorg/w3c/dom/Node;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Lorg/xml/sax/ext/DeclHandler;->internalEntityDecl(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_d
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_d} :catch_e

    return-void

    :catch_e
    move-exception p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_errorReport(Lorg/xml/sax/SAXException;)V

    return-void
.end method

.method private _handleLocator()V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->systemID_:Ljava/lang/String;

    if-nez v0, :cond_9

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->publicID_:Ljava/lang/String;

    if-nez v1, :cond_9

    return-void

    :cond_9
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->publicID_:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_locatorEvent(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private _locatorEvent(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    new-instance p1, Lorg/xml/sax/helpers/LocatorImpl;

    invoke-direct {p1}, Lorg/xml/sax/helpers/LocatorImpl;-><init>()V

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->systemID_:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lorg/xml/sax/helpers/LocatorImpl;->setSystemId(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->publicID_:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lorg/xml/sax/helpers/LocatorImpl;->setPublicId(Ljava/lang/String;)V

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Lorg/xml/sax/helpers/LocatorImpl;->setLineNumber(I)V

    invoke-virtual {p1, p2}, Lorg/xml/sax/helpers/LocatorImpl;->setColumnNumber(I)V

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->content_:Lorg/xml/sax/ContentHandler;

    invoke-interface {p2, p1}, Lorg/xml/sax/ContentHandler;->setDocumentLocator(Lorg/xml/sax/Locator;)V

    return-void
.end method


# virtual methods
.method public emulateEndDocument()V
    .registers 2

    :try_start_0
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->content_:Lorg/xml/sax/ContentHandler;

    invoke-interface {v0}, Lorg/xml/sax/ContentHandler;->endDocument()V
    :try_end_5
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_errorReport(Lorg/xml/sax/SAXException;)V

    return-void
.end method

.method public emulateStartDocument()V
    .registers 2

    :try_start_0
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_handleLocator()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->content_:Lorg/xml/sax/ContentHandler;

    invoke-interface {v0}, Lorg/xml/sax/ContentHandler;->startDocument()V
    :try_end_8
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_8} :catch_9

    return-void

    :catch_9
    move-exception v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_errorReport(Lorg/xml/sax/SAXException;)V

    return-void
.end method

.method public enter(Lorg/w3c/dom/Attr;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public enter(Lorg/w3c/dom/CDATASection;)Z
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->lexical_:Lorg/xml/sax/ext/LexicalHandler;

    invoke-interface {v1}, Lorg/xml/sax/ext/LexicalHandler;->startCDATA()V

    invoke-interface {p1}, Lorg/w3c/dom/CharacterData;->getData()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->content_:Lorg/xml/sax/ContentHandler;

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-interface {v1, v2, v0, p1}, Lorg/xml/sax/ContentHandler;->characters([CII)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->lexical_:Lorg/xml/sax/ext/LexicalHandler;

    invoke-interface {p1}, Lorg/xml/sax/ext/LexicalHandler;->endCDATA()V
    :try_end_1c
    .catch Lorg/xml/sax/SAXException; {:try_start_1 .. :try_end_1c} :catch_1d

    goto :goto_21

    :catch_1d
    move-exception p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_errorReport(Lorg/xml/sax/SAXException;)V

    :goto_21
    return v0
.end method

.method public enter(Lorg/w3c/dom/Comment;)Z
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    invoke-interface {p1}, Lorg/w3c/dom/CharacterData;->getData()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->lexical_:Lorg/xml/sax/ext/LexicalHandler;

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-interface {v1, v2, v0, p1}, Lorg/xml/sax/ext/LexicalHandler;->comment([CII)V
    :try_end_12
    .catch Lorg/xml/sax/SAXException; {:try_start_1 .. :try_end_12} :catch_13

    goto :goto_17

    :catch_13
    move-exception p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_errorReport(Lorg/xml/sax/SAXException;)V

    :goto_17
    return v0
.end method

.method public enter(Lorg/w3c/dom/Document;)Z
    .registers 3

    :try_start_0
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_handleLocator()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->content_:Lorg/xml/sax/ContentHandler;

    invoke-interface {v0}, Lorg/xml/sax/ContentHandler;->startDocument()V

    invoke-interface {p1}, Lorg/w3c/dom/Document;->getDoctype()Lorg/w3c/dom/DocumentType;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_handleDoctype(Lorg/w3c/dom/DocumentType;)V
    :try_end_f
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_errorReport(Lorg/xml/sax/SAXException;)V

    :goto_14
    const/4 p1, 0x1

    return p1
.end method

.method public enter(Lorg/w3c/dom/DocumentFragment;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public enter(Lorg/w3c/dom/DocumentType;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public enter(Lorg/w3c/dom/Element;)Z
    .registers 14

    :try_start_0
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->namespace_:Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-virtual {v0}, Lorg/xml/sax/helpers/NamespaceSupport;->pushContext()V

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNamespaceURI()Ljava/lang/String;

    move-result-object v0
    :try_end_9
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_9} :catch_79

    const-string v1, ""

    if-nez v0, :cond_e

    move-object v0, v1

    :cond_e
    :try_start_e
    invoke-interface {p1}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1}, Lorg/w3c/dom/Element;->getTagName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object p1

    new-instance v4, Lorg/xml/sax/helpers/AttributesImpl;

    invoke-direct {v4}, Lorg/xml/sax/helpers/AttributesImpl;-><init>()V

    invoke-interface {p1}, Lorg/w3c/dom/NamedNodeMap;->getLength()I

    move-result v10

    const/4 v5, 0x0

    const/4 v11, 0x0

    :goto_25
    if-ge v11, v10, :cond_8a

    invoke-interface {p1, v11}, Lorg/w3c/dom/NamedNodeMap;->item(I)Lorg/w3c/dom/Node;

    move-result-object v5

    check-cast v5, Lorg/w3c/dom/Attr;

    invoke-interface {v5}, Lorg/w3c/dom/Node;->getNamespaceURI()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_34

    move-object v6, v1

    :cond_34
    invoke-interface {v5}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v7

    move-object v8, v5

    move-object v5, v6

    move-object v6, v7

    invoke-interface {v8}, Lorg/w3c/dom/Attr;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v8}, Lorg/w3c/dom/Attr;->getValue()Ljava/lang/String;

    move-result-object v9

    const-string v8, "xmlns"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_82

    const/16 v5, 0x3a

    invoke-virtual {v7, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    const/4 v6, -0x1

    if-ne v5, v6, :cond_56

    move-object v5, v1

    goto :goto_5c

    :cond_56
    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v7, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    :goto_5c
    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->namespace_:Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-virtual {v6, v5, v9}, Lorg/xml/sax/helpers/NamespaceSupport;->declarePrefix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_7c

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "bad prefix = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_errorReport(Ljava/lang/String;)V

    goto :goto_87

    :catch_79
    move-exception v0

    move-object p1, v0

    goto :goto_90

    :cond_7c
    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->content_:Lorg/xml/sax/ContentHandler;

    invoke-interface {v6, v5, v9}, Lorg/xml/sax/ContentHandler;->startPrefixMapping(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_87

    :cond_82
    const-string v8, "CDATA"

    invoke-virtual/range {v4 .. v9}, Lorg/xml/sax/helpers/AttributesImpl;->addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_87
    add-int/lit8 v11, v11, 0x1

    goto :goto_25

    :cond_8a
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->content_:Lorg/xml/sax/ContentHandler;

    invoke-interface {p1, v0, v2, v3, v4}, Lorg/xml/sax/ContentHandler;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    :try_end_8f
    .catch Lorg/xml/sax/SAXException; {:try_start_e .. :try_end_8f} :catch_79

    goto :goto_93

    :goto_90
    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_errorReport(Lorg/xml/sax/SAXException;)V

    :goto_93
    const/4 p1, 0x1

    return p1
.end method

.method public enter(Lorg/w3c/dom/Entity;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public enter(Lorg/w3c/dom/EntityReference;)Z
    .registers 3

    :try_start_0
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->lexical_:Lorg/xml/sax/ext/LexicalHandler;

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lorg/xml/sax/ext/LexicalHandler;->startEntity(Ljava/lang/String;)V
    :try_end_9
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_9} :catch_a

    goto :goto_e

    :catch_a
    move-exception p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_errorReport(Lorg/xml/sax/SAXException;)V

    :goto_e
    const/4 p1, 0x1

    return p1
.end method

.method public enter(Lorg/w3c/dom/Node;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public enter(Lorg/w3c/dom/Notation;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public enter(Lorg/w3c/dom/ProcessingInstruction;)Z
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->content_:Lorg/xml/sax/ContentHandler;

    invoke-interface {p1}, Lorg/w3c/dom/ProcessingInstruction;->getTarget()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Lorg/w3c/dom/ProcessingInstruction;->getData()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Lorg/xml/sax/ContentHandler;->processingInstruction(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_d
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_d} :catch_e

    goto :goto_12

    :catch_e
    move-exception p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_errorReport(Lorg/xml/sax/SAXException;)V

    :goto_12
    const/4 p1, 0x0

    return p1
.end method

.method public enter(Lorg/w3c/dom/Text;)Z
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    invoke-interface {p1}, Lorg/w3c/dom/CharacterData;->getData()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->content_:Lorg/xml/sax/ContentHandler;

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-interface {v1, v2, v0, p1}, Lorg/xml/sax/ContentHandler;->characters([CII)V
    :try_end_12
    .catch Lorg/xml/sax/SAXException; {:try_start_1 .. :try_end_12} :catch_13

    goto :goto_17

    :catch_13
    move-exception p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_errorReport(Lorg/xml/sax/SAXException;)V

    :goto_17
    return v0
.end method

.method public leave(Lorg/w3c/dom/Attr;)V
    .registers 2

    return-void
.end method

.method public leave(Lorg/w3c/dom/CDATASection;)V
    .registers 2

    return-void
.end method

.method public leave(Lorg/w3c/dom/Comment;)V
    .registers 2

    return-void
.end method

.method public leave(Lorg/w3c/dom/Document;)V
    .registers 2

    :try_start_0
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->content_:Lorg/xml/sax/ContentHandler;

    invoke-interface {p1}, Lorg/xml/sax/ContentHandler;->endDocument()V
    :try_end_5
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_errorReport(Lorg/xml/sax/SAXException;)V

    return-void
.end method

.method public leave(Lorg/w3c/dom/DocumentFragment;)V
    .registers 2

    return-void
.end method

.method public leave(Lorg/w3c/dom/DocumentType;)V
    .registers 2

    return-void
.end method

.method public leave(Lorg/w3c/dom/Element;)V
    .registers 5

    :try_start_0
    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNamespaceURI()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    const-string v0, ""

    goto :goto_b

    :catch_9
    move-exception p1

    goto :goto_1e

    :cond_b
    :goto_b
    invoke-interface {p1}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Lorg/w3c/dom/Element;->getTagName()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->content_:Lorg/xml/sax/ContentHandler;

    invoke-interface {v2, v0, v1, p1}, Lorg/xml/sax/ContentHandler;->endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->namespace_:Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-virtual {p1}, Lorg/xml/sax/helpers/NamespaceSupport;->popContext()V
    :try_end_1d
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_1d} :catch_9

    return-void

    :goto_1e
    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_errorReport(Lorg/xml/sax/SAXException;)V

    return-void
.end method

.method public leave(Lorg/w3c/dom/Entity;)V
    .registers 2

    return-void
.end method

.method public leave(Lorg/w3c/dom/EntityReference;)V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->lexical_:Lorg/xml/sax/ext/LexicalHandler;

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lorg/xml/sax/ext/LexicalHandler;->endEntity(Ljava/lang/String;)V
    :try_end_9
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->_errorReport(Lorg/xml/sax/SAXException;)V

    return-void
.end method

.method public leave(Lorg/w3c/dom/Node;)V
    .registers 2

    return-void
.end method

.method public leave(Lorg/w3c/dom/Notation;)V
    .registers 2

    return-void
.end method

.method public leave(Lorg/w3c/dom/ProcessingInstruction;)V
    .registers 2

    return-void
.end method

.method public leave(Lorg/w3c/dom/Text;)V
    .registers 2

    return-void
.end method

.method public setContentHandler(Lorg/xml/sax/ContentHandler;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->content_:Lorg/xml/sax/ContentHandler;

    return-void
.end method

.method public setDTDHandler(Lorg/xml/sax/DTDHandler;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->dtd_:Lorg/xml/sax/DTDHandler;

    return-void
.end method

.method public setDeclHandler(Lorg/xml/sax/ext/DeclHandler;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->decl_:Lorg/xml/sax/ext/DeclHandler;

    return-void
.end method

.method public setErrorHandler(Lorg/xml/sax/ErrorHandler;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->error_:Lorg/xml/sax/ErrorHandler;

    return-void
.end method

.method public setLexicalHandler(Lorg/xml/sax/ext/LexicalHandler;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->lexical_:Lorg/xml/sax/ext/LexicalHandler;

    return-void
.end method

.method public setPublicID(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->publicID_:Ljava/lang/String;

    return-void
.end method

.method public setSystemID(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->systemID_:Ljava/lang/String;

    return-void
.end method

.method public throwException(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/DOMSAXProducerVisitor;->throwException_:Z

    return-void
.end method
