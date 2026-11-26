###### Class com.ctc.wstx.shaded.msv_core.relaxns.reader.RELAXNSReader (com.ctc.wstx.shaded.msv_core.relaxns.reader.RELAXNSReader)
.class public Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;
.super Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;


# static fields
.field public static final ERR_INLINEMODULE_NOT_FOUND:Ljava/lang/String; = "RELAXNSReader.InlineModuleNotFound"

.field public static final ERR_NAMESPACE_COLLISION:Ljava/lang/String; = "RELAXNSReader.NamespaceCollision"

.field public static final ERR_TOPLEVEL_PARTICLE_MUST_BE_RELAX_CORE:Ljava/lang/String; = "RELAXNSReader.TopLevelParticleMustBeRelaxCore"

.field public static final ERR_UNKNOWN_LANGUAGE:Ljava/lang/String; = "RELAXNSReader.UnknownLanguage"

.field public static final RELAXNamespaceNamespace:Ljava/lang/String; = "http://www.xml.gr.jp/xmlns/relaxNamespace"

.field public static final WRN_ILLEGAL_RELAXNAMESPACE_VERSION:Ljava/lang/String; = "RELAXNSReader.Warning.IllegalRelaxNamespaceVersion"


# instance fields
.field public final grammar:Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;

.field protected schemaProvider:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    .registers 10

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;

    invoke-direct {v3}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;-><init>()V

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RootGrammarState;

    invoke-direct {v5}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RootGrammarState;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;

    invoke-direct {p1, v4}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;

    return-void
.end method

.method public static parse(Ljava/lang/String;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;

    invoke-direct {v0, p2, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parse(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Lorg/xml/sax/InputSource;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;

    invoke-direct {v0, p2, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parse(Lorg/xml/sax/InputSource;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;

    move-result-object p0

    return-object p0
.end method

.method private resolveRef(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 7

    if-nez p1, :cond_c

    const-string p1, "GrammarReader.MissingAttribute"

    const-string p2, "namespace"

    invoke-virtual {p0, p1, p3, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object p1

    :cond_c
    new-instance p3, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    new-instance v1, Lorg/xml/sax/helpers/LocatorImpl;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/xml/sax/helpers/LocatorImpl;-><init>(Lorg/xml/sax/Locator;)V

    invoke-direct {p3, v0, p1, p2, v1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Locator;)V

    return-object p3
.end method


# virtual methods
.method public getIslandSchemaReader(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;
    .registers 8

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "http://www.xml.gr.jp/xmlns/relaxCore"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/RELAXCoreIslandSchemaReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parserFactory:Ljavax/xml/parsers/SAXParserFactory;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {p1, v1, v2, v3, p2}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/RELAXCoreIslandSchemaReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Ljava/lang/String;)V

    return-object p1

    :catch_15
    move-exception p1

    goto :goto_37

    :catch_17
    move-exception p1

    goto :goto_3d

    :cond_19
    const-string p2, "http://www.thaiopensource.com/trex"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_42

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/trex/TREXIslandSchemaReader;

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parserFactory:Ljavax/xml/parsers/SAXParserFactory;

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;

    invoke-direct {v3}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;-><init>()V

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {p2, v1, v2, v3, v4}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/trex/TREXIslandSchemaReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;)V
    :try_end_36
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_1 .. :try_end_36} :catch_17
    .catch Lorg/xml/sax/SAXException; {:try_start_1 .. :try_end_36} :catch_15

    return-object p1

    :goto_37
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {p2, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error(Lorg/xml/sax/SAXException;Lorg/xml/sax/Locator;)V

    goto :goto_42

    :goto_3d
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {p2, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error(Ljavax/xml/parsers/ParserConfigurationException;Lorg/xml/sax/Locator;)V

    :cond_42
    :goto_42
    return-object v0
.end method

.method public final getResult()Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->hadError()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;

    return-object v0
.end method

.method public getResultAsGrammar()Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
    .registers 2

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;

    move-result-object v0

    return-object v0
.end method

.method public final getSchemaProvider()Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->hadError()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;->schemaProvider:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;

    return-object v0
.end method

.method public isGrammarElement(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Z
    .registers 4

    const-string v0, "http://www.xml.gr.jp/xmlns/relaxNamespace"

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    :cond_c
    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v0, "annotation"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_17

    return v1

    :cond_17
    const/4 p1, 0x1

    return p1
.end method

.method public localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public resolveDataType(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public resolveElementRef(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 4

    const-string v0, "ref"

    invoke-direct {p0, p1, p2, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;->resolveRef(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public resolveHedgeRef(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 4

    const-string v0, "hedgeRef"

    invoke-direct {p0, p1, p2, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;->resolveRef(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method
