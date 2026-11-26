###### Class com.ctc.wstx.shaded.msv_core.reader.relax.core.ElementRuleWithHedgeState (com.ctc.wstx.shaded.msv_core.reader.relax.core.ElementRuleWithHedgeState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleWithHedgeState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleBaseState;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionOwner;


# instance fields
.field protected contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleBaseState;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleWithHedgeState;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method


# virtual methods
.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    const-string v1, "http://www.xml.gr.jp/xmlns/relaxCore"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    const/4 p1, 0x0

    return-object p1

    :cond_c
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->createExpressionChildState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object v0

    if-eqz v0, :cond_15

    return-object v0

    :cond_15
    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleBaseState;->createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1
.end method

.method public getContentModel()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleWithHedgeState;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v1, "GrammarReader.Abstract.MissingChildExpression"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :cond_d
    return-object v0
.end method

.method public onEndChild(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleWithHedgeState;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v1, "GrammarReader.Abstract.MoreThanOneChildExpression"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    :cond_b
    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleWithHedgeState;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method
