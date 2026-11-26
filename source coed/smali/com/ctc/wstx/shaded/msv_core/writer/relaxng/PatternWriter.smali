###### Class com.ctc.wstx.shaded.msv_core.writer.relaxng.PatternWriter (com.ctc.wstx.shaded.msv_core.writer.relaxng.PatternWriter)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;


# instance fields
.field protected final context:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/Context;

.field protected final writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/Context;->getWriter()Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->context:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/Context;

    return-void
.end method


# virtual methods
.method public isPredefinedType(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)Z
    .registers 3

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;

    if-nez v0, :cond_1a

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnionType;

    if-nez v0, :cond_1a

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ListType;

    if-nez v0, :cond_1a

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FinalComponent;

    if-nez v0, :cond_1a

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/EmptyStringType;

    if-nez v0, :cond_1a

    instance-of p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/NoneType;

    if-nez p1, :cond_1a

    const/4 p1, 0x1

    return p1

    :cond_1a
    const/4 p1, 0x0

    return p1
.end method

.method public onAnyString()V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v1, "text"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->element(Ljava/lang/String;)V

    return-void
.end method

.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v1, "attribute"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->context:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/Context;

    iget-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-interface {v0, v2}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/Context;->writeNameClass(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->visitUnary(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    return-void
.end method

.method public onChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;)V
    .registers 5

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v0, v1, :cond_c

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->onOptional(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-void

    :cond_c
    iget-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v2, v1, :cond_14

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->onOptional(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-void

    :cond_14
    const-string v0, "choice"

    const-class v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;

    invoke-virtual {p0, v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->visitBinExp(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;Ljava/lang/Class;)V

    return-void
.end method

.method public onConcur(Lcom/ctc/wstx/shaded/msv_core/grammar/ConcurExp;)V
    .registers 3

    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "the grammar includes concur, which is not supported"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public onData(Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;)V
    .registers 4

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    if-eqz v0, :cond_25

    move-object v0, p1

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->isPredefinedType(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)Z

    move-result p1

    if-eqz p1, :cond_21

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v1, "type"

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getName()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "data"

    invoke-virtual {p1, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->element(Ljava/lang/String;[Ljava/lang/String;)V

    return-void

    :cond_21
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->serializeDataType(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V

    return-void

    :cond_25
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "class"

    filled-new-array {v1, p1}, [Ljava/lang/String;

    move-result-object p1

    const-string v1, "data-unknown"

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->element(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v1, "element"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->context:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/Context;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/Context;->writeNameClass(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->visitUnary(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    return-void
.end method

.method public onEpsilon()V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v1, "empty"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->element(Ljava/lang/String;)V

    return-void
.end method

.method public onInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;)V
    .registers 4

    const-string v0, "interleave"

    const-class v1, Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;

    invoke-virtual {p0, v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->visitBinExp(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;Ljava/lang/Class;)V

    return-void
.end method

.method public onList(Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v1, "list"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->visitUnary(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    return-void
.end method

.method public onMixed(Lcom/ctc/wstx/shaded/msv_core/grammar/MixedExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v1, "mixed"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->visitUnary(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    return-void
.end method

.method public onNullSet()V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v1, "notAllowed"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->element(Ljava/lang/String;)V

    return-void
.end method

.method public onOneOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v1, "oneOrMore"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->visitUnary(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    return-void
.end method

.method public onOptional(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 4

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;

    if-eqz v0, :cond_a

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->onZeroOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;)V

    return-void

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v1, "optional"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->visitUnary(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    return-void
.end method

.method public abstract onOther(Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;)V
.end method

.method public abstract onRef(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V
.end method

.method public onSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;)V
    .registers 4

    const-string v0, "group"

    const-class v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;

    invoke-virtual {p0, v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->visitBinExp(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;Ljava/lang/Class;)V

    return-void
.end method

.method public onValue(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)V
    .registers 5

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    if-eqz v1, :cond_43

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->value:Ljava/lang/Object;

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$1;

    invoke-direct {v2, p0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;Ljava/util/List;)V

    invoke-interface {v0, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->convertToLexicalValue(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;

    move-result-object p1

    sget-object v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TokenType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TokenType;

    if-eq v0, v2, :cond_28

    const-string v2, "type"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_28
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    const-string v2, "value"

    invoke-virtual {v0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;[Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->characters(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    return-void

    :cond_43
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onZeroOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v1, "zeroOrMore"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->visitUnary(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    return-void
.end method

.method public param(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v1, "name"

    filled-new-array {v1, p1}, [Ljava/lang/String;

    move-result-object p1

    const-string v1, "param"

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;[Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->characters(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    return-void
.end method

.method public serializeDataType(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V
    .registers 9

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnionType;

    if-eqz v0, :cond_a

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnionType;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->serializeUnionType(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnionType;)V

    return-void

    :cond_a
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    move-object v2, p1

    :goto_15
    instance-of v3, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;

    const-string v4, "pattern"

    if-nez v3, :cond_130

    instance-of v3, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FinalComponent;

    if-eqz v3, :cond_21

    goto/16 :goto_130

    :cond_21
    instance-of v0, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ListType;

    if-eqz v0, :cond_2b

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->serializeListType(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    return-void

    :cond_2b
    instance-of p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ConcreteType;

    if-eqz p1, :cond_122

    instance-of p1, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/EmptyStringType;

    if-eqz p1, :cond_3b

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v0, "value"

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->element(Ljava/lang/String;)V

    return-void

    :cond_3b
    instance-of p1, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/NoneType;

    if-eqz p1, :cond_47

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v0, "notAllowed"

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->element(Ljava/lang/String;)V

    return-void

    :cond_47
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v0, "type"

    invoke-interface {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->getName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    const-string v2, "data"

    invoke-virtual {p1, v2, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;[Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :goto_5e
    if-ltz p1, :cond_11c

    invoke-virtual {v1, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;

    instance-of v3, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LengthFacet;

    if-eqz v3, :cond_7a

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LengthFacet;

    iget v0, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LengthFacet;->length:I

    int-to-long v5, v0

    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    const-string v3, "length"

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->param(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_112

    :cond_7a
    instance-of v3, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MinLengthFacet;

    if-eqz v3, :cond_8e

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MinLengthFacet;

    iget v0, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MinLengthFacet;->minLength:I

    int-to-long v5, v0

    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    const-string v3, "minLength"

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->param(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_112

    :cond_8e
    instance-of v3, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MaxLengthFacet;

    if-eqz v3, :cond_a2

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MaxLengthFacet;

    iget v0, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MaxLengthFacet;->maxLength:I

    int-to-long v5, v0

    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    const-string v3, "maxLength"

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->param(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_112

    :cond_a2
    instance-of v3, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PatternFacet;

    if-eqz v3, :cond_d4

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PatternFacet;

    const-string v3, ""

    const/4 v5, 0x0

    :goto_ab
    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PatternFacet;->getRegExps()[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;

    move-result-object v6

    array-length v6, v6

    if-ge v5, v6, :cond_d0

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_be

    const-string v6, "|"

    invoke-virtual {v3, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_be
    invoke-static {v3}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v6, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PatternFacet;->patterns:[Ljava/lang/String;

    aget-object v6, v6, v5

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v5, v5, 0x1

    goto :goto_ab

    :cond_d0
    invoke-virtual {p0, v4, v3}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->param(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_112

    :cond_d4
    instance-of v3, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TotalDigitsFacet;

    if-eqz v3, :cond_e7

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TotalDigitsFacet;

    iget v0, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TotalDigitsFacet;->precision:I

    int-to-long v5, v0

    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    const-string v3, "totalDigits"

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->param(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_112

    :cond_e7
    instance-of v3, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FractionDigitsFacet;

    if-eqz v3, :cond_fa

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FractionDigitsFacet;

    iget v0, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FractionDigitsFacet;->scale:I

    int-to-long v5, v0

    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    const-string v3, "fractionDigits"

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->param(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_112

    :cond_fa
    instance-of v3, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/RangeFacet;

    if-eqz v3, :cond_10e

    iget-object v3, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;->facetName:Ljava/lang/String;

    move-object v5, v0

    check-cast v5, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/RangeFacet;

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/RangeFacet;->limitValue:Ljava/lang/Object;

    const/4 v6, 0x0

    invoke-virtual {v0, v5, v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;->convertToLexicalValue(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->param(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_112

    :cond_10e
    instance-of v0, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceFacet;

    if-eqz v0, :cond_116

    :goto_112
    add-int/lit8 p1, p1, -0x1

    goto/16 :goto_5e

    :cond_116
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1

    :cond_11c
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    return-void

    :cond_122
    new-instance p1, Ljava/lang/Error;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_130
    :goto_130
    instance-of v3, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FinalComponent;

    if-eqz v3, :cond_13a

    invoke-interface {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->getBaseType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v2

    goto/16 :goto_15

    :cond_13a
    move-object v3, v2

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;

    iget-object v5, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;->facetName:Ljava/lang/String;

    const-string v6, "enumeration"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_14f

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EnumerationFacet;

    invoke-virtual {p0, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->serializeEnumeration(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EnumerationFacet;)V

    return-void

    :cond_14f
    const-string v6, "whiteSpace"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_164

    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "warning: unsupported whiteSpace facet is ignored"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-interface {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->getBaseType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v2

    goto/16 :goto_15

    :cond_164
    invoke-virtual {v0, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_170

    invoke-interface {v0, v4}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_176

    :cond_170
    invoke-virtual {v0, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, v2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    :cond_176
    iget-object v2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    goto/16 :goto_15
.end method

.method public serializeEnumeration(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EnumerationFacet;)V
    .registers 11

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EnumerationFacet;->values:Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object p2

    array-length v0, p2

    const-string v1, "choice"

    const/4 v2, 0x1

    if-le v0, v2, :cond_11

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    :cond_11
    const/4 v0, 0x0

    const/4 v3, 0x0

    :goto_13
    array-length v4, p2

    if-ge v3, v4, :cond_5d

    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4}, Ljava/util/Vector;-><init>()V

    aget-object v5, p2, v3

    new-instance v6, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$2;

    invoke-direct {v6, p0, v4}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$2;-><init>(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;Ljava/util/Vector;)V

    invoke-interface {p1, v5, v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->convertToLexicalValue(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$3;

    invoke-direct {v6, p0, v4}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$3;-><init>(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;Ljava/util/Vector;)V

    invoke-virtual {p1, v5, v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->isValid(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Z

    move-result v6

    const-string v7, "type"

    invoke-virtual {v4, v7}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getConcreteType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ConcreteType;

    move-result-object v7

    invoke-virtual {v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    if-eqz v6, :cond_5a

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    new-array v7, v0, [Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    const-string v7, "value"

    invoke-virtual {v6, v7, v4}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;[Ljava/lang/String;)V

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {v4, v5}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->characters(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {v4, v7}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    :cond_5a
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_5d
    array-length p1, p2

    if-le p1, v2, :cond_65

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    :cond_65
    return-void
.end method

.method public serializeListType(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V
    .registers 7

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getConcreteType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ConcreteType;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ListType;

    const-string v1, "length"

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getFacetObject(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;

    move-result-object v2

    const/4 v3, 0x0

    const-string v4, "list"

    if-eqz v2, :cond_2e

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getFacetObject(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LengthFacet;

    iget p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LengthFacet;->length:I

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {v1, v4}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    :goto_1e
    if-ge v3, p1, :cond_28

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ListType;->itemType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->serializeDataType(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1e

    :cond_28
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v4}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    return-void

    :cond_2e
    const-string v1, "maxLength"

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getFacetObject(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;

    move-result-object v1

    if-nez v1, :cond_68

    const-string v1, "minLength"

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getFacetObject(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MinLengthFacet;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {v1, v4}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    if-eqz p1, :cond_51

    :goto_45
    iget v1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MinLengthFacet;->minLength:I

    if-ge v3, v1, :cond_51

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ListType;->itemType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->serializeDataType(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_45

    :cond_51
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v1, "zeroOrMore"

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    iget-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ListType;->itemType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->serializeDataType(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v4}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    return-void

    :cond_68
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "warning: maxLength facet to list type is not properly converted."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public serializeUnionType(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnionType;)V
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v1, "choice"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_8
    iget-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnionType;->memberTypes:[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    array-length v3, v2

    if-ge v0, v3, :cond_15

    aget-object v2, v2, v0

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->serializeDataType(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_15
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    return-void
.end method

.method public visitBinExp(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;Ljava/lang/Class;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p3, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->getChildren()[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p2

    const/4 p3, 0x0

    :goto_a
    array-length v0, p2

    if-ge p3, v0, :cond_15

    aget-object v0, p2, p3

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_a

    :cond_15
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    return-void
.end method

.method public visitUnary(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 3

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;

    if-eqz v0, :cond_11

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->visitUnary(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    return-void

    :cond_11
    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.writer.relaxng.PatternWriter.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.writer.relaxng.PatternWriter$1)
.class Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;

.field final synthetic val$ns:Ljava/util/List;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$1;->val$ns:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$1;->val$ns:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$1;->val$ns:Ljava/util/List;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "xmlns:ns"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$1;->val$ns:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "ns"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.writer.relaxng.PatternWriter.AnonymousClass2 (com.ctc.wstx.shaded.msv_core.writer.relaxng.PatternWriter$2)
.class Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;

.field final synthetic val$ns:Ljava/util/Vector;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;Ljava/util/Vector;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$2;->val$ns:Ljava/util/Vector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$2;->val$ns:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$2;->val$ns:Ljava/util/Vector;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "xmlns:ns"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$2;->val$ns:Ljava/util/Vector;

    invoke-virtual {v1, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "ns"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.writer.relaxng.PatternWriter.AnonymousClass3 (com.ctc.wstx.shaded.msv_core.writer.relaxng.PatternWriter$3)
.class Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;

.field final synthetic val$ns:Ljava/util/Vector;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;Ljava/util/Vector;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$3;->this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$3;->val$ns:Ljava/util/Vector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBaseUri()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public isNotation(Ljava/lang/String;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public isUnparsedEntity(Ljava/lang/String;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public resolveNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "ns"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return-object p1

    :cond_a
    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter$3;->val$ns:Ljava/util/Vector;

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v1, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method
