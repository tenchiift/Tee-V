###### Class com.ctc.wstx.shaded.msv_core.verifier.regexp.AttributeRecoveryToken (com.ctc.wstx.shaded.msv_core.verifier.regexp.AttributeRecoveryToken)
.class final Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeRecoveryToken;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;


# instance fields
.field private failedExp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)V

    move-object p1, p0

    sget-object p2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p2, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeRecoveryToken;->failedExp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method


# virtual methods
.method public getFailedExp()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeRecoveryToken;->failedExp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method

.method public match(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)Z
    .registers 5

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->namespaceURI:Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->localName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e

    const/4 p1, 0x0

    return p1

    :cond_e
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->resCalc:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->value:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;->calcResidual(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result v0

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeRecoveryToken;->failedExp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeRecoveryToken;->failedExp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :cond_2e
    const/4 p1, 0x1

    return p1
.end method
