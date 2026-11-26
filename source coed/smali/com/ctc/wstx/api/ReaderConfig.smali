###### Class com.ctc.wstx.api.ReaderConfig (com.ctc.wstx.api.ReaderConfig)
.class public final Lcom/ctc/wstx/api/ReaderConfig;
.super Lcom/ctc/wstx/api/CommonConfig;

# interfaces
.implements Lcom/ctc/wstx/cfg/InputConfigFlags;


# static fields
.field static final DEFAULT_FLAGS_FULL:I = 0x2d5e1d

.field static final DEFAULT_FLAGS_J2ME:I = 0x2d5e1d

.field public static final DEFAULT_MAX_ATTRIBUTES_PER_ELEMENT:I = 0x3e8

.field public static final DEFAULT_MAX_ATTRIBUTE_LENGTH:I = 0x80000

.field public static final DEFAULT_MAX_DTD_DEPTH:I = 0x1f4

.field public static final DEFAULT_MAX_ELEMENT_DEPTH:I = 0x3e8

.field public static final DEFAULT_MAX_ENTITY_COUNT:I = 0x186a0

.field public static final DEFAULT_MAX_ENTITY_DEPTH:I = 0x1f4

.field static final DEFAULT_SHORTEST_TEXT_SEGMENT:I = 0x40

.field static final DTD_CACHE_SIZE_J2ME:I = 0x5

.field static final DTD_CACHE_SIZE_J2SE:I = 0xc

.field static final MIN_INPUT_BUFFER_LENGTH:I = 0x8

.field static final PROP_ALLOW_SURROGATE_PAIR_ENTITIES:I = 0x46

.field static final PROP_ALLOW_XML11_ESCAPED_CHARS_IN_XML10:I = 0x2f

.field static final PROP_AUTO_CLOSE_INPUT:I = 0x19

.field static final PROP_BASE_URL:I = 0x39

.field static final PROP_CACHE_DTDS:I = 0x2a

.field static final PROP_CACHE_DTDS_BY_PUBLIC_ID:I = 0x2b

.field static final PROP_COALESCE_TEXT:I = 0x1

.field static final PROP_CUSTOM_INTERNAL_ENTITIES:I = 0x35

.field static final PROP_DTD_OVERRIDE:I = 0x1b

.field static final PROP_DTD_RESOLVER:I = 0x36

.field static final PROP_ENTITY_RESOLVER:I = 0x37

.field public static final PROP_EVENT_ALLOCATOR:I = 0x7

.field static final PROP_INPUT_BUFFER_LENGTH:I = 0x32

.field static final PROP_INPUT_PARSING_MODE:I = 0x3a

.field static final PROP_INTERN_NAMES:I = 0x15

.field static final PROP_INTERN_NAMES_EXPLICIT:I = 0x1a

.field static final PROP_INTERN_NS_URIS:I = 0x14

.field static final PROP_INTERN_NS_URIS_EXPLICIT:I = 0x1b

.field static final PROP_JAXP_SECURE_PROCESSING:I = 0x1e

.field static final PROP_LAZY_PARSING:I = 0x2c

.field static final PROP_MAX_ATTRIBUTES_PER_ELEMENT:I = 0x3c

.field static final PROP_MAX_ATTRIBUTE_SIZE:I = 0x41

.field static final PROP_MAX_CHARACTERS:I = 0x40

.field static final PROP_MAX_CHILDREN_PER_ELEMENT:I = 0x3d

.field static final PROP_MAX_DTD_DEPTH:I = 0x45

.field static final PROP_MAX_ELEMENT_COUNT:I = 0x3e

.field static final PROP_MAX_ELEMENT_DEPTH:I = 0x3f

.field static final PROP_MAX_ENTITY_COUNT:I = 0x43

.field static final PROP_MAX_ENTITY_DEPTH:I = 0x44

.field static final PROP_MAX_TEXT_LENGTH:I = 0x42

.field static final PROP_MIN_TEXT_SEGMENT:I = 0x34

.field static final PROP_NAMESPACE_AWARE:I = 0x2

.field static final PROP_NORMALIZE_LFS:I = 0x28

.field static final PROP_PRESERVE_LOCATION:I = 0x18

.field static final PROP_REPLACE_ENTITY_REFS:I = 0x3

.field static final PROP_REPORT_CDATA:I = 0x16

.field static final PROP_REPORT_PROLOG_WS:I = 0x17

.field static final PROP_SUPPORT_DTD:I = 0x6

.field static final PROP_SUPPORT_DTDPP:I = 0x2d

.field static final PROP_SUPPORT_EXTERNAL_ENTITIES:I = 0x4

.field static final PROP_SUPPORT_XMLID:I = 0x1a

.field static final PROP_TREAT_CHAR_REFS_AS_ENTS:I = 0x2e

.field static final PROP_UNDECLARED_ENTITY_RESOLVER:I = 0x38

.field static final PROP_VALIDATE_AGAINST_DTD:I = 0x5

.field static final PROP_WARNING_REPORTER:I = 0x8

.field static final PROP_XML_RESOLVER:I = 0x9

.field private static final SPEC_PROC_COUNT:I = 0x4

.field private static final SP_IX_CUSTOM_ENTITIES:I = 0x0

.field private static final SP_IX_DTD_EVENT_LISTENER:I = 0x2

.field private static final SP_IX_DTD_OVERRIDE:I = 0x3

.field private static final SP_IX_UNDECL_ENT_RESOLVER:I = 0x1

.field static final mRecyclerRef:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/ref/SoftReference<",
            "Lcom/ctc/wstx/io/BufferRecycler;",
            ">;>;"
        }
    .end annotation
.end field

.field static final sProperties:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected mAllowSurrogatePairEntities:Z

.field protected mBaseURL:Ljava/net/URL;

.field protected mConfigFlagMods:I

.field protected mConfigFlags:I

.field mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

.field mDtdResolver:Ljavax/xml/stream/XMLResolver;

.field mEntityResolver:Ljavax/xml/stream/XMLResolver;

.field protected mInputBufferLen:I

.field protected final mIsJ2MESubset:Z

.field protected mMaxAttributeSize:I

.field protected mMaxAttributesPerElement:I

.field protected mMaxCharacters:J

.field protected mMaxChildrenPerElement:I

.field protected mMaxDtdDepth:I

.field protected mMaxElementCount:J

.field protected mMaxElementDepth:I

.field protected mMaxEntityCount:J

.field protected mMaxEntityDepth:I

.field protected mMaxTextLength:I

.field protected mMinTextSegmentLen:I

.field protected mParsingMode:Lcom/ctc/wstx/api/WstxInputProperties$ParsingMode;

.field mReporter:Ljavax/xml/stream/XMLReporter;

.field mSpecialProperties:[Ljava/lang/Object;

.field protected final mSymbols:Lcom/ctc/wstx/util/SymbolTable;

.field protected mXml11:Z


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Lcom/ctc/wstx/api/ReaderConfig;->sProperties:Ljava/util/HashMap;

    const-string v2, "javax.xml.stream.isNamespaceAware"

    const/4 v3, 0x2

    const/4 v4, 0x1

    const-string v5, "javax.xml.stream.isCoalescing"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "javax.xml.stream.isSupportingExternalEntities"

    const/4 v3, 0x4

    const/4 v4, 0x3

    const-string v5, "javax.xml.stream.isReplacingEntityReferences"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "javax.xml.stream.supportDTD"

    const/4 v3, 0x6

    const/4 v4, 0x5

    const-string v5, "javax.xml.stream.isValidating"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "javax.xml.stream.reporter"

    const/16 v3, 0x8

    const/4 v4, 0x7

    const-string v5, "javax.xml.stream.allocator"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "org.codehaus.stax2.internNames"

    const/16 v3, 0x15

    const/16 v4, 0x9

    const-string v5, "javax.xml.stream.resolver"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "http://java.sun.com/xml/stream/properties/report-cdata-event"

    const/16 v3, 0x16

    const/16 v4, 0x14

    const-string v5, "org.codehaus.stax2.internNsUris"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "org.codehaus.stax2.preserveLocation"

    const/16 v3, 0x18

    const/16 v4, 0x17

    const-string v5, "org.codehaus.stax2.reportPrologWhitespace"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "org.codehaus.stax2.supportXmlId"

    const/16 v3, 0x1a

    const/16 v4, 0x19

    const-string v5, "org.codehaus.stax2.closeInputSource"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "http://javax.xml.XMLConstants/feature/secure-processing"

    const/16 v3, 0x1e

    const/16 v4, 0x1b

    const-string v5, "org.codehaus.stax2.propDtdOverride"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "com.ctc.wstx.cacheDTDsByPublicId"

    const/16 v3, 0x2b

    const/16 v4, 0x2a

    const-string v5, "com.ctc.wstx.cacheDTDs"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "com.ctc.wstx.treatCharRefsAsEnts"

    const/16 v3, 0x2e

    const/16 v4, 0x2c

    const-string v5, "com.ctc.wstx.lazyParsing"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "com.ctc.wstx.normalizeLFs"

    const/16 v3, 0x28

    const/16 v4, 0x2f

    const-string v5, "com.ctc.wstx.allowXml11EscapedCharsInXml10"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "com.ctc.wstx.minTextSegment"

    const/16 v3, 0x34

    const/16 v4, 0x32

    const-string v5, "com.ctc.wstx.inputBufferLength"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "com.ctc.wstx.maxAttributeSize"

    const/16 v3, 0x41

    const/16 v4, 0x3c

    const-string v5, "com.ctc.wstx.maxAttributesPerElement"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "com.ctc.wstx.maxTextLength"

    const/16 v3, 0x42

    const/16 v4, 0x3d

    const-string v5, "com.ctc.wstx.maxChildrenPerElement"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "com.ctc.wstx.maxElementDepth"

    const/16 v3, 0x3f

    const/16 v4, 0x3e

    const-string v5, "com.ctc.wstx.maxElementCount"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v2, "com.ctc.wstx.maxEntityCount"

    const/16 v3, 0x43

    const/16 v4, 0x44

    const-string v5, "com.ctc.wstx.maxEntityDepth"

    invoke-static {v4, v0, v5, v3, v2}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const/16 v2, 0x45

    const-string v3, "com.ctc.wstx.maxCharacters"

    const-string v4, "com.ctc.wstx.maxDtdDepth"

    invoke-static {v2, v0, v4, v1, v3}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "com.ctc.wstx.dtdResolver"

    const/16 v2, 0x36

    const/16 v3, 0x35

    const-string v4, "com.ctc.wstx.customInternalEntities"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "com.ctc.wstx.undeclaredEntityResolver"

    const/16 v2, 0x38

    const/16 v3, 0x37

    const-string v4, "com.ctc.wstx.entityResolver"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, "com.ctc.wstx.allowSurrogatePairEntities"

    const/16 v2, 0x46

    const/16 v3, 0x39

    const-string v4, "com.ctc.wstx.baseURL"

    invoke-static {v3, v0, v4, v2, v1}, Landroidx/appcompat/widget/x;->f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V

    const/16 v1, 0x3a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "com.ctc.wstx.fragmentMode"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/ctc/wstx/api/ReaderConfig;->mRecyclerRef:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>(Lcom/ctc/wstx/api/ReaderConfig;ZLcom/ctc/wstx/util/SymbolTable;IIII)V
    .registers 12

    invoke-direct {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;-><init>(Lcom/ctc/wstx/api/CommonConfig;)V

    const/16 v0, 0x3e8

    iput v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxAttributesPerElement:I

    const/high16 v1, 0x80000

    iput v1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxAttributeSize:I

    const v1, 0x7fffffff

    iput v1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxChildrenPerElement:I

    iput v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxElementDepth:I

    const-wide v2, 0x7fffffffffffffffL

    iput-wide v2, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxElementCount:J

    iput-wide v2, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxCharacters:J

    iput v1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxTextLength:I

    const/16 v0, 0x1f4

    iput v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxEntityDepth:I

    const-wide/32 v1, 0x186a0

    iput-wide v1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxEntityCount:J

    iput v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxDtdDepth:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mAllowSurrogatePairEntities:Z

    sget-object v1, Lcom/ctc/wstx/api/WstxInputProperties;->PARSING_MODE_DOCUMENT:Lcom/ctc/wstx/api/WstxInputProperties$ParsingMode;

    iput-object v1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mParsingMode:Lcom/ctc/wstx/api/WstxInputProperties$ParsingMode;

    iput-boolean v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mXml11:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mDtdResolver:Ljavax/xml/stream/XMLResolver;

    iput-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mEntityResolver:Ljavax/xml/stream/XMLResolver;

    iput-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mSpecialProperties:[Ljava/lang/Object;

    iput-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    iput-boolean p2, p0, Lcom/ctc/wstx/api/ReaderConfig;->mIsJ2MESubset:Z

    iput-object p3, p0, Lcom/ctc/wstx/api/ReaderConfig;->mSymbols:Lcom/ctc/wstx/util/SymbolTable;

    iput p4, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlags:I

    iput p5, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlagMods:I

    iput p6, p0, Lcom/ctc/wstx/api/ReaderConfig;->mInputBufferLen:I

    iput p7, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMinTextSegmentLen:I

    if-eqz p1, :cond_70

    iget p2, p1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxAttributesPerElement:I

    iput p2, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxAttributesPerElement:I

    iget p2, p1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxAttributeSize:I

    iput p2, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxAttributeSize:I

    iget p2, p1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxChildrenPerElement:I

    iput p2, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxChildrenPerElement:I

    iget-wide p2, p1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxElementCount:J

    iput-wide p2, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxElementCount:J

    iget p2, p1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxElementDepth:I

    iput p2, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxElementDepth:I

    iget-wide p2, p1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxCharacters:J

    iput-wide p2, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxCharacters:J

    iget p2, p1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxTextLength:I

    iput p2, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxTextLength:I

    iget p2, p1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxEntityDepth:I

    iput p2, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxEntityDepth:I

    iget-wide p2, p1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxEntityCount:J

    iput-wide p2, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxEntityCount:J

    iget p1, p1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxDtdDepth:I

    iput p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxDtdDepth:I

    :cond_70
    sget-object p1, Lcom/ctc/wstx/api/ReaderConfig;->mRecyclerRef:Ljava/lang/ThreadLocal;

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/ref/SoftReference;

    if-eqz p1, :cond_82

    invoke-virtual {p1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/io/BufferRecycler;

    iput-object p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    :cond_82
    return-void
.end method

.method private final _getSpecialProperty(I)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mSpecialProperties:[Ljava/lang/Object;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return-object p1

    :cond_6
    aget-object p1, v0, p1

    return-object p1
.end method

.method private final _setSpecialProperty(ILjava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mSpecialProperties:[Ljava/lang/Object;

    if-nez v0, :cond_9

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    iput-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mSpecialProperties:[Ljava/lang/Object;

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mSpecialProperties:[Ljava/lang/Object;

    aput-object p2, v0, p1

    return-void
.end method

.method public static createFullDefaults()Lcom/ctc/wstx/api/ReaderConfig;
    .registers 8

    new-instance v0, Lcom/ctc/wstx/api/ReaderConfig;

    const/16 v6, 0xfa0

    const/16 v7, 0x40

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const v4, 0x2d5e1d

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v7}, Lcom/ctc/wstx/api/ReaderConfig;-><init>(Lcom/ctc/wstx/api/ReaderConfig;ZLcom/ctc/wstx/util/SymbolTable;IIII)V

    return-object v0
.end method

.method public static createJ2MEDefaults()Lcom/ctc/wstx/api/ReaderConfig;
    .registers 8

    new-instance v0, Lcom/ctc/wstx/api/ReaderConfig;

    const/16 v6, 0x7d0

    const/16 v7, 0x40

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const v4, 0x2d5e1d

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v7}, Lcom/ctc/wstx/api/ReaderConfig;-><init>(Lcom/ctc/wstx/api/ReaderConfig;ZLcom/ctc/wstx/util/SymbolTable;IIII)V

    return-object v0
.end method

.method private createRecycler()Lcom/ctc/wstx/io/BufferRecycler;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/io/BufferRecycler;

    invoke-direct {v0}, Lcom/ctc/wstx/io/BufferRecycler;-><init>()V

    sget-object v1, Lcom/ctc/wstx/api/ReaderConfig;->mRecyclerRef:Ljava/lang/ThreadLocal;

    new-instance v2, Ljava/lang/ref/SoftReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static bridge synthetic getImplName()Ljava/lang/String;
    .registers 1

    invoke-static {}, Lcom/ctc/wstx/api/CommonConfig;->getImplName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static bridge synthetic getImplVersion()Ljava/lang/String;
    .registers 1

    invoke-static {}, Lcom/ctc/wstx/api/CommonConfig;->getImplVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private setConfigFlag(IZ)V
    .registers 4

    if-eqz p2, :cond_8

    iget p2, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlags:I

    or-int/2addr p2, p1

    iput p2, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlags:I

    goto :goto_e

    :cond_8
    iget p2, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlags:I

    not-int v0, p1

    and-int/2addr p2, v0

    iput p2, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlags:I

    :goto_e
    iget p2, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlagMods:I

    or-int/2addr p1, p2

    iput p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlagMods:I

    return-void
.end method


# virtual methods
.method public _hasConfigFlag(I)Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlags:I

    and-int/2addr p1, v0

    if-eqz p1, :cond_7

    const/4 p1, 0x1

    return p1

    :cond_7
    const/4 p1, 0x0

    return p1
.end method

.method public _hasExplicitConfigFlag(I)Z
    .registers 3

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    if-eqz v0, :cond_d

    iget v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlagMods:I

    and-int/2addr p1, v0

    if-eqz p1, :cond_d

    const/4 p1, 0x1

    return p1

    :cond_d
    const/4 p1, 0x0

    return p1
.end method

.method public allocFullBBuffer(I)[B
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    if-eqz v0, :cond_b

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/io/BufferRecycler;->getFullBBuffer(I)[B

    move-result-object v0

    if-eqz v0, :cond_b

    return-object v0

    :cond_b
    new-array p1, p1, [B

    return-object p1
.end method

.method public allocFullCBuffer(I)[C
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    if-eqz v0, :cond_b

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/io/BufferRecycler;->getFullCBuffer(I)[C

    move-result-object v0

    if-eqz v0, :cond_b

    return-object v0

    :cond_b
    new-array p1, p1, [C

    return-object p1
.end method

.method public allocMediumCBuffer(I)[C
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    if-eqz v0, :cond_b

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/io/BufferRecycler;->getMediumCBuffer(I)[C

    move-result-object v0

    if-eqz v0, :cond_b

    return-object v0

    :cond_b
    new-array p1, p1, [C

    return-object p1
.end method

.method public allocSmallCBuffer(I)[C
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    if-eqz v0, :cond_b

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/io/BufferRecycler;->getSmallCBuffer(I)[C

    move-result-object v0

    if-eqz v0, :cond_b

    return-object v0

    :cond_b
    new-array p1, p1, [C

    return-object p1
.end method

.method public allowsSurrogatePairEntities()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mAllowSurrogatePairEntities:Z

    return v0
.end method

.method public clearConfigFlag(I)V
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlags:I

    not-int v1, p1

    and-int/2addr v0, v1

    iput v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlags:I

    iget v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlagMods:I

    or-int/2addr p1, v0

    iput p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlagMods:I

    return-void
.end method

.method public configureForConvenience()V
    .registers 3

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doCoalesceText(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doReplaceEntityRefs(Z)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/api/ReaderConfig;->doReportCData(Z)V

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/api/ReaderConfig;->doReportPrologWhitespace(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doPreserveLocation(Z)V

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/api/ReaderConfig;->doParseLazily(Z)V

    return-void
.end method

.method public configureForLowMemUsage()V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doCoalesceText(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doPreserveLocation(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doCacheDTDs(Z)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/api/ReaderConfig;->doParseLazily(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doXmlIdUniqChecks(Z)V

    const/16 v0, 0x40

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->setShortestReportedTextSegment(I)V

    const/16 v0, 0x200

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->setInputBufferLength(I)V

    return-void
.end method

.method public configureForRoundTripping()V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doCoalesceText(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doReplaceEntityRefs(Z)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/api/ReaderConfig;->doReportCData(Z)V

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/api/ReaderConfig;->doReportPrologWhitespace(Z)V

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/api/ReaderConfig;->doTreatCharRefsAsEnts(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doNormalizeLFs(Z)V

    const v0, 0x7fffffff

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->setShortestReportedTextSegment(I)V

    return-void
.end method

.method public configureForSpeed()V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doCoalesceText(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doPreserveLocation(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doReportPrologWhitespace(Z)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/api/ReaderConfig;->doInternNsURIs(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doXmlIdUniqChecks(Z)V

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/api/ReaderConfig;->doCacheDTDs(Z)V

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/api/ReaderConfig;->doParseLazily(Z)V

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->setShortestReportedTextSegment(I)V

    const/16 v0, 0x1f40

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->setInputBufferLength(I)V

    return-void
.end method

.method public configureForXmlConformance()V
    .registers 2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doSupportNamespaces(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doSupportDTDs(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doSupportExternalEntities(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doReplaceEntityRefs(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doXmlIdTyping(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->doXmlIdUniqChecks(Z)V

    return-void
.end method

.method public createNonShared(Lcom/ctc/wstx/util/SymbolTable;)Lcom/ctc/wstx/api/ReaderConfig;
    .registers 10

    new-instance v0, Lcom/ctc/wstx/api/ReaderConfig;

    iget-boolean v2, p0, Lcom/ctc/wstx/api/ReaderConfig;->mIsJ2MESubset:Z

    iget v4, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlags:I

    iget v5, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlagMods:I

    iget v6, p0, Lcom/ctc/wstx/api/ReaderConfig;->mInputBufferLen:I

    iget v7, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMinTextSegmentLen:I

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v0 .. v7}, Lcom/ctc/wstx/api/ReaderConfig;-><init>(Lcom/ctc/wstx/api/ReaderConfig;ZLcom/ctc/wstx/util/SymbolTable;IIII)V

    iget-object p1, v1, Lcom/ctc/wstx/api/ReaderConfig;->mReporter:Ljavax/xml/stream/XMLReporter;

    iput-object p1, v0, Lcom/ctc/wstx/api/ReaderConfig;->mReporter:Ljavax/xml/stream/XMLReporter;

    iget-object p1, v1, Lcom/ctc/wstx/api/ReaderConfig;->mDtdResolver:Ljavax/xml/stream/XMLResolver;

    iput-object p1, v0, Lcom/ctc/wstx/api/ReaderConfig;->mDtdResolver:Ljavax/xml/stream/XMLResolver;

    iget-object p1, v1, Lcom/ctc/wstx/api/ReaderConfig;->mEntityResolver:Ljavax/xml/stream/XMLResolver;

    iput-object p1, v0, Lcom/ctc/wstx/api/ReaderConfig;->mEntityResolver:Ljavax/xml/stream/XMLResolver;

    iget-object p1, v1, Lcom/ctc/wstx/api/ReaderConfig;->mBaseURL:Ljava/net/URL;

    iput-object p1, v0, Lcom/ctc/wstx/api/ReaderConfig;->mBaseURL:Ljava/net/URL;

    iget-object p1, v1, Lcom/ctc/wstx/api/ReaderConfig;->mParsingMode:Lcom/ctc/wstx/api/WstxInputProperties$ParsingMode;

    iput-object p1, v0, Lcom/ctc/wstx/api/ReaderConfig;->mParsingMode:Lcom/ctc/wstx/api/WstxInputProperties$ParsingMode;

    iget p1, v1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxAttributesPerElement:I

    iput p1, v0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxAttributesPerElement:I

    iget p1, v1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxAttributeSize:I

    iput p1, v0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxAttributeSize:I

    iget p1, v1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxChildrenPerElement:I

    iput p1, v0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxChildrenPerElement:I

    iget-wide v2, v1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxElementCount:J

    iput-wide v2, v0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxElementCount:J

    iget-wide v2, v1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxCharacters:J

    iput-wide v2, v0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxCharacters:J

    iget p1, v1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxTextLength:I

    iput p1, v0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxTextLength:I

    iget p1, v1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxElementDepth:I

    iput p1, v0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxElementDepth:I

    iget p1, v1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxEntityDepth:I

    iput p1, v0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxEntityDepth:I

    iget-wide v2, v1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxEntityCount:J

    iput-wide v2, v0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxEntityCount:J

    iget p1, v1, Lcom/ctc/wstx/api/ReaderConfig;->mMaxDtdDepth:I

    iput p1, v0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxDtdDepth:I

    iget-boolean p1, v1, Lcom/ctc/wstx/api/ReaderConfig;->mAllowSurrogatePairEntities:Z

    iput-boolean p1, v0, Lcom/ctc/wstx/api/ReaderConfig;->mAllowSurrogatePairEntities:Z

    iget-object p1, v1, Lcom/ctc/wstx/api/ReaderConfig;->mSpecialProperties:[Ljava/lang/Object;

    if-eqz p1, :cond_5e

    array-length v2, p1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1, v4, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v3, v0, Lcom/ctc/wstx/api/ReaderConfig;->mSpecialProperties:[Ljava/lang/Object;

    :cond_5e
    return-object v0
.end method

.method public doAllowSurrogatePairEntities(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mAllowSurrogatePairEntities:Z

    return-void
.end method

.method public doAllowXml11EscapedCharsInXml10(Z)V
    .registers 3

    const/high16 v0, 0x1000000

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doAutoCloseInput(Z)V
    .registers 3

    const/16 v0, 0x2000

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doCacheDTDs(Z)V
    .registers 3

    const/high16 v0, 0x10000

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doCacheDTDsByPublicId(Z)V
    .registers 3

    const/high16 v0, 0x20000

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doCoalesceText(Z)V
    .registers 3

    const/4 v0, 0x2

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doInternNames(Z)V
    .registers 3

    const/16 v0, 0x400

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doInternNsURIs(Z)V
    .registers 3

    const/16 v0, 0x800

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doNormalizeLFs(Z)V
    .registers 3

    const/16 v0, 0x4000

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doParseLazily(Z)V
    .registers 3

    const/high16 v0, 0x40000

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doPreserveLocation(Z)V
    .registers 3

    const/16 v0, 0x1000

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doProcessSecurely(Z)V
    .registers 3

    const/high16 v0, 0x2000000

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    if-eqz p1, :cond_b

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doSupportExternalEntities(Z)V

    :cond_b
    return-void
.end method

.method public doReplaceEntityRefs(Z)V
    .registers 3

    const/4 v0, 0x4

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doReportCData(Z)V
    .registers 3

    const/16 v0, 0x200

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doReportPrologWhitespace(Z)V
    .registers 3

    const/16 v0, 0x100

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doSupportDTDPP(Z)V
    .registers 3

    const/high16 v0, 0x80000

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doSupportDTDs(Z)V
    .registers 3

    const/16 v0, 0x10

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doSupportExternalEntities(Z)V
    .registers 3

    const/16 v0, 0x8

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doSupportNamespaces(Z)V
    .registers 3

    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doTreatCharRefsAsEnts(Z)V
    .registers 3

    const/high16 v0, 0x800000

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doValidateWithDTD(Z)V
    .registers 3

    const/16 v0, 0x20

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doXmlIdTyping(Z)V
    .registers 3

    const/high16 v0, 0x200000

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doXmlIdUniqChecks(Z)V
    .registers 3

    const/high16 v0, 0x400000

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public bridge synthetic doesSupportXml11()Z
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/api/CommonConfig;->doesSupportXml11()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic doesSupportXmlId()Z
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/api/CommonConfig;->doesSupportXmlId()Z

    move-result v0

    return v0
.end method

.method public enableXml11(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mXml11:Z

    return-void
.end method

.method public findCustomInternalEntity(Ljava/lang/String;)Lcom/ctc/wstx/ent/EntityDecl;
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_getSpecialProperty(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    if-nez v0, :cond_b

    const/4 p1, 0x0

    return-object p1

    :cond_b
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/ent/EntityDecl;

    return-object p1
.end method

.method public findPropertyId(Ljava/lang/String;)I
    .registers 3

    sget-object v0, Lcom/ctc/wstx/api/ReaderConfig;->sProperties:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-nez p1, :cond_c

    const/4 p1, -0x1

    return p1

    :cond_c
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public freeFullBBuffer([B)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    if-nez v0, :cond_a

    invoke-direct {p0}, Lcom/ctc/wstx/api/ReaderConfig;->createRecycler()Lcom/ctc/wstx/io/BufferRecycler;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/io/BufferRecycler;->returnFullBBuffer([B)V

    return-void
.end method

.method public freeFullCBuffer([C)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    if-nez v0, :cond_a

    invoke-direct {p0}, Lcom/ctc/wstx/api/ReaderConfig;->createRecycler()Lcom/ctc/wstx/io/BufferRecycler;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/io/BufferRecycler;->returnFullCBuffer([C)V

    return-void
.end method

.method public freeMediumCBuffer([C)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    if-nez v0, :cond_a

    invoke-direct {p0}, Lcom/ctc/wstx/api/ReaderConfig;->createRecycler()Lcom/ctc/wstx/io/BufferRecycler;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/io/BufferRecycler;->returnMediumCBuffer([C)V

    return-void
.end method

.method public freeSmallCBuffer([C)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    if-nez v0, :cond_a

    invoke-direct {p0}, Lcom/ctc/wstx/api/ReaderConfig;->createRecycler()Lcom/ctc/wstx/io/BufferRecycler;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/io/BufferRecycler;->returnSmallCBuffer([C)V

    return-void
.end method

.method public getBaseURL()Ljava/net/URL;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mBaseURL:Ljava/net/URL;

    return-object v0
.end method

.method public getConfigFlags()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlags:I

    return v0
.end method

.method public getCustomInternalEntities()Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_getSpecialProperty(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    if-nez v0, :cond_c

    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    return-object v0

    :cond_c
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v1

    new-instance v2, Ljava/util/HashMap;

    shr-int/lit8 v3, v1, 0x2

    add-int/2addr v1, v3

    const v3, 0x3f4f5c29    # 0.81f

    invoke-direct {v2, v1, v3}, Ljava/util/HashMap;-><init>(IF)V

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/ent/EntityDecl;

    invoke-virtual {v2, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_23

    :cond_3f
    return-object v2
.end method

.method public getDTDEventListener()Lcom/ctc/wstx/dtd/DTDEventListener;
    .registers 2

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_getSpecialProperty(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/dtd/DTDEventListener;

    return-object v0
.end method

.method public getDTDOverride()Lorg/codehaus/stax2/validation/DTDValidationSchema;
    .registers 2

    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_getSpecialProperty(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/codehaus/stax2/validation/DTDValidationSchema;

    return-object v0
.end method

.method public getDtdCacheSize()I
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mIsJ2MESubset:Z

    if-eqz v0, :cond_6

    const/4 v0, 0x5

    return v0

    :cond_6
    const/16 v0, 0xc

    return v0
.end method

.method public getDtdResolver()Ljavax/xml/stream/XMLResolver;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mDtdResolver:Ljavax/xml/stream/XMLResolver;

    return-object v0
.end method

.method public getEntityResolver()Ljavax/xml/stream/XMLResolver;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mEntityResolver:Ljavax/xml/stream/XMLResolver;

    return-object v0
.end method

.method public getInputBufferLength()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mInputBufferLen:I

    return v0
.end method

.method public getInputParsingMode()Lcom/ctc/wstx/api/WstxInputProperties$ParsingMode;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mParsingMode:Lcom/ctc/wstx/api/WstxInputProperties$ParsingMode;

    return-object v0
.end method

.method public getMaxAttributeSize()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxAttributeSize:I

    return v0
.end method

.method public getMaxAttributesPerElement()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxAttributesPerElement:I

    return v0
.end method

.method public getMaxCharacters()J
    .registers 3

    iget-wide v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxCharacters:J

    return-wide v0
.end method

.method public getMaxChildrenPerElement()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxChildrenPerElement:I

    return v0
.end method

.method public getMaxDtdDepth()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxDtdDepth:I

    return v0
.end method

.method public getMaxElementCount()J
    .registers 3

    iget-wide v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxElementCount:J

    return-wide v0
.end method

.method public getMaxElementDepth()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxElementDepth:I

    return v0
.end method

.method public getMaxEntityCount()J
    .registers 3

    iget-wide v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxEntityCount:J

    return-wide v0
.end method

.method public getMaxEntityDepth()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxEntityDepth:I

    return v0
.end method

.method public getMaxTextLength()J
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxTextLength:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public getProperty(I)Ljava/lang/Object;
    .registers 5

    const/16 v0, 0x1e

    if-eq p1, v0, :cond_1c6

    const/16 v0, 0x28

    if-eq p1, v0, :cond_1ba

    const/16 v0, 0x32

    if-eq p1, v0, :cond_1b1

    const/16 v0, 0x2e

    if-eq p1, v0, :cond_1a5

    const/16 v0, 0x2f

    if-eq p1, v0, :cond_199

    packed-switch p1, :pswitch_data_1d2

    packed-switch p1, :pswitch_data_1e8

    packed-switch p1, :pswitch_data_1fc

    packed-switch p1, :pswitch_data_206

    packed-switch p1, :pswitch_data_218

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Internal error: no handler for property with internal id "

    const-string v2, "."

    invoke-static {p1, v1, v2}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_31
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->allowsSurrogatePairEntities()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_3a
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxDtdDepth()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_43
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxEntityDepth()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_4c
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxEntityCount()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    :pswitch_55
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxTextLength()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    :pswitch_5e
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxAttributeSize()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_67
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxCharacters()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    :pswitch_70
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxElementDepth()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_79
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxElementCount()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    :pswitch_82
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxChildrenPerElement()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_8b
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxAttributesPerElement()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_94
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getInputParsingMode()Lcom/ctc/wstx/api/WstxInputProperties$ParsingMode;

    move-result-object p1

    return-object p1

    :pswitch_99
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getBaseURL()Ljava/net/URL;

    move-result-object p1

    return-object p1

    :pswitch_9e
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getUndeclaredEntityResolver()Ljavax/xml/stream/XMLResolver;

    move-result-object p1

    return-object p1

    :pswitch_a3
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getEntityResolver()Ljavax/xml/stream/XMLResolver;

    move-result-object p1

    return-object p1

    :pswitch_a8
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getDtdResolver()Ljavax/xml/stream/XMLResolver;

    move-result-object p1

    return-object p1

    :pswitch_ad
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getCustomInternalEntities()Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_b2
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getShortestReportedTextSegment()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_bb
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willParseLazily()Z

    move-result p1

    if-eqz p1, :cond_c4

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_c4
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_c7
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willCacheDTDsByPublicId()Z

    move-result p1

    if-eqz p1, :cond_d0

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_d0
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_d3
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willCacheDTDs()Z

    move-result p1

    if-eqz p1, :cond_dc

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_dc
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_df
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getDTDOverride()Lorg/codehaus/stax2/validation/DTDValidationSchema;

    move-result-object p1

    return-object p1

    :pswitch_e4
    const/high16 p1, 0x200000

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result p1

    if-nez p1, :cond_ef

    const-string p1, "disable"

    return-object p1

    :cond_ef
    const/high16 p1, 0x400000

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result p1

    if-eqz p1, :cond_fa

    const-string p1, "xmlidFull"

    return-object p1

    :cond_fa
    const-string p1, "xmlidTyping"

    return-object p1

    :pswitch_fd
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willAutoCloseInput()Z

    move-result p1

    if-eqz p1, :cond_106

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_106
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_109
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willPreserveLocation()Z

    move-result p1

    if-eqz p1, :cond_112

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_112
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_115
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willReportPrologWhitespace()Z

    move-result p1

    if-eqz p1, :cond_11e

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_11e
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_121
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willReportCData()Z

    move-result p1

    if-eqz p1, :cond_12a

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_12a
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_12d
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willInternNames()Z

    move-result p1

    if-eqz p1, :cond_136

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_136
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_139
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willInternNsURIs()Z

    move-result p1

    if-eqz p1, :cond_142

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_142
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_145
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getXMLResolver()Ljavax/xml/stream/XMLResolver;

    move-result-object p1

    return-object p1

    :pswitch_14a
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getXMLReporter()Ljavax/xml/stream/XMLReporter;

    move-result-object p1

    return-object p1

    :pswitch_14f
    const/4 p1, 0x0

    return-object p1

    :pswitch_151
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willSupportDTDs()Z

    move-result p1

    if-eqz p1, :cond_15a

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_15a
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_15d
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willValidateWithDTD()Z

    move-result p1

    if-eqz p1, :cond_166

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_166
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_169
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willSupportExternalEntities()Z

    move-result p1

    if-eqz p1, :cond_172

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_172
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_175
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willReplaceEntityRefs()Z

    move-result p1

    if-eqz p1, :cond_17e

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_17e
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_181
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willSupportNamespaces()Z

    move-result p1

    if-eqz p1, :cond_18a

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_18a
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_18d
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willCoalesceText()Z

    move-result p1

    if-eqz p1, :cond_196

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_196
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :cond_199
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willAllowXml11EscapedCharsInXml10()Z

    move-result p1

    if-eqz p1, :cond_1a2

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_1a2
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :cond_1a5
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willTreatCharRefsAsEnts()Z

    move-result p1

    if-eqz p1, :cond_1ae

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_1ae
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :cond_1b1
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getInputBufferLength()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_1ba
    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willNormalizeLFs()Z

    move-result p1

    if-eqz p1, :cond_1c3

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_1c3
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :cond_1c6
    const/high16 p1, 0x2000000

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_1d2
    .packed-switch 0x1
        :pswitch_18d
        :pswitch_181
        :pswitch_175
        :pswitch_169
        :pswitch_15d
        :pswitch_151
        :pswitch_14f
        :pswitch_14a
        :pswitch_145
    .end packed-switch

    :pswitch_data_1e8
    .packed-switch 0x14
        :pswitch_139
        :pswitch_12d
        :pswitch_121
        :pswitch_115
        :pswitch_109
        :pswitch_fd
        :pswitch_e4
        :pswitch_df
    .end packed-switch

    :pswitch_data_1fc
    .packed-switch 0x2a
        :pswitch_d3
        :pswitch_c7
        :pswitch_bb
    .end packed-switch

    :pswitch_data_206
    .packed-switch 0x34
        :pswitch_b2
        :pswitch_ad
        :pswitch_a8
        :pswitch_a3
        :pswitch_9e
        :pswitch_99
        :pswitch_94
    .end packed-switch

    :pswitch_data_218
    .packed-switch 0x3c
        :pswitch_8b
        :pswitch_82
        :pswitch_79
        :pswitch_70
        :pswitch_67
        :pswitch_5e
        :pswitch_55
        :pswitch_4c
        :pswitch_43
        :pswitch_3a
        :pswitch_31
    .end packed-switch
.end method

.method public bridge synthetic getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    invoke-super {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getShortestReportedTextSegment()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMinTextSegmentLen:I

    return v0
.end method

.method public getSymbols()Lcom/ctc/wstx/util/SymbolTable;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mSymbols:Lcom/ctc/wstx/util/SymbolTable;

    return-object v0
.end method

.method public getUndeclaredEntityResolver()Ljavax/xml/stream/XMLResolver;
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_getSpecialProperty(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/xml/stream/XMLResolver;

    return-object v0
.end method

.method public getXMLReporter()Ljavax/xml/stream/XMLReporter;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mReporter:Ljavax/xml/stream/XMLReporter;

    return-object v0
.end method

.method public getXMLResolver()Ljavax/xml/stream/XMLResolver;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mEntityResolver:Ljavax/xml/stream/XMLResolver;

    return-object v0
.end method

.method public hasInternNamesBeenEnabled()Z
    .registers 2

    const/16 v0, 0x400

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasExplicitConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public hasInternNsURIsBeenEnabled()Z
    .registers 2

    const/16 v0, 0x800

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasExplicitConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public inputParsingModeDocuments()Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mParsingMode:Lcom/ctc/wstx/api/WstxInputProperties$ParsingMode;

    sget-object v1, Lcom/ctc/wstx/api/WstxInputProperties;->PARSING_MODE_DOCUMENTS:Lcom/ctc/wstx/api/WstxInputProperties$ParsingMode;

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public inputParsingModeFragment()Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mParsingMode:Lcom/ctc/wstx/api/WstxInputProperties$ParsingMode;

    sget-object v1, Lcom/ctc/wstx/api/WstxInputProperties;->PARSING_MODE_FRAGMENT:Lcom/ctc/wstx/api/WstxInputProperties$ParsingMode;

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public isCoalescingExplicitlyDisabled()Z
    .registers 3

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v1

    if-nez v1, :cond_e

    iget v1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlagMods:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public bridge synthetic isPropertySupported(Ljava/lang/String;)Z
    .registers 2

    invoke-super {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;->isPropertySupported(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public isXml11()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mXml11:Z

    return v0
.end method

.method public resetState()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mXml11:Z

    return-void
.end method

.method public bridge synthetic returnNullForDefaultNamespace()Z
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/api/CommonConfig;->returnNullForDefaultNamespace()Z

    move-result v0

    return v0
.end method

.method public setBaseURL(Ljava/net/URL;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mBaseURL:Ljava/net/URL;

    return-void
.end method

.method public setConfigFlag(I)V
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlags:I

    or-int/2addr v0, p1

    iput v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlags:I

    iget v0, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlagMods:I

    or-int/2addr p1, v0

    iput p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mConfigFlagMods:I

    return-void
.end method

.method public setCustomInternalEntities(Ljava/util/Map;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "*>;)V"
        }
    .end annotation

    if-eqz p1, :cond_54

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_a

    goto :goto_54

    :cond_a
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    new-instance v1, Ljava/util/HashMap;

    shr-int/lit8 v2, v0, 0x1

    add-int/2addr v0, v2

    const/high16 v2, 0x3f400000    # 0.75f

    invoke-direct {v1, v0, v2}, Ljava/util/HashMap;-><init>(IF)V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_20
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_56

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_37

    invoke-static {}, Lcom/ctc/wstx/util/DataUtil;->getEmptyCharArray()[C

    move-result-object v2

    goto :goto_46

    :cond_37
    instance-of v3, v2, [C

    if-eqz v3, :cond_3e

    check-cast v2, [C

    goto :goto_46

    :cond_3e
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    :goto_46
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/ctc/wstx/ent/IntEntity;->create(Ljava/lang/String;[C)Lcom/ctc/wstx/ent/IntEntity;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_20

    :cond_54
    :goto_54
    sget-object v1, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    :cond_56
    const/4 p1, 0x0

    invoke-direct {p0, p1, v1}, Lcom/ctc/wstx/api/ReaderConfig;->_setSpecialProperty(ILjava/lang/Object;)V

    return-void
.end method

.method public setDTDEventListener(Lcom/ctc/wstx/dtd/DTDEventListener;)V
    .registers 3

    const/4 v0, 0x2

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->_setSpecialProperty(ILjava/lang/Object;)V

    return-void
.end method

.method public setDTDOverride(Lorg/codehaus/stax2/validation/DTDValidationSchema;)V
    .registers 3

    const/4 v0, 0x3

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->_setSpecialProperty(ILjava/lang/Object;)V

    return-void
.end method

.method public setDtdResolver(Ljavax/xml/stream/XMLResolver;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mDtdResolver:Ljavax/xml/stream/XMLResolver;

    return-void
.end method

.method public setEntityResolver(Ljavax/xml/stream/XMLResolver;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mEntityResolver:Ljavax/xml/stream/XMLResolver;

    return-void
.end method

.method public setInputBufferLength(I)V
    .registers 3

    const/16 v0, 0x8

    if-ge p1, v0, :cond_6

    const/16 p1, 0x8

    :cond_6
    iput p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mInputBufferLen:I

    return-void
.end method

.method public setInputParsingMode(Lcom/ctc/wstx/api/WstxInputProperties$ParsingMode;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mParsingMode:Lcom/ctc/wstx/api/WstxInputProperties$ParsingMode;

    return-void
.end method

.method public setMaxAttributeSize(I)V
    .registers 2

    iput p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxAttributeSize:I

    return-void
.end method

.method public setMaxAttributesPerElement(I)V
    .registers 2

    iput p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxAttributesPerElement:I

    return-void
.end method

.method public setMaxCharacters(J)V
    .registers 3

    iput-wide p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxCharacters:J

    return-void
.end method

.method public setMaxChildrenPerElement(I)V
    .registers 2

    iput p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxChildrenPerElement:I

    return-void
.end method

.method public setMaxDtdDepth(I)V
    .registers 2

    iput p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxDtdDepth:I

    return-void
.end method

.method public setMaxElementCount(J)V
    .registers 3

    iput-wide p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxElementCount:J

    return-void
.end method

.method public setMaxElementDepth(I)V
    .registers 2

    iput p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxElementDepth:I

    return-void
.end method

.method public setMaxEntityCount(J)V
    .registers 3

    iput-wide p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxEntityCount:J

    return-void
.end method

.method public setMaxEntityDepth(I)V
    .registers 2

    iput p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxEntityDepth:I

    return-void
.end method

.method public setMaxTextLength(I)V
    .registers 2

    iput p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMaxTextLength:I

    return-void
.end method

.method public setProperty(Ljava/lang/String;ILjava/lang/Object;)Z
    .registers 8

    const/16 v0, 0x1e

    const/4 v1, 0x1

    if-eq p2, v0, :cond_1e1

    const/16 v0, 0x28

    if-eq p2, v0, :cond_1d9

    const/16 v0, 0x32

    if-eq p2, v0, :cond_1d1

    const/16 v0, 0x2e

    if-eq p2, v0, :cond_1c9

    const/16 v0, 0x2f

    if-eq p2, v0, :cond_1c1

    const/4 v0, 0x0

    packed-switch p2, :pswitch_data_1ea

    packed-switch p2, :pswitch_data_200

    packed-switch p2, :pswitch_data_214

    packed-switch p2, :pswitch_data_21e

    const-wide/16 v2, 0x1

    packed-switch p2, :pswitch_data_230

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p3, "Internal error: no handler for property with internal id "

    const-string v0, "."

    invoke-static {p2, p3, v0}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_35
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doAllowSurrogatePairEntities(Z)V

    goto/16 :goto_1e8

    :pswitch_3e
    invoke-static {p1, p3, v1}, Lcom/ctc/wstx/util/ArgUtil;->convertToInt(Ljava/lang/String;Ljava/lang/Object;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setMaxDtdDepth(I)V

    goto/16 :goto_1e8

    :pswitch_47
    invoke-static {p1, p3, v1}, Lcom/ctc/wstx/util/ArgUtil;->convertToInt(Ljava/lang/String;Ljava/lang/Object;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setMaxEntityDepth(I)V

    goto/16 :goto_1e8

    :pswitch_50
    invoke-static {p1, p3, v2, v3}, Lcom/ctc/wstx/util/ArgUtil;->convertToLong(Ljava/lang/String;Ljava/lang/Object;J)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/api/ReaderConfig;->setMaxEntityCount(J)V

    goto/16 :goto_1e8

    :pswitch_59
    invoke-static {p1, p3, v1}, Lcom/ctc/wstx/util/ArgUtil;->convertToInt(Ljava/lang/String;Ljava/lang/Object;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setMaxTextLength(I)V

    goto/16 :goto_1e8

    :pswitch_62
    invoke-static {p1, p3, v1}, Lcom/ctc/wstx/util/ArgUtil;->convertToInt(Ljava/lang/String;Ljava/lang/Object;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setMaxAttributeSize(I)V

    goto/16 :goto_1e8

    :pswitch_6b
    invoke-static {p1, p3, v2, v3}, Lcom/ctc/wstx/util/ArgUtil;->convertToLong(Ljava/lang/String;Ljava/lang/Object;J)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/api/ReaderConfig;->setMaxCharacters(J)V

    goto/16 :goto_1e8

    :pswitch_74
    invoke-static {p1, p3, v1}, Lcom/ctc/wstx/util/ArgUtil;->convertToInt(Ljava/lang/String;Ljava/lang/Object;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setMaxElementDepth(I)V

    goto/16 :goto_1e8

    :pswitch_7d
    invoke-static {p1, p3, v2, v3}, Lcom/ctc/wstx/util/ArgUtil;->convertToLong(Ljava/lang/String;Ljava/lang/Object;J)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/api/ReaderConfig;->setMaxElementCount(J)V

    goto/16 :goto_1e8

    :pswitch_86
    invoke-static {p1, p3, v1}, Lcom/ctc/wstx/util/ArgUtil;->convertToInt(Ljava/lang/String;Ljava/lang/Object;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setMaxChildrenPerElement(I)V

    goto/16 :goto_1e8

    :pswitch_8f
    invoke-static {p1, p3, v1}, Lcom/ctc/wstx/util/ArgUtil;->convertToInt(Ljava/lang/String;Ljava/lang/Object;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setMaxAttributesPerElement(I)V

    goto/16 :goto_1e8

    :pswitch_98
    check-cast p3, Lcom/ctc/wstx/api/WstxInputProperties$ParsingMode;

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/api/ReaderConfig;->setInputParsingMode(Lcom/ctc/wstx/api/WstxInputProperties$ParsingMode;)V

    goto/16 :goto_1e8

    :pswitch_9f
    if-nez p3, :cond_a3

    const/4 p1, 0x0

    goto :goto_b4

    :cond_a3
    instance-of p1, p3, Ljava/net/URL;

    if-eqz p1, :cond_ab

    move-object p1, p3

    check-cast p1, Ljava/net/URL;

    goto :goto_b4

    :cond_ab
    :try_start_ab
    new-instance p1, Ljava/net/URL;

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    :try_end_b4
    .catch Ljava/lang/Exception; {:try_start_ab .. :try_end_b4} :catch_b9

    :goto_b4
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setBaseURL(Ljava/net/URL;)V

    goto/16 :goto_1e8

    :catch_b9
    move-exception p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :pswitch_c4
    check-cast p3, Ljavax/xml/stream/XMLResolver;

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/api/ReaderConfig;->setUndeclaredEntityResolver(Ljavax/xml/stream/XMLResolver;)V

    goto/16 :goto_1e8

    :pswitch_cb
    check-cast p3, Ljavax/xml/stream/XMLResolver;

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/api/ReaderConfig;->setEntityResolver(Ljavax/xml/stream/XMLResolver;)V

    goto/16 :goto_1e8

    :pswitch_d2
    check-cast p3, Ljavax/xml/stream/XMLResolver;

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/api/ReaderConfig;->setDtdResolver(Ljavax/xml/stream/XMLResolver;)V

    goto/16 :goto_1e8

    :pswitch_d9
    check-cast p3, Ljava/util/Map;

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/api/ReaderConfig;->setCustomInternalEntities(Ljava/util/Map;)V

    goto/16 :goto_1e8

    :pswitch_e0
    invoke-static {p1, p3, v1}, Lcom/ctc/wstx/util/ArgUtil;->convertToInt(Ljava/lang/String;Ljava/lang/Object;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setShortestReportedTextSegment(I)V

    goto/16 :goto_1e8

    :pswitch_e9
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doParseLazily(Z)V

    goto/16 :goto_1e8

    :pswitch_f2
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doCacheDTDsByPublicId(Z)V

    goto/16 :goto_1e8

    :pswitch_fb
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doCacheDTDs(Z)V

    goto/16 :goto_1e8

    :pswitch_104
    check-cast p3, Lorg/codehaus/stax2/validation/DTDValidationSchema;

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/api/ReaderConfig;->setDTDOverride(Lorg/codehaus/stax2/validation/DTDValidationSchema;)V

    goto/16 :goto_1e8

    :pswitch_10b
    const-string p1, "disable"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_115

    const/4 p1, 0x0

    goto :goto_12a

    :cond_115
    const-string p1, "xmlidTyping"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_120

    const/4 p1, 0x0

    :goto_11e
    const/4 v0, 0x1

    goto :goto_12a

    :cond_120
    const-string p1, "xmlidFull"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_136

    const/4 p1, 0x1

    goto :goto_11e

    :goto_12a
    const/high16 p2, 0x200000

    invoke-direct {p0, p2, v0}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    const/high16 p2, 0x400000

    invoke-direct {p0, p2, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setConfigFlag(IZ)V

    goto/16 :goto_1e8

    :cond_136
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Illegal argument (\'"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, "\') to set property org.codehaus.stax2.supportXmlId to: has to be one of \'disable\', \'xmlidTyping\' or \'xmlidFull\'"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_14f
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doAutoCloseInput(Z)V

    goto/16 :goto_1e8

    :pswitch_158
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doPreserveLocation(Z)V

    goto/16 :goto_1e8

    :pswitch_161
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doReportPrologWhitespace(Z)V

    goto/16 :goto_1e8

    :pswitch_16a
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doReportCData(Z)V

    goto/16 :goto_1e8

    :pswitch_173
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doInternNames(Z)V

    goto/16 :goto_1e8

    :pswitch_17c
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doInternNsURIs(Z)V

    goto :goto_1e8

    :pswitch_184
    check-cast p3, Ljavax/xml/stream/XMLResolver;

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/api/ReaderConfig;->setXMLResolver(Ljavax/xml/stream/XMLResolver;)V

    goto :goto_1e8

    :pswitch_18a
    check-cast p3, Ljavax/xml/stream/XMLReporter;

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/api/ReaderConfig;->setXMLReporter(Ljavax/xml/stream/XMLReporter;)V

    goto :goto_1e8

    :pswitch_190
    return v0

    :pswitch_191
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doSupportDTDs(Z)V

    goto :goto_1e8

    :pswitch_199
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doValidateWithDTD(Z)V

    goto :goto_1e8

    :pswitch_1a1
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doSupportExternalEntities(Z)V

    goto :goto_1e8

    :pswitch_1a9
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doReplaceEntityRefs(Z)V

    goto :goto_1e8

    :pswitch_1b1
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doSupportNamespaces(Z)V

    goto :goto_1e8

    :pswitch_1b9
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doCoalesceText(Z)V

    goto :goto_1e8

    :cond_1c1
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doAllowXml11EscapedCharsInXml10(Z)V

    goto :goto_1e8

    :cond_1c9
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doTreatCharRefsAsEnts(Z)V

    goto :goto_1e8

    :cond_1d1
    invoke-static {p1, p3, v1}, Lcom/ctc/wstx/util/ArgUtil;->convertToInt(Ljava/lang/String;Ljava/lang/Object;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setInputBufferLength(I)V

    goto :goto_1e8

    :cond_1d9
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doNormalizeLFs(Z)V

    goto :goto_1e8

    :cond_1e1
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->doProcessSecurely(Z)V

    :goto_1e8
    return v1

    nop

    :pswitch_data_1ea
    .packed-switch 0x1
        :pswitch_1b9
        :pswitch_1b1
        :pswitch_1a9
        :pswitch_1a1
        :pswitch_199
        :pswitch_191
        :pswitch_190
        :pswitch_18a
        :pswitch_184
    .end packed-switch

    :pswitch_data_200
    .packed-switch 0x14
        :pswitch_17c
        :pswitch_173
        :pswitch_16a
        :pswitch_161
        :pswitch_158
        :pswitch_14f
        :pswitch_10b
        :pswitch_104
    .end packed-switch

    :pswitch_data_214
    .packed-switch 0x2a
        :pswitch_fb
        :pswitch_f2
        :pswitch_e9
    .end packed-switch

    :pswitch_data_21e
    .packed-switch 0x34
        :pswitch_e0
        :pswitch_d9
        :pswitch_d2
        :pswitch_cb
        :pswitch_c4
        :pswitch_9f
        :pswitch_98
    .end packed-switch

    :pswitch_data_230
    .packed-switch 0x3c
        :pswitch_8f
        :pswitch_86
        :pswitch_7d
        :pswitch_74
        :pswitch_6b
        :pswitch_62
        :pswitch_59
        :pswitch_50
        :pswitch_47
        :pswitch_3e
        :pswitch_35
    .end packed-switch
.end method

.method public bridge synthetic setProperty(Ljava/lang/String;Ljava/lang/Object;)Z
    .registers 3

    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/api/CommonConfig;->setProperty(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public setShortestReportedTextSegment(I)V
    .registers 2

    iput p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mMinTextSegmentLen:I

    return-void
.end method

.method public setUndeclaredEntityResolver(Ljavax/xml/stream/XMLResolver;)V
    .registers 3

    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->_setSpecialProperty(ILjava/lang/Object;)V

    return-void
.end method

.method public setXMLReporter(Ljavax/xml/stream/XMLReporter;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mReporter:Ljavax/xml/stream/XMLReporter;

    return-void
.end method

.method public setXMLResolver(Ljavax/xml/stream/XMLResolver;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mEntityResolver:Ljavax/xml/stream/XMLResolver;

    iput-object p1, p0, Lcom/ctc/wstx/api/ReaderConfig;->mDtdResolver:Ljavax/xml/stream/XMLResolver;

    return-void
.end method

.method public willAllowXml11EscapedCharsInXml10()Z
    .registers 2

    const/high16 v0, 0x1000000

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willAutoCloseInput()Z
    .registers 2

    const/16 v0, 0x2000

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willCacheDTDs()Z
    .registers 2

    const/high16 v0, 0x10000

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willCacheDTDsByPublicId()Z
    .registers 2

    const/high16 v0, 0x20000

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willCoalesceText()Z
    .registers 2

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willDoXmlIdTyping()Z
    .registers 2

    const/high16 v0, 0x200000

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willDoXmlIdUniqChecks()Z
    .registers 2

    const/high16 v0, 0x400000

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willInternNames()Z
    .registers 2

    const/16 v0, 0x400

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willInternNsURIs()Z
    .registers 2

    const/16 v0, 0x800

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willNormalizeLFs()Z
    .registers 2

    const/16 v0, 0x4000

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willParseLazily()Z
    .registers 2

    const/high16 v0, 0x40000

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willPreserveLocation()Z
    .registers 2

    const/16 v0, 0x1000

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willProcessSecurely()Z
    .registers 2

    const/high16 v0, 0x2000000

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willReplaceEntityRefs()Z
    .registers 2

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willReportCData()Z
    .registers 2

    const/16 v0, 0x200

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willReportPrologWhitespace()Z
    .registers 2

    const/16 v0, 0x100

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willSupportDTDPP()Z
    .registers 2

    const/high16 v0, 0x80000

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willSupportDTDs()Z
    .registers 2

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willSupportExternalEntities()Z
    .registers 2

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willSupportNamespaces()Z
    .registers 2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willTreatCharRefsAsEnts()Z
    .registers 2

    const/high16 v0, 0x800000

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willValidateWithDTD()Z
    .registers 2

    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->_hasConfigFlag(I)Z

    move-result v0

    return v0
.end method
