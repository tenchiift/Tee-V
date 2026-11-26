###### Class com.ctc.wstx.shaded.msv_core.util.xml.SAXEventGenerator (com.ctc.wstx.shaded.msv_core.util.xml.SAXEventGenerator)
.class public Lcom/ctc/wstx/shaded/msv_core/util/xml/SAXEventGenerator;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static parse(Lorg/w3c/dom/Document;Lorg/xml/sax/ContentHandler;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/util/xml/SAXEventGenerator$1;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/util/xml/SAXEventGenerator$1;-><init>(Lorg/xml/sax/ContentHandler;)V

    new-instance v1, Lorg/xml/sax/helpers/LocatorImpl;

    invoke-direct {v1}, Lorg/xml/sax/helpers/LocatorImpl;-><init>()V

    invoke-interface {p1, v1}, Lorg/xml/sax/ContentHandler;->setDocumentLocator(Lorg/xml/sax/Locator;)V

    invoke-interface {p1}, Lorg/xml/sax/ContentHandler;->startDocument()V

    :try_start_10
    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMVisitor;->visit(Lorg/w3c/dom/Document;)V
    :try_end_13
    .catch Lcom/ctc/wstx/shaded/msv_core/util/xml/SAXEventGenerator$SAXWrapper; {:try_start_10 .. :try_end_13} :catch_17

    invoke-interface {p1}, Lorg/xml/sax/ContentHandler;->endDocument()V

    return-void

    :catch_17
    move-exception p0

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/util/xml/SAXEventGenerator$SAXWrapper;->e:Lorg/xml/sax/SAXException;

    throw p0
.end method

###### Class com.ctc.wstx.shaded.msv_core.util.xml.SAXEventGenerator.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.util.xml.SAXEventGenerator$1)
.class Lcom/ctc/wstx/shaded/msv_core/util/xml/SAXEventGenerator$1;
.super Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMVisitor;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$handler:Lorg/xml/sax/ContentHandler;


# direct methods
.method public constructor <init>(Lorg/xml/sax/ContentHandler;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/util/xml/SAXEventGenerator$1;->val$handler:Lorg/xml/sax/ContentHandler;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMVisitor;-><init>()V

    return-void
.end method


# virtual methods
.method public visit(Lorg/w3c/dom/Element;)V
    .registers 10

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v0

    invoke-interface {v0}, Lorg/w3c/dom/NamedNodeMap;->getLength()I

    move-result v0

    new-instance v1, Lorg/xml/sax/helpers/AttributesImpl;

    invoke-direct {v1}, Lorg/xml/sax/helpers/AttributesImpl;-><init>()V

    const/4 v2, 0x0

    const/4 v7, 0x0

    :goto_f
    const-string v2, ""

    if-ge v7, v0, :cond_40

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v3

    invoke-interface {v3, v7}, Lorg/w3c/dom/NamedNodeMap;->item(I)Lorg/w3c/dom/Node;

    move-result-object v3

    check-cast v3, Lorg/w3c/dom/Attr;

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getNamespaceURI()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v5

    if-nez v4, :cond_28

    goto :goto_29

    :cond_28
    move-object v2, v4

    :goto_29
    if-nez v5, :cond_2f

    invoke-interface {v3}, Lorg/w3c/dom/Attr;->getName()Ljava/lang/String;

    move-result-object v5

    :cond_2f
    invoke-interface {v3}, Lorg/w3c/dom/Attr;->getName()Ljava/lang/String;

    move-result-object v4

    move-object v6, v3

    move-object v3, v5

    const/4 v5, 0x0

    invoke-interface {v6}, Lorg/w3c/dom/Attr;->getValue()Ljava/lang/String;

    move-result-object v6

    invoke-virtual/range {v1 .. v6}, Lorg/xml/sax/helpers/AttributesImpl;->addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_f

    :cond_40
    :try_start_40
    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNamespaceURI()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v3

    if-nez v0, :cond_4b

    goto :goto_4c

    :cond_4b
    move-object v2, v0

    :goto_4c
    if-nez v3, :cond_56

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v3

    goto :goto_56

    :catch_53
    move-exception v0

    move-object p1, v0

    goto :goto_6c

    :cond_56
    :goto_56
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/util/xml/SAXEventGenerator$1;->val$handler:Lorg/xml/sax/ContentHandler;

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v2, v3, v4, v1}, Lorg/xml/sax/ContentHandler;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMVisitor;->visit(Lorg/w3c/dom/Element;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/util/xml/SAXEventGenerator$1;->val$handler:Lorg/xml/sax/ContentHandler;

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v2, v3, p1}, Lorg/xml/sax/ContentHandler;->endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6b
    .catch Lorg/xml/sax/SAXException; {:try_start_40 .. :try_end_6b} :catch_53

    return-void

    :goto_6c
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/util/xml/SAXEventGenerator$SAXWrapper;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/util/xml/SAXEventGenerator$SAXWrapper;-><init>(Lorg/xml/sax/SAXException;)V

    throw v0
.end method

.method public visitNode(Lorg/w3c/dom/Node;)V
    .registers 6

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_e

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_20

    :cond_e
    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object v0

    :try_start_12
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/util/xml/SAXEventGenerator$1;->val$handler:Lorg/xml/sax/ContentHandler;

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3, v0}, Lorg/xml/sax/ContentHandler;->characters([CII)V
    :try_end_20
    .catch Lorg/xml/sax/SAXException; {:try_start_12 .. :try_end_20} :catch_24

    :cond_20
    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMVisitor;->visitNode(Lorg/w3c/dom/Node;)V

    return-void

    :catch_24
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/util/xml/SAXEventGenerator$SAXWrapper;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/util/xml/SAXEventGenerator$SAXWrapper;-><init>(Lorg/xml/sax/SAXException;)V

    throw v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.util.xml.SAXEventGenerator.SAXWrapper (com.ctc.wstx.shaded.msv_core.util.xml.SAXEventGenerator$SAXWrapper)
.class Lcom/ctc/wstx/shaded/msv_core/util/xml/SAXEventGenerator$SAXWrapper;
.super Ljava/lang/RuntimeException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SAXWrapper"
.end annotation


# instance fields
.field e:Lorg/xml/sax/SAXException;


# direct methods
.method public constructor <init>(Lorg/xml/sax/SAXException;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/util/xml/SAXEventGenerator$SAXWrapper;->e:Lorg/xml/sax/SAXException;

    return-void
.end method
