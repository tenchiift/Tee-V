###### Class com.ctc.wstx.shaded.msv_core.reader.relax.core.InlineElementState (com.ctc.wstx.shaded.msv_core.reader.relax.core.InlineElementState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/InlineElementState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionState;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/FacetStateParent;


# instance fields
.field protected incubator:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionState;-><init>()V

    return-void
.end method


# virtual methods
.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/InlineElementState;->incubator:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;->createFacetState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/FacetState;

    move-result-object p1

    return-object p1

    :cond_d
    const/4 p1, 0x0

    return-object p1
.end method

.method public getIncubator()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/InlineElementState;->incubator:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    return-object v0
.end method

.method public makeExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 7

    const-string v0, "name"

    :try_start_2
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    invoke-virtual {v2, v0}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1a

    const-string v2, "GrammarReader.MissingAttribute"

    const-string v3, "element"

    invoke-virtual {v1, v2, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0

    :catch_18
    move-exception v0

    goto :goto_77

    :cond_1a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/InlineElementState;->incubator:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    if-eqz v0, :cond_24

    const/4 v3, 0x0

    invoke-interface {v0, v3, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;->derive(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    move-result-object v0

    goto :goto_3b

    :cond_24
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v3, "label"

    invoke-virtual {v0, v3}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_71

    iget-object v3, v1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->hedgeRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$HedgeRulesContainer;

    invoke-virtual {v3, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$HedgeRulesContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/HedgeRules;

    move-result-object v0

    iget-object v3, v1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->backwardReference:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;

    invoke-virtual {v3, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;->memorizeLink(Ljava/lang/Object;)V

    :goto_3b
    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    invoke-direct {v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;-><init>()V

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iget-object v5, v1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->targetNamespace:Ljava/lang/String;

    invoke-direct {v4, v5, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v4, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v4, "role"

    invoke-virtual {v2, v4}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_5a

    sget-object v2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v2, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    goto :goto_69

    :cond_5a
    iget-object v4, v1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->attPools:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$AttPoolContainer;

    invoke-virtual {v4, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$AttPoolContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;

    move-result-object v2

    iput-object v2, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v4, v1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->backwardReference:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;

    invoke-virtual {v4, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;->memorizeLink(Ljava/lang/Object;)V

    :goto_69
    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRule;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v2, v1, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRule;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-object v2

    :cond_71
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0}, Ljava/lang/Error;-><init>()V

    throw v0
    :try_end_77
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_2 .. :try_end_77} :catch_18

    :goto_77
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v2, "GrammarReader.BadType"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v0, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method

.method public startSelf()V
    .registers 7

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startSelf()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v2, "type"

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v4, "label"

    invoke-virtual {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v1, :cond_20

    if-eqz v3, :cond_20

    const-string v5, "GrammarReader.ConflictingAttribute"

    invoke-virtual {v0, v5, v2, v4}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_20
    if-nez v1, :cond_2d

    if-nez v3, :cond_2d

    const-string v1, "GrammarReader.MissingAttribute.2"

    const-string v5, "element"

    invoke-virtual {v0, v1, v5, v2, v4}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v1, "string"

    :cond_2d
    if-eqz v3, :cond_33

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/InlineElementState;->incubator:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    return-void

    :cond_33
    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->resolveXSDatatype(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->createIncubator()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/InlineElementState;->incubator:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    return-void
.end method
