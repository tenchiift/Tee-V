###### Class com.ctc.wstx.api.WriterConfig (com.ctc.wstx.api.WriterConfig)
.class public final Lcom/ctc/wstx/api/WriterConfig;
.super Lcom/ctc/wstx/api/CommonConfig;

# interfaces
.implements Lcom/ctc/wstx/cfg/OutputConfigFlags;


# static fields
.field static final DEFAULT_ADD_SPACE_AFTER_EMPTY_ELEM:Z = false

.field protected static final DEFAULT_AUTOMATIC_NS_PREFIX:Ljava/lang/String; = "wstxns"

.field static final DEFAULT_COPY_DEFAULT_ATTRS:Z = false

.field static final DEFAULT_ESCAPE_CR:Z = true

.field static final DEFAULT_FIX_CONTENT:Z = false

.field static final DEFAULT_FLAGS_FULL:I = 0x3a5

.field static final DEFAULT_FLAGS_J2ME:I = 0x3a5

.field static final DEFAULT_OUTPUT_CDATA_AS_TEXT:Z = false

.field static final DEFAULT_USE_DOUBLE_QUOTES_IN_XML_DECL:Z = false

.field static final DEFAULT_VALIDATE_ATTR:Z = false

.field static final DEFAULT_VALIDATE_CONTENT:Z = true

.field static final DEFAULT_VALIDATE_NAMES:Z = false

.field static final DEFAULT_VALIDATE_STRUCTURE:Z = true

.field static final PROP_ADD_SPACE_AFTER_EMPTY_ELEM:I = 0xe

.field static final PROP_ATTR_VALUE_ESCAPER:I = 0x7

.field static final PROP_AUTOMATIC_EMPTY_ELEMENTS:I = 0x2

.field static final PROP_AUTOMATIC_END_ELEMENTS:I = 0xf

.field static final PROP_AUTOMATIC_NS:I = 0x1

.field static final PROP_AUTOMATIC_NS_PREFIX:I = 0x5

.field static final PROP_AUTO_CLOSE_OUTPUT:I = 0x3

.field static final PROP_COPY_DEFAULT_ATTRS:I = 0xc

.field static final PROP_ENABLE_NS:I = 0x4

.field static final PROP_ESCAPE_CR:I = 0xd

.field static final PROP_FIX_CONTENT:I = 0x14

.field static final PROP_OUTPUT_CDATA_AS_TEXT:I = 0xb

.field static final PROP_OUTPUT_EMPTY_ELEMENT_HANDLER:I = 0x16

.field static final PROP_OUTPUT_INVALID_CHAR_HANDLER:I = 0x15

.field static final PROP_PROBLEM_REPORTER:I = 0x8

.field static final PROP_TEXT_ESCAPER:I = 0x6

.field static final PROP_UNDERLYING_STREAM:I = 0x1e

.field static final PROP_UNDERLYING_WRITER:I = 0x1f

.field static final PROP_USE_DOUBLE_QUOTES_IN_XML_DECL:I = 0xa

.field static final PROP_VALIDATE_ATTR:I = 0x12

.field static final PROP_VALIDATE_CONTENT:I = 0x11

.field static final PROP_VALIDATE_NAMES:I = 0x13

.field static final PROP_VALIDATE_STRUCTURE:I = 0x10

.field private static final SPEC_PROC_COUNT:I = 0x6

.field private static final SP_IX_ATTR_VALUE_ESCAPER_FACTORY:I = 0x2

.field private static final SP_IX_AUTO_NS_PREFIX:I = 0x0

.field private static final SP_IX_EMPTY_ELEMENT_HANDLER:I = 0x5

.field private static final SP_IX_INVALID_CHAR_HANDLER:I = 0x4

.field private static final SP_IX_PROBLEM_REPORTER:I = 0x3

.field private static final SP_IX_TEXT_ESCAPER_FACTORY:I = 0x1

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
.field protected mConfigFlags:I

.field mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

.field final mIsJ2MESubset:Z

.field mSpecialProperties:[Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Lcom/ctc/wstx/api/WriterConfig;->sProperties:Ljava/util/HashMap;

    const/4 v2, 0x1

    invoke-static {v2}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "javax.xml.stream.isRepairingNamespaces"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x4

    invoke-static {v2}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "javax.xml.stream.isNamespaceAware"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x2

    invoke-static {v2}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "org.codehaus.stax2.automaticEmptyElements"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x3

    invoke-static {v2}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "org.codehaus.stax2.autoCloseOutput"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x5

    invoke-static {v2}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "org.codehaus.stax2.automaticNsPrefix"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x6

    invoke-static {v2}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "org.codehaus.stax2.textEscaper"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x7

    invoke-static {v2}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "org.codehaus.stax2.attrValueEscaper"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "javax.xml.stream.reporter"

    invoke-static {v1}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0xa

    invoke-static {v1}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "com.ctc.wstx.useDoubleQuotesInXmlDecl"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0xb

    invoke-static {v1}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "com.ctc.wstx.outputCDataAsText"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0xc

    invoke-static {v1}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "com.ctc.wstx.copyDefaultAttrs"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0xd

    invoke-static {v1}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "com.ctc.wstx.outputEscapeCr"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0xe

    invoke-static {v1}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "com.ctc.wstx.addSpaceAfterEmptyElem"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0xf

    invoke-static {v1}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "com.ctc.wstx.automaticEndElements"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x15

    invoke-static {v1}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "com.ctc.wstx.outputInvalidCharHandler"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x16

    invoke-static {v1}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "com.ctc.wstx.outputEmptyElementHandler"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x10

    invoke-static {v1}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "com.ctc.wstx.outputValidateStructure"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x11

    invoke-static {v1}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "com.ctc.wstx.outputValidateContent"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x12

    invoke-static {v1}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "com.ctc.wstx.outputValidateAttr"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x13

    invoke-static {v1}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "com.ctc.wstx.outputValidateNames"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x14

    invoke-static {v1}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "com.ctc.wstx.outputFixContent"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x1e

    invoke-static {v1}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "com.ctc.wstx.outputUnderlyingStream"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1}, Lcom/ctc/wstx/util/DataUtil;->Integer(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/ctc/wstx/api/WriterConfig;->mRecyclerRef:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>(Lcom/ctc/wstx/api/WriterConfig;ZI[Ljava/lang/Object;)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;-><init>(Lcom/ctc/wstx/api/CommonConfig;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/api/WriterConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    iput-boolean p2, p0, Lcom/ctc/wstx/api/WriterConfig;->mIsJ2MESubset:Z

    iput p3, p0, Lcom/ctc/wstx/api/WriterConfig;->mConfigFlags:I

    iput-object p4, p0, Lcom/ctc/wstx/api/WriterConfig;->mSpecialProperties:[Ljava/lang/Object;

    sget-object p1, Lcom/ctc/wstx/api/WriterConfig;->mRecyclerRef:Ljava/lang/ThreadLocal;

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/ref/SoftReference;

    if-eqz p1, :cond_1e

    invoke-virtual {p1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/io/BufferRecycler;

    iput-object p1, p0, Lcom/ctc/wstx/api/WriterConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    :cond_1e
    return-void
.end method

.method public static createFullDefaults()Lcom/ctc/wstx/api/WriterConfig;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/api/WriterConfig;

    const/4 v1, 0x0

    const/16 v2, 0x3a5

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2, v3}, Lcom/ctc/wstx/api/WriterConfig;-><init>(Lcom/ctc/wstx/api/WriterConfig;ZI[Ljava/lang/Object;)V

    return-object v0
.end method

.method public static createJ2MEDefaults()Lcom/ctc/wstx/api/WriterConfig;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/api/WriterConfig;

    const/4 v1, 0x1

    const/16 v2, 0x3a5

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2, v3}, Lcom/ctc/wstx/api/WriterConfig;-><init>(Lcom/ctc/wstx/api/WriterConfig;ZI[Ljava/lang/Object;)V

    return-object v0
.end method

.method private createRecycler()Lcom/ctc/wstx/io/BufferRecycler;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/io/BufferRecycler;

    invoke-direct {v0}, Lcom/ctc/wstx/io/BufferRecycler;-><init>()V

    sget-object v1, Lcom/ctc/wstx/api/WriterConfig;->mRecyclerRef:Ljava/lang/ThreadLocal;

    new-instance v2, Ljava/lang/ref/SoftReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-object v0
.end method

.method private final getSpecialProperty(I)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/api/WriterConfig;->mSpecialProperties:[Ljava/lang/Object;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return-object p1

    :cond_6
    aget-object p1, v0, p1

    return-object p1
.end method

.method private final hasConfigFlag(I)Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/api/WriterConfig;->mConfigFlags:I

    and-int/2addr v0, p1

    if-ne v0, p1, :cond_7

    const/4 p1, 0x1

    return p1

    :cond_7
    const/4 p1, 0x0

    return p1
.end method

.method private setConfigFlag(IZ)V
    .registers 3

    if-eqz p2, :cond_8

    iget p2, p0, Lcom/ctc/wstx/api/WriterConfig;->mConfigFlags:I

    or-int/2addr p1, p2

    iput p1, p0, Lcom/ctc/wstx/api/WriterConfig;->mConfigFlags:I

    return-void

    :cond_8
    iget p2, p0, Lcom/ctc/wstx/api/WriterConfig;->mConfigFlags:I

    not-int p1, p1

    and-int/2addr p1, p2

    iput p1, p0, Lcom/ctc/wstx/api/WriterConfig;->mConfigFlags:I

    return-void
.end method

.method private final setSpecialProperty(ILjava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/api/WriterConfig;->mSpecialProperties:[Ljava/lang/Object;

    if-nez v0, :cond_9

    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/Object;

    iput-object v0, p0, Lcom/ctc/wstx/api/WriterConfig;->mSpecialProperties:[Ljava/lang/Object;

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/api/WriterConfig;->mSpecialProperties:[Ljava/lang/Object;

    aput-object p2, v0, p1

    return-void
.end method


# virtual methods
.method public allocFullBBuffer(I)[B
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/api/WriterConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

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

    iget-object v0, p0, Lcom/ctc/wstx/api/WriterConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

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

    iget-object v0, p0, Lcom/ctc/wstx/api/WriterConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    if-eqz v0, :cond_b

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/io/BufferRecycler;->getMediumCBuffer(I)[C

    move-result-object v0

    if-eqz v0, :cond_b

    return-object v0

    :cond_b
    new-array p1, p1, [C

    return-object p1
.end method

.method public automaticEmptyElementsEnabled()Z
    .registers 2

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public automaticEndElementsEnabled()Z
    .registers 2

    const/16 v0, 0x80

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public automaticNamespacesEnabled()Z
    .registers 2

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public configureForRobustness()V
    .registers 2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->doValidateAttributes(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->doValidateStructure(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->doValidateNames(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->doValidateContent(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->doFixContent(Z)V

    return-void
.end method

.method public configureForSpeed()V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->doValidateAttributes(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->doValidateContent(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->doValidateNames(Z)V

    return-void
.end method

.method public configureForXmlConformance()V
    .registers 2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->doValidateAttributes(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->doValidateContent(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->doValidateStructure(Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->doValidateNames(Z)V

    return-void
.end method

.method public createNonShared()Lcom/ctc/wstx/api/WriterConfig;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/api/WriterConfig;->mSpecialProperties:[Ljava/lang/Object;

    if-eqz v0, :cond_c

    array-length v1, v0

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_d

    :cond_c
    const/4 v2, 0x0

    :goto_d
    new-instance v0, Lcom/ctc/wstx/api/WriterConfig;

    iget-boolean v1, p0, Lcom/ctc/wstx/api/WriterConfig;->mIsJ2MESubset:Z

    iget v3, p0, Lcom/ctc/wstx/api/WriterConfig;->mConfigFlags:I

    invoke-direct {v0, p0, v1, v3, v2}, Lcom/ctc/wstx/api/WriterConfig;-><init>(Lcom/ctc/wstx/api/WriterConfig;ZI[Ljava/lang/Object;)V

    return-object v0
.end method

.method public doAddSpaceAfterEmptyElem(Z)V
    .registers 3

    const/16 v0, 0x40

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doAutoCloseOutput(Z)V
    .registers 3

    const/16 v0, 0x2000

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doCopyDefaultAttrs(Z)V
    .registers 3

    const/16 v0, 0x10

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doEscapeCr(Z)V
    .registers 3

    const/16 v0, 0x20

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doFixContent(Z)V
    .registers 3

    const/16 v0, 0x1000

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doOutputCDataAsText(Z)V
    .registers 3

    const/16 v0, 0x8

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doSupportNamespaces(Z)V
    .registers 3

    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doUseDoubleQuotesInXmlDecl(Z)V
    .registers 3

    const/16 v0, 0x4000

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doValidateAttributes(Z)V
    .registers 3

    const/16 v0, 0x800

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doValidateContent(Z)V
    .registers 3

    const/16 v0, 0x200

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doValidateNames(Z)V
    .registers 3

    const/16 v0, 0x400

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public doValidateStructure(Z)V
    .registers 3

    const/16 v0, 0x100

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setConfigFlag(IZ)V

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

.method public enableAutomaticEmptyElements(Z)V
    .registers 3

    const/4 v0, 0x4

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public enableAutomaticEndElements(Z)V
    .registers 3

    const/16 v0, 0x80

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public enableAutomaticNamespaces(Z)V
    .registers 3

    const/4 v0, 0x2

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setConfigFlag(IZ)V

    return-void
.end method

.method public findPropertyId(Ljava/lang/String;)I
    .registers 3

    sget-object v0, Lcom/ctc/wstx/api/WriterConfig;->sProperties:Ljava/util/HashMap;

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

    iget-object v0, p0, Lcom/ctc/wstx/api/WriterConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    if-nez v0, :cond_a

    invoke-direct {p0}, Lcom/ctc/wstx/api/WriterConfig;->createRecycler()Lcom/ctc/wstx/io/BufferRecycler;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/api/WriterConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/api/WriterConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/io/BufferRecycler;->returnFullBBuffer([B)V

    return-void
.end method

.method public freeFullCBuffer([C)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/api/WriterConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    if-nez v0, :cond_a

    invoke-direct {p0}, Lcom/ctc/wstx/api/WriterConfig;->createRecycler()Lcom/ctc/wstx/io/BufferRecycler;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/api/WriterConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/api/WriterConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/io/BufferRecycler;->returnFullCBuffer([C)V

    return-void
.end method

.method public freeMediumCBuffer([C)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/api/WriterConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    if-nez v0, :cond_a

    invoke-direct {p0}, Lcom/ctc/wstx/api/WriterConfig;->createRecycler()Lcom/ctc/wstx/io/BufferRecycler;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/api/WriterConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/api/WriterConfig;->mCurrRecycler:Lcom/ctc/wstx/io/BufferRecycler;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/io/BufferRecycler;->returnMediumCBuffer([C)V

    return-void
.end method

.method public getAttrValueEscaperFactory()Lorg/codehaus/stax2/io/EscapingWriterFactory;
    .registers 2

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->getSpecialProperty(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/codehaus/stax2/io/EscapingWriterFactory;

    return-object v0
.end method

.method public getAutomaticNsPrefix()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->getSpecialProperty(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_b

    const-string v0, "wstxns"

    :cond_b
    return-object v0
.end method

.method public getConfigFlags()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/api/WriterConfig;->mConfigFlags:I

    return v0
.end method

.method public getEmptyElementHandler()Lcom/ctc/wstx/api/EmptyElementHandler;
    .registers 2

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->getSpecialProperty(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/api/EmptyElementHandler;

    return-object v0
.end method

.method public getInvalidCharHandler()Lcom/ctc/wstx/api/InvalidCharHandler;
    .registers 2

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->getSpecialProperty(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/api/InvalidCharHandler;

    return-object v0
.end method

.method public getProblemReporter()Ljavax/xml/stream/XMLReporter;
    .registers 2

    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->getSpecialProperty(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/xml/stream/XMLReporter;

    return-object v0
.end method

.method public getProperty(I)Ljava/lang/Object;
    .registers 5

    const/16 v0, 0x1e

    if-eq p1, v0, :cond_ee

    const/16 v0, 0x1f

    if-eq p1, v0, :cond_ee

    packed-switch p1, :pswitch_data_f6

    packed-switch p1, :pswitch_data_10a

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Internal error: no handler for property with internal id "

    const-string v2, "."

    invoke-static {p1, v1, v2}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_1c
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->getEmptyElementHandler()Lcom/ctc/wstx/api/EmptyElementHandler;

    move-result-object p1

    return-object p1

    :pswitch_21
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->getInvalidCharHandler()Lcom/ctc/wstx/api/InvalidCharHandler;

    move-result-object p1

    return-object p1

    :pswitch_26
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->willFixContent()Z

    move-result p1

    if-eqz p1, :cond_2f

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_2f
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_32
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->willValidateNames()Z

    move-result p1

    if-eqz p1, :cond_3b

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_3b
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_3e
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->willValidateAttributes()Z

    move-result p1

    if-eqz p1, :cond_47

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_47
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_4a
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->willValidateContent()Z

    move-result p1

    if-eqz p1, :cond_53

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_53
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_56
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->willValidateStructure()Z

    move-result p1

    if-eqz p1, :cond_5f

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_5f
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_62
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->automaticEndElementsEnabled()Z

    move-result p1

    if-eqz p1, :cond_6b

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_6b
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_6e
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->willAddSpaceAfterEmptyElem()Z

    move-result p1

    if-eqz p1, :cond_77

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_77
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_7a
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->willEscapeCr()Z

    move-result p1

    if-eqz p1, :cond_83

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_83
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_86
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->willCopyDefaultAttrs()Z

    move-result p1

    if-eqz p1, :cond_8f

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_8f
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_92
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->willOutputCDataAsText()Z

    move-result p1

    if-eqz p1, :cond_9b

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_9b
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_9e
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->willUseDoubleQuotesInXmlDecl()Z

    move-result p1

    if-eqz p1, :cond_a7

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_a7
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_aa
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->getProblemReporter()Ljavax/xml/stream/XMLReporter;

    move-result-object p1

    return-object p1

    :pswitch_af
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->getAttrValueEscaperFactory()Lorg/codehaus/stax2/io/EscapingWriterFactory;

    move-result-object p1

    return-object p1

    :pswitch_b4
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->getTextEscaperFactory()Lorg/codehaus/stax2/io/EscapingWriterFactory;

    move-result-object p1

    return-object p1

    :pswitch_b9
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->getAutomaticNsPrefix()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_be
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->willSupportNamespaces()Z

    move-result p1

    if-eqz p1, :cond_c7

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_c7
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_ca
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->willAutoCloseOutput()Z

    move-result p1

    if-eqz p1, :cond_d3

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_d3
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_d6
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->automaticEmptyElementsEnabled()Z

    move-result p1

    if-eqz p1, :cond_df

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_df
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_e2
    invoke-virtual {p0}, Lcom/ctc/wstx/api/WriterConfig;->automaticNamespacesEnabled()Z

    move-result p1

    if-eqz p1, :cond_eb

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_eb
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :cond_ee
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Can not access per-stream-writer properties via factory"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_data_f6
    .packed-switch 0x1
        :pswitch_e2
        :pswitch_d6
        :pswitch_ca
        :pswitch_be
        :pswitch_b9
        :pswitch_b4
        :pswitch_af
        :pswitch_aa
    .end packed-switch

    :pswitch_data_10a
    .packed-switch 0xa
        :pswitch_9e
        :pswitch_92
        :pswitch_86
        :pswitch_7a
        :pswitch_6e
        :pswitch_62
        :pswitch_56
        :pswitch_4a
        :pswitch_3e
        :pswitch_32
        :pswitch_26
        :pswitch_21
        :pswitch_1c
    .end packed-switch
.end method

.method public bridge synthetic getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    invoke-super {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getTextEscaperFactory()Lorg/codehaus/stax2/io/EscapingWriterFactory;
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->getSpecialProperty(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/codehaus/stax2/io/EscapingWriterFactory;

    return-object v0
.end method

.method public bridge synthetic isPropertySupported(Ljava/lang/String;)Z
    .registers 2

    invoke-super {p0, p1}, Lcom/ctc/wstx/api/CommonConfig;->isPropertySupported(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic returnNullForDefaultNamespace()Z
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/api/CommonConfig;->returnNullForDefaultNamespace()Z

    move-result v0

    return v0
.end method

.method public setAttrValueEscaperFactory(Lorg/codehaus/stax2/io/EscapingWriterFactory;)V
    .registers 3

    const/4 v0, 0x2

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setSpecialProperty(ILjava/lang/Object;)V

    return-void
.end method

.method public setAutomaticNsPrefix(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setSpecialProperty(ILjava/lang/Object;)V

    return-void
.end method

.method public setEmptyElementHandler(Lcom/ctc/wstx/api/EmptyElementHandler;)V
    .registers 3

    const/4 v0, 0x5

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setSpecialProperty(ILjava/lang/Object;)V

    return-void
.end method

.method public setInvalidCharHandler(Lcom/ctc/wstx/api/InvalidCharHandler;)V
    .registers 3

    const/4 v0, 0x4

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setSpecialProperty(ILjava/lang/Object;)V

    return-void
.end method

.method public setProblemReporter(Ljavax/xml/stream/XMLReporter;)V
    .registers 3

    const/4 v0, 0x3

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setSpecialProperty(ILjava/lang/Object;)V

    return-void
.end method

.method public setProperty(Ljava/lang/String;ILjava/lang/Object;)Z
    .registers 5

    const/16 v0, 0x1e

    if-eq p2, v0, :cond_c2

    const/16 v0, 0x1f

    if-eq p2, v0, :cond_c2

    packed-switch p2, :pswitch_data_ca

    packed-switch p2, :pswitch_data_de

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p3, "Internal error: no handler for property with internal id "

    const-string v0, "."

    invoke-static {p2, p3, v0}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_1c
    check-cast p3, Lcom/ctc/wstx/api/EmptyElementHandler;

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/api/WriterConfig;->setEmptyElementHandler(Lcom/ctc/wstx/api/EmptyElementHandler;)V

    goto/16 :goto_c0

    :pswitch_23
    check-cast p3, Lcom/ctc/wstx/api/InvalidCharHandler;

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/api/WriterConfig;->setInvalidCharHandler(Lcom/ctc/wstx/api/InvalidCharHandler;)V

    goto/16 :goto_c0

    :pswitch_2a
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/WriterConfig;->doFixContent(Z)V

    goto/16 :goto_c0

    :pswitch_33
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/WriterConfig;->doValidateNames(Z)V

    goto/16 :goto_c0

    :pswitch_3c
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/WriterConfig;->doValidateAttributes(Z)V

    goto/16 :goto_c0

    :pswitch_45
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/WriterConfig;->doValidateContent(Z)V

    goto/16 :goto_c0

    :pswitch_4e
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/WriterConfig;->doValidateStructure(Z)V

    goto/16 :goto_c0

    :pswitch_57
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/WriterConfig;->enableAutomaticEndElements(Z)V

    goto :goto_c0

    :pswitch_5f
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/WriterConfig;->doAddSpaceAfterEmptyElem(Z)V

    goto :goto_c0

    :pswitch_67
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/WriterConfig;->doEscapeCr(Z)V

    goto :goto_c0

    :pswitch_6f
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/WriterConfig;->doCopyDefaultAttrs(Z)V

    goto :goto_c0

    :pswitch_77
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/WriterConfig;->doOutputCDataAsText(Z)V

    goto :goto_c0

    :pswitch_7f
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/WriterConfig;->doUseDoubleQuotesInXmlDecl(Z)V

    goto :goto_c0

    :pswitch_87
    check-cast p3, Ljavax/xml/stream/XMLReporter;

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/api/WriterConfig;->setProblemReporter(Ljavax/xml/stream/XMLReporter;)V

    goto :goto_c0

    :pswitch_8d
    check-cast p3, Lorg/codehaus/stax2/io/EscapingWriterFactory;

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/api/WriterConfig;->setAttrValueEscaperFactory(Lorg/codehaus/stax2/io/EscapingWriterFactory;)V

    goto :goto_c0

    :pswitch_93
    check-cast p3, Lorg/codehaus/stax2/io/EscapingWriterFactory;

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/api/WriterConfig;->setTextEscaperFactory(Lorg/codehaus/stax2/io/EscapingWriterFactory;)V

    goto :goto_c0

    :pswitch_99
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setAutomaticNsPrefix(Ljava/lang/String;)V

    goto :goto_c0

    :pswitch_a1
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/WriterConfig;->doSupportNamespaces(Z)V

    goto :goto_c0

    :pswitch_a9
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/WriterConfig;->doAutoCloseOutput(Z)V

    goto :goto_c0

    :pswitch_b1
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/WriterConfig;->enableAutomaticEmptyElements(Z)V

    goto :goto_c0

    :pswitch_b9
    invoke-static {p1, p3}, Lcom/ctc/wstx/util/ArgUtil;->convertToBoolean(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/api/WriterConfig;->enableAutomaticNamespaces(Z)V

    :goto_c0
    const/4 p1, 0x1

    return p1

    :cond_c2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can not modify per-stream-writer properties via factory"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_data_ca
    .packed-switch 0x1
        :pswitch_b9
        :pswitch_b1
        :pswitch_a9
        :pswitch_a1
        :pswitch_99
        :pswitch_93
        :pswitch_8d
        :pswitch_87
    .end packed-switch

    :pswitch_data_de
    .packed-switch 0xa
        :pswitch_7f
        :pswitch_77
        :pswitch_6f
        :pswitch_67
        :pswitch_5f
        :pswitch_57
        :pswitch_4e
        :pswitch_45
        :pswitch_3c
        :pswitch_33
        :pswitch_2a
        :pswitch_23
        :pswitch_1c
    .end packed-switch
.end method

.method public bridge synthetic setProperty(Ljava/lang/String;Ljava/lang/Object;)Z
    .registers 3

    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/api/CommonConfig;->setProperty(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public setTextEscaperFactory(Lorg/codehaus/stax2/io/EscapingWriterFactory;)V
    .registers 3

    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->setSpecialProperty(ILjava/lang/Object;)V

    return-void
.end method

.method public willAddSpaceAfterEmptyElem()Z
    .registers 2

    const/16 v0, 0x40

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willAutoCloseOutput()Z
    .registers 2

    const/16 v0, 0x2000

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willCopyDefaultAttrs()Z
    .registers 2

    const/16 v0, 0x10

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willEscapeCr()Z
    .registers 2

    const/16 v0, 0x20

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willFixContent()Z
    .registers 2

    const/16 v0, 0x1000

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willOutputCDataAsText()Z
    .registers 2

    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willSupportNamespaces()Z
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willUseDoubleQuotesInXmlDecl()Z
    .registers 2

    const/16 v0, 0x4000

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willValidateAttributes()Z
    .registers 2

    const/16 v0, 0x800

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willValidateContent()Z
    .registers 2

    const/16 v0, 0x200

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willValidateNames()Z
    .registers 2

    const/16 v0, 0x400

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->hasConfigFlag(I)Z

    move-result v0

    return v0
.end method

.method public willValidateStructure()Z
    .registers 2

    const/16 v0, 0x100

    invoke-direct {p0, v0}, Lcom/ctc/wstx/api/WriterConfig;->hasConfigFlag(I)Z

    move-result v0

    return v0
.end method
