###### Class com.ctc.wstx.shaded.msv_core.relaxns.reader.NamespaceState (com.ctc.wstx.shaded.msv_core.relaxns.reader.NamespaceState)
.class public Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/State;


# instance fields
.field private bailOut:Z

.field private inlineModuleExpected:Z

.field moduleReader:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;

.field private namespace:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->inlineModuleExpected:Z

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->bailOut:Z

    return-void
.end method

.method public static synthetic access$100(Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->getSchema(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;)V

    return-void
.end method

.method private getSchema(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;)V
    .registers 4

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;->getSchema()Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;

    move-result-object p1

    if-nez p1, :cond_12

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->setErrorFlag()V

    new-instance p1, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoredSchema;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoredSchema;-><init>()V

    :cond_12
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->getReader()Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;

    move-result-object v0

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;->moduleMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->namespace:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public endDocument()V
    .registers 2

    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0}, Ljava/lang/Error;-><init>()V

    throw v0
.end method

.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->inlineModuleExpected:Z

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string p2, "RELAXNSReader.InlineModuleNotFound"

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    :cond_b
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->popState()V

    return-void
.end method

.method public getReader()Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;

    return-object v0
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->bailOut:Z

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;

    invoke-direct {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;-><init>()V

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;)V

    invoke-virtual {v0, v1, p0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pushState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V

    return-void

    :cond_1a
    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    iget-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->inlineModuleExpected:Z

    if-nez p1, :cond_2d

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string p2, "GrammarReader.MalplacedElement"

    invoke-virtual {p1, p2, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->bailOut:Z

    return-void

    :cond_2d
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->moduleReader:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;

    invoke-interface {p1}, Lorg/xml/sax/ContentHandler;->startDocument()V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->moduleReader:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/xml/sax/ContentHandler;->setDocumentLocator(Lorg/xml/sax/Locator;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->prefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    new-instance p2, Ljava/util/Vector;

    invoke-direct {p2}, Ljava/util/Vector;-><init>()V

    :goto_46
    instance-of p3, p1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;

    if-eqz p3, :cond_54

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;

    iget-object p3, p1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;->prefix:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;->previous:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    goto :goto_46

    :cond_54
    const/4 p1, 0x0

    const/4 p3, 0x0

    :goto_56
    invoke-virtual {p2}, Ljava/util/Vector;->size()I

    move-result p4

    if-ge p3, p4, :cond_72

    invoke-virtual {p2, p3}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->moduleReader:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->prefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    invoke-interface {v1, p4}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;->resolve(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p4, v1}, Lorg/xml/sax/ContentHandler;->startPrefixMapping(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_56

    :cond_72
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->moduleReader:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;

    invoke-interface {p2, v3, v4, v5, v6}, Lorg/xml/sax/ContentHandler;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState$CutInFilter;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState$CutInFilter;-><init>(Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState$1;)V

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->moduleReader:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;

    invoke-virtual {p2, p3}, Lorg/xml/sax/helpers/XMLFilterImpl;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {p3, p2}, Lorg/xml/sax/helpers/XMLFilterImpl;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->inlineModuleExpected:Z

    return-void
.end method

.method public startSelf()V
    .registers 5

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startSelf()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "name"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->namespace:Ljava/lang/String;

    if-nez v0, :cond_19

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v2, "GrammarReader.MissingAttribute"

    const-string v3, "namespace"

    invoke-virtual {v0, v2, v3, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_19
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->getReader()Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;

    move-result-object v0

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;->moduleMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->namespace:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v1, "RELAXNSReader.NamespaceCollision"

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->namespace:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_33
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "validation"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "false"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->getReader()Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;

    move-result-object v0

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;->moduleMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->namespace:Ljava/lang/String;

    new-instance v2, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoredSchema;

    invoke-direct {v2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoredSchema;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_56
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "language"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_62

    const-string v0, "http://www.xml.gr.jp/xmlns/relaxCore"

    :cond_62
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->getReader()Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;

    move-result-object v1

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->namespace:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;->getIslandSchemaReader(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->moduleReader:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;

    const/4 v2, 0x1

    if-nez v1, :cond_7b

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v3, "RELAXNSReader.UnknownLanguage"

    invoke-virtual {v1, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    iput-boolean v2, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->bailOut:Z

    return-void

    :cond_7b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "moduleLocation"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_cf

    :try_start_85
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {v1, p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->resolveLocation(Lcom/ctc/wstx/shaded/msv_core/reader/State;Ljava/lang/String;)Lorg/xml/sax/InputSource;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parserFactory:Ljavax/xml/parsers/SAXParserFactory;

    invoke-virtual {v1}, Ljavax/xml/parsers/SAXParserFactory;->newSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v1

    invoke-virtual {v1}, Ljavax/xml/parsers/SAXParser;->getXMLReader()Lorg/xml/sax/XMLReader;

    move-result-object v1

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->moduleReader:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;

    invoke-interface {v1, v2}, Lorg/xml/sax/XMLReader;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    invoke-interface {v1, v0}, Lorg/xml/sax/XMLReader;->parse(Lorg/xml/sax/InputSource;)V
    :try_end_9f
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_85 .. :try_end_9f} :catch_a4
    .catch Ljava/io/IOException; {:try_start_85 .. :try_end_9f} :catch_a2
    .catch Lorg/xml/sax/SAXException; {:try_start_85 .. :try_end_9f} :catch_a0
    .catch Lcom/ctc/wstx/shaded/msv_core/reader/AbortException; {:try_start_85 .. :try_end_9f} :catch_c9

    goto :goto_c9

    :catch_a0
    move-exception v0

    goto :goto_a6

    :catch_a2
    move-exception v0

    goto :goto_b2

    :catch_a4
    move-exception v0

    goto :goto_be

    :goto_a6
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->getLocation()Lorg/xml/sax/Locator;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error(Lorg/xml/sax/SAXException;Lorg/xml/sax/Locator;)V

    goto :goto_c9

    :goto_b2
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->getLocation()Lorg/xml/sax/Locator;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error(Ljava/io/IOException;Lorg/xml/sax/Locator;)V

    goto :goto_c9

    :goto_be
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->getLocation()Lorg/xml/sax/Locator;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error(Ljavax/xml/parsers/ParserConfigurationException;Lorg/xml/sax/Locator;)V

    :catch_c9
    :goto_c9
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->moduleReader:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->getSchema(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;)V

    return-void

    :cond_cf
    iput-boolean v2, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->inlineModuleExpected:Z

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.relaxns.reader.NamespaceState.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.relaxns.reader.NamespaceState$1)
.class synthetic Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.ctc.wstx.shaded.msv_core.relaxns.reader.NamespaceState.CutInFilter (com.ctc.wstx.shaded.msv_core.relaxns.reader.NamespaceState$CutInFilter)
.class Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState$CutInFilter;
.super Lorg/xml/sax/helpers/XMLFilterImpl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "CutInFilter"
.end annotation


# instance fields
.field private depth:I

.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;


# direct methods
.method private constructor <init>(Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState$CutInFilter;->this$0:Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;

    invoke-direct {p0}, Lorg/xml/sax/helpers/XMLFilterImpl;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState$CutInFilter;->depth:I

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState$CutInFilter;-><init>(Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;)V

    return-void
.end method


# virtual methods
.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3}, Lorg/xml/sax/helpers/XMLFilterImpl;->endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState$CutInFilter;->depth:I

    if-nez p1, :cond_1d

    invoke-super {p0}, Lorg/xml/sax/helpers/XMLFilterImpl;->endDocument()V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState$CutInFilter;->this$0:Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->getReader()Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;

    move-result-object p1

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState$CutInFilter;->this$0:Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;

    invoke-virtual {p1, p2}, Lorg/xml/sax/helpers/XMLFilterImpl;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState$CutInFilter;->this$0:Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;

    iget-object p2, p1, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->moduleReader:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;

    invoke-static {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;->access$100(Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;)V

    return-void

    :cond_1d
    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState$CutInFilter;->depth:I

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState$CutInFilter;->depth:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState$CutInFilter;->depth:I

    invoke-super {p0, p1, p2, p3, p4}, Lorg/xml/sax/helpers/XMLFilterImpl;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    return-void
.end method
