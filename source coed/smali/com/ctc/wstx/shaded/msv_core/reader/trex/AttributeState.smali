###### Class com.ctc.wstx.shaded.msv_core.reader.trex.AttributeState (com.ctc.wstx.shaded.msv_core.reader.trex.AttributeState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/AttributeState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassAndExpressionState;


# instance fields
.field protected firstChild:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassAndExpressionState;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/AttributeState;->firstChild:Z

    return-void
.end method


# virtual methods
.method public annealExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassAndExpressionState;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->setDeclaredLocationOf(Ljava/lang/Object;)V

    :cond_14
    return-object p1
.end method

.method public castExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 4

    iget-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/AttributeState;->firstChild:Z

    if-nez p1, :cond_b

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v0, "GrammarReader.Abstract.MoreThanOneChildExpression"

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    :cond_b
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/AttributeState;->firstChild:Z

    return-object p2
.end method

.method public getNamespace()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "ns"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v2, "global"

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "true"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v0, :cond_19

    return-object v0

    :cond_19
    if-eqz v1, :cond_22

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->targetNamespace:Ljava/lang/String;

    return-object v0

    :cond_22
    const-string v0, ""

    return-object v0
.end method

.method public initialExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->anyString:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method
