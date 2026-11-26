###### Class com.ctc.wstx.shaded.msv_core.reader.ExpressionState (com.ctc.wstx.shaded.msv_core.reader.ExpressionState)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;-><init>()V

    return-void
.end method


# virtual methods
.method public endSelf()V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionState;->makeExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->interceptExpression(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->parentState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    if-eqz v1, :cond_13

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionOwner;

    invoke-interface {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionOwner;->onEndChild(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    :cond_13
    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;->endSelf()V

    return-void
.end method

.method public abstract makeExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
.end method
