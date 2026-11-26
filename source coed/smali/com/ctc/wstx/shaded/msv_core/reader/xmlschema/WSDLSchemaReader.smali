###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.WSDLSchemaReader (com.ctc.wstx.shaded.msv_core.reader.xmlschema.WSDLSchemaReader)
.class public final Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLSchemaReader;
.super Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static read(Ljavax/xml/transform/Source;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController2;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/xpath/XPathExpressionException;,
            Ljavax/xml/transform/TransformerConfigurationException;,
            Ljavax/xml/transform/TransformerException;
        }
    .end annotation

    invoke-static {}, Ljavax/xml/transform/TransformerFactory;->newInstance()Ljavax/xml/transform/TransformerFactory;

    move-result-object p1

    new-instance v0, Ljavax/xml/transform/dom/DOMResult;

    invoke-direct {v0}, Ljavax/xml/transform/dom/DOMResult;-><init>()V

    invoke-virtual {p1}, Ljavax/xml/transform/TransformerFactory;->newTransformer()Ljavax/xml/transform/Transformer;

    move-result-object p1

    invoke-virtual {p1, p0, v0}, Ljavax/xml/transform/Transformer;->transform(Ljavax/xml/transform/Source;Ljavax/xml/transform/Result;)V

    invoke-virtual {v0}, Ljavax/xml/transform/dom/DOMResult;->getNode()Lorg/w3c/dom/Node;

    move-result-object p1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v1, p1

    check-cast v1, Lorg/w3c/dom/Document;

    invoke-interface {v1}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-interface {v1}, Lorg/w3c/dom/Node;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4e

    const/4 v3, 0x0

    :goto_28
    invoke-interface {v1}, Lorg/w3c/dom/NamedNodeMap;->getLength()I

    move-result v4

    if-ge v3, v4, :cond_4e

    invoke-interface {v1, v3}, Lorg/w3c/dom/NamedNodeMap;->item(I)Lorg/w3c/dom/Node;

    move-result-object v4

    check-cast v4, Lorg/w3c/dom/Attr;

    invoke-interface {v4}, Lorg/w3c/dom/Node;->getNamespaceURI()Ljava/lang/String;

    move-result-object v5

    const-string v6, "http://www.w3.org/2000/xmlns/"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4b

    invoke-interface {v4}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4}, Lorg/w3c/dom/Attr;->getValue()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4b
    add-int/lit8 v3, v3, 0x1

    goto :goto_28

    :cond_4e
    invoke-interface {p0}, Ljavax/xml/transform/Source;->getSystemId()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Ljavax/xml/xpath/XPathFactory;->newInstance()Ljavax/xml/xpath/XPathFactory;

    move-result-object v1

    invoke-virtual {v1}, Ljavax/xml/xpath/XPathFactory;->newXPath()Ljavax/xml/xpath/XPath;

    move-result-object v1

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLSchemaReader$SimpleNamespaceContext;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLSchemaReader$SimpleNamespaceContext;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLSchemaReader$1;)V

    invoke-interface {v1, v3}, Ljavax/xml/xpath/XPath;->setNamespaceContext(Ljavax/xml/namespace/NamespaceContext;)V

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    const-string v4, "//xs:schema"

    sget-object v5, Ljavax/xml/xpath/XPathConstants;->NODESET:Ljavax/xml/namespace/QName;

    invoke-interface {v1, v4, p1, v5}, Ljavax/xml/xpath/XPath;->evaluate(Ljava/lang/String;Ljava/lang/Object;Ljavax/xml/namespace/QName;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/w3c/dom/NodeList;

    :goto_72
    invoke-interface {p1}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v1

    if-ge v2, v1, :cond_a3

    invoke-interface {p1, v2}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v1

    check-cast v1, Lorg/w3c/dom/Element;

    const-string v4, "targetNamespace"

    invoke-interface {v1, v4}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "#"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/EmbeddedSchema;

    invoke-direct {v6, v5, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/EmbeddedSchema;-><init>(Ljava/lang/String;Lorg/w3c/dom/Element;)V

    invoke-virtual {v3, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_72

    :cond_a3
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLGrammarReaderController;

    invoke-direct {p1, p2, p0, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLGrammarReaderController;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController2;Ljava/lang/String;Ljava/util/Map;)V

    new-instance p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->setAdditionalNamespaceMap(Ljava/util/Map;)V

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;

    invoke-direct {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;)V

    invoke-virtual {v3}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_bd
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_dd

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/EmbeddedSchema;

    new-instance v0, Ljavax/xml/transform/dom/DOMSource;

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/EmbeddedSchema;->getSchemaElement()Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-direct {v0, v1}, Ljavax/xml/transform/dom/DOMSource;-><init>(Lorg/w3c/dom/Node;)V

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/EmbeddedSchema;->getSystemId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljavax/xml/transform/dom/DOMSource;->setSystemId(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;->parse(Ljavax/xml/transform/Source;)V

    goto :goto_bd

    :cond_dd
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/MultiSchemaReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    move-result-object p0

    return-object p0
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.WSDLSchemaReader.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.xmlschema.WSDLSchemaReader$1)
.class synthetic Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLSchemaReader$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.WSDLSchemaReader.SimpleNamespaceContext (com.ctc.wstx.shaded.msv_core.reader.xmlschema.WSDLSchemaReader$SimpleNamespaceContext)
.class final Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLSchemaReader$SimpleNamespaceContext;
.super Ljava/lang/Object;

# interfaces
.implements Ljavax/xml/namespace/NamespaceContext;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SimpleNamespaceContext"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLSchemaReader$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/WSDLSchemaReader$SimpleNamespaceContext;-><init>()V

    return-void
.end method


# virtual methods
.method public getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, "xs"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    const-string p1, "http://www.w3.org/2001/XMLSchema"

    return-object p1

    :cond_b
    const/4 p1, 0x0

    return-object p1
.end method

.method public getPrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, "http://www.w3.org/2001/XMLSchema"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    const-string p1, "xs"

    return-object p1

    :cond_b
    const/4 p1, 0x0

    return-object p1
.end method

.method public getPrefixes(Ljava/lang/String;)Ljava/util/Iterator;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "http://www.w3.org/2001/XMLSchema"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    const-string p1, "xs"

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_12
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    return-object p1
.end method
