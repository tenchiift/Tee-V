###### Class com.ctc.wstx.shaded.msv_core.relaxns.verifier.SchemaProviderImpl (com.ctc.wstx.shaded.msv_core.relaxns.verifier.SchemaProviderImpl)
.class public Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl;
.super Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/AbstractSchemaProviderImpl;


# instance fields
.field private final pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

.field private final topLevel:[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

.field private final topLevelExp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;)V
    .registers 5

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/AbstractSchemaProviderImpl;-><init>()V

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;->topLevel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl;->topLevelExp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    const-string v2, "##start"

    invoke-direct {v1, v2, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;-><init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    const/4 v0, 0x1

    new-array v0, v0, [Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl;->topLevel:[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;->moduleMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;->moduleMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;

    invoke-virtual {p0, v1, v2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/AbstractSchemaProviderImpl;->addSchema(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;)V

    goto :goto_24

    :cond_3c
    return-void
.end method

.method public static fromGrammar(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;)Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl;
    .registers 3

    instance-of v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;

    if-eqz v0, :cond_c

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl;

    check-cast p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl;-><init>(Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;)V

    return-object v0

    :cond_c
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;

    invoke-interface {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;->getPool()Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    invoke-interface {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;->getTopLevel()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p0

    iput-object p0, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;->topLevel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    new-instance p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl;

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl;-><init>(Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;)V

    return-object p0
.end method


# virtual methods
.method public bind(Lorg/xml/sax/ErrorHandler;)Z
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl$ErrorHandlerFilter;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl$ErrorHandlerFilter;-><init>(Lorg/xml/sax/ErrorHandler;)V

    :try_start_5
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/AbstractSchemaProviderImpl;->schemata:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;

    invoke-interface {v1, p0, v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;->bind(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;Lorg/xml/sax/ErrorHandler;)V
    :try_end_1e
    .catch Lorg/xml/sax/SAXException; {:try_start_5 .. :try_end_1e} :catch_24

    goto :goto_f

    :cond_1f
    iget-boolean p1, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl$ErrorHandlerFilter;->hadError:Z

    xor-int/lit8 p1, p1, 0x1

    return p1

    :catch_24
    const/4 p1, 0x0

    return p1
.end method

.method public createTopLevelVerifier()Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;
    .registers 6

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl;->topLevelExp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v2, v3, v4}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl;->topLevel:[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    invoke-direct {v1, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;)V

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;-><init>(Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;)V

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.relaxns.verifier.SchemaProviderImpl.ErrorHandlerFilter (com.ctc.wstx.shaded.msv_core.relaxns.verifier.SchemaProviderImpl$ErrorHandlerFilter)
.class Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl$ErrorHandlerFilter;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xml/sax/ErrorHandler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ErrorHandlerFilter"
.end annotation


# instance fields
.field private final core:Lorg/xml/sax/ErrorHandler;

.field hadError:Z


# direct methods
.method public constructor <init>(Lorg/xml/sax/ErrorHandler;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl$ErrorHandlerFilter;->hadError:Z

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl$ErrorHandlerFilter;->core:Lorg/xml/sax/ErrorHandler;

    return-void
.end method


# virtual methods
.method public error(Lorg/xml/sax/SAXParseException;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl$ErrorHandlerFilter;->core:Lorg/xml/sax/ErrorHandler;

    invoke-interface {v0, p1}, Lorg/xml/sax/ErrorHandler;->error(Lorg/xml/sax/SAXParseException;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl$ErrorHandlerFilter;->hadError:Z

    return-void
.end method

.method public fatalError(Lorg/xml/sax/SAXParseException;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl$ErrorHandlerFilter;->error(Lorg/xml/sax/SAXParseException;)V

    return-void
.end method

.method public warning(Lorg/xml/sax/SAXParseException;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl$ErrorHandlerFilter;->core:Lorg/xml/sax/ErrorHandler;

    invoke-interface {v0, p1}, Lorg/xml/sax/ErrorHandler;->warning(Lorg/xml/sax/SAXParseException;)V

    return-void
.end method
