###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RELAXNGReader (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RELAXNGReader)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;


# static fields
.field public static final ERR_BAD_DATA_VALUE:Ljava/lang/String; = "RELAXNGReader.BadDataValue"

.field public static final ERR_BAD_FACET:Ljava/lang/String; = "RELAXNGReader.BadFacet"

.field public static final ERR_INCONSISTENT_COMBINE:Ljava/lang/String; = "RELAXNGReader.InconsistentCombine"

.field public static final ERR_INCONSISTENT_KEY_TYPE:Ljava/lang/String; = "RELAXNGReader.InconsistentKeyType"

.field public static final ERR_INFOSET_URI_ATTRIBUTE:Ljava/lang/String; = "RELAXNGReader.InfosetUriAttribute"

.field public static final ERR_INVALID_PARAMETERS:Ljava/lang/String; = "RELAXNGReader.InvalidParameters"

.field public static final ERR_MULTIPLE_EXCEPT:Ljava/lang/String; = "RELAXNGReader.MultipleExcept"

.field public static final ERR_NAKED_INFINITE_ATTRIBUTE_NAMECLASS:Ljava/lang/String; = "RELAXNGReader.NakedInfiniteAttributeNameClass"

.field public static final ERR_NOT_ABSOLUTE_URI:Ljava/lang/String; = "RELAXNGReader.NotAbsoluteURI"

.field public static final ERR_REDEFINING_UNDEFINED:Ljava/lang/String; = "RELAXNGReader.RedefiningUndefined"

.field public static final ERR_UNDEFINED_DATATYPE_1:Ljava/lang/String; = "RELAXNGReader.UndefinedDataType1"

.field public static final ERR_UNDEFINED_KEY:Ljava/lang/String; = "RELAXNGReader.UndefinedKey"

.field public static final ERR_UNKNOWN_DATATYPE_VOCABULARY_1:Ljava/lang/String; = "RELAXNGReader.UnknownDatatypeVocabulary1"

.field public static final ERR_XMLNS_ATTRIBUTE:Ljava/lang/String; = "RELAXNGReader.XmlnsAttribute"

.field public static final RELAXNGNamespace:Ljava/lang/String; = "http://relaxng.org/ns/structure/1.0"

.field protected static relaxNGSchema4Schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;


# instance fields
.field protected currentNamedPattern:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;

.field private datatypeLib:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

.field protected datatypeLibURI:Ljava/lang/String;

.field private datatypeLibraryFactory:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;

.field protected directRefernce:Z

.field private final dtLibStack:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

.field private final dtLibURIStack:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

.field private final refExpParseInfos:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;",
            "Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;",
            ">;"
        }
    .end annotation
.end field

.field protected final restrictionChecker:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)V
    .registers 3

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->createParserFactory()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)V
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;-><init>()V

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;-><init>()V

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    .registers 11

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/reader/trex/RootState;

    invoke-direct {v5}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/RootState;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v3, p4

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->refExpParseInfos:Ljava/util/Map;

    const/4 p1, 0x0

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->currentNamedPattern:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;

    const/4 p1, 0x1

    iput-boolean p1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->directRefernce:Z

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DefaultDatatypeLibraryFactory;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DefaultDatatypeLibraryFactory;-><init>()V

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLibraryFactory:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-direct {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;)V

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->restrictionChecker:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string p1, ""

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->resolveDataTypeLibrary(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    move-result-object p2

    iput-object p2, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLib:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLibURI:Ljava/lang/String;

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;-><init>()V

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->dtLibStack:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;-><init>()V

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->dtLibURIStack:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    return-void
.end method

.method private checkRunawayExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;Ljava/util/Stack;Ljava/util/Set;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;",
            "Ljava/util/Stack<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;",
            ">;",
            "Ljava/util/Set<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$AbortException;
        }
    .end annotation

    invoke-interface {p3, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-virtual {p2, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getRefExpParseInfo(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;

    move-result-object v0

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->directRefs:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_94

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    invoke-virtual {p2, v1}, Ljava/util/AbstractList;->lastIndexOf(Ljava/lang/Object;)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_90

    new-instance p1, Ljava/util/Vector;

    invoke-direct {p1}, Ljava/util/Vector;-><init>()V

    const-string p3, ""

    :goto_2e
    invoke-virtual {p2}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    const-string v3, " > "

    if-ge v2, v0, :cond_65

    invoke-virtual {p2, v2}, Ljava/util/AbstractList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iget-object v4, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    if-nez v4, :cond_41

    goto :goto_62

    :cond_41
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_4b

    invoke-virtual {p3, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    :cond_4b
    invoke-static {p3}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-object v3, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v0

    if-nez v0, :cond_5f

    goto :goto_62

    :cond_5f
    invoke-virtual {p1, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    :goto_62
    add-int/lit8 v2, v2, 0x1

    goto :goto_2e

    :cond_65
    invoke-static {p3, v3}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result p3

    new-array p3, p3, [Lorg/xml/sax/Locator;

    invoke-virtual {p1, p3}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/xml/sax/Locator;

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p2, p3, v0

    const-string p2, "GrammarReader.Abstract.RunAwayExpression"

    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$AbortException;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$AbortException;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$1;)V

    throw p1

    :cond_90
    invoke-direct {p0, v1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->checkRunawayExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;Ljava/util/Stack;Ljava/util/Set;)V

    goto :goto_14

    :cond_94
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getRefExpParseInfo(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;

    move-result-object p1

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->indirectRefs:Ljava/util/Vector;

    invoke-virtual {p1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    invoke-direct {p0, v1, v0, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->checkRunawayExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;Ljava/util/Stack;Ljava/util/Set;)V

    goto :goto_a3

    :cond_b3
    invoke-virtual {p2}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    return-void
.end method

.method public static getRELAXNGSchema4Schema()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;
    .registers 3

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->relaxNGSchema4Schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    if-nez v0, :cond_24

    :try_start_4
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/RELAXNGFactoryImpl;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/RELAXNGFactoryImpl;-><init>()V

    const-class v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    const-string v2, "relaxng.rng"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->compileSchema(Ljava/io/InputStream;)Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->relaxNGSchema4Schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_17} :catch_18

    goto :goto_24

    :catch_18
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "unable to load schema-for-schema for RELAX NG"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_24
    :goto_24
    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->relaxNGSchema4Schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    return-object v0
.end method

.method public static parse(Ljava/lang/String;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    invoke-direct {v0, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parse(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Lorg/xml/sax/InputSource;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    invoke-direct {v0, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parse(Lorg/xml/sax/InputSource;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public createExpressionChildState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 5

    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "text"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;->text(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_13
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "data"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;->data(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_26
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "value"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;->value(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_39
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "list"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4c

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;->list(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_4c
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "externalRef"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5f

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;->externalRef(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_5f
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "parentRef"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_72

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;->parentRef(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_72
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->createExpressionChildState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1
.end method

.method public createNameClassChildState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 5

    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "name"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;->nsName(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_11
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "anyName"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;->nsAnyName(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_22
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "nsName"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;->nsNsName(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_33
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "choice"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;->nsChoice(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_44
    const/4 p1, 0x0

    return-object p1
.end method

.method public endDocument()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-super {p0}, Lorg/xml/sax/helpers/XMLFilterImpl;->endDocument()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->dtLibStack:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLib:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->dtLibURIStack:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLibURI:Ljava/lang/String;

    return-void
.end method

.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->dtLibStack:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLib:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->dtLibURIStack:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLibURI:Ljava/lang/String;

    return-void
.end method

.method public getCurrentDatatypeLibrary()Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLib:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLibURI:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->resolveDataTypeLibrary(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLib:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    if-eqz v0, :cond_f

    goto :goto_15

    :cond_f
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0}, Ljava/lang/Error;-><init>()V

    throw v0

    :cond_15
    :goto_15
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLib:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    return-object v0
.end method

.method public getDatatypeLibraryFactory()Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLibraryFactory:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;

    return-object v0
.end method

.method public getGrammar()Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    return-object v0
.end method

.method public getRefExpParseInfo(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->refExpParseInfos:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;

    if-nez v0, :cond_14

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->refExpParseInfos:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_14
    return-object v0
.end method

.method public getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;

    return-object v0
.end method

.method public isGrammarElement(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Z
    .registers 4

    const-string v0, "http://relaxng.org/ns/structure/1.0"

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    const-string v0, "http://relaxng.org/ns/structure/0.9"

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    goto :goto_17

    :cond_15
    const/4 p1, 0x0

    return p1

    :cond_17
    :goto_17
    const/4 p1, 0x1

    return p1
.end method

.method public localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    :try_start_0
    const-string v0, "com.ctc.wstx.shaded.msv_core.reader.trex.ng.Messages"

    invoke-static {v0}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;)Ljava/util/ResourceBundle;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_f

    invoke-static {p1, p2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catch_f
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public resolveDataType(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;
    .registers 4

    :try_start_0
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getCurrentDatatypeLibrary()Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;->createDatatype(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object p1
    :try_end_8
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p1

    :catch_9
    move-exception v0

    const-string v1, "RELAXNGReader.UndefinedDataType1"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    return-object p1
.end method

.method public resolveDataTypeLibrary(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLibraryFactory:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;->createDatatypeLibrary(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    move-result-object v0

    if-eqz v0, :cond_9

    return-object v0

    :cond_9
    const-string v0, "TREXGrammarReader.UnknownDataTypeVocabulary"

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    goto :goto_19

    :catchall_f
    move-exception v0

    const-string v1, "RELAXNGReader.UnknownDatatypeVocabulary1"

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_19
    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/ErrorDatatypeLibrary;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/ErrorDatatypeLibrary;

    return-object p1
.end method

.method public resolveNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->targetNamespace:Ljava/lang/String;

    return-object p1

    :cond_b
    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->resolveNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setDatatypeLibraryFactory(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLibraryFactory:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibraryFactory;

    return-void
.end method

.method public startDocument()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->dtLibStack:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLib:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->push(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->dtLibURIStack:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLibURI:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->push(Ljava/lang/Object;)V

    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->resolveDataTypeLibrary(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLib:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLibURI:Ljava/lang/String;

    invoke-super {p0}, Lorg/xml/sax/helpers/XMLFilterImpl;->startDocument()V

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->dtLibStack:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLib:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->push(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->dtLibURIStack:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLibURI:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->push(Ljava/lang/Object;)V

    const-string v0, "datatypeLibrary"

    invoke-interface {p4, v0}, Lorg/xml/sax/Attributes;->getIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_3e

    invoke-interface {p4, v0}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLibURI:Ljava/lang/String;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLib:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/util/Util;->isAbsoluteURI(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2d

    const-string v0, "RELAXNGReader.NotAbsoluteURI"

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLibURI:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2d
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLibURI:Ljava/lang/String;

    const/16 v1, 0x23

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_3e

    const-string v0, "GrammarReader.FragmentIdentifier"

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLibURI:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_3e
    invoke-super {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    return-void
.end method

.method public wrapUp()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    new-instance v1, Ljava/util/Stack;

    invoke-direct {v1}, Ljava/util/Stack;-><init>()V

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-direct {p0, v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->checkRunawayExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;Ljava/util/Stack;Ljava/util/Set;)V
    :try_end_f
    .catch Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$AbortException; {:try_start_0 .. :try_end_f} :catch_10

    goto :goto_11

    :catch_10
    nop

    :goto_11
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->hadError()Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;Z)V

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    :cond_24
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->hadError()Z

    move-result v0

    if-nez v0, :cond_31

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->restrictionChecker:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->check()V

    :cond_31
    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RELAXNGReader.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RELAXNGReader$1)
.class synthetic Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RELAXNGReader.AbortException (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RELAXNGReader$AbortException)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$AbortException;
.super Ljava/lang/Exception;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AbortException"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$AbortException;-><init>()V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RELAXNGReader.RefExpParseInfo (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RELAXNGReader$RefExpParseInfo)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RefExpParseInfo"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;
    }
.end annotation


# static fields
.field public static final notBeingRedefined:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;

.field public static final originalFound:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;

.field public static final originalNotFoundYet:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;


# instance fields
.field public combineMethod:Ljava/lang/String;

.field public final directRefs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;",
            ">;"
        }
    .end annotation
.end field

.field public haveHead:Z

.field public final indirectRefs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;",
            ">;"
        }
    .end annotation
.end field

.field public redefinition:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->notBeingRedefined:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->originalNotFoundYet:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->originalFound:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->haveHead:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->combineMethod:Ljava/lang/String;

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->notBeingRedefined:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->redefinition:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->directRefs:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->indirectRefs:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public set(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;)V
    .registers 3

    iget-boolean v0, p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->haveHead:Z

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->haveHead:Z

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->combineMethod:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->combineMethod:Ljava/lang/String;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->redefinition:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->redefinition:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RELAXNGReader.RefExpParseInfo.RedefinitionStatus (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RELAXNGReader$RefExpParseInfo$RedefinitionStatus)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RedefinitionStatus"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RELAXNGReader.StateFactory (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RELAXNGReader$StateFactory)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StateFactory"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;-><init>()V

    return-void
.end method


# virtual methods
.method public attribute(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/AttributeState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/AttributeState;-><init>()V

    return-object p1
.end method

.method public data(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DataState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DataState;-><init>()V

    return-object p1
.end method

.method public dataExcept(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/ChoiceState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/ChoiceState;-><init>()V

    return-object p1
.end method

.method public dataParam(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DataParamState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DataParamState;-><init>()V

    return-object p1
.end method

.method public define(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DefineState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DefineState;-><init>()V

    return-object p1
.end method

.method public divInGrammar(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/DivInGrammarState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/DivInGrammarState;-><init>()V

    return-object p1
.end method

.method public element(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/ElementState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/ElementState;-><init>()V

    return-object p1
.end method

.method public externalRef(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/IncludePatternState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/IncludePatternState;-><init>()V

    return-object p1
.end method

.method public final getDatatypeLibrary(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public grammar(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/GrammarState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/GrammarState;-><init>()V

    return-object p1
.end method

.method public includeGrammar(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/IncludeMergeState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/IncludeMergeState;-><init>()V

    return-object p1
.end method

.method public list(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/ListState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/ListState;-><init>()V

    return-object p1
.end method

.method public nsAnyName(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/NGNameState$AnyNameState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/NGNameState$AnyNameState;-><init>()V

    return-object p1
.end method

.method public nsExcept(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassChoiceState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassChoiceState;-><init>()V

    return-object p1
.end method

.method public nsNsName(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/NGNameState$NsNameState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/NGNameState$NsNameState;-><init>()V

    return-object p1
.end method

.method public parentRef(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RefState;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RefState;-><init>(Z)V

    return-object p1
.end method

.method public redefine(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DefineState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/DefineState;-><init>()V

    return-object p1
.end method

.method public redefineStart(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/StartState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/StartState;-><init>()V

    return-object p1
.end method

.method public ref(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RefState;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RefState;-><init>(Z)V

    return-object p1
.end method

.method public start(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/StartState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/StartState;-><init>()V

    return-object p1
.end method

.method public text(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/TerminalState;

    sget-object p2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->anyString:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/TerminalState;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-object p1
.end method

.method public value(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/ValueState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/ValueState;-><init>()V

    return-object p1
.end method
