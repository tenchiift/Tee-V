###### Class com.ctc.wstx.shaded.msv_core.grammar.ConcurExp (com.ctc.wstx.shaded.msv_core.grammar.ConcurExp)
.class public final Lcom/ctc/wstx/shaded/msv_core/grammar/ConcurExp;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-void
.end method


# virtual methods
.method public calcEpsilonReducibility()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;->onConcur(Lcom/ctc/wstx/shaded/msv_core/grammar/ConcurExp;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;->onConcur(Lcom/ctc/wstx/shaded/msv_core/grammar/ConcurExp;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;->onConcur(Lcom/ctc/wstx/shaded/msv_core/grammar/ConcurExp;)V

    return-void
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorBoolean;)Z
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorBoolean;->onConcur(Lcom/ctc/wstx/shaded/msv_core/grammar/ConcurExp;)Z

    move-result p1

    return p1
.end method
