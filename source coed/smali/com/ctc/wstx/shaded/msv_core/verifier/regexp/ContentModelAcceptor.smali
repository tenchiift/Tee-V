###### Class com.ctc.wstx.shaded.msv_core.verifier.regexp.ContentModelAcceptor (com.ctc.wstx.shaded.msv_core.verifier.regexp.ContentModelAcceptor)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ContentModelAcceptor;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Z)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Z)V

    return-void
.end method


# virtual methods
.method public createAcceptor(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;I)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;
    .registers 7

    const/4 v0, 0x0

    if-eqz p3, :cond_1f

    const/4 v1, 0x1

    if-gt p4, v1, :cond_7

    goto :goto_1f

    :cond_7
    sget-boolean p2, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz p2, :cond_12

    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "ComplexAcceptor is used"

    invoke-virtual {p2, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_12
    new-array p2, p4, [Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    invoke-static {p3, v0, p2, v0, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-instance p3, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;

    iget-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    invoke-direct {p3, p4, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V

    return-object p3

    :cond_1f
    :goto_1f
    new-instance p4, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    if-nez p3, :cond_27

    const/4 p3, 0x0

    goto :goto_29

    :cond_27
    aget-object p3, p3, v0

    :goto_29
    invoke-direct {p4, v1, p1, p3, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-object p4
.end method

.method public getOwnerType()Ljava/lang/Object;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public stepForward(Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z
    .registers 6

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;

    if-eqz v0, :cond_21

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eqz v0, :cond_f

    invoke-virtual {p0, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->stepForwardByContinuation(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z

    move-result p1

    return p1

    :cond_f
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ElementToken;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;->owner:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ElementToken;-><init>([Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V

    invoke-virtual {p0, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->stepForward(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z

    move-result p1

    return p1

    :cond_21
    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;

    if-eqz v0, :cond_3a

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ElementToken;

    if-eqz p2, :cond_2e

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;->owners:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    goto :goto_32

    :cond_2e
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ComplexAcceptor;->getSatisfiedOwners()[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    move-result-object p1

    :goto_32
    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ElementToken;-><init>([Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V

    invoke-virtual {p0, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->stepForward(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z

    move-result p1

    return p1

    :cond_3a
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method
