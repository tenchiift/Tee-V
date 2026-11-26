###### Class com.ctc.wstx.shaded.msv_core.relaxns.grammar.relax.RELAXIslandSchema (com.ctc.wstx.shaded.msv_core.relaxns.grammar.relax.RELAXIslandSchema)
.class public Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/RELAXIslandSchema;
.super Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;


# instance fields
.field protected final module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

.field protected pendingAnyOtherElements:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;Ljava/util/Set;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;",
            "Ljava/util/Set<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/RELAXIslandSchema;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/RELAXIslandSchema;->pendingAnyOtherElements:Ljava/util/Set;

    iget-object p2, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->elementRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$ElementRulesContainer;

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->getAll()[Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p2

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_f
    array-length v2, p2

    if-ge v1, v2, :cond_2a

    aget-object v2, p2, v1

    move-object v3, v2

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;

    iget-boolean v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;->exported:Z

    if-eqz v3, :cond_27

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->elementDecls:Ljava/util/Map;

    iget-object v4, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    invoke-direct {v5, v2}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_27
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_2a
    iget-object p2, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->hedgeRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$HedgeRulesContainer;

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->getAll()[Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p2

    const/4 v1, 0x0

    :goto_31
    array-length v2, p2

    if-ge v1, v2, :cond_4c

    aget-object v2, p2, v1

    move-object v3, v2

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/HedgeRules;

    iget-boolean v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/HedgeRules;->exported:Z

    if-eqz v3, :cond_49

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->elementDecls:Ljava/util/Map;

    iget-object v4, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    invoke-direct {v5, v2}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_49
    add-int/lit8 v1, v1, 0x1

    goto :goto_31

    :cond_4c
    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/ExportedAttPoolGenerator;

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {p2, v1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/ExportedAttPoolGenerator;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->attPools:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$AttPoolContainer;

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->getAll()[Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object v1

    :goto_59
    array-length v2, v1

    if-ge v0, v2, :cond_7a

    aget-object v2, v1, v0

    move-object v3, v2

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;

    iget-boolean v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;->exported:Z

    if-eqz v3, :cond_77

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->attributesDecls:Ljava/util/Map;

    iget-object v4, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p2, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/ExportedAttPoolGenerator;->create(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v2

    invoke-direct {v5, v4, v2}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;-><init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_77
    add-int/lit8 v0, v0, 0x1

    goto :goto_59

    :cond_7a
    return-void
.end method

.method private createChoiceOfAllExportedRules(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 12

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;->iterateNamespace()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_39

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {p1, v2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;->getSchemaByNamespace(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;

    move-result-object v3

    invoke-interface {v3}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;->getElementDecls()[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;

    move-result-object v3

    const/4 v4, 0x0

    :goto_1b
    array-length v5, v3

    if-ge v4, v5, :cond_6

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/RELAXIslandSchema;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    new-instance v6, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/RELAXIslandSchema;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v7, v7, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    aget-object v8, v3, v4

    invoke-interface {v8}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;->getName()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    invoke-direct {v6, v7, v2, v8, v9}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Locator;)V

    invoke-virtual {v5, v0, v6}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    :cond_39
    return-object v0
.end method


# virtual methods
.method public bind(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;Lorg/xml/sax/ErrorHandler;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/RELAXIslandSchema;->createChoiceOfAllExportedRules(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/RELAXIslandSchema;->pendingAnyOtherElements:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/AnyOtherElementExp;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/RELAXIslandSchema;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    invoke-virtual {v2, v3, v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/AnyOtherElementExp;->wrapUp(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;Lorg/xml/sax/ErrorHandler;)V

    goto :goto_a

    :cond_1c
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/RELAXIslandSchema;->pendingAnyOtherElements:Ljava/util/Set;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/RELAXIslandSchema;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v0, p1, p2, v1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;-><init>(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;Lorg/xml/sax/ErrorHandler;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/RELAXIslandSchema;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->elementRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$ElementRulesContainer;

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->bind(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/RELAXIslandSchema;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->hedgeRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$HedgeRulesContainer;

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->bind(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/RELAXIslandSchema;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->attPools:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$AttPoolContainer;

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->bind(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/RELAXIslandSchema;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->tags:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$TagContainer;

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->bind(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;)V

    return-void
.end method

.method public getGrammar()Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/RELAXIslandSchema;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    return-object v0
.end method
