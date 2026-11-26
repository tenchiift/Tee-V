###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.SimpleContentExtensionState (com.ctc.wstx.shaded.msv_core.reader.xmlschema.SimpleContentExtensionState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/SequenceState;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyAttributeOwner;


# instance fields
.field protected parentDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SequenceState;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState;->parentDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    return-void
.end method

.method private getBody()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 9

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    move-object v6, v0

    check-cast v6, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "base"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_1b

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v2, "GrammarReader.MissingAttribute"

    invoke-virtual {v6, v2, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0

    :cond_1b
    invoke-virtual {v6, v7}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->splitQName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_29

    const-string v0, "XMLSchemaReader.UndeclaredPrefix"

    invoke-virtual {v6, v0, v7}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0

    :cond_29
    const/4 v0, 0x0

    aget-object v1, v4, v0

    invoke-virtual {v6, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->isSchemaNamespace(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_47

    const/4 v1, 0x1

    aget-object v1, v4, v1

    invoke-virtual {v6, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->resolveBuiltinDataType(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v1

    if-eqz v1, :cond_47

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iget-object v2, v6, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState;->parentDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    iput-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->simpleBaseType:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    return-object v0

    :cond_47
    iget-object v1, v6, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    aget-object v0, v4, v0

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;->getByNamespace(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    move-result-object v3

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    const/4 v0, 0x0

    invoke-direct {v5, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;[Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->addBackPatchJob(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackPatch;)V

    return-object v5
.end method


# virtual methods
.method public annealExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState;->parentDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    const/4 v1, 0x2

    iput v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->derivationMethod:I

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithChildState;->annealExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState;->getBody()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->createAttributeState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1
.end method

.method public initialExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method

.method public setAttributeWildcard(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState;->parentDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->wildcard:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.SimpleContentExtensionState.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.xmlschema.SimpleContentExtensionState$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackPatch;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState;

.field final synthetic val$base:Ljava/lang/String;

.field final synthetic val$baseTypeName:[Ljava/lang/String;

.field final synthetic val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

.field final synthetic val$ref:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

.field final synthetic val$schema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;[Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;->val$schema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;->val$baseTypeName:[Ljava/lang/String;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;->val$ref:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iput-object p5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iput-object p6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;->val$base:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getOwnerState()Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState;

    return-object v0
.end method

.method public patch()V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;->val$schema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->simpleTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;->val$baseTypeName:[Ljava/lang/String;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;->get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    move-result-object v0

    if-eqz v0, :cond_2b

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;->val$ref:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iput-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState;->parentDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->getType()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    move-result-object v0

    iput-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->simpleBaseType:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState;->parentDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->simpleBaseType:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    if-eqz v0, :cond_26

    goto :goto_27

    :cond_26
    const/4 v2, 0x0

    :goto_27
    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->_assert(Z)V

    return-void

    :cond_2b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;->val$schema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->complexTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;->val$baseTypeName:[Ljava/lang/String;

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;->get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    move-result-object v0

    if-eqz v0, :cond_46

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;->val$ref:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->body:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iput-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState;->parentDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    iput-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->complexBaseType:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    return-void

    :cond_46
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    const-string v1, "XMLSchemaReader.UndefinedComplexOrSimpleType"

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState$1;->val$base:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
