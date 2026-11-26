###### Class com.ctc.wstx.shaded.msv_core.verifier.regexp.SimpleAcceptor (com.ctc.wstx.shaded.msv_core.verifier.regexp.SimpleAcceptor)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ContentModelAcceptor;


# instance fields
.field public final continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field public final owner:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 6

    if-nez p3, :cond_4

    const/4 v0, 0x1

    goto :goto_6

    :cond_4
    iget-boolean v0, p3, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->ignoreUndeclaredAttributes:Z

    :goto_6
    invoke-direct {p0, p1, p2, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ContentModelAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Z)V

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;->owner:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    return-void
.end method


# virtual methods
.method public createClone()Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;
    .registers 6

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->getExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v2

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;->owner:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-object v0
.end method

.method public final getOwnerType()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;->owner:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    return-object v0
.end method
