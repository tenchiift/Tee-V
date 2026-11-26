###### Class com.ctc.wstx.shaded.msv_core.relaxns.grammar.trex.TREXIslandSchema (com.ctc.wstx.shaded.msv_core.relaxns.grammar.trex.TREXIslandSchema)
.class public Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/trex/TREXIslandSchema;
.super Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;


# instance fields
.field protected final grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;)V
    .registers 7

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/trex/TREXIslandSchema;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->namedPatterns:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->getAll()[Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    const/4 v0, 0x0

    :goto_c
    array-length v1, p1

    if-ge v0, v1, :cond_20

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->elementDecls:Ljava/util/Map;

    aget-object v2, p1, v0

    iget-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    invoke-direct {v4, v2}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_20
    return-void
.end method


# virtual methods
.method public bind(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;Lorg/xml/sax/ErrorHandler;)V
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/trex/TREXIslandSchema;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v0, p1, p2, v1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;-><init>(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;Lorg/xml/sax/ErrorHandler;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/trex/TREXIslandSchema;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->namedPatterns:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->bind(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;)V

    return-void
.end method

.method public getGrammar()Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/trex/TREXIslandSchema;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    return-object v0
.end method
