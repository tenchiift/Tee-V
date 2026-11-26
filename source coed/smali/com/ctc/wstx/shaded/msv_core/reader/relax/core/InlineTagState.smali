###### Class com.ctc.wstx.shaded.msv_core.reader.relax.core.InlineTagState (com.ctc.wstx.shaded.msv_core.reader.relax.core.InlineTagState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/InlineTagState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ClauseState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ClauseState;-><init>()V

    return-void
.end method


# virtual methods
.method public endSelf()V
    .registers 5

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;->endSelf()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "name"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2b

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->parentState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->getStartTag()Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    move-result-object v0

    const-string v1, "label"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->parentState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->getStartTag()Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    move-result-object v0

    const-string v1, "role"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_27
    if-nez v0, :cond_2b

    const-string v0, "<undefined>"

    :cond_2b
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->parentState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    instance-of v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleBaseState;

    if-eqz v1, :cond_51

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    invoke-direct {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;-><init>()V

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ClauseState;->getReader()Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    move-result-object v3

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->targetNamespace:Ljava/lang/String;

    invoke-direct {v2, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ClauseState;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->parentState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleBaseState;

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleBaseState;->onEndInlineClause(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;)V

    return-void

    :cond_51
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0}, Ljava/lang/Error;-><init>()V

    throw v0
.end method
