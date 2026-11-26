###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.ElementDeclState (com.ctc.wstx.shaded.msv_core.reader.xmlschema.ElementDeclState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithChildState;


# instance fields
.field protected final idcs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithChildState;-><init>()V

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState;->idcs:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public annealDeclaration(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    return-object p1
.end method

.method public annealExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 15

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v2, "name"

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_18

    const-string p1, "GrammarReader.MissingAttribute"

    const-string v1, "element"

    invoke-virtual {v0, p1, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object p1

    :cond_18
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState;->isGlobal()Z

    move-result v2

    if-eqz v2, :cond_23

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->targetNamespace:Ljava/lang/String;

    goto :goto_2f

    :cond_23
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v3, "form"

    invoke-virtual {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->resolveNamespaceOfElementDecl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_2f
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v4, "fixed"

    invoke-virtual {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v5, "default"

    invoke-virtual {v4, v5}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "XMLSchemaReader.DuplicateElementDefinition"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v3, :cond_62

    if-eqz v4, :cond_51

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->location:Lorg/xml/sax/Locator;

    new-array v9, v8, [Lorg/xml/sax/Locator;

    aput-object p1, v9, v6

    invoke-virtual {v0, v9, v5, v7}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_51
    iget-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    sget-object v9, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TokenType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TokenType;

    new-instance v10, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    const-string v11, ""

    const-string v12, "token"

    invoke-direct {v10, v11, v12}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v9, v10, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createValue(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/util/StringPair;Ljava/lang/Object;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    :cond_62
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState;->isGlobal()Z

    move-result v3

    const/4 v9, 0x2

    if-eqz v3, :cond_8b

    iget-object v3, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->elementDecls:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ElementDeclContainer;

    invoke-virtual {v3, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ElementDeclContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

    move-result-object v3

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->getElementExp()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;

    move-result-object v10

    if-eqz v10, :cond_92

    iget-object v10, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->location:Lorg/xml/sax/Locator;

    invoke-virtual {v0, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v11

    new-array v12, v9, [Lorg/xml/sax/Locator;

    aput-object v10, v12, v6

    aput-object v11, v12, v8

    new-array v10, v8, [Ljava/lang/Object;

    aput-object v1, v10, v6

    invoke-virtual {v0, v12, v5, v10}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_92

    :cond_8b
    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

    iget-object v5, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    invoke-direct {v3, v5, v7}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;Ljava/lang/String;)V

    :cond_92
    :goto_92
    invoke-virtual {v0, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->setDeclaredLocationOf(Ljava/lang/Object;)V

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;

    new-instance v10, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    invoke-direct {v10, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v5, v3, v10, p1, v4}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->setElementExp(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;)V

    iget-object p1, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;->identityConstraints:Ljava/util/Vector;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState;->idcs:Ljava/util/Vector;

    invoke-virtual {p1, v1}, Ljava/util/Vector;->addAll(Ljava/util/Collection;)Z

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "nillable"

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "1"

    const-string v2, "true"

    if-eqz p1, :cond_c9

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c6

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c4

    goto :goto_c6

    :cond_c4
    const/4 p1, 0x0

    goto :goto_c7

    :cond_c6
    :goto_c6
    const/4 p1, 0x1

    :goto_c7
    iput-boolean p1, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->isNillable:Z

    :cond_c9
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v4, "abstract"

    invoke-virtual {p1, v4}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e0

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_de

    goto :goto_e0

    :cond_de
    const/4 v1, 0x0

    goto :goto_e1

    :cond_e0
    :goto_e0
    const/4 v1, 0x1

    :goto_e1
    invoke-virtual {v3, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->setAbstract(Z)V

    if-eqz p1, :cond_f3

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BooleanType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BooleanType;

    invoke-virtual {v1, p1, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->isValid(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Z

    move-result v1

    if-nez v1, :cond_f3

    const-string v1, "GrammarReader.BadAttributeValue"

    invoke-virtual {v0, v1, v4, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_f3
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "substitutionGroup"

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_119

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->splitQName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_109

    const-string v1, "XMLSchemaReader.UndeclaredPrefix"

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_119

    :cond_109
    aget-object p1, v1, v6

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->getOrCreateSchema(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    move-result-object p1

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->elementDecls:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ElementDeclContainer;

    aget-object v1, v1, v8

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ElementDeclContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

    move-result-object p1

    iput-object p1, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->substitutionAffiliation:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

    :cond_119
    :goto_119
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "block"

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_125

    iget-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->blockDefault:Ljava/lang/String;

    :cond_125
    const-string v1, "restriction"

    const-string v2, "extension"

    const-string v4, "#all"

    if-eqz p1, :cond_15d

    invoke-virtual {p1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :cond_139

    iget v5, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->block:I

    or-int/lit8 v5, v5, 0x7

    iput v5, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->block:I

    :cond_139
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :cond_144

    iget v5, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->block:I

    or-int/2addr v5, v9

    iput v5, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->block:I

    :cond_144
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :cond_14f

    iget v5, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->block:I

    or-int/2addr v5, v8

    iput v5, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->block:I

    :cond_14f
    const-string v5, "substitution"

    invoke-virtual {p1, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_15d

    iget p1, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->block:I

    or-int/lit8 p1, p1, 0x4

    iput p1, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->block:I

    :cond_15d
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v5, "final"

    invoke-virtual {p1, v5}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_169

    iget-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->finalDefault:Ljava/lang/String;

    :cond_169
    if-eqz p1, :cond_18d

    invoke-virtual {p1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_177

    iget v0, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->finalValue:I

    or-int/lit8 v0, v0, 0x7

    iput v0, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->finalValue:I

    :cond_177
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_182

    iget v0, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->finalValue:I

    or-int/2addr v0, v9

    iput v0, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->finalValue:I

    :cond_182
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_18d

    iget p1, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->finalValue:I

    or-int/2addr p1, v8

    iput p1, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->finalValue:I

    :cond_18d
    invoke-virtual {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState;->annealDeclaration(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public castExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 3

    if-nez p1, :cond_3

    return-object p2

    :cond_3
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithChildState;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-nez v1, :cond_2a

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v2, "simpleType"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->simpleType(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_19
    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v2, "complexType"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->complexTypeDecl(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_2a
    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v2, "unique"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->unique(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_3b
    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v2, "key"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4c

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->key(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_4c
    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v2, "keyref"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5d

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->keyref(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_5d
    const/4 p1, 0x0

    return-object p1
.end method

.method public defaultExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "substitutionGroup"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->containsAttribute(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v1, "XMLSchemaReader.UnimplementedFeature"

    const-string v2, "omitting type attribute in <element> element with substitutionGroup attribute"

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_13
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    const-string v1, "XMLSchemaReader.Warning.ImplicitUrTypeForElement"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportWarning(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->complexUrType:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    return-object v0
.end method

.method public initialExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "type"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_c

    const/4 v0, 0x0

    return-object v0

    :cond_c
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState;->resolveTypeRef(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    return-object v0
.end method

.method public isGlobal()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->parentState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    instance-of v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/GlobalDeclState;

    return v0
.end method

.method public onIdentityConstraint(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState;->idcs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public resolveTypeRef(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 9

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    move-object v3, v0

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    new-instance v6, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    const-string v0, "elementType("

    const-string v1, ")"

    invoke-static {v0, p1, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->splitQName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_22

    const-string v0, "XMLSchemaReader.UndeclaredPrefix"

    invoke-virtual {v3, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p1, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v6

    :cond_22
    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState;Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;[Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V

    invoke-virtual {v3, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->addBackPatchJob(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackPatch;)V

    return-object v6
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.ElementDeclState.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.xmlschema.ElementDeclState$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackPatch;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState;

.field final synthetic val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

.field final synthetic val$ref:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

.field final synthetic val$s:[Ljava/lang/String;

.field final synthetic val$typeQName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState;Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;[Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;->val$s:[Ljava/lang/String;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;->val$typeQName:Ljava/lang/String;

    iput-object p5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;->val$ref:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getOwnerState()Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState;

    return-object v0
.end method

.method public patch()V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;->val$s:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->isSchemaNamespace(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;->val$s:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-virtual {v0, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->resolveBuiltinSimpleType(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    move-result-object v0

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    :goto_1a
    if-nez v0, :cond_4b

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;->val$s:[Ljava/lang/String;

    aget-object v2, v3, v2

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->getOrCreateSchema(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    move-result-object v0

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->simpleTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;->val$s:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-virtual {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;->get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    move-result-object v2

    if-nez v2, :cond_3d

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->complexTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;->val$s:[Ljava/lang/String;

    aget-object v1, v2, v1

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;->get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    move-result-object v0

    goto :goto_3e

    :cond_3d
    move-object v0, v2

    :goto_3e
    if-nez v0, :cond_4b

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    const-string v1, "XMLSchemaReader.UndefinedElementType"

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;->val$typeQName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :cond_4b
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState$1;->val$ref:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iput-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method
