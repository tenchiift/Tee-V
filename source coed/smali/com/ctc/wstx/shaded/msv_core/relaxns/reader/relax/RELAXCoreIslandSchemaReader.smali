###### Class com.ctc.wstx.shaded.msv_core.relaxns.reader.relax.RELAXCoreIslandSchemaReader (com.ctc.wstx.shaded.msv_core.relaxns.reader.relax.RELAXCoreIslandSchemaReader)
.class public Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/RELAXCoreIslandSchemaReader;
.super Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchemaReader;


# instance fields
.field private final externalElementExps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ctc/wstx/shaded/msv_core/util/StringPair;",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            ">;"
        }
    .end annotation
.end field

.field protected final pendingAnyOtherElements:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/parsers/ParserConfigurationException;
        }
    .end annotation

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/RELAXCoreIslandSchemaReader$StateFactory;

    const/4 v0, 0x0

    invoke-direct {v3, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/RELAXCoreIslandSchemaReader$StateFactory;-><init>(Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/RELAXCoreIslandSchemaReader$1;)V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$StateFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Ljava/lang/String;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/RELAXCoreIslandSchemaReader;->externalElementExps:Ljava/util/Map;

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/RELAXCoreIslandSchemaReader;->pendingAnyOtherElements:Ljava/util/Set;

    return-void
.end method

.method private getExtElementExp(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;
    .registers 8

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-direct {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/RELAXCoreIslandSchemaReader;->externalElementExps:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;

    if-eqz v1, :cond_10

    return-object v1

    :cond_10
    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    new-instance v3, Lorg/xml/sax/helpers/LocatorImpl;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/xml/sax/helpers/LocatorImpl;-><init>(Lorg/xml/sax/Locator;)V

    invoke-direct {v1, v2, p1, p2, v3}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Locator;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/RELAXCoreIslandSchemaReader;->externalElementExps:Ljava/util/Map;

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method


# virtual methods
.method public canHaveOccurs(Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionState;)Z
    .registers 3

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->canHaveOccurs(Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionState;)Z

    move-result v0

    if-nez v0, :cond_d

    instance-of p1, p1, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/AnyOtherElementState;

    if-eqz p1, :cond_b

    goto :goto_d

    :cond_b
    const/4 p1, 0x0

    return p1

    :cond_d
    :goto_d
    const/4 p1, 0x1

    return p1
.end method

.method public createExpressionChildState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 5

    const-string v0, "http://www.xml.gr.jp/xmlns/relaxCore"

    iget-object v1, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    const/4 p1, 0x0

    return-object p1

    :cond_c
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "anyOtherElement"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/AnyOtherElementState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/AnyOtherElementState;-><init>()V

    return-object p1

    :cond_1c
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->createExpressionChildState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1
.end method

.method public getModule()Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    return-object v0
.end method

.method public final getSchema()Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;
    .registers 4

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return-object v0

    :cond_8
    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/RELAXIslandSchema;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/RELAXCoreIslandSchemaReader;->pendingAnyOtherElements:Ljava/util/Set;

    invoke-direct {v1, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/RELAXIslandSchema;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;Ljava/util/Set;)V

    return-object v1
.end method

.method public resolveAttPoolRef(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 7

    if-eqz p1, :cond_13

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalAttributeExp;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    new-instance v2, Lorg/xml/sax/helpers/LocatorImpl;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/xml/sax/helpers/LocatorImpl;-><init>(Lorg/xml/sax/Locator;)V

    invoke-direct {v0, v1, p1, p2, v2}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalAttributeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Locator;)V

    return-object v0

    :cond_13
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->resolveAttPoolRef(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public resolveElementRef(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 3

    if-eqz p1, :cond_7

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/RELAXCoreIslandSchemaReader;->getExtElementExp(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;

    move-result-object p1

    return-object p1

    :cond_7
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->resolveElementRef(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public resolveHedgeRef(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 3

    if-eqz p1, :cond_7

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/RELAXCoreIslandSchemaReader;->getExtElementExp(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;

    move-result-object p1

    return-object p1

    :cond_7
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->resolveHedgeRef(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.relaxns.reader.relax.RELAXCoreIslandSchemaReader.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.relaxns.reader.relax.RELAXCoreIslandSchemaReader$1)
.class synthetic Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/RELAXCoreIslandSchemaReader$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.ctc.wstx.shaded.msv_core.relaxns.reader.relax.RELAXCoreIslandSchemaReader.StateFactory (com.ctc.wstx.shaded.msv_core.relaxns.reader.relax.RELAXCoreIslandSchemaReader$StateFactory)
.class Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/RELAXCoreIslandSchemaReader$StateFactory;
.super Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$StateFactory;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StateFactory"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$StateFactory;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/RELAXCoreIslandSchemaReader$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/RELAXCoreIslandSchemaReader$StateFactory;-><init>()V

    return-void
.end method


# virtual methods
.method public interface_(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/InterfaceStateEx;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/relax/InterfaceStateEx;-><init>()V

    return-object p1
.end method
