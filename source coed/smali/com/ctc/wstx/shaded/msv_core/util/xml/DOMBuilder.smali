###### Class com.ctc.wstx.shaded.msv_core.util.xml.DOMBuilder (com.ctc.wstx.shaded.msv_core.util.xml.DOMBuilder)
.class public Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMBuilder;
.super Lorg/xml/sax/helpers/DefaultHandler;


# instance fields
.field private final dom:Lorg/w3c/dom/Document;

.field private parent:Lorg/w3c/dom/Node;


# direct methods
.method public constructor <init>()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/parsers/ParserConfigurationException;
        }
    .end annotation

    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilder;->newDocument()Lorg/w3c/dom/Document;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMBuilder;-><init>(Lorg/w3c/dom/Document;)V

    return-void
.end method

.method public constructor <init>(Lorg/w3c/dom/Document;)V
    .registers 2

    invoke-direct {p0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMBuilder;->dom:Lorg/w3c/dom/Document;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMBuilder;->parent:Lorg/w3c/dom/Node;

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMBuilder;->parent:Lorg/w3c/dom/Node;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMBuilder;->dom:Lorg/w3c/dom/Document;

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->createTextNode(Ljava/lang/String;)Lorg/w3c/dom/Text;

    move-result-object p1

    invoke-interface {v0, p1}, Lorg/w3c/dom/Node;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void
.end method

.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMBuilder;->parent:Lorg/w3c/dom/Node;

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getParentNode()Lorg/w3c/dom/Node;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMBuilder;->parent:Lorg/w3c/dom/Node;

    return-void
.end method

.method public getDocument()Lorg/w3c/dom/Document;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMBuilder;->dom:Lorg/w3c/dom/Document;

    return-object v0
.end method

.method public ignorableWhitespace([CII)V
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMBuilder;->parent:Lorg/w3c/dom/Node;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMBuilder;->dom:Lorg/w3c/dom/Document;

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-interface {v1, v2}, Lorg/w3c/dom/Document;->createTextNode(Ljava/lang/String;)Lorg/w3c/dom/Text;

    move-result-object p1

    invoke-interface {v0, p1}, Lorg/w3c/dom/Node;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 7

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMBuilder;->dom:Lorg/w3c/dom/Document;

    invoke-interface {p2, p1, p3}, Lorg/w3c/dom/Document;->createElementNS(Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object p1

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMBuilder;->parent:Lorg/w3c/dom/Node;

    invoke-interface {p2, p1}, Lorg/w3c/dom/Node;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMBuilder;->parent:Lorg/w3c/dom/Node;

    const/4 p2, 0x0

    :goto_e
    invoke-interface {p4}, Lorg/xml/sax/Attributes;->getLength()I

    move-result p3

    if-ge p2, p3, :cond_26

    invoke-interface {p4, p2}, Lorg/xml/sax/Attributes;->getURI(I)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p4, p2}, Lorg/xml/sax/Attributes;->getQName(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p4, p2}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, p3, v0, v1}, Lorg/w3c/dom/Element;->setAttributeNS(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_e

    :cond_26
    return-void
.end method
