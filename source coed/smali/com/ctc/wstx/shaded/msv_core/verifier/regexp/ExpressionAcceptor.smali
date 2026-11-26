###### Class com.ctc.wstx.shaded.msv_core.verifier.regexp.ExpressionAcceptor (com.ctc.wstx.shaded.msv_core.verifier.regexp.ExpressionAcceptor)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;


# instance fields
.field protected final docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

.field private expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field protected final ignoreUndeclaredAttributes:Z


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-boolean p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->ignoreUndeclaredAttributes:Z

    return-void
.end method

.method private concatenateMessages(Ljava/util/List;ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    const/4 v1, 0x0

    invoke-virtual {v0, p3, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor$1;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;)V

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const-string v0, ""

    const/4 v2, 0x0

    :goto_12
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_36

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_22

    invoke-static {v0, p3}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_22
    invoke-static {v0}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_36
    if-eqz p2, :cond_4a

    invoke-static {v0}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    invoke-virtual {p2, p4, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4a
    return-object v0
.end method

.method private concatenateMessages(Ljava/util/Set;ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;Z",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, p1}, Ljava/util/Vector;-><init>(Ljava/util/Collection;)V

    invoke-direct {p0, v0, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->concatenateMessages(Ljava/util/List;ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final createRecoveryAcceptors()Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;
    .registers 8

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->cccec:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->get(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Z)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->resCalc:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    sget-object v5, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AnyElementToken;->theInstance:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;

    invoke-virtual {v1, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;->calcResidual(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v1

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v4, v5, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v1

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    sget-boolean v4, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz v4, :cond_56

    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "content model of recovery acceptor:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionPrinter;->printContentModel(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "continuation of recovery acceptor:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionPrinter;->printSmallest(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_56
    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->createAcceptor(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;I)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object v0

    return-object v0
.end method

.method private diagnoseBadAttributeValue(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeRecoveryToken;)Ljava/lang/String;
    .registers 9

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeRecoveryToken;->getFailedExp()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;

    const/4 v2, 0x0

    if-eqz v1, :cond_32

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;->getType()Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object v1

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/NoneType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/NoneType;

    if-ne v1, v3, :cond_1e

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    const-string v1, "Diagnosis.UndeclaredAttribute"

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->qName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1e
    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->value:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->getDiagnosisFromTypedString(Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_27

    return-object v2

    :cond_27
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    const-string v2, "Diagnosis.BadAttributeValue.DataType"

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->qName:Ljava/lang/String;

    invoke-virtual {v1, v2, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_32
    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;

    if-eqz v1, :cond_76

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->getChildren()[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_43
    array-length v5, v0

    if-ge v3, v5, :cond_5c

    aget-object v5, v0, v3

    instance-of v6, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;

    if-eqz v6, :cond_58

    check-cast v5, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->value:Ljava/lang/Object;

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_59

    :cond_58
    const/4 v4, 0x1

    :goto_59
    add-int/lit8 v3, v3, 0x1

    goto :goto_43

    :cond_5c
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v0

    if-nez v0, :cond_63

    return-object v2

    :cond_63
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->qName:Ljava/lang/String;

    const-string v2, "Diagnosis.BadAttributeValue.Separator"

    const-string v3, "Diagnosis.BadAttributeValue.More"

    invoke-direct {p0, v1, v4, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->concatenateMessages(Ljava/util/Set;ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Diagnosis.BadAttributeValue.WrapUp"

    invoke-virtual {v0, v2, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_76
    return-object v2
.end method

.method private diagnoseBadTagName(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Ljava/lang/String;
    .registers 13

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->cccec:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->get(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Z)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;

    move-result-object v1

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v1, v3, :cond_1c

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    const-string v1, "Diagnosis.ElementNotAllowed"

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->qName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1c
    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->isComplex()Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_24

    return-object v3

    :cond_24
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->getMatchedElements()[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    move-result-object v4

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->numMatchedElements()I

    move-result v0

    move-object v6, v3

    const/4 v5, 0x0

    :goto_33
    const/4 v7, 0x1

    if-ge v2, v0, :cond_a4

    aget-object v8, v4, v2

    iget-object v8, v8, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v9, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v9, v9, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {v8, v9}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->getExpandedExp(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v8

    sget-object v9, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v8, v9, :cond_47

    goto :goto_a1

    :cond_47
    aget-object v8, v4, v2

    invoke-virtual {v8}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v8

    instance-of v9, v8, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    if-eqz v9, :cond_70

    move-object v7, v8

    check-cast v7, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iget-object v9, v7, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->localName:Ljava/lang/String;

    iget-object v10, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_60

    iget-object v6, v7, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->namespaceURI:Ljava/lang/String;

    :cond_60
    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    const-string v9, "Diagnosis.SimpleNameClass"

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v9, v8}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_a1

    :cond_70
    instance-of v9, v8, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    if-eqz v9, :cond_84

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    check-cast v8, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    iget-object v8, v8, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;->namespaceURI:Ljava/lang/String;

    const-string v9, "Diagnosis.NamespaceNameClass"

    invoke-virtual {v7, v9, v8}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_a1

    :cond_84
    instance-of v9, v8, Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;

    if-eqz v9, :cond_a0

    check-cast v8, Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;

    iget-object v8, v8, Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;->child:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    instance-of v9, v8, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    if-eqz v9, :cond_a0

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    check-cast v8, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    iget-object v8, v8, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;->namespaceURI:Ljava/lang/String;

    const-string v9, "Diagnosis.NotNamespaceNameClass"

    invoke-virtual {v7, v9, v8}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_a1

    :cond_a0
    const/4 v5, 0x1

    :goto_a1
    add-int/lit8 v2, v2, 0x1

    goto :goto_33

    :cond_a4
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v0

    if-nez v0, :cond_ab

    return-object v3

    :cond_ab
    if-eqz v6, :cond_c9

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v0

    if-ne v0, v7, :cond_be

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    const-string v1, "Diagnosis.BadTagName.WrongNamespace"

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, v6}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_be
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    const-string v1, "Diagnosis.BadTagName.ProbablyWrongNamespace"

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, v6}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_c9
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->qName:Ljava/lang/String;

    const-string v2, "Diagnosis.BadTagName.Separator"

    const-string v3, "Diagnosis.BadTagName.More"

    invoke-direct {p0, v1, v5, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->concatenateMessages(Ljava/util/Set;ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Diagnosis.BadTagName.WrapUp"

    invoke-virtual {v0, v2, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private diagnoseMissingAttribute(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Ljava/lang/String;
    .registers 8

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->attPicker:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributePicker;

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result v1

    if-nez v1, :cond_8d

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    const/4 v2, 0x0

    :goto_16
    instance-of v3, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;

    const/4 v4, 0x1

    if-eqz v3, :cond_33

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;

    iget-object v3, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    instance-of v5, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    if-eqz v5, :cond_2f

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_30

    :cond_2f
    const/4 v2, 0x1

    :goto_30
    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    goto :goto_16

    :cond_33
    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/4 v5, 0x0

    if-ne v0, v3, :cond_39

    return-object v5

    :cond_39
    instance-of v3, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    if-eqz v3, :cond_83

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    instance-of v3, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    if-eqz v3, :cond_4d

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_4e

    :cond_4d
    const/4 v2, 0x1

    :goto_4e
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v0

    if-nez v0, :cond_55

    return-object v5

    :cond_55
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v0

    if-ne v0, v4, :cond_70

    if-nez v2, :cond_70

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->qName:Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Diagnosis.MissingAttribute.Simple"

    invoke-virtual {v0, v2, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_70
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->qName:Ljava/lang/String;

    const-string v3, "Diagnosis.MissingAttribute.Separator"

    const-string v4, "Diagnosis.MissingAttribute.More"

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->concatenateMessages(Ljava/util/Set;ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Diagnosis.MissingAttribute.WrapUp"

    invoke-virtual {v0, v2, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_83
    new-instance p1, Ljava/lang/Error;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8d
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method private diagnoseUnexpectedLiteral(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)Ljava/lang/String;
    .registers 9

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringRecoveryToken;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringRecoveryToken;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->resCalc:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v1, v2, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;->calcResidual(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v1

    sget-object v2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v1, v2, :cond_22

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v1, "Diagnosis.StringNotAllowed"

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_22
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v2, v3, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringRecoveryToken;->failedExps:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_99

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringRecoveryToken;->failedExps:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;

    :try_start_44
    invoke-interface {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;->getType()Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object v3

    iget-object v4, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    iget-object v5, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->context:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;

    invoke-interface {v3, v4, v5}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->checkValid(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V

    instance-of v3, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;

    if-eqz v3, :cond_7e

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;

    iget-object v3, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    iget-object v4, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->value:Ljava/lang/Object;

    iget-object v5, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->context:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;

    invoke-interface {v3, v5, v0}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v3, v4, v0}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->sameValue(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7e

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    const-string v2, "Diagnosis.BadLiteral.IncorrectValue"

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->value:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v1, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_7b
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_44 .. :try_end_7b} :catch_7c

    return-object p1

    :catch_7c
    move-exception v0

    goto :goto_7f

    :cond_7e
    return-object v2

    :goto_7f
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_8a

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_8a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v1, "Diagnosis.BadLiteral.Generic"

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_99
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringRecoveryToken;->failedExps:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v4, 0x0

    :goto_a5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_c3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;

    instance-of v6, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;

    if-eqz v6, :cond_c1

    check-cast v5, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->value:Ljava/lang/Object;

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_a5

    :cond_c1
    const/4 v4, 0x1

    goto :goto_a5

    :cond_c3
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v0

    if-nez v0, :cond_ca

    return-object v2

    :cond_ca
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    const-string v2, "Diagnosis.BadLiteral.Separator"

    const-string v3, "Diagnosis.BadLiteral.More"

    invoke-direct {p0, v1, v4, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->concatenateMessages(Ljava/util/Set;ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v2, "Diagnosis.BadLiteral.WrapUp"

    invoke-virtual {v0, v2, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getDiagnosisFromTypedString(Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)Ljava/lang/String;
    .registers 4

    :try_start_0
    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;->getType()Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object p1

    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->context:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;

    invoke-interface {p1, v0, p2}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->checkValid(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V
    :try_end_b
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_0 .. :try_end_b} :catch_d

    const/4 p1, 0x0

    return-object p1

    :catch_d
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public abstract createAcceptor(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;I)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;
.end method

.method public createChildAcceptor(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->cccec:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->get(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;

    move-result-object v1

    iget-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eq v2, v3, :cond_6f

    sget-boolean p2, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz p2, :cond_5e

    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "accept start tag <"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->qName:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ">. combined content pattern is"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    iget-object p2, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-static {p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionPrinter;->printContentModel(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    iget-object p1, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eqz p1, :cond_57

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "continuation is:\n"

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionPrinter;->printContentModel(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_5e

    :cond_57
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p2, "no continuation"

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_5e
    :goto_5e
    iget-object p1, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object p2, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->getMatchedElements()[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    move-result-object v1

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->numMatchedElements()I

    move-result v0

    invoke-virtual {p0, p1, p2, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->createAcceptor(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;I)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p1

    return-object p1

    :cond_6f
    if-nez p2, :cond_73

    const/4 p1, 0x0

    return-object p1

    :cond_73
    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->diagnoseBadTagName(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    if-nez v0, :cond_87

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    const-string v1, "Diagnosis.BadTagName.Generic"

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->qName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    :cond_87
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->createRecoveryAcceptors()Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p1

    return-object p1
.end method

.method public diagnoseUncompletedContent()Ljava/lang/String;
    .registers 10

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->cccec:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->get(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Z)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->getMatchedElements()[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    move-result-object v4

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->numMatchedElements()I

    move-result v0

    const/4 v5, 0x0

    :goto_19
    if-ge v3, v0, :cond_69

    aget-object v6, v4, v3

    invoke-virtual {v6}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v6

    instance-of v7, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    if-eqz v7, :cond_35

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    const-string v8, "Diagnosis.SimpleNameClass"

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v8, v6}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_66

    :cond_35
    instance-of v7, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    if-eqz v7, :cond_49

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    check-cast v6, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    iget-object v6, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;->namespaceURI:Ljava/lang/String;

    const-string v8, "Diagnosis.NamespaceNameClass"

    invoke-virtual {v7, v8, v6}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_66

    :cond_49
    instance-of v7, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;

    if-eqz v7, :cond_65

    check-cast v6, Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;

    iget-object v6, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;->child:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    instance-of v7, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    if-eqz v7, :cond_65

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    check-cast v6, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    iget-object v6, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;->namespaceURI:Ljava/lang/String;

    const-string v8, "Diagnosis.NotNamespaceNameClass"

    invoke-virtual {v7, v8, v6}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_66

    :cond_65
    const/4 v5, 0x1

    :goto_66
    add-int/lit8 v3, v3, 0x1

    goto :goto_19

    :cond_69
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v0

    if-nez v0, :cond_70

    return-object v2

    :cond_70
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    const-string v3, "Diagnosis.UncompletedContent.Separator"

    const-string v4, "Diagnosis.UncompletedContent.More"

    invoke-direct {p0, v1, v5, v3, v4}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->concatenateMessages(Ljava/util/Set;ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "Diagnosis.UncompletedContent.WrapUp"

    invoke-virtual {v0, v3, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method

.method public getStringCareLevel()I
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->verifierTag:Ljava/lang/Object;

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag;

    if-nez v1, :cond_f

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag;

    invoke-direct {v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag;-><init>()V

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->verifierTag:Ljava/lang/Object;

    :cond_f
    iget v0, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag;->stringCareLevel:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_1c

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringCareLevelCalculator;->calc(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)I

    move-result v0

    iput v0, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag;->stringCareLevel:I

    :cond_1c
    iget v0, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag;->stringCareLevel:I

    return v0
.end method

.method public isAcceptState(Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z
    .registers 3

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result p1

    return p1

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result v0

    if-eqz v0, :cond_13

    const/4 p1, 0x1

    return p1

    :cond_13
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->diagnoseUncompletedContent()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    const/4 p1, 0x0

    return p1
.end method

.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z
    .registers 9

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->attFeeder:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeFeeder;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-boolean v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->ignoreUndeclaredAttributes:Z

    invoke-virtual {v0, v1, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeFeeder;->feed(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;Z)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/4 v2, 0x1

    if-eq v0, v1, :cond_2f

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    sget-boolean p1, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz p1, :cond_2e

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "-- residual after :"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionPrinter;->printContentModel(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_2e
    return v2

    :cond_2f
    if-nez p2, :cond_33

    const/4 p1, 0x0

    return p1

    :cond_33
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->createRecoveryAttToken()Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeRecoveryToken;

    move-result-object v0

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->attFeeder:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeFeeder;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-boolean v5, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->ignoreUndeclaredAttributes:Z

    invoke-virtual {v3, v4, v0, v5}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeFeeder;->feed(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;Z)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v3

    if-ne v3, v1, :cond_62

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v0, v1, :cond_55

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    const-string v0, "Diagnosis.ContentModelIsNullset"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    goto :goto_61

    :cond_55
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    const-string v1, "Diagnosis.UndeclaredAttribute"

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->qName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    :goto_61
    return v2

    :cond_62
    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->diagnoseBadAttributeValue(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeRecoveryToken;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    if-nez v0, :cond_76

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    const-string v1, "Diagnosis.BadAttributeValue.Generic"

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->qName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    :cond_76
    iput-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return v2
.end method

.method public final onAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)Z
    .registers 16

    invoke-static {p5}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/IDContextProviderWrapper;->create(Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider;)Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;

    move-result-object v5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v6, p6

    move-object v7, p7

    invoke-virtual/range {v0 .. v7}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->onAttribute2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)Z

    move-result p1

    return p1
.end method

.method public final onAttribute2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)Z
    .registers 11

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->attToken:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;

    invoke-direct {v2, v0, p4, p5, p7}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)V

    invoke-virtual {v1, p1, p2, p3, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->reinit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->attToken:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;

    invoke-virtual {p0, p1, p6}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->onAttribute(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z

    move-result p1

    return p1
.end method

.method public onEndAttributes(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->attPruner:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributePruner;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributePruner;->prune(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/4 v2, 0x1

    if-eq v0, v1, :cond_12

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return v2

    :cond_12
    if-nez p2, :cond_16

    const/4 p1, 0x0

    return p1

    :cond_16
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v0, v1, :cond_26

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    const-string v0, "Diagnosis.ContentModelIsNullset"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    goto :goto_3a

    :cond_26
    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->diagnoseMissingAttribute(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    if-nez v0, :cond_3a

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    const-string v1, "Diagnosis.MissingAttribute.Generic"

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->qName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    :cond_3a
    :goto_3a
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->attRemover:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeRemover;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return v2
.end method

.method public final onText(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)Z
    .registers 5

    invoke-static {p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/IDContextProviderWrapper;->create(Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider;)Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->onText2(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)Z

    move-result p1

    return p1
.end method

.method public onText2(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)Z
    .registers 7

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    invoke-direct {v0, v1, p1, p2, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)V

    invoke-virtual {p0, v0, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->stepForward(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z

    move-result p1

    return p1
.end method

.method public stepForward(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->resCalc:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;->calcResidual(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    sget-boolean v1, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz v1, :cond_41

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "residual of stepForward("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionPrinter;->printContentModel(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "   ->   "

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionPrinter;->printContentModel(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_41
    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v0, v1, :cond_55

    if-eqz p2, :cond_53

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;

    if-eqz v0, :cond_53

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->diagnoseUnexpectedLiteral(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    :cond_53
    const/4 p1, 0x0

    return p1

    :cond_55
    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/4 p1, 0x1

    return p1
.end method

.method public final stepForwardByContinuation(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z
    .registers 5

    sget-object p2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eq p1, p2, :cond_23

    sget-boolean p2, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz p2, :cond_1f

    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "stepForwardByCont. :  "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionPrinter;->printContentModel(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_1f
    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->expression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/4 p1, 0x1

    return p1

    :cond_23
    const/4 p1, 0x0

    return p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.verifier.regexp.ExpressionAcceptor.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.verifier.regexp.ExpressionAcceptor$1)
.class Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor$1;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public compare(Ljava/lang/String;Ljava/lang/String;)I
    .registers 3

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method
