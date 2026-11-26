###### Class com.ctc.wstx.shaded.msv_core.reader.relax.core.RELAXCoreReader (com.ctc.wstx.shaded.msv_core.reader.relax.core.RELAXCoreReader)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;
.super Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeResolver;


# static fields
.field public static final ERR_EXPROTED_HEDGERULE_CONSTRAINT:Ljava/lang/String; = "RELAXReader.ExportedHedgeRuleConstraint"

.field public static final ERR_ID_ABUSE:Ljava/lang/String; = "RELAXReader.IdAbuse"

.field public static final ERR_ID_ABUSE_1:Ljava/lang/String; = "RELAXReader.IdAbuse.1"

.field public static final ERR_INCONSISTENT_TARGET_NAMESPACE:Ljava/lang/String; = "RELAXReader.InconsistentTargetNamespace"

.field public static final ERR_LABEL_COLLISION:Ljava/lang/String; = "RELAXReader.LabelCollision"

.field public static final ERR_MISSING_TARGET_NAMESPACE:Ljava/lang/String; = "RELAXReader.MissingTargetNamespace"

.field public static final ERR_MORE_THAN_ONE_INLINE_TAG:Ljava/lang/String; = "RELAXReader.MoreThanOneInlineTag"

.field public static final ERR_MULTIPLE_ATTPOOL_DECLARATIONS:Ljava/lang/String; = "RELAXReader.MultipleAttPoolDeclarations"

.field public static final ERR_MULTIPLE_ATTRIBUTE_CONSTRAINT:Ljava/lang/String; = "RELAXReader.MultipleAttributeConstraint"

.field public static final ERR_MULTIPLE_TAG_DECLARATIONS:Ljava/lang/String; = "RELAXReader.MultipleTagDeclarations"

.field public static final ERR_NAMESPACE_NOT_SUPPROTED:Ljava/lang/String; = "RELAXReader.NamespaceNotSupported"

.field public static final ERR_ROLE_COLLISION:Ljava/lang/String; = "RELAXReader.RoleCollision"

.field public static final ERR_UNDEFINED_ATTPOOL:Ljava/lang/String; = "RELAXReader.UndefinedAttPool"

.field public static final ERR_UNDEFINED_ELEMENTRULE:Ljava/lang/String; = "RELAXReader.UndefinedElementRule"

.field public static final ERR_UNDEFINED_HEDGERULE:Ljava/lang/String; = "RELAXReader.UndefinedHedgeRule"

.field public static final ERR_UNDEFINED_TAG:Ljava/lang/String; = "RELAXReader.UndefinedTag"

.field public static final WRN_ILLEGAL_RELAXCORE_VERSION:Ljava/lang/String; = "RELAXReader.Warning.IllegalRelaxCoreVersion"

.field public static final WRN_NO_EXPROTED_LABEL:Ljava/lang/String; = "RELAXReader.NoExportedLabel"

.field protected static relaxCoreSchema4Schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;


# instance fields
.field protected final combinedAttPools:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;

.field protected module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

.field private final userDefinedTypes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    .registers 10

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$StateFactory;

    invoke-direct {v3}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$StateFactory;-><init>()V

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$StateFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$StateFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Ljava/lang/String;)V
    .registers 12

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RootModuleState;

    invoke-direct {v5, p5}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RootModuleState;-><init>(Ljava/lang/String;)V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$1;

    invoke-direct {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;)V

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->combinedAttPools:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->userDefinedTypes:Ljava/util/Map;

    return-void
.end method

.method private choiceOfExported(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 5

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->iterator()Ljava/util/Iterator;

    move-result-object p1

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :cond_6
    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/Exportable;

    invoke-interface {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/Exportable;->isExported()Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v2, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    goto :goto_6

    :cond_21
    return-object v0
.end method

.method private detectCollision(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Ljava/lang/String;)V
    .registers 9

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {p2, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eqz v2, :cond_4

    iget-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eqz v2, :cond_4

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v2

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v1

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/xml/sax/Locator;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const/4 v2, 0x1

    aput-object v1, v3, v2

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    new-array v1, v2, [Ljava/lang/Object;

    aput-object v0, v1, v4

    invoke-virtual {p0, v3, p3, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_4

    :cond_3b
    return-void
.end method

.method private detectDoubleAttributeConstraints(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker;-><init>()V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->tags:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$TagContainer;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    invoke-virtual {v0, v1, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker;->check(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;)V

    goto :goto_b

    :cond_1b
    return-void
.end method

.method public static getRELAXCoreSchema4Schema()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;
    .registers 3

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->relaxCoreSchema4Schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    if-nez v0, :cond_24

    :try_start_4
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/RELAXCoreFactoryImpl;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/RELAXCoreFactoryImpl;-><init>()V

    const-class v1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    const-string v2, "relaxCore.rlx"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->compileSchema(Ljava/io/InputStream;)Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->relaxCoreSchema4Schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_17} :catch_18

    goto :goto_24

    :catch_18
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    new-instance v0, Ljava/lang/Error;

    const-string v1, "unable to load schema-for-schema for RELAX Core"

    invoke-direct {v0, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_24
    :goto_24
    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->relaxCoreSchema4Schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    return-object v0
.end method

.method public static parse(Ljava/lang/String;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    invoke-direct {v0, p2, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parse(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Lorg/xml/sax/InputSource;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    invoke-direct {v0, p2, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parse(Lorg/xml/sax/InputSource;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final addUserDefinedType(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->userDefinedTypes:Ljava/util/Map;

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public canHaveOccurs(Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionState;)Z
    .registers 3

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;->canHaveOccurs(Lcom/ctc/wstx/shaded/msv_core/reader/State;)Z

    move-result v0

    if-nez v0, :cond_d

    instance-of p1, p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/InlineElementState;

    if-eqz p1, :cond_b

    goto :goto_d

    :cond_b
    const/4 p1, 0x0

    return p1

    :cond_d
    :goto_d
    const/4 p1, 0x1

    return p1
.end method

.method public createExpressionChildState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 5

    const-string v0, "http://www.xml.gr.jp/xmlns/relaxCore"

    iget-object v1, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    const/4 p1, 0x0

    return-object p1

    :cond_c
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "mixed"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$StateFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$StateFactory;->mixed(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_1f
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "element"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$StateFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$StateFactory;->element(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_32
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;->createExpressionChildState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1
.end method

.method public final getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->hadError()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    return-object v0
.end method

.method public final getResultAsGrammar()Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
    .registers 2

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    move-result-object v0

    return-object v0
.end method

.method public final getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$StateFactory;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$StateFactory;

    return-object v0
.end method

.method public isGrammarElement(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Z
    .registers 4

    const-string v0, "http://www.xml.gr.jp/xmlns/relaxCore"

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    :cond_c
    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v0, "annotation"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_17

    return v1

    :cond_17
    const/4 p1, 0x1

    return p1
.end method

.method public localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public resolveAttPoolRef(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 3

    if-eqz p1, :cond_a

    const-string p1, "RELAXReader.NamespaceNotSupported"

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object p1

    :cond_a
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->attPools:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$AttPoolContainer;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$AttPoolContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;

    move-result-object p1

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->backwardReference:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;->memorizeLink(Ljava/lang/Object;)V

    return-object p1
.end method

.method public resolveElementRef(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 3

    if-eqz p1, :cond_a

    const-string p1, "RELAXReader.NamespaceNotSupported"

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object p1

    :cond_a
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->elementRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$ElementRulesContainer;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$ElementRulesContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;

    move-result-object p1

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->backwardReference:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;->memorizeLink(Ljava/lang/Object;)V

    return-object p1
.end method

.method public resolveHedgeRef(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 3

    if-eqz p1, :cond_a

    const-string p1, "RELAXReader.NamespaceNotSupported"

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object p1

    :cond_a
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->hedgeRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$HedgeRulesContainer;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$HedgeRulesContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/HedgeRules;

    move-result-object p1

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->backwardReference:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;->memorizeLink(Ljava/lang/Object;)V

    return-object p1
.end method

.method public resolveXSDatatype(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->userDefinedTypes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    if-eqz v0, :cond_b

    return-object v0

    :cond_b
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->getTypeByName(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v1

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    :try_end_16
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_0 .. :try_end_16} :catch_17

    return-object v0

    :catch_17
    nop

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getBackwardCompatibleType(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v0

    const-string v1, "none"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/NoneType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/NoneType;

    :cond_26
    const-string v1, "emptyString"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/EmptyStringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/EmptyStringType;

    :cond_30
    if-nez v0, :cond_39

    const-string v0, "GrammarReader.UndefinedDataType"

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/NoneType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/NoneType;

    :cond_39
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {p1, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    return-object p1
.end method

.method public wrapUp()V
    .registers 8

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->runBackPatchJob()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->userDefinedTypes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->datatypes:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$DatatypeContainer;

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->getCreatedType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$DatatypeContainer;->add(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V

    goto :goto_d

    :cond_2b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->combinedAttPools:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->getAll()[Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_33
    array-length v3, v0

    if-ge v2, v3, :cond_8f

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->attPools:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$AttPoolContainer;

    aget-object v4, v0, v2

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$AttPoolContainer;->get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;

    move-result-object v3

    if-eqz v3, :cond_5b

    iget-object v4, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-nez v4, :cond_4c

    sget-object v4, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v4, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :cond_4c
    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v5, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    aget-object v6, v0, v2

    iget-object v6, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v4, v5, v6}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v4

    iput-object v4, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    goto :goto_8c

    :cond_5b
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->tags:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$TagContainer;

    aget-object v4, v0, v2

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$TagContainer;->get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    move-result-object v3

    if-eqz v3, :cond_7a

    iget-object v4, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eqz v4, :cond_7a

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    aget-object v6, v0, v2

    iget-object v6, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v5, v4, v6}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v4

    iput-object v4, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    goto :goto_8c

    :cond_7a
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->attPools:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$AttPoolContainer;

    aget-object v4, v0, v2

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$AttPoolContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;

    move-result-object v3

    aget-object v4, v0, v2

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v4, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :goto_8c
    add-int/lit8 v2, v2, 0x1

    goto :goto_33

    :cond_8f
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->tags:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$TagContainer;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->attPools:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$AttPoolContainer;

    const-string v3, "RELAXReader.RoleCollision"

    invoke-direct {p0, v2, v0, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->detectCollision(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->elementRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$ElementRulesContainer;

    const-string v2, "RELAXReader.UndefinedElementRule"

    invoke-virtual {p0, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->detectUndefinedOnes(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->hedgeRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$HedgeRulesContainer;

    const-string v2, "RELAXReader.UndefinedHedgeRule"

    invoke-virtual {p0, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->detectUndefinedOnes(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->tags:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$TagContainer;

    const-string v2, "RELAXReader.UndefinedTag"

    invoke-virtual {p0, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->detectUndefinedOnes(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->attPools:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$AttPoolContainer;

    const-string v2, "RELAXReader.UndefinedAttPool"

    invoke-virtual {p0, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->detectUndefinedOnes(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->elementRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$ElementRulesContainer;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->hedgeRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$HedgeRulesContainer;

    const-string v3, "RELAXReader.LabelCollision"

    invoke-direct {p0, v2, v0, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->detectCollision(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->detectDoubleAttributeConstraints(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    invoke-static {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->check(Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->elementRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$ElementRulesContainer;

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->choiceOfExported(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v2

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->hedgeRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$HedgeRulesContainer;

    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->choiceOfExported(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    sget-object v2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v0, v2, :cond_f2

    const-string v2, "RELAXReader.NoExportedLabel"

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportWarning(Ljava/lang/String;)V

    :cond_f2
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iput-object v0, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->topLevel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-static {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->check(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->hedgeRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$HedgeRulesContainer;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_101
    :goto_101
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_156

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/HedgeRules;

    iget-boolean v3, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/HedgeRules;->exported:Z

    if-nez v3, :cond_112

    goto :goto_101

    :cond_112
    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/ExportedHedgeRuleChecker;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    invoke-direct {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/ExportedHedgeRuleChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V

    invoke-virtual {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/HedgeRules;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorBoolean;)Z

    move-result v2

    if-nez v2, :cond_101

    const-string v2, ""

    const/4 v4, 0x0

    :goto_122
    iget-object v5, v3, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/ExportedHedgeRuleChecker;->errorSnapshot:[Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    array-length v5, v5

    add-int/lit8 v5, v5, -0x1

    if-ge v4, v5, :cond_13c

    invoke-static {v2}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v3, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/ExportedHedgeRuleChecker;->errorSnapshot:[Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    aget-object v5, v5, v4

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    const-string v6, " > "

    invoke-static {v2, v5, v6}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v4, v4, 0x1

    goto :goto_122

    :cond_13c
    invoke-static {v2}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/ExportedHedgeRuleChecker;->errorSnapshot:[Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    array-length v4, v3

    add-int/lit8 v4, v4, -0x1

    aget-object v3, v3, v4

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RELAXReader.ExportedHedgeRuleConstraint"

    invoke-virtual {p0, v3, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_101

    :cond_156
    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.relax.core.RELAXCoreReader.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.relax.core.RELAXCoreReader$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$1;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;-><init>()V

    return-void
.end method


# virtual methods
.method public createReference(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.relax.core.RELAXCoreReader.StateFactory (com.ctc.wstx.shaded.msv_core.reader.relax.core.RELAXCoreReader$StateFactory)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$StateFactory;
.super Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StateFactory"
.end annotation


# instance fields
.field protected vocabulary:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDVocabulary;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;-><init>()V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDVocabulary;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDVocabulary;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$StateFactory;->vocabulary:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDVocabulary;

    return-void
.end method


# virtual methods
.method public attPool(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/AttPoolState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/AttPoolState;-><init>()V

    return-object p1
.end method

.method public attribute(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/AttributeState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/AttributeState;-><init>()V

    return-object p1
.end method

.method public divInModule(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/DivInModuleState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/DivInModuleState;-><init>()V

    return-object p1
.end method

.method public element(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/InlineElementState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/InlineElementState;-><init>()V

    return-object p1
.end method

.method public elementRule(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    const-string p1, "type"

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->containsAttribute(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_e

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleWithTypeState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleWithTypeState;-><init>()V

    return-object p1

    :cond_e
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleWithHedgeState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ElementRuleWithHedgeState;-><init>()V

    return-object p1
.end method

.method public hedgeRule(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/HedgeRuleState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/HedgeRuleState;-><init>()V

    return-object p1
.end method

.method public include(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/IncludeModuleState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/IncludeModuleState;-><init>()V

    return-object p1
.end method

.method public interface_(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/InterfaceState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/InterfaceState;-><init>()V

    return-object p1
.end method

.method public mixed(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/MixedState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/MixedState;-><init>()V

    return-object p1
.end method

.method public refRole(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/AttPoolRefState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/AttPoolRefState;-><init>()V

    return-object p1
.end method

.method public simpleType(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader$StateFactory;->vocabulary:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDVocabulary;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDVocabulary;->createTopLevelReaderState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1
.end method

.method public tag(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/TagState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/TagState;-><init>()V

    return-object p1
.end method

.method public tagInline(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/InlineTagState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/InlineTagState;-><init>()V

    return-object p1
.end method
