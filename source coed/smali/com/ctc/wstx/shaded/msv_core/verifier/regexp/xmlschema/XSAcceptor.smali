###### Class com.ctc.wstx.shaded.msv_core.verifier.regexp.xmlschema.XSAcceptor (com.ctc.wstx.shaded.msv_core.verifier.regexp.xmlschema.XSAcceptor)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;


# static fields
.field public static final XMLSchemaNamespace:Ljava/lang/String; = "http://www.w3.org/2001/XMLSchema"

.field public static final XSINamespace:Ljava/lang/String; = "http://www.w3.org/2001/XMLSchema-instance"


# instance fields
.field private final _docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->_docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;

    return-void
.end method

.method private onNotSubstitutableType(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;
    .registers 6

    if-nez p3, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->_docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;

    const-string v1, "XMLSchemaVerifier.NotSubstitutableType"

    invoke-virtual {v0, v1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p3, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    invoke-super {p0, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->createChildAcceptor(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p1

    return-object p1
.end method

.method private onTypeResolutionFailure(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;
    .registers 6

    if-nez p3, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->_docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;

    const-string v1, "XMLSchemaVerifier.UndefinedType"

    invoke-virtual {v0, v1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p3, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    invoke-super {p0, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->createChildAcceptor(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public createAcceptor(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;I)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;
    .registers 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p3, :cond_1f

    const/4 v2, 0x1

    if-gt p4, v2, :cond_8

    goto :goto_1f

    :cond_8
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    move-object p4, p2

    check-cast p4, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;

    aget-object v2, p3, v1

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {v2, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->getExpandedExp(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p2

    aget-object p3, p3, v1

    invoke-direct {p1, p4, p2, p3, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-object p1

    :cond_1f
    :goto_1f
    new-instance p4, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;

    if-nez p3, :cond_28

    goto :goto_2a

    :cond_28
    aget-object v0, p3, v1

    :goto_2a
    invoke-direct {p4, v2, p1, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-object p4
.end method

.method public createChildAcceptor(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;
    .registers 13

    const-string v0, "type"

    const-string v1, "http://www.w3.org/2001/XMLSchema-instance"

    invoke-virtual {p1, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "nil"

    invoke-virtual {p1, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v0, :cond_17

    if-nez v1, :cond_17

    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->createChildAcceptor(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p1

    return-object p1

    :cond_17
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->_docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;->getCCCEC()Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;

    move-result-object v2

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->getExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v2, v3, p1, v4}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->get(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Z)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->_docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;->getCCCEC()Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->numMatchedElements()I

    move-result v2

    if-eqz v2, :cond_15d

    if-eq v2, v4, :cond_38

    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->createChildAcceptor(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p1

    return-object p1

    :cond_38
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->_docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;->getCCCEC()Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->getMatchedElements()[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v2, v2, v3

    instance-of v5, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;

    if-nez v5, :cond_4e

    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->createChildAcceptor(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p1

    return-object p1

    :cond_4e
    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;

    const/4 v5, 0x0

    if-eqz v1, :cond_93

    iget-object v6, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

    iget-boolean v6, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->isNillable:Z

    if-nez v6, :cond_72

    if-nez p2, :cond_5c

    return-object v5

    :cond_5c
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->_docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;

    const-string v1, "XMLSchemaVerifier.NonNillableElement"

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->qName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->localizeMessage(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->_docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-direct {p1, p2, v0, v2, v5}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-object p1

    :cond_72
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v6, "true"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_93

    sget-boolean p1, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz p1, :cond_89

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p2, "xsi:nil is found"

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_89
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->_docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-direct {p1, p2, v0, v2, v5}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-object p1

    :cond_93
    if-nez v0, :cond_9a

    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->createChildAcceptor(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p1

    return-object p1

    :cond_9a
    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameType;

    iget-object v6, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->context:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;

    invoke-virtual {v1, v0, v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->createJavaObject(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    if-nez v1, :cond_ab

    invoke-direct {p0, p1, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->onTypeResolutionFailure(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p1

    return-object p1

    :cond_ab
    aget-object v6, v1, v3

    const-string v7, "http://www.w3.org/2001/XMLSchema"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_ce

    :try_start_b5
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->_docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;->getPool()Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    move-result-object v3

    aget-object v1, v1, v4

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->getTypeByName(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createData(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1
    :try_end_c7
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_b5 .. :try_end_c7} :catch_c9

    goto/16 :goto_150

    :catch_c9
    invoke-direct {p0, p1, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->onTypeResolutionFailure(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p1

    return-object p1

    :cond_ce
    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->_docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;

    iget-object v6, v6, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    aget-object v3, v1, v3

    invoke-virtual {v6, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;->getByNamespace(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    move-result-object v3

    if-nez v3, :cond_df

    invoke-direct {p0, p1, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->onTypeResolutionFailure(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p1

    return-object p1

    :cond_df
    iget-object v6, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

    invoke-virtual {v6}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->getTypeDefinition()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;

    move-result-object v6

    iget-object v8, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->complexTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;

    aget-object v9, v1, v4

    invoke-virtual {v8, v9}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;->get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    move-result-object v8

    if-eqz v8, :cond_120

    iget-object v1, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

    iget v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->block:I

    invoke-virtual {v6}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;->getBlock()I

    move-result v3

    or-int/2addr v1, v3

    invoke-virtual {v8, v6, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->isDerivedTypeOf(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;I)Z

    move-result v1

    if-eqz v1, :cond_ff

    goto :goto_119

    :cond_ff
    const-string v1, "anyType"

    iget-object v3, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11b

    instance-of v1, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    if-eqz v1, :cond_11b

    check-cast v6, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    iget-object v1, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->targetNamespace:Ljava/lang/String;

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11b

    :goto_119
    move-object p1, v8

    goto :goto_150

    :cond_11b
    invoke-direct {p0, p1, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->onNotSubstitutableType(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p1

    return-object p1

    :cond_120
    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->simpleTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;

    aget-object v1, v1, v4

    invoke-virtual {v3, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;->get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    move-result-object v1

    if-nez v1, :cond_12f

    invoke-direct {p0, p1, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->onTypeResolutionFailure(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p1

    return-object p1

    :cond_12f
    instance-of v3, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    if-nez v3, :cond_138

    invoke-direct {p0, p1, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->onNotSubstitutableType(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p1

    return-object p1

    :cond_138
    check-cast v6, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->getDatatype()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v3

    invoke-virtual {v6}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->getDatatype()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v6

    iget-object v7, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

    invoke-virtual {v7}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->isRestrictionBlocked()Z

    move-result v7

    xor-int/2addr v4, v7

    invoke-interface {v3, v6, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->isDerivedTypeOf(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Z)Z

    move-result v3

    if-eqz v3, :cond_158

    move-object p1, v1

    :goto_150
    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->_docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;

    invoke-direct {p2, v0, p1, v2, v5}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-object p2

    :cond_158
    invoke-direct {p0, p1, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->onNotSubstitutableType(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p1

    return-object p1

    :cond_15d
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->createChildAcceptor(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p1

    return-object p1
.end method

.method public createClone()Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;
    .registers 6

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->_docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->getExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v2

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;->owner:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/SimpleAcceptor;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-object v0
.end method

.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z
    .registers 5

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->namespaceURI:Ljava/lang/String;

    const-string v1, "http://www.w3.org/2001/XMLSchema-instance"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSAcceptor;->_docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;->xsiAttExp:Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;->match(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)Z

    const/4 p1, 0x1

    return p1

    :cond_13
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ExpressionAcceptor;->onAttribute(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AttributeToken;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z

    move-result p1

    return p1
.end method
