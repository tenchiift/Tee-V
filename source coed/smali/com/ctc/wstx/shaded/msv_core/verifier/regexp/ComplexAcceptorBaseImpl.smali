###### Class com.ctc.wstx.shaded.msv_core.verifier.regexp.ComplexAcceptorBaseImpl (com.ctc.wstx.shaded.msv_core.verifier.regexp.ComplexAcceptorBaseImpl)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptorBaseImpl;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ContentModelAcceptor;


# instance fields
.field protected final contents:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Z)V
    .registers 5

    invoke-direct {p0, p1, p2, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ContentModelAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Z)V

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptorBaseImpl;->contents:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method


# virtual methods
.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z
    .registers 7

    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->onAttribute(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z

    move-result p2

    const/4 v0, 0x0

    if-nez p2, :cond_8

    return v0

    :cond_8
    :goto_8
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptorBaseImpl;->contents:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    array-length v1, p2

    if-ge v0, v1, :cond_1e

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->attFeeder:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeFeeder;

    aget-object v2, p2, v0

    iget-boolean v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->ignoreUndeclaredAttributes:Z

    invoke-virtual {v1, v2, p1, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeFeeder;->feed(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;Z)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v1

    aput-object v1, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_1e
    const/4 p1, 0x1

    return p1
.end method

.method public onEndAttributes(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z
    .registers 5

    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->onEndAttributes(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z

    move-result p1

    const/4 p2, 0x0

    if-nez p1, :cond_8

    return p2

    :cond_8
    :goto_8
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptorBaseImpl;->contents:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    array-length v0, p1

    if-ge p2, v0, :cond_1c

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->attPruner:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributePruner;

    aget-object v1, p1, p2

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributePruner;->prune(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    aput-object v0, p1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_8

    :cond_1c
    const/4 p1, 0x1

    return p1
.end method

.method public final onText2(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)Z
    .registers 6

    invoke-super {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->onText2(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)Z

    move-result p3

    const/4 p4, 0x0

    if-nez p3, :cond_8

    return p4

    :cond_8
    new-instance p3, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    invoke-direct {p3, v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->resCalc:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;

    :goto_13
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptorBaseImpl;->contents:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    array-length v0, p2

    if-ge p4, v0, :cond_23

    aget-object v0, p2, p4

    invoke-virtual {p1, v0, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;->calcResidual(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    aput-object v0, p2, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_13

    :cond_23
    const/4 p1, 0x1

    return p1
.end method

.method public final stepForward(Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z
    .registers 7

    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ContentModelAcceptor;->stepForward(Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->resCalc:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;

    instance-of v2, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;

    const/4 v3, 0x1

    if-eqz v2, :cond_25

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;->owner:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    if-nez p1, :cond_1a

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AnyElementToken;->theInstance:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;

    goto :goto_3d

    :cond_1a
    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ElementToken;

    new-array v2, v3, [Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    aput-object p1, v2, v1

    invoke-direct {p2, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ElementToken;-><init>([Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V

    :goto_23
    move-object p1, p2

    goto :goto_3d

    :cond_25
    if-eqz p2, :cond_31

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ElementToken;

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;->owners:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ElementToken;-><init>([Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V

    goto :goto_23

    :cond_31
    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ElementToken;

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;->getSatisfiedOwners()[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    move-result-object p1

    invoke-direct {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ElementToken;-><init>([Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V

    goto :goto_23

    :goto_3d
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptorBaseImpl;->contents:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    array-length v2, p2

    if-ge v1, v2, :cond_4d

    aget-object v2, p2, v1

    invoke-virtual {v0, v2, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;->calcResidual(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v2

    aput-object v2, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3d

    :cond_4d
    return v3
.end method
