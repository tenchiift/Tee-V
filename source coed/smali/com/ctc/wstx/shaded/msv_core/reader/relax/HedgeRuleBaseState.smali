###### Class com.ctc.wstx.shaded.msv_core.reader.relax.HedgeRuleBaseState (com.ctc.wstx.shaded.msv_core.reader.relax.HedgeRuleBaseState)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/reader/relax/HedgeRuleBaseState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionOwner;


# instance fields
.field private contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/HedgeRuleBaseState;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method


# virtual methods
.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->createExpressionChildState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1
.end method

.method public final endSelf()V
    .registers 3

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;->endSelf()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/HedgeRuleBaseState;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v1, "GrammarReader.Abstract.MissingChildExpression"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    return-void

    :cond_f
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/HedgeRuleBaseState;->endSelf(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-void
.end method

.method public abstract endSelf(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
.end method

.method public onEndChild(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/HedgeRuleBaseState;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v1, "GrammarReader.Abstract.MoreThanOneChildExpression"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    :cond_b
    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/HedgeRuleBaseState;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method
