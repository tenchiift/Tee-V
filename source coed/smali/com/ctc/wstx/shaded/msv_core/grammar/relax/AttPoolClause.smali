###### Class com.ctc.wstx.shaded.msv_core.grammar.relax.AttPoolClause (com.ctc.wstx.shaded.msv_core.grammar.relax.AttPoolClause)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/relax/Exportable;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public exported:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;->exported:Z

    return-void
.end method


# virtual methods
.method public isExported()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;->exported:Z

    return v0
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorExpression;->onAttPool(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitor;)Ljava/lang/Object;
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitor;->onAttPool(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;)V
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;->onAttPool(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;)V

    return-void
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorBoolean;)Z
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorBoolean;->onAttPool(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;)Z

    move-result p1

    return p1
.end method
