###### Class com.ctc.wstx.shaded.msv_core.verifier.regexp.ComplexAcceptor (com.ctc.wstx.shaded.msv_core.verifier.regexp.ComplexAcceptor)
.class public final Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptorBaseImpl;


# instance fields
.field public final owners:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 5

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-static {p3, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;->createDefaultContentModels([Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 6

    const/4 v0, 0x0

    aget-object v0, p4, v0

    iget-boolean v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->ignoreUndeclaredAttributes:Z

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptorBaseImpl;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Z)V

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;->owners:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    return-void
.end method

.method private static createDefaultContentModels([Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 5

    array-length v0, p0

    new-array v0, v0, [Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/4 v1, 0x0

    :goto_4
    array-length v2, p0

    if-ge v1, v2, :cond_14

    aget-object v2, p0, v1

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v2, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->getExpandedExp(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_14
    return-object v0
.end method


# virtual methods
.method public createClone()Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptorBaseImpl;->contents:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    array-length v1, v0

    new-array v1, v1, [Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/4 v2, 0x0

    array-length v3, v0

    invoke-static {v0, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->getExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v3

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;->owners:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    invoke-direct {v0, v2, v3, v1, v4}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V

    return-object v0
.end method

.method public final getSatisfiedOwners()[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptorBaseImpl;->contents:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    array-length v4, v3

    if-ge v1, v4, :cond_15

    aget-object v3, v3, v1

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result v3

    if-eqz v3, :cond_12

    add-int/lit8 v2, v2, 0x1

    :cond_12
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_15
    if-nez v2, :cond_1a

    new-array v0, v0, [Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    return-object v0

    :cond_1a
    new-array v1, v2, [Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    const/4 v2, 0x0

    :goto_1d
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptorBaseImpl;->contents:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    array-length v4, v3

    if-ge v0, v4, :cond_36

    aget-object v3, v3, v0

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result v3

    if-eqz v3, :cond_33

    add-int/lit8 v3, v2, 0x1

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;->owners:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    aget-object v4, v4, v0

    aput-object v4, v1, v2

    move v2, v3

    :cond_33
    add-int/lit8 v0, v0, 0x1

    goto :goto_1d

    :cond_36
    return-object v1
.end method
