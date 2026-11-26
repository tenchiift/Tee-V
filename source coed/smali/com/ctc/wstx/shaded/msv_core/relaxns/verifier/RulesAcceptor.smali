###### Class com.ctc.wstx.shaded.msv_core.relaxns.verifier.RulesAcceptor (com.ctc.wstx.shaded.msv_core.relaxns.verifier.RulesAcceptor)
.class public Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptorBaseImpl;


# instance fields
.field protected final owners:[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;


# direct methods
.method private constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;)V
    .registers 6

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptorBaseImpl;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Z)V

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;->owners:[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;)V
    .registers 5

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-static {v0, p2}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;->createCombined(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    invoke-static {p2}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;->getContents([Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;)[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1, p2}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;)V

    return-void
.end method

.method private static createCombined(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 5

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/4 v1, 0x0

    :goto_3
    array-length v2, p1

    if-ge v1, v2, :cond_11

    aget-object v2, p1, v1

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_11
    return-object v0
.end method

.method private static getContents([Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;)[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 4

    array-length v0, p0

    new-array v0, v0, [Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/4 v1, 0x0

    :goto_4
    array-length v2, p0

    if-ge v1, v2, :cond_10

    aget-object v2, p0, v1

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_10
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

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->getExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v3

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;->owners:[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    invoke-direct {v0, v2, v3, v1, v4}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;)V

    return-object v0
.end method

.method public getSatisfiedElementDecls()[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;->owners:[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    array-length v3, v3

    if-ge v1, v3, :cond_17

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptorBaseImpl;->contents:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result v3

    if-eqz v3, :cond_14

    add-int/lit8 v2, v2, 0x1

    :cond_14
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_17
    new-array v1, v2, [Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    const/4 v2, 0x0

    :goto_1a
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;->owners:[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    array-length v3, v3

    if-ge v0, v3, :cond_35

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptorBaseImpl;->contents:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    aget-object v3, v3, v0

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result v3

    if-eqz v3, :cond_32

    add-int/lit8 v3, v2, 0x1

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;->owners:[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    aget-object v4, v4, v0

    aput-object v4, v1, v2

    move v2, v3

    :cond_32
    add-int/lit8 v0, v0, 0x1

    goto :goto_1a

    :cond_35
    return-object v1
.end method
