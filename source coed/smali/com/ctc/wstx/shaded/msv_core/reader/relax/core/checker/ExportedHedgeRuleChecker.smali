###### Class com.ctc.wstx.shaded.msv_core.reader.relax.core.checker.ExportedHedgeRuleChecker (com.ctc.wstx.shaded.msv_core.reader.relax.core.checker.ExportedHedgeRuleChecker)
.class public final Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/ExportedHedgeRuleChecker;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorBoolean;


# instance fields
.field public errorSnapshot:[Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

.field private final module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

.field private final traversalStack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/relax/HedgeRules;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/ExportedHedgeRuleChecker;->traversalStack:Ljava/util/Stack;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/ExportedHedgeRuleChecker;->errorSnapshot:[Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/ExportedHedgeRuleChecker;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    return-void
.end method

.method private takeSnapshot(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/ExportedHedgeRuleChecker;->traversalStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/ExportedHedgeRuleChecker;->errorSnapshot:[Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/ExportedHedgeRuleChecker;->traversalStack:Ljava/util/Stack;

    invoke-virtual {v1, v0}, Ljava/util/AbstractCollection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/ExportedHedgeRuleChecker;->errorSnapshot:[Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    aput-object p1, v0, v1

    return-void
.end method


# virtual methods
.method public onAnyString()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public onAttPool(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;)Z
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public onChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;)Z
    .registers 3

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorBoolean;)Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorBoolean;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method public onConcur(Lcom/ctc/wstx/shaded/msv_core/grammar/ConcurExp;)Z
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onData(Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public onElementRules(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;)Z
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;->ownerModule:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/ExportedHedgeRuleChecker;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    if-ne v0, v1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/ExportedHedgeRuleChecker;->takeSnapshot(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V

    const/4 p1, 0x0

    return p1
.end method

.method public onEpsilon()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public onHedgeRules(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/HedgeRules;)Z
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/HedgeRules;->ownerModule:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/ExportedHedgeRuleChecker;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    if-eq v0, v1, :cond_b

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/ExportedHedgeRuleChecker;->takeSnapshot(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V

    const/4 p1, 0x0

    return p1

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/ExportedHedgeRuleChecker;->traversalStack:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorBoolean;)Z

    move-result p1

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/ExportedHedgeRuleChecker;->traversalStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    return p1
.end method

.method public onInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;)Z
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onList(Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;)Z
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onMixed(Lcom/ctc/wstx/shaded/msv_core/grammar/MixedExp;)Z
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorBoolean;)Z

    move-result p1

    return p1
.end method

.method public onNullSet()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public onOneOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;)Z
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorBoolean;)Z

    move-result p1

    return p1
.end method

.method public onOther(Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;)Z
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorBoolean;)Z

    move-result p1

    return p1
.end method

.method public onRef(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)Z
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;)Z
    .registers 3

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorBoolean;)Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorBoolean;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method public onTag(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;)Z
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onValue(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method
