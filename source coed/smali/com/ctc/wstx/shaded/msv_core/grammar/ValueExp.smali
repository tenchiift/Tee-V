###### Class com.ctc.wstx.shaded.msv_core.grammar.ValueExp (com.ctc.wstx.shaded.msv_core.grammar.ValueExp)
.class public final Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

.field public final name:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

.field public final value:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/util/StringPair;Ljava/lang/Object;)V
    .registers 6

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-interface {p1, p3}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->valueHashCode(Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v1, v0

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;-><init>(I)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->name:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->value:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public calcEpsilonReducibility()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final calcHashCode()I
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->value:Ljava/lang/Object;

    invoke-interface {v1, v2}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->valueHashCode(Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;

    if-eq v1, v2, :cond_d

    return v0

    :cond_d
    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    return v0

    :cond_1a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->value:Ljava/lang/Object;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->value:Ljava/lang/Object;

    invoke-interface {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->sameValue(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getName()Lcom/ctc/wstx/shaded/msv_core/util/StringPair;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->name:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    return-object v0
.end method

.method public getType()Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    return-object v0
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;->onValue(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;->onValue(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;->onValue(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)V

    return-void
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorBoolean;)Z
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorBoolean;->onValue(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)Z

    move-result p1

    return p1
.end method
