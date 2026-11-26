###### Class com.ctc.wstx.shaded.msv_core.grammar.relax.ElementRules (com.ctc.wstx.shaded.msv_core.grammar.relax.ElementRules)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/relax/Exportable;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public exported:Z

.field public final ownerModule:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;->exported:Z

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;->ownerModule:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    return-void
.end method


# virtual methods
.method public addElementRule(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRule;)V
    .registers 4

    iput-object p0, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRule;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-nez v0, :cond_9

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void

    :cond_9
    invoke-virtual {p1, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method public calcEpsilonReducibility()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 2

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    const/4 p1, 0x0

    return p1
.end method

.method public isExported()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;->exported:Z

    return v0
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorExpression;->onElementRules(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitor;)Ljava/lang/Object;
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitor;->onElementRules(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;)V
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;->onElementRules(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;)V

    return-void
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorBoolean;)Z
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorBoolean;->onElementRules(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;)Z

    move-result p1

    return p1
.end method
