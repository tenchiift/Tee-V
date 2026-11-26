###### Class com.ctc.wstx.shaded.msv_core.verifier.AbstractVerifier (com.ctc.wstx.shaded.msv_core.verifier.AbstractVerifier)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xml/sax/ContentHandler;
.implements Lorg/xml/sax/DTDHandler;
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;


# static fields
.field protected static final dummyLocator:Lorg/xml/sax/Locator;


# instance fields
.field private contextPushed:Z

.field protected final idrefs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field protected final ids:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field protected locator:Lorg/xml/sax/Locator;

.field protected final namespaceSupport:Lorg/xml/sax/helpers/NamespaceSupport;

.field private final notations:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected performIDcheck:Z

.field private final unparsedEntities:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lorg/xml/sax/helpers/LocatorImpl;

    invoke-direct {v0}, Lorg/xml/sax/helpers/LocatorImpl;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->dummyLocator:Lorg/xml/sax/Locator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->dummyLocator:Lorg/xml/sax/Locator;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->locator:Lorg/xml/sax/Locator;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->performIDcheck:Z

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->ids:Ljava/util/Map;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->idrefs:Ljava/util/Set;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->contextPushed:Z

    new-instance v0, Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-direct {v0}, Lorg/xml/sax/helpers/NamespaceSupport;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->namespaceSupport:Lorg/xml/sax/helpers/NamespaceSupport;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->unparsedEntities:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->notations:Ljava/util/Set;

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

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->namespaceSupport:Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-virtual {p1}, Lorg/xml/sax/helpers/NamespaceSupport;->popContext()V

    return-void
.end method

.method public endPrefixMapping(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public getBaseUri()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getLocator()Lorg/xml/sax/Locator;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->locator:Lorg/xml/sax/Locator;

    return-object v0
.end method

.method public init()V
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->ids:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->idrefs:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method public isNotation(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->notations:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public isUnparsedEntity(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->unparsedEntities:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public notationDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->notations:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public abstract onDuplicateId(Ljava/lang/String;)V
.end method

.method public onID(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)V
    .registers 4

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->performIDcheck:Z

    if-nez v0, :cond_5

    goto :goto_51

    :cond_5
    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->getIdType()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_28

    iget-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->ids:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;

    if-nez v0, :cond_22

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->ids:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_22
    if-eq v0, p2, :cond_51

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->onDuplicateId(Ljava/lang/String;)V

    return-void

    :cond_28
    const/4 v0, 0x2

    if-ne p1, v0, :cond_37

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->idrefs:Ljava/util/Set;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void

    :cond_37
    const/4 v0, 0x3

    if-ne p1, v0, :cond_52

    new-instance p1, Ljava/util/StringTokenizer;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;)V

    :goto_41
    invoke-virtual {p1}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p2

    if-eqz p2, :cond_51

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->idrefs:Ljava/util/Set;

    invoke-virtual {p1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_41

    :cond_51
    :goto_51
    return-void

    :cond_52
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public processingInstruction(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

.method public resolveNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->namespaceSupport:Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-virtual {v0, p1}, Lorg/xml/sax/helpers/NamespaceSupport;->getURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_11

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_11

    const-string p1, ""

    return-object p1

    :cond_11
    return-object v0
.end method

.method public setDocumentLocator(Lorg/xml/sax/Locator;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->locator:Lorg/xml/sax/Locator;

    return-void
.end method

.method public skippedEntity(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->contextPushed:Z

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->namespaceSupport:Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-virtual {p1}, Lorg/xml/sax/helpers/NamespaceSupport;->pushContext()V

    :cond_9
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->contextPushed:Z

    return-void
.end method

.method public startPrefixMapping(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->contextPushed:Z

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->namespaceSupport:Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-virtual {v0}, Lorg/xml/sax/helpers/NamespaceSupport;->pushContext()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->contextPushed:Z

    :cond_c
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->namespaceSupport:Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-virtual {v0, p1, p2}, Lorg/xml/sax/helpers/NamespaceSupport;->declarePrefix(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method

.method public unparsedEntityDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->unparsedEntities:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method
