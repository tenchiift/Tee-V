###### Class com.ctc.wstx.shaded.msv_core.relaxns.reader.RootGrammarState (com.ctc.wstx.shaded.msv_core.relaxns.reader.RootGrammarState)
.class public Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RootGrammarState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionOwner;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;-><init>()V

    return-void
.end method


# virtual methods
.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v0, "grammar"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_10

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/GrammarState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/GrammarState;-><init>()V

    return-object p1

    :cond_10
    const/4 p1, 0x0

    return-object p1
.end method

.method public endSelf()V
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl;

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;

    invoke-direct {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl;-><init>(Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;)V

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;->schemaProvider:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->hadError()Z

    move-result v2

    if-nez v2, :cond_37

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/SchemaProviderImpl;->bind(Lorg/xml/sax/ErrorHandler;)Z

    move-result v2

    if-nez v2, :cond_22

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->setErrorFlag()V

    :cond_22
    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;

    iget-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;->topLevel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eqz v3, :cond_37

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;

    iget-object v5, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v4, v1, v5, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;-><init>(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;Lorg/xml/sax/ErrorHandler;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    invoke-virtual {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    iput-object v0, v2, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;->topLevel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :cond_37
    return-void
.end method

.method public final onEndChild(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 2

    return-void
.end method
