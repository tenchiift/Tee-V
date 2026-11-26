###### Class com.ctc.wstx.sr.BasicStreamReader (com.ctc.wstx.sr.BasicStreamReader)
.class public abstract Lcom/ctc/wstx/sr/BasicStreamReader;
.super Lcom/ctc/wstx/sr/StreamScanner;

# interfaces
.implements Lcom/ctc/wstx/sr/StreamReaderImpl;
.implements Lorg/codehaus/stax2/DTDInfo;
.implements Lorg/codehaus/stax2/LocationInfo;


# static fields
.field static final ALL_WS_NO:I = 0x2

.field static final ALL_WS_UNKNOWN:I = 0x0

.field static final ALL_WS_YES:I = 0x1

.field static final DOC_STANDALONE_NO:I = 0x2

.field static final DOC_STANDALONE_UNKNOWN:I = 0x0

.field static final DOC_STANDALONE_YES:I = 0x1

.field private static final INDENT_CHECK_MAX:I = 0x28

.field private static final INDENT_CHECK_START:I = 0x10

.field protected static final MASK_GET_ELEMENT_TEXT:I = 0x1250

.field protected static final MASK_GET_TEXT:I = 0x1a70

.field protected static final MASK_GET_TEXT_WITH_WRITER:I = 0x1a78

.field protected static final MASK_GET_TEXT_XXX:I = 0x1070

.field static final STATE_CLOSED:I = 0x4

.field static final STATE_EPILOG:I = 0x2

.field static final STATE_MULTIDOC_HACK:I = 0x3

.field static final STATE_PROLOG:I = 0x0

.field static final STATE_TREE:I = 0x1

.field static final TOKEN_FULL_COALESCED:I = 0x4

.field static final TOKEN_FULL_SINGLE:I = 0x3

.field static final TOKEN_NOT_STARTED:I = 0x0

.field static final TOKEN_PARTIAL_SINGLE:I = 0x2

.field static final TOKEN_STARTED:I = 0x1

.field protected static final sPrefixXml:Ljava/lang/String;

.field protected static final sPrefixXmlns:Ljava/lang/String;


# instance fields
.field protected final mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

.field protected final mCfgCoalesceText:Z

.field protected final mCfgLazyParsing:Z

.field protected final mCfgReportTextAsChars:Z

.field protected mCheckIndentation:I

.field protected final mConfigFlags:I

.field protected mCurrTextLength:I

.field protected mCurrToken:I

.field protected mDocStandalone:I

.field protected mDtdPublicId:Ljava/lang/String;

.field protected mDtdSystemId:Ljava/lang/String;

.field protected final mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

.field protected mGeneralEntities:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;"
        }
    .end annotation
.end field

.field protected final mOwner:Lcom/ctc/wstx/sr/ReaderCreator;

.field protected mParseState:I

.field protected mPendingException:Ljavax/xml/stream/XMLStreamException;

.field protected mReturnNullForDefaultNamespace:Z

.field protected mRootLName:Ljava/lang/String;

.field protected mRootPrefix:Ljava/lang/String;

.field protected mSecondaryToken:I

.field protected final mShortestTextSegment:I

.field protected mStDoctypeFound:Z

.field protected mStEmptyElem:Z

.field protected final mStTextThreshold:I

.field protected final mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

.field protected mTokenState:I

.field protected mValidateText:Z

.field protected mVldContent:I

.field protected mWsStatus:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    invoke-static {}, Lcom/ctc/wstx/util/DefaultXmlSymbolTable;->getXmlSymbol()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/sr/BasicStreamReader;->sPrefixXml:Ljava/lang/String;

    invoke-static {}, Lcom/ctc/wstx/util/DefaultXmlSymbolTable;->getXmlnsSymbol()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/sr/BasicStreamReader;->sPrefixXmlns:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/io/InputBootstrapper;Lcom/ctc/wstx/io/BranchingReaderSource;Lcom/ctc/wstx/sr/ReaderCreator;Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/sr/InputElementStack;Z)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p4}, Lcom/ctc/wstx/api/ReaderConfig;->getEntityResolver()Ljavax/xml/stream/XMLResolver;

    move-result-object v0

    invoke-direct {p0, p2, p4, v0}, Lcom/ctc/wstx/sr/StreamScanner;-><init>(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Ljavax/xml/stream/XMLResolver;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDocStandalone:I

    iput-boolean v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStDoctypeFound:Z

    const/4 v1, 0x4

    iput v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iput-boolean v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStEmptyElem:Z

    const/4 v2, 0x7

    iput v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    iput v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mSecondaryToken:I

    iput-boolean v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mValidateText:Z

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mPendingException:Ljavax/xml/stream/XMLStreamException;

    iput-object v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mGeneralEntities:Ljava/util/Map;

    iput v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mVldContent:I

    iput-object p3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mOwner:Lcom/ctc/wstx/sr/ReaderCreator;

    invoke-static {p4}, Lcom/ctc/wstx/util/TextBuffer;->createRecyclableBuffer(Lcom/ctc/wstx/api/ReaderConfig;)Lcom/ctc/wstx/util/TextBuffer;

    move-result-object p3

    iput-object p3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {p4}, Lcom/ctc/wstx/api/ReaderConfig;->getConfigFlags()I

    move-result p3

    iput p3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mConfigFlags:I

    and-int/lit8 v2, p3, 0x2

    const/4 v3, 0x1

    if-eqz v2, :cond_34

    const/4 v2, 0x1

    goto :goto_35

    :cond_34
    const/4 v2, 0x0

    :goto_35
    iput-boolean v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgCoalesceText:Z

    and-int/lit16 v4, p3, 0x200

    if-nez v4, :cond_3d

    const/4 v4, 0x1

    goto :goto_3e

    :cond_3d
    const/4 v4, 0x0

    :goto_3e
    iput-boolean v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgReportTextAsChars:Z

    invoke-virtual {p4}, Lcom/ctc/wstx/api/ReaderConfig;->isXml11()Z

    move-result v4

    iput-boolean v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mXml11:Z

    iget-boolean v4, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-eqz v4, :cond_4d

    const/16 v4, 0x10

    goto :goto_4e

    :cond_4d
    const/4 v4, 0x0

    :goto_4e
    iput v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCheckIndentation:I

    if-nez p6, :cond_59

    const/high16 v4, 0x40000

    and-int/2addr p3, v4

    if-eqz p3, :cond_59

    const/4 p3, 0x1

    goto :goto_5a

    :cond_59
    const/4 p3, 0x0

    :goto_5a
    iput-boolean p3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgLazyParsing:Z

    const p3, 0x7fffffff

    const/4 v4, 0x2

    if-eqz v2, :cond_67

    iput v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    iput p3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mShortestTextSegment:I

    goto :goto_7a

    :cond_67
    iput v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-eqz p6, :cond_74

    invoke-virtual {p4}, Lcom/ctc/wstx/api/ReaderConfig;->isCoalescingExplicitlyDisabled()Z

    move-result p6

    if-nez p6, :cond_74

    iput p3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mShortestTextSegment:I

    goto :goto_7a

    :cond_74
    invoke-virtual {p4}, Lcom/ctc/wstx/api/ReaderConfig;->getShortestReportedTextSegment()I

    move-result p3

    iput p3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mShortestTextSegment:I

    :goto_7a
    invoke-virtual {p1}, Lcom/ctc/wstx/io/InputBootstrapper;->getDeclaredVersion()I

    move-result p3

    iput p3, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocXmlVersion:I

    invoke-virtual {p1}, Lcom/ctc/wstx/io/InputBootstrapper;->getInputEncoding()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocInputEncoding:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/ctc/wstx/io/InputBootstrapper;->getDeclaredEncoding()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocXmlEncoding:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/ctc/wstx/io/InputBootstrapper;->getStandalone()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_95

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDocStandalone:I

    goto :goto_a2

    :cond_95
    const-string p3, "yes"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a0

    iput v3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDocStandalone:I

    goto :goto_a2

    :cond_a0
    iput v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDocStandalone:I

    :goto_a2
    iget-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->inputParsingModeFragment()Z

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mParseState:I

    iput-object p5, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {p5}, Lcom/ctc/wstx/sr/InputElementStack;->getAttrCollector()Lcom/ctc/wstx/sr/AttributeCollector;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    iget p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrDepth:I

    invoke-virtual {p2, p0, p1, v0}, Lcom/ctc/wstx/io/WstxInputSource;->initInputLocation(Lcom/ctc/wstx/io/WstxInputData;II)V

    invoke-virtual {p5, p0}, Lcom/ctc/wstx/sr/InputElementStack;->connectReporter(Lcom/ctc/wstx/sr/InputProblemReporter;)V

    iget-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->returnNullForDefaultNamespace()Z

    move-result p1

    iput-boolean p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mReturnNullForDefaultNamespace:Z

    return-void
.end method

.method private final _checkAttributeLimit(Lcom/ctc/wstx/util/TextBuilder;[CIII)[C
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    int-to-long v2, p5

    add-int/lit8 v0, p4, 0x1

    int-to-long v4, v0

    const-string v1, "Maximum attribute size"

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/sr/StreamScanner;->verifyLimit(Ljava/lang/String;JJ)V

    array-length v0, p2

    const/4 v1, 0x1

    if-ge p3, v0, :cond_36

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    array-length p2, p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p4, v0, v2

    aput-object p5, v0, v1

    const/4 p4, 0x2

    aput-object p3, v0, p4

    const/4 p3, 0x3

    aput-object p2, v0, p3

    const-string p2, "Expected either currAttrSize (%d) > maxAttrSize (%d) OR outPtr (%d) >= outBuf.length (%d)"

    invoke-static {p2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/ctc/wstx/util/ExceptionUtil;->throwInternal(Ljava/lang/String;)V

    :cond_36
    invoke-virtual {p1, v1}, Lcom/ctc/wstx/util/TextBuilder;->bufferFull(I)[C

    move-result-object p1

    return-object p1
.end method

.method private final _expandOutputForText(I[CI)[C
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    array-length p2, p2

    invoke-virtual {v0, p2}, Lcom/ctc/wstx/util/TextBuffer;->setCurrentLength(I)V

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->size()I

    move-result p2

    if-lt p2, p3, :cond_10

    iput p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/4 p1, 0x0

    return-object p1

    :cond_10
    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object p1

    return-object p1
.end method

.method private final _outputLimit([CII)I
    .registers 4

    array-length p1, p1

    add-int/2addr p2, p3

    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method private checkCDataEnd([CI)Z
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    add-int/lit8 v2, v1, 0x1

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v3, v4, :cond_13

    iget-object v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v5, v3, 0x1

    iput v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v3, v4, v3

    goto :goto_19

    :cond_13
    const-string v3, " in CDATA section"

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v3

    :goto_19
    const/16 v4, 0x5d

    if-eq v3, v4, :cond_4f

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-lt v2, v5, :cond_27

    const/16 v5, 0x3e

    if-ne v3, v5, :cond_27

    const/4 v3, 0x1

    goto :goto_28

    :cond_27
    const/4 v3, 0x0

    :goto_28
    if-eqz v3, :cond_2c

    add-int/lit8 v2, v1, -0x1

    :cond_2c
    :goto_2c
    if-lez v2, :cond_41

    add-int/lit8 v2, v2, -0x1

    add-int/lit8 v1, p2, 0x1

    aput-char v4, p1, p2

    array-length p2, p1

    if-lt v1, p2, :cond_3f

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {p1}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object p1

    const/4 p2, 0x0

    goto :goto_2c

    :cond_3f
    move p2, v1

    goto :goto_2c

    :cond_41
    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/util/TextBuffer;->setCurrentLength(I)V

    if-eqz v3, :cond_49

    return v6

    :cond_49
    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr p1, v6

    iput p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    return v0

    :cond_4f
    move v1, v2

    goto :goto_2
.end method

.method private closeContentTree()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x2

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mParseState:I

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->nextFromProlog(Z)Z

    move-result v1

    if-eqz v1, :cond_c

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mSecondaryToken:I

    :cond_c
    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mSymbols:Lcom/ctc/wstx/util/SymbolTable;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/SymbolTable;->isDirty()Z

    move-result v1

    if-eqz v1, :cond_1b

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mOwner:Lcom/ctc/wstx/sr/ReaderCreator;

    iget-object v2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mSymbols:Lcom/ctc/wstx/util/SymbolTable;

    invoke-interface {v1, v2}, Lcom/ctc/wstx/sr/ReaderCreator;->updateSymbolTable(Lcom/ctc/wstx/util/SymbolTable;)V

    :cond_1b
    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/util/TextBuffer;->recycle(Z)V

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    return v0
.end method

.method public static createElementStack(Lcom/ctc/wstx/api/ReaderConfig;)Lcom/ctc/wstx/sr/InputElementStack;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->willSupportNamespaces()Z

    move-result v1

    invoke-direct {v0, p0, v1}, Lcom/ctc/wstx/sr/InputElementStack;-><init>(Lcom/ctc/wstx/api/ReaderConfig;Z)V

    return-object v0
.end method

.method private getDTDInternalSubsetArray()[C
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->contentsAsArray()[C

    move-result-object v0

    return-object v0
.end method

.method private handleExtraRoot(C)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->inputParsingModeDocuments()Z

    move-result p1

    if-nez p1, :cond_d

    const-string p1, "Illegal to have multiple roots (start tag in epilog?)."

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_d
    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/4 v0, 0x1

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->handleMultiDocStart(I)I

    move-result p1

    return p1
.end method

.method private final handleNonNsAttrs(C)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    :goto_2
    const/16 v1, 0x2f

    const/16 v2, 0x3e

    const/16 v3, 0x20

    const-string v4, " in start tag"

    if-gt p1, v3, :cond_11

    invoke-virtual {p0, v4, p1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextInCurrAfterWS(Ljava/lang/String;C)C

    move-result p1

    goto :goto_1a

    :cond_11
    if-eq p1, v1, :cond_1a

    if-eq p1, v2, :cond_1a

    const-string v5, " expected space, or \'>\' or \"/>\""

    invoke-virtual {p0, p1, v5}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_1a
    :goto_1a
    if-ne p1, v1, :cond_29

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result p1

    if-eq p1, v2, :cond_27

    const-string v0, " expected \'>\'"

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_27
    const/4 p1, 0x1

    return p1

    :cond_29
    if-ne p1, v2, :cond_2d

    const/4 p1, 0x0

    return p1

    :cond_2d
    const/16 v1, 0x3c

    if-ne p1, v1, :cond_36

    const-string v1, "Unexpected \'<\' character in element (missing closing \'>\'?)"

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_36
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->parseFullName(C)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getAttrBuilder(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/util/TextBuilder;

    move-result-object p1

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v1, v2, :cond_4e

    iget-object v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v5, v1, 0x1

    iput v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v1, v2, v1

    goto :goto_52

    :cond_4e
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v1

    :goto_52
    if-gt v1, v3, :cond_58

    invoke-virtual {p0, v4, v1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextInCurrAfterWS(Ljava/lang/String;C)C

    move-result v1

    :cond_58
    const/16 v2, 0x3d

    if-eq v1, v2, :cond_61

    const-string v2, " expected \'=\'"

    invoke-virtual {p0, v1, v2}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_61
    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v1, v2, :cond_70

    iget-object v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v5, v1, 0x1

    iput v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v1, v2, v1

    goto :goto_74

    :cond_70
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v1

    :goto_74
    if-gt v1, v3, :cond_7a

    invoke-virtual {p0, v4, v1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextInCurrAfterWS(Ljava/lang/String;C)C

    move-result v1

    :cond_7a
    const/16 v2, 0x22

    if-eq v1, v2, :cond_87

    const/16 v2, 0x27

    if-eq v1, v2, :cond_87

    const-string v2, " in start tag Expected a quote"

    invoke-virtual {p0, v1, v2}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_87
    invoke-direct {p0, v1, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->parseAttrValue(CLcom/ctc/wstx/util/TextBuilder;)V

    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge p1, v1, :cond_9a

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v2, p1, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char p1, v1, p1

    goto/16 :goto_2

    :cond_9a
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result p1

    goto/16 :goto_2
.end method

.method private final handleNsAttrs(C)Z
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    :goto_2
    const/16 v1, 0x2f

    const/16 v2, 0x3e

    const/16 v3, 0x20

    const-string v4, " in start tag"

    if-gt p1, v3, :cond_11

    invoke-virtual {p0, v4, p1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextInCurrAfterWS(Ljava/lang/String;C)C

    move-result p1

    goto :goto_1a

    :cond_11
    if-eq p1, v1, :cond_1a

    if-eq p1, v2, :cond_1a

    const-string v5, " expected space, or \'>\' or \"/>\""

    invoke-virtual {p0, p1, v5}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_1a
    :goto_1a
    const/4 v5, 0x1

    if-ne p1, v1, :cond_29

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result p1

    if-eq p1, v2, :cond_28

    const-string v0, " expected \'>\'"

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_28
    return v5

    :cond_29
    const/4 v1, 0x0

    if-ne p1, v2, :cond_2d

    return v1

    :cond_2d
    const/16 v2, 0x3c

    if-ne p1, v2, :cond_36

    const-string v2, "Unexpected \'<\' character in element (missing closing \'>\'?)"

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_36
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->parseLocalName(C)Ljava/lang/String;

    move-result-object p1

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    const-string v7, "; expected an identifier"

    if-ge v2, v6, :cond_4b

    iget-object v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v8, v2, 0x1

    iput v8, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v2, v6, v2

    goto :goto_4f

    :cond_4b
    invoke-virtual {p0, v7}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v2

    :goto_4f
    const/16 v6, 0x3a

    if-ne v2, v6, :cond_6b

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v2, v5, :cond_62

    iget-object v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v6, v2, 0x1

    iput v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v2, v5, v2

    goto :goto_66

    :cond_62
    invoke-virtual {p0, v7}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v2

    :goto_66
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->parseLocalName(C)Ljava/lang/String;

    move-result-object v2

    goto :goto_74

    :cond_6b
    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v2, v5

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/4 v2, 0x0

    move-object v9, v2

    move-object v2, p1

    move-object p1, v9

    :goto_74
    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v5, v6, :cond_83

    iget-object v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v7, v5, 0x1

    iput v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v5, v6, v5

    goto :goto_87

    :cond_83
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v5

    :goto_87
    if-gt v5, v3, :cond_8d

    invoke-virtual {p0, v4, v5}, Lcom/ctc/wstx/sr/StreamScanner;->getNextInCurrAfterWS(Ljava/lang/String;C)C

    move-result v5

    :cond_8d
    const/16 v6, 0x3d

    if-eq v5, v6, :cond_96

    const-string v6, " expected \'=\'"

    invoke-virtual {p0, v5, v6}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_96
    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v5, v6, :cond_a5

    iget-object v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v7, v5, 0x1

    iput v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v5, v6, v5

    goto :goto_a9

    :cond_a5
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v5

    :goto_a9
    if-gt v5, v3, :cond_af

    invoke-virtual {p0, v4, v5}, Lcom/ctc/wstx/sr/StreamScanner;->getNextInCurrAfterWS(Ljava/lang/String;C)C

    move-result v5

    :cond_af
    const/16 v3, 0x22

    if-eq v5, v3, :cond_bc

    const/16 v3, 0x27

    if-eq v5, v3, :cond_bc

    const-string v3, " in start tag Expected a quote"

    invoke-virtual {p0, v5, v3}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_bc
    sget-object v3, Lcom/ctc/wstx/sr/BasicStreamReader;->sPrefixXmlns:Ljava/lang/String;

    if-ne p1, v3, :cond_e2

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/sr/AttributeCollector;->getNsBuilder(Ljava/lang/String;)Lcom/ctc/wstx/util/TextBuilder;

    move-result-object p1

    if-nez p1, :cond_dd

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Duplicate declaration for namespace prefix \'"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\'."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    return v1

    :cond_dd
    invoke-virtual {p1}, Lcom/ctc/wstx/util/TextBuilder;->getCharSize()I

    move-result v1

    goto :goto_f7

    :cond_e2
    const/4 v1, -0x1

    if-ne v2, v3, :cond_f3

    if-nez p1, :cond_f3

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/AttributeCollector;->getDefaultNsBuilder()Lcom/ctc/wstx/util/TextBuilder;

    move-result-object p1

    if-nez p1, :cond_f7

    const-string v2, "Duplicate default namespace declaration."

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    goto :goto_f7

    :cond_f3
    invoke-virtual {v0, p1, v2}, Lcom/ctc/wstx/sr/AttributeCollector;->getAttrBuilder(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/util/TextBuilder;

    move-result-object p1

    :cond_f7
    :goto_f7
    invoke-direct {p0, v5, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->parseAttrValue(CLcom/ctc/wstx/util/TextBuilder;)V

    iget-boolean v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mXml11:Z

    if-nez v2, :cond_10b

    if-ltz v1, :cond_10b

    invoke-virtual {p1}, Lcom/ctc/wstx/util/TextBuilder;->getCharSize()I

    move-result p1

    if-ne p1, v1, :cond_10b

    sget-object p1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NS_EMPTY:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_10b
    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge p1, v1, :cond_11b

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v2, p1, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char p1, v1, p1

    goto/16 :goto_2

    :cond_11b
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result p1

    goto/16 :goto_2
.end method

.method private final handleStartElem(C)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x4

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgNsEnabled:Z

    const/16 v1, 0x3e

    const/4 v2, 0x0

    const-string v3, " in start tag"

    const/4 v4, 0x0

    if-eqz v0, :cond_69

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->parseLocalName(C)Ljava/lang/String;

    move-result-object p1

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    const-string v6, "; expected an identifier"

    if-ge v0, v5, :cond_22

    iget-object v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v7, v0, 0x1

    iput v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v5, v0

    goto :goto_26

    :cond_22
    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    :goto_26
    const/16 v5, 0x3a

    if-ne v0, v5, :cond_5b

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v2, :cond_39

    iget-object v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v5, v0, 0x1

    iput v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v2, v0

    goto :goto_3d

    :cond_39
    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    :goto_3d
    iget-object v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->parseLocalName(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, p1, v0}, Lcom/ctc/wstx/sr/InputElementStack;->push(Ljava/lang/String;Ljava/lang/String;)V

    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge p1, v0, :cond_56

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v2, p1, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char p1, v0, p1

    :goto_54
    move v0, p1

    goto :goto_60

    :cond_56
    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result p1

    goto :goto_54

    :cond_5b
    iget-object v3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v3, v2, p1}, Lcom/ctc/wstx/sr/InputElementStack;->push(Ljava/lang/String;Ljava/lang/String;)V

    :goto_60
    if-ne v0, v1, :cond_64

    :goto_62
    const/4 p1, 0x0

    goto :goto_8c

    :cond_64
    invoke-direct {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->handleNsAttrs(C)Z

    move-result p1

    goto :goto_8c

    :cond_69
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->parseFullName(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Lcom/ctc/wstx/sr/InputElementStack;->push(Ljava/lang/String;Ljava/lang/String;)V

    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge p1, v0, :cond_81

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v2, p1, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char p1, v0, p1

    goto :goto_85

    :cond_81
    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result p1

    :goto_85
    if-ne p1, v1, :cond_88

    goto :goto_62

    :cond_88
    invoke-direct {p0, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->handleNonNsAttrs(C)Z

    move-result p1

    :goto_8c
    const/4 v0, 0x1

    if-nez p1, :cond_94

    iget v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrDepth:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrDepth:I

    :cond_94
    iput-boolean p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStEmptyElem:Z

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/InputElementStack;->resolveAndValidateElement()I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mVldContent:I

    const/4 v1, 0x3

    if-ne p1, v1, :cond_a2

    const/4 v4, 0x1

    :cond_a2
    iput-boolean v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mValidateText:Z

    return-void
.end method

.method private nextFromMultiDocState()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/16 v1, 0x8

    const/4 v2, 0x0

    const/4 v3, 0x7

    if-ne v0, v1, :cond_18

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mSecondaryToken:I

    if-ne v0, v3, :cond_10

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->handleMultiDocXmlDecl()V

    goto :goto_17

    :cond_10
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocXmlEncoding:Ljava/lang/String;

    iput v2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocXmlVersion:I

    iput v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDocStandalone:I

    :goto_17
    return v3

    :cond_18
    if-ne v0, v3, :cond_3d

    iput v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mParseState:I

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mSecondaryToken:I

    const/4 v1, 0x1

    if-ne v0, v3, :cond_27

    invoke-direct {p0, v1}, Lcom/ctc/wstx/sr/BasicStreamReader;->nextFromProlog(Z)Z

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    return v0

    :cond_27
    if-ne v0, v1, :cond_33

    const-string v0, " in start tag"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->handleRootElem(C)V

    return v1

    :cond_33
    const/16 v2, 0xb

    if-ne v0, v2, :cond_3d

    iput-boolean v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStDoctypeFound:Z

    invoke-direct {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->startDTD()V

    return v2

    :cond_3d
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Internal error: unexpected state; current event "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", sec. state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mSecondaryToken:I

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private nextFromProlog(Z)Z
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    const/4 v2, 0x4

    if-ge v0, v1, :cond_e

    iput v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    invoke-direct {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->skipToken()I

    move-result v0

    goto :goto_23

    :cond_e
    iget-wide v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    int-to-long v4, v3

    add-long/2addr v0, v4

    iput-wide v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputTotal:J

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    iput v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputRow:I

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    sub-int/2addr v3, v0

    iput v3, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputCol:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getNext()I

    move-result v0

    :goto_23
    const/16 v1, 0x20

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-gt v0, v1, :cond_6d

    if-ltz v0, :cond_6d

    const/16 v1, 0x100

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/BasicStreamReader;->hasConfigFlags(I)Z

    move-result v1

    if-eqz v1, :cond_4d

    const/4 p1, 0x6

    iput p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    int-to-char p1, v0

    invoke-direct {p0, p1, v4}, Lcom/ctc/wstx/sr/BasicStreamReader;->readSpacePrimary(CZ)Z

    move-result p1

    if-eqz p1, :cond_40

    iput v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    goto :goto_4c

    :cond_40
    iget-boolean p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgLazyParsing:Z

    if-eqz p1, :cond_47

    iput v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    goto :goto_4c

    :cond_47
    invoke-direct {p0, v4}, Lcom/ctc/wstx/sr/BasicStreamReader;->readSpaceSecondary(Z)V

    iput v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    :goto_4c
    return v3

    :cond_4d
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v0, v4

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextAfterWS()I

    move-result v0

    if-ltz v0, :cond_6d

    iget-wide v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    int-to-long v7, v1

    add-long/2addr v5, v7

    const-wide/16 v7, 0x1

    sub-long/2addr v5, v7

    iput-wide v5, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputTotal:J

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    iput v5, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputRow:I

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    sub-int/2addr v1, v5

    sub-int/2addr v1, v4

    iput v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputCol:I

    :cond_6d
    if-gez v0, :cond_75

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->handleEOF(Z)I

    iput v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mParseState:I

    return v4

    :cond_75
    const/16 v1, 0x3c

    const-string v2, " in epilog"

    const-string v5, " in prolog"

    if-eq v0, v1, :cond_8b

    if-eqz p1, :cond_81

    move-object v1, v5

    goto :goto_82

    :cond_81
    move-object v1, v2

    :goto_82
    const-string v6, "; expected \'<\'"

    invoke-virtual {v1, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_8b
    if-eqz p1, :cond_8f

    move-object v0, v5

    goto :goto_90

    :cond_8f
    move-object v0, v2

    :goto_90
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v0

    const/16 v1, 0x3f

    if-ne v0, v1, :cond_9f

    invoke-direct {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->readPIPrimary()I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    goto :goto_de

    :cond_9f
    const/16 v1, 0x21

    if-ne v0, v1, :cond_a7

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->nextFromPrologBang(Z)V

    goto :goto_de

    :cond_a7
    const/16 v1, 0x2f

    if-ne v0, v1, :cond_b8

    if-eqz p1, :cond_b2

    const-string p1, "Unexpected character combination \'</\' in prolog."

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_b2
    const-string p1, "Unexpected character combination \'</\' in epilog (extra close tag?)."

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    goto :goto_de

    :cond_b8
    const/16 v1, 0x3a

    if-eq v0, v1, :cond_d0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(C)Z

    move-result v1

    if-eqz v1, :cond_c3

    goto :goto_d0

    :cond_c3
    if-eqz p1, :cond_c6

    move-object v2, v5

    :cond_c6
    const-string p1, ", after \'<\'."

    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    goto :goto_de

    :cond_d0
    :goto_d0
    if-nez p1, :cond_d9

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->handleExtraRoot(C)I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    return v3

    :cond_d9
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->handleRootElem(C)V

    iput v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    :goto_de
    iget-boolean p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgLazyParsing:Z

    if-nez p1, :cond_eb

    iget p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge p1, v0, :cond_eb

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sr/BasicStreamReader;->finishToken(Z)V

    :cond_eb
    return v3
.end method

.method private nextFromPrologBang(Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getNext()I

    move-result v0

    const-string v1, " in prolog"

    if-gez v0, :cond_b

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedEOF(Ljava/lang/String;)V

    :cond_b
    const/4 v2, 0x1

    const/16 v3, 0x44

    if-ne v0, v3, :cond_5b

    const-string v0, "DOCTYPE"

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->checkKeyword(CLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2e

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unrecognized XML directive \'<!"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\' (misspelled DOCTYPE?)."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_2e
    const/16 v0, 0xb

    if-nez p1, :cond_4a

    iget-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->inputParsingModeDocuments()Z

    move-result p1

    if-eqz p1, :cond_45

    iget-boolean p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStDoctypeFound:Z

    if-nez p1, :cond_4a

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->handleMultiDocStart(I)I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    return-void

    :cond_45
    sget-object p1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_DTD_IN_EPILOG:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_4a
    iget-boolean p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStDoctypeFound:Z

    if-eqz p1, :cond_53

    sget-object p1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_DTD_DUP:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_53
    iput-boolean v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStDoctypeFound:Z

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    invoke-direct {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->startDTD()V

    return-void

    :cond_5b
    const/16 v3, 0x2d

    if-ne v0, v3, :cond_75

    if-eqz p1, :cond_62

    goto :goto_64

    :cond_62
    const-string v1, " in epilog"

    :goto_64
    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result p1

    if-eq p1, v3, :cond_6f

    const-string p1, " (malformed comment?)"

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_6f
    iput v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    const/4 p1, 0x5

    iput p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    return-void

    :cond_75
    const/16 p1, 0x5b

    if-ne v0, p1, :cond_86

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->peekNext()I

    move-result v0

    const/16 p1, 0x43

    if-ne v0, p1, :cond_86

    sget-object p1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_CDATA_IN_EPILOG:Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_86
    const-string p1, " after \'<!\' (malformed comment?)"

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    return-void
.end method

.method private final nextFromTree()I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    const/4 v2, 0x0

    const/16 v3, 0xc

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x4

    const/4 v7, 0x1

    if-ge v0, v1, :cond_22

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mVldContent:I

    if-ne v0, v4, :cond_1c

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    if-eq v0, v6, :cond_17

    if-ne v0, v3, :cond_1c

    :cond_17
    const-string v0, "Internal error: skipping validatable text"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_1c
    invoke-direct {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->skipToken()I

    move-result v0

    goto/16 :goto_c2

    :cond_22
    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    if-ne v1, v7, :cond_3a

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStEmptyElem:Z

    if-eqz v0, :cond_ad

    iput-boolean v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStEmptyElem:Z

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->validateEndElement()I

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mVldContent:I

    if-ne v0, v4, :cond_37

    const/4 v2, 0x1

    :cond_37
    iput-boolean v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mValidateText:Z

    return v5

    :cond_3a
    if-ne v1, v5, :cond_51

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->pop()Z

    move-result v0

    if-nez v0, :cond_ad

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->inputParsingModeFragment()Z

    move-result v0

    if-nez v0, :cond_ad

    invoke-direct {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->closeContentTree()I

    move-result v0

    return v0

    :cond_51
    if-ne v1, v3, :cond_ad

    if-gt v0, v5, :cond_ad

    iget-wide v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v8, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    int-to-long v9, v8

    add-long/2addr v0, v9

    iput-wide v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputTotal:J

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    iput v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputRow:I

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    sub-int v0, v8, v0

    iput v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputCol:I

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v8, v0, :cond_74

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v1, v8, 0x1

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v0, v8

    goto :goto_7a

    :cond_74
    const-string v0, " in CDATA section"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v0

    :goto_7a
    invoke-direct {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->readCDataPrimary(C)Z

    move-result v0

    if-eqz v0, :cond_89

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->size()I

    move-result v0

    if-lez v0, :cond_ad

    return v3

    :cond_89
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->size()I

    move-result v0

    if-nez v0, :cond_aa

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgLazyParsing:Z

    if-eqz v0, :cond_97

    const/4 v0, 0x1

    goto :goto_99

    :cond_97
    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mShortestTextSegment:I

    :goto_99
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->readCDataSecondary(I)Z

    move-result v0

    if-eqz v0, :cond_aa

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->size()I

    move-result v0

    if-lez v0, :cond_ad

    iput v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    return v3

    :cond_aa
    iput v5, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    return v3

    :cond_ad
    iget-wide v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    int-to-long v8, v3

    add-long/2addr v0, v8

    iput-wide v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputTotal:J

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    iput v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputRow:I

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    sub-int/2addr v3, v0

    iput v3, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputCol:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getNext()I

    move-result v0

    :goto_c2
    if-gez v0, :cond_d4

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_cf

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->throwUnexpectedEOF()V

    :cond_cf
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/BasicStreamReader;->handleEOF(Z)I

    move-result v0

    return v0

    :cond_d4
    :goto_d4
    const/16 v1, 0x26

    const/16 v3, 0x20

    if-ne v0, v1, :cond_148

    iput v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mWsStatus:I

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mVldContent:I

    const/16 v1, 0x9

    if-nez v0, :cond_e5

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/BasicStreamReader;->reportInvalidContent(I)V

    :cond_e5
    iget-boolean v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgReplaceEntities:Z

    if-nez v0, :cond_f3

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgTreatCharRefsAsEntities:Z

    if-eqz v0, :cond_ee

    goto :goto_f3

    :cond_ee
    invoke-virtual {p0, v7}, Lcom/ctc/wstx/sr/StreamScanner;->resolveCharOnlyEntity(Z)I

    move-result v0

    goto :goto_f7

    :cond_f3
    :goto_f3
    invoke-virtual {p0, v7}, Lcom/ctc/wstx/sr/StreamScanner;->fullyResolveEntity(Z)I

    move-result v0

    :goto_f7
    if-eqz v0, :cond_12b

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mVldContent:I

    if-gt v1, v7, :cond_102

    if-le v0, v3, :cond_102

    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sr/BasicStreamReader;->reportInvalidContent(I)V

    :cond_102
    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->resetInitialized()V

    const v2, 0xffff

    if-gt v0, v2, :cond_111

    int-to-char v0, v0

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/util/TextBuffer;->append(C)V

    goto :goto_128

    :cond_111
    const/high16 v2, 0x10000

    sub-int/2addr v0, v2

    shr-int/lit8 v2, v0, 0xa

    const v3, 0xd800

    add-int/2addr v2, v3

    int-to-char v2, v2

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/util/TextBuffer;->append(C)V

    and-int/lit16 v0, v0, 0x3ff

    const v2, 0xdc00

    add-int/2addr v0, v2

    int-to-char v0, v0

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/util/TextBuffer;->append(C)V

    :goto_128
    iput v7, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    return v6

    :cond_12b
    iget-boolean v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgReplaceEntities:Z

    if-eqz v0, :cond_13b

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgTreatCharRefsAsEntities:Z

    if-eqz v0, :cond_134

    goto :goto_13b

    :cond_134
    const-string v0, " in main document content"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v0

    goto :goto_d4

    :cond_13b
    :goto_13b
    iget-boolean v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgTreatCharRefsAsEntities:Z

    if-nez v0, :cond_145

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->resolveNonCharEntity()Lcom/ctc/wstx/ent/EntityDecl;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrEntity:Lcom/ctc/wstx/ent/EntityDecl;

    :cond_145
    iput v6, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    return v1

    :cond_148
    const/16 v1, 0x3c

    if-ne v0, v1, :cond_198

    const-string v1, " in start tag"

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v1

    const/16 v8, 0x3f

    if-ne v1, v8, :cond_162

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mVldContent:I

    if-nez v0, :cond_15d

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/BasicStreamReader;->reportInvalidContent(I)V

    :cond_15d
    invoke-direct {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->readPIPrimary()I

    move-result v0

    return v0

    :cond_162
    const/16 v8, 0x21

    if-ne v1, v8, :cond_172

    invoke-direct {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->nextFromTreeCommentOrCData()I

    move-result v0

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mVldContent:I

    if-nez v1, :cond_171

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->reportInvalidContent(I)V

    :cond_171
    return v0

    :cond_172
    const/16 v8, 0x2f

    if-ne v1, v8, :cond_17a

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->readEndElem()V

    return v5

    :cond_17a
    const/16 v8, 0x3a

    if-eq v1, v8, :cond_194

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(C)Z

    move-result v8

    if-eqz v8, :cond_185

    goto :goto_194

    :cond_185
    const/16 v8, 0x5b

    if-ne v1, v8, :cond_18e

    const-string v8, " in content after \'<\' (malformed <![CDATA[]] directive?)"

    invoke-virtual {p0, v1, v8}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_18e
    const-string v8, " in content after \'<\' (malformed start element?)."

    invoke-virtual {p0, v1, v8}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    goto :goto_198

    :cond_194
    :goto_194
    invoke-direct {p0, v1}, Lcom/ctc/wstx/sr/BasicStreamReader;->handleStartElem(C)V

    return v7

    :cond_198
    :goto_198
    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mVldContent:I

    if-gt v1, v5, :cond_1c3

    if-nez v1, :cond_1a9

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v1}, Lcom/ctc/wstx/sr/InputElementStack;->reallyValidating()Z

    move-result v1

    if-eqz v1, :cond_1a9

    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sr/BasicStreamReader;->reportInvalidContent(I)V

    :cond_1a9
    if-gt v0, v3, :cond_1b8

    int-to-char v0, v0

    invoke-direct {p0, v0, v2}, Lcom/ctc/wstx/sr/BasicStreamReader;->readSpacePrimary(CZ)Z

    move-result v0

    if-eqz v0, :cond_1b3

    goto :goto_1b4

    :cond_1b3
    const/4 v6, 0x1

    :goto_1b4
    iput v6, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    const/4 v0, 0x6

    return v0

    :cond_1b8
    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v1}, Lcom/ctc/wstx/sr/InputElementStack;->reallyValidating()Z

    move-result v1

    if-eqz v1, :cond_1c3

    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sr/BasicStreamReader;->reportInvalidContent(I)V

    :cond_1c3
    int-to-char v0, v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->readTextPrimary(C)Z

    move-result v0

    if-eqz v0, :cond_1cd

    iput v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    goto :goto_1e0

    :cond_1cd
    iget-boolean v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgCoalesceText:Z

    if-nez v0, :cond_1de

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->size()I

    move-result v0

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mShortestTextSegment:I

    if-lt v0, v1, :cond_1de

    iput v5, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    goto :goto_1e0

    :cond_1de
    iput v7, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    :goto_1e0
    return v6
.end method

.method private nextFromTreeCommentOrCData()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string v0, " in main document content"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v1

    const/16 v2, 0x5b

    if-ne v1, v2, :cond_28

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->checkCData()V

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v1, :cond_1c

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v1, v0

    goto :goto_22

    :cond_1c
    const-string v0, " in CDATA section"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    :goto_22
    invoke-direct {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->readCDataPrimary(C)Z

    const/16 v0, 0xc

    return v0

    :cond_28
    const/16 v2, 0x2d

    if-ne v1, v2, :cond_37

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    if-ne v0, v2, :cond_37

    const/4 v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    const/4 v0, 0x5

    return v0

    :cond_37
    const-string v0, "Unrecognized XML directive; expected CDATA or comment (\'<![CDATA[\' or \'<!--\')."

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method private final parseAttrValue(CLcom/ctc/wstx/util/TextBuilder;)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/ctc/wstx/util/TextBuilder;->getCharBuffer()[C

    move-result-object v0

    invoke-virtual {p2}, Lcom/ctc/wstx/util/TextBuilder;->getCharSize()I

    move-result v1

    iget-object v2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v2}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxAttributeSize()I

    move-result v8

    invoke-direct {p0, v0, v1, v8}, Lcom/ctc/wstx/sr/BasicStreamReader;->_outputLimit([CII)I

    move-result v2

    iget-object v9, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    move-object v5, v0

    move v6, v1

    :goto_16
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    const-string v4, " in attribute value"

    if-ge v0, v3, :cond_27

    iget-object v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v7, v0, 0x1

    iput v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v3, v0

    goto :goto_2b

    :cond_27
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v0

    :goto_2b
    const/16 v3, 0x27

    if-gt v0, v3, :cond_b0

    const/16 v3, 0x20

    const/4 v7, 0x1

    if-ge v0, v3, :cond_5e

    const/16 v10, 0xa

    if-ne v0, v10, :cond_3c

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->markLF()V

    goto :goto_5a

    :cond_3c
    const/16 v11, 0xd

    if-ne v0, v11, :cond_53

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-eqz v0, :cond_4f

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v0

    if-eq v0, v10, :cond_4f

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v0, v7

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    :cond_4f
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->markLF()V

    goto :goto_5a

    :cond_53
    const/16 v4, 0x9

    if-eq v0, v4, :cond_5a

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    :cond_5a
    :goto_5a
    const/16 v0, 0x20

    :cond_5c
    :goto_5c
    move-object v3, p0

    goto :goto_b8

    :cond_5e
    if-ne v0, p1, :cond_68

    iget-object v3, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    if-ne v3, v9, :cond_5c

    invoke-virtual {p2, v6}, Lcom/ctc/wstx/util/TextBuilder;->setBufferSize(I)V

    return-void

    :cond_68
    const/16 v3, 0x26

    if-ne v0, v3, :cond_5c

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->inputInBuffer()I

    move-result v0

    const/4 v3, 0x3

    if-lt v0, v3, :cond_7a

    invoke-virtual {p0, v7}, Lcom/ctc/wstx/sr/StreamScanner;->resolveSimpleEntity(Z)I

    move-result v0

    if-eqz v0, :cond_7a

    goto :goto_82

    :cond_7a
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->fullyResolveEntity(Z)I

    move-result v0

    if-nez v0, :cond_82

    goto :goto_16

    :cond_82
    :goto_82
    const v3, 0xffff

    if-gt v0, v3, :cond_89

    int-to-char v0, v0

    goto :goto_5c

    :cond_89
    const/high16 v3, 0x10000

    sub-int/2addr v0, v3

    if-lt v6, v2, :cond_9b

    sub-int v7, v6, v1

    move-object v3, p0

    move-object v4, p2

    invoke-direct/range {v3 .. v8}, Lcom/ctc/wstx/sr/BasicStreamReader;->_checkAttributeLimit(Lcom/ctc/wstx/util/TextBuilder;[CIII)[C

    move-result-object v5

    invoke-direct {p0, v5, v1, v8}, Lcom/ctc/wstx/sr/BasicStreamReader;->_outputLimit([CII)I

    move-result v2

    goto :goto_9c

    :cond_9b
    move-object v3, p0

    :goto_9c
    add-int/lit8 v4, v6, 0x1

    shr-int/lit8 v7, v0, 0xa

    const v10, 0xd800

    add-int/2addr v7, v10

    int-to-char v7, v7

    aput-char v7, v5, v6

    and-int/lit16 v0, v0, 0x3ff

    const v6, 0xdc00

    add-int/2addr v0, v6

    int-to-char v0, v0

    move v6, v4

    goto :goto_b8

    :cond_b0
    move-object v3, p0

    const/16 v7, 0x3c

    if-ne v0, v7, :cond_b8

    invoke-virtual {p0, v0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_b8
    :goto_b8
    if-lt v6, v2, :cond_c7

    sub-int v7, v6, v1

    move-object v4, p2

    invoke-direct/range {v3 .. v8}, Lcom/ctc/wstx/sr/BasicStreamReader;->_checkAttributeLimit(Lcom/ctc/wstx/util/TextBuilder;[CIII)[C

    move-result-object p2

    invoke-direct {p0, p2, v1, v8}, Lcom/ctc/wstx/sr/BasicStreamReader;->_outputLimit([CII)I

    move-result v2

    move-object v5, p2

    goto :goto_c8

    :cond_c7
    move-object v4, p2

    :goto_c8
    add-int/lit8 p2, v6, 0x1

    aput-char v0, v5, v6

    move v6, p2

    move-object p2, v4

    goto/16 :goto_16
.end method

.method private readAndWriteCData(Ljava/io/Writer;)I
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x3

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    const-string v2, " in CDATA section"

    if-ge v0, v1, :cond_14

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v1, v0

    goto :goto_18

    :cond_14
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v0

    :goto_18
    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_1a
    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    :goto_1e
    const/16 v6, 0x20

    const/4 v7, 0x2

    if-lt v0, v6, :cond_6a

    const/16 v6, 0x5d

    if-ne v0, v6, :cond_c6

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v0, v4

    sub-int/2addr v0, v5

    if-lez v0, :cond_33

    iget-object v8, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    invoke-virtual {p1, v8, v4, v0}, Ljava/io/Writer;->write([CII)V

    add-int/2addr v3, v0

    :cond_33
    move v0, v3

    const/4 v3, 0x0

    :goto_35
    add-int/lit8 v4, v3, 0x1

    iget v8, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v9, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v8, v9, :cond_46

    iget-object v9, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v10, v8, 0x1

    iput v10, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v8, v9, v8

    goto :goto_4a

    :cond_46
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v8

    :goto_4a
    if-eq v8, v6, :cond_68

    if-lt v4, v7, :cond_53

    const/16 v7, 0x3e

    if-ne v8, v7, :cond_53

    goto :goto_54

    :cond_53
    const/4 v5, 0x0

    :goto_54
    if-eqz v5, :cond_58

    add-int/lit8 v4, v3, -0x1

    :cond_58
    move v3, v0

    :goto_59
    if-lez v4, :cond_63

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {p1, v6}, Ljava/io/Writer;->write(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_59

    :cond_63
    if-eqz v5, :cond_66

    return v3

    :cond_66
    move v0, v8

    goto :goto_1a

    :cond_68
    move v3, v4

    goto :goto_35

    :cond_6a
    const/16 v6, 0xa

    if-ne v0, v6, :cond_72

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->markLF()V

    goto :goto_c6

    :cond_72
    const/16 v8, 0xd

    if-ne v0, v8, :cond_bf

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v8, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v0, v8, :cond_8c

    sub-int/2addr v0, v4

    if-lez v0, :cond_85

    iget-object v8, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    invoke-virtual {p1, v8, v4, v0}, Ljava/io/Writer;->write([CII)V

    add-int/2addr v3, v0

    :cond_85
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v0

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    goto :goto_94

    :cond_8c
    iget-object v8, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v9, v0, 0x1

    iput v9, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v8, v0

    :goto_94
    if-ne v0, v6, :cond_ab

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-eqz v0, :cond_bb

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v0, v7

    sub-int/2addr v0, v4

    if-lez v0, :cond_a6

    iget-object v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    invoke-virtual {p1, v6, v4, v0}, Ljava/io/Writer;->write([CII)V

    add-int/2addr v3, v0

    :cond_a6
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v4, v0, -0x1

    goto :goto_bb

    :cond_ab
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v7, v0, -0x1

    iput v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-boolean v7, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-eqz v7, :cond_bb

    iget-object v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v0, v0, -0x2

    aput-char v6, v7, v0

    :cond_bb
    :goto_bb
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->markLF()V

    goto :goto_c6

    :cond_bf
    const/16 v6, 0x9

    if-eq v0, v6, :cond_c6

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    :cond_c6
    :goto_c6
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v0, v6, :cond_dc

    sub-int/2addr v0, v4

    if-lez v0, :cond_d5

    iget-object v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    invoke-virtual {p1, v6, v4, v0}, Ljava/io/Writer;->write([CII)V

    add-int/2addr v3, v0

    :cond_d5
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v0

    const/4 v4, 0x0

    goto/16 :goto_1e

    :cond_dc
    iget-object v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v7, v0, 0x1

    iput v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v6, v0

    goto/16 :goto_1e
.end method

.method private readAndWriteCoalesced(Ljava/io/Writer;Z)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x4

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_5
    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v2, v3, :cond_12

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->loadMore()Z

    move-result v2

    if-nez v2, :cond_12

    goto :goto_52

    :cond_12
    iget-object v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v2, v2, v3

    const/16 v4, 0x3c

    if-ne v2, v4, :cond_4c

    iget p2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    sub-int/2addr p2, v3

    const/4 v2, 0x3

    if-ge p2, v2, :cond_29

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->ensureInput(I)Z

    move-result p2

    if-nez p2, :cond_29

    goto :goto_52

    :cond_29
    iget-object p2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v3, v2, 0x1

    aget-char v3, p2, v3

    const/16 v4, 0x21

    if-ne v3, v4, :cond_52

    add-int/lit8 v3, v2, 0x2

    aget-char p2, p2, v3

    const/16 v3, 0x5b

    if-eq p2, v3, :cond_3e

    goto :goto_52

    :cond_3e
    add-int/lit8 v2, v2, 0x3

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->checkCData()V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->readAndWriteCData(Ljava/io/Writer;)I

    move-result p2

    add-int/2addr v1, p2

    const/4 p2, 0x1

    goto :goto_5

    :cond_4c
    const/16 v3, 0x26

    if-ne v2, v3, :cond_53

    if-nez p2, :cond_53

    :cond_52
    :goto_52
    return v1

    :cond_53
    invoke-direct {p0, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->readAndWriteText(Ljava/io/Writer;)I

    move-result p2

    add-int/2addr v1, p2

    const/4 p2, 0x0

    goto :goto_5
.end method

.method private readAndWriteText(Ljava/io/Writer;)I
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x3

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_7
    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    const-string v6, " in document text content"

    const/4 v7, 0x1

    if-lt v4, v5, :cond_21

    sub-int/2addr v4, v1

    if-lez v4, :cond_19

    iget-object v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    invoke-virtual {p1, v5, v1, v4}, Ljava/io/Writer;->write([CII)V

    add-int/2addr v3, v4

    :cond_19
    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v1

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v4, v7

    goto :goto_2c

    :cond_21
    iget-object v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v8, v4, 0x1

    iput v8, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v4, v5, v4

    move v12, v4

    move v4, v1

    move v1, v12

    :goto_2c
    const/16 v5, 0x3f

    if-ge v1, v5, :cond_13e

    const/16 v5, 0x20

    const/4 v8, 0x2

    if-ge v1, v5, :cond_b3

    const/16 v5, 0xa

    if-ne v1, v5, :cond_3e

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->markLF()V

    goto/16 :goto_13e

    :cond_3e
    const/16 v9, 0xd

    if-ne v1, v9, :cond_aa

    iget v9, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v10, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v9, v10, :cond_4a

    const/4 v10, 0x1

    goto :goto_4b

    :cond_4a
    const/4 v10, 0x0

    :goto_4b
    if-eqz v10, :cond_5e

    sub-int/2addr v9, v4

    sub-int/2addr v9, v7

    if-lez v9, :cond_57

    iget-object v11, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    invoke-virtual {p1, v11, v4, v9}, Ljava/io/Writer;->write([CII)V

    add-int/2addr v3, v9

    :cond_57
    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v4

    iget v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    goto :goto_69

    :cond_5e
    iget-object v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v11, v9, 0x1

    iput v11, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v6, v6, v9

    move v12, v6

    move v6, v4

    move v4, v12

    :goto_69
    if-ne v4, v5, :cond_86

    iget-boolean v4, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-eqz v4, :cond_80

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v1, v6

    sub-int/2addr v1, v8

    if-lez v1, :cond_7b

    iget-object v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    invoke-virtual {p1, v4, v6, v1}, Ljava/io/Writer;->write([CII)V

    add-int/2addr v3, v1

    :cond_7b
    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v6, v1, -0x1

    goto :goto_a4

    :cond_80
    if-eqz v10, :cond_a4

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V

    goto :goto_a4

    :cond_86
    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v7, v4, -0x1

    iput v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    if-eqz v10, :cond_9a

    iget-boolean v4, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-eqz v4, :cond_94

    const/16 v1, 0xa

    :cond_94
    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_a4

    :cond_9a
    iget-boolean v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-eqz v1, :cond_a4

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v4, v4, -0x2

    aput-char v5, v1, v4

    :cond_a4
    :goto_a4
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->markLF()V

    move v1, v6

    goto/16 :goto_7

    :cond_aa
    const/16 v5, 0x9

    if-eq v1, v5, :cond_13e

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto/16 :goto_13e

    :cond_b3
    const/16 v5, 0x3c

    if-ne v1, v5, :cond_b8

    goto :goto_e6

    :cond_b8
    const/16 v5, 0x26

    if-ne v1, v5, :cond_11b

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v1, v7

    sub-int/2addr v1, v4

    if-lez v1, :cond_c8

    iget-object v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    invoke-virtual {p1, v5, v4, v1}, Ljava/io/Writer;->write([CII)V

    add-int/2addr v3, v1

    :cond_c8
    iget-boolean v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgReplaceEntities:Z

    if-eqz v1, :cond_de

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v1, v4

    if-lt v1, v0, :cond_d9

    invoke-virtual {p0, v7}, Lcom/ctc/wstx/sr/StreamScanner;->resolveSimpleEntity(Z)I

    move-result v1

    if-nez v1, :cond_f5

    :cond_d9
    invoke-virtual {p0, v7}, Lcom/ctc/wstx/sr/StreamScanner;->fullyResolveEntity(Z)I

    move-result v1

    goto :goto_f5

    :cond_de
    invoke-virtual {p0, v7}, Lcom/ctc/wstx/sr/StreamScanner;->resolveCharOnlyEntity(Z)I

    move-result v1

    if-nez v1, :cond_f5

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    :goto_e6
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v0, v7

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v0, v4

    if-lez v0, :cond_f4

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    invoke-virtual {p1, v1, v4, v0}, Ljava/io/Writer;->write([CII)V

    add-int/2addr v3, v0

    :cond_f4
    return v3

    :cond_f5
    :goto_f5
    if-eqz v1, :cond_117

    const v4, 0xffff

    if-gt v1, v4, :cond_fe

    :goto_fc
    int-to-char v1, v1

    goto :goto_112

    :cond_fe
    const/high16 v4, 0x10000

    sub-int/2addr v1, v4

    shr-int/lit8 v4, v1, 0xa

    const v5, 0xd800

    add-int/2addr v4, v5

    int-to-char v4, v4

    invoke-virtual {p1, v4}, Ljava/io/Writer;->write(I)V

    and-int/lit16 v1, v1, 0x3ff

    const v4, 0xdc00

    add-int/2addr v1, v4

    goto :goto_fc

    :goto_112
    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V

    add-int/lit8 v3, v3, 0x1

    :cond_117
    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    goto/16 :goto_7

    :cond_11b
    const/16 v5, 0x3e

    if-ne v1, v5, :cond_13e

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    if-lt v1, v8, :cond_13e

    iget-object v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v6, v1, -0x2

    aget-char v6, v5, v6

    const/16 v7, 0x5d

    if-ne v6, v7, :cond_13e

    add-int/lit8 v6, v1, -0x1

    aget-char v6, v5, v6

    if-ne v6, v7, :cond_13e

    sub-int/2addr v1, v4

    if-lez v1, :cond_139

    invoke-virtual {p1, v5, v4, v1}, Ljava/io/Writer;->write([CII)V

    :cond_139
    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_BRACKET_IN_TEXT:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_13e
    :goto_13e
    move v1, v4

    goto/16 :goto_7
.end method

.method private final readCDataPrimary(C)Z
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/16 v2, 0x20

    if-gt p1, v2, :cond_8

    const/4 v3, 0x0

    goto :goto_9

    :cond_8
    const/4 v3, 0x2

    :goto_9
    iput v3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mWsStatus:I

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iget-object v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v6, v3, -0x1

    move v7, v3

    :goto_14
    const/4 v8, 0x1

    if-ge p1, v2, :cond_48

    const/16 v9, 0xa

    if-ne p1, v9, :cond_1f

    invoke-virtual {p0, v7}, Lcom/ctc/wstx/sr/StreamScanner;->markLF(I)V

    goto :goto_73

    :cond_1f
    const/16 v10, 0xd

    if-ne p1, v10, :cond_40

    if-lt v7, v4, :cond_28

    :goto_25
    add-int/lit8 v7, v7, -0x1

    goto :goto_75

    :cond_28
    iget-boolean p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-eqz p1, :cond_36

    aget-char p1, v5, v7

    if-ne p1, v9, :cond_31

    goto :goto_25

    :cond_31
    add-int/lit8 p1, v7, -0x1

    aput-char v9, v5, p1

    goto :goto_3c

    :cond_36
    aget-char p1, v5, v7

    if-ne p1, v9, :cond_3c

    add-int/lit8 v7, v7, 0x1

    :cond_3c
    :goto_3c
    invoke-virtual {p0, v7}, Lcom/ctc/wstx/sr/StreamScanner;->markLF(I)V

    goto :goto_73

    :cond_40
    const/16 v9, 0x9

    if-eq p1, v9, :cond_73

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_73

    :cond_48
    const/16 v9, 0x5d

    if-ne p1, v9, :cond_73

    add-int/lit8 p1, v7, 0x1

    if-lt p1, v4, :cond_51

    goto :goto_25

    :cond_51
    aget-char v10, v5, v7

    if-ne v10, v9, :cond_73

    :cond_55
    move v7, p1

    if-lt v7, v4, :cond_5b

    add-int/lit8 v7, v7, -0x2

    goto :goto_73

    :cond_5b
    add-int/lit8 p1, v7, 0x1

    aget-char v10, v5, v7

    const/16 v11, 0x3e

    if-ne v10, v11, :cond_71

    iput p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v3, v3, 0x2

    sub-int/2addr p1, v3

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0, v5, v6, p1}, Lcom/ctc/wstx/util/TextBuffer;->resetWithShared([CII)V

    const/4 p1, 0x3

    iput p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    return v8

    :cond_71
    if-eq v10, v9, :cond_55

    :cond_73
    :goto_73
    if-lt v7, v4, :cond_92

    :goto_75
    iput v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v7, v6

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {p1, v5, v6, v7}, Lcom/ctc/wstx/util/TextBuffer;->resetWithShared([CII)V

    iget-boolean p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgCoalesceText:Z

    if-nez p1, :cond_8f

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {p1}, Lcom/ctc/wstx/util/TextBuffer;->size()I

    move-result p1

    iget v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mShortestTextSegment:I

    if-ge p1, v2, :cond_8c

    goto :goto_8f

    :cond_8c
    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    goto :goto_91

    :cond_8f
    :goto_8f
    iput v8, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    :goto_91
    return v1

    :cond_92
    add-int/lit8 p1, v7, 0x1

    aget-char v7, v5, v7

    move v12, v7

    move v7, p1

    move p1, v12

    goto/16 :goto_14
.end method

.method private readComment()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    move v3, v2

    :goto_7
    if-ge v3, v1, :cond_5f

    add-int/lit8 v4, v3, 0x1

    aget-char v5, v0, v3

    const/16 v6, 0x2d

    if-le v5, v6, :cond_12

    goto :goto_45

    :cond_12
    const/16 v7, 0x20

    if-ge v5, v7, :cond_3a

    const/16 v6, 0xa

    if-ne v5, v6, :cond_1e

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->markLF(I)V

    goto :goto_45

    :cond_1e
    const/16 v7, 0xd

    if-ne v5, v7, :cond_32

    iget-boolean v5, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-nez v5, :cond_5f

    if-ge v4, v1, :cond_5f

    aget-char v5, v0, v4

    if-ne v5, v6, :cond_2e

    add-int/lit8 v4, v3, 0x2

    :cond_2e
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->markLF(I)V

    goto :goto_45

    :cond_32
    const/16 v3, 0x9

    if-eq v5, v3, :cond_45

    invoke-virtual {p0, v5}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_45

    :cond_3a
    if-ne v5, v6, :cond_45

    add-int/lit8 v5, v3, 0x2

    if-lt v5, v1, :cond_41

    goto :goto_5f

    :cond_41
    aget-char v7, v0, v4

    if-eq v7, v6, :cond_47

    :cond_45
    :goto_45
    move v3, v4

    goto :goto_7

    :cond_47
    aget-char v1, v0, v5

    const/16 v5, 0x3e

    if-eq v1, v5, :cond_52

    const-string v1, "String \'--\' not allowed in comment (missing \'>\'?)"

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_52
    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    sub-int/2addr v4, v2

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v1, v0, v2, v4}, Lcom/ctc/wstx/util/TextBuffer;->resetWithShared([CII)V

    add-int/lit8 v3, v3, 0x3

    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    return-void

    :cond_5f
    :goto_5f
    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    sub-int/2addr v3, v2

    invoke-virtual {v1, v0, v2, v3}, Lcom/ctc/wstx/util/TextBuffer;->resetWithCopy([CII)V

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->readComment2(Lcom/ctc/wstx/util/TextBuffer;)V

    return-void
.end method

.method private readComment2(Lcom/ctc/wstx/util/TextBuffer;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegment()[C

    move-result-object v0

    invoke-virtual {p1}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegmentSize()I

    move-result p1

    array-length v1, v0

    :goto_9
    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    const-string v4, " in comment"

    if-ge v2, v3, :cond_1a

    iget-object v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v5, v2, 0x1

    iput v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v2, v3, v2

    goto :goto_1e

    :cond_1a
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v2

    :goto_1e
    const/16 v3, 0x20

    const/4 v5, 0x0

    if-ge v2, v3, :cond_58

    const/16 v3, 0xa

    if-ne v2, v3, :cond_2b

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->markLF()V

    goto :goto_7d

    :cond_2b
    const/16 v4, 0xd

    if-ne v2, v4, :cond_50

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    move-result v4

    if-eqz v4, :cond_4b

    iget-boolean v4, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-nez v4, :cond_48

    if-lt p1, v1, :cond_43

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {p1}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v0

    array-length v1, v0

    const/4 p1, 0x0

    :cond_43
    add-int/lit8 v4, p1, 0x1

    aput-char v2, v0, p1

    move p1, v4

    :cond_48
    :goto_48
    const/16 v2, 0xa

    goto :goto_7d

    :cond_4b
    iget-boolean v4, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-eqz v4, :cond_7d

    goto :goto_48

    :cond_50
    const/16 v3, 0x9

    if-eq v2, v3, :cond_7d

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_7d

    :cond_58
    const/16 v3, 0x2d

    if-ne v2, v3, :cond_7d

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v2

    if-ne v2, v3, :cond_75

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    const/16 v1, 0x3e

    if-eq v0, v1, :cond_6f

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_HYPHENS_IN_COMMENT:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_6f
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/TextBuffer;->setCurrentLength(I)V

    return-void

    :cond_75
    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/16 v2, 0x2d

    :cond_7d
    :goto_7d
    if-lt p1, v1, :cond_9c

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {p1}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object p1

    array-length v0, p1

    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v1}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxTextLength()J

    move-result-wide v8

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->size()I

    move-result v1

    int-to-long v10, v1

    const-string v7, "Text size"

    move-object v6, p0

    invoke-virtual/range {v6 .. v11}, Lcom/ctc/wstx/sr/StreamScanner;->verifyLimit(Ljava/lang/String;JJ)V

    move v1, v0

    move-object v0, p1

    goto :goto_9d

    :cond_9c
    move v5, p1

    :goto_9d
    add-int/lit8 p1, v5, 0x1

    aput-char v2, v0, v5

    goto/16 :goto_9
.end method

.method private final readIndentation(CI)I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v2, p2, -0x1

    add-int/lit8 v3, p2, 0x1

    aget-char v4, v1, p2

    const/16 v5, 0x3c

    const/4 v6, 0x1

    const/16 v7, 0x20

    if-eq v4, v7, :cond_19

    const/16 v8, 0x9

    if-ne v4, v8, :cond_16

    goto :goto_19

    :cond_16
    if-eq v4, v5, :cond_30

    goto :goto_51

    :cond_19
    :goto_19
    if-ne v4, v7, :cond_1c

    goto :goto_1e

    :cond_1c
    const/16 v7, 0x8

    :goto_1e
    add-int/2addr v7, v3

    if-le v7, v0, :cond_22

    move v7, v0

    :cond_22
    move p2, v3

    if-lt p2, v7, :cond_28

    add-int/lit8 p2, p2, -0x1

    goto :goto_51

    :cond_28
    add-int/lit8 v3, p2, 0x1

    aget-char v8, v1, p2

    if-eq v8, v4, :cond_22

    if-ne v8, v5, :cond_51

    :cond_30
    const/4 p2, -0x1

    if-ge v3, v0, :cond_50

    aget-char v0, v1, v3

    const/16 v5, 0x21

    if-eq v0, v5, :cond_50

    add-int/2addr v3, p2

    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    sub-int/2addr v3, v2

    sub-int/2addr v3, v6

    invoke-virtual {p1, v3, v4}, Lcom/ctc/wstx/util/TextBuffer;->resetWithIndentation(IC)V

    iget p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCheckIndentation:I

    const/16 v0, 0x28

    if-ge p1, v0, :cond_4d

    add-int/lit8 p1, p1, 0x10

    iput p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCheckIndentation:I

    :cond_4d
    iput v6, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mWsStatus:I

    return p2

    :cond_50
    add-int/2addr p2, v3

    :cond_51
    :goto_51
    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCheckIndentation:I

    sub-int/2addr v0, v6

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCheckIndentation:I

    const/16 v0, 0xd

    if-ne p1, v0, :cond_5e

    const/16 p1, 0xa

    aput-char p1, v1, v2

    :cond_5e
    return p2
.end method

.method private readPI()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    move v3, v0

    :goto_7
    if-ge v3, v2, :cond_57

    add-int/lit8 v4, v3, 0x1

    aget-char v5, v1, v3

    const/16 v6, 0x20

    if-ge v5, v6, :cond_36

    const/16 v6, 0xa

    if-ne v5, v6, :cond_19

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->markLF(I)V

    goto :goto_2c

    :cond_19
    const/16 v7, 0xd

    if-ne v5, v7, :cond_2e

    if-ge v4, v2, :cond_57

    iget-boolean v5, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-nez v5, :cond_57

    aget-char v5, v1, v4

    if-ne v5, v6, :cond_29

    add-int/lit8 v4, v3, 0x2

    :cond_29
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->markLF(I)V

    :cond_2c
    :goto_2c
    move v3, v4

    goto :goto_7

    :cond_2e
    const/16 v3, 0x9

    if-eq v5, v3, :cond_2c

    invoke-virtual {p0, v5}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_2c

    :cond_36
    const/16 v3, 0x3f

    if-ne v5, v3, :cond_2c

    :goto_3a
    if-lt v4, v2, :cond_3f

    add-int/lit8 v3, v4, -0x1

    goto :goto_57

    :cond_3f
    add-int/lit8 v5, v4, 0x1

    aget-char v6, v1, v4

    const/16 v7, 0x3e

    if-ne v6, v7, :cond_52

    iput v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    sub-int/2addr v5, v0

    add-int/lit8 v5, v5, -0x2

    invoke-virtual {v2, v1, v0, v5}, Lcom/ctc/wstx/util/TextBuffer;->resetWithShared([CII)V

    return-void

    :cond_52
    if-eq v6, v3, :cond_55

    goto :goto_2c

    :cond_55
    move v4, v5

    goto :goto_3a

    :cond_57
    :goto_57
    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    sub-int/2addr v3, v0

    invoke-virtual {v2, v1, v0, v3}, Lcom/ctc/wstx/util/TextBuffer;->resetWithCopy([CII)V

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->readPI2(Lcom/ctc/wstx/util/TextBuffer;)V

    return-void
.end method

.method private readPI2(Lcom/ctc/wstx/util/TextBuffer;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p1}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegment()[C

    move-result-object v3

    invoke-virtual {p1}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegmentSize()I

    move-result v4

    :goto_e
    const-string v5, " in processing instruction"

    if-lt v2, v1, :cond_1b

    invoke-virtual {p0, v5}, Lcom/ctc/wstx/sr/StreamScanner;->loadMoreFromCurrent(Ljava/lang/String;)Z

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    :cond_1b
    add-int/lit8 v6, v2, 0x1

    aget-char v2, v0, v2

    const/16 v7, 0x20

    const/4 v8, 0x0

    if-ge v2, v7, :cond_67

    const/16 v5, 0xa

    if-ne v2, v5, :cond_2d

    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sr/StreamScanner;->markLF(I)V

    goto/16 :goto_a8

    :cond_2d
    const/16 v7, 0xd

    if-ne v2, v7, :cond_5f

    iput v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    move-result v0

    if-eqz v0, :cond_4f

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-nez v0, :cond_4c

    array-length v0, v3

    if-lt v4, v0, :cond_47

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v3

    const/4 v4, 0x0

    :cond_47
    add-int/lit8 v0, v4, 0x1

    aput-char v2, v3, v4

    move v4, v0

    :cond_4c
    :goto_4c
    const/16 v2, 0xa

    goto :goto_54

    :cond_4f
    iget-boolean v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-eqz v0, :cond_54

    goto :goto_4c

    :cond_54
    :goto_54
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    move v7, v2

    move v2, v0

    move-object v0, v1

    move v1, v5

    goto :goto_aa

    :cond_5f
    const/16 v5, 0x9

    if-eq v2, v5, :cond_a8

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_a8

    :cond_67
    const/16 v7, 0x3f

    if-ne v2, v7, :cond_a8

    iput v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    :goto_6d
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v1, :cond_7c

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v1, v0

    goto :goto_80

    :cond_7c
    invoke-virtual {p0, v5}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    :goto_80
    const/16 v1, 0x3e

    if-ne v0, v1, :cond_88

    invoke-virtual {p1, v4}, Lcom/ctc/wstx/util/TextBuffer;->setCurrentLength(I)V

    return-void

    :cond_88
    if-ne v0, v7, :cond_99

    array-length v1, v3

    if-lt v4, v1, :cond_93

    invoke-virtual {p1}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v1

    move-object v3, v1

    const/4 v4, 0x0

    :cond_93
    add-int/lit8 v1, v4, 0x1

    aput-char v0, v3, v4

    move v4, v1

    goto :goto_6d

    :cond_99
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    move v9, v2

    move v2, v0

    move-object v0, v1

    move v1, v9

    goto :goto_aa

    :cond_a8
    :goto_a8
    move v7, v2

    move v2, v6

    :goto_aa
    array-length v5, v3

    if-lt v4, v5, :cond_b2

    invoke-virtual {p1}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v3

    goto :goto_b3

    :cond_b2
    move v8, v4

    :goto_b3
    add-int/lit8 v4, v8, 0x1

    aput-char v7, v3, v8

    goto/16 :goto_e
.end method

.method private final readPIPrimary()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->parseFullName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_11

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_WF_PI_MISSING_TARGET:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_11
    const-string v1, "xml"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3e

    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v1}, Lcom/ctc/wstx/api/ReaderConfig;->inputParsingModeDocuments()Z

    move-result v1

    if-nez v1, :cond_27

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_WF_PI_XML_TARGET:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_27
    const-string v0, " in xml declaration"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    invoke-static {v0}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v1

    if-nez v1, :cond_38

    const-string v1, "expected a space in xml declaration after \'xml\'"

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_38
    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->handleMultiDocStart(I)I

    move-result v0

    return v0

    :cond_3e
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    const-string v2, " in processing instruction"

    if-ge v0, v1, :cond_4f

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v1, v0

    goto :goto_53

    :cond_4f
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    :goto_53
    invoke-static {v0}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v1

    if-eqz v1, :cond_60

    const/4 v1, 0x1

    iput v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->skipWS(C)Z

    goto :goto_79

    :cond_60
    const/4 v1, 0x4

    iput v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->resetWithEmpty()V

    const/16 v1, 0x3f

    if-ne v0, v1, :cond_74

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v1

    const/16 v2, 0x3e

    if-eq v1, v2, :cond_79

    :cond_74
    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_WF_PI_XML_MISSING_SPACE:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_79
    :goto_79
    const/4 v0, 0x3

    return v0
.end method

.method private final readSpacePrimary(CZ)Z
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget p2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    add-int/lit8 v2, p2, -0x1

    :goto_8
    const/16 v3, 0x20

    if-le p1, v3, :cond_1a

    add-int/lit8 p2, p2, -0x1

    iput p2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    sub-int/2addr p2, v2

    invoke-virtual {p1, v0, v2, p2}, Lcom/ctc/wstx/util/TextBuffer;->resetWithShared([CII)V

    const/4 p1, 0x1

    return p1

    :cond_1a
    const/16 v4, 0xa

    if-ne p1, v4, :cond_22

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sr/StreamScanner;->markLF(I)V

    goto :goto_4e

    :cond_22
    const/16 v5, 0xd

    if-ne p1, v5, :cond_45

    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt p2, p1, :cond_2d

    :goto_2a
    add-int/lit8 p2, p2, -0x1

    goto :goto_50

    :cond_2d
    iget-boolean p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-eqz p1, :cond_3b

    aget-char p1, v0, p2

    if-ne p1, v4, :cond_36

    goto :goto_2a

    :cond_36
    add-int/lit8 p1, p2, -0x1

    aput-char v4, v0, p1

    goto :goto_41

    :cond_3b
    aget-char p1, v0, p2

    if-ne p1, v4, :cond_41

    add-int/lit8 p2, p2, 0x1

    :cond_41
    :goto_41
    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sr/StreamScanner;->markLF(I)V

    goto :goto_4e

    :cond_45
    if-eq p1, v3, :cond_4e

    const/16 v3, 0x9

    if-eq p1, v3, :cond_4e

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    :cond_4e
    :goto_4e
    if-lt p2, v1, :cond_5a

    :goto_50
    iput p2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    sub-int/2addr p2, v2

    invoke-virtual {p1, v0, v2, p2}, Lcom/ctc/wstx/util/TextBuffer;->resetWithShared([CII)V

    const/4 p1, 0x0

    return p1

    :cond_5a
    add-int/lit8 p1, p2, 0x1

    aget-char p2, v0, p2

    move v6, p2

    move p2, p1

    move p1, v6

    goto :goto_8
.end method

.method private readSpaceSecondary(Z)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {p1}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegment()[C

    move-result-object p1

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegmentSize()I

    move-result v0

    :goto_c
    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v1, v2, :cond_19

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->loadMore()Z

    move-result v1

    if-nez v1, :cond_19

    goto :goto_23

    :cond_19
    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v1, v1, v2

    const/16 v3, 0x20

    if-le v1, v3, :cond_29

    :goto_23
    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/util/TextBuffer;->setCurrentLength(I)V

    return-void

    :cond_29
    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/4 v2, 0x0

    const/16 v4, 0xa

    if-ne v1, v4, :cond_36

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->markLF()V

    goto :goto_65

    :cond_36
    const/16 v5, 0xd

    if-ne v1, v5, :cond_5c

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    move-result v3

    if-eqz v3, :cond_57

    iget-boolean v3, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-nez v3, :cond_54

    add-int/lit8 v3, v0, 0x1

    aput-char v1, p1, v0

    array-length v0, p1

    if-lt v3, v0, :cond_53

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {p1}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object p1

    const/4 v0, 0x0

    goto :goto_54

    :cond_53
    move v0, v3

    :cond_54
    :goto_54
    const/16 v1, 0xa

    goto :goto_65

    :cond_57
    iget-boolean v3, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-eqz v3, :cond_65

    goto :goto_54

    :cond_5c
    if-eq v1, v3, :cond_65

    const/16 v3, 0x9

    if-eq v1, v3, :cond_65

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    :cond_65
    :goto_65
    add-int/lit8 v3, v0, 0x1

    aput-char v1, p1, v0

    array-length v0, p1

    if-lt v3, v0, :cond_74

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {p1}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object p1

    const/4 v0, 0x0

    goto :goto_c

    :cond_74
    move v0, v3

    goto :goto_c
.end method

.method private final readTextPrimary(C)Z
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v1, v0, -0x1

    const/16 v2, 0xd

    const/4 v3, 0x0

    const/16 v4, 0xa

    const/4 v5, 0x1

    const/16 v6, 0x20

    if-gt p1, v6, :cond_48

    iget v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v7, :cond_45

    iget-boolean v8, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-eqz v8, :cond_45

    if-ne p1, v2, :cond_2d

    iget-object p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    aget-char v8, p1, v0

    if-ne v8, v4, :cond_2a

    add-int/lit8 p1, v0, 0x1

    move v1, v0

    move v0, p1

    if-lt p1, v7, :cond_27

    const/16 p1, 0xa

    goto :goto_45

    :cond_27
    :goto_27
    const/16 p1, 0xa

    goto :goto_30

    :cond_2a
    aput-char v4, p1, v1

    goto :goto_27

    :cond_2d
    if-eq p1, v4, :cond_30

    goto :goto_45

    :cond_30
    :goto_30
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->markLF(I)V

    iget v7, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCheckIndentation:I

    if-lez v7, :cond_3e

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->readIndentation(CI)I

    move-result v0

    if-gez v0, :cond_3e

    return v5

    :cond_3e
    iget-object p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v7, v0, 0x1

    aget-char p1, p1, v0

    move v0, v7

    :cond_45
    :goto_45
    iput v3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mWsStatus:I

    goto :goto_4b

    :cond_48
    const/4 v7, 0x2

    iput v7, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mWsStatus:I

    :goto_4b
    iget-object v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v8, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    :goto_4f
    const/16 v9, 0x3f

    if-ge p1, v9, :cond_ce

    const/16 v9, 0x3c

    if-ne p1, v9, :cond_62

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    sub-int/2addr v0, v1

    invoke-virtual {p1, v7, v1, v0}, Lcom/ctc/wstx/util/TextBuffer;->resetWithShared([CII)V

    return v5

    :cond_62
    if-ge p1, v6, :cond_a1

    if-ne p1, v4, :cond_6a

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->markLF(I)V

    goto :goto_ce

    :cond_6a
    if-ne p1, v2, :cond_89

    if-lt v0, v8, :cond_71

    :goto_6e
    add-int/lit8 v0, v0, -0x1

    goto :goto_d0

    :cond_71
    iget-boolean p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-eqz p1, :cond_7f

    aget-char p1, v7, v0

    if-ne p1, v4, :cond_7a

    goto :goto_6e

    :cond_7a
    add-int/lit8 p1, v0, -0x1

    aput-char v4, v7, p1

    goto :goto_85

    :cond_7f
    aget-char p1, v7, v0

    if-ne p1, v4, :cond_85

    add-int/lit8 v0, v0, 0x1

    :cond_85
    :goto_85
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->markLF(I)V

    goto :goto_ce

    :cond_89
    const/16 v9, 0x9

    if-eq p1, v9, :cond_ce

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    sub-int/2addr v0, v1

    add-int/lit8 v4, v0, -0x1

    invoke-virtual {v2, v7, v1, v4}, Lcom/ctc/wstx/util/TextBuffer;->resetWithShared([CII)V

    if-le v0, v5, :cond_9a

    const/4 v3, 0x1

    :cond_9a
    invoke-virtual {p0, p1, v3}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(IZ)Lcom/ctc/wstx/exc/WstxException;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mPendingException:Ljavax/xml/stream/XMLStreamException;

    return v5

    :cond_a1
    const/16 v9, 0x26

    if-ne p1, v9, :cond_a6

    goto :goto_6e

    :cond_a6
    const/16 v9, 0x3e

    if-ne p1, v9, :cond_ce

    sub-int p1, v0, v1

    const/4 v9, 0x3

    if-lt p1, v9, :cond_ce

    add-int/lit8 v9, v0, -0x3

    aget-char v9, v7, v9

    const/16 v10, 0x5d

    if-ne v9, v10, :cond_ce

    add-int/lit8 v9, v0, -0x2

    aget-char v9, v7, v9

    if-ne v9, v10, :cond_ce

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    sub-int/2addr p1, v5

    invoke-virtual {v0, v7, v1, p1}, Lcom/ctc/wstx/util/TextBuffer;->resetWithShared([CII)V

    sget-object p1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_BRACKET_IN_TEXT:Ljava/lang/String;

    invoke-virtual {p0, p1, v5}, Lcom/ctc/wstx/sr/StreamScanner;->throwWfcException(Ljava/lang/String;Z)Lcom/ctc/wstx/exc/WstxException;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mPendingException:Ljavax/xml/stream/XMLStreamException;

    return v5

    :cond_ce
    :goto_ce
    if-lt v0, v8, :cond_d9

    :goto_d0
    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    sub-int/2addr v0, v1

    invoke-virtual {p1, v7, v1, v0}, Lcom/ctc/wstx/util/TextBuffer;->resetWithShared([CII)V

    return v3

    :cond_d9
    add-int/lit8 p1, v0, 0x1

    aget-char v0, v7, v0

    move v11, v0

    move v0, p1

    move p1, v11

    goto/16 :goto_4f
.end method

.method private reportExtraEndElem()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->parseFNameForError()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unbalanced close tag </"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ">; no open start tag."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    return-void
.end method

.method private reportWrongEndElem(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1b

    const-string v0, ":"

    invoke-static {p1, v0, p2}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    add-int/2addr p3, p1

    :cond_1b
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->parseFNameForError()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p2, v1, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, ">; expected </"

    const-string v0, ">."

    const-string v1, "Unexpected close tag </"

    invoke-static {v1, p1, p3, p2, v0}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    return-void
.end method

.method private reportWrongEndPrefix(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const-string v0, ":"

    invoke-static {p1, v0, p2}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->parseFNameForError()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p1, v1, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, ">; expected </"

    const-string v0, ">."

    const-string v1, "Unexpected close tag </"

    invoke-static {v1, p2, p3, p1, v0}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    return-void
.end method

.method private skipCoalescedText(I)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :cond_0
    :goto_0
    const/16 v0, 0x3c

    if-ne p1, v0, :cond_33

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->ensureInput(I)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_35

    :cond_c
    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v2, v0, v1

    const/16 v3, 0x21

    if-ne v2, v3, :cond_35

    add-int/lit8 v2, v1, 0x1

    aget-char v0, v0, v2

    const/16 v2, 0x5b

    if-eq v0, v2, :cond_1f

    goto :goto_35

    :cond_1f
    add-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->checkCData()V

    const/16 p1, 0x5d

    const/4 v0, 0x0

    const-string v1, " in CDATA section"

    invoke-direct {p0, v1, p1, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->skipCommentOrCData(Ljava/lang/String;CZ)V

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getNext()I

    move-result p1

    goto :goto_0

    :cond_33
    if-gez p1, :cond_36

    :cond_35
    :goto_35
    return p1

    :cond_36
    invoke-direct {p0, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->skipTokenText(I)I

    move-result p1

    const/16 v0, 0x26

    if-eq p1, v0, :cond_40

    if-gez p1, :cond_0

    :cond_40
    return p1
.end method

.method private skipCommentOrCData(Ljava/lang/String;CZ)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    :cond_1
    :goto_1
    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v1, v2, :cond_19

    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v1}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxTextLength()J

    move-result-wide v4

    int-to-long v6, v0

    const-string v3, "Text size"

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/ctc/wstx/sr/StreamScanner;->verifyLimit(Ljava/lang/String;JJ)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v1

    goto :goto_22

    :cond_19
    move-object v2, p0

    iget-object v3, v2, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v4, v1, 0x1

    iput v4, v2, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v1, v3, v1

    :goto_22
    const/16 v3, 0x9

    const/16 v4, 0xd

    const/16 v5, 0xa

    const/16 v6, 0x20

    if-ge v1, v6, :cond_3b

    if-eq v1, v5, :cond_37

    if-ne v1, v4, :cond_31

    goto :goto_37

    :cond_31
    if-eq v1, v3, :cond_7d

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_7d

    :cond_37
    :goto_37
    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    goto :goto_7d

    :cond_3b
    if-ne v1, p2, :cond_7d

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v1

    if-ne v1, p2, :cond_6c

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v1

    const/16 v7, 0x3e

    if-ne v1, v7, :cond_4c

    goto :goto_6b

    :cond_4c
    if-eqz p3, :cond_53

    const-string v8, "String \'--\' not allowed in comment (missing \'>\'?)"

    invoke-virtual {p0, v8}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_53
    :goto_53
    if-ne v1, p2, :cond_69

    iget v1, v2, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v8, v2, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v1, v8, :cond_64

    iget-object v8, v2, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v9, v1, 0x1

    iput v9, v2, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v1, v8, v1

    goto :goto_53

    :cond_64
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v1

    goto :goto_53

    :cond_69
    if-ne v1, v7, :cond_6c

    :goto_6b
    return-void

    :cond_6c
    if-ge v1, v6, :cond_1

    if-eq v1, v5, :cond_79

    if-ne v1, v4, :cond_73

    goto :goto_79

    :cond_73
    if-eq v1, v3, :cond_1

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_1

    :cond_79
    :goto_79
    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    goto :goto_1

    :cond_7d
    :goto_7d
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method private skipToken()I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/16 v1, 0x9

    const/16 v2, 0xd

    const/16 v3, 0xa

    const/16 v4, 0x20

    const/4 v5, 0x0

    const/4 v6, 0x1

    packed-switch v0, :pswitch_data_11a

    :pswitch_f
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Internal error: unexpected token "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_29
    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    const/4 v1, 0x2

    if-gt v0, v1, :cond_35

    const-string v0, " in CDATA section"

    const/16 v1, 0x5d

    invoke-direct {p0, v0, v1, v5}, Lcom/ctc/wstx/sr/BasicStreamReader;->skipCommentOrCData(Ljava/lang/String;CZ)V

    :cond_35
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getNext()I

    move-result v5

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgCoalesceText:Z

    if-eqz v0, :cond_d8

    invoke-direct {p0, v5}, Lcom/ctc/wstx/sr/BasicStreamReader;->skipCoalescedText(I)I

    move-result v5

    goto/16 :goto_d8

    :pswitch_43
    invoke-virtual {p0, v5}, Lcom/ctc/wstx/sr/BasicStreamReader;->finishDTD(Z)V

    goto/16 :goto_d8

    :pswitch_48
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "skipToken() called when current token is "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_62
    :goto_62
    :pswitch_62
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v5, :cond_85

    iget-object v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v7, v0, 0x1

    iput v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v5, v5, v0

    if-le v5, v4, :cond_74

    goto/16 :goto_d8

    :cond_74
    if-eq v5, v3, :cond_81

    if-ne v5, v2, :cond_79

    goto :goto_81

    :cond_79
    if-eq v5, v4, :cond_62

    if-eq v5, v1, :cond_62

    invoke-virtual {p0, v5}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_62

    :cond_81
    :goto_81
    invoke-virtual {p0, v5}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    goto :goto_62

    :cond_85
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->loadMore()Z

    move-result v0

    if-nez v0, :cond_62

    const/4 v5, -0x1

    goto :goto_d8

    :pswitch_8d
    const-string v0, " in comment"

    const/16 v1, 0x2d

    invoke-direct {p0, v0, v1, v6}, Lcom/ctc/wstx/sr/BasicStreamReader;->skipCommentOrCData(Ljava/lang/String;CZ)V

    goto :goto_d8

    :pswitch_95
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getNext()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->skipTokenText(I)I

    move-result v5

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgCoalesceText:Z

    if-eqz v0, :cond_d8

    invoke-direct {p0, v5}, Lcom/ctc/wstx/sr/BasicStreamReader;->skipCoalescedText(I)I

    move-result v5

    goto :goto_d8

    :cond_a6
    :goto_a6
    :pswitch_a6
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    const-string v8, " in processing instruction"

    if-ge v0, v7, :cond_b7

    iget-object v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v9, v0, 0x1

    iput v9, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v7, v0

    goto :goto_bb

    :cond_b7
    invoke-virtual {p0, v8}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    :goto_bb
    const/16 v7, 0x3f

    if-ne v0, v7, :cond_109

    :cond_bf
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v9, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v9, :cond_ce

    iget-object v9, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v10, v0, 0x1

    iput v10, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v9, v0

    goto :goto_d2

    :cond_ce
    invoke-virtual {p0, v8}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    :goto_d2
    if-eq v0, v7, :cond_bf

    const/16 v7, 0x3e

    if-ne v0, v7, :cond_109

    :cond_d8
    :goto_d8
    if-ge v5, v6, :cond_f3

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    iput v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputRow:I

    iget-wide v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    int-to-long v3, v2

    add-long/2addr v0, v3

    iput-wide v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputTotal:J

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    sub-int/2addr v2, v0

    iput v2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputCol:I

    if-gez v5, :cond_ee

    return v5

    :cond_ee
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getNext()I

    move-result v0

    return v0

    :cond_f3
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    iput v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputRow:I

    iget-wide v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    int-to-long v3, v2

    add-long/2addr v0, v3

    const-wide/16 v3, 0x1

    sub-long/2addr v0, v3

    iput-wide v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputTotal:J

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    sub-int/2addr v2, v0

    sub-int/2addr v2, v6

    iput v2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputCol:I

    return v5

    :cond_109
    if-ge v0, v4, :cond_a6

    if-eq v0, v3, :cond_116

    if-ne v0, v2, :cond_110

    goto :goto_116

    :cond_110
    if-eq v0, v1, :cond_a6

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_a6

    :cond_116
    :goto_116
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    goto :goto_a6

    :pswitch_data_11a
    .packed-switch 0x3
        :pswitch_a6
        :pswitch_95
        :pswitch_8d
        :pswitch_62
        :pswitch_48
        :pswitch_48
        :pswitch_48
        :pswitch_f
        :pswitch_43
        :pswitch_29
        :pswitch_f
        :pswitch_48
        :pswitch_48
    .end packed-switch
.end method

.method private skipTokenText(I)I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0x3c

    if-ne p1, v1, :cond_6

    goto :goto_38

    :cond_6
    const/16 v1, 0x26

    const/4 v2, 0x1

    if-ne p1, v1, :cond_29

    iget-boolean v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgReplaceEntities:Z

    if-eqz v1, :cond_22

    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr p1, v1

    const/4 v1, 0x3

    if-lt p1, v1, :cond_1e

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->resolveSimpleEntity(Z)I

    move-result p1

    if-eqz p1, :cond_1e

    goto :goto_45

    :cond_1e
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->fullyResolveEntity(Z)I

    goto :goto_45

    :cond_22
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->resolveCharOnlyEntity(Z)I

    move-result v1

    if-nez v1, :cond_45

    goto :goto_38

    :cond_29
    const/16 v1, 0x20

    if-ge p1, v1, :cond_45

    const/16 v1, 0xd

    if-eq p1, v1, :cond_41

    const/16 v1, 0xa

    if-ne p1, v1, :cond_36

    goto :goto_41

    :cond_36
    if-gez p1, :cond_39

    :goto_38
    return p1

    :cond_39
    const/16 v1, 0x9

    if-eq p1, v1, :cond_45

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_45

    :cond_41
    :goto_41
    int-to-char p1, p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    :cond_45
    :goto_45
    add-int/2addr v0, v2

    iget-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxTextLength()J

    move-result-wide v3

    int-to-long v5, v0

    const-string v2, "Text size"

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/ctc/wstx/sr/StreamScanner;->verifyLimit(Ljava/lang/String;JJ)V

    :cond_53
    iget p1, v1, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v2, v1, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge p1, v2, :cond_66

    iget-object v2, v1, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v3, p1, 0x1

    iput v3, v1, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char p1, v2, p1

    const/16 v2, 0x3f

    if-ge p1, v2, :cond_53

    goto :goto_1

    :cond_66
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getNext()I

    move-result p1

    goto :goto_1
.end method

.method private startDTD()V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->resetInitialized()V

    const-string v0, " in DOCTYPE declaration"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextInCurrAfterWS(Ljava/lang/String;)C

    move-result v1

    iget-boolean v2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgNsEnabled:Z

    const/16 v3, 0x3e

    const/16 v4, 0x5b

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_49

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->parseLocalName(C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v2

    const/16 v7, 0x3a

    if-ne v2, v7, :cond_30

    iput-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mRootPrefix:Ljava/lang/String;

    const-string v1, "; expected an identifier"

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v1

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->parseLocalName(C)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mRootLName:Ljava/lang/String;

    goto :goto_51

    :cond_30
    const/16 v7, 0x20

    if-le v2, v7, :cond_3f

    if-eq v2, v4, :cond_3f

    if-ne v2, v3, :cond_39

    goto :goto_3f

    :cond_39
    const-string v1, " in DOCTYPE declaration; expected \'[\' or white space."

    invoke-virtual {p0, v2, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    goto :goto_51

    :cond_3f
    :goto_3f
    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v2, v5

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iput-object v6, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mRootPrefix:Ljava/lang/String;

    iput-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mRootLName:Ljava/lang/String;

    goto :goto_51

    :cond_49
    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->parseFullName(C)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mRootLName:Ljava/lang/String;

    iput-object v6, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mRootPrefix:Ljava/lang/String;

    :goto_51
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextInCurrAfterWS(Ljava/lang/String;)C

    move-result v1

    if-eq v1, v4, :cond_12b

    if-eq v1, v3, :cond_12b

    const/16 v2, 0x50

    const-string v7, " in DOCTYPE declaration; expected a system identifier."

    const/16 v8, 0x27

    const/16 v9, 0x22

    if-ne v1, v2, :cond_c2

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v2

    const-string v6, "UBLIC"

    invoke-virtual {p0, v2, v6}, Lcom/ctc/wstx/sr/BasicStreamReader;->checkKeyword(CLjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_77

    const-string v1, "P"

    invoke-virtual {v1, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto/16 :goto_10f

    :cond_77
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v2

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/BasicStreamReader;->skipWS(C)Z

    move-result v2

    if-nez v2, :cond_86

    const-string v2, " in DOCTYPE declaration; expected a space between PUBLIC keyword and public id"

    invoke-virtual {p0, v1, v2}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_86
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v1

    if-eq v1, v9, :cond_93

    if-eq v1, v8, :cond_93

    const-string v2, " in DOCTYPE declaration; expected a public identifier."

    invoke-virtual {p0, v1, v2}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_93
    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/sr/StreamScanner;->parsePublicId(CLjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDtdPublicId:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v2

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/BasicStreamReader;->skipWS(C)Z

    move-result v2

    if-nez v2, :cond_ab

    const-string v2, " in DOCTYPE declaration; expected a space between public and system identifiers"

    invoke-virtual {p0, v1, v2}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_ab
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v1

    if-eq v1, v9, :cond_b6

    if-eq v1, v8, :cond_b6

    invoke-virtual {p0, v7}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_b6
    iget-boolean v2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    invoke-virtual {p0, v1, v2, v0}, Lcom/ctc/wstx/sr/StreamScanner;->parseSystemId(CZLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDtdSystemId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    goto :goto_10f

    :cond_c2
    const/16 v2, 0x53

    if-ne v1, v2, :cond_f8

    iput-object v6, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDtdPublicId:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v1

    const-string v2, "YSTEM"

    invoke-virtual {p0, v1, v2}, Lcom/ctc/wstx/sr/BasicStreamReader;->checkKeyword(CLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_db

    const-string v2, "S"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_10f

    :cond_db
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextInCurrAfterWS(Ljava/lang/String;)C

    move-result v2

    if-eq v2, v9, :cond_e6

    if-eq v2, v8, :cond_e6

    invoke-virtual {p0, v2, v7}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_e6
    iget-boolean v7, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    invoke-virtual {p0, v2, v7, v0}, Lcom/ctc/wstx/sr/StreamScanner;->parseSystemId(CZLjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDtdSystemId:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_f6

    iput-object v6, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDtdSystemId:Ljava/lang/String;

    :cond_f6
    move-object v6, v1

    goto :goto_10f

    :cond_f8
    invoke-virtual {p0, v1}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(C)Z

    move-result v2

    if-nez v2, :cond_104

    const-string v2, " in DOCTYPE declaration; expected keywords \'PUBLIC\' or \'SYSTEM\'."

    invoke-virtual {p0, v1, v2}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    goto :goto_10f

    :cond_104
    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v2, v5

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const-string v2, "SYSTEM"

    invoke-virtual {p0, v1, v2}, Lcom/ctc/wstx/sr/BasicStreamReader;->checkKeyword(CLjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_10f
    if-eqz v6, :cond_127

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected keyword \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\'; expected \'PUBLIC\' or \'SYSTEM\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_127
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextInCurrAfterWS(Ljava/lang/String;)C

    move-result v1

    :cond_12b
    if-ne v1, v4, :cond_12e

    goto :goto_135

    :cond_12e
    if-eq v1, v3, :cond_135

    const-string v0, " in DOCTYPE declaration; expected closing \'>\'."

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_135
    :goto_135
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v0, v5

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iput v5, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    return-void
.end method

.method private throwNotTextXxx(I)V
    .registers 5

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getTextXxx() methods can not be called on "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private throwNotTextual(I)V
    .registers 5

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Not a textual event ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public _constructTypeException(Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/typed/TypedXMLStreamException;
    .registers 5

    new-instance v0, Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getStartLocation()Lorg/codehaus/stax2/XMLStreamLocation2;

    move-result-object v1

    invoke-direct {v0, p2, p1, v1}, Lorg/codehaus/stax2/typed/TypedXMLStreamException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/Location;)V

    return-object v0
.end method

.method public _constructUnexpectedInTyped(I)Ljavax/xml/stream/XMLStreamException;
    .registers 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p1, v0, :cond_b

    const-string p1, "Element content can not contain child START_ELEMENT when using Typed Access methods"

    invoke-virtual {p0, p1, v1}, Lcom/ctc/wstx/sr/BasicStreamReader;->_constructTypeException(Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    move-result-object p1

    return-object p1

    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Expected a text token, got "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Lcom/ctc/wstx/sr/BasicStreamReader;->_constructTypeException(Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    move-result-object p1

    return-object p1
.end method

.method public checkCData()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string v0, " in CDATA section"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v1

    const-string v2, "CDATA"

    invoke-virtual {p0, v1, v2}, Lcom/ctc/wstx/sr/BasicStreamReader;->checkKeyword(CLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_24

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unrecognized XML directive \'"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'; expected \'CDATA\'."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_24
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    const/16 v1, 0x5b

    if-eq v0, v1, :cond_31

    const-string v1, "expected \'[\' after \'<![CDATA\'"

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_31
    return-void
.end method

.method public checkKeyword(CLjava/lang/String;)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    invoke-virtual {p2, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v3, p1, :cond_28

    add-int/lit8 v2, v2, 0x1

    if-ge v2, v0, :cond_28

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v3, v4, :cond_1f

    iget-object p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char p1, p1, v3

    goto :goto_6

    :cond_1f
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getNext()I

    move-result v3

    if-gez v3, :cond_26

    goto :goto_28

    :cond_26
    int-to-char p1, v3

    goto :goto_6

    :cond_28
    :goto_28
    if-ne v2, v0, :cond_3d

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->peekNext()I

    move-result v3

    if-ltz v3, :cond_3b

    int-to-char v4, v3

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(C)Z

    move-result v4

    if-nez v4, :cond_3d

    const/16 v4, 0x3a

    if-eq v3, v4, :cond_3d

    :cond_3b
    const/4 p1, 0x0

    return-object p1

    :cond_3d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, 0x10

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-ge v2, v0, :cond_54

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_54
    :goto_54
    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget p2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge p1, p2, :cond_63

    iget-object p2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v0, p1, 0x1

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char p1, p2, p1

    goto :goto_6b

    :cond_63
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getNext()I

    move-result p1

    if-gez p1, :cond_6a

    goto :goto_77

    :cond_6a
    int-to-char p1, p1

    :goto_6b
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(C)Z

    move-result p2

    if-nez p2, :cond_7c

    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    :goto_77
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7c
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_54
.end method

.method public close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mParseState:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2a

    iput v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mParseState:I

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/16 v1, 0x8

    if-eq v0, v1, :cond_20

    iput v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mSecondaryToken:I

    iput v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mSymbols:Lcom/ctc/wstx/util/SymbolTable;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/SymbolTable;->isDirty()Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mOwner:Lcom/ctc/wstx/sr/ReaderCreator;

    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mSymbols:Lcom/ctc/wstx/util/SymbolTable;

    invoke-interface {v0, v1}, Lcom/ctc/wstx/sr/ReaderCreator;->updateSymbolTable(Lcom/ctc/wstx/util/SymbolTable;)V

    :cond_20
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->closeAllInput(Z)V

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/util/TextBuffer;->recycle(Z)V

    :cond_2a
    return-void
.end method

.method public closeCompletely()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->closeAllInput(Z)V

    return-void
.end method

.method public ensureFinishToken()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge v0, v1, :cond_a

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->finishToken(Z)V

    :cond_a
    return-void
.end method

.method public findEntity(Ljava/lang/String;Ljava/lang/Object;)Lcom/ctc/wstx/ent/EntityDecl;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object p2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/api/ReaderConfig;->findCustomInternalEntity(Ljava/lang/String;)Lcom/ctc/wstx/ent/EntityDecl;

    move-result-object p2

    if-nez p2, :cond_13

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mGeneralEntities:Ljava/util/Map;

    if-eqz v0, :cond_13

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object p2, p1

    check-cast p2, Lcom/ctc/wstx/ent/EntityDecl;

    :cond_13
    iget p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDocStandalone:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_2a

    if-eqz p2, :cond_2a

    invoke-virtual {p2}, Lcom/ctc/wstx/ent/EntityDecl;->wasDeclaredExternally()Z

    move-result p1

    if-eqz p1, :cond_2a

    sget-object p1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_WF_ENTITY_EXT_DECLARED:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/ctc/wstx/ent/EntityDecl;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2a
    return-object p2
.end method

.method public finishDTD(Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string v0, " in DOCTYPE declaration"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v0

    const/16 v1, 0x5b

    if-ne v0, v1, :cond_43

    if-eqz p1, :cond_19

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    check-cast v0, Lcom/ctc/wstx/io/BranchingReaderSource;

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-boolean v3, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    invoke-virtual {v0, v1, v2, v3}, Lcom/ctc/wstx/io/BranchingReaderSource;->startBranch(Lcom/ctc/wstx/util/TextBuffer;IZ)V

    :cond_19
    :try_start_19
    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-static {p0, v0, v1}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->skipInternalSubset(Lcom/ctc/wstx/io/WstxInputData;Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;)V
    :try_end_20
    .catchall {:try_start_19 .. :try_end_20} :catchall_34

    if-eqz p1, :cond_2d

    iget-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    check-cast p1, Lcom/ctc/wstx/io/BranchingReaderSource;

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/io/BranchingReaderSource;->endBranch(I)V

    :cond_2d
    const-string p1, " in internal DTD subset"

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharAfterWS(Ljava/lang/String;)C

    move-result v0

    goto :goto_43

    :catchall_34
    move-exception v0

    if-eqz p1, :cond_42

    iget-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    check-cast p1, Lcom/ctc/wstx/io/BranchingReaderSource;

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/io/BranchingReaderSource;->endBranch(I)V

    :cond_42
    throw v0

    :cond_43
    :goto_43
    const/16 p1, 0x3e

    if-eq v0, p1, :cond_4c

    const-string p1, "; expected \'>\' to finish DOCTYPE declaration."

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_4c
    return-void
.end method

.method public finishToken(Z)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x2

    const/4 v2, 0x3

    const/4 v3, 0x1

    const/4 v4, 0x4

    packed-switch v0, :pswitch_data_a4

    :pswitch_9
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Internal error: unexpected token "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_23
    iget-boolean v3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgCoalesceText:Z

    if-eqz v3, :cond_2b

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->readCoalescedText(IZ)V

    return-void

    :cond_2b
    const p1, 0x7fffffff

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->readCDataSecondary(I)Z

    move-result p1

    if-eqz p1, :cond_37

    iput v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    return-void

    :cond_37
    iput v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    return-void

    :pswitch_3a
    :try_start_3a
    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sr/BasicStreamReader;->finishDTD(Z)V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_40

    iput v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    return-void

    :catchall_40
    move-exception p1

    iput v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    throw p1

    :pswitch_44
    iget p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mParseState:I

    if-eq p1, v3, :cond_49

    goto :goto_4a

    :cond_49
    const/4 v3, 0x0

    :goto_4a
    invoke-direct {p0, v3}, Lcom/ctc/wstx/sr/BasicStreamReader;->readSpaceSecondary(Z)V

    iput v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    return-void

    :pswitch_50
    invoke-direct {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->readComment()V

    iput v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    return-void

    :pswitch_56
    iget-boolean v5, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgCoalesceText:Z

    if-eqz v5, :cond_76

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    if-ne v1, v2, :cond_72

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v2, v1, 0x1

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v2, v5, :cond_72

    iget-object v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/2addr v1, v3

    aget-char v1, v2, v1

    const/16 v2, 0x21

    if-eq v1, v2, :cond_72

    iput v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    return-void

    :cond_72
    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->readCoalescedText(IZ)V

    return-void

    :cond_76
    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mShortestTextSegment:I

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->readTextSecondary(IZ)Z

    move-result p1

    if-eqz p1, :cond_81

    iput v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    return-void

    :cond_81
    iput v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    return-void

    :pswitch_84
    invoke-direct {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->readPI()V

    iput v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    return-void

    :pswitch_8a
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "finishToken() called when current token is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_data_a4
    .packed-switch 0x1
        :pswitch_8a
        :pswitch_8a
        :pswitch_84
        :pswitch_56
        :pswitch_50
        :pswitch_44
        :pswitch_8a
        :pswitch_8a
        :pswitch_8a
        :pswitch_9
        :pswitch_3a
        :pswitch_23
        :pswitch_9
        :pswitch_8a
        :pswitch_8a
    .end packed-switch
.end method

.method public fireSaxCharacterEvents(Lorg/xml/sax/ContentHandler;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    if-eqz p1, :cond_1a

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mPendingException:Ljavax/xml/stream/XMLStreamException;

    if-nez v0, :cond_16

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge v0, v1, :cond_10

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->finishToken(Z)V

    :cond_10
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/TextBuffer;->fireSaxCharacterEvents(Lorg/xml/sax/ContentHandler;)V

    return-void

    :cond_16
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mPendingException:Ljavax/xml/stream/XMLStreamException;

    throw v0

    :cond_1a
    return-void
.end method

.method public fireSaxCommentEvent(Lorg/xml/sax/ext/LexicalHandler;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    if-eqz p1, :cond_11

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge v0, v1, :cond_c

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->finishToken(Z)V

    :cond_c
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/TextBuffer;->fireSaxCommentEvent(Lorg/xml/sax/ext/LexicalHandler;)V

    :cond_11
    return-void
.end method

.method public fireSaxEndElement(Lorg/xml/sax/ContentHandler;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    if-eqz p1, :cond_32

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->getNsURI()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    if-nez v0, :cond_d

    move-object v0, v1

    :cond_d
    iget-object v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v2}, Lcom/ctc/wstx/sr/InputElementStack;->getLocalName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->getPrefixedName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v2, v3}, Lorg/xml/sax/ContentHandler;->endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->getCurrentNsCount()I

    move-result v0

    const/4 v2, 0x0

    :goto_21
    if-ge v2, v0, :cond_32

    iget-object v3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v3, v2}, Lcom/ctc/wstx/sr/InputElementStack;->getLocalNsPrefix(I)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2c

    move-object v3, v1

    :cond_2c
    invoke-interface {p1, v3}, Lorg/xml/sax/ContentHandler;->endPrefixMapping(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    :cond_32
    return-void
.end method

.method public fireSaxPIEvent(Lorg/xml/sax/ContentHandler;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    if-eqz p1, :cond_17

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge v0, v1, :cond_c

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->finishToken(Z)V

    :cond_c
    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrName:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->contentsAsString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lorg/xml/sax/ContentHandler;->processingInstruction(Ljava/lang/String;Ljava/lang/String;)V

    :cond_17
    return-void
.end method

.method public fireSaxSpaceEvents(Lorg/xml/sax/ContentHandler;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    if-eqz p1, :cond_11

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge v0, v1, :cond_c

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->finishToken(Z)V

    :cond_c
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/TextBuffer;->fireSaxSpaceEvents(Lorg/xml/sax/ContentHandler;)V

    :cond_11
    return-void
.end method

.method public fireSaxStartElement(Lorg/xml/sax/ContentHandler;Lorg/xml/sax/Attributes;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    if-eqz p1, :cond_3a

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->getCurrentNsCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_9
    const-string v2, ""

    if-ge v1, v0, :cond_23

    iget-object v3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v3, v1}, Lcom/ctc/wstx/sr/InputElementStack;->getLocalNsPrefix(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v4, v1}, Lcom/ctc/wstx/sr/InputElementStack;->getLocalNsURI(I)Ljava/lang/String;

    move-result-object v4

    if-nez v3, :cond_1c

    goto :goto_1d

    :cond_1c
    move-object v2, v3

    :goto_1d
    invoke-interface {p1, v2, v4}, Lorg/xml/sax/ContentHandler;->startPrefixMapping(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_23
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->getNsURI()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2c

    goto :goto_2d

    :cond_2c
    move-object v2, v0

    :goto_2d
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->getLocalName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->getPrefixedName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v2, v0, v1, p2}, Lorg/xml/sax/ContentHandler;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    :cond_3a
    return-void
.end method

.method public getAttributeCollector()Lcom/ctc/wstx/sr/AttributeCollector;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    return-object v0
.end method

.method public getAttributeCount()I
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/AttributeCollector;->getCount()I

    move-result v0

    return v0

    :cond_c
    new-instance v0, Ljava/lang/IllegalStateException;

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_STELEM:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getAttributeInfo()Lorg/codehaus/stax2/AttributeInfo;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    return-object v0

    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_STELEM:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getAttributeLocalName(I)Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getLocalName(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_STELEM:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getAttributeName(I)Ljavax/xml/namespace/QName;
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getQName(I)Ljavax/xml/namespace/QName;

    move-result-object p1

    return-object p1

    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_STELEM:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getAttributeNamespace(I)Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_10

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getURI(I)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_f

    const-string p1, ""

    :cond_f
    return-object p1

    :cond_10
    new-instance p1, Ljava/lang/IllegalStateException;

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_STELEM:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getAttributePrefix(I)Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_10

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getPrefix(I)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_f

    const-string p1, ""

    :cond_f
    return-object p1

    :cond_10
    new-instance p1, Ljava/lang/IllegalStateException;

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_STELEM:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getAttributeType(I)Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/InputElementStack;->getAttributeType(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_STELEM:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getAttributeValue(I)Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_STELEM:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_15

    if-nez p1, :cond_e

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/sr/AttributeCollector;->getValueByLocalName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_e
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_15
    new-instance p1, Ljava/lang/IllegalStateException;

    sget-object p2, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_STELEM:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getCharacterEncodingScheme()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocXmlEncoding:Ljava/lang/String;

    return-object v0
.end method

.method public getCurrentEntityDecl()Lcom/ctc/wstx/ent/EntityDecl;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrEntity:Lcom/ctc/wstx/ent/EntityDecl;

    return-object v0
.end method

.method public getDTDInfo()Lorg/codehaus/stax2/DTDInfo;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/16 v1, 0xb

    if-eq v0, v1, :cond_8

    const/4 v0, 0x0

    return-object v0

    :cond_8
    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_11

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->finishToken(Z)V

    :cond_11
    return-object p0
.end method

.method public getDTDInternalSubset()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/16 v1, 0xb

    if-eq v0, v1, :cond_8

    const/4 v0, 0x0

    return-object v0

    :cond_8
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->contentsAsString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDTDPublicId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDtdPublicId:Ljava/lang/String;

    return-object v0
.end method

.method public getDTDRootName()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mRootPrefix:Ljava/lang/String;

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mRootLName:Ljava/lang/String;

    return-object v0

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mRootPrefix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mRootLName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDTDSystemId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDtdSystemId:Ljava/lang/String;

    return-object v0
.end method

.method public getDepth()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->getDepth()I

    move-result v0

    return v0
.end method

.method public getElementText()Ljava/lang/String;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_b

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_STELEM:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v2}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_b
    iget-boolean v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStEmptyElem:Z

    const-string v2, ""

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-eqz v0, :cond_18

    iput-boolean v3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStEmptyElem:Z

    iput v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    return-object v2

    :cond_18
    :goto_18
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->next()I

    move-result v0

    if-ne v0, v4, :cond_1f

    return-object v2

    :cond_1f
    const/4 v5, 0x5

    if-eq v0, v5, :cond_ae

    const/4 v6, 0x3

    if-ne v0, v6, :cond_26

    goto :goto_18

    :cond_26
    shl-int v2, v1, v0

    and-int/lit16 v2, v2, 0x1250

    if-eqz v2, :cond_a8

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    const/4 v2, 0x4

    if-ge v0, v2, :cond_36

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    invoke-virtual {p0, v0, v3}, Lcom/ctc/wstx/sr/BasicStreamReader;->readCoalescedText(IZ)V

    :cond_36
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v2, v0, 0x1

    iget v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v2, v7, :cond_5d

    iget-object v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    aget-char v7, v2, v0

    const/16 v8, 0x3c

    if-ne v7, v8, :cond_5d

    add-int/lit8 v7, v0, 0x1

    aget-char v2, v2, v7

    const/16 v7, 0x2f

    if-ne v2, v7, :cond_5d

    add-int/2addr v0, v4

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iput v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->contentsAsString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->readEndElem()V

    return-object v0

    :cond_5d
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->size()I

    move-result v0

    shr-int/2addr v0, v1

    add-int/2addr v0, v1

    iget-object v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v2, v0}, Lcom/ctc/wstx/util/TextBuffer;->contentsAsStringBuilder(I)Ljava/lang/StringBuilder;

    move-result-object v0

    :cond_6b
    :goto_6b
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->next()I

    move-result v2

    if-eq v2, v4, :cond_a2

    shl-int v7, v1, v2

    and-int/lit16 v7, v7, 0x1250

    if-eqz v7, :cond_97

    iget v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v7, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge v2, v7, :cond_80

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sr/BasicStreamReader;->finishToken(Z)V

    :cond_80
    iget-object v2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v2}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxTextLength()J

    move-result-wide v9

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    int-to-long v11, v2

    const-string v8, "Text size"

    move-object v7, p0

    invoke-virtual/range {v7 .. v12}, Lcom/ctc/wstx/sr/StreamScanner;->verifyLimit(Ljava/lang/String;JJ)V

    iget-object v2, v7, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v2, v0}, Lcom/ctc/wstx/util/TextBuffer;->contentsToStringBuilder(Ljava/lang/StringBuilder;)V

    goto :goto_6b

    :cond_97
    move-object v7, p0

    if-eq v2, v5, :cond_6b

    if-ne v2, v6, :cond_9d

    goto :goto_6b

    :cond_9d
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/BasicStreamReader;->_constructUnexpectedInTyped(I)Ljavax/xml/stream/XMLStreamException;

    move-result-object v0

    throw v0

    :cond_a2
    move-object v7, p0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_a8
    move-object v7, p0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->_constructUnexpectedInTyped(I)Ljavax/xml/stream/XMLStreamException;

    move-result-object v0

    throw v0

    :cond_ae
    move-object v7, p0

    goto/16 :goto_18
.end method

.method public getEncoding()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocInputEncoding:Ljava/lang/String;

    return-object v0
.end method

.method public final getEndLocation()Lorg/codehaus/stax2/XMLStreamLocation2;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge v0, v1, :cond_a

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->finishToken(Z)V

    :cond_a
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getCurrentLocation()Lorg/codehaus/stax2/XMLStreamLocation2;

    move-result-object v0

    return-object v0
.end method

.method public getEndingByteOffset()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public getEndingCharOffset()J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge v0, v1, :cond_a

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->finishToken(Z)V

    :cond_a
    iget-wide v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getEventType()I
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/16 v1, 0xc

    if-ne v0, v1, :cond_f

    iget-boolean v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgCoalesceText:Z

    if-nez v1, :cond_e

    iget-boolean v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgReportTextAsChars:Z

    if-eqz v1, :cond_f

    :cond_e
    const/4 v0, 0x4

    :cond_f
    return v0
.end method

.method public getFeature(Ljava/lang/String;)Ljava/lang/Object;
    .registers 6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    new-instance v0, Ljava/lang/IllegalArgumentException;

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_UNKNOWN_FEATURE:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getInputElementStack()Lcom/ctc/wstx/sr/InputElementStack;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    return-object v0
.end method

.method public getLocalName()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_21

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    goto :goto_21

    :cond_9
    const/16 v1, 0x9

    if-ne v0, v1, :cond_19

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrEntity:Lcom/ctc/wstx/ent/EntityDecl;

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrName:Ljava/lang/String;

    return-object v0

    :cond_14
    invoke-virtual {v0}, Lcom/ctc/wstx/ent/EntityDecl;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_19
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Current state not START_ELEMENT, END_ELEMENT or ENTITY_REFERENCE"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_21
    :goto_21
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->getLocalName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getLocation()Ljavax/xml/stream/Location;
    .registers 2

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getStartLocation()Lorg/codehaus/stax2/XMLStreamLocation2;

    move-result-object v0

    return-object v0
.end method

.method public final getLocationInfo()Lorg/codehaus/stax2/LocationInfo;
    .registers 1

    return-object p0
.end method

.method public getName()Ljavax/xml/namespace/QName;
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_11

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    goto :goto_11

    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_ELEM:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_11
    :goto_11
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->getCurrentElementName()Ljavax/xml/namespace/QName;

    move-result-object v0

    return-object v0
.end method

.method public getNamespaceContext()Ljavax/xml/namespace/NamespaceContext;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    return-object v0
.end method

.method public getNamespaceCount()I
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_11

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    goto :goto_11

    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_ELEM:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_11
    :goto_11
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->getCurrentNsCount()I

    move-result v0

    return v0
.end method

.method public getNamespacePrefix(I)Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_11

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    goto :goto_11

    :cond_9
    new-instance p1, Ljava/lang/IllegalStateException;

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_ELEM:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_11
    :goto_11
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/InputElementStack;->getLocalNsPrefix(I)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_21

    iget-boolean p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mReturnNullForDefaultNamespace:Z

    if-eqz p1, :cond_1f

    const/4 p1, 0x0

    return-object p1

    :cond_1f
    const-string p1, ""

    :cond_21
    return-object p1
.end method

.method public getNamespaceURI()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_11

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    goto :goto_11

    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_ELEM:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_11
    :goto_11
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->getNsURI()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1b

    const-string v0, ""

    :cond_1b
    return-object v0
.end method

.method public getNamespaceURI(I)Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_11

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    goto :goto_11

    :cond_9
    new-instance p1, Ljava/lang/IllegalStateException;

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_ELEM:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_11
    :goto_11
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/InputElementStack;->getLocalNsURI(I)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1b

    const-string p1, ""

    :cond_1b
    return-object p1
.end method

.method public getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_11

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    goto :goto_11

    :cond_9
    new-instance p1, Ljava/lang/IllegalStateException;

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_ELEM:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_11
    :goto_11
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/InputElementStack;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getNonTransientNamespaceContext()Ljavax/xml/namespace/NamespaceContext;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/sr/InputElementStack;->createNonTransientNsContext(Ljavax/xml/stream/Location;)Lcom/ctc/wstx/util/BaseNsContext;

    move-result-object v0

    return-object v0
.end method

.method public getPIData()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_14

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    const/4 v1, 0x1

    if-gt v0, v1, :cond_d

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->safeFinishToken()V

    :cond_d
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->contentsAsString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_PI:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getPITarget()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_8

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrName:Ljava/lang/String;

    return-object v0

    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_PI:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getPrefix()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_11

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    goto :goto_11

    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_ELEM:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_11
    :goto_11
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->getPrefix()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1b

    const-string v0, ""

    :cond_1b
    return-object v0
.end method

.method public getPrefixedName()Ljava/lang/String;
    .registers 6

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2a

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2a

    const/4 v1, 0x3

    if-eq v0, v1, :cond_25

    const/16 v1, 0x9

    if-eq v0, v1, :cond_20

    const/16 v1, 0xb

    if-ne v0, v1, :cond_18

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->getDTDRootName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_18
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Current state not START_ELEMENT, END_ELEMENT, ENTITY_REFERENCE, PROCESSING_INSTRUCTION or DTD"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_20
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->getLocalName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_25
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->getPITarget()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2a
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->getPrefix()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v2}, Lcom/ctc/wstx/sr/InputElementStack;->getLocalName()Ljava/lang/String;

    move-result-object v2

    if-nez v0, :cond_39

    return-object v2

    :cond_39
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v1, v4

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x3a

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getProcessedDTD()Ljava/lang/Object;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getProcessedDTDSchema()Lorg/codehaus/stax2/validation/DTDValidationSchema;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    const-string v0, "com.ctc.wstx.baseURL"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    :try_start_8
    iget-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {p1}, Lcom/ctc/wstx/io/WstxInputSource;->getSource()Ljava/net/URL;

    move-result-object p1
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_e} :catch_f

    return-object p1

    :catch_f
    move-exception p1

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_16
    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->safeGetProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getStartingByteOffset()J
    .registers 3

    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public getStartingCharOffset()J
    .registers 3

    iget-wide v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputTotal:J

    return-wide v0
.end method

.method public getText(Ljava/io/Writer;Z)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    shl-int v2, v1, v0

    and-int/lit16 v2, v2, 0x1a78

    if-nez v2, :cond_c

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->throwNotTextual(I)V

    :cond_c
    const/4 v2, 0x0

    if-nez p2, :cond_5f

    const/4 p2, 0x3

    const/4 v3, 0x4

    if-ne v0, v3, :cond_37

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/TextBuffer;->rawContentsTo(Ljava/io/Writer;)I

    move-result v0

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->resetWithEmpty()V

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    if-ge v1, p2, :cond_27

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->readAndWriteText(Ljava/io/Writer;)I

    move-result p2

    add-int/2addr v0, p2

    :cond_27
    iget-boolean p2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgCoalesceText:Z

    if-eqz p2, :cond_36

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    if-ge v1, v3, :cond_36

    if-eqz p2, :cond_36

    invoke-direct {p0, p1, v2}, Lcom/ctc/wstx/sr/BasicStreamReader;->readAndWriteCoalesced(Ljava/io/Writer;Z)I

    move-result p1

    :goto_35
    add-int/2addr v0, p1

    :cond_36
    return v0

    :cond_37
    const/16 v4, 0xc

    if-ne v0, v4, :cond_5f

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/TextBuffer;->rawContentsTo(Ljava/io/Writer;)I

    move-result v0

    iget-object v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v2}, Lcom/ctc/wstx/util/TextBuffer;->resetWithEmpty()V

    iget v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    if-ge v2, p2, :cond_4f

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->readAndWriteCData(Ljava/io/Writer;)I

    move-result p2

    add-int/2addr v0, p2

    :cond_4f
    iget-boolean p2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgCoalesceText:Z

    if-eqz p2, :cond_5e

    iget v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    if-ge v2, v3, :cond_5e

    if-eqz p2, :cond_5e

    invoke-direct {p0, p1, v1}, Lcom/ctc/wstx/sr/BasicStreamReader;->readAndWriteCoalesced(Ljava/io/Writer;Z)I

    move-result p1

    goto :goto_35

    :cond_5e
    return v0

    :cond_5f
    iget p2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge p2, v1, :cond_68

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/BasicStreamReader;->finishToken(Z)V

    :cond_68
    const/16 p2, 0x9

    if-ne v0, p2, :cond_73

    iget-object p2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrEntity:Lcom/ctc/wstx/ent/EntityDecl;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/ent/EntityDecl;->getReplacementText(Ljava/io/Writer;)I

    move-result p1

    return p1

    :cond_73
    const/16 p2, 0xb

    if-ne v0, p2, :cond_83

    invoke-direct {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->getDTDInternalSubsetArray()[C

    move-result-object p2

    if-eqz p2, :cond_82

    invoke-virtual {p1, p2}, Ljava/io/Writer;->write([C)V

    array-length p1, p2

    return p1

    :cond_82
    return v2

    :cond_83
    iget-object p2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/util/TextBuffer;->rawContentsTo(Ljava/io/Writer;)I

    move-result p1

    return p1
.end method

.method public getText()Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    shl-int/2addr v1, v0

    and-int/lit16 v1, v1, 0x1a70

    if-nez v1, :cond_b

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->throwNotTextual(I)V

    :cond_b
    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge v1, v2, :cond_14

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->safeFinishToken()V

    :cond_14
    const/16 v1, 0x9

    if-ne v0, v1, :cond_23

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrEntity:Lcom/ctc/wstx/ent/EntityDecl;

    if-nez v0, :cond_1e

    const/4 v0, 0x0

    return-object v0

    :cond_1e
    invoke-virtual {v0}, Lcom/ctc/wstx/ent/EntityDecl;->getReplacementText()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_23
    const/16 v1, 0xb

    if-ne v0, v1, :cond_2c

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->getDTDInternalSubset()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2c
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->contentsAsString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTextCharacters(I[CII)I
    .registers 7

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    shl-int/2addr v1, v0

    and-int/lit16 v1, v1, 0x1070

    if-nez v1, :cond_b

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->throwNotTextXxx(I)V

    :cond_b
    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge v0, v1, :cond_14

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->safeFinishToken()V

    :cond_14
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/ctc/wstx/util/TextBuffer;->contentsToArray(I[CII)I

    move-result p1

    return p1
.end method

.method public getTextCharacters()[C
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    shl-int/2addr v1, v0

    and-int/lit16 v1, v1, 0x1070

    if-nez v1, :cond_b

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->throwNotTextXxx(I)V

    :cond_b
    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge v1, v2, :cond_14

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->safeFinishToken()V

    :cond_14
    const/16 v1, 0x9

    if-ne v0, v1, :cond_1f

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrEntity:Lcom/ctc/wstx/ent/EntityDecl;

    invoke-virtual {v0}, Lcom/ctc/wstx/ent/EntityDecl;->getReplacementChars()[C

    move-result-object v0

    return-object v0

    :cond_1f
    const/16 v1, 0xb

    if-ne v0, v1, :cond_28

    invoke-direct {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->getDTDInternalSubsetArray()[C

    move-result-object v0

    return-object v0

    :cond_28
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->getTextBuffer()[C

    move-result-object v0

    return-object v0
.end method

.method public getTextLength()I
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    shl-int/2addr v1, v0

    and-int/lit16 v1, v1, 0x1070

    if-nez v1, :cond_b

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->throwNotTextXxx(I)V

    :cond_b
    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge v0, v1, :cond_14

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->safeFinishToken()V

    :cond_14
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->size()I

    move-result v0

    return v0
.end method

.method public getTextStart()I
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    shl-int/2addr v1, v0

    and-int/lit16 v1, v1, 0x1070

    if-nez v1, :cond_b

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->throwNotTextXxx(I)V

    :cond_b
    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge v0, v1, :cond_14

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->safeFinishToken()V

    :cond_14
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->getTextStart()I

    move-result v0

    return v0
.end method

.method public getVersion()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocXmlVersion:I

    const/16 v1, 0x100

    if-ne v0, v1, :cond_9

    const-string v0, "1.0"

    return-object v0

    :cond_9
    const/16 v1, 0x110

    if-ne v0, v1, :cond_10

    const-string v0, "1.1"

    return-object v0

    :cond_10
    const/4 v0, 0x0

    return-object v0
.end method

.method public handleEOF(Z)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/16 v0, 0x8

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mSecondaryToken:I

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/util/TextBuffer;->recycle(Z)V

    if-eqz p1, :cond_13

    const-string p1, " in prolog"

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedEOF(Ljava/lang/String;)V

    :cond_13
    iget p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    return p1
.end method

.method public handleGreedyEntityProblem(Lcom/ctc/wstx/io/WstxInputSource;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "[ROOT]"

    goto :goto_11

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->getTopElementDesc()Ljava/lang/String;

    move-result-object v0

    :goto_11
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Improper GE/element nesting: entity &"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/ctc/wstx/io/WstxInputSource;->getEntityId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " contains closing tag for <"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ">"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    return-void
.end method

.method public handleIncompleteEntityProblem(Lcom/ctc/wstx/io/WstxInputSource;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "[ROOT]"

    goto :goto_11

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->getTopElementDesc()Ljava/lang/String;

    move-result-object v0

    :goto_11
    const-string v1, "Unexpected end of entity expansion for entity &{0}; was expecting a close tag for element <{1}>"

    invoke-virtual {p1}, Lcom/ctc/wstx/io/WstxInputSource;->getEntityId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, p1, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public handleMultiDocStart(I)I
    .registers 3

    const/4 v0, 0x3

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mParseState:I

    const/4 v0, 0x4

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iput p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mSecondaryToken:I

    const/16 p1, 0x8

    return p1
.end method

.method public handleMultiDocXmlDecl()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDocStandalone:I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocXmlEncoding:Ljava/lang/String;

    const-string v1, " in xml declaration"

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextInCurrAfterWS(Ljava/lang/String;)C

    move-result v2

    const-string v3, "version"

    invoke-virtual {p0, v2, v3}, Lcom/ctc/wstx/sr/BasicStreamReader;->checkKeyword(CLjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_19

    sget-object v4, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_UNEXP_KEYWORD:Ljava/lang/String;

    invoke-virtual {p0, v4, v2, v3}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_19
    invoke-virtual {p0, v3, v1}, Lcom/ctc/wstx/sr/BasicStreamReader;->skipEquals(Ljava/lang/String;Ljava/lang/String;)C

    move-result v2

    iget-object v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v4}, Lcom/ctc/wstx/util/TextBuffer;->resetInitialized()V

    invoke-virtual {p0, v3, v2, v4}, Lcom/ctc/wstx/sr/BasicStreamReader;->parseQuoted(Ljava/lang/String;CLcom/ctc/wstx/util/TextBuffer;)V

    const-string v2, "1.0"

    invoke-virtual {v4, v2}, Lcom/ctc/wstx/util/TextBuffer;->equalsString(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_35

    const/16 v2, 0x100

    iput v2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocXmlVersion:I

    iput-boolean v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mXml11:Z

    goto :goto_62

    :cond_35
    const-string v2, "1.1"

    invoke-virtual {v4, v2}, Lcom/ctc/wstx/util/TextBuffer;->equalsString(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_44

    const/16 v0, 0x110

    iput v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocXmlVersion:I

    iput-boolean v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mXml11:Z

    goto :goto_62

    :cond_44
    iput v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocXmlVersion:I

    iput-boolean v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mXml11:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected xml version \'"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/ctc/wstx/util/TextBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\'; expected \'1.0\' or \'1.1\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :goto_62
    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextInCurrAfterWS(Ljava/lang/String;)C

    move-result v0

    const/16 v2, 0x3f

    if-eq v0, v2, :cond_e7

    const/16 v5, 0x65

    const/16 v6, 0x73

    if-ne v0, v5, :cond_92

    const-string v5, "encoding"

    invoke-virtual {p0, v0, v5}, Lcom/ctc/wstx/sr/BasicStreamReader;->checkKeyword(CLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7d

    sget-object v7, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_UNEXP_KEYWORD:Ljava/lang/String;

    invoke-virtual {p0, v7, v0, v5}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_7d
    invoke-virtual {p0, v5, v1}, Lcom/ctc/wstx/sr/BasicStreamReader;->skipEquals(Ljava/lang/String;Ljava/lang/String;)C

    move-result v0

    invoke-virtual {v4}, Lcom/ctc/wstx/util/TextBuffer;->resetWithEmpty()V

    invoke-virtual {p0, v5, v0, v4}, Lcom/ctc/wstx/sr/BasicStreamReader;->parseQuoted(Ljava/lang/String;CLcom/ctc/wstx/util/TextBuffer;)V

    invoke-virtual {v4}, Lcom/ctc/wstx/util/TextBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocXmlEncoding:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextInCurrAfterWS(Ljava/lang/String;)C

    move-result v0

    goto :goto_99

    :cond_92
    if-eq v0, v6, :cond_99

    const-string v5, " in xml declaration; expected either \'encoding\' or \'standalone\' pseudo-attribute"

    invoke-virtual {p0, v0, v5}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_99
    :goto_99
    if-ne v0, v6, :cond_e7

    const-string v5, "standalone"

    invoke-virtual {p0, v0, v5}, Lcom/ctc/wstx/sr/BasicStreamReader;->checkKeyword(CLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a8

    sget-object v6, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_UNEXP_KEYWORD:Ljava/lang/String;

    invoke-virtual {p0, v6, v0, v5}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_a8
    invoke-virtual {p0, v5, v1}, Lcom/ctc/wstx/sr/BasicStreamReader;->skipEquals(Ljava/lang/String;Ljava/lang/String;)C

    move-result v0

    invoke-virtual {v4}, Lcom/ctc/wstx/util/TextBuffer;->resetWithEmpty()V

    invoke-virtual {p0, v5, v0, v4}, Lcom/ctc/wstx/sr/BasicStreamReader;->parseQuoted(Ljava/lang/String;CLcom/ctc/wstx/util/TextBuffer;)V

    const-string v0, "yes"

    invoke-virtual {v4, v0}, Lcom/ctc/wstx/util/TextBuffer;->equalsString(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_bd

    iput v3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDocStandalone:I

    goto :goto_e3

    :cond_bd
    const-string v0, "no"

    invoke-virtual {v4, v0}, Lcom/ctc/wstx/util/TextBuffer;->equalsString(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c9

    const/4 v0, 0x2

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDocStandalone:I

    goto :goto_e3

    :cond_c9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected xml \'standalone\' pseudo-attribute value \'"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/ctc/wstx/util/TextBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\'; expected \'yes\' or \'no\'"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :goto_e3
    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextInCurrAfterWS(Ljava/lang/String;)C

    move-result v0

    :cond_e7
    if-eq v0, v2, :cond_ee

    const-string v2, " in xml declaration; expected \'?>\' as the end marker"

    invoke-virtual {p0, v0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_ee
    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    const/16 v1, 0x3e

    if-eq v0, v1, :cond_fb

    const-string v1, " in xml declaration; expected \'>\' to close the declaration"

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_fb
    return-void
.end method

.method public handleRootElem(C)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mParseState:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->initValidation()V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->handleStartElem(C)V

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mRootLName:Ljava/lang/String;

    if-eqz p1, :cond_47

    const/16 p1, 0x20

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->hasConfigFlags(I)Z

    move-result p1

    if-eqz p1, :cond_47

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mRootPrefix:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mRootLName:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/ctc/wstx/sr/InputElementStack;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_47

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mRootPrefix:Ljava/lang/String;

    if-nez p1, :cond_28

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mRootLName:Ljava/lang/String;

    goto :goto_40

    :cond_28
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mRootPrefix:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mRootLName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_40
    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_VLD_WRONG_ROOT:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mRootLName:Ljava/lang/String;

    invoke-virtual {p0, v0, p1, v1}, Lcom/ctc/wstx/sr/StreamScanner;->reportValidationProblem(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_47
    return-void
.end method

.method public handleUndeclaredEntity(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDocStandalone:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_WF_GE_UNDECLARED_SA:Ljava/lang/String;

    goto :goto_a

    :cond_8
    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_WF_GE_UNDECLARED:Ljava/lang/String;

    :goto_a
    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public final hasConfigFlags(I)Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mConfigFlags:I

    and-int/2addr v0, p1

    if-ne v0, p1, :cond_7

    const/4 p1, 0x1

    return p1

    :cond_7
    const/4 p1, 0x0

    return p1
.end method

.method public hasName()Z
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_b

    const/4 v2, 0x2

    if-ne v0, v2, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    return v0

    :cond_b
    :goto_b
    return v1
.end method

.method public hasNext()Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_e

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mParseState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_c

    goto :goto_e

    :cond_c
    const/4 v0, 0x0

    return v0

    :cond_e
    :goto_e
    const/4 v0, 0x1

    return v0
.end method

.method public hasText()Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    shl-int v0, v1, v0

    and-int/lit16 v0, v0, 0x1a70

    if-eqz v0, :cond_a

    return v1

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public initValidation()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    return-void
.end method

.method public isAttributeSpecified(I)Z
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/AttributeCollector;->isSpecified(I)Z

    move-result p1

    return p1

    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_STELEM:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public isCharacters()Z
    .registers 3

    const/4 v0, 0x4

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->getEventType()I

    move-result v1

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public isEmptyElement()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStEmptyElem:Z

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public isEndElement()Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    return v0

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public isNamespaceAware()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgNsEnabled:Z

    return v0
.end method

.method public isPropertySupported(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->isPropertySupported(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public isStandalone()Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDocStandalone:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public isStartElement()Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public isWhiteSpace()Z
    .registers 5

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_11

    const/16 v1, 0xc

    if-ne v0, v1, :cond_c

    goto :goto_11

    :cond_c
    const/4 v1, 0x6

    if-ne v0, v1, :cond_10

    return v3

    :cond_10
    return v2

    :cond_11
    :goto_11
    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge v0, v1, :cond_1a

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->safeFinishToken()V

    :cond_1a
    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mWsStatus:I

    if-nez v0, :cond_2b

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->isAllWhitespace()Z

    move-result v0

    if-eqz v0, :cond_28

    const/4 v0, 0x1

    goto :goto_29

    :cond_28
    const/4 v0, 0x2

    :goto_29
    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mWsStatus:I

    :cond_2b
    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mWsStatus:I

    if-ne v0, v3, :cond_30

    return v3

    :cond_30
    return v2
.end method

.method public final next()I
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mPendingException:Ljavax/xml/stream/XMLStreamException;

    if-nez v0, :cond_da

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mParseState:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v2, :cond_ad

    invoke-direct {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->nextFromTree()I

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    iget v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v5, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    const/16 v6, 0xc

    const/4 v7, 0x4

    if-ge v4, v5, :cond_29

    iget-boolean v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgLazyParsing:Z

    if-eqz v4, :cond_26

    iget-boolean v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mValidateText:Z

    if-eqz v4, :cond_29

    if-eq v0, v7, :cond_26

    if-ne v0, v6, :cond_29

    :cond_26
    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sr/BasicStreamReader;->finishToken(Z)V

    :cond_29
    if-ne v0, v6, :cond_5d

    iget-boolean v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mValidateText:Z

    if-eqz v1, :cond_36

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    iget-object v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1, v2, v3}, Lcom/ctc/wstx/sr/InputElementStack;->validateText(Lcom/ctc/wstx/util/TextBuffer;Z)V

    :cond_36
    iget-boolean v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgCoalesceText:Z

    if-nez v1, :cond_3e

    iget-boolean v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgReportTextAsChars:Z

    if-eqz v1, :cond_40

    :cond_3e
    move-object v8, p0

    goto :goto_5c

    :cond_40
    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrTextLength:I

    iget-object v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v2}, Lcom/ctc/wstx/util/TextBuffer;->size()I

    move-result v2

    add-int/2addr v2, v1

    iput v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrTextLength:I

    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v1}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxTextLength()J

    move-result-wide v4

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrTextLength:I

    int-to-long v6, v1

    const-string v3, "Text size"

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/ctc/wstx/sr/StreamScanner;->verifyLimit(Ljava/lang/String;JJ)V

    move-object v8, v2

    return v0

    :goto_5c
    return v7

    :cond_5d
    move-object v8, p0

    if-ne v0, v7, :cond_a4

    iget-boolean v1, v8, Lcom/ctc/wstx/sr/BasicStreamReader;->mValidateText:Z

    if-eqz v1, :cond_8a

    iget v1, v8, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v4, v1, 0x1

    iget v5, v8, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v4, v5, :cond_83

    iget-object v4, v8, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    aget-char v5, v4, v1

    const/16 v6, 0x3c

    if-ne v5, v6, :cond_83

    add-int/2addr v1, v2

    aget-char v1, v4, v1

    const/16 v4, 0x2f

    if-ne v1, v4, :cond_83

    iget-object v1, v8, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    iget-object v3, v8, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1, v3, v2}, Lcom/ctc/wstx/sr/InputElementStack;->validateText(Lcom/ctc/wstx/util/TextBuffer;Z)V

    goto :goto_8a

    :cond_83
    iget-object v1, v8, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    iget-object v2, v8, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1, v2, v3}, Lcom/ctc/wstx/sr/InputElementStack;->validateText(Lcom/ctc/wstx/util/TextBuffer;Z)V

    :cond_8a
    :goto_8a
    iget v1, v8, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrTextLength:I

    iget-object v2, v8, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v2}, Lcom/ctc/wstx/util/TextBuffer;->size()I

    move-result v2

    add-int/2addr v2, v1

    iput v2, v8, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrTextLength:I

    iget-object v1, v8, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v1}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxTextLength()J

    move-result-wide v10

    iget v1, v8, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrTextLength:I

    int-to-long v12, v1

    const-string v9, "Text size"

    invoke-virtual/range {v8 .. v13}, Lcom/ctc/wstx/sr/StreamScanner;->verifyLimit(Ljava/lang/String;JJ)V

    return v0

    :cond_a4
    if-eq v0, v2, :cond_aa

    if-ne v0, v1, :cond_a9

    goto :goto_aa

    :cond_a9
    return v0

    :cond_aa
    :goto_aa
    iput v3, v8, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrTextLength:I

    return v0

    :cond_ad
    move-object v8, p0

    if-nez v0, :cond_b4

    invoke-direct {p0, v2}, Lcom/ctc/wstx/sr/BasicStreamReader;->nextFromProlog(Z)Z

    goto :goto_c8

    :cond_b4
    if-ne v0, v1, :cond_bf

    invoke-direct {p0, v3}, Lcom/ctc/wstx/sr/BasicStreamReader;->nextFromProlog(Z)Z

    move-result v0

    if-eqz v0, :cond_c8

    iput v3, v8, Lcom/ctc/wstx/sr/BasicStreamReader;->mSecondaryToken:I

    goto :goto_c8

    :cond_bf
    const/4 v1, 0x3

    if-ne v0, v1, :cond_cb

    invoke-direct {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->nextFromMultiDocState()I

    move-result v0

    iput v0, v8, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    :cond_c8
    :goto_c8
    iget v0, v8, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    return v0

    :cond_cb
    iget v0, v8, Lcom/ctc/wstx/sr/BasicStreamReader;->mSecondaryToken:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_d4

    iput v3, v8, Lcom/ctc/wstx/sr/BasicStreamReader;->mSecondaryToken:I

    return v1

    :cond_d4
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_da
    move-object v8, p0

    const/4 v1, 0x0

    iput-object v1, v8, Lcom/ctc/wstx/sr/BasicStreamReader;->mPendingException:Ljavax/xml/stream/XMLStreamException;

    throw v0
.end method

.method public nextTag()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :goto_0
    :pswitch_0
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->next()I

    move-result v0

    const/16 v1, 0xc

    if-eq v0, v1, :cond_d

    packed-switch v0, :pswitch_data_4e

    goto :goto_33

    :pswitch_c
    return v0

    :cond_d
    :pswitch_d
    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge v1, v2, :cond_17

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/BasicStreamReader;->finishToken(Z)V

    :cond_17
    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mWsStatus:I

    const/4 v2, 0x1

    if-nez v1, :cond_29

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->isAllWhitespace()Z

    move-result v1

    if-eqz v1, :cond_26

    const/4 v1, 0x1

    goto :goto_27

    :cond_26
    const/4 v1, 0x2

    :goto_27
    iput v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mWsStatus:I

    :cond_29
    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mWsStatus:I

    if-ne v1, v2, :cond_2e

    goto :goto_0

    :cond_2e
    const-string v1, "Received non-all-whitespace CHARACTERS or CDATA event in nextTag()."

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :goto_33
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Received event "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/ctc/wstx/cfg/ErrorConsts;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", instead of START_ELEMENT or END_ELEMENT."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    goto :goto_0

    :pswitch_data_4e
    .packed-switch 0x1
        :pswitch_c
        :pswitch_c
        :pswitch_0
        :pswitch_d
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final parseQuoted(Ljava/lang/String;CLcom/ctc/wstx/util/TextBuffer;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/16 v0, 0x22

    if-eq p2, v0, :cond_1e

    const/16 v0, 0x27

    if-eq p2, v0, :cond_1e

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " in xml declaration; waited \' or \" to start a value for pseudo-attribute \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_1e
    invoke-virtual {p3}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegment()[C

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_24
    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    const-string v4, " in xml declaration"

    if-ge v2, v3, :cond_35

    iget-object v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v5, v2, 0x1

    iput v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v2, v3, v2

    goto :goto_39

    :cond_35
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v2

    :goto_39
    if-ne v2, p2, :cond_3f

    invoke-virtual {p3, v1}, Lcom/ctc/wstx/util/TextBuffer;->setCurrentLength(I)V

    return-void

    :cond_3f
    const/16 v3, 0x20

    if-lt v2, v3, :cond_47

    const/16 v3, 0x3c

    if-ne v2, v3, :cond_50

    :cond_47
    if-nez v2, :cond_4d

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->throwNullChar()V

    goto :goto_50

    :cond_4d
    invoke-virtual {p0, v2, v4}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_50
    :goto_50
    array-length v3, p1

    if-lt v1, v3, :cond_58

    invoke-virtual {p3}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object p1

    const/4 v1, 0x0

    :cond_58
    add-int/lit8 v3, v1, 0x1

    aput-char v2, p1, v1

    move v1, v3

    goto :goto_24
.end method

.method public readCDataSecondary(I)Z
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v4}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegment()[C

    move-result-object v4

    iget-object v5, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v5}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegmentSize()I

    move-result v5

    :goto_12
    if-lt v3, v2, :cond_1f

    const-string v1, " in CDATA section"

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->loadMore(Ljava/lang/String;)Z

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    :cond_1f
    add-int/lit8 v6, v3, 0x1

    aget-char v3, v1, v3

    const/16 v7, 0x20

    const/4 v8, 0x0

    if-ge v3, v7, :cond_6a

    const/16 v7, 0xa

    if-ne v3, v7, :cond_30

    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sr/StreamScanner;->markLF(I)V

    goto :goto_8b

    :cond_30
    const/16 v9, 0xd

    if-ne v3, v9, :cond_62

    iput v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    move-result v1

    if-eqz v1, :cond_53

    iget-boolean v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-nez v1, :cond_50

    add-int/lit8 v1, v5, 0x1

    aput-char v3, v4, v5

    array-length v2, v4

    if-lt v1, v2, :cond_4f

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v4

    const/4 v5, 0x0

    goto :goto_50

    :cond_4f
    move v5, v1

    :cond_50
    :goto_50
    const/16 v3, 0xa

    goto :goto_58

    :cond_53
    iget-boolean v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-eqz v1, :cond_58

    goto :goto_50

    :cond_58
    :goto_58
    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    move v9, v1

    move v7, v6

    move-object v6, v2

    goto :goto_8e

    :cond_62
    const/16 v7, 0x9

    if-eq v3, v7, :cond_8b

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_8b

    :cond_6a
    const/16 v7, 0x5d

    if-ne v3, v7, :cond_8b

    iput v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-direct {p0, v4, v5}, Lcom/ctc/wstx/sr/BasicStreamReader;->checkCDataEnd([CI)Z

    move-result v1

    if-eqz v1, :cond_78

    const/4 v1, 0x1

    return v1

    :cond_78
    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iget-object v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v4}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegment()[C

    move-result-object v4

    iget-object v5, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v5}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegmentSize()I

    move-result v5

    goto :goto_12

    :cond_8b
    :goto_8b
    move v7, v2

    move v9, v6

    move-object v6, v1

    :goto_8e
    add-int/lit8 v1, v5, 0x1

    aput-char v3, v4, v5

    array-length v2, v4

    if-lt v1, v2, :cond_c2

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    iget-boolean v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgCoalesceText:Z

    if-nez v2, :cond_a8

    array-length v2, v4

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/util/TextBuffer;->setCurrentLength(I)V

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->size()I

    move-result v2

    if-lt v2, p1, :cond_a8

    iput v9, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    return v8

    :cond_a8
    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v10

    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v1}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxTextLength()J

    move-result-wide v2

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->size()I

    move-result v1

    int-to-long v4, v1

    const-string v1, "Text size"

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/sr/StreamScanner;->verifyLimit(Ljava/lang/String;JJ)V

    move-object v4, v10

    const/4 v5, 0x0

    goto :goto_c3

    :cond_c2
    move v5, v1

    :goto_c3
    move-object v1, v6

    move v2, v7

    move v3, v9

    goto/16 :goto_12
.end method

.method public readCoalescedText(IZ)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    const v2, 0x7fffffff

    const/4 v3, 0x4

    if-eq p1, v3, :cond_39

    const/4 v4, 0x6

    if-ne p1, v4, :cond_c

    goto :goto_39

    :cond_c
    const/16 v4, 0xc

    if-ne p1, v4, :cond_1a

    iget p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    const/4 v4, 0x2

    if-gt p1, v4, :cond_18

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/BasicStreamReader;->readCDataSecondary(I)Z

    :cond_18
    :goto_18
    const/4 p1, 0x1

    goto :goto_3d

    :cond_1a
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Internal error: unexpected token "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "; expected CHARACTERS, CDATA or SPACE."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_39
    :goto_39
    invoke-virtual {p0, v2, p2}, Lcom/ctc/wstx/sr/BasicStreamReader;->readTextSecondary(IZ)Z

    :goto_3c
    const/4 p1, 0x0

    :goto_3d
    if-eqz p2, :cond_43

    iget-object v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mPendingException:Ljavax/xml/stream/XMLStreamException;

    if-nez v4, :cond_99

    :cond_43
    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v4, v5, :cond_55

    iget-object v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v4}, Lcom/ctc/wstx/util/TextBuffer;->ensureNotShared()V

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->loadMore()Z

    move-result v4

    if-nez v4, :cond_55

    goto :goto_99

    :cond_55
    iget-object v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v4, v4, v5

    const/16 v6, 0x3c

    if-ne v4, v6, :cond_93

    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    sub-int/2addr p1, v5

    const/16 v4, 0x9

    if-ge p1, v4, :cond_73

    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {p1}, Lcom/ctc/wstx/util/TextBuffer;->ensureNotShared()V

    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->ensureInput(I)Z

    move-result p1

    if-nez p1, :cond_73

    goto :goto_99

    :cond_73
    iget-object p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v5, v4, 0x1

    aget-char v5, p1, v5

    const/16 v6, 0x21

    if-ne v5, v6, :cond_99

    add-int/lit8 v5, v4, 0x2

    aget-char p1, p1, v5

    const/16 v5, 0x5b

    if-eq p1, v5, :cond_88

    goto :goto_99

    :cond_88
    add-int/lit8 v4, v4, 0x3

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->checkCData()V

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/BasicStreamReader;->readCDataSecondary(I)Z

    goto :goto_18

    :cond_93
    const/16 v5, 0x26

    if-ne v4, v5, :cond_9c

    if-nez p1, :cond_9c

    :cond_99
    :goto_99
    iput v3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    return-void

    :cond_9c
    invoke-virtual {p0, v2, p2}, Lcom/ctc/wstx/sr/BasicStreamReader;->readTextSecondary(IZ)Z

    goto :goto_3c
.end method

.method public final readEndElem()V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x4

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-direct {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->reportExtraEndElem()V

    return-void

    :cond_f
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    const-string v2, " in end tag"

    if-ge v0, v1, :cond_20

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v1, v0

    goto :goto_24

    :cond_20
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    :goto_24
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(C)Z

    move-result v1

    const/16 v3, 0x20

    const/16 v4, 0x3a

    if-nez v1, :cond_3c

    if-eq v0, v4, :cond_3c

    if-gt v0, v3, :cond_37

    const-string v1, "; missing element name?"

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_37
    const-string v1, "; expected an element name."

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_3c
    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v1}, Lcom/ctc/wstx/sr/InputElementStack;->getPrefix()Ljava/lang/String;

    move-result-object v1

    iget-object v5, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v5}, Lcom/ctc/wstx/sr/InputElementStack;->getLocalName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    if-eqz v1, :cond_a5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_a5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x0

    :goto_56
    invoke-virtual {v1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-eq v0, v9, :cond_60

    invoke-direct {p0, v1, v5, v8}, Lcom/ctc/wstx/sr/BasicStreamReader;->reportWrongEndPrefix(Ljava/lang/String;Ljava/lang/String;I)V

    return-void

    :cond_60
    add-int/lit8 v8, v8, 0x1

    if-lt v8, v7, :cond_91

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v7, :cond_73

    iget-object v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v9, v0, 0x1

    iput v9, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v7, v0

    goto :goto_77

    :cond_73
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    :goto_77
    if-eq v0, v4, :cond_7d

    invoke-direct {p0, v1, v5, v8}, Lcom/ctc/wstx/sr/BasicStreamReader;->reportWrongEndPrefix(Ljava/lang/String;Ljava/lang/String;I)V

    return-void

    :cond_7d
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v7, :cond_8c

    iget-object v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v8, v0, 0x1

    iput v8, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v7, v0

    goto :goto_a5

    :cond_8c
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    goto :goto_a5

    :cond_91
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v9, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v9, :cond_a0

    iget-object v9, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v10, v0, 0x1

    iput v10, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v9, v0

    goto :goto_56

    :cond_a0
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    goto :goto_56

    :cond_a5
    :goto_a5
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x0

    :goto_aa
    invoke-virtual {v5, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-eq v0, v9, :cond_b4

    invoke-direct {p0, v1, v5, v8}, Lcom/ctc/wstx/sr/BasicStreamReader;->reportWrongEndElem(Ljava/lang/String;Ljava/lang/String;I)V

    return-void

    :cond_b4
    add-int/lit8 v8, v8, 0x1

    if-lt v8, v7, :cond_109

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v8, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v8, :cond_c7

    iget-object v8, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v9, v0, 0x1

    iput v9, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v8, v0

    goto :goto_cb

    :cond_c7
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    :goto_cb
    const/16 v8, 0x3e

    if-gt v0, v3, :cond_d4

    invoke-virtual {p0, v2, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextInCurrAfterWS(Ljava/lang/String;C)C

    move-result v0

    goto :goto_e2

    :cond_d4
    if-ne v0, v8, :cond_d7

    goto :goto_e2

    :cond_d7
    if-eq v0, v4, :cond_df

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(C)Z

    move-result v2

    if-eqz v2, :cond_e2

    :cond_df
    invoke-direct {p0, v1, v5, v7}, Lcom/ctc/wstx/sr/BasicStreamReader;->reportWrongEndElem(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_e2
    :goto_e2
    if-eq v0, v8, :cond_e9

    const-string v1, " in end tag Expected \'>\'."

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_e9
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->validateEndElement()I

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mVldContent:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-ne v0, v1, :cond_f6

    const/4 v6, 0x1

    :cond_f6
    iput-boolean v6, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mValidateText:Z

    iget v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrDepth:I

    iget v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInputTopDepth:I

    if-ne v0, v1, :cond_103

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->handleGreedyEntityProblem(Lcom/ctc/wstx/io/WstxInputSource;)V

    :cond_103
    iget v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrDepth:I

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrDepth:I

    return-void

    :cond_109
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v9, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v9, :cond_118

    iget-object v9, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v10, v0, 0x1

    iput v10, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v9, v0

    goto :goto_aa

    :cond_118
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    goto :goto_aa
.end method

.method public final readTextSecondary(IZ)Z
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegment()[C

    move-result-object v1

    iget-object v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v2}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegmentSize()I

    move-result v2

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    :goto_12
    const/4 v6, 0x1

    if-lt v3, v5, :cond_25

    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->loadMore()Z

    move-result v3

    if-nez v3, :cond_1f

    goto/16 :goto_11c

    :cond_1f
    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    :cond_25
    move-object v7, v4

    add-int/lit8 v4, v3, 0x1

    aget-char v8, v7, v3

    const/16 v9, 0x3f

    const/4 v10, 0x0

    if-ge v8, v9, :cond_122

    const/16 v9, 0x20

    if-ge v8, v9, :cond_81

    const/16 v3, 0xa

    if-ne v8, v3, :cond_3c

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->markLF(I)V

    goto/16 :goto_122

    :cond_3c
    const/16 v9, 0xd

    if-ne v8, v9, :cond_6e

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p0, v8}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    move-result v4

    if-eqz v4, :cond_5f

    iget-boolean v4, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-nez v4, :cond_5c

    add-int/lit8 v4, v2, 0x1

    aput-char v8, v1, v2

    array-length v2, v1

    if-lt v4, v2, :cond_5b

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v1

    const/4 v2, 0x0

    goto :goto_5c

    :cond_5b
    move v2, v4

    :cond_5c
    :goto_5c
    const/16 v8, 0xa

    goto :goto_64

    :cond_5f
    iget-boolean v4, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-eqz v4, :cond_64

    goto :goto_5c

    :cond_64
    :goto_64
    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    move v6, v8

    move v8, v3

    move v3, v6

    move v6, v4

    goto/16 :goto_125

    :cond_6e
    const/16 v3, 0x9

    if-eq v8, v3, :cond_122

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/util/TextBuffer;->setCurrentLength(I)V

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p0, v8, p2}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(IZ)Lcom/ctc/wstx/exc/WstxException;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mPendingException:Ljavax/xml/stream/XMLStreamException;

    goto/16 :goto_11c

    :cond_81
    const/16 v9, 0x3c

    if-ne v8, v9, :cond_89

    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    goto/16 :goto_11c

    :cond_89
    const/16 v9, 0x26

    if-ne v8, v9, :cond_f8

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-boolean v3, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgReplaceEntities:Z

    if-eqz v3, :cond_ac

    sub-int/2addr v5, v4

    const/4 v3, 0x3

    if-lt v5, v3, :cond_9e

    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sr/StreamScanner;->resolveSimpleEntity(Z)I

    move-result v3

    if-eqz v3, :cond_9e

    goto :goto_b9

    :cond_9e
    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sr/StreamScanner;->fullyResolveEntity(Z)I

    move-result v3

    if-nez v3, :cond_b9

    iget-object v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    goto/16 :goto_12

    :cond_ac
    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sr/StreamScanner;->resolveCharOnlyEntity(Z)I

    move-result v3

    if-nez v3, :cond_b9

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v1, v6

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    goto/16 :goto_11c

    :cond_b9
    :goto_b9
    const v5, 0xffff

    if-gt v3, v5, :cond_c1

    :goto_be
    int-to-char v3, v3

    move v8, v3

    goto :goto_f0

    :cond_c1
    const/high16 v5, 0x10000

    sub-int/2addr v3, v5

    array-length v5, v1

    if-lt v2, v5, :cond_ce

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v1

    const/4 v2, 0x0

    :cond_ce
    add-int/lit8 v5, v2, 0x1

    shr-int/lit8 v6, v3, 0xa

    const v8, 0xd800

    add-int/2addr v6, v8

    int-to-char v6, v6

    aput-char v6, v1, v2

    array-length v2, v1

    if-lt v5, v2, :cond_e8

    const v2, 0x7fffffff

    invoke-direct {p0, v4, v1, v2}, Lcom/ctc/wstx/sr/BasicStreamReader;->_expandOutputForText(I[CI)[C

    move-result-object v1

    if-nez v1, :cond_e6

    return v10

    :cond_e6
    const/4 v2, 0x0

    goto :goto_e9

    :cond_e8
    move v2, v5

    :goto_e9
    and-int/lit16 v3, v3, 0x3ff

    const v4, 0xdc00

    add-int/2addr v3, v4

    goto :goto_be

    :goto_f0
    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    move v6, v3

    move v3, v8

    move v8, v4

    goto :goto_125

    :cond_f8
    const/16 v9, 0x3e

    if-ne v8, v9, :cond_122

    const/4 v9, 0x2

    if-le v4, v9, :cond_122

    add-int/lit8 v9, v3, -0x2

    aget-char v9, v7, v9

    const/16 v11, 0x5d

    if-ne v9, v11, :cond_122

    add-int/lit8 v3, v3, -0x1

    aget-char v3, v7, v3

    if-ne v3, v11, :cond_122

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/util/TextBuffer;->setCurrentLength(I)V

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_BRACKET_IN_TEXT:Ljava/lang/String;

    invoke-virtual {p0, v1, p2}, Lcom/ctc/wstx/sr/StreamScanner;->throwWfcException(Ljava/lang/String;Z)Lcom/ctc/wstx/exc/WstxException;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mPendingException:Ljavax/xml/stream/XMLStreamException;

    :goto_11c
    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/util/TextBuffer;->setCurrentLength(I)V

    return v6

    :cond_122
    :goto_122
    move v6, v4

    move v3, v8

    move v8, v5

    :goto_125
    add-int/lit8 v4, v2, 0x1

    aput-char v3, v1, v2

    array-length v2, v1

    if-lt v4, v2, :cond_149

    invoke-direct {p0, v6, v1, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->_expandOutputForText(I[CI)[C

    move-result-object v11

    if-nez v11, :cond_133

    return v10

    :cond_133
    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v1}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxTextLength()J

    move-result-wide v2

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->size()I

    move-result v1

    int-to-long v4, v1

    const-string v1, "Text size"

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/sr/StreamScanner;->verifyLimit(Ljava/lang/String;JJ)V

    move-object v1, v11

    const/4 v2, 0x0

    goto :goto_14a

    :cond_149
    move v2, v4

    :goto_14a
    move v3, v6

    move-object v4, v7

    move v5, v8

    goto/16 :goto_12
.end method

.method public reportInvalidContent(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string p1, "Internal error: sub-class should override method"

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    return-void
.end method

.method public require(ILjava/lang/String;Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    if-eq v0, p1, :cond_11

    const/16 v1, 0xc

    if-ne v0, v1, :cond_11

    iget-boolean v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgCoalesceText:Z

    if-nez v1, :cond_10

    iget-boolean v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCfgReportTextAsChars:Z

    if-eqz v1, :cond_11

    :cond_10
    const/4 v0, 0x4

    :cond_11
    if-eq p1, v0, :cond_34

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected type "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", current type "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_34
    const-string p1, ")"

    const/4 v1, 0x2

    const/4 v2, 0x1

    const-string v3, "\'."

    if-eqz p3, :cond_75

    if-eq v0, v2, :cond_5e

    if-eq v0, v1, :cond_5e

    const/16 v4, 0x9

    if-eq v0, v4, :cond_5e

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Expected non-null local name, but current token not a START_ELEMENT, END_ELEMENT or ENTITY_REFERENCE (was "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    invoke-virtual {p0, v5}, Lcom/ctc/wstx/sr/StreamScanner;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_5e
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->getLocalName()Ljava/lang/String;

    move-result-object v4

    if-eq v4, p3, :cond_75

    invoke-virtual {v4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_75

    const-string v5, "Expected local name \'"

    const-string v6, "\'; current local name \'"

    invoke-static {v5, p3, v6, v4, v3}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_75
    if-eqz p2, :cond_cf

    if-eq v0, v2, :cond_93

    if-eq v0, v1, :cond_93

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "Expected non-null NS URI, but current token not a START_ELEMENT or END_ELEMENT (was "

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_93
    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/InputElementStack;->getNsURI()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    if-nez p3, :cond_bc

    if-eqz p1, :cond_cf

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_cf

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Expected empty namespace, instead have \'"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    return-void

    :cond_bc
    if-eq p2, p1, :cond_cf

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_cf

    const-string p3, "Expected namespace \'"

    const-string v0, "\'; have \'"

    invoke-static {p3, p2, v0, p1, v3}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_cf
    return-void
.end method

.method public safeEnsureFinishToken()V
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTokenState:I

    iget v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStTextThreshold:I

    if-ge v0, v1, :cond_9

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->safeFinishToken()V

    :cond_9
    return-void
.end method

.method public safeFinishToken()V
    .registers 3

    :try_start_0
    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->finishToken(Z)V
    :try_end_b
    .catch Ljavax/xml/stream/XMLStreamException; {:try_start_0 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwLazyError(Ljava/lang/Exception;)V

    return-void
.end method

.method public setFeature(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    new-instance p2, Ljava/lang/IllegalArgumentException;

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_UNKNOWN_FEATURE:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/api/ReaderConfig;->setProperty(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1b

    const-string v0, "com.ctc.wstx.baseURL"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1b

    iget-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->getBaseURL()Ljava/net/URL;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/io/WstxInputSource;->overrideSource(Ljava/net/URL;)V

    :cond_1b
    return p2
.end method

.method public setValidationProblemHandler(Lorg/codehaus/stax2/validation/ValidationProblemHandler;)Lorg/codehaus/stax2/validation/ValidationProblemHandler;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public skipElement()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_17

    const/4 v0, 0x1

    :cond_6
    :goto_6
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->next()I

    move-result v2

    if-ne v2, v1, :cond_f

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_f
    const/4 v3, 0x2

    if-ne v2, v3, :cond_6

    add-int/lit8 v0, v0, -0x1

    if-nez v0, :cond_6

    return-void

    :cond_17
    new-instance v0, Ljava/lang/IllegalStateException;

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_STELEM:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final skipEquals(Ljava/lang/String;Ljava/lang/String;)C
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sr/StreamScanner;->getNextInCurrAfterWS(Ljava/lang/String;)C

    move-result v0

    const/16 v1, 0x3d

    if-eq v0, v1, :cond_1e

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " in xml declaration; expected \'=\' to follow pseudo-attribute \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_1e
    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sr/StreamScanner;->getNextInCurrAfterWS(Ljava/lang/String;)C

    move-result p1

    return p1
.end method

.method public final skipWS(C)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/16 v0, 0x20

    if-le p1, v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    :goto_6
    const/16 v1, 0xa

    if-eq p1, v1, :cond_19

    const/16 v1, 0xd

    if-ne p1, v1, :cond_f

    goto :goto_19

    :cond_f
    if-eq p1, v0, :cond_1c

    const/16 v1, 0x9

    if-eq p1, v1, :cond_1c

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_1c

    :cond_19
    :goto_19
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    :cond_1c
    :goto_1c
    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    const/4 v2, 0x1

    if-lt p1, v1, :cond_2a

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->loadMoreFromCurrent()Z

    move-result p1

    if-nez p1, :cond_2a

    return v2

    :cond_2a
    iget-object p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char p1, p1, v1

    if-le p1, v0, :cond_33

    return v2

    :cond_33
    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    goto :goto_6
.end method

.method public standaloneSet()Z
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDocStandalone:I

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public stopValidatingAgainst(Lorg/codehaus/stax2/validation/XMLValidationSchema;)Lorg/codehaus/stax2/validation/XMLValidator;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public stopValidatingAgainst(Lorg/codehaus/stax2/validation/XMLValidator;)Lorg/codehaus/stax2/validation/XMLValidator;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public throwNotTextualOrElem(I)V
    .registers 6

    new-instance v0, Ljava/lang/IllegalStateException;

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_ELEM_OR_TEXT:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public throwUnexpectedEOF()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "; was expecting a close tag for element <"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v1}, Lcom/ctc/wstx/sr/InputElementStack;->getTopElementDesc()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedEOF(Ljava/lang/String;)V

    return-void
.end method

.method public validateAgainst(Lorg/codehaus/stax2/validation/XMLValidationSchema;)Lorg/codehaus/stax2/validation/XMLValidator;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public withStartElement(Lcom/ctc/wstx/sr/ElemCallback;Ljavax/xml/stream/Location;)Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mCurrToken:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_7

    const/4 p1, 0x0

    return-object p1

    :cond_7
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->getName()Ljavax/xml/namespace/QName;

    move-result-object v2

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0, p2}, Lcom/ctc/wstx/sr/InputElementStack;->createNonTransientNsContext(Ljavax/xml/stream/Location;)Lcom/ctc/wstx/util/BaseNsContext;

    move-result-object v3

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mAttrCollector:Lcom/ctc/wstx/sr/AttributeCollector;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/AttributeCollector;->buildAttrOb()Lcom/ctc/wstx/sr/ElemAttrs;

    move-result-object v4

    iget-boolean v5, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mStEmptyElem:Z

    move-object v0, p1

    move-object v1, p2

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/sr/ElemCallback;->withStartElement(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Lcom/ctc/wstx/util/BaseNsContext;Lcom/ctc/wstx/sr/ElemAttrs;Z)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
