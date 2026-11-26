###### Class com.ctc.wstx.shaded.msv_core.reader.dtd.DTDReader (com.ctc.wstx.shaded.msv_core.reader.dtd.DTDReader)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;


# static fields
.field protected static final ABANDON_URI_SNIFFING:Ljava/lang/String; = "*"

.field public static final ERR_UNDECLARED_PREFIX:Ljava/lang/String; = "DTDReader.UndeclaredPrefix"

.field public static final ERR_UNDEFINED_ELEMENT:Ljava/lang/String; = "DTDReader.UndefinedElement"

.field public static final WRN_ATTEMPT_TO_USE_NAMESPACE:Ljava/lang/String; = "DTDReader.Warning.AttemptToUseNamespace"


# instance fields
.field protected final CONNECTOR_UNKNOWN:S

.field protected final attributeDecls:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field protected connectorType:S

.field protected contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field protected contextStack:Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;

.field protected final controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

.field private datatypeLibrary:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

.field private final declaredLocations:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Lorg/xml/sax/Locator;",
            ">;"
        }
    .end annotation
.end field

.field protected final elementDecls:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field protected final grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

.field protected locator:Lorg/xml/sax/Locator;

.field protected final namespaces:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private reportedXmlnsWarning:Z


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ngimpl/DataTypeLibraryImpl;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ngimpl/DataTypeLibraryImpl;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->datatypeLibrary:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->createInitialNamespaceMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->namespaces:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->elementDecls:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->attributeDecls:Ljava/util/Map;

    const/16 v0, -0x3e7

    iput-short v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->CONNECTOR_UNKNOWN:S

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->reportedXmlnsWarning:Z

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->declaredLocations:Ljava/util/Map;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    return-void
.end method

.method public static final createInitialNamespaceMap()Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    const-string v2, "http://www.w3.org/XML/1998/namespace"

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const-string v2, "xml"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private getPossibleNamespaces(Ljava/lang/String;)Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->namespaces:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-nez v0, :cond_14

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->namespaces:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_14
    return-object v0
.end method

.method public static parse(Lorg/xml/sax/InputSource;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;-><init>()V

    invoke-static {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->parse(Lorg/xml/sax/InputSource;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Lorg/xml/sax/InputSource;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;

    invoke-direct {v1, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;

    invoke-direct {p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;-><init>()V

    invoke-virtual {p2, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->setDtdHandler(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;)V

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->setEntityResolver(Lorg/xml/sax/EntityResolver;)V

    invoke-virtual {p2, p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->parse(Lorg/xml/sax/InputSource;)V

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    move-result-object p0
    :try_end_18
    .catch Lorg/xml/sax/SAXParseException; {:try_start_1 .. :try_end_18} :catch_24
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_18} :catch_19

    return-object p0

    :catch_19
    move-exception p0

    const/4 p2, 0x0

    new-array p2, p2, [Lorg/xml/sax/Locator;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, p2, v1, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;->error([Lorg/xml/sax/Locator;Ljava/lang/String;Ljava/lang/Exception;)V

    :catch_24
    return-object v0
.end method


# virtual methods
.method public attributeDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;SLjava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const-string v0, "xmlns"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_3f

    iget-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->reportedXmlnsWarning:Z

    if-nez p1, :cond_1f

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->locator:Lorg/xml/sax/Locator;

    new-array p4, v3, [Lorg/xml/sax/Locator;

    aput-object p3, p4, v2

    const-string p3, "DTDReader.Warning.AttemptToUseNamespace"

    invoke-static {p3}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/Localizer;->localize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p4, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->warning([Lorg/xml/sax/Locator;Ljava/lang/String;)V

    :cond_1f
    iput-boolean v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->reportedXmlnsWarning:Z

    if-nez p6, :cond_25

    const-string p6, "*"

    :cond_25
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_32

    const-string p1, ""

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->getPossibleNamespaces(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    goto :goto_3b

    :cond_32
    const/4 p1, 0x6

    invoke-virtual {p2, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->getPossibleNamespaces(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    :goto_3b
    invoke-interface {p1, p6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void

    :cond_3f
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->attributeDecls:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    if-nez v0, :cond_53

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->attributeDecls:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_53
    invoke-virtual/range {p0 .. p6}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->createAttributeBody(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;SLjava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    move-object p3, p2

    move-object p2, p0

    new-instance p4, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$AttModel;

    const/4 p6, 0x3

    if-ne p5, p6, :cond_5f

    const/4 v2, 0x1

    :cond_5f
    invoke-direct {p4, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$AttModel;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Z)V

    invoke-virtual {p0, p4}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->setDeclaredLocationOf(Ljava/lang/Object;)V

    invoke-interface {v0, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public characters([CII)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public childElement(Ljava/lang/String;S)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->namedPatterns:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->processOccurs(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;S)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iget-short p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->connectorType:S

    const/16 v0, -0x3e7

    if-ne p2, v0, :cond_1f

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-nez p2, :cond_19

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void

    :cond_19
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1

    :cond_1f
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->combineToContentModel(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-void
.end method

.method public combineToContentModel(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 4

    iget-short v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->connectorType:S

    if-eqz v0, :cond_1a

    const/4 v1, 0x1

    if-ne v0, v1, :cond_14

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void

    :cond_14
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1

    :cond_1a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method public comment(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public connector(S)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-short v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->connectorType:S

    const/16 v1, -0x3e7

    if-ne v0, v1, :cond_9

    iput-short p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->connectorType:S

    return-void

    :cond_9
    if-ne v0, p1, :cond_c

    return-void

    :cond_c
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public createAttributeBody(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;SLjava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->createDatatype(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object p1

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    const-string v0, ""

    invoke-direct {p2, v0, p3}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p3, 0x0

    if-eqz p4, :cond_2a

    sget-object p5, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/4 p6, 0x0

    :goto_11
    array-length v0, p4

    if-ge p6, v0, :cond_29

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    aget-object v1, p4, p6

    invoke-interface {p1, v1, p3}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createValue(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/util/StringPair;Ljava/lang/Object;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v1

    invoke-virtual {v0, p5, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p5

    add-int/lit8 p6, p6, 0x1

    goto :goto_11

    :cond_29
    return-object p5

    :cond_2a
    const/4 p4, 0x2

    if-ne p5, p4, :cond_3a

    iget-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object p4, p4, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-interface {p1, p6, p3}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p4, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createValue(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/util/StringPair;Ljava/lang/Object;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1

    :cond_3a
    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object p3, p3, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {p3, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createData(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public createDatatype(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;
    .registers 3

    :try_start_0
    const-string v0, "CDATA"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->datatypeLibrary:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    const-string v0, "normalizedString"

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;->createDatatype(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object p1

    return-object p1

    :catch_11
    move-exception p1

    goto :goto_2b

    :cond_13
    const-string v0, "ENUMERATION"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->datatypeLibrary:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    const-string v0, "token"

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;->createDatatype(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object p1

    return-object p1

    :cond_24
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->datatypeLibrary:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;->createDatatype(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object p1
    :try_end_2a
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_0 .. :try_end_2a} :catch_11

    return-object p1

    :goto_2b
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    new-instance p1, Ljava/lang/InternalError;

    invoke-direct {p1}, Ljava/lang/InternalError;-><init>()V

    throw p1
.end method

.method public createElementDeclaration(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;
    .registers 10

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->attributeDecls:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eqz v0, :cond_4b

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$AttModel;

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    const/4 v6, 0x1

    invoke-virtual {p0, v3, v6}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->getNameClass(Ljava/lang/String;Z)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v3

    iget-object v6, v4, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$AttModel;->value:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/4 v7, 0x0

    invoke-virtual {v5, v3, v6, v7}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v3

    iget-boolean v4, v4, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$AttModel;->required:Z

    if-nez v4, :cond_42

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {v4, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createOptional(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v3

    :cond_42
    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {v4, v1, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v1

    goto :goto_14

    :cond_4b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->namedPatterns:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object v0

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/ElementPattern;

    const/4 v3, 0x0

    invoke-virtual {p0, p1, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->getNameClass(Ljava/lang/String;Z)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v3

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->elementDecls:Ljava/util/Map;

    invoke-interface {v5, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v4, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    invoke-direct {v2, v3, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/ElementPattern;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iput-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->declaredLocations:Ljava/util/Map;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v1

    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public createElementDeclarations()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 5

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->elementDecls:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->createElementDeclaration(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object v2

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {v3, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    goto :goto_c

    :cond_25
    return-object v0
.end method

.method public endCDATA()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public endContentModel(Ljava/lang/String;S)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eqz v0, :cond_3c

    if-eqz p2, :cond_22

    const/4 v1, 0x2

    if-eq p2, v1, :cond_a

    goto :goto_26

    :cond_a
    sget-object p2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eq v0, p2, :cond_1d

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {p2, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createZeroOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createMixed(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p2

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    goto :goto_26

    :cond_1d
    sget-object p2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->anyString:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    goto :goto_26

    :cond_22
    sget-object p2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :goto_26
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->namedPatterns:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->setDeclaredLocationOf(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->elementDecls:Ljava/util/Map;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void

    :cond_3c
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public endDTD()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->createElementDeclarations()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->getAnyExp()Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object v1

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {v2, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createZeroOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createMixed(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v2

    iput-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iput-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->namedPatterns:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->getAll()[Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_22
    array-length v3, v0

    if-ge v2, v3, :cond_47

    aget-object v3, v0, v2

    iget-object v4, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-nez v4, :cond_44

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->locator:Lorg/xml/sax/Locator;

    const/4 v6, 0x1

    new-array v7, v6, [Lorg/xml/sax/Locator;

    aput-object v5, v7, v1

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v3, v5, v1

    const-string v3, "DTDReader.UndefinedElement"

    invoke-static {v3, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/Localizer;->localize(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    invoke-virtual {v4, v7, v3, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error([Lorg/xml/sax/Locator;Ljava/lang/String;Ljava/lang/Exception;)V

    :cond_44
    add-int/lit8 v2, v2, 0x1

    goto :goto_22

    :cond_47
    return-void
.end method

.method public endModelGroup(S)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->processOccurs(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;S)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contextStack:Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-short v2, v0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;->connectorType:S

    iput-short v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->connectorType:S

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;->previous:Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contextStack:Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;

    if-nez v1, :cond_19

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void

    :cond_19
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->combineToContentModel(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-void
.end method

.method public error(Lorg/xml/sax/SAXParseException;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error(Lorg/xml/sax/SAXParseException;)V

    return-void
.end method

.method public externalGeneralEntityDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public externalParameterEntityDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public fatalError(Lorg/xml/sax/SAXParseException;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->fatalError(Lorg/xml/sax/SAXParseException;)V

    return-void
.end method

.method public final getAnyExp()Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->namedPatterns:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;

    const-string v1, "$  all  $"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object v0

    return-object v0
.end method

.method public getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->declaredLocations:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/xml/sax/Locator;

    return-object p1
.end method

.method public getNameClass(Ljava/lang/String;Z)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 11

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->splitQName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    aget-object v1, p1, v0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1a

    if-eqz p2, :cond_1a

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    aget-object v0, p1, v0

    aget-object p1, p1, v2

    invoke-direct {p2, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    :cond_1a
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->namespaces:Ljava/util/Map;

    aget-object v1, p1, v0

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Set;

    if-nez p2, :cond_54

    aget-object p2, p1, v0

    const-string v1, ""

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_38

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    aget-object p1, p1, v2

    invoke-direct {p2, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    :cond_38
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->locator:Lorg/xml/sax/Locator;

    new-array v3, v2, [Lorg/xml/sax/Locator;

    aput-object v1, v3, v0

    const-string v1, "DTDReader.UndeclaredPrefix"

    aget-object v0, p1, v0

    invoke-static {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/Localizer;->localize(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p2, v3, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error([Lorg/xml/sax/Locator;Ljava/lang/String;Ljava/lang/Exception;)V

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/grammar/dtd/LocalNameClass;

    aget-object p1, p1, v2

    invoke-direct {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/dtd/LocalNameClass;-><init>(Ljava/lang/String;)V

    return-object p2

    :cond_54
    const-string v1, "*"

    invoke-interface {p2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_64

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/grammar/dtd/LocalNameClass;

    aget-object p1, p1, v2

    invoke-direct {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/dtd/LocalNameClass;-><init>(Ljava/lang/String;)V

    return-object p2

    :cond_64
    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {p2, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    aget-object v0, v1, v0

    aget-object v4, p1, v2

    invoke-direct {v3, v0, v4}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    :goto_7a
    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result v4

    if-ge v0, v4, :cond_92

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    aget-object v6, v1, v0

    aget-object v7, p1, v2

    invoke-direct {v5, v6, v7}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v4, v3, v5}, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    add-int/lit8 v0, v0, 0x1

    move-object v3, v4

    goto :goto_7a

    :cond_92
    return-object v3
.end method

.method public getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->hadError()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    return-object v0
.end method

.method public ignorableWhitespace([CII)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public internalGeneralEntityDecl(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public internalParameterEntityDecl(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public isUnparsedEntity(Ljava/lang/String;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public mixedElement(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eqz v0, :cond_15

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->namedPatterns:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    invoke-virtual {v2, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void

    :cond_15
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public notationDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public processOccurs(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;S)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 4

    if-eqz p2, :cond_24

    const/4 v0, 0x1

    if-eq p2, v0, :cond_1b

    const/4 v0, 0x2

    if-eq p2, v0, :cond_12

    const/4 v0, 0x3

    if-ne p2, v0, :cond_c

    return-object p1

    :cond_c
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1

    :cond_12
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createOptional(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1

    :cond_1b
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createOneOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1

    :cond_24
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createZeroOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public processingInstruction(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public resolveNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public setDatatypeLibrary(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->datatypeLibrary:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    return-void
.end method

.method public setDeclaredLocationOf(Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->declaredLocations:Ljava/util/Map;

    new-instance v1, Lorg/xml/sax/helpers/LocatorImpl;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->locator:Lorg/xml/sax/Locator;

    invoke-direct {v1, v2}, Lorg/xml/sax/helpers/LocatorImpl;-><init>(Lorg/xml/sax/Locator;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setDocumentLocator(Lorg/xml/sax/Locator;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->locator:Lorg/xml/sax/Locator;

    return-void
.end method

.method public splitQName(Ljava/lang/String;)[Ljava/lang/String;
    .registers 4

    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_f

    const-string v0, ""

    filled-new-array {v0, p1}, [Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_f
    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v1, p1}, [Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public startCDATA()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public startContentModel(Ljava/lang/String;S)V
    .registers 3

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-nez p1, :cond_1b

    const/4 p1, 0x2

    if-ne p2, p1, :cond_b

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :cond_b
    const/4 p1, 0x1

    if-ne p2, p1, :cond_14

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->getAnyExp()Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :cond_14
    if-nez p2, :cond_1a

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :cond_1a
    return-void

    :cond_1b
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public startDTD(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public startModelGroup()V
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contextStack:Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-short v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->connectorType:S

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;S)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contextStack:Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/16 v0, -0x3e7

    iput-short v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->connectorType:S

    return-void
.end method

.method public unparsedEntityDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public warning(Lorg/xml/sax/SAXParseException;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->warning(Lorg/xml/sax/SAXParseException;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.dtd.DTDReader.AttModel (com.ctc.wstx.shaded.msv_core.reader.dtd.DTDReader$AttModel)
.class Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$AttModel;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AttModel"
.end annotation


# instance fields
.field required:Z

.field value:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$AttModel;->value:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-boolean p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$AttModel;->required:Z

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.dtd.DTDReader.Context (com.ctc.wstx.shaded.msv_core.reader.dtd.DTDReader$Context)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Context"
.end annotation


# instance fields
.field final connectorType:S

.field final exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field final previous:Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;

.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;S)V
    .registers 5

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-short p4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;->connectorType:S

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;->previous:Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader$Context;

    return-void
.end method
