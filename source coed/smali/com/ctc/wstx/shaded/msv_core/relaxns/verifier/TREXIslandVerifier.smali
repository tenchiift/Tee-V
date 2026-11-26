###### Class com.ctc.wstx.shaded.msv_core.relaxns.verifier.TREXIslandVerifier (com.ctc.wstx.shaded.msv_core.relaxns.verifier.TREXIslandVerifier)
.class Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;


# instance fields
.field protected dispatcher:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

.field private lastLocalName:Ljava/lang/String;

.field private lastNamaespaceUri:Ljava/lang/String;

.field private lastQName:Ljava/lang/String;

.field protected final rule2exp:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            ">;"
        }
    .end annotation
.end field

.field private unparsedEntities:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;Lorg/xml/sax/ErrorHandler;)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->rule2exp:Ljava/util/Map;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    return-void
.end method


# virtual methods
.method public endChildIsland(Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    array-length p1, p2

    new-array v0, p1, [Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_5
    array-length v3, p2

    if-ge v2, v3, :cond_1f

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->rule2exp:Ljava/util/Map;

    aget-object v4, p2, v2

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    aput-object v3, v0, v2

    if-eqz v3, :cond_19

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_19
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1

    :cond_1f
    new-array v2, p1, [Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :goto_21
    if-ge v1, p1, :cond_2a

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_21

    :cond_2a
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    array-length p2, p2

    if-nez p2, :cond_36

    sget-object p2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    goto :goto_38

    :cond_36
    sget-object p2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :goto_38
    invoke-direct {p1, v1, p2, v2, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->lastNamaespaceUri:Ljava/lang/String;

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->lastLocalName:Ljava/lang/String;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->lastQName:Ljava/lang/String;

    invoke-super {p0, p1, p2, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public endIsland()[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;->getSatisfiedElementDecls()[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;

    move-result-object v0

    return-object v0
.end method

.method public isUnparsedEntity(Ljava/lang/String;)Z
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->unparsedEntities:Ljava/util/Set;

    if-nez v0, :cond_24

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->unparsedEntities:Ljava/util/Set;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->dispatcher:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;->countUnparsedEntityDecls()I

    move-result v0

    const/4 v1, 0x0

    :goto_12
    if-ge v1, v0, :cond_24

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->unparsedEntities:Ljava/util/Set;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->dispatcher:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

    invoke-interface {v3, v1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;->getUnparsedEntityDecl(I)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$UnparsedEntityDecl;

    move-result-object v3

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$UnparsedEntityDecl;->name:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    :cond_24
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->unparsedEntities:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public setDispatcher(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->dispatcher:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/ErrorHandlerAdaptor;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/ErrorHandlerAdaptor;-><init>(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->errorHandler:Lorg/xml/sax/ErrorHandler;

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-super/range {p0 .. p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    instance-of v2, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;

    const/4 v3, 0x0

    if-eqz v2, :cond_37

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;->owner:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    instance-of v2, v1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;

    const/4 v4, 0x1

    if-eqz v2, :cond_23

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;

    move-object v2, v1

    new-array v1, v4, [Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;

    aput-object v2, v1, v3

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->switchToChildIsland([Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    return-void

    :cond_23
    instance-of v0, v1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/AnyOtherElementExp;

    if-eqz v0, :cond_9e

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/AnyOtherElementExp;

    new-array v0, v4, [Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/AnyOtherElementExp;

    aput-object v1, v0, v3

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v1, v0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->switchToAnyOtherElement([Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/AnyOtherElementExp;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    return-void

    :cond_37
    instance-of v0, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;

    if-eqz v0, :cond_9f

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;

    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_3f
    iget-object v4, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;->owners:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    array-length v5, v4

    if-ge v2, v5, :cond_5b

    aget-object v4, v4, v2

    instance-of v4, v4, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;

    if-eqz v4, :cond_58

    if-nez v0, :cond_51

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    :cond_51
    iget-object v4, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;->owners:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    aget-object v4, v4, v2

    invoke-virtual {v0, v4}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    :cond_58
    add-int/lit8 v2, v2, 0x1

    goto :goto_3f

    :cond_5b
    if-eqz v0, :cond_6f

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v1

    new-array v1, v1, [Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->switchToChildIsland([Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    return-void

    :cond_6f
    :goto_6f
    iget-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;->owners:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    array-length v4, v2

    if-ge v3, v4, :cond_8b

    aget-object v2, v2, v3

    instance-of v2, v2, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/AnyOtherElementExp;

    if-eqz v2, :cond_88

    if-nez v0, :cond_81

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    :cond_81
    iget-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;->owners:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    :cond_88
    add-int/lit8 v3, v3, 0x1

    goto :goto_6f

    :cond_8b
    if-eqz v0, :cond_9e

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v1

    new-array v1, v1, [Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/AnyOtherElementExp;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->switchToAnyOtherElement([Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/AnyOtherElementExp;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    :cond_9e
    return-void

    :cond_9f
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0}, Ljava/lang/Error;-><init>()V

    throw v0
.end method

.method public switchToAnyOtherElement([Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/AnyOtherElementExp;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_e

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->rule2exp:Ljava/util/Map;

    aget-object v2, p1, v0

    invoke-interface {v1, v2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_e
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/AnyOtherElementVerifier;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/AnyOtherElementVerifier;-><init>([Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/AnyOtherElementExp;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->dispatcher:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;->switchVerifier(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;)V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->lastNamaespaceUri:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->lastLocalName:Ljava/lang/String;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->lastQName:Ljava/lang/String;

    invoke-interface {v0, p2, p3, p4, p5}, Lorg/xml/sax/ContentHandler;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    return-void
.end method

.method public switchToChildIsland([Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->lastNamaespaceUri:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->lastLocalName:Ljava/lang/String;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->lastQName:Ljava/lang/String;

    array-length v0, p1

    new-array v1, v0, [Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;

    const/4 v2, 0x0

    :goto_a
    array-length v3, p1

    if-ge v2, v3, :cond_1d

    aget-object v3, p1, v2

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;->rule:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;

    aput-object v3, v1, v2

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->rule2exp:Ljava/util/Map;

    aget-object v5, p1, v2

    invoke-interface {v4, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_1d
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->rule2exp:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    if-ne p1, v0, :cond_3c

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->dispatcher:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;->getSchemaProvider()Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;

    move-result-object p1

    invoke-interface {p1, p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;->getSchemaByNamespace(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;

    move-result-object p1

    invoke-interface {p1, p2, v1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;->createNewVerifier(Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    move-result-object p1

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;->dispatcher:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;->switchVerifier(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;)V

    invoke-interface {p1, p2, p3, p4, p5}, Lorg/xml/sax/ContentHandler;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    return-void

    :cond_3c
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method
