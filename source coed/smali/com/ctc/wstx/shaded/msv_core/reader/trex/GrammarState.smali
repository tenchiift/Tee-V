###### Class com.ctc.wstx.shaded.msv_core.reader.trex.GrammarState (com.ctc.wstx.shaded.msv_core.reader.trex.GrammarState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/GrammarState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/DivInGrammarState;


# instance fields
.field protected newGrammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

.field protected previousGrammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/DivInGrammarState;-><init>()V

    return-void
.end method


# virtual methods
.method public endSelf()V
    .registers 5

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/DivInGrammarState;->getReader()Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

    move-result-object v0

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->namedPatterns:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;

    const-string v3, "TREXGrammarReader.UndefinedPattern"

    invoke-virtual {v1, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->detectUndefinedOnes(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-nez v1, :cond_1e

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v2, "GrammarReader.Abstract.MissingTopLevel"

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :cond_1e
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/GrammarState;->previousGrammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    if-eqz v0, :cond_2a

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/DivInGrammarState;->getReader()Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/GrammarState;->previousGrammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    :cond_2a
    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionState;->endSelf()V

    return-void
.end method

.method public makeExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/GrammarState;->newGrammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    return-object v0
.end method

.method public startSelf()V
    .registers 4

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startSelf()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/DivInGrammarState;->getReader()Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

    move-result-object v0

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/GrammarState;->previousGrammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/DivInGrammarState;->getReader()Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

    move-result-object v0

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/GrammarState;->previousGrammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;->createGrammar(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;)Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/GrammarState;->newGrammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/DivInGrammarState;->getReader()Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/GrammarState;->newGrammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    return-void
.end method
