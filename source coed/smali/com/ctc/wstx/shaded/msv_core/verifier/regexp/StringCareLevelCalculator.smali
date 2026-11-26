###### Class com.ctc.wstx.shaded.msv_core.verifier.regexp.StringCareLevelCalculator (com.ctc.wstx.shaded.msv_core.verifier.regexp.StringCareLevelCalculator)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringCareLevelCalculator;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;


# static fields
.field private static final ANY_STRING:Ljava/lang/String; = "anyString"

.field private static final NO_STRING:Ljava/lang/String; = "noString"

.field private static final SOME_STRING:Ljava/lang/String; = "someString"

.field protected static final theInstance:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringCareLevelCalculator;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringCareLevelCalculator;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringCareLevelCalculator;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringCareLevelCalculator;->theInstance:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringCareLevelCalculator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static calc(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)I
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringCareLevelCalculator;->theInstance:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringCareLevelCalculator;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "anyString"

    if-ne p0, v0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const-string v0, "noString"

    if-ne p0, v0, :cond_12

    const/4 p0, 0x0

    return p0

    :cond_12
    const/4 p0, 0x2

    return p0
.end method

.method private doChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object v0

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    const-string v1, "anyString"

    if-ne v0, v1, :cond_13

    if-ne p1, v1, :cond_13

    return-object v1

    :cond_13
    const-string v1, "noString"

    if-ne v0, v1, :cond_1a

    if-ne p1, v1, :cond_1a

    return-object v1

    :cond_1a
    const-string p1, "someString"

    return-object p1
.end method


# virtual methods
.method public onAnyString()Ljava/lang/Object;
    .registers 2

    const-string v0, "anyString"

    return-object v0
.end method

.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)Ljava/lang/Object;
    .registers 2

    const-string p1, "noString"

    return-object p1
.end method

.method public onChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;)Ljava/lang/Object;
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringCareLevelCalculator;->doChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onConcur(Lcom/ctc/wstx/shaded/msv_core/grammar/ConcurExp;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object v0

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    const-string v1, "anyString"

    if-ne v0, v1, :cond_13

    if-ne p1, v1, :cond_13

    return-object v1

    :cond_13
    const-string v1, "noString"

    if-eq v0, v1, :cond_1d

    if-ne p1, v1, :cond_1a

    goto :goto_1d

    :cond_1a
    const-string p1, "someString"

    return-object p1

    :cond_1d
    :goto_1d
    return-object v1
.end method

.method public onData(Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;->except:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v0, v1, :cond_17

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    if-eqz v0, :cond_17

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->isAlwaysValid()Z

    move-result p1

    if-eqz p1, :cond_17

    const-string p1, "anyString"

    return-object p1

    :cond_17
    const-string p1, "someString"

    return-object p1
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)Ljava/lang/Object;
    .registers 2

    const-string p1, "noString"

    return-object p1
.end method

.method public onEpsilon()Ljava/lang/Object;
    .registers 2

    const-string v0, "noString"

    return-object v0
.end method

.method public onInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;)Ljava/lang/Object;
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringCareLevelCalculator;->doChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onList(Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;)Ljava/lang/Object;
    .registers 2

    const-string p1, "someString"

    return-object p1
.end method

.method public onMixed(Lcom/ctc/wstx/shaded/msv_core/grammar/MixedExp;)Ljava/lang/Object;
    .registers 2

    const-string p1, "anyString"

    return-object p1
.end method

.method public onNullSet()Ljava/lang/Object;
    .registers 2

    const-string v0, "noString"

    return-object v0
.end method

.method public onOneOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;)Ljava/lang/Object;
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onOther(Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;)Ljava/lang/Object;
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onRef(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)Ljava/lang/Object;
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result v0

    if-nez v0, :cond_f

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_f
    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringCareLevelCalculator;->doChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onValue(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)Ljava/lang/Object;
    .registers 2

    const-string p1, "someString"

    return-object p1
.end method
