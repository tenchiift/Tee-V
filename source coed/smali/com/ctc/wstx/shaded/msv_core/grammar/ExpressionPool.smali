###### Class com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool (com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final expTable:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->expTable:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->expTable:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->expTable:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    return-void
.end method


# virtual methods
.method public final createAnyString()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->anyString:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method

.method public final createAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->anyString:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-direct {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->unify(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public final createAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 5

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne p2, v0, :cond_5

    return-object p2

    :cond_5
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    invoke-direct {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    invoke-virtual {v0, p3}, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->setDefaultValue(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->unify(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public final createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 5

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne p1, v0, :cond_5

    return-object p2

    :cond_5
    if-ne p2, v0, :cond_8

    goto :goto_52

    :cond_8
    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne p1, v0, :cond_13

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result v1

    if-eqz v1, :cond_13

    return-object p2

    :cond_13
    if-ne p2, v0, :cond_1c

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result v0

    if-eqz v0, :cond_1c

    return-object p1

    :cond_1c
    instance-of v0, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;

    if-eqz v0, :cond_2f

    check-cast p2, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;

    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1

    :cond_2f
    move-object v0, p1

    :goto_30
    if-ne v0, p2, :cond_33

    goto :goto_52

    :cond_33
    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;

    if-nez v1, :cond_4c

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->expTable:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    const-class v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;

    invoke-virtual {v0, p1, p2, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->getBinExp(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/Class;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    if-nez v0, :cond_4b

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;

    invoke-direct {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->unify(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1

    :cond_4b
    return-object v0

    :cond_4c
    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v1, p2, :cond_53

    :goto_52
    return-object p1

    :cond_53
    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    goto :goto_30
.end method

.method public final createConcur(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 5

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eq p1, v0, :cond_38

    if-ne p2, v0, :cond_7

    goto :goto_38

    :cond_7
    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne p1, v1, :cond_12

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result p1

    if-eqz p1, :cond_38

    goto :goto_1a

    :cond_12
    if-ne p2, v1, :cond_1b

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result p1

    if-eqz p1, :cond_38

    :goto_1a
    return-object v1

    :cond_1b
    instance-of v0, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/ConcurExp;

    if-eqz v0, :cond_2e

    check-cast p2, Lcom/ctc/wstx/shaded/msv_core/grammar/ConcurExp;

    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createConcur(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createConcur(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1

    :cond_2e
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ConcurExp;

    invoke-direct {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ConcurExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->unify(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1

    :cond_38
    :goto_38
    return-object v0
.end method

.method public final createData(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 4

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, p1, p2, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createData(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/util/StringPair;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public final createData(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/util/StringPair;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;

    invoke-direct {v0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;-><init>(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/util/StringPair;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->unify(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public final createData(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 5

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->getNamespaceUri()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_8

    const-string v0, "\u0000"

    :cond_8
    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->displayName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createData(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public final createEpsilon()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method

.method public final createInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 4

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne p1, v0, :cond_5

    return-object p2

    :cond_5
    if-ne p2, v0, :cond_8

    return-object p1

    :cond_8
    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eq p1, v0, :cond_2c

    if-ne p2, v0, :cond_f

    goto :goto_2c

    :cond_f
    instance-of v0, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;

    if-eqz v0, :cond_22

    check-cast p2, Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;

    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1

    :cond_22
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;

    invoke-direct {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->unify(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1

    :cond_2c
    :goto_2c
    return-object v0
.end method

.method public final createList(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 3

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne p1, v0, :cond_5

    return-object p1

    :cond_5
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->unify(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public final createMixed(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 3

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne p1, v0, :cond_c

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->anyString:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object p1

    :cond_c
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/MixedExp;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/MixedExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->unify(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public final createNullSet()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method

.method public final createOneOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 3

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eq p1, v0, :cond_1a

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->anyString:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eq p1, v0, :cond_1a

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eq p1, v0, :cond_1a

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;

    if-eqz v0, :cond_11

    return-object p1

    :cond_11
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->unify(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    :cond_1a
    return-object p1
.end method

.method public final createOptional(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 3

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public final createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 5

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eq p1, v0, :cond_36

    if-ne p2, v0, :cond_7

    goto :goto_36

    :cond_7
    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne p1, v0, :cond_c

    return-object p2

    :cond_c
    if-ne p2, v0, :cond_f

    return-object p1

    :cond_f
    instance-of v0, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;

    if-eqz v0, :cond_22

    check-cast p2, Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;

    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1

    :cond_22
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->expTable:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    const-class v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;

    invoke-virtual {v0, p1, p2, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->getBinExp(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/Class;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    if-nez v0, :cond_36

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;

    invoke-direct {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->unify(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1

    :cond_36
    :goto_36
    return-object v0
.end method

.method public final createValue(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/util/StringPair;Ljava/lang/Object;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;

    invoke-direct {v0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;-><init>(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/util/StringPair;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->unify(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public final createValue(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Ljava/lang/Object;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 6

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    const-string v1, ""

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->displayName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createValue(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/util/StringPair;Ljava/lang/Object;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public final createZeroOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createOneOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createOptional(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public final unify(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->expTable:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->get(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    if-nez v0, :cond_20

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->expTable:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    monitor-enter v1

    :try_start_b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->expTable:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->get(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    if-nez v0, :cond_1c

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->expTable:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->put(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    monitor-exit v1

    return-object p1

    :catchall_1a
    move-exception p1

    goto :goto_1e

    :cond_1c
    monitor-exit v1

    return-object v0

    :goto_1e
    monitor-exit v1
    :try_end_1f
    .catchall {:try_start_b .. :try_end_1f} :catchall_1a

    throw p1

    :cond_20
    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool.ClosedHash (com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool$ClosedHash)
.class public final Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ClosedHash"
.end annotation


# static fields
.field private static final initialCapacity:I = 0xbf

.field private static final loadFactor:F = 0.3f

.field private static final serialPersistentFields:[Ljava/io/ObjectStreamField;

.field private static final serialVersionUID:J = -0x28952fb1101712e4L


# instance fields
.field private count:I

.field private parent:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

.field private table:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field private threshold:I


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Ljava/io/ObjectStreamField;

    const-string v1, "count"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v1, v2}, Ljava/io/ObjectStreamField;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v1, Ljava/io/ObjectStreamField;

    const-string v2, "streamVersion"

    sget-object v3, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-direct {v1, v2, v3}, Ljava/io/ObjectStreamField;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v2, Ljava/io/ObjectStreamField;

    const-string v3, "parent"

    const-class v4, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v2, v3, v4}, Ljava/io/ObjectStreamField;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/io/ObjectStreamField;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    aput-object v2, v3, v0

    sput-object v3, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->serialPersistentFields:[Ljava/io/ObjectStreamField;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xbf

    new-array v0, v0, [Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->table:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/16 v0, 0x39

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->threshold:I

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    return-void
.end method

.method private getBinExp(ILcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/Class;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    if-eqz v0, :cond_b

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->getBinExp(ILcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/Class;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    if-eqz v0, :cond_b

    return-object v0

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->table:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const v1, 0x7fffffff

    and-int/2addr v1, p1

    array-length v2, v0

    rem-int/2addr v1, v2

    :goto_13
    aget-object v2, v0, v1

    if-nez v2, :cond_19

    const/4 p1, 0x0

    return-object p1

    :cond_19
    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->hashCode()I

    move-result v3

    if-ne v3, p1, :cond_30

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v3, p4, :cond_30

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;

    iget-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v3, p2, :cond_30

    iget-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v3, p3, :cond_30

    return-object v2

    :cond_30
    add-int/lit8 v1, v1, 0x1

    array-length v2, v0

    rem-int/2addr v1, v2

    goto :goto_13
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readFields()Ljava/io/ObjectInputStream$GetField;

    move-result-object v0

    const-string v1, "streamVersion"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/io/ObjectInputStream$GetField;->get(Ljava/lang/String;B)B

    move-result v1

    const-string v3, "parent"

    const-string v4, "count"

    const/4 v5, 0x0

    if-nez v1, :cond_33

    invoke-virtual {v0, v4, v2}, Ljava/io/ObjectInputStream$GetField;->get(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->count:I

    invoke-virtual {v0, v3, v5}, Ljava/io/ObjectInputStream$GetField;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    const-string p1, "table"

    invoke-virtual {v0, p1, v5}, Ljava/io/ObjectInputStream$GetField;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->table:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const-string p1, "threshold"

    invoke-virtual {v0, p1, v2}, Ljava/io/ObjectInputStream$GetField;->get(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->threshold:I

    return-void

    :cond_33
    invoke-virtual {v0, v4, v2}, Ljava/io/ObjectInputStream$GetField;->get(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v3, v5}, Ljava/io/ObjectInputStream$GetField;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    int-to-float v0, v1

    const v1, 0x3e99999a    # 0.3f

    div-float/2addr v0, v1

    float-to-int v0, v0

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0xa

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->count:I

    mul-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->threshold:I

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->count:I

    new-array v0, v0, [Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->table:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :goto_55
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->count:I

    if-ge v2, v0, :cond_65

    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->put(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_55

    :cond_65
    return-void
.end method

.method private rehash()V
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->table:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    array-length v1, v0

    mul-int/lit8 v2, v1, 0x2

    add-int/lit8 v2, v2, 0x1

    new-array v3, v2, [Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :goto_9
    add-int/lit8 v4, v1, -0x1

    if-lez v1, :cond_28

    aget-object v1, v0, v4

    if-eqz v1, :cond_26

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->hashCode()I

    move-result v1

    const v5, 0x7fffffff

    and-int/2addr v1, v5

    rem-int/2addr v1, v2

    :goto_1a
    aget-object v5, v3, v1

    if-eqz v5, :cond_22

    add-int/lit8 v1, v1, 0x1

    rem-int/2addr v1, v2

    goto :goto_1a

    :cond_22
    aget-object v5, v0, v4

    aput-object v5, v3, v1

    :cond_26
    move v1, v4

    goto :goto_9

    :cond_28
    int-to-float v0, v2

    const v1, 0x3e99999a    # 0.3f

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->threshold:I

    iput-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->table:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->putFields()Ljava/io/ObjectOutputStream$PutField;

    move-result-object v0

    const-string v1, "count"

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->count:I

    invoke-virtual {v0, v1, v2}, Ljava/io/ObjectOutputStream$PutField;->put(Ljava/lang/String;I)V

    const-string v1, "parent"

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    invoke-virtual {v0, v1, v2}, Ljava/io/ObjectOutputStream$PutField;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "streamVersion"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/io/ObjectOutputStream$PutField;->put(Ljava/lang/String;B)V

    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->writeFields()V

    const/4 v0, 0x0

    :goto_1c
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->table:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    array-length v2, v1

    if-ge v0, v2, :cond_2b

    aget-object v1, v1, v0

    if-eqz v1, :cond_28

    invoke-virtual {p1, v1}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    :cond_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_1c

    :cond_2b
    return-void
.end method


# virtual methods
.method public get(ILcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/Class;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    if-eqz v0, :cond_b

    invoke-virtual {v0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->get(ILcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/Class;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    if-eqz v0, :cond_b

    return-object v0

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->table:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const v1, 0x7fffffff

    and-int/2addr v1, p1

    array-length v2, v0

    rem-int/2addr v1, v2

    :goto_13
    aget-object v2, v0, v1

    if-nez v2, :cond_19

    const/4 p1, 0x0

    return-object p1

    :cond_19
    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->hashCode()I

    move-result v3

    if-ne v3, p1, :cond_2c

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v3, p3, :cond_2c

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;

    iget-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v3, p2, :cond_2c

    return-object v2

    :cond_2c
    add-int/lit8 v1, v1, 0x1

    array-length v2, v0

    rem-int/2addr v1, v2

    goto :goto_13
.end method

.method public get(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;

    if-eqz v0, :cond_b

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->get(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    if-eqz v0, :cond_b

    return-object v0

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->table:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->hashCode()I

    move-result v1

    const v2, 0x7fffffff

    and-int/2addr v1, v2

    array-length v2, v0

    rem-int/2addr v1, v2

    :goto_17
    aget-object v2, v0, v1

    if-nez v2, :cond_1d

    const/4 p1, 0x0

    return-object p1

    :cond_1d
    invoke-virtual {v2, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    return-object v2

    :cond_24
    add-int/lit8 v1, v1, 0x1

    array-length v2, v0

    rem-int/2addr v1, v2

    goto :goto_17
.end method

.method public getBinExp(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/Class;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->hashCode()I

    move-result v0

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p3}, Ljava/lang/Object;->hashCode()I

    move-result v0

    xor-int/2addr v0, v1

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->getBinExp(ILcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/Class;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public put(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 5

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->count:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->threshold:I

    if-lt v0, v1, :cond_9

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->rehash()V

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->table:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->hashCode()I

    move-result v1

    const v2, 0x7fffffff

    and-int/2addr v1, v2

    array-length v2, v0

    rem-int/2addr v1, v2

    :goto_15
    aget-object v2, v0, v1

    if-eqz v2, :cond_1e

    add-int/lit8 v1, v1, 0x1

    array-length v2, v0

    rem-int/2addr v1, v2

    goto :goto_15

    :cond_1e
    aput-object p1, v0, v1

    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->count:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool$ClosedHash;->count:I

    return-void
.end method
