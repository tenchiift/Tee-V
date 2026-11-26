###### Class com.ctc.wstx.shaded.msv_core.reader.relax.core.ElementRuleBaseState (com.ctc.wstx.shaded.msv_core.reader.relax.core.ElementRuleBaseState)
.class abstract Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleBaseState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;


# instance fields
.field protected clause:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;-><init>()V

    return-void
.end method


# virtual methods
.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "tag"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleBaseState;->getReader()Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$StateFactory;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$StateFactory;->tagInline(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_17
    const/4 p1, 0x0

    return-object p1
.end method

.method public endSelf()V
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "role"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v3, "label"

    invoke-virtual {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "elementRule"

    if-nez v0, :cond_1f

    if-nez v2, :cond_1f

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v5, "GrammarReader.MissingAttribute.2"

    invoke-virtual {v2, v5, v4, v1, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v2, "<undefined>"

    :cond_1f
    if-nez v2, :cond_22

    move-object v2, v0

    :cond_22
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleBaseState;->clause:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    if-nez v3, :cond_4d

    if-nez v0, :cond_3f

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v3, "GrammarReader.MissingAttribute"

    invoke-virtual {v0, v3, v4, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleBaseState;->clause:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->ALL:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    goto :goto_4d

    :cond_3f
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleBaseState;->getReader()Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    move-result-object v1

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->tags:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$TagContainer;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$TagContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleBaseState;->clause:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    :cond_4d
    :goto_4d
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleBaseState;->getReader()Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    move-result-object v0

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->elementRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$ElementRulesContainer;

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$ElementRulesContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleBaseState;->getReader()Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->setDeclaredLocationOf(Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRule;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleBaseState;->clause:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleBaseState;->getContentModel()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v5

    invoke-direct {v2, v3, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRule;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;->addElementRule(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRule;)V

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;->endSelf()V

    return-void
.end method

.method public abstract getContentModel()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
.end method

.method public getReader()Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    return-object v0
.end method

.method public onEndInlineClause(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleBaseState;->clause:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v1, "RELAXReader.MoreThanOneInlineTag"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    :cond_b
    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleBaseState;->clause:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    return-void
.end method
