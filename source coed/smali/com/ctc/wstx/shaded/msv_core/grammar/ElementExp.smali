###### Class com.ctc.wstx.shaded.msv_core.grammar.ElementExp (com.ctc.wstx.shaded.msv_core.grammar.ElementExp)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field public ignoreUndeclaredAttributes:Z


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Z)V
    .registers 4

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->hashCode()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;-><init>(I)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-boolean p2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->ignoreUndeclaredAttributes:Z

    return-void
.end method


# virtual methods
.method public final calcEpsilonReducibility()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final calcHashCode()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->hashCode()I

    move-result v0

    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    const/4 p1, 0x0

    return p1
.end method

.method public final getContentModel()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method

.method public abstract getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
.end method

.method public final visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;->onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public final visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;->onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;->onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V

    return-void
.end method

.method public final visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorBoolean;)Z
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorBoolean;->onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)Z

    move-result p1

    return p1
.end method
