###### Class com.ctc.wstx.shaded.msv_core.writer.ContentHandlerAdaptor (com.ctc.wstx.shaded.msv_core.writer.ContentHandlerAdaptor)
.class public Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xml/sax/DocumentHandler;


# instance fields
.field private final attAdapter:Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor$AttributeListAdapter;

.field private final atts:Lorg/xml/sax/helpers/AttributesImpl;

.field private final contentHandler:Lorg/xml/sax/ContentHandler;

.field private final nameParts:[Ljava/lang/String;

.field private final namespaces:Z

.field private final nsSupport:Lorg/xml/sax/helpers/NamespaceSupport;

.field private final prefixes:Z


# direct methods
.method public constructor <init>(Lorg/xml/sax/ContentHandler;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-direct {v0}, Lorg/xml/sax/helpers/NamespaceSupport;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->nsSupport:Lorg/xml/sax/helpers/NamespaceSupport;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor$AttributeListAdapter;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor$AttributeListAdapter;-><init>(Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->attAdapter:Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor$AttributeListAdapter;

    new-instance v0, Lorg/xml/sax/helpers/AttributesImpl;

    invoke-direct {v0}, Lorg/xml/sax/helpers/AttributesImpl;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->atts:Lorg/xml/sax/helpers/AttributesImpl;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->namespaces:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->prefixes:Z

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->nameParts:[Ljava/lang/String;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->contentHandler:Lorg/xml/sax/ContentHandler;

    return-void
.end method

.method public static synthetic access$000(Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;)Lorg/xml/sax/helpers/AttributesImpl;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->atts:Lorg/xml/sax/helpers/AttributesImpl;

    return-object p0
.end method

.method private processName(Ljava/lang/String;Z)[Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->nsSupport:Lorg/xml/sax/helpers/NamespaceSupport;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->nameParts:[Ljava/lang/String;

    invoke-virtual {v0, p1, v1, p2}, Lorg/xml/sax/helpers/NamespaceSupport;->processName(Ljava/lang/String;[Ljava/lang/String;Z)[Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1d

    const/4 p2, 0x3

    new-array p2, p2, [Ljava/lang/String;

    const/4 v0, 0x2

    invoke-virtual {p1}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p2, v0

    const-string v0, "Undeclared prefix: "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->reportError(Ljava/lang/String;)V

    :cond_1d
    return-object p2
.end method


# virtual methods
.method public characters([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->contentHandler:Lorg/xml/sax/ContentHandler;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2, p3}, Lorg/xml/sax/ContentHandler;->characters([CII)V

    :cond_7
    return-void
.end method

.method public endDocument()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->contentHandler:Lorg/xml/sax/ContentHandler;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lorg/xml/sax/ContentHandler;->endDocument()V

    :cond_7
    return-void
.end method

.method public endElement(Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->processName(Ljava/lang/String;Z)[Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->contentHandler:Lorg/xml/sax/ContentHandler;

    if-eqz v1, :cond_2c

    aget-object v0, p1, v0

    const/4 v2, 0x1

    aget-object v2, p1, v2

    const/4 v3, 0x2

    aget-object p1, p1, v3

    invoke-interface {v1, v0, v2, p1}, Lorg/xml/sax/ContentHandler;->endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->nsSupport:Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-virtual {p1}, Lorg/xml/sax/helpers/NamespaceSupport;->getDeclaredPrefixes()Ljava/util/Enumeration;

    move-result-object p1

    :goto_1a
    invoke-interface {p1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_2c

    invoke-interface {p1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->contentHandler:Lorg/xml/sax/ContentHandler;

    invoke-interface {v1, v0}, Lorg/xml/sax/ContentHandler;->endPrefixMapping(Ljava/lang/String;)V

    goto :goto_1a

    :cond_2c
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->nsSupport:Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-virtual {p1}, Lorg/xml/sax/helpers/NamespaceSupport;->popContext()V

    return-void
.end method

.method public ignorableWhitespace([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->contentHandler:Lorg/xml/sax/ContentHandler;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2, p3}, Lorg/xml/sax/ContentHandler;->ignorableWhitespace([CII)V

    :cond_7
    return-void
.end method

.method public processingInstruction(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->contentHandler:Lorg/xml/sax/ContentHandler;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Lorg/xml/sax/ContentHandler;->processingInstruction(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method public reportError(Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    new-instance v0, Lorg/xml/sax/SAXParseException;

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    throw v0
.end method

.method public setDocumentLocator(Lorg/xml/sax/Locator;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->contentHandler:Lorg/xml/sax/ContentHandler;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1}, Lorg/xml/sax/ContentHandler;->setDocumentLocator(Lorg/xml/sax/Locator;)V

    :cond_7
    return-void
.end method

.method public startDocument()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->contentHandler:Lorg/xml/sax/ContentHandler;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lorg/xml/sax/ContentHandler;->startDocument()V

    :cond_7
    return-void
.end method

.method public startElement(Ljava/lang/String;Lorg/xml/sax/AttributeList;)V
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->nsSupport:Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-virtual {v2}, Lorg/xml/sax/helpers/NamespaceSupport;->pushContext()V

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->atts:Lorg/xml/sax/helpers/AttributesImpl;

    invoke-virtual {v2}, Lorg/xml/sax/helpers/AttributesImpl;->clear()V

    invoke-interface {v1}, Lorg/xml/sax/AttributeList;->getLength()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_15
    const/4 v6, 0x2

    const-string v7, "xmlns"

    const/4 v8, 0x1

    if-ge v4, v2, :cond_73

    invoke-interface {v1, v4}, Lorg/xml/sax/AttributeList;->getName(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v1, v4}, Lorg/xml/sax/AttributeList;->getType(I)Ljava/lang/String;

    move-result-object v14

    invoke-interface {v1, v4}, Lorg/xml/sax/AttributeList;->getValue(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v9, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_61

    const/16 v5, 0x3a

    invoke-virtual {v9, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    const/4 v6, -0x1

    if-ne v5, v6, :cond_39

    const-string v5, ""

    goto :goto_3f

    :cond_39
    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v9, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    :goto_3f
    iget-object v6, v0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->nsSupport:Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-virtual {v6, v5, v15}, Lorg/xml/sax/helpers/NamespaceSupport;->declarePrefix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_58

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Illegal Namespace prefix: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->reportError(Ljava/lang/String;)V

    :cond_58
    iget-object v6, v0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->contentHandler:Lorg/xml/sax/ContentHandler;

    if-eqz v6, :cond_5f

    invoke-interface {v6, v5, v15}, Lorg/xml/sax/ContentHandler;->startPrefixMapping(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5f
    const/4 v5, 0x1

    goto :goto_70

    :cond_61
    invoke-direct {v0, v9, v8}, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->processName(Ljava/lang/String;Z)[Ljava/lang/String;

    move-result-object v7

    iget-object v10, v0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->atts:Lorg/xml/sax/helpers/AttributesImpl;

    aget-object v11, v7, v3

    aget-object v12, v7, v8

    aget-object v13, v7, v6

    invoke-virtual/range {v10 .. v15}, Lorg/xml/sax/helpers/AttributesImpl;->addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_70
    add-int/lit8 v4, v4, 0x1

    goto :goto_15

    :cond_73
    if-eqz v5, :cond_9f

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->atts:Lorg/xml/sax/helpers/AttributesImpl;

    invoke-virtual {v1}, Lorg/xml/sax/helpers/AttributesImpl;->getLength()I

    move-result v1

    const/4 v2, 0x0

    :goto_7c
    if-ge v2, v1, :cond_9f

    iget-object v4, v0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->atts:Lorg/xml/sax/helpers/AttributesImpl;

    invoke-virtual {v4, v2}, Lorg/xml/sax/helpers/AttributesImpl;->getQName(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_9c

    invoke-direct {v0, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->processName(Ljava/lang/String;Z)[Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->atts:Lorg/xml/sax/helpers/AttributesImpl;

    aget-object v9, v4, v3

    invoke-virtual {v5, v2, v9}, Lorg/xml/sax/helpers/AttributesImpl;->setURI(ILjava/lang/String;)V

    iget-object v5, v0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->atts:Lorg/xml/sax/helpers/AttributesImpl;

    aget-object v4, v4, v8

    invoke-virtual {v5, v2, v4}, Lorg/xml/sax/helpers/AttributesImpl;->setLocalName(ILjava/lang/String;)V

    :cond_9c
    add-int/lit8 v2, v2, 0x1

    goto :goto_7c

    :cond_9f
    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->contentHandler:Lorg/xml/sax/ContentHandler;

    if-eqz v1, :cond_b6

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v3}, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->processName(Ljava/lang/String;Z)[Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->contentHandler:Lorg/xml/sax/ContentHandler;

    aget-object v3, v1, v3

    aget-object v4, v1, v8

    aget-object v1, v1, v6

    iget-object v5, v0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->atts:Lorg/xml/sax/helpers/AttributesImpl;

    invoke-interface {v2, v3, v4, v1, v5}, Lorg/xml/sax/ContentHandler;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    :cond_b6
    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.writer.ContentHandlerAdaptor.AttributeListAdapter (com.ctc.wstx.shaded.msv_core.writer.ContentHandlerAdaptor$AttributeListAdapter)
.class final Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor$AttributeListAdapter;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xml/sax/Attributes;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "AttributeListAdapter"
.end annotation


# instance fields
.field private qAtts:Lorg/xml/sax/AttributeList;

.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor$AttributeListAdapter;->this$0:Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getIndex(Ljava/lang/String;)I
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor$AttributeListAdapter;->this$0:Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;->access$000(Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor;)Lorg/xml/sax/helpers/AttributesImpl;

    move-result-object v0

    invoke-virtual {v0}, Lorg/xml/sax/helpers/AttributesImpl;->getLength()I

    move-result v0

    const/4 v1, 0x0

    :goto_b
    if-ge v1, v0, :cond_1d

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor$AttributeListAdapter;->qAtts:Lorg/xml/sax/AttributeList;

    invoke-interface {v2, v1}, Lorg/xml/sax/AttributeList;->getName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    return v1

    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_1d
    const/4 p1, -0x1

    return p1
.end method

.method public getIndex(Ljava/lang/String;Ljava/lang/String;)I
    .registers 3

    const/4 p1, -0x1

    return p1
.end method

.method public getLength()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor$AttributeListAdapter;->qAtts:Lorg/xml/sax/AttributeList;

    invoke-interface {v0}, Lorg/xml/sax/AttributeList;->getLength()I

    move-result v0

    return v0
.end method

.method public getLocalName(I)Ljava/lang/String;
    .registers 2

    const-string p1, ""

    return-object p1
.end method

.method public getQName(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor$AttributeListAdapter;->qAtts:Lorg/xml/sax/AttributeList;

    invoke-interface {v0, p1}, Lorg/xml/sax/AttributeList;->getName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getType(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor$AttributeListAdapter;->qAtts:Lorg/xml/sax/AttributeList;

    invoke-interface {v0, p1}, Lorg/xml/sax/AttributeList;->getType(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getType(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor$AttributeListAdapter;->qAtts:Lorg/xml/sax/AttributeList;

    invoke-interface {v0, p1}, Lorg/xml/sax/AttributeList;->getType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getType(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/4 p1, 0x0

    return-object p1
.end method

.method public getURI(I)Ljava/lang/String;
    .registers 2

    const-string p1, ""

    return-object p1
.end method

.method public getValue(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor$AttributeListAdapter;->qAtts:Lorg/xml/sax/AttributeList;

    invoke-interface {v0, p1}, Lorg/xml/sax/AttributeList;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor$AttributeListAdapter;->qAtts:Lorg/xml/sax/AttributeList;

    invoke-interface {v0, p1}, Lorg/xml/sax/AttributeList;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/4 p1, 0x0

    return-object p1
.end method

.method public setAttributeList(Lorg/xml/sax/AttributeList;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/ContentHandlerAdaptor$AttributeListAdapter;->qAtts:Lorg/xml/sax/AttributeList;

    return-void
.end method
