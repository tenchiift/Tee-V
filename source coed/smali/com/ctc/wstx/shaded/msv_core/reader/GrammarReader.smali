###### Class com.ctc.wstx.shaded.msv_core.reader.GrammarReader (com.ctc.wstx.shaded.msv_core.reader.GrammarReader)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;
.super Lorg/xml/sax/helpers/XMLFilterImpl;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;


# static fields
.field public static final ERR_BAD_ATTRIBUTE_VALUE:Ljava/lang/String; = "GrammarReader.BadAttributeValue"

.field public static final ERR_BAD_TYPE:Ljava/lang/String; = "GrammarReader.BadType"

.field public static final ERR_CHARACTERS:Ljava/lang/String; = "GrammarReader.Characters"

.field public static final ERR_CONFLICTING_ATTRIBUTES:Ljava/lang/String; = "GrammarReader.ConflictingAttribute"

.field public static final ERR_DATATYPE_ALREADY_DEFINED:Ljava/lang/String; = "GrammarReader.DataTypeAlreadyDefined"

.field public static final ERR_DISALLOWED_ATTRIBUTE:Ljava/lang/String; = "GrammarReader.DisallowedAttribute"

.field public static final ERR_FRAGMENT_IDENTIFIER:Ljava/lang/String; = "GrammarReader.FragmentIdentifier"

.field public static final ERR_ILLEGAL_FINAL_VALUE:Ljava/lang/String; = "GrammarReader.IllegalFinalValue"

.field public static final ERR_MALPLACED_ELEMENT:Ljava/lang/String; = "GrammarReader.MalplacedElement"

.field public static final ERR_MISSING_ATTRIBUTE:Ljava/lang/String; = "GrammarReader.MissingAttribute"

.field public static final ERR_MISSING_ATTRIBUTE_2:Ljava/lang/String; = "GrammarReader.MissingAttribute.2"

.field public static final ERR_MISSING_CHILD_EXPRESSION:Ljava/lang/String; = "GrammarReader.Abstract.MissingChildExpression"

.field public static final ERR_MISSING_CHILD_TYPE:Ljava/lang/String; = "GrammarReader.Abstract.MissingChildType"

.field public static final ERR_MISSING_TOPLEVEL:Ljava/lang/String; = "GrammarReader.Abstract.MissingTopLevel"

.field public static final ERR_MORE_THAN_ONE_CHILD_EXPRESSION:Ljava/lang/String; = "GrammarReader.Abstract.MoreThanOneChildExpression"

.field public static final ERR_MORE_THAN_ONE_CHILD_TYPE:Ljava/lang/String; = "GrammarReader.Abstract.MoreThanOneChildType"

.field public static final ERR_RECURSIVE_DATATYPE:Ljava/lang/String; = "GrammarReader.RecursiveDatatypeDefinition"

.field public static final ERR_RECURSIVE_INCLUDE:Ljava/lang/String; = "GrammarReader.RecursiveInclude"

.field public static final ERR_RUNAWAY_EXPRESSION:Ljava/lang/String; = "GrammarReader.Abstract.RunAwayExpression"

.field public static final ERR_UNDEFINED_DATATYPE:Ljava/lang/String; = "GrammarReader.UndefinedDataType"

.field public static final WRN_DEPRECATED_TYPENAME:Ljava/lang/String; = "GrammarReader.Warning.DeprecatedTypeName"

.field public static final WRN_MAYBE_WRONG_NAMESPACE:Ljava/lang/String; = "GrammarReader.Warning.MaybeWrongNamespace"

.field public static final basePrefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;


# instance fields
.field private final backPatchJobs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackPatch;",
            ">;"
        }
    .end annotation
.end field

.field public final backwardReference:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;

.field public final controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

.field private final declaredLocations:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Lorg/xml/sax/Locator;",
            ">;"
        }
    .end annotation
.end field

.field private final delayedBackPatchJobs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackPatch;",
            ">;"
        }
    .end annotation
.end field

.field private locator:Lorg/xml/sax/Locator;

.field public final parserFactory:Ljavax/xml/parsers/SAXParserFactory;

.field private pendingIncludes:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;

.field public final pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

.field public prefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$1;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$1;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->basePrefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V
    .registers 6

    invoke-direct {p0}, Lorg/xml/sax/helpers/XMLFilterImpl;-><init>()V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->basePrefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->prefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->backwardReference:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->declaredLocations:Ljava/util/Map;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->backPatchJobs:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->delayedBackPatchJobs:Ljava/util/Vector;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parserFactory:Ljavax/xml/parsers/SAXParserFactory;

    if-eqz p2, :cond_3d

    invoke-virtual {p2}, Ljavax/xml/parsers/SAXParserFactory;->isNamespaceAware()Z

    move-result p1

    if-eqz p1, :cond_35

    goto :goto_3d

    :cond_35
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "parser factory must be namespace-aware"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3d
    :goto_3d
    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    const/4 p1, 0x0

    invoke-virtual {p0, p4, p1, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pushState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V

    return-void
.end method

.method public static createParserFactory()Ljavax/xml/parsers/SAXParserFactory;
    .registers 2

    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljavax/xml/parsers/SAXParserFactory;->setNamespaceAware(Z)V

    return-object v0
.end method

.method public static inputSourceFromLSInput(Lorg/w3c/dom/ls/LSInput;)Ljavax/xml/transform/Source;
    .registers 4

    instance-of v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/DOMLSInput;

    if-eqz v0, :cond_11

    move-object v0, p0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/DOMLSInput;

    new-instance v1, Ljavax/xml/transform/dom/DOMSource;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/DOMLSInput;->getElement()Lorg/w3c/dom/Element;

    move-result-object v0

    invoke-direct {v1, v0}, Ljavax/xml/transform/dom/DOMSource;-><init>(Lorg/w3c/dom/Node;)V

    goto :goto_54

    :cond_11
    new-instance v0, Lorg/xml/sax/InputSource;

    invoke-direct {v0}, Lorg/xml/sax/InputSource;-><init>()V

    invoke-interface {p0}, Lorg/w3c/dom/ls/LSInput;->getCharacterStream()Ljava/io/Reader;

    move-result-object v1

    if-eqz v1, :cond_23

    invoke-interface {p0}, Lorg/w3c/dom/ls/LSInput;->getCharacterStream()Ljava/io/Reader;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/xml/sax/InputSource;->setCharacterStream(Ljava/io/Reader;)V

    :cond_23
    invoke-interface {p0}, Lorg/w3c/dom/ls/LSInput;->getByteStream()Ljava/io/InputStream;

    move-result-object v1

    if-eqz v1, :cond_30

    invoke-interface {p0}, Lorg/w3c/dom/ls/LSInput;->getByteStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/xml/sax/InputSource;->setByteStream(Ljava/io/InputStream;)V

    :cond_30
    invoke-interface {p0}, Lorg/w3c/dom/ls/LSInput;->getStringData()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_42

    new-instance v1, Ljava/io/StringReader;

    invoke-interface {p0}, Lorg/w3c/dom/ls/LSInput;->getStringData()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/xml/sax/InputSource;->setCharacterStream(Ljava/io/Reader;)V

    :cond_42
    invoke-interface {p0}, Lorg/w3c/dom/ls/LSInput;->getPublicId()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4f

    invoke-interface {p0}, Lorg/w3c/dom/ls/LSInput;->getPublicId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/xml/sax/InputSource;->setPublicId(Ljava/lang/String;)V

    :cond_4f
    new-instance v1, Ljavax/xml/transform/sax/SAXSource;

    invoke-direct {v1, v0}, Ljavax/xml/transform/sax/SAXSource;-><init>(Lorg/xml/sax/InputSource;)V

    :goto_54
    invoke-interface {p0}, Lorg/w3c/dom/ls/LSInput;->getSystemId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_61

    invoke-interface {p0}, Lorg/w3c/dom/ls/LSInput;->getSystemId()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljavax/xml/transform/Source;->setSystemId(Ljava/lang/String;)V

    :cond_61
    return-object v1
.end method

.method private popInclusionContext()V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pendingIncludes:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;->prefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->prefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;->locator:Lorg/xml/sax/Locator;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->setLocator(Lorg/xml/sax/Locator;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pendingIncludes:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;->previousContext:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pendingIncludes:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;

    return-void
.end method

.method private prepareLocation([Lorg/xml/sax/Locator;)[Lorg/xml/sax/Locator;
    .registers 7

    const/4 v0, 0x0

    if-eqz p1, :cond_28

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_5
    array-length v3, p1

    if-ge v1, v3, :cond_11

    aget-object v3, p1, v1

    if-eqz v3, :cond_e

    add-int/lit8 v2, v2, 0x1

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_11
    array-length v1, p1

    if-ne v1, v2, :cond_15

    return-object p1

    :cond_15
    new-array v1, v2, [Lorg/xml/sax/Locator;

    const/4 v2, 0x0

    :goto_18
    array-length v3, p1

    if-ge v0, v3, :cond_27

    aget-object v3, p1, v0

    if-eqz v3, :cond_24

    add-int/lit8 v4, v2, 0x1

    aput-object v3, v1, v2

    move v2, v4

    :cond_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_18

    :cond_27
    return-object v1

    :cond_28
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object p1

    if-eqz p1, :cond_38

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Lorg/xml/sax/Locator;

    aput-object p1, v1, v0

    return-object v1

    :cond_38
    new-array p1, v0, [Lorg/xml/sax/Locator;

    return-object p1
.end method

.method private pushInclusionContext()V
    .registers 7

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->prefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v3

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v1

    invoke-interface {v1}, Lorg/xml/sax/Locator;->getSystemId()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pendingIncludes:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;Lorg/xml/sax/Locator;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;)V

    iput-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pendingIncludes:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->basePrefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    iput-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->prefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->setLocator(Lorg/xml/sax/Locator;)V

    return-void
.end method

.method private final runBackPatchJob(Ljava/util/Vector;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector<",
            "Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackPatch;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackPatch;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackPatch;->getOwnerState()Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->getLocation()Lorg/xml/sax/Locator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->setLocator(Lorg/xml/sax/Locator;)V

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackPatch;->patch()V

    goto :goto_4

    :cond_1f
    return-void
.end method


# virtual methods
.method public final _parse(Ljava/lang/Object;Lorg/xml/sax/Locator;)V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parserFactory:Ljavax/xml/parsers/SAXParserFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParserFactory;->newSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParser;->getXMLReader()Lorg/xml/sax/XMLReader;

    move-result-object v0

    invoke-interface {v0, p0}, Lorg/xml/sax/XMLReader;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-interface {v0, v1}, Lorg/xml/sax/XMLReader;->setErrorHandler(Lorg/xml/sax/ErrorHandler;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-interface {v0, v1}, Lorg/xml/sax/XMLReader;->setEntityResolver(Lorg/xml/sax/EntityResolver;)V

    instance-of v1, p1, Lorg/xml/sax/InputSource;

    if-eqz v1, :cond_2a

    move-object v1, p1

    check-cast v1, Lorg/xml/sax/InputSource;

    invoke-interface {v0, v1}, Lorg/xml/sax/XMLReader;->parse(Lorg/xml/sax/InputSource;)V

    goto :goto_2a

    :catch_22
    move-exception p1

    goto :goto_34

    :catch_24
    move-exception p1

    goto :goto_3a

    :catch_26
    move-exception p1

    goto :goto_40

    :catch_28
    move-exception p1

    goto :goto_46

    :cond_2a
    :goto_2a
    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_4b

    check-cast p1, Ljava/lang/String;

    invoke-interface {v0, p1}, Lorg/xml/sax/XMLReader;->parse(Ljava/lang/String;)V
    :try_end_33
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_0 .. :try_end_33} :catch_28
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_33} :catch_26
    .catch Lorg/xml/sax/SAXParseException; {:try_start_0 .. :try_end_33} :catch_24
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_33} :catch_22

    return-void

    :goto_34
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error(Lorg/xml/sax/SAXException;Lorg/xml/sax/Locator;)V

    goto :goto_4b

    :goto_3a
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error(Lorg/xml/sax/SAXParseException;)V

    goto :goto_4b

    :goto_40
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error(Ljava/io/IOException;Lorg/xml/sax/Locator;)V

    goto :goto_4b

    :goto_46
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error(Ljavax/xml/parsers/ParserConfigurationException;Lorg/xml/sax/Locator;)V

    :cond_4b
    :goto_4b
    return-void
.end method

.method public final addBackPatchJob(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackPatch;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->backPatchJobs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final addBackPatchJob(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->delayedBackPatchJobs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final combineURI(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final combineURL(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/util/Uri;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public abstract createExpressionChildState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
.end method

.method public detectUndefinedOnes(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Ljava/lang/String;)V
    .registers 8

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->isDefined()Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->backwardReference:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;->getReferer(Ljava/lang/Object;)[Lorg/xml/sax/Locator;

    move-result-object v1

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    invoke-virtual {p0, v1, p2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    goto :goto_4

    :cond_2c
    return-void
.end method

.method public endPrefixMapping(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->prefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;->previous:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->prefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    invoke-super {p0, p1}, Lorg/xml/sax/helpers/XMLFilterImpl;->endPrefixMapping(Ljava/lang/String;)V

    return-void
.end method

.method public getBackwardCompatibleType(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 5

    const-string v0, "uriReference"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;

    goto :goto_64

    :cond_b
    const-string v0, "number"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NumberType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NumberType;

    goto :goto_64

    :cond_16
    const-string v0, "timeDuration"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DurationType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DurationType;

    goto :goto_64

    :cond_21
    const-string v0, "CDATA"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NormalizedStringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NormalizedStringType;

    goto :goto_64

    :cond_2c
    const-string v0, "year"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GYearType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GYearType;

    goto :goto_64

    :cond_37
    const-string v0, "yearMonth"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GYearMonthType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GYearMonthType;

    goto :goto_64

    :cond_42
    const-string v0, "month"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GMonthType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GMonthType;

    goto :goto_64

    :cond_4d
    const-string v0, "monthDay"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GMonthDayType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GMonthDayType;

    goto :goto_64

    :cond_58
    const-string v0, "day"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_63

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GDayType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GDayType;

    goto :goto_64

    :cond_63
    const/4 v0, 0x0

    :goto_64
    if-eqz v0, :cond_6f

    const-string v1, "GrammarReader.Warning.DeprecatedTypeName"

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->displayName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportWarning(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_6f
    return-object v0
.end method

.method public getBaseUri()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getCurrentState()Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->getBaseURI()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getCurrentState()Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 2

    invoke-super {p0}, Lorg/xml/sax/helpers/XMLFilterImpl;->getContentHandler()Lorg/xml/sax/ContentHandler;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/State;

    return-object v0
.end method

.method public getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->declaredLocations:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/xml/sax/Locator;

    return-object p1
.end method

.method public getLocator()Lorg/xml/sax/Locator;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->locator:Lorg/xml/sax/Locator;

    return-object v0
.end method

.method public abstract getResultAsGrammar()Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
.end method

.method public interceptExpression(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 3

    return-object p2
.end method

.method public abstract isGrammarElement(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Z
.end method

.method public isNotation(Ljava/lang/String;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public isUnparsedEntity(Ljava/lang/String;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public iterateInscopeNamespaces()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;)V

    return-object v0
.end method

.method public abstract localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
.end method

.method public final onID(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)V
    .registers 3

    return-void
.end method

.method public final parse(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->_parse(Ljava/lang/Object;Lorg/xml/sax/Locator;)V

    return-void
.end method

.method public parse(Ljavax/xml/transform/Source;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/transform/TransformerConfigurationException;,
            Ljavax/xml/transform/TransformerException;
        }
    .end annotation

    invoke-static {p1}, Ljavax/xml/transform/sax/SAXSource;->sourceToInputSource(Ljavax/xml/transform/Source;)Lorg/xml/sax/InputSource;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parse(Lorg/xml/sax/InputSource;)V

    return-void

    :cond_a
    new-instance v0, Lorg/xml/sax/helpers/LocatorImpl;

    invoke-direct {v0}, Lorg/xml/sax/helpers/LocatorImpl;-><init>()V

    invoke-interface {p1}, Ljavax/xml/transform/Source;->getSystemId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/xml/sax/helpers/LocatorImpl;->setSystemId(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->setLocator(Lorg/xml/sax/Locator;)V

    invoke-static {}, Ljavax/xml/transform/TransformerFactory;->newInstance()Ljavax/xml/transform/TransformerFactory;

    move-result-object v0

    new-instance v1, Ljavax/xml/transform/sax/SAXResult;

    invoke-direct {v1, p0}, Ljavax/xml/transform/sax/SAXResult;-><init>(Lorg/xml/sax/ContentHandler;)V

    invoke-virtual {v0}, Ljavax/xml/transform/TransformerFactory;->newTransformer()Ljavax/xml/transform/Transformer;

    move-result-object v0

    invoke-virtual {v0, p1, v1}, Ljavax/xml/transform/Transformer;->transform(Ljavax/xml/transform/Source;Ljavax/xml/transform/Result;)V

    return-void
.end method

.method public final parse(Lorg/xml/sax/InputSource;)V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->_parse(Ljava/lang/Object;Lorg/xml/sax/Locator;)V

    return-void
.end method

.method public popState()V
    .registers 2

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getCurrentState()Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object v0

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->parentState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    if-eqz v0, :cond_c

    invoke-super {p0, v0}, Lorg/xml/sax/helpers/XMLFilterImpl;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    return-void

    :cond_c
    new-instance v0, Lorg/xml/sax/helpers/DefaultHandler;

    invoke-direct {v0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    invoke-super {p0, v0}, Lorg/xml/sax/helpers/XMLFilterImpl;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    return-void
.end method

.method public pushState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V
    .registers 4

    invoke-super {p0, p1}, Lorg/xml/sax/helpers/XMLFilterImpl;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    invoke-virtual {p1, p0, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->init(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V

    return-void
.end method

.method public final reportError(Ljava/lang/Exception;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    invoke-virtual {p0, p2, v0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;[Ljava/lang/Object;Ljava/lang/Exception;[Lorg/xml/sax/Locator;)V

    return-void
.end method

.method public final reportError(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p3, v0, v1

    const/4 p3, 0x0

    invoke-virtual {p0, p2, v0, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;[Ljava/lang/Object;Ljava/lang/Exception;[Lorg/xml/sax/Locator;)V

    return-void
.end method

.method public final reportError(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;[Ljava/lang/Object;Ljava/lang/Exception;[Lorg/xml/sax/Locator;)V

    return-void
.end method

.method public final reportError(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, v0, p2, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;[Ljava/lang/Object;Ljava/lang/Exception;[Lorg/xml/sax/Locator;)V

    return-void
.end method

.method public final reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x1

    aput-object p3, v0, p2

    const/4 p2, 0x0

    invoke-virtual {p0, p1, v0, p2, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;[Ljava/lang/Object;Ljava/lang/Exception;[Lorg/xml/sax/Locator;)V

    return-void
.end method

.method public final reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 7

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x1

    aput-object p3, v0, p2

    const/4 p2, 0x2

    aput-object p4, v0, p2

    const/4 p2, 0x0

    invoke-virtual {p0, p1, v0, p2, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;[Ljava/lang/Object;Ljava/lang/Exception;[Lorg/xml/sax/Locator;)V

    return-void
.end method

.method public final reportError(Ljava/lang/String;[Ljava/lang/Object;Ljava/lang/Exception;[Lorg/xml/sax/Locator;)V
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-direct {p0, p4}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->prepareLocation([Lorg/xml/sax/Locator;)[Lorg/xml/sax/Locator;

    move-result-object p4

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p4, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error([Lorg/xml/sax/Locator;Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public final reportError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0, p2, p3, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;[Ljava/lang/Object;Ljava/lang/Exception;[Lorg/xml/sax/Locator;)V

    return-void
.end method

.method public final reportWarning(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportWarning(Ljava/lang/String;[Ljava/lang/Object;[Lorg/xml/sax/Locator;)V

    return-void
.end method

.method public final reportWarning(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportWarning(Ljava/lang/String;[Ljava/lang/Object;[Lorg/xml/sax/Locator;)V

    return-void
.end method

.method public final reportWarning(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x1

    aput-object p3, v0, p2

    const/4 p2, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportWarning(Ljava/lang/String;[Ljava/lang/Object;[Lorg/xml/sax/Locator;)V

    return-void
.end method

.method public final reportWarning(Ljava/lang/String;[Ljava/lang/Object;[Lorg/xml/sax/Locator;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-direct {p0, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->prepareLocation([Lorg/xml/sax/Locator;)[Lorg/xml/sax/Locator;

    move-result-object p3

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p3, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->warning([Lorg/xml/sax/Locator;Ljava/lang/String;)V

    return-void
.end method

.method public final resolveLocation(Lcom/ctc/wstx/shaded/msv_core/reader/State;Ljava/lang/String;)Lorg/xml/sax/InputSource;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/reader/AbortException;
        }
    .end annotation

    :try_start_0
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->getBaseURI()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->combineURI(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    const/4 v0, 0x0

    invoke-virtual {p2, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;

    move-result-object p2

    if-nez p2, :cond_1b

    new-instance p2, Lorg/xml/sax/InputSource;

    invoke-direct {p2, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/lang/String;)V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_16} :catch_19
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_16} :catch_17

    return-object p2

    :catch_17
    move-exception p1

    goto :goto_1c

    :catch_19
    move-exception p1

    goto :goto_26

    :cond_1b
    return-object p2

    :goto_1c
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error(Lorg/xml/sax/SAXException;Lorg/xml/sax/Locator;)V

    goto :goto_2f

    :goto_26
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error(Ljava/io/IOException;Lorg/xml/sax/Locator;)V

    :goto_2f
    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/reader/AbortException;->theInstance:Lcom/ctc/wstx/shaded/msv_core/reader/AbortException;

    throw p1
.end method

.method public resolveNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->prefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;->resolve(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final runBackPatchJob()V
    .registers 3

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->backPatchJobs:Ljava/util/Vector;

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->runBackPatchJob(Ljava/util/Vector;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->delayedBackPatchJobs:Ljava/util/Vector;

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->runBackPatchJob(Ljava/util/Vector;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->setLocator(Lorg/xml/sax/Locator;)V

    return-void
.end method

.method public setDeclaredLocationOf(Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->declaredLocations:Ljava/util/Map;

    new-instance v1, Lorg/xml/sax/helpers/LocatorImpl;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/xml/sax/helpers/LocatorImpl;-><init>(Lorg/xml/sax/Locator;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setDocumentLocator(Lorg/xml/sax/Locator;)V
    .registers 2

    invoke-super {p0, p1}, Lorg/xml/sax/helpers/XMLFilterImpl;->setDocumentLocator(Lorg/xml/sax/Locator;)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->setLocator(Lorg/xml/sax/Locator;)V

    return-void
.end method

.method public setLocator(Lorg/xml/sax/Locator;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->locator:Lorg/xml/sax/Locator;

    return-void
.end method

.method public splitQName(Ljava/lang/String;)[Ljava/lang/String;
    .registers 5

    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_19

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->prefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    const-string v1, ""

    invoke-interface {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;->resolve(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_13

    goto :goto_14

    :cond_13
    move-object v1, v0

    :goto_14
    filled-new-array {v1, p1, p1}, [Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_19
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->prefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;->resolve(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_28

    const/4 p1, 0x0

    return-object p1

    :cond_28
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v0, p1}, [Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public startPrefixMapping(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;

    invoke-direct {v0, p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->prefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    invoke-super {p0, p1, p2}, Lorg/xml/sax/helpers/XMLFilterImpl;->startPrefixMapping(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public switchSource(Lcom/ctc/wstx/shaded/msv_core/reader/State;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/reader/AbortException;
        }
    .end annotation

    const/16 v0, 0x23

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_10

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->resolveLocation(Lcom/ctc/wstx/shaded/msv_core/reader/State;Ljava/lang/String;)Lorg/xml/sax/InputSource;

    move-result-object p1

    invoke-virtual {p0, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->switchSource(Lorg/xml/sax/InputSource;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V

    return-void

    :cond_10
    const-string p1, "GrammarReader.FragmentIdentifier"

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/reader/AbortException;->theInstance:Lcom/ctc/wstx/shaded/msv_core/reader/AbortException;

    throw p1
.end method

.method public switchSource(Ljavax/xml/transform/Source;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V
    .registers 8

    const-string v0, "transform error"

    invoke-interface {p1}, Ljavax/xml/transform/Source;->getSystemId()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pendingIncludes:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;

    :goto_8
    if-eqz v2, :cond_37

    iget-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;->systemId:Ljava/lang/String;

    if-eqz v3, :cond_34

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_34

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pendingIncludes:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;

    const-string p2, ""

    :goto_18
    const-string v0, " > "

    if-eq p1, v2, :cond_2a

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;->systemId:Ljava/lang/String;

    invoke-static {v3, v4, v0, p2}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;->previousContext:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;

    goto :goto_18

    :cond_2a
    invoke-static {v1, v0, p2, v1}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "GrammarReader.RecursiveInclude"

    invoke-virtual {p0, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_34
    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;->previousContext:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;

    goto :goto_8

    :cond_37
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pushInclusionContext()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getCurrentState()Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object v1

    const/4 v2, 0x0

    :try_start_3f
    invoke-virtual {p0, p2, v2, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pushState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V
    :try_end_42
    .catchall {:try_start_3f .. :try_end_42} :catchall_46

    :try_start_42
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parse(Ljavax/xml/transform/Source;)V
    :try_end_45
    .catch Ljavax/xml/transform/TransformerConfigurationException; {:try_start_42 .. :try_end_45} :catch_4f
    .catch Ljavax/xml/transform/TransformerException; {:try_start_42 .. :try_end_45} :catch_48
    .catchall {:try_start_42 .. :try_end_45} :catchall_46

    goto :goto_55

    :catchall_46
    move-exception p1

    goto :goto_5c

    :catch_48
    move-exception p1

    :try_start_49
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {p2, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_55

    :catch_4f
    move-exception p1

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {p2, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error(Ljava/lang/String;Ljava/lang/Exception;)V
    :try_end_55
    .catchall {:try_start_49 .. :try_end_55} :catchall_46

    :goto_55
    invoke-super {p0, v1}, Lorg/xml/sax/helpers/XMLFilterImpl;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->popInclusionContext()V

    return-void

    :goto_5c
    invoke-super {p0, v1}, Lorg/xml/sax/helpers/XMLFilterImpl;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->popInclusionContext()V

    throw p1
.end method

.method public switchSource(Lorg/xml/sax/InputSource;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V
    .registers 4

    new-instance v0, Ljavax/xml/transform/sax/SAXSource;

    invoke-direct {v0, p1}, Ljavax/xml/transform/sax/SAXSource;-><init>(Lorg/xml/sax/InputSource;)V

    invoke-virtual {p0, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->switchSource(Ljavax/xml/transform/Source;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.GrammarReader.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.GrammarReader$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;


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
.method public resolve(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, "xml"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    const-string p1, "http://www.w3.org/XML/1998/namespace"

    return-object p1

    :cond_b
    const/4 p1, 0x0

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.GrammarReader.AnonymousClass2 (com.ctc.wstx.shaded.msv_core.reader.GrammarReader$2)
.class Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field private resolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->prefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2;->proceed(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;)Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2;->resolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    return-void
.end method

.method private proceed(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;)Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;
    .registers 5

    :goto_0
    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;

    if-nez v0, :cond_5

    return-object p1

    :cond_5
    move-object v0, p1

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;->prefix:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->resolveNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;->uri:Ljava/lang/String;

    if-ne v1, v2, :cond_15

    return-object p1

    :cond_15
    iget-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;->previous:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    goto :goto_0
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2;->resolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    instance-of v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;

    return v0
.end method

.method public next()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2;->resolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;->previous:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2;->proceed(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;)Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2;->resolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2$1;

    invoke-direct {v1, p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;)V

    return-object v1
.end method

.method public remove()V
    .registers 2

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.GrammarReader.AnonymousClass2.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.GrammarReader$2$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Map$Entry;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Map$Entry<",
        "Ljava/lang/Object;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2;

.field final synthetic val$cpr:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2$1;->this$1:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2$1;->val$cpr:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getKey()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2$1;->val$cpr:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;->prefix:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$2$1;->val$cpr:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;->uri:Ljava/lang/String;

    return-object v0
.end method

.method public setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.GrammarReader.BackPatch (com.ctc.wstx.shaded.msv_core.reader.GrammarReader$BackPatch)
.class public interface abstract Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackPatch;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "BackPatch"
.end annotation


# virtual methods
.method public abstract getOwnerState()Lcom/ctc/wstx/shaded/msv_core/reader/State;
.end method

.method public abstract patch()V
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.GrammarReader.BackwardReferenceMap (com.ctc.wstx.shaded.msv_core.reader.GrammarReader$BackwardReferenceMap)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "BackwardReferenceMap"
.end annotation


# instance fields
.field private final impl:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;->impl:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public getReferer(Ljava/lang/Object;)[Lorg/xml/sax/Locator;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;->impl:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;->impl:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Lorg/xml/sax/Locator;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    return-object v0

    :cond_1a
    const/4 p1, 0x0

    return-object p1
.end method

.method public memorizeLink(Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;->impl:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;->impl:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    goto :goto_1c

    :cond_11
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;->impl:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, v0

    :goto_1c
    new-instance v0, Lorg/xml/sax/helpers/LocatorImpl;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackwardReferenceMap;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/xml/sax/helpers/LocatorImpl;-><init>(Lorg/xml/sax/Locator;)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.GrammarReader.ChainPrefixResolver (com.ctc.wstx.shaded.msv_core.reader.GrammarReader$ChainPrefixResolver)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ChainPrefixResolver"
.end annotation


# instance fields
.field public final prefix:Ljava/lang/String;

.field public final previous:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

.field public final uri:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;->prefix:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;->uri:Ljava/lang/String;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->prefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;->previous:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    return-void
.end method


# virtual methods
.method public resolve(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;->prefix:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;->uri:Ljava/lang/String;

    return-object p1

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$ChainPrefixResolver;->previous:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;->resolve(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.GrammarReader.InclusionContext (com.ctc.wstx.shaded.msv_core.reader.GrammarReader$InclusionContext)
.class Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "InclusionContext"
.end annotation


# instance fields
.field final locator:Lorg/xml/sax/Locator;

.field final prefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

.field final previousContext:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;

.field final systemId:Ljava/lang/String;

.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;Lorg/xml/sax/Locator;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;)V
    .registers 6

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;->prefixResolver:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;->locator:Lorg/xml/sax/Locator;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;->systemId:Ljava/lang/String;

    iput-object p5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;->previousContext:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$InclusionContext;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.GrammarReader.PrefixResolver (com.ctc.wstx.shaded.msv_core.reader.GrammarReader$PrefixResolver)
.class public interface abstract Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$PrefixResolver;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "PrefixResolver"
.end annotation


# virtual methods
.method public abstract resolve(Ljava/lang/String;)Ljava/lang/String;
.end method
