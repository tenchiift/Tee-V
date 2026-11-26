###### Class com.ctc.wstx.shaded.msv_core.verifier.regexp.xmlschema.XSREDocDecl (com.ctc.wstx.shaded.msv_core.verifier.regexp.xmlschema.XSREDocDecl)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;


# static fields
.field public static final ERR_NON_NILLABLE_ELEMENT:Ljava/lang/String; = "XMLSchemaVerifier.NonNillableElement"

.field public static final ERR_NOT_SUBSTITUTABLE_TYPE:Ljava/lang/String; = "XMLSchemaVerifier.NotSubstitutableType"

.field public static final ERR_UNDEFINED_TYPE:Ljava/lang/String; = "XMLSchemaVerifier.UndefinedType"


# instance fields
.field protected final grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

.field protected final xsiAttExp:Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;)V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    const-string v2, "http://www.w3.org/2001/XMLSchema-instance"

    invoke-direct {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->anyString:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;->xsiAttExp:Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    return-void
.end method


# virtual methods
.method public createAcceptor()Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->topLevel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/4 v2, 0x0

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-object v0
.end method

.method public getAttFeeder()Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeFeeder;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->attFeeder:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeFeeder;

    return-object v0
.end method

.method public getCCCEC()Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->cccec:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;

    return-object v0
.end method

.method public localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    :try_start_0
    const-string v0, "com.ctc.wstx.shaded.msv_core.verifier.regexp.xmlschema.Messages"

    invoke-static {v0}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;)Ljava/util/ResourceBundle;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_e} :catch_f

    return-object p1

    :catch_f
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
