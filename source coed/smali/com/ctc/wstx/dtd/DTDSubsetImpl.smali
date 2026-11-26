###### Class com.ctc.wstx.dtd.DTDSubsetImpl (com.ctc.wstx.dtd.DTDSubsetImpl)
.class public final Lcom/ctc/wstx/dtd/DTDSubsetImpl;
.super Lcom/ctc/wstx/dtd/DTDSubset;


# instance fields
.field final mDefinedPEs:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;"
        }
    .end annotation
.end field

.field final mElements:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/ctc/wstx/util/PrefixedName;",
            "Lcom/ctc/wstx/dtd/DTDElement;",
            ">;"
        }
    .end annotation
.end field

.field final mFullyValidating:Z

.field final mGeneralEntities:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;"
        }
    .end annotation
.end field

.field volatile transient mGeneralEntityList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;"
        }
    .end annotation
.end field

.field final mHasNsDefaults:Z

.field final mIsCachable:Z

.field transient mNotationList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljavax/xml/stream/events/NotationDeclaration;",
            ">;"
        }
    .end annotation
.end field

.field final mNotations:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljavax/xml/stream/events/NotationDeclaration;",
            ">;"
        }
    .end annotation
.end field

.field final mRefdGEs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mRefdPEs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(ZLjava/util/HashMap;Ljava/util/Set;Ljava/util/HashMap;Ljava/util/Set;Ljava/util/HashMap;Ljava/util/HashMap;Z)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljavax/xml/stream/events/NotationDeclaration;",
            ">;",
            "Ljava/util/HashMap<",
            "Lcom/ctc/wstx/util/PrefixedName;",
            "Lcom/ctc/wstx/dtd/DTDElement;",
            ">;Z)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/DTDSubset;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mGeneralEntityList:Ljava/util/List;

    iput-object v0, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mNotationList:Ljava/util/List;

    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mIsCachable:Z

    iput-object p2, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mGeneralEntities:Ljava/util/HashMap;

    iput-object p3, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mRefdGEs:Ljava/util/Set;

    iput-object p4, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mDefinedPEs:Ljava/util/HashMap;

    iput-object p5, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mRefdPEs:Ljava/util/Set;

    iput-object p6, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mNotations:Ljava/util/HashMap;

    iput-object p7, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mElements:Ljava/util/HashMap;

    iput-boolean p8, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mFullyValidating:Z

    if-eqz p7, :cond_36

    invoke-virtual {p7}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_22
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_36

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/ctc/wstx/dtd/DTDElement;

    invoke-virtual {p2}, Lcom/ctc/wstx/dtd/DTDElement;->hasNsDefaults()Z

    move-result p2

    if-eqz p2, :cond_22

    const/4 p1, 0x1

    goto :goto_37

    :cond_36
    const/4 p1, 0x0

    :goto_37
    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mHasNsDefaults:Z

    return-void
.end method

.method private static checkNotations(Ljava/util/HashMap;Ljava/util/HashMap;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljavax/xml/stream/events/NotationDeclaration;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljavax/xml/stream/events/NotationDeclaration;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_8
    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_32

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljavax/xml/stream/events/NotationDeclaration;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/xml/stream/events/NotationDeclaration;

    invoke-static {v1, v0}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->throwNotationException(Ljavax/xml/stream/events/NotationDeclaration;Ljavax/xml/stream/events/NotationDeclaration;)V

    goto :goto_8

    :cond_32
    return-void
.end method

.method private combineElements(Lcom/ctc/wstx/sr/InputProblemReporter;Ljava/util/HashMap;Ljava/util/HashMap;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ctc/wstx/sr/InputProblemReporter;",
            "Ljava/util/HashMap<",
            "Lcom/ctc/wstx/util/PrefixedName;",
            "Lcom/ctc/wstx/dtd/DTDElement;",
            ">;",
            "Ljava/util/HashMap<",
            "Lcom/ctc/wstx/util/PrefixedName;",
            "Lcom/ctc/wstx/dtd/DTDElement;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p3}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_8
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_67

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/util/PrefixedName;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/dtd/DTDElement;

    invoke-virtual {p2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ctc/wstx/dtd/DTDElement;

    if-nez v2, :cond_2c

    invoke-virtual {p2, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    :cond_2c
    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDElement;->isDefined()Z

    move-result v1

    if-eqz v1, :cond_47

    invoke-virtual {v2}, Lcom/ctc/wstx/dtd/DTDElement;->isDefined()Z

    move-result v1

    if-eqz v1, :cond_41

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDElement;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->throwElementException(Lcom/ctc/wstx/dtd/DTDElement;Ljavax/xml/stream/Location;)V

    :goto_3f
    move-object v3, p1

    goto :goto_65

    :cond_41
    iget-boolean v1, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mFullyValidating:Z

    invoke-virtual {v2, p1, v0, v1}, Lcom/ctc/wstx/dtd/DTDElement;->defineFrom(Lcom/ctc/wstx/sr/InputProblemReporter;Lcom/ctc/wstx/dtd/DTDElement;Z)V

    goto :goto_3f

    :cond_47
    invoke-virtual {v2}, Lcom/ctc/wstx/dtd/DTDElement;->isDefined()Z

    move-result v1

    if-nez v1, :cond_5f

    invoke-virtual {v2}, Lcom/ctc/wstx/dtd/DTDElement;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v4

    sget-object v5, Lcom/ctc/wstx/cfg/ErrorConsts;->WT_ENT_DECL:Ljava/lang/String;

    sget-object v6, Lcom/ctc/wstx/cfg/ErrorConsts;->W_UNDEFINED_ELEM:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDElement;->getDisplayName()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    move-object v3, p1

    invoke-interface/range {v3 .. v8}, Lcom/ctc/wstx/sr/InputProblemReporter;->reportProblem(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_65

    :cond_5f
    move-object v3, p1

    iget-boolean p1, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mFullyValidating:Z

    invoke-virtual {v2, v3, v0, p1}, Lcom/ctc/wstx/dtd/DTDElement;->mergeMissingAttributesFrom(Lcom/ctc/wstx/sr/InputProblemReporter;Lcom/ctc/wstx/dtd/DTDElement;Z)V

    :goto_65
    move-object p1, v3

    goto :goto_8

    :cond_67
    return-void
.end method

.method private static combineMaps(Ljava/util/Map;Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Map<",
            "TK;TV;>;",
            "Ljava/util/Map<",
            "TK;TV;>;)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_8
    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    :cond_26
    return-void
.end method

.method public static constructInstance(ZLjava/util/HashMap;Ljava/util/Set;Ljava/util/HashMap;Ljava/util/Set;Ljava/util/HashMap;Ljava/util/HashMap;Z)Lcom/ctc/wstx/dtd/DTDSubsetImpl;
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljavax/xml/stream/events/NotationDeclaration;",
            ">;",
            "Ljava/util/HashMap<",
            "Lcom/ctc/wstx/util/PrefixedName;",
            "Lcom/ctc/wstx/dtd/DTDElement;",
            ">;Z)",
            "Lcom/ctc/wstx/dtd/DTDSubsetImpl;"
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;

    move v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    move/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;-><init>(ZLjava/util/HashMap;Ljava/util/Set;Ljava/util/HashMap;Ljava/util/Set;Ljava/util/HashMap;Ljava/util/HashMap;Z)V

    return-object v0
.end method

.method public static throwElementException(Lcom/ctc/wstx/dtd/DTDElement;Ljavax/xml/stream/Location;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/exc/WstxParsingException;

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_DTD_ELEM_REDEFD:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/DTDElement;->getDisplayName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/DTDElement;->getLocation()Ljavax/xml/stream/Location;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const/4 v2, 0x1

    aput-object p0, v3, v2

    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lcom/ctc/wstx/exc/WstxParsingException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    throw v0
.end method

.method public static throwNotationException(Ljavax/xml/stream/events/NotationDeclaration;Ljavax/xml/stream/events/NotationDeclaration;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/exc/WstxParsingException;

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_DTD_NOTATION_REDEFD:Ljava/lang/String;

    invoke-interface {p1}, Ljavax/xml/stream/events/NotationDeclaration;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0}, Ljavax/xml/stream/events/XMLEvent;->getLocation()Ljavax/xml/stream/Location;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const/4 v2, 0x1

    aput-object p0, v3, v2

    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1}, Ljavax/xml/stream/events/XMLEvent;->getLocation()Ljavax/xml/stream/Location;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lcom/ctc/wstx/exc/WstxParsingException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    throw v0
.end method


# virtual methods
.method public combineWithExternalSubset(Lcom/ctc/wstx/sr/InputProblemReporter;Lcom/ctc/wstx/dtd/DTDSubset;)Lcom/ctc/wstx/dtd/DTDSubset;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->getGeneralEntityMap()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {p2}, Lcom/ctc/wstx/dtd/DTDSubset;->getGeneralEntityMap()Ljava/util/HashMap;

    move-result-object v1

    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_11

    goto :goto_1e

    :cond_11
    if-eqz v1, :cond_1c

    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1c

    invoke-static {v0, v1}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->combineMaps(Ljava/util/Map;Ljava/util/Map;)V

    :cond_1c
    move-object v4, v0

    goto :goto_1f

    :cond_1e
    :goto_1e
    move-object v4, v1

    :goto_1f
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->getNotationMap()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {p2}, Lcom/ctc/wstx/dtd/DTDSubset;->getNotationMap()Ljava/util/HashMap;

    move-result-object v1

    if-eqz v0, :cond_40

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_30

    goto :goto_40

    :cond_30
    if-eqz v1, :cond_3e

    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3e

    invoke-static {v0, v1}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->checkNotations(Ljava/util/HashMap;Ljava/util/HashMap;)V

    invoke-static {v0, v1}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->combineMaps(Ljava/util/Map;Ljava/util/Map;)V

    :cond_3e
    move-object v8, v0

    goto :goto_41

    :cond_40
    :goto_40
    move-object v8, v1

    :goto_41
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->getElementMap()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {p2}, Lcom/ctc/wstx/dtd/DTDSubset;->getElementMap()Ljava/util/HashMap;

    move-result-object p2

    if-eqz v0, :cond_5f

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_52

    goto :goto_5f

    :cond_52
    if-eqz p2, :cond_5d

    invoke-virtual {p2}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5d

    invoke-direct {p0, p1, v0, p2}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->combineElements(Lcom/ctc/wstx/sr/InputProblemReporter;Ljava/util/HashMap;Ljava/util/HashMap;)V

    :cond_5d
    move-object v9, v0

    goto :goto_60

    :cond_5f
    :goto_5f
    move-object v9, p2

    :goto_60
    const/4 v7, 0x0

    iget-boolean v10, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mFullyValidating:Z

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v10}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->constructInstance(ZLjava/util/HashMap;Ljava/util/Set;Ljava/util/HashMap;Ljava/util/Set;Ljava/util/HashMap;Ljava/util/HashMap;Z)Lcom/ctc/wstx/dtd/DTDSubsetImpl;

    move-result-object p1

    return-object p1
.end method

.method public createValidator(Lorg/codehaus/stax2/validation/ValidationContext;)Lorg/codehaus/stax2/validation/XMLValidator;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mFullyValidating:Z

    if-eqz v0, :cond_16

    new-instance v1, Lcom/ctc/wstx/dtd/DTDValidator;

    iget-boolean v4, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mHasNsDefaults:Z

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->getElementMap()Ljava/util/HashMap;

    move-result-object v5

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->getGeneralEntityMap()Ljava/util/HashMap;

    move-result-object v6

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/dtd/DTDValidator;-><init>(Lcom/ctc/wstx/dtd/DTDSubset;Lorg/codehaus/stax2/validation/ValidationContext;ZLjava/util/Map;Ljava/util/Map;)V

    return-object v1

    :cond_16
    move-object v2, p0

    move-object v3, p1

    new-instance v7, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;

    iget-boolean v10, v2, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mHasNsDefaults:Z

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->getElementMap()Ljava/util/HashMap;

    move-result-object v11

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->getGeneralEntityMap()Ljava/util/HashMap;

    move-result-object v12

    move-object v8, v2

    move-object v9, v3

    invoke-direct/range {v7 .. v12}, Lcom/ctc/wstx/dtd/DTDTypingNonValidator;-><init>(Lcom/ctc/wstx/dtd/DTDSubset;Lorg/codehaus/stax2/validation/ValidationContext;ZLjava/util/Map;Ljava/util/Map;)V

    return-object v7
.end method

.method public getElementMap()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Lcom/ctc/wstx/util/PrefixedName;",
            "Lcom/ctc/wstx/dtd/DTDElement;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mElements:Ljava/util/HashMap;

    return-object v0
.end method

.method public getEntityCount()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mGeneralEntities:Ljava/util/HashMap;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    return v0
.end method

.method public getGeneralEntityList()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mGeneralEntityList:Ljava/util/List;

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mGeneralEntities:Ljava/util/HashMap;

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    if-nez v0, :cond_f

    goto :goto_1f

    :cond_f
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mGeneralEntities:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    goto :goto_21

    :cond_1f
    :goto_1f
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :goto_21
    iput-object v0, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mGeneralEntityList:Ljava/util/List;

    :cond_23
    return-object v0
.end method

.method public getGeneralEntityMap()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mGeneralEntities:Ljava/util/HashMap;

    return-object v0
.end method

.method public getNotationCount()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mNotations:Ljava/util/HashMap;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    return v0
.end method

.method public declared-synchronized getNotationList()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljavax/xml/stream/events/NotationDeclaration;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mNotationList:Ljava/util/List;

    if-nez v0, :cond_26

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mNotations:Ljava/util/HashMap;

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    if-nez v0, :cond_10

    goto :goto_22

    :cond_10
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mNotations:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    goto :goto_24

    :catchall_20
    move-exception v0

    goto :goto_28

    :cond_22
    :goto_22
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :goto_24
    iput-object v0, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mNotationList:Ljava/util/List;
    :try_end_26
    .catchall {:try_start_1 .. :try_end_26} :catchall_20

    :cond_26
    monitor-exit p0

    return-object v0

    :goto_28
    :try_start_28
    monitor-exit p0
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_20

    throw v0
.end method

.method public getNotationMap()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljavax/xml/stream/events/NotationDeclaration;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mNotations:Ljava/util/HashMap;

    return-object v0
.end method

.method public getParameterEntityMap()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mDefinedPEs:Ljava/util/HashMap;

    return-object v0
.end method

.method public isCachable()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mIsCachable:Z

    return v0
.end method

.method public isReusableWith(Lcom/ctc/wstx/dtd/DTDSubset;)Z
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mRefdPEs:Ljava/util/Set;

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v2

    if-lez v2, :cond_22

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDSubset;->getParameterEntityMap()Ljava/util/HashMap;

    move-result-object v2

    if-eqz v2, :cond_22

    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v3

    if-lez v3, :cond_22

    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/ctc/wstx/util/DataUtil;->anyValuesInCommon(Ljava/util/Collection;Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_22

    return v1

    :cond_22
    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->mRefdGEs:Ljava/util/Set;

    if-eqz v0, :cond_43

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v2

    if-lez v2, :cond_43

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDSubset;->getGeneralEntityMap()Ljava/util/HashMap;

    move-result-object p1

    if-eqz p1, :cond_43

    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result v2

    if-lez v2, :cond_43

    invoke-virtual {p1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/ctc/wstx/util/DataUtil;->anyValuesInCommon(Ljava/util/Collection;Ljava/util/Collection;)Z

    move-result p1

    if-eqz p1, :cond_43

    return v1

    :cond_43
    const/4 p1, 0x1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[DTDSubset: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->getEntityCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " general entities]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
