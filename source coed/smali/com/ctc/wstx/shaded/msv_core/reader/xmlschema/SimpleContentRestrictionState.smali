###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.SimpleContentRestrictionState (com.ctc.wstx.shaded.msv_core.reader.xmlschema.SimpleContentRestrictionState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/SequenceState;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/FacetStateParent;
.implements Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeOwner;
.implements Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyAttributeOwner;


# instance fields
.field private base:Ljava/lang/String;

.field private baseSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

.field private baseTypeName:[Ljava/lang/String;

.field protected incubator:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

.field protected parentDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SequenceState;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->parentDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    return-void
.end method

.method public static synthetic access$100(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;)[Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->baseTypeName:[Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic access$200(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->baseSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    return-object p0
.end method

.method public static synthetic access$300(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->base:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public annealExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->parentDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    const/4 v2, 0x1

    iput v2, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->derivationMethod:I

    :try_start_9
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->getIncubator()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface {v1, v3, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;->derive(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    move-result-object v1

    iget-object v3, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithChildState;->annealExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    invoke-virtual {v3, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1
    :try_end_1c
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_9 .. :try_end_1c} :catch_46

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->baseTypeName:[Ljava/lang/String;

    const/4 v3, 0x0

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->isSchemaNamespace(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3d

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->baseTypeName:[Ljava/lang/String;

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->resolveBuiltinDataType(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v1

    if-eqz v1, :cond_3d

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->parentDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v3, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    iput-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->simpleBaseType:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    return-object p1

    :cond_3d
    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$1;

    invoke-direct {v1, p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;)V

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->addBackPatchJob(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackPatch;)V

    return-object p1

    :catch_46
    move-exception p1

    const-string v1, "GrammarReader.BadType"

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/Object;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object p1
.end method

.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->incubator:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    if-nez v1, :cond_19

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
    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->createAttributeState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object v1

    if-eqz v1, :cond_20

    return-object v1

    :cond_20
    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->createFacetState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1
.end method

.method public getIncubator()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->incubator:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    if-nez v0, :cond_58

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->baseTypeName:[Ljava/lang/String;

    if-nez v1, :cond_1c

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    sget-object v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v1, v2, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->createIncubator()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->incubator:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    goto :goto_58

    :cond_1c
    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->isSchemaNamespace(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_3d

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->baseTypeName:[Ljava/lang/String;

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->resolveBuiltinDataType(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v1

    if-eqz v1, :cond_3d

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iget-object v5, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v4, v1, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    invoke-virtual {v4}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->createIncubator()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->incubator:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    :cond_3d
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->incubator:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    if-nez v1, :cond_58

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->baseTypeName:[Ljava/lang/String;

    aget-object v2, v4, v2

    aget-object v3, v4, v3

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer;

    const/4 v5, 0x0

    invoke-direct {v4, p0, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$1;)V

    invoke-direct {v1, v2, v3, v0, v4}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;)V

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->createIncubator()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->incubator:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    :cond_58
    :goto_58
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->incubator:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    return-object v0
.end method

.method public getTargetNamespaceUri()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->targetNamespace:Ljava/lang/String;

    return-object v0
.end method

.method public initialExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method

.method public onEndChild(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->incubator:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    if-nez v0, :cond_b

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->createIncubator()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->incubator:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;

    return-void

    :cond_b
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public setAttributeWildcard(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->parentDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->wildcard:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    return-void
.end method

.method public startSelf()V
    .registers 5

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithChildState;->startSelf()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v2, "base"

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->base:Ljava/lang/String;

    if-nez v1, :cond_1d

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v3, "GrammarReader.MissingAttribute"

    invoke-virtual {v0, v3, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_1d
    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->splitQName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->baseTypeName:[Ljava/lang/String;

    if-nez v1, :cond_2d

    const-string v1, "XMLSchemaReader.UndeclaredPrefix"

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->base:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_2d
    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;->getByNamespace(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->baseSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.SimpleContentRestrictionState.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.xmlschema.SimpleContentRestrictionState$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackPatch;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;

.field final synthetic val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getOwnerState()Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;

    return-object v0
.end method

.method public patch()V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->access$200(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    move-result-object v0

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->simpleTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;->get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    move-result-object v0

    if-eqz v0, :cond_2f

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->parentDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->getType()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    move-result-object v0

    iput-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->simpleBaseType:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->parentDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->simpleBaseType:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    if-eqz v0, :cond_2a

    goto :goto_2b

    :cond_2a
    const/4 v2, 0x0

    :goto_2b
    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->_assert(Z)V

    return-void

    :cond_2f
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->access$200(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    move-result-object v0

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->complexTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;)[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;->get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    move-result-object v0

    if-eqz v0, :cond_4c

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->parentDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    iput-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->complexBaseType:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    return-void

    :cond_4c
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->access$300(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "XMLSchemaReader.UndefinedComplexOrSimpleType"

    invoke-virtual {v0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.SimpleContentRestrictionState.BaseContentTypeRenderer (com.ctc.wstx.shaded.msv_core.reader.xmlschema.SimpleContentRestrictionState$BaseContentTypeRenderer)
.class Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "BaseContentTypeRenderer"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;


# direct methods
.method private constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;)V

    return-void
.end method


# virtual methods
.method public render(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->access$200(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    move-result-object v0

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->simpleTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;->get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    move-result-object v0

    if-eqz v0, :cond_24

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->getType()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->getType(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object p1

    return-object p1

    :cond_24
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->access$200(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    move-result-object v0

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->complexTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;)[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;->get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    move-result-object v0

    if-eqz v0, :cond_5e

    new-array v2, v3, [Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->body:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer$1;

    invoke-direct {v3, p0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer;[Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V

    invoke-virtual {v0, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    const/4 v0, 0x0

    aget-object v0, v2, v0

    if-nez v0, :cond_59

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;->access$300(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "XMLSchemaReader.InvalidBasetypeForSimpleContent"

    invoke-virtual {v1, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    return-object p1

    :cond_59
    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->getType(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object p1

    return-object p1

    :cond_5e
    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.SimpleContentRestrictionState.BaseContentTypeRenderer.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.xmlschema.SimpleContentRestrictionState$BaseContentTypeRenderer$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer$1;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer;

.field final synthetic val$dexp:[Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer;[Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer$1;->this$1:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer$1;->val$dexp:[Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 2

    return-void
.end method

.method public onRef(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V
    .registers 4

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState$BaseContentTypeRenderer$1;->val$dexp:[Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    const/4 v1, 0x0

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    aput-object p1, v0, v1

    return-void

    :cond_c
    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;->onRef(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V

    return-void
.end method
