###### Class com.ctc.wstx.shaded.msv_core.verifier.regexp.AttributeToken (com.ctc.wstx.shaded.msv_core.verifier.regexp.AttributeToken)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;


# instance fields
.field protected docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

.field public localName:Ljava/lang/String;

.field public matchedExp:Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

.field public namespaceURI:Ljava/lang/String;

.field public qName:Ljava/lang/String;

.field private saturated:Z

.field public value:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;)V
    .registers 3

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->matchedExp:Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->saturated:Z

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)V
    .registers 6

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;)V

    invoke-virtual {p0, p2, p3, p4, p5}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->reinit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;)V
    .registers 9

    move-object v0, p6

    new-instance p6, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    invoke-direct {v1}, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;-><init>()V

    invoke-direct {p6, p1, p5, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)V

    move-object p5, p4

    move-object p4, p3

    move-object p3, p2

    move-object p2, p1

    move-object p1, p0

    invoke-direct/range {p1 .. p6}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)V

    return-void
.end method


# virtual methods
.method public final createRecoveryAttToken()Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeRecoveryToken;
    .registers 7

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeRecoveryToken;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->namespaceURI:Ljava/lang/String;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->localName:Ljava/lang/String;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->qName:Ljava/lang/String;

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->value:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeRecoveryToken;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)V

    return-object v0
.end method

.method public match(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)Z
    .registers 6

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->namespaceURI:Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->localName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    return v1

    :cond_e
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->value:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_25

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result v0

    if-eqz v0, :cond_25

    goto :goto_37

    :cond_25
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->resCalc:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;

    iget-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->value:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;

    invoke-virtual {v0, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;->calcResidual(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result v0

    if-eqz v0, :cond_4a

    :goto_37
    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->saturated:Z

    if-eqz v0, :cond_44

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->matchedExp:Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    if-ne p1, v0, :cond_40

    goto :goto_44

    :cond_40
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->matchedExp:Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    goto :goto_46

    :cond_44
    :goto_44
    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->matchedExp:Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    :goto_46
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->saturated:Z

    return p1

    :cond_4a
    return v1
.end method

.method public reinit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)V
    .registers 5

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->namespaceURI:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->localName:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->qName:Ljava/lang/String;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->value:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->matchedExp:Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->saturated:Z

    return-void
.end method
