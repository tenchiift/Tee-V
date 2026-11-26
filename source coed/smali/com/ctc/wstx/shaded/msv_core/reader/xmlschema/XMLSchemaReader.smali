###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader (com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;
.super Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeResolver;


# static fields
.field public static final ERR_BAD_XPATH:Ljava/lang/String; = "XMLSchemaReader.BadXPath"

.field public static final ERR_DUPLICATE_ATTRIBUTE_DEFINITION:Ljava/lang/String; = "XMLSchemaReader.DuplicateAttributeDefinition"

.field public static final ERR_DUPLICATE_ATTRIBUTE_GROUP_DEFINITION:Ljava/lang/String; = "XMLSchemaReader.DuplicateAttributeGroupDefinition"

.field public static final ERR_DUPLICATE_COMPLEXTYPE_DEFINITION:Ljava/lang/String; = "XMLSchemaReader.DuplicateComplexTypeDefinition"

.field public static final ERR_DUPLICATE_ELEMENT_DEFINITION:Ljava/lang/String; = "XMLSchemaReader.DuplicateElementDefinition"

.field public static final ERR_DUPLICATE_GROUP_DEFINITION:Ljava/lang/String; = "XMLSchemaReader.DuplicateGroupDefinition"

.field public static final ERR_DUPLICATE_IDENTITY_CONSTRAINT_DEFINITION:Ljava/lang/String; = "XMLSchemaReader.DuplicateIdentityConstraintDefinition"

.field public static final ERR_DUPLICATE_SCHEMA_DEFINITION:Ljava/lang/String; = "XMLSchemaReader.DuplicateSchemaDefinition"

.field public static final ERR_FIXED_AND_DEFAULT:Ljava/lang/String; = "XMLSchemaReader.FixedAndDefault"

.field public static final ERR_IMPORTING_SAME_NAMESPACE:Ljava/lang/String; = "XMLSchemaReader.ImportingSameNamespace"

.field public static final ERR_INCONSISTENT_TARGETNAMESPACE:Ljava/lang/String; = "XMLSchemaReader.InconsistentTargetNamespace"

.field public static final ERR_INVALID_BASETYPE_FOR_SIMPLECONTENT:Ljava/lang/String; = "XMLSchemaReader.InvalidBasetypeForSimpleContent"

.field public static final ERR_KEYREF_REFERRING_NON_KEY:Ljava/lang/String; = "XMLSchemaReader.KeyrefReferringNonKey"

.field public static final ERR_KEY_FIELD_NUMBER_MISMATCH:Ljava/lang/String; = "XMLSchemaReader.KeyFieldNumberMismatch"

.field public static final ERR_MAXOCCURS_IS_NECESSARY:Ljava/lang/String; = "XMLSchemaReader.MaxOccursIsNecessary"

.field public static final ERR_RECURSIVE_SUBSTITUTION_GROUP:Ljava/lang/String; = "XMLSchemaReader.RecursiveSubstitutionGroup"

.field public static final ERR_REDEFINE_UNDEFINED:Ljava/lang/String; = "XMLSchemaReader.RedefineUndefined"

.field public static final ERR_UNDECLARED_PREFIX:Ljava/lang/String; = "XMLSchemaReader.UndeclaredPrefix"

.field public static final ERR_UNDEFINED_ATTRIBUTE_DECL:Ljava/lang/String; = "XMLSchemaReader.UndefinedAttributeDecl"

.field public static final ERR_UNDEFINED_ATTRIBUTE_GROUP:Ljava/lang/String; = "XMLSchemaReader.UndefinedAttributeGroup"

.field public static final ERR_UNDEFINED_COMPLEX_OR_SIMPLE_TYPE:Ljava/lang/String; = "XMLSchemaReader.UndefinedComplexOrSimpleType"

.field public static final ERR_UNDEFINED_COMPLEX_TYPE:Ljava/lang/String; = "XMLSchemaReader.UndefinedComplexType"

.field public static final ERR_UNDEFINED_ELEMENTTYPE:Ljava/lang/String; = "XMLSchemaReader.UndefinedElementType"

.field public static final ERR_UNDEFINED_ELEMENT_DECL:Ljava/lang/String; = "XMLSchemaReader.UndefinedElementDecl"

.field public static final ERR_UNDEFINED_GROUP:Ljava/lang/String; = "XMLSchemaReader.UndefinedGroup"

.field public static final ERR_UNDEFINED_KEY:Ljava/lang/String; = "XMLSchemaReader.UndefinedKey"

.field public static final ERR_UNDEFINED_OR_FORWARD_REFERENCED_TYPE:Ljava/lang/String; = "XMLSchemaReader.UndefinedOrForwardReferencedType"

.field public static final ERR_UNDEFINED_SCHEMA:Ljava/lang/String; = "XMLSchemaReader.UndefinedSchema"

.field public static final ERR_UNDEFINED_SIMPLE_TYPE:Ljava/lang/String; = "XMLSchemaReader.UndefinedSimpleType"

.field public static final ERR_UNIMPLEMENTED_FEATURE:Ljava/lang/String; = "XMLSchemaReader.UnimplementedFeature"

.field public static final ERR_UNRELATED_TYPES_IN_SUBSTITUTIONGROUP:Ljava/lang/String; = "XMLSchemaReader.UnrelatedTypesInSubstitutionGroup"

.field public static final WRN_IMPLICIT_URTYPE_FOR_ELEMENT:Ljava/lang/String; = "XMLSchemaReader.Warning.ImplicitUrTypeForElement"

.field public static final WRN_OBSOLETED_NAMESPACE:Ljava/lang/String; = "XMLSchemaReader.Warning.ObsoletedNamespace"

.field public static final WRN_UNSUPPORTED_ANYELEMENT:Ljava/lang/String; = "XMLSchemaReader.Warning.UnsupportedAnyElement"

.field public static final XMLSchemaNamespace:Ljava/lang/String; = "http://www.w3.org/2001/XMLSchema"

.field public static final XMLSchemaNamespace_old:Ljava/lang/String; = "http://www.w3.org/2000/10/XMLSchema"

.field public static final XMLSchemaSchemaLocationAttributes:Ljava/lang/String; = "____internal_XML_schema_SchemaLocation_attributes"

.field protected static xmlSchema4XmlSchema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;


# instance fields
.field private additionalNamespaceMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected attributeFormDefault:Ljava/lang/String;

.field protected blockDefault:Ljava/lang/String;

.field protected chameleonTargetNamespace:Ljava/lang/String;

.field public final complexUrType:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

.field protected currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

.field private final definedSchemata:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;",
            ">;"
        }
    .end annotation
.end field

.field public doDuplicateDefinitionCheck:Z

.field protected elementFormDefault:Ljava/lang/String;

.field protected finalDefault:Ljava/lang/String;

.field protected final grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

.field private issuedOldNamespaceWarning:Z

.field public final parsedFiles:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public final sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

.field protected final xsdSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

.field public final xsiSchemaLocationExp:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)V
    .registers 3

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->createParserFactory()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)V
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;-><init>()V

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    .registers 8

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RootState;

    const/4 v1, 0x0

    invoke-virtual {p3, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->schemaHead(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RootState;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/State;)V

    invoke-direct {p0, p1, p2, p4, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->parsedFiles:Ljava/util/Map;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->issuedOldNamespaceWarning:Z

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->definedSchemata:Ljava/util/Set;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->chameleonTargetNamespace:Ljava/lang/String;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->doDuplicateDefinitionCheck:Z

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    const-string p3, "____internal_XML_schema_SchemaLocation_attributes"

    invoke-direct {p2, p3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->xsiSchemaLocationExp:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    new-instance p3, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    const-string v0, "schemaLocation"

    const-string v1, "http://www.w3.org/2001/XMLSchema-instance"

    invoke-direct {p3, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p4, p3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p3

    invoke-virtual {p4, p3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createOptional(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    const-string v2, "noNamespaceSchemaLocation"

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p4, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    invoke-virtual {p4, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createOptional(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    invoke-virtual {p4, p3, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p3

    iput-object p3, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    invoke-direct {p2, p4}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    new-instance p3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    const-string v0, "http://www.w3.org/2001/XMLSchema"

    invoke-direct {p3, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;-><init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;)V

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->xsdSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/ElementPattern;

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->ALL:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-direct {p2, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/ElementPattern;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    invoke-virtual {p4, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    invoke-virtual {p4, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    invoke-virtual {p4, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createZeroOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    invoke-virtual {p4, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createMixed(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p4

    iput-object p4, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object p3, p3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->complexTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;

    const-string p4, "anyType"

    invoke-virtual {p3, p4}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    move-result-object p3

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->complexUrType:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    iget-object p4, p3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->body:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p2, p4, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p3, p3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->complexBaseType:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    iput p1, p3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->derivationMethod:I

    return-void
.end method

.method private _processOccurs(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;II)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 7

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/4 v1, 0x0

    :goto_3
    if-ge v1, p2, :cond_e

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {v2, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_e
    const/4 v1, -0x1

    if-ne p3, v1, :cond_26

    const/4 p3, 0x1

    if-ne p2, p3, :cond_1b

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createOneOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1

    :cond_1b
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createZeroOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1

    :cond_26
    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :goto_28
    if-ge p2, p3, :cond_37

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {v2, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createOptional(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v1

    add-int/lit8 p2, p2, 0x1

    goto :goto_28

    :cond_37
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {p1, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic access$000(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;)Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->getType(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;)Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$100(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->getType(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;

    move-result-object p0

    return-object p0
.end method

.method private getType(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;
    .registers 3

    if-eqz p1, :cond_8

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$4;

    invoke-direct {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$4;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V

    return-object v0

    :cond_8
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method private getType(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;)Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;
    .registers 3

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    if-eqz v0, :cond_c

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$3;

    invoke-direct {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$3;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;)V

    return-object v0

    :cond_c
    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->getDatatype()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->getType(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;

    move-result-object p1

    return-object p1
.end method

.method public static getXmlSchemaForXmlSchema()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;
    .registers 3

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->xmlSchema4XmlSchema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    if-nez v0, :cond_2c

    :try_start_4
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/XSFactoryImpl;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/XSFactoryImpl;-><init>()V

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$1;

    invoke-direct {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$1;-><init>()V

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;->setEntityResolver(Lorg/xml/sax/EntityResolver;)V

    const-class v1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    const-string v2, "xmlschema.xsd"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->compileSchema(Ljava/io/InputStream;)Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->xmlSchema4XmlSchema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_1f} :catch_20

    goto :goto_2c

    :catch_20
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    new-instance v0, Ljava/lang/Error;

    const-string v1, "unable to load schema-for-schema for W3C XML Schema"

    invoke-direct {v0, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2c
    :goto_2c
    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->xmlSchema4XmlSchema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    return-object v0
.end method

.method private isSubstitutable(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;)Z
    .registers 11

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->isSubstitutionBlocked()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->getTypeDefinition()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->getType(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;)Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;

    move-result-object v0

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->getTypeDefinition()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->getType(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;)Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;

    move-result-object v2

    iget v3, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->block:I

    const/4 v4, 0x0

    :goto_1b
    invoke-interface {v2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;->getCore()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;->getCore()Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x1

    if-ne v5, v6, :cond_2c

    and-int p1, v3, v4

    if-nez p1, :cond_2b

    return v7

    :cond_2b
    return v1

    :cond_2c
    invoke-interface {v2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;->getDerivationMethod()I

    move-result v5

    or-int/2addr v4, v5

    invoke-interface {v2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;->getBlockValue()I

    move-result v5

    or-int/2addr v3, v5

    invoke-interface {v2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;->getCore()Ljava/lang/Object;

    move-result-object v5

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->complexUrType:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    if-ne v5, v6, :cond_5d

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v0

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v2

    const/4 v3, 0x2

    new-array v4, v3, [Lorg/xml/sax/Locator;

    aput-object v0, v4, v1

    aput-object v2, v4, v7

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    new-array v0, v3, [Ljava/lang/Object;

    aput-object p1, v0, v1

    aput-object p2, v0, v7

    const-string p1, "XMLSchemaReader.UnrelatedTypesInSubstitutionGroup"

    invoke-virtual {p0, v4, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1

    :cond_5d
    invoke-interface {v2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;->getBaseType()Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;

    move-result-object v2

    goto :goto_1b
.end method

.method public static parse(Ljava/lang/String;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    invoke-direct {v0, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parse(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljavax/xml/transform/Source;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/transform/TransformerConfigurationException;,
            Ljavax/xml/transform/TransformerException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parse(Ljavax/xml/transform/Source;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Lorg/xml/sax/InputSource;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    invoke-direct {v0, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parse(Lorg/xml/sax/InputSource;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    move-result-object p0

    return-object p0
.end method

.method private resolveNamespaceOfDeclaration(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "qualified"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->targetNamespace:Ljava/lang/String;

    return-object p1

    :cond_d
    const-string v0, "unqualified"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const-string p1, ""

    return-object p1

    :cond_18
    if-eqz p1, :cond_24

    const-string p2, "GrammarReader.BadAttributeValue"

    const-string v0, "form"

    invoke-virtual {p0, p2, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const-string p1, "$$recover$$"

    return-object p1

    :cond_24
    return-object p2
.end method


# virtual methods
.method public createAttributeState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 5

    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "attribute"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->attribute(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_11
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "anyAttribute"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->anyAttribute(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_22
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "attributeGroup"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->attributeGroup(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_33
    const/4 p1, 0x0

    return-object p1
.end method

.method public createExpressionChildState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 5

    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "element"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    const-string v0, "ref"

    invoke-virtual {p2, v0}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->containsAttribute(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->elementRef(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_19
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->elementDecl(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_20
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "any"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->any(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_31
    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->createModelGroupState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1
.end method

.method public createFacetState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 5

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/FacetState;->facetNames:Ljava/util/Set;

    iget-object v1, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->facets(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_11
    const/4 p1, 0x0

    return-object p1
.end method

.method public createModelGroupState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 5

    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "all"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->all(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_11
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "choice"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->choice(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_22
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "sequence"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->sequence(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_33
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "group"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->group(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_44
    const/4 p1, 0x0

    return-object p1
.end method

.method public getAdditionalNamespaceMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->additionalNamespaceMap:Ljava/util/Map;

    return-object v0
.end method

.method public getOrCreateSchema(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;->getByNamespace(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    move-result-object v0

    if-eqz v0, :cond_9

    return-object v0

    :cond_9
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    invoke-direct {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;-><init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->backwardReference:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;->memorizeLink(Ljava/lang/Object;)V

    return-object v0
.end method

.method public final getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->hadError()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    return-object v0
.end method

.method public getResultAsGrammar()Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
    .registers 2

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    move-result-object v0

    return-object v0
.end method

.method public interceptExpression(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 4

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/reader/SequenceState;

    if-nez v0, :cond_1e

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/reader/ChoiceState;

    if-nez v0, :cond_1e

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/reader/InterleaveState;

    if-nez v0, :cond_1e

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState;

    if-nez v0, :cond_1e

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState;

    if-nez v0, :cond_1e

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementRefState;

    if-nez v0, :cond_1e

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/GroupState;

    if-eqz v0, :cond_1d

    goto :goto_1e

    :cond_1d
    return-object p2

    :cond_1e
    :goto_1e
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->getStartTag()Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->processOccurs(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public isGrammarElement(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Z
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->isSchemaNamespace(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    :cond_a
    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v0, "annotation"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    return v1

    :cond_15
    const/4 p1, 0x1

    return p1
.end method

.method public final isSchemaDefined(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->definedSchemata:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public isSchemaNamespace(Ljava/lang/String;)Z
    .registers 4

    const-string v0, "http://www.w3.org/2001/XMLSchema"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    return v1

    :cond_a
    const-string v0, "http://www.w3.org/2000/10/XMLSchema"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f

    iget-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->issuedOldNamespaceWarning:Z

    if-nez p1, :cond_1c

    const-string p1, "XMLSchemaReader.Warning.ObsoletedNamespace"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportWarning(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1c
    iput-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->issuedOldNamespaceWarning:Z

    return v1

    :cond_1f
    const/4 p1, 0x0

    return p1
.end method

.method public localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    :try_start_0
    const-string v0, "com.ctc.wstx.shaded.msv_core.reader.xmlschema.Messages"

    invoke-static {v0}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;)Ljava/util/ResourceBundle;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    goto :goto_15

    :catch_b
    const-string v0, "com.ctc.wstx.shaded.msv_core.reader.Messages"

    invoke-static {v0}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;)Ljava/util/ResourceBundle;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_15
    invoke-static {p1, p2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final markSchemaAsDefined(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->definedSchemata:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public processOccurs(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;II)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 7

    invoke-direct {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->_processOccurs(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;II)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    const/4 v1, 0x1

    if-ne p3, v1, :cond_8

    goto :goto_d

    :cond_8
    const/4 v2, -0x1

    if-ne p3, v2, :cond_e

    if-gt p2, v1, :cond_e

    :goto_d
    return-object v0

    :cond_e
    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/OccurrenceExp;

    invoke-direct {v1, v0, p3, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/OccurrenceExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;IILcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-object v1
.end method

.method public processOccurs(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 8

    const-string v0, "minOccurs"

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "GrammarReader.BadAttributeValue"

    const/4 v3, 0x1

    if-eqz v1, :cond_1b

    :try_start_b
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_12

    goto :goto_1c

    :cond_12
    new-instance v4, Ljava/lang/NumberFormatException;

    invoke-direct {v4}, Ljava/lang/NumberFormatException;-><init>()V

    throw v4
    :try_end_18
    .catch Ljava/lang/NumberFormatException; {:try_start_b .. :try_end_18} :catch_18

    :catch_18
    invoke-virtual {p0, v2, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_1b
    const/4 v4, 0x1

    :goto_1c
    const-string v0, "maxOccurs"

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2c

    if-le v4, v3, :cond_49

    const-string p1, "XMLSchemaReader.MaxOccursIsNecessary"

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    goto :goto_49

    :cond_2c
    const-string v1, "unbounded"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    const/4 v3, -0x1

    goto :goto_49

    :cond_36
    :try_start_36
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_40

    if-lt v1, v4, :cond_40

    move v3, v1

    goto :goto_49

    :cond_40
    new-instance v1, Ljava/lang/NumberFormatException;

    invoke-direct {v1}, Ljava/lang/NumberFormatException;-><init>()V

    throw v1
    :try_end_46
    .catch Ljava/lang/NumberFormatException; {:try_start_36 .. :try_end_46} :catch_46

    :catch_46
    invoke-virtual {p0, v2, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_49
    :goto_49
    invoke-virtual {p0, p2, v4, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->processOccurs(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;II)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public resolveBuiltinDataType(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 2

    :try_start_0
    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->getTypeByName(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object p1
    :try_end_4
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p1

    :catch_5
    const/4 p1, 0x0

    return-object p1
.end method

.method public resolveBuiltinSimpleType(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;
    .registers 5

    :try_start_0
    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->getTypeByName(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->xsdSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->simpleTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->isDefined()Z

    move-result v1

    if-nez v1, :cond_1c

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v1, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->set(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V
    :try_end_1c
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_0 .. :try_end_1c} :catch_1d

    :cond_1c
    return-object p1

    :catch_1d
    const/4 p1, 0x0

    return-object p1
.end method

.method public resolveNamespaceOfAttributeDecl(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->attributeFormDefault:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->resolveNamespaceOfDeclaration(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public resolveNamespaceOfElementDecl(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->elementFormDefault:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->resolveNamespaceOfDeclaration(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public resolveQNameRef(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$RefResolver;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 6

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    const-string p3, "GrammarReader.MissingAttribute"

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->qName:Ljava/lang/String;

    invoke-virtual {p0, p3, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :cond_f
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->splitQName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1b

    const-string p1, "XMLSchemaReader.UndeclaredPrefix"

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v1

    :cond_1b
    const/4 p2, 0x0

    aget-object p2, p1, p2

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->getOrCreateSchema(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    move-result-object p2

    invoke-interface {p3, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$RefResolver;->get(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;

    move-result-object p2

    const/4 p3, 0x1

    aget-object p1, p1, p3

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->backwardReference:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;->memorizeLink(Ljava/lang/Object;)V

    return-object p1
.end method

.method public resolveXSDatatype(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;
    .registers 6

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->splitQName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_15

    const-string v0, "XMLSchemaReader.UndeclaredPrefix"

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {p1, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    return-object p1

    :cond_15
    const/4 p1, 0x0

    aget-object v1, v0, p1

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->isSchemaNamespace(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2f

    aget-object v1, v0, v2

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->resolveBuiltinDataType(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v1

    if-eqz v1, :cond_2f

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {p1, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    return-object p1

    :cond_2f
    aget-object v1, v0, p1

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->getOrCreateSchema(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    move-result-object v1

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->simpleTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;

    aget-object v3, v0, v2

    invoke-virtual {v1, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    move-result-object v1

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->backwardReference:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;

    invoke-virtual {v3, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;->memorizeLink(Ljava/lang/Object;)V

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    aget-object p1, v0, p1

    aget-object v0, v0, v2

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$2;

    invoke-direct {v2, p0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$2;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;)V

    invoke-direct {v3, p1, v0, p0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;)V

    return-object v3
.end method

.method public setAdditionalNamespaceMap(Ljava/util/Map;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->additionalNamespaceMap:Ljava/util/Map;

    return-void
.end method

.method public splitQName(Ljava/lang/String;)[Ljava/lang/String;
    .registers 5

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->splitQName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_2a

    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_28

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->additionalNamespaceMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_28

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v0, p1}, [Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_28
    const/4 p1, 0x0

    return-object p1

    :cond_2a
    aget-object p1, v0, v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_38

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->chameleonTargetNamespace:Ljava/lang/String;

    if-eqz p1, :cond_38

    aput-object p1, v0, v1

    :cond_38
    return-object v0
.end method

.method public switchSource(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/reader/AbortException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->getStartTag()Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    move-result-object v0

    const-string v1, "schemaLocation"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4e

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->getLSResourceResolver()Lorg/w3c/dom/ls/LSResourceResolver;

    move-result-object v1

    if-eqz v1, :cond_4d

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->getStartTag()Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    move-result-object v0

    const-string v2, "namespace"

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2c

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->getStartTag()Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    move-result-object p1

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->qName:Ljava/lang/String;

    const-string p2, "XmlSchemaReader.noLocation"

    invoke-virtual {p0, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_2c
    const/4 v5, 0x0

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->getBaseURI()Ljava/lang/String;

    move-result-object v6

    const-string v2, "http://www.w3.org/2001/XMLSchema"

    const/4 v4, 0x0

    invoke-interface/range {v1 .. v6}, Lorg/w3c/dom/ls/LSResourceResolver;->resolveResource(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/ls/LSInput;

    move-result-object v0

    if-nez v0, :cond_46

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->getStartTag()Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    move-result-object p1

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->qName:Ljava/lang/String;

    const-string p2, "XmlSchemaReader.unresolvedSchema"

    invoke-virtual {p0, p2, p1, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_46
    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->inputSourceFromLSInput(Lorg/w3c/dom/ls/LSInput;)Ljavax/xml/transform/Source;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->switchSource(Ljavax/xml/transform/Source;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V

    :cond_4d
    return-void

    :cond_4e
    invoke-virtual {p0, p1, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->switchSource(Lcom/ctc/wstx/shaded/msv_core/reader/State;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V

    return-void
.end method

.method public wrapUp()V
    .registers 13

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->xsdSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->markSchemaAsDefined(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;->iterateSchemas()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_7c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->isSchemaDefined(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)Z

    move-result v5

    if-nez v5, :cond_33

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->backwardReference:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;->getReferer(Ljava/lang/Object;)[Lorg/xml/sax/Locator;

    move-result-object v0

    iget-object v1, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->targetNamespace:Ljava/lang/String;

    new-array v2, v3, [Ljava/lang/Object;

    aput-object v1, v2, v4

    const-string v1, "XMLSchemaReader.UndefinedSchema"

    invoke-virtual {p0, v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_33
    iget-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->attributeDecls:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$AttributeDeclContainer;

    const-string v5, "XMLSchemaReader.UndefinedAttributeDecl"

    invoke-virtual {p0, v3, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->detectUndefinedOnes(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Ljava/lang/String;)V

    iget-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->attributeGroups:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$AttributeGroupContainer;

    const-string v5, "XMLSchemaReader.UndefinedAttributeGroup"

    invoke-virtual {p0, v3, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->detectUndefinedOnes(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Ljava/lang/String;)V

    iget-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->complexTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;

    const-string v5, "XMLSchemaReader.UndefinedComplexType"

    invoke-virtual {p0, v3, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->detectUndefinedOnes(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Ljava/lang/String;)V

    iget-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->elementDecls:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ElementDeclContainer;

    const-string v5, "XMLSchemaReader.UndefinedElementDecl"

    invoke-virtual {p0, v3, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->detectUndefinedOnes(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Ljava/lang/String;)V

    iget-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->groupDecls:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$GroupDeclContainer;

    const-string v5, "XMLSchemaReader.UndefinedGroup"

    invoke-virtual {p0, v3, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->detectUndefinedOnes(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Ljava/lang/String;)V

    iget-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->simpleTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;

    const-string v5, "XMLSchemaReader.UndefinedSimpleType"

    invoke-virtual {p0, v3, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->detectUndefinedOnes(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Ljava/lang/String;)V

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v5, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->elementDecls:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ElementDeclContainer;

    invoke-virtual {v5}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->getAll()[Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object v5

    :goto_65
    array-length v6, v5

    if-ge v4, v6, :cond_73

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    aget-object v7, v5, v4

    invoke-virtual {v6, v3, v7}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v3

    add-int/lit8 v4, v4, 0x1

    goto :goto_65

    :cond_73
    iput-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->topLevel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {v2, v0, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    goto :goto_d

    :cond_7c
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    iput-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;->topLevel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->runBackPatchJob()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;->iterateSchemas()Ljava/util/Iterator;

    move-result-object v1

    :cond_8e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_13b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->elementDecls:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ElementDeclContainer;

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->getAll()[Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object v2

    const/4 v5, 0x0

    :goto_a1
    array-length v6, v2

    if-ge v5, v6, :cond_8e

    aget-object v6, v2, v5

    check-cast v6, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v7}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->hadError()Z

    move-result v7

    if-nez v7, :cond_137

    iget-object v7, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->substitutionAffiliation:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

    :goto_b5
    if-eqz v7, :cond_137

    invoke-virtual {v0, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_dc

    invoke-virtual {p0, v7}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v8

    invoke-virtual {p0, v6}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v9

    const/4 v10, 0x2

    new-array v11, v10, [Lorg/xml/sax/Locator;

    aput-object v8, v11, v4

    aput-object v9, v11, v3

    iget-object v7, v7, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    iget-object v6, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    new-array v8, v10, [Ljava/lang/Object;

    aput-object v7, v8, v4

    aput-object v6, v8, v3

    const-string v6, "XMLSchemaReader.RecursiveSubstitutionGroup"

    invoke-virtual {p0, v11, v6, v8}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_137

    :cond_dc
    invoke-direct {p0, v7, v6}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->isSubstitutable(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;)Z

    move-result v8

    if-eqz v8, :cond_112

    sget-boolean v8, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz v8, :cond_103

    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v7, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "<-"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_103
    iget-object v8, v7, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->substitutions:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iget-object v9, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v10, v8, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v11, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->body:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    invoke-virtual {v9, v10, v11}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v9

    iput-object v9, v8, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    goto :goto_133

    :cond_112
    sget-boolean v8, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz v8, :cond_133

    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v7, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "<-X-"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_133
    :goto_133
    iget-object v7, v7, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->substitutionAffiliation:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

    goto/16 :goto_b5

    :cond_137
    :goto_137
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_a1

    :cond_13b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->hadError()Z

    move-result v0

    if-eqz v0, :cond_144

    goto :goto_15a

    :cond_144
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;->topLevel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-static {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->check(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->hadError()Z

    move-result v0

    if-nez v0, :cond_15a

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;->topLevel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-static {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->compute(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    :cond_15a
    :goto_15a
    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$1;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xml/sax/EntityResolver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;
    .registers 5

    const-string p1, "datatypes.xsd"

    invoke-virtual {p2, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const-class v1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    if-eqz v0, :cond_14

    new-instance p2, Lorg/xml/sax/InputSource;

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/InputStream;)V

    return-object p2

    :cond_14
    const-string p1, "xml.xsd"

    invoke-virtual {p2, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    new-instance p2, Lorg/xml/sax/InputSource;

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/InputStream;)V

    return-object p2

    :cond_26
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "unexpected system ID: "

    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader.AnonymousClass2 (com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader$2)
.class Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

.field final synthetic val$sexp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$2;->val$sexp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public render(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$2;->val$sexp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->getType()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    move-result-object v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$2;->val$sexp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->getType()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->getType(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object p1

    return-object p1

    :cond_13
    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader.AnonymousClass3 (com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader$3)
.class Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

.field final synthetic val$cexp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$3;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$3;->val$cexp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBaseType()Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$3;->val$cexp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->complexBaseType:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    if-eqz v1, :cond_d

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$3;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->access$000(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;)Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;

    move-result-object v0

    return-object v0

    :cond_d
    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->simpleBaseType:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    if-eqz v0, :cond_1c

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$3;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->getCreatedType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;

    move-result-object v0

    return-object v0

    :cond_1c
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$3;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->complexUrType:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->access$000(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;)Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;

    move-result-object v0

    return-object v0
.end method

.method public getBlockValue()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$3;->val$cexp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    iget v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->block:I

    return v0
.end method

.method public getCore()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$3;->val$cexp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    return-object v0
.end method

.method public getDerivationMethod()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$3;->val$cexp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    iget v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->derivationMethod:I

    return v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader.AnonymousClass4 (com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader$4)
.class Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

.field final synthetic val$dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$4;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$4;->val$dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBaseType()Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$4;->val$dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->getBaseType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v0

    if-nez v0, :cond_11

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$4;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->complexUrType:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->access$000(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;)Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;

    move-result-object v0

    return-object v0

    :cond_11
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$4;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    invoke-static {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;

    move-result-object v0

    return-object v0
.end method

.method public getBlockValue()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getCore()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$4;->val$dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    return-object v0
.end method

.method public getDerivationMethod()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader.RefResolver (com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader$RefResolver)
.class public interface abstract Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$RefResolver;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "RefResolver"
.end annotation


# virtual methods
.method public abstract get(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader.StateFactory (com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader$StateFactory)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StateFactory"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public all(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/InterleaveState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/InterleaveState;-><init>()V

    return-object p1
.end method

.method public any(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState;-><init>()V

    return-object p1
.end method

.method public anyAttribute(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyAttributeState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyAttributeState;-><init>()V

    return-object p1
.end method

.method public attribute(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeState;-><init>()V

    return-object p1
.end method

.method public attributeGroup(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeGroupState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeGroupState;-><init>()V

    return-object p1
.end method

.method public choice(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/ChoiceState;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/ChoiceState;-><init>(Z)V

    return-object p1
.end method

.method public complexContent(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 4

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ComplexContentState;

    invoke-direct {p1, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ComplexContentState;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;)V

    return-object p1
.end method

.method public complexExt(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 4

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ComplexContentBodyState;

    const/4 p2, 0x1

    invoke-direct {p1, p3, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ComplexContentBodyState;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;Z)V

    return-object p1
.end method

.method public complexRst(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 4

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ComplexContentBodyState;

    const/4 p2, 0x0

    invoke-direct {p1, p3, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ComplexContentBodyState;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;Z)V

    return-object p1
.end method

.method public complexTypeDecl(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ComplexTypeDeclState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ComplexTypeDeclState;-><init>()V

    return-object p1
.end method

.method public elementDecl(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState;-><init>()V

    return-object p1
.end method

.method public elementRef(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementRefState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementRefState;-><init>()V

    return-object p1
.end method

.method public facets(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/FacetState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/FacetState;-><init>()V

    return-object p1
.end method

.method public group(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/GroupState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/GroupState;-><init>()V

    return-object p1
.end method

.method public import_(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ImportState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ImportState;-><init>()V

    return-object p1
.end method

.method public include(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IncludeState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IncludeState;-><init>()V

    return-object p1
.end method

.method public key(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;-><init>()V

    return-object p1
.end method

.method public keyref(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;-><init>()V

    return-object p1
.end method

.method public notation(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;-><init>()V

    return-object p1
.end method

.method public redefine(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefineState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefineState;-><init>()V

    return-object p1
.end method

.method public schemaHead(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaState;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaState;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public schemaIncluded(Lcom/ctc/wstx/shaded/msv_core/reader/State;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;-><init>(Ljava/lang/String;)V

    return-object p1
.end method

.method public sequence(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/SequenceState;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/SequenceState;-><init>(Z)V

    return-object p1
.end method

.method public simpleContent(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 4

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentState;

    invoke-direct {p1, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentState;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;)V

    return-object p1
.end method

.method public simpleExt(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 4

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState;

    invoke-direct {p1, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentExtensionState;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;)V

    return-object p1
.end method

.method public simpleRst(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 4

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;

    invoke-direct {p1, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SimpleContentRestrictionState;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;)V

    return-object p1
.end method

.method public simpleType(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/SimpleTypeState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/SimpleTypeState;-><init>()V

    return-object p1
.end method

.method public unique(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;-><init>()V

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader.Type (com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader$Type)
.class interface abstract Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Type"
.end annotation


# virtual methods
.method public abstract getBaseType()Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$Type;
.end method

.method public abstract getBlockValue()I
.end method

.method public abstract getCore()Ljava/lang/Object;
.end method

.method public abstract getDerivationMethod()I
.end method
