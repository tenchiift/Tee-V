###### Class com.ctc.wstx.dtd.FullDTDReader (com.ctc.wstx.dtd.FullDTDReader)
.class public Lcom/ctc/wstx/dtd/FullDTDReader;
.super Lcom/ctc/wstx/dtd/MinimalDTDReader;


# static fields
.field static final ENTITY_EXP_GE:Ljava/lang/Boolean;

.field static final ENTITY_EXP_PE:Ljava/lang/Boolean;

.field static final INTERN_SHARED_NAMES:Z


# instance fields
.field final mAccessKey:Lcom/ctc/wstx/util/PrefixedName;

.field mAnyDTDppFeatures:Z

.field final mCfgFullyValidating:Z

.field final mCfgSupportDTDPP:Z

.field mCheckForbiddenPEs:Z

.field final mConfigFlags:I

.field mCurrAttrDefault:Lcom/ctc/wstx/dtd/DefaultAttrValue;

.field mCurrDeclaration:Ljava/lang/String;

.field mDefaultNsURI:Ljava/lang/String;

.field mElements:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Lcom/ctc/wstx/util/PrefixedName;",
            "Lcom/ctc/wstx/dtd/DTDElement;",
            ">;"
        }
    .end annotation
.end field

.field final mEventListener:Lcom/ctc/wstx/dtd/DTDEventListener;

.field mExpandingPE:Z

.field mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

.field mGeneralEntities:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;"
        }
    .end annotation
.end field

.field mIncludeCount:I

.field mNamespaces:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mNotationForwardRefs:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljavax/xml/stream/Location;",
            ">;"
        }
    .end annotation
.end field

.field mNotations:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljavax/xml/stream/events/NotationDeclaration;",
            ">;"
        }
    .end annotation
.end field

.field mParamEntities:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;"
        }
    .end annotation
.end field

.field final mPredefdGEs:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;"
        }
    .end annotation
.end field

.field final mPredefdNotations:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljavax/xml/stream/events/NotationDeclaration;",
            ">;"
        }
    .end annotation
.end field

.field final mPredefdPEs:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/ent/EntityDecl;",
            ">;"
        }
    .end annotation
.end field

.field mRefdGEs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mRefdPEs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mSharedEnumValues:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mSharedNames:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/ctc/wstx/util/PrefixedName;",
            "Lcom/ctc/wstx/util/PrefixedName;",
            ">;"
        }
    .end annotation
.end field

.field transient mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

.field mUsesPredefdEntities:Z

.field mUsesPredefdNotations:Z

.field mValueBuffer:Lcom/ctc/wstx/util/TextBuffer;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sput-object v0, Lcom/ctc/wstx/dtd/FullDTDReader;->ENTITY_EXP_GE:Ljava/lang/Boolean;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sput-object v0, Lcom/ctc/wstx/dtd/FullDTDReader;->ENTITY_EXP_PE:Ljava/lang/Boolean;

    return-void
.end method

.method private constructor <init>(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/dtd/DTDSubset;ZI)V
    .registers 13

    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/ctc/wstx/dtd/FullDTDReader;-><init>(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;ZLcom/ctc/wstx/dtd/DTDSubset;ZI)V

    iget p1, v0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrDepth:I

    const/4 p2, 0x0

    invoke-virtual {v1, p0, p1, p2}, Lcom/ctc/wstx/io/WstxInputSource;->initInputLocation(Lcom/ctc/wstx/io/WstxInputData;II)V

    return-void
.end method

.method private constructor <init>(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;ZI)V
    .registers 12

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v5, p3

    move v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/ctc/wstx/dtd/FullDTDReader;-><init>(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;ZLcom/ctc/wstx/dtd/DTDSubset;ZI)V

    return-void
.end method

.method private constructor <init>(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;ZLcom/ctc/wstx/dtd/DTDSubset;ZI)V
    .registers 8

    invoke-direct {p0, p1, p2, p3}, Lcom/ctc/wstx/dtd/MinimalDTDReader;-><init>(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Z)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mUsesPredefdEntities:Z

    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mUsesPredefdNotations:Z

    const/4 p3, 0x0

    iput-object p3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mSharedNames:Ljava/util/HashMap;

    iput-object p3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mSharedEnumValues:Ljava/util/HashMap;

    iput-object p3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCurrAttrDefault:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mExpandingPE:Z

    iput-object p3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mValueBuffer:Lcom/ctc/wstx/util/TextBuffer;

    iput p1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mIncludeCount:I

    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCheckForbiddenPEs:Z

    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mAnyDTDppFeatures:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mDefaultNsURI:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mNamespaces:Ljava/util/HashMap;

    iput-object p3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iput-object p3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    new-instance v0, Lcom/ctc/wstx/util/PrefixedName;

    invoke-direct {v0, p3, p3}, Lcom/ctc/wstx/util/PrefixedName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mAccessKey:Lcom/ctc/wstx/util/PrefixedName;

    iput p6, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocXmlVersion:I

    invoke-virtual {p2}, Lcom/ctc/wstx/api/ReaderConfig;->isXml11()Z

    move-result p6

    iput-boolean p6, p0, Lcom/ctc/wstx/io/WstxInputData;->mXml11:Z

    invoke-virtual {p2}, Lcom/ctc/wstx/api/ReaderConfig;->getConfigFlags()I

    move-result p2

    iput p2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mConfigFlags:I

    const/high16 p6, 0x80000

    and-int/2addr p2, p6

    if-eqz p2, :cond_3f

    const/4 p2, 0x1

    goto :goto_40

    :cond_3f
    const/4 p2, 0x0

    :goto_40
    iput-boolean p2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCfgSupportDTDPP:Z

    iput-boolean p5, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCfgFullyValidating:Z

    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mUsesPredefdEntities:Z

    iput-object p3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mParamEntities:Ljava/util/HashMap;

    iput-object p3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mRefdPEs:Ljava/util/Set;

    iput-object p3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mRefdGEs:Ljava/util/Set;

    iput-object p3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mGeneralEntities:Ljava/util/HashMap;

    if-nez p4, :cond_52

    move-object p1, p3

    goto :goto_56

    :cond_52
    invoke-virtual {p4}, Lcom/ctc/wstx/dtd/DTDSubset;->getParameterEntityMap()Ljava/util/HashMap;

    move-result-object p1

    :goto_56
    if-eqz p1, :cond_62

    invoke-virtual {p1}, Ljava/util/HashMap;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_5f

    goto :goto_62

    :cond_5f
    iput-object p1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mPredefdPEs:Ljava/util/HashMap;

    goto :goto_64

    :cond_62
    :goto_62
    iput-object p3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mPredefdPEs:Ljava/util/HashMap;

    :goto_64
    if-nez p4, :cond_68

    move-object p1, p3

    goto :goto_6c

    :cond_68
    invoke-virtual {p4}, Lcom/ctc/wstx/dtd/DTDSubset;->getGeneralEntityMap()Ljava/util/HashMap;

    move-result-object p1

    :goto_6c
    if-eqz p1, :cond_78

    invoke-virtual {p1}, Ljava/util/HashMap;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_75

    goto :goto_78

    :cond_75
    iput-object p1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mPredefdGEs:Ljava/util/HashMap;

    goto :goto_7a

    :cond_78
    :goto_78
    iput-object p3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mPredefdGEs:Ljava/util/HashMap;

    :goto_7a
    if-nez p4, :cond_7e

    move-object p1, p3

    goto :goto_82

    :cond_7e
    invoke-virtual {p4}, Lcom/ctc/wstx/dtd/DTDSubset;->getNotationMap()Ljava/util/HashMap;

    move-result-object p1

    :goto_82
    if-eqz p1, :cond_8e

    invoke-virtual {p1}, Ljava/util/HashMap;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_8b

    goto :goto_8e

    :cond_8b
    iput-object p1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mPredefdNotations:Ljava/util/HashMap;

    goto :goto_90

    :cond_8e
    :goto_8e
    iput-object p3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mPredefdNotations:Ljava/util/HashMap;

    :goto_90
    iget-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->getDTDEventListener()Lcom/ctc/wstx/dtd/DTDEventListener;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mEventListener:Lcom/ctc/wstx/dtd/DTDEventListener;

    return-void
.end method

.method private _reportBadDirective(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string v0, "Unrecognized DTD directive \'<!"

    const-string v1, " >\'; expected ATTLIST, ELEMENT, ENTITY or NOTATION"

    invoke-static {v0, p1, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCfgSupportDTDPP:Z

    if-eqz v0, :cond_12

    const-string v0, " (or, for DTD++, TARGETNS)"

    invoke-static {p1, v0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_12
    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    return-void
.end method

.method private _reportUndefinedNotationRefs()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mNotationForwardRefs:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mNotationForwardRefs:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, " referenced notation"

    const-string v3, ""

    invoke-static {v0, v3, v2}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v4, 0x1

    if-ne v0, v4, :cond_22

    goto :goto_24

    :cond_22
    const-string v3, "s"

    :goto_24
    const-string v0, " undefined: first one \'"

    const-string v4, "\'"

    invoke-static {v2, v3, v0, v1, v4}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportVCViolation(Ljava/lang/String;)V

    return-void
.end method

.method private _reportVCViolation(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCfgFullyValidating:Z

    if-eqz v0, :cond_9

    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/StreamScanner;->reportValidationProblem(Ljava/lang/String;I)V

    return-void

    :cond_9
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/StreamScanner;->reportValidationProblem(Ljava/lang/String;I)V

    return-void
.end method

.method private _reportWFCViolation(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    return-void
.end method

.method private _reportWFCViolation(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method private _reportWarning(Ljavax/xml/stream/XMLReporter;Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/Location;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p1, :cond_b

    new-instance v0, Lorg/codehaus/stax2/validation/XMLValidationProblem;

    const/4 v1, 0x1

    invoke-direct {v0, p4, p3, v1, p2}, Lorg/codehaus/stax2/validation/XMLValidationProblem;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {p1, p3, p2, v0, p4}, Ljavax/xml/stream/XMLReporter;->report(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljavax/xml/stream/Location;)V

    :cond_b
    return-void
.end method

.method private attrDesc(Ljava/lang/Object;Lcom/ctc/wstx/util/PrefixedName;)Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Attribute \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "\' (of element <"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ">)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private checkInclusion()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/MinimalDTDReader;->mIsExternal:Z

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mRootInput:Lcom/ctc/wstx/io/WstxInputSource;

    if-ne v0, v1, :cond_f

    const-string v0, "Internal DTD subset can not use (INCLUDE/IGNORE) directives (except via external entities)"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    :cond_f
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v1

    const/16 v2, 0x49

    if-eq v1, v2, :cond_21

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5e

    :cond_21
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v1

    const/16 v2, 0x47

    if-ne v1, v2, :cond_3c

    const-string v0, "NORE"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_35

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->handleIgnored()V

    return-void

    :cond_35
    const-string v1, "IG"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5e

    :cond_3c
    const/16 v2, 0x4e

    if-ne v1, v2, :cond_53

    const-string v0, "CLUDE"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4c

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->handleIncluded()V

    return-void

    :cond_4c
    const-string v1, "IN"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5e

    :cond_53
    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const-string v0, "I"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_5e
    const-string v1, "Unrecognized directive \'"

    const-string v2, "\'; expected either \'IGNORE\' or \'INCLUDE\'"

    invoke-static {v1, v0, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    return-void
.end method

.method private checkPublicSystemKeyword(C)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/16 v0, 0x50

    const/4 v1, 0x0

    if-ne p1, v0, :cond_16

    const-string p1, "UBLIC"

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_f

    const/4 p1, 0x1

    return p1

    :cond_f
    const-string v0, "P"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_3d

    :cond_16
    const/16 v0, 0x53

    if-ne p1, v0, :cond_2a

    const-string p1, "YSTEM"

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_23

    return v1

    :cond_23
    const-string v0, "S"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_3d

    :cond_2a
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(C)Z

    move-result v0

    if-nez v0, :cond_35

    const-string v0, "; expected \'PUBLIC\' or \'SYSTEM\' keyword"

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_35
    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_3d
    const-string v0, "Unrecognized keyword \'"

    const-string v2, "\'; expected \'PUBLIC\' or \'SYSTEM\'"

    invoke-static {v0, p1, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    return v1
.end method

.method private static combineArities(CC)C
    .registers 3

    if-ne p0, p1, :cond_3

    goto :goto_a

    :cond_3
    const/16 v0, 0x20

    if-ne p0, v0, :cond_8

    return p1

    :cond_8
    if-ne p1, v0, :cond_b

    :goto_a
    return p0

    :cond_b
    const/16 p0, 0x2a

    return p0
.end method

.method private dtdNextIfAvailable()C
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v1, :cond_f

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v1, v0

    goto :goto_1e

    :cond_f
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->peekNext()I

    move-result v0

    if-gez v0, :cond_17

    const/4 v0, 0x0

    return v0

    :cond_17
    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    int-to-char v0, v0

    :goto_1e
    if-nez v0, :cond_23

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->throwNullChar()V

    :cond_23
    return v0
.end method

.method private elemDesc(Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Element <"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ">)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private entityDesc(Lcom/ctc/wstx/io/WstxInputSource;)Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Entity &"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/ctc/wstx/io/WstxInputSource;->getEntityId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ";"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private expandPE()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCheckForbiddenPEs:Z

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwForbiddenPE()V

    :cond_7
    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    const/4 v1, 0x1

    if-eqz v0, :cond_55

    iget-object v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v3, v1

    invoke-virtual {v0, v2, v3}, Lcom/ctc/wstx/dtd/DTDWriter;->flush([CI)V

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDWriter;->disableOutput()V

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v2, :cond_28

    iget-object v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v2, v0

    goto :goto_2c

    :cond_28
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    :goto_2c
    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDName(C)Ljava/lang/String;

    move-result-object v0

    :try_start_30
    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v2, v3, :cond_41

    iget-object v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v2, v3, v2

    goto :goto_45

    :catchall_3f
    move-exception v0

    goto :goto_4d

    :cond_41
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v2
    :try_end_45
    .catchall {:try_start_30 .. :try_end_45} :catchall_3f

    :goto_45
    iget-object v3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v3, v4}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    goto :goto_7f

    :goto_4d
    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    throw v0

    :cond_55
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v2, :cond_64

    iget-object v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v2, v0

    goto :goto_68

    :cond_64
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    :goto_68
    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDName(C)Ljava/lang/String;

    move-result-object v0

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v2, v3, :cond_7b

    iget-object v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v2, v3, v2

    goto :goto_7f

    :cond_7b
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v2

    :goto_7f
    const/16 v3, 0x3b

    if-eq v2, v3, :cond_88

    const-string v3, "; expected \';\' to end parameter entity name"

    invoke-direct {p0, v2, v3}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_88
    iput-boolean v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mExpandingPE:Z

    sget-object v2, Lcom/ctc/wstx/dtd/FullDTDReader;->ENTITY_EXP_PE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v1, v2}, Lcom/ctc/wstx/sr/StreamScanner;->expandEntity(Ljava/lang/String;ZLjava/lang/Object;)Lcom/ctc/wstx/ent/EntityDecl;

    return-void
.end method

.method private findSharedName(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/util/PrefixedName;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mSharedNames:Ljava/util/HashMap;

    if-nez v0, :cond_c

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mSharedNames:Ljava/util/HashMap;

    goto :goto_1a

    :cond_c
    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mAccessKey:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {v1, p1, p2}, Lcom/ctc/wstx/util/PrefixedName;->reset(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/util/PrefixedName;

    if-eqz v1, :cond_1a

    return-object v1

    :cond_1a
    :goto_1a
    new-instance v1, Lcom/ctc/wstx/util/PrefixedName;

    invoke-direct {v1, p1, p2}, Lcom/ctc/wstx/util/PrefixedName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method

.method public static flattenExternalSubset(Lcom/ctc/wstx/io/WstxInputSource;Ljava/io/Writer;ZZZ)Lcom/ctc/wstx/dtd/DTDSubset;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {}, Lcom/ctc/wstx/api/ReaderConfig;->createFullDefaults()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v0

    new-instance v1, Lcom/ctc/wstx/util/SymbolTable;

    invoke-direct {v1}, Lcom/ctc/wstx/util/SymbolTable;-><init>()V

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/api/ReaderConfig;->createNonShared(Lcom/ctc/wstx/util/SymbolTable;)Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v4

    new-instance v2, Lcom/ctc/wstx/dtd/FullDTDReader;

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/dtd/FullDTDReader;-><init>(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/dtd/DTDSubset;ZI)V

    invoke-virtual {v2, p1, p2, p3, p4}, Lcom/ctc/wstx/dtd/FullDTDReader;->setFlattenWriter(Ljava/io/Writer;ZZZ)V

    invoke-virtual {v2}, Lcom/ctc/wstx/dtd/FullDTDReader;->parseDTD()Lcom/ctc/wstx/dtd/DTDSubset;

    move-result-object p0

    invoke-direct {v2}, Lcom/ctc/wstx/dtd/FullDTDReader;->flushFlattenWriter()V

    invoke-virtual {p1}, Ljava/io/Writer;->flush()V

    return-object p0
.end method

.method private flushFlattenWriter()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/dtd/DTDWriter;->flush([CI)V

    return-void
.end method

.method private getElementMap()Ljava/util/LinkedHashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/LinkedHashMap<",
            "Lcom/ctc/wstx/util/PrefixedName;",
            "Lcom/ctc/wstx/dtd/DTDElement;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mElements:Ljava/util/LinkedHashMap;

    if-nez v0, :cond_b

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mElements:Ljava/util/LinkedHashMap;

    :cond_b
    return-object v0
.end method

.method private getNextExpanded()C
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :goto_0
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v1, :cond_f

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v1, v0

    goto :goto_17

    :cond_f
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getErrorMsg()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v0

    :goto_17
    const/16 v1, 0x25

    if-eq v0, v1, :cond_1c

    return v0

    :cond_1c
    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->expandPE()V

    goto :goto_0
.end method

.method private getTextBuffer()Lcom/ctc/wstx/util/TextBuffer;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    if-nez v0, :cond_e

    invoke-static {}, Lcom/ctc/wstx/util/TextBuffer;->createTemporaryBuffer()Lcom/ctc/wstx/util/TextBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->resetInitialized()V

    goto :goto_11

    :cond_e
    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->resetWithEmpty()V

    :goto_11
    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    return-object v0
.end method

.method private handleAttlistDecl()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipObligatoryDtdWs()C

    move-result v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDQName(C)Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getStartLocation()Lorg/codehaus/stax2/XMLStreamLocation2;

    move-result-object v1

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->getElementMap()Ljava/util/LinkedHashMap;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ctc/wstx/dtd/DTDElement;

    if-nez v3, :cond_21

    iget-object v3, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-static {v3, v1, v0}, Lcom/ctc/wstx/dtd/DTDElement;->createPlaceholder(Lcom/ctc/wstx/api/ReaderConfig;Ljavax/xml/stream/Location;Lcom/ctc/wstx/util/PrefixedName;)Lcom/ctc/wstx/dtd/DTDElement;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_21
    const/4 v0, 0x0

    :goto_22
    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->getNextExpanded()C

    move-result v2

    invoke-static {v2}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_36

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v2, v5

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-direct {p0, v5}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v2

    :cond_36
    const/16 v4, 0x3e

    if-ne v2, v4, :cond_3b

    return-void

    :cond_3b
    invoke-direct {p0, v3, v2, v0, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->handleAttrDecl(Lcom/ctc/wstx/dtd/DTDElement;CILjavax/xml/stream/Location;)V

    add-int/2addr v0, v5

    goto :goto_22
.end method

.method private handleAttrDecl(Lcom/ctc/wstx/dtd/DTDElement;CILjavax/xml/stream/Location;)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct {p0, p2}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDQName(C)Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v2

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipObligatoryDtdWs()C

    move-result p2

    const/4 p3, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/16 v0, 0x28

    if-ne p2, v0, :cond_17

    invoke-direct {p0, p1, v2, v8}, Lcom/ctc/wstx/dtd/FullDTDReader;->parseEnumerated(Lcom/ctc/wstx/dtd/DTDElement;Lcom/ctc/wstx/util/PrefixedName;Z)Lcom/ctc/wstx/util/WordResolver;

    move-result-object p2

    move-object v3, v2

    const/4 v6, 0x1

    goto/16 :goto_aa

    :cond_17
    invoke-direct {p0, p2}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDName(C)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, v8}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x43

    const/4 v4, 0x0

    if-eq v1, v3, :cond_8d

    const/16 v3, 0x45

    if-eq v1, v3, :cond_7b

    const/16 v3, 0x49

    if-eq v1, v3, :cond_61

    const/16 v3, 0x4e

    if-eq v1, v3, :cond_32

    goto/16 :goto_95

    :cond_32
    const-string v1, "NOTATION"

    if-ne p2, v1, :cond_4a

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipObligatoryDtdWs()C

    move-result p2

    if-eq p2, v0, :cond_41

    const-string v0, "Excepted \'(\' to start the list of NOTATION ids"

    invoke-direct {p0, p2, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_41
    invoke-direct {p0, p1, v2, v7}, Lcom/ctc/wstx/dtd/FullDTDReader;->parseEnumerated(Lcom/ctc/wstx/dtd/DTDElement;Lcom/ctc/wstx/util/PrefixedName;Z)Lcom/ctc/wstx/util/WordResolver;

    move-result-object p2

    const/4 v0, 0x7

    move-object v3, v2

    const/4 v6, 0x7

    goto/16 :goto_aa

    :cond_4a
    const-string v0, "NMTOKEN"

    if-ne p2, v0, :cond_56

    const/16 v0, 0x8

    move-object v3, v2

    move-object p2, v4

    const/16 v6, 0x8

    goto/16 :goto_aa

    :cond_56
    const-string v0, "NMTOKENS"

    if-ne p2, v0, :cond_95

    const/16 v0, 0x9

    move-object v3, v2

    move-object p2, v4

    const/16 v6, 0x9

    goto :goto_aa

    :cond_61
    const-string v0, "ID"

    if-ne p2, v0, :cond_69

    move-object v3, v2

    move-object p2, v4

    const/4 v6, 0x2

    goto :goto_aa

    :cond_69
    const-string v0, "IDREF"

    if-ne p2, v0, :cond_72

    const/4 v0, 0x3

    move-object v3, v2

    move-object p2, v4

    const/4 v6, 0x3

    goto :goto_aa

    :cond_72
    const-string v0, "IDREFS"

    if-ne p2, v0, :cond_95

    const/4 v0, 0x4

    move-object v3, v2

    move-object p2, v4

    const/4 v6, 0x4

    goto :goto_aa

    :cond_7b
    const-string v0, "ENTITY"

    if-ne p2, v0, :cond_84

    const/4 v0, 0x5

    move-object v3, v2

    move-object p2, v4

    const/4 v6, 0x5

    goto :goto_aa

    :cond_84
    const-string v0, "ENTITIES"

    if-ne p2, v0, :cond_95

    const/4 v0, 0x6

    move-object v3, v2

    move-object p2, v4

    const/4 v6, 0x6

    goto :goto_aa

    :cond_8d
    const-string v0, "CDATA"

    if-ne p2, v0, :cond_95

    :goto_91
    move-object v3, v2

    move-object p2, v4

    const/4 v6, 0x0

    goto :goto_aa

    :cond_95
    :goto_95
    const-string v0, "Unrecognized attribute type \'"

    const-string v1, "\'"

    invoke-static {v0, p2, v1}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_DTD_ATTR_TYPE:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, p1, v2}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDAttrError(Ljava/lang/String;Lcom/ctc/wstx/dtd/DTDElement;Lcom/ctc/wstx/util/PrefixedName;)V

    goto :goto_91

    :goto_aa
    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipObligatoryDtdWs()C

    move-result v2

    const/16 v0, 0x23

    if-ne v2, v0, :cond_ff

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->getNextExpanded()C

    move-result v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDName(C)Ljava/lang/String;

    move-result-object v0

    const-string v1, "REQUIRED"

    if-ne v0, v1, :cond_c5

    invoke-static {}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->constructRequired()Lcom/ctc/wstx/dtd/DefaultAttrValue;

    move-result-object v0

    :goto_c2
    move-object v4, p4

    move-object p4, p0

    goto :goto_e2

    :cond_c5
    const-string v1, "IMPLIED"

    if-ne v0, v1, :cond_ce

    invoke-static {}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->constructImplied()Lcom/ctc/wstx/dtd/DefaultAttrValue;

    move-result-object v0

    goto :goto_c2

    :cond_ce
    const-string v1, "FIXED"

    if-ne v0, v1, :cond_e7

    invoke-static {}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->constructFixed()Lcom/ctc/wstx/dtd/DefaultAttrValue;

    move-result-object v1

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipObligatoryDtdWs()C

    move-result v2

    const/4 v5, 0x1

    move-object v0, p0

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/dtd/FullDTDReader;->parseAttrDefaultValue(Lcom/ctc/wstx/dtd/DefaultAttrValue;CLcom/ctc/wstx/util/PrefixedName;Ljavax/xml/stream/Location;Z)V

    move-object p4, v0

    move-object v0, v1

    :goto_e2
    move-object v9, v0

    move-object v0, p4

    move-object p4, v4

    move-object v4, v9

    goto :goto_10c

    :cond_e7
    move-object p4, p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Unrecognized attribute default value directive #"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p3, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_DTD_DEFAULT_TYPE:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, p1, v3}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDAttrError(Ljava/lang/String;Lcom/ctc/wstx/dtd/DTDElement;Lcom/ctc/wstx/util/PrefixedName;)V

    return-void

    :cond_ff
    move-object v4, p4

    move-object p4, p0

    invoke-static {}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->constructOptional()Lcom/ctc/wstx/dtd/DefaultAttrValue;

    move-result-object v1

    const/4 v5, 0x0

    move-object v0, p4

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/dtd/FullDTDReader;->parseAttrDefaultValue(Lcom/ctc/wstx/dtd/DefaultAttrValue;CLcom/ctc/wstx/util/PrefixedName;Ljavax/xml/stream/Location;Z)V

    move-object p4, v4

    move-object v4, v1

    :goto_10c
    if-ne v6, p3, :cond_11e

    invoke-virtual {v4}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->hasDefaultValue()Z

    move-result v1

    if-eqz v1, :cond_11e

    iget-boolean v1, v0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCfgFullyValidating:Z

    if-eqz v1, :cond_133

    const-string v1, "has type ID; can not have a default (or #FIXED) value (XML 1.0/#3.3.1)"

    invoke-direct {p0, v1, p1, v3}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDAttrError(Ljava/lang/String;Lcom/ctc/wstx/dtd/DTDElement;Lcom/ctc/wstx/util/PrefixedName;)V

    goto :goto_133

    :cond_11e
    iget-object v1, v0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v1}, Lcom/ctc/wstx/api/ReaderConfig;->willDoXmlIdTyping()Z

    move-result v1

    if-eqz v1, :cond_133

    iget-boolean v1, v0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgNsEnabled:Z

    const-string v2, "id"

    invoke-virtual {v3, v1, v2}, Lcom/ctc/wstx/util/PrefixedName;->isXmlReservedAttr(ZLjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_133

    invoke-virtual {p0, v6}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkXmlIdAttr(I)V

    :cond_133
    :goto_133
    iget-boolean v1, v0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgNsEnabled:Z

    const-string v2, "space"

    invoke-virtual {v3, v1, v2}, Lcom/ctc/wstx/util/PrefixedName;->isXmlReservedAttr(ZLjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_140

    invoke-virtual {p0, v6, p2}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkXmlSpaceAttr(ILcom/ctc/wstx/util/WordResolver;)V

    :cond_140
    iget-boolean v1, v0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgNsEnabled:Z

    if-eqz v1, :cond_160

    invoke-virtual {v3}, Lcom/ctc/wstx/util/PrefixedName;->isaNsDeclaration()Z

    move-result v1

    if-eqz v1, :cond_160

    invoke-virtual {v4}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->hasDefaultValue()Z

    move-result p2

    if-nez p2, :cond_151

    goto :goto_19e

    :cond_151
    iget-boolean v5, v0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCfgFullyValidating:Z

    move-object v1, v0

    move-object v2, v3

    move v3, v6

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/dtd/DTDElement;->addNsDefault(Lcom/ctc/wstx/sr/InputProblemReporter;Lcom/ctc/wstx/util/PrefixedName;ILcom/ctc/wstx/dtd/DefaultAttrValue;Z)Lcom/ctc/wstx/dtd/DTDAttribute;

    move-result-object p1

    move-object v9, v1

    move-object v1, v0

    move-object v0, v9

    :goto_15e
    move-object v3, v2

    goto :goto_172

    :cond_160
    move-object v1, p1

    move p1, v6

    iget-boolean v6, v0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCfgFullyValidating:Z

    move-object v2, v1

    move-object v1, v0

    move-object v0, v2

    move-object v5, p2

    move-object v2, v3

    move v3, p1

    invoke-virtual/range {v0 .. v6}, Lcom/ctc/wstx/dtd/DTDElement;->addAttribute(Lcom/ctc/wstx/sr/InputProblemReporter;Lcom/ctc/wstx/util/PrefixedName;ILcom/ctc/wstx/dtd/DefaultAttrValue;Lcom/ctc/wstx/util/WordResolver;Z)Lcom/ctc/wstx/dtd/DTDAttribute;

    move-result-object p1

    move-object v3, v1

    move-object v1, v0

    move-object v0, v3

    goto :goto_15e

    :goto_172
    if-nez p1, :cond_18e

    iget-object p1, v0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->getXMLReporter()Ljavax/xml/stream/XMLReporter;

    move-result-object p1

    if-eqz p1, :cond_19e

    sget-object p2, Lcom/ctc/wstx/cfg/ErrorConsts;->W_DTD_ATTR_REDECL:Ljava/lang/String;

    new-array p3, p3, [Ljava/lang/Object;

    aput-object v3, p3, v8

    aput-object v1, p3, v7

    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    sget-object p3, Lcom/ctc/wstx/cfg/ErrorConsts;->WT_ATTR_DECL:Ljava/lang/String;

    invoke-direct {p0, p1, p3, p2, p4}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWarning(Ljavax/xml/stream/XMLReporter;Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/Location;)V

    return-void

    :cond_18e
    invoke-virtual {v4}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->hasDefaultValue()Z

    move-result p2

    if-eqz p2, :cond_19e

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDAttribute;->normalizeDefault()V

    iget-boolean p2, v0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCfgFullyValidating:Z

    if-eqz p2, :cond_19e

    invoke-virtual {p1, p0, v7}, Lcom/ctc/wstx/dtd/DTDAttribute;->validateDefault(Lcom/ctc/wstx/sr/InputProblemReporter;Z)V

    :cond_19e
    :goto_19e
    return-void
.end method

.method private handleDeclaration(C)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string v0, "T"

    const-string v1, "N"

    const-string v2, "E"

    const-string v3, "EL"

    const-string v4, "EN"

    const-string v5, "A"

    const/4 v6, 0x1

    iput v6, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrDepth:I

    const/16 v6, 0x41

    const/4 v7, 0x0

    const/4 v8, 0x0

    if-ne p1, v6, :cond_2f

    :try_start_15
    const-string p1, "TTLIST"

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_29

    const-string p1, "ATTLIST"

    iput-object p1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCurrDeclaration:Ljava/lang/String;

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->handleAttlistDecl()V

    goto/16 :goto_ba

    :catchall_26
    move-exception p1

    goto/16 :goto_cc

    :cond_29
    invoke-virtual {v5, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_b7

    :cond_2f
    const/16 v5, 0x45

    const/16 v6, 0x4e

    if-ne p1, v5, :cond_7b

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result p1

    if-ne p1, v6, :cond_51

    const-string p1, "TITY"

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_4c

    const-string p1, "ENTITY"

    iput-object p1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCurrDeclaration:Ljava/lang/String;

    invoke-direct {p0, v8}, Lcom/ctc/wstx/dtd/FullDTDReader;->handleEntityDecl(Z)V

    goto/16 :goto_ba

    :cond_4c
    invoke-virtual {v4, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_b7

    :cond_51
    const/16 v0, 0x4c

    if-ne p1, v0, :cond_6a

    const-string p1, "EMENT"

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_65

    const-string p1, "ELEMENT"

    iput-object p1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCurrDeclaration:Ljava/lang/String;

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->handleElementDecl()V

    goto :goto_ba

    :cond_65
    invoke-virtual {v3, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_b7

    :cond_6a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_b7

    :cond_7b
    if-ne p1, v6, :cond_92

    const-string p1, "OTATION"

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_8d

    const-string p1, "NOTATION"

    iput-object p1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCurrDeclaration:Ljava/lang/String;

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->handleNotationDecl()V

    goto :goto_ba

    :cond_8d
    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_b7

    :cond_92
    const/16 v1, 0x54

    if-ne p1, v1, :cond_af

    iget-boolean v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCfgSupportDTDPP:Z

    if-eqz v1, :cond_af

    const-string p1, "ARGETNS"

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_aa

    const-string p1, "TARGETNS"

    iput-object p1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCurrDeclaration:Ljava/lang/String;

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->handleTargetNsDecl()V

    goto :goto_ba

    :cond_aa
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_b7

    :cond_af
    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_b7
    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportBadDirective(Ljava/lang/String;)V

    :goto_ba
    iget-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {p1}, Lcom/ctc/wstx/io/WstxInputSource;->getScopeId()I

    move-result p1

    if-lez p1, :cond_c7

    iget-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->handleGreedyEntityProblem(Lcom/ctc/wstx/io/WstxInputSource;)V
    :try_end_c7
    .catchall {:try_start_15 .. :try_end_c7} :catchall_26

    :cond_c7
    iput v8, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrDepth:I

    iput-object v7, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCurrDeclaration:Ljava/lang/String;

    return-void

    :goto_cc
    iput v8, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrDepth:I

    iput-object v7, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCurrDeclaration:Ljava/lang/String;

    throw p1
.end method

.method private handleElementDecl()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipObligatoryDtdWs()C

    move-result v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDQName(C)Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getStartLocation()Lorg/codehaus/stax2/XMLStreamLocation2;

    move-result-object v1

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipObligatoryDtdWs()C

    move-result v2

    const/16 v3, 0x28

    const-string v4, ">"

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x4

    if-ne v2, v3, :cond_48

    invoke-direct {p0, v6}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v2

    const/16 v3, 0x23

    if-ne v2, v3, :cond_2a

    iget-boolean v2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCfgFullyValidating:Z

    invoke-direct {p0, v0, v2}, Lcom/ctc/wstx/dtd/FullDTDReader;->readMixedSpec(Lcom/ctc/wstx/util/PrefixedName;Z)Lcom/ctc/wstx/dtd/StructValidator;

    move-result-object v2

    :goto_27
    const/4 v5, 0x4

    goto/16 :goto_bd

    :cond_2a
    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v2, v6

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-boolean v2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCfgFullyValidating:Z

    invoke-direct {p0, v0, v2, v5}, Lcom/ctc/wstx/dtd/FullDTDReader;->readContentSpec(Lcom/ctc/wstx/util/PrefixedName;ZI)Lcom/ctc/wstx/dtd/ContentSpec;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ctc/wstx/dtd/ContentSpec;->getSimpleValidator()Lcom/ctc/wstx/dtd/StructValidator;

    move-result-object v3

    if-nez v3, :cond_44

    new-instance v3, Lcom/ctc/wstx/dtd/DFAValidator;

    invoke-static {v2}, Lcom/ctc/wstx/dtd/DFAState;->constructDFA(Lcom/ctc/wstx/dtd/ContentSpec;)Lcom/ctc/wstx/dtd/DFAState;

    move-result-object v2

    invoke-direct {v3, v2}, Lcom/ctc/wstx/dtd/DFAValidator;-><init>(Lcom/ctc/wstx/dtd/DFAState;)V

    :cond_44
    move-object v2, v3

    const/4 v5, 0x1

    goto/16 :goto_bd

    :cond_48
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(C)Z

    move-result v3

    const/4 v8, 0x0

    if-eqz v3, :cond_a8

    const/16 v3, 0x41

    if-ne v2, v3, :cond_64

    const-string v2, "NY"

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_5d

    :goto_5b
    move-object v2, v8

    goto :goto_27

    :cond_5d
    const-string v3, "A"

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_89

    :cond_64
    const/16 v3, 0x45

    if-ne v2, v3, :cond_7c

    const-string v2, "MPTY"

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_75

    invoke-static {}, Lcom/ctc/wstx/dtd/EmptyValidator;->getPcdataInstance()Lcom/ctc/wstx/dtd/EmptyValidator;

    move-result-object v2

    goto :goto_bd

    :cond_75
    const-string v3, "E"

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_89

    :cond_7c
    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v3, v6

    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_89
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Unrecognized DTD content spec keyword \'"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\' (for element <"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ">); expected ANY or EMPTY"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    goto :goto_5b

    :cond_a8
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, ": expected \'(\' to start content specification for element <"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    goto :goto_5b

    :goto_bd
    invoke-direct {p0, v6}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v3

    const/16 v6, 0x3e

    if-eq v3, v6, :cond_d9

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "; expected \'>\' to finish the element declaration for <"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_d9
    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->getElementMap()Ljava/util/LinkedHashMap;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ctc/wstx/dtd/DTDElement;

    if-eqz v4, :cond_f9

    invoke-virtual {v4}, Lcom/ctc/wstx/dtd/DTDElement;->isDefined()Z

    move-result v6

    if-eqz v6, :cond_f4

    iget-boolean v6, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCfgFullyValidating:Z

    if-eqz v6, :cond_f3

    invoke-static {v4, v1}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->throwElementException(Lcom/ctc/wstx/dtd/DTDElement;Ljavax/xml/stream/Location;)V

    goto :goto_f4

    :cond_f3
    return-void

    :cond_f4
    :goto_f4
    invoke-virtual {v4, v1, v2, v5}, Lcom/ctc/wstx/dtd/DTDElement;->define(Ljavax/xml/stream/Location;Lcom/ctc/wstx/dtd/StructValidator;I)Lcom/ctc/wstx/dtd/DTDElement;

    move-result-object v1

    goto :goto_ff

    :cond_f9
    iget-object v4, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-static {v4, v1, v0, v2, v5}, Lcom/ctc/wstx/dtd/DTDElement;->createDefined(Lcom/ctc/wstx/api/ReaderConfig;Ljavax/xml/stream/Location;Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/StructValidator;I)Lcom/ctc/wstx/dtd/DTDElement;

    move-result-object v1

    :goto_ff
    invoke-virtual {v3, v0, v1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private handleEntityDecl(Z)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_6
    const/16 v4, 0x25

    const/4 v5, 0x1

    if-ne v0, v4, :cond_3e

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->dtdNextIfAvailable()C

    move-result v4

    if-eqz v4, :cond_31

    invoke-static {v4}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v6

    if-eqz v6, :cond_18

    goto :goto_31

    :cond_18
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(C)Z

    move-result v0

    if-nez v0, :cond_23

    const-string v0, "; expected a space (for PE declaration) or PE reference name"

    invoke-direct {p0, v4, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_23
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v0, v5

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->expandPE()V

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextChar()C

    move-result v0

    :goto_2f
    const/4 v3, 0x1

    goto :goto_6

    :cond_31
    :goto_31
    const/16 v2, 0xa

    if-eq v4, v2, :cond_39

    const/16 v2, 0xd

    if-ne v4, v2, :cond_3c

    :cond_39
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    :cond_3c
    const/4 v2, 0x1

    goto :goto_44

    :cond_3e
    invoke-static {v0}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v4

    if-nez v4, :cond_164

    :goto_44
    if-nez v3, :cond_4b

    const-string v3, "; expected a space separating ENTITY keyword and entity name"

    invoke-direct {p0, v0, v3}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_4b
    if-eqz v2, :cond_51

    invoke-direct {p0, v5}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v0

    :cond_51
    if-eqz p1, :cond_68

    if-nez v2, :cond_68

    iget-object v3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v3, v4}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    iget-object v3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    const-string v4, "<!ENTITY "

    invoke-virtual {v3, v4}, Lcom/ctc/wstx/dtd/DTDWriter;->output(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    invoke-virtual {v3, v0}, Lcom/ctc/wstx/dtd/DTDWriter;->output(C)V

    :cond_68
    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDName(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getStartLocation()Lorg/codehaus/stax2/XMLStreamLocation2;

    move-result-object v6

    const/4 v0, 0x1

    :try_start_71
    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipObligatoryDtdWs()C

    move-result v5

    const/16 v3, 0x27

    if-eq v5, v3, :cond_7d

    const/16 v3, 0x22

    if-ne v5, v3, :cond_7f

    :cond_7d
    move v3, v2

    goto :goto_9c

    :cond_7f
    invoke-virtual {p0, v5}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(C)Z

    move-result v0

    if-nez v0, :cond_8a

    const-string v0, "; expected either quoted value, or keyword \'PUBLIC\' or \'SYSTEM\'"

    invoke-direct {p0, v5, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V
    :try_end_8a
    .catchall {:try_start_71 .. :try_end_8a} :catchall_8c

    :cond_8a
    move v3, v2

    goto :goto_90

    :catchall_8c
    move-exception v0

    move v3, v2

    goto/16 :goto_158

    :goto_90
    :try_start_90
    iget-object v2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/dtd/FullDTDReader;->handleExternalEntityDecl(Lcom/ctc/wstx/io/WstxInputSource;ZLjava/lang/String;CLjavax/xml/stream/Location;)Lcom/ctc/wstx/ent/EntityDecl;

    move-result-object v0

    move-object v7, v6

    goto :goto_b9

    :catchall_99
    move-exception v0

    goto/16 :goto_158

    :goto_9c
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getLastCharLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v11

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v2, v0

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-direct {p0, v4, v11, v5}, Lcom/ctc/wstx/dtd/FullDTDReader;->parseEntityValue(Ljava/lang/String;Ljavax/xml/stream/Location;C)[C

    move-result-object v10
    :try_end_ac
    .catchall {:try_start_90 .. :try_end_ac} :catchall_99

    move-object v7, v6

    :try_start_ad
    new-instance v6, Lcom/ctc/wstx/ent/IntEntity;

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getSource()Ljava/net/URL;

    move-result-object v9

    move-object v8, v4

    invoke-direct/range {v6 .. v11}, Lcom/ctc/wstx/ent/IntEntity;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/net/URL;[CLjavax/xml/stream/Location;)V
    :try_end_b7
    .catch Ljava/io/IOException; {:try_start_ad .. :try_end_b7} :catch_151
    .catchall {:try_start_ad .. :try_end_b7} :catchall_99

    move-object v4, v8

    move-object v0, v6

    :goto_b9
    :try_start_b9
    iget-boolean v2, p0, Lcom/ctc/wstx/dtd/MinimalDTDReader;->mIsExternal:Z

    if-eqz v2, :cond_c0

    invoke-virtual {v0}, Lcom/ctc/wstx/ent/EntityDecl;->markAsExternallyDeclared()V
    :try_end_c0
    .catchall {:try_start_b9 .. :try_end_c0} :catchall_99

    :cond_c0
    if-eqz p1, :cond_cb

    if-eqz v3, :cond_cb

    iget-object v2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v2, v5}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    :cond_cb
    if-eqz v3, :cond_d9

    iget-object v2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mParamEntities:Ljava/util/HashMap;

    if-nez v2, :cond_e4

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mParamEntities:Ljava/util/HashMap;

    goto :goto_e4

    :cond_d9
    iget-object v2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mGeneralEntities:Ljava/util/HashMap;

    if-nez v2, :cond_e4

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mGeneralEntities:Ljava/util/HashMap;

    :cond_e4
    :goto_e4
    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v5

    if-lez v5, :cond_122

    invoke-virtual {v2, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_122

    iget-object v2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v2}, Lcom/ctc/wstx/api/ReaderConfig;->getXMLReporter()Ljavax/xml/stream/XMLReporter;

    move-result-object v2

    if-eqz v2, :cond_125

    check-cast v5, Lcom/ctc/wstx/ent/EntityDecl;

    const-string v6, " entity \'"

    const-string v8, "\' defined more than once: first declaration at "

    invoke-static {v6, v4, v8}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    if-eqz v3, :cond_116

    const-string v3, "Parameter"

    invoke-static {v3, v5}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_11c

    :cond_116
    const-string v3, "General"

    invoke-static {v3, v5}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_11c
    sget-object v5, Lcom/ctc/wstx/cfg/ErrorConsts;->WT_ENT_DECL:Ljava/lang/String;

    invoke-direct {p0, v2, v5, v3, v7}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWarning(Ljavax/xml/stream/XMLReporter;Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/Location;)V

    goto :goto_125

    :cond_122
    invoke-virtual {v2, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_125
    :goto_125
    iget-object v2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mEventListener:Lcom/ctc/wstx/dtd/DTDEventListener;

    if-eqz v2, :cond_150

    invoke-virtual {v0}, Lcom/ctc/wstx/ent/EntityDecl;->isParsed()Z

    move-result v2

    if-eqz v2, :cond_130

    goto :goto_150

    :cond_130
    :try_start_130
    iget-object v2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {v2}, Lcom/ctc/wstx/io/WstxInputSource;->getSource()Ljava/net/URL;

    move-result-object v11
    :try_end_136
    .catch Ljava/io/IOException; {:try_start_130 .. :try_end_136} :catch_149

    iget-object v6, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mEventListener:Lcom/ctc/wstx/dtd/DTDEventListener;

    invoke-virtual {v0}, Lcom/ctc/wstx/ent/EntityDecl;->getPublicId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0}, Lcom/ctc/wstx/ent/EntityDecl;->getSystemId()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0}, Lcom/ctc/wstx/ent/EntityDecl;->getNotationName()Ljava/lang/String;

    move-result-object v10

    move-object v7, v4

    invoke-interface/range {v6 .. v11}, Lcom/ctc/wstx/dtd/DTDEventListener;->dtdUnparsedEntityDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;)V

    return-void

    :catch_149
    move-exception v0

    new-instance v2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v2, v0}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v2

    :cond_150
    :goto_150
    return-void

    :catch_151
    move-exception v0

    :try_start_152
    new-instance v2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v2, v0}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v2
    :try_end_158
    .catchall {:try_start_152 .. :try_end_158} :catchall_99

    :goto_158
    if-eqz p1, :cond_163

    if-eqz v3, :cond_163

    iget-object v2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v2, v3}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    :cond_163
    throw v0

    :cond_164
    const/4 v0, 0x1

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v3

    move v0, v3

    goto/16 :goto_2f
.end method

.method private handleExternalEntityDecl(Lcom/ctc/wstx/io/WstxInputSource;ZLjava/lang/String;CLjavax/xml/stream/Location;)Lcom/ctc/wstx/ent/EntityDecl;
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    move/from16 v0, p4

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkPublicSystemKeyword(C)Z

    move-result v0

    const/16 v1, 0x27

    const/16 v2, 0x22

    const/16 v3, 0x3e

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v0, :cond_46

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipObligatoryDtdWs()C

    move-result v0

    if-eq v0, v2, :cond_1d

    if-eq v0, v1, :cond_1d

    const-string v6, "; expected a quote to start the public identifier"

    invoke-direct {p0, v0, v6}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_1d
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getErrorMsg()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v0, v6}, Lcom/ctc/wstx/sr/StreamScanner;->parsePublicId(CLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->getNextExpanded()C

    move-result v6

    const/16 v7, 0x20

    if-gt v6, v7, :cond_32

    invoke-direct {p0, v4}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v6

    goto :goto_3d

    :cond_32
    if-eq v6, v3, :cond_3d

    iget v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v6, v4

    iput v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipObligatoryDtdWs()C

    move-result v6

    :cond_3d
    :goto_3d
    if-ne v6, v3, :cond_44

    const-string v7, "Unexpected end of ENTITY declaration (expected a system id after public id): trying to use an SGML DTD instead of XML one?"

    invoke-direct {p0, v7}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    :cond_44
    move-object v11, v0

    goto :goto_4b

    :cond_46
    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipObligatoryDtdWs()C

    move-result v6

    move-object v11, v5

    :goto_4b
    if-eq v6, v2, :cond_54

    if-eq v6, v1, :cond_54

    const-string v0, "; expected a quote to start the system identifier"

    invoke-direct {p0, v6, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_54
    iget-boolean v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getErrorMsg()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v6, v0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->parseSystemId(CZLjava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-eqz p2, :cond_68

    invoke-direct {p0, v4}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v0

    :cond_64
    move-object/from16 v8, p5

    :goto_66
    move-object v13, v5

    goto :goto_ca

    :cond_68
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->peekNext()I

    move-result v0

    if-ne v0, v3, :cond_76

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/2addr v0, v4

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/16 v0, 0x3e

    goto :goto_9b

    :cond_76
    if-gez v0, :cond_7d

    invoke-direct {p0, v4}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v0

    goto :goto_9b

    :cond_7d
    const/16 v1, 0x25

    if-ne v0, v1, :cond_86

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->getNextExpanded()C

    move-result v0

    goto :goto_9b

    :cond_86
    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/2addr v1, v4

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    int-to-char v0, v0

    invoke-static {v0}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v1

    if-nez v1, :cond_97

    const-string v1, "; expected a separating space or closing \'>\'"

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_97
    invoke-direct {p0, v4}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v0

    :goto_9b
    if-eq v0, v3, :cond_64

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(C)Z

    move-result v1

    if-nez v1, :cond_a8

    const-string v1, "; expected either NDATA keyword, or closing \'>\'"

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_a8
    const-string v0, "DATA"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_bb

    const-string v1, "Unrecognized keyword \'"

    const-string v2, "\'; expected NOTATION (or closing \'>\')"

    invoke-static {v1, v0, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    :cond_bb
    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipObligatoryDtdWs()C

    move-result v0

    move-object/from16 v8, p5

    invoke-direct {p0, v0, v5, v8}, Lcom/ctc/wstx/dtd/FullDTDReader;->readNotationEntry(CLcom/ctc/wstx/util/PrefixedName;Ljavax/xml/stream/Location;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v4}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v0

    goto :goto_66

    :goto_ca
    if-eq v0, v3, :cond_d1

    const-string v1, "; expected closing \'>\'"

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_d1
    :try_start_d1
    invoke-virtual {p1}, Lcom/ctc/wstx/io/WstxInputSource;->getSource()Ljava/net/URL;

    move-result-object v10
    :try_end_d5
    .catch Ljava/io/IOException; {:try_start_d1 .. :try_end_d5} :catch_e9

    if-nez v13, :cond_df

    new-instance v7, Lcom/ctc/wstx/ent/ParsedExtEntity;

    move-object/from16 v9, p3

    invoke-direct/range {v7 .. v12}, Lcom/ctc/wstx/ent/ParsedExtEntity;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;)V

    return-object v7

    :cond_df
    new-instance v7, Lcom/ctc/wstx/ent/UnparsedExtEntity;

    move-object/from16 v9, p3

    move-object/from16 v8, p5

    invoke-direct/range {v7 .. v13}, Lcom/ctc/wstx/ent/UnparsedExtEntity;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v7

    :catch_e9
    move-exception v0

    move-object p1, v0

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method private handleIgnored()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v0

    const/16 v1, 0x5b

    if-eq v0, v1, :cond_e

    const-string v2, "; expected \'[\' to follow \'IGNORE\' directive"

    invoke-direct {p0, v0, v2}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_e
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getErrorMsg()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    const/4 v3, 0x1

    :cond_14
    :goto_14
    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v4, v5, :cond_23

    iget-object v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v6, v4, 0x1

    iput v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v4, v5, v4

    goto :goto_27

    :cond_23
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v4

    :goto_27
    const/16 v5, 0x20

    if-ge v4, v5, :cond_40

    const/16 v5, 0xa

    if-eq v4, v5, :cond_3c

    const/16 v5, 0xd

    if-ne v4, v5, :cond_34

    goto :goto_3c

    :cond_34
    const/16 v5, 0x9

    if-eq v4, v5, :cond_14

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_14

    :cond_3c
    :goto_3c
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    goto :goto_14

    :cond_40
    const/16 v5, 0x5d

    if-ne v4, v5, :cond_5d

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v4

    if-ne v4, v5, :cond_57

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v4

    const/16 v5, 0x3e

    if-ne v4, v5, :cond_57

    add-int/lit8 v3, v3, -0x1

    if-ge v3, v2, :cond_14

    return-void

    :cond_57
    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v4, v2

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    goto :goto_14

    :cond_5d
    const/16 v5, 0x3c

    if-ne v4, v5, :cond_14

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v4

    const/16 v5, 0x21

    if-ne v4, v5, :cond_72

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v4

    if-ne v4, v1, :cond_72

    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    :cond_72
    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v4, v2

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    goto :goto_14
.end method

.method private handleIncluded()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v0

    const/16 v1, 0x5b

    if-eq v0, v1, :cond_e

    const-string v1, "; expected \'[\' to follow \'INCLUDE\' directive"

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_e
    iget v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mIncludeCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mIncludeCount:I

    return-void
.end method

.method private handleNotationDecl()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipObligatoryDtdWs()C

    move-result v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDName(C)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipObligatoryDtdWs()C

    move-result v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkPublicSystemKeyword(C)Z

    move-result v0

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipObligatoryDtdWs()C

    move-result v1

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x27

    const/16 v6, 0x22

    if-eqz v0, :cond_35

    if-eq v1, v6, :cond_25

    if-eq v1, v5, :cond_25

    const-string v7, "; expected a quote to start the public identifier"

    invoke-direct {p0, v1, v7}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_25
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getErrorMsg()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v1, v7}, Lcom/ctc/wstx/sr/StreamScanner;->parsePublicId(CLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v4}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v7

    move-object v4, v1

    move v1, v7

    :goto_33
    const/4 v7, 0x1

    goto :goto_37

    :cond_35
    move-object v4, v2

    goto :goto_33

    :goto_37
    if-eq v1, v6, :cond_45

    if-ne v1, v5, :cond_3c

    goto :goto_45

    :cond_3c
    if-nez v0, :cond_43

    const-string v0, "; expected a quote to start the system identifier"

    invoke-direct {p0, v1, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_43
    :goto_43
    move-object v5, v2

    goto :goto_54

    :cond_45
    :goto_45
    iget-boolean v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getErrorMsg()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->parseSystemId(CZLjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v7}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v1

    goto :goto_43

    :goto_54
    const/16 v0, 0x3e

    if-eq v1, v0, :cond_5d

    const-string v0, "; expected closing \'>\' after NOTATION declaration"

    invoke-direct {p0, v1, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_5d
    :try_start_5d
    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {v0}, Lcom/ctc/wstx/io/WstxInputSource;->getSource()Ljava/net/URL;

    move-result-object v6
    :try_end_63
    .catch Ljava/io/IOException; {:try_start_5d .. :try_end_63} :catch_a4

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mEventListener:Lcom/ctc/wstx/dtd/DTDEventListener;

    if-eqz v0, :cond_6a

    invoke-interface {v0, v3, v4, v5, v6}, Lcom/ctc/wstx/dtd/DTDEventListener;->dtdNotationDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;)V

    :cond_6a
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getStartLocation()Lorg/codehaus/stax2/XMLStreamLocation2;

    move-result-object v2

    new-instance v1, Lcom/ctc/wstx/evt/WNotationDeclaration;

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/evt/WNotationDeclaration;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;)V

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mPredefdNotations:Ljava/util/HashMap;

    if-eqz v0, :cond_82

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/xml/stream/events/NotationDeclaration;

    if-eqz v0, :cond_82

    invoke-static {v0, v1}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->throwNotationException(Ljavax/xml/stream/events/NotationDeclaration;Ljavax/xml/stream/events/NotationDeclaration;)V

    :cond_82
    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mNotations:Ljava/util/HashMap;

    if-nez v0, :cond_8e

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mNotations:Ljava/util/HashMap;

    goto :goto_99

    :cond_8e
    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljavax/xml/stream/events/NotationDeclaration;

    if-eqz v2, :cond_99

    invoke-static {v2, v1}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->throwNotationException(Ljavax/xml/stream/events/NotationDeclaration;Ljavax/xml/stream/events/NotationDeclaration;)V

    :cond_99
    :goto_99
    iget-object v2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mNotationForwardRefs:Ljava/util/HashMap;

    if-eqz v2, :cond_a0

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a0
    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :catch_a4
    move-exception v0

    new-instance v1, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v1, v0}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method private handleSuppressedDeclaration()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    const/16 v1, 0x4e

    if-ne v0, v1, :cond_23

    const-string v0, "TITY"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_15

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->handleEntityDecl(Z)V

    return-void

    :cond_15
    const-string v1, "EN"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    goto :goto_53

    :cond_23
    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    const-string v2, "<!E"

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/dtd/DTDWriter;->output(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/dtd/DTDWriter;->output(C)V

    const/16 v1, 0x4c

    if-ne v0, v1, :cond_4d

    const-string v0, "EMENT"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_46

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->handleElementDecl()V

    return-void

    :cond_46
    const-string v1, "EL"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_53

    :cond_4d
    const-string v0, "E"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_53
    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportBadDirective(Ljava/lang/String;)V

    return-void
.end method

.method private handleTargetNsDecl()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mAnyDTDppFeatures:Z

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipObligatoryDtdWs()C

    move-result v1

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(C)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1a

    invoke-direct {p0, v1, v3}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDLocalName(CZ)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipObligatoryDtdWs()C

    move-result v2

    move v6, v2

    move-object v2, v1

    move v1, v6

    goto :goto_1b

    :cond_1a
    const/4 v2, 0x0

    :goto_1b
    const/16 v4, 0x22

    const/16 v5, 0x3e

    if-eq v1, v4, :cond_31

    const/16 v4, 0x27

    if-eq v1, v4, :cond_31

    if-ne v1, v5, :cond_2c

    const-string v4, "Missing namespace URI for TARGETNS directive"

    invoke-direct {p0, v4}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    :cond_2c
    const-string v4, "; expected a single or double quote to enclose the namespace URI"

    invoke-direct {p0, v1, v4}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_31
    const-string v4, "in namespace URI"

    invoke-virtual {p0, v1, v3, v4}, Lcom/ctc/wstx/sr/StreamScanner;->parseSystemId(CZLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mConfigFlags:I

    and-int/lit16 v3, v3, 0x800

    if-eqz v3, :cond_45

    invoke-static {}, Lcom/ctc/wstx/util/InternCache;->getInstance()Lcom/ctc/wstx/util/InternCache;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/ctc/wstx/util/InternCache;->intern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_45
    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v0

    if-eq v0, v5, :cond_50

    const-string v3, "; expected \'>\' to end TARGETNS directive"

    invoke-direct {p0, v0, v3}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_50
    if-nez v2, :cond_55

    iput-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mDefaultNsURI:Ljava/lang/String;

    return-void

    :cond_55
    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mNamespaces:Ljava/util/HashMap;

    if-nez v0, :cond_60

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mNamespaces:Ljava/util/HashMap;

    :cond_60
    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mNamespaces:Ljava/util/HashMap;

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private loadMoreScoped(Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;Ljavax/xml/stream/Location;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    if-ne v0, p1, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getErrorMsg()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->loadMore(Ljava/lang/String;)Z

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    if-eq v0, p1, :cond_32

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unterminated entity value for entity \'"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\' (definition started at "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    :cond_32
    return-void
.end method

.method private parseAttrDefaultValue(Lcom/ctc/wstx/dtd/DefaultAttrValue;CLcom/ctc/wstx/util/PrefixedName;Ljavax/xml/stream/Location;Z)V
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    const/16 v4, 0x22

    if-eq v2, v4, :cond_33

    const/16 v4, 0x27

    if-eq v2, v4, :cond_33

    if-nez p5, :cond_15

    const-string v4, "; expected a single or double quote to enclose the default value, or one of keywords (#REQUIRED, #IMPLIED, #FIXED)"

    goto :goto_17

    :cond_15
    const-string v4, "; expected a single or double quote to enclose the default value"

    :goto_17
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " (for attribute \'"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "\')"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v4}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_33
    iget-object v4, v1, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    iget-object v5, v1, Lcom/ctc/wstx/dtd/FullDTDReader;->mValueBuffer:Lcom/ctc/wstx/util/TextBuffer;

    if-nez v5, :cond_3d

    invoke-static {}, Lcom/ctc/wstx/util/TextBuffer;->createTemporaryBuffer()Lcom/ctc/wstx/util/TextBuffer;

    move-result-object v5

    :cond_3d
    invoke-virtual {v5}, Lcom/ctc/wstx/util/TextBuffer;->resetInitialized()V

    invoke-virtual {v5}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegment()[C

    move-result-object v6

    array-length v7, v6

    const/4 v9, 0x0

    :goto_46
    iget v10, v1, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v11, v1, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    const/4 v12, 0x1

    if-lt v10, v11, :cond_82

    iget-object v10, v1, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    if-ne v10, v4, :cond_53

    const/4 v10, 0x1

    goto :goto_54

    :cond_53
    const/4 v10, 0x0

    :goto_54
    invoke-virtual {v1}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getErrorMsg()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Lcom/ctc/wstx/sr/StreamScanner;->loadMore(Ljava/lang/String;)Z

    if-eqz v10, :cond_82

    iget-object v10, v1, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    if-eq v10, v4, :cond_82

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Unterminated attribute default value for attribute \'"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v11, "\' (definition started at "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v11, p4

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v13, ")"

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v10}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    goto :goto_84

    :cond_82
    move-object/from16 v11, p4

    :goto_84
    iget-object v10, v1, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v13, v1, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v14, v13, 0x1

    iput v14, v1, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v10, v10, v13

    const/16 v13, 0x3f

    if-ge v10, v13, :cond_be

    const-string v13, " in attribute default value"

    const/16 v14, 0x20

    if-gt v10, v14, :cond_c1

    const/16 v15, 0xa

    if-ne v10, v15, :cond_a0

    invoke-virtual {v1}, Lcom/ctc/wstx/sr/StreamScanner;->markLF()V

    goto :goto_bc

    :cond_a0
    const/16 v8, 0xd

    if-ne v10, v8, :cond_b3

    invoke-virtual {v1, v13}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v8

    if-eq v8, v15, :cond_af

    iget v8, v1, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v8, v12

    iput v8, v1, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    :cond_af
    invoke-virtual {v1}, Lcom/ctc/wstx/sr/StreamScanner;->markLF()V

    goto :goto_bc

    :cond_b3
    if-eq v10, v14, :cond_bc

    const/16 v8, 0x9

    if-eq v10, v8, :cond_bc

    invoke-virtual {v1, v10}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    :cond_bc
    :goto_bc
    const/16 v10, 0x20

    :cond_be
    const/4 v12, 0x0

    goto/16 :goto_137

    :cond_c1
    if-ne v10, v2, :cond_d4

    iget-object v8, v1, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    if-ne v8, v4, :cond_be

    invoke-virtual {v5, v9}, Lcom/ctc/wstx/util/TextBuffer;->setCurrentLength(I)V

    invoke-virtual {v5}, Lcom/ctc/wstx/util/TextBuffer;->contentsAsString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->setValue(Ljava/lang/String;)V

    iput-object v5, v1, Lcom/ctc/wstx/dtd/FullDTDReader;->mValueBuffer:Lcom/ctc/wstx/util/TextBuffer;

    return-void

    :cond_d4
    const/16 v8, 0x26

    if-ne v10, v8, :cond_12f

    invoke-virtual {v1}, Lcom/ctc/wstx/sr/StreamScanner;->inputInBuffer()I

    move-result v8

    const/4 v10, 0x3

    if-lt v8, v10, :cond_e4

    invoke-virtual {v1, v12}, Lcom/ctc/wstx/sr/StreamScanner;->resolveSimpleEntity(Z)I

    move-result v8

    goto :goto_e8

    :cond_e4
    invoke-virtual {v1, v12}, Lcom/ctc/wstx/sr/StreamScanner;->resolveCharOnlyEntity(Z)I

    move-result v8

    :goto_e8
    if-nez v8, :cond_107

    const-string v8, " in entity reference"

    invoke-virtual {v1, v8}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v8

    invoke-virtual {v1, v8}, Lcom/ctc/wstx/sr/StreamScanner;->parseEntityName(C)Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x0

    :try_start_f5
    iput-object v0, v1, Lcom/ctc/wstx/dtd/FullDTDReader;->mCurrAttrDefault:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    const/4 v12, 0x0

    iput-boolean v12, v1, Lcom/ctc/wstx/dtd/FullDTDReader;->mExpandingPE:Z

    sget-object v13, Lcom/ctc/wstx/dtd/FullDTDReader;->ENTITY_EXP_GE:Ljava/lang/Boolean;

    invoke-virtual {v1, v8, v12, v13}, Lcom/ctc/wstx/sr/StreamScanner;->expandEntity(Ljava/lang/String;ZLjava/lang/Object;)Lcom/ctc/wstx/ent/EntityDecl;
    :try_end_ff
    .catchall {:try_start_f5 .. :try_end_ff} :catchall_103

    iput-object v10, v1, Lcom/ctc/wstx/dtd/FullDTDReader;->mCurrAttrDefault:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    goto/16 :goto_46

    :catchall_103
    move-exception v0

    iput-object v10, v1, Lcom/ctc/wstx/dtd/FullDTDReader;->mCurrAttrDefault:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    throw v0

    :cond_107
    const/4 v12, 0x0

    const v10, 0xffff

    if-gt v8, v10, :cond_110

    int-to-char v8, v8

    :goto_10e
    move v10, v8

    goto :goto_137

    :cond_110
    array-length v10, v6

    if-lt v9, v10, :cond_118

    invoke-virtual {v5}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v6

    const/4 v9, 0x0

    :cond_118
    const/high16 v10, 0x10000

    sub-int/2addr v8, v10

    add-int/lit8 v10, v9, 0x1

    shr-int/lit8 v13, v8, 0xa

    const v14, 0xd800

    add-int/2addr v13, v14

    int-to-char v13, v13

    aput-char v13, v6, v9

    and-int/lit16 v8, v8, 0x3ff

    const v9, 0xdc00

    add-int/2addr v8, v9

    int-to-char v8, v8

    move v9, v10

    goto :goto_10e

    :cond_12f
    const/4 v12, 0x0

    const/16 v8, 0x3c

    if-ne v10, v8, :cond_137

    invoke-direct {v1, v10, v13}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_137
    :goto_137
    if-lt v9, v7, :cond_13f

    invoke-virtual {v5}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v6

    array-length v7, v6

    const/4 v9, 0x0

    :cond_13f
    add-int/lit8 v8, v9, 0x1

    aput-char v10, v6, v9

    move v9, v8

    goto/16 :goto_46
.end method

.method private parseEntityValue(Ljava/lang/String;Ljavax/xml/stream/Location;C)[C
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mValueBuffer:Lcom/ctc/wstx/util/TextBuffer;

    if-nez v1, :cond_a

    invoke-static {}, Lcom/ctc/wstx/util/TextBuffer;->createTemporaryBuffer()Lcom/ctc/wstx/util/TextBuffer;

    move-result-object v1

    :cond_a
    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->resetInitialized()V

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegment()[C

    move-result-object v2

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegmentSize()I

    move-result v3

    :goto_15
    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v4, v5, :cond_1e

    invoke-direct {p0, v0, p1, p2}, Lcom/ctc/wstx/dtd/FullDTDReader;->loadMoreScoped(Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;Ljavax/xml/stream/Location;)V

    :cond_1e
    iget-object v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v4, v4, v5

    const/16 v5, 0x3f

    const/4 v6, 0x0

    if-lt v4, v5, :cond_2f

    goto/16 :goto_111

    :cond_2f
    const/4 v5, 0x1

    if-ne v4, p3, :cond_4d

    iget-object v7, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    if-ne v7, v0, :cond_111

    invoke-virtual {v1, v3}, Lcom/ctc/wstx/util/TextBuffer;->setCurrentLength(I)V

    invoke-direct {p0, v5}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result p1

    const/16 p2, 0x3e

    if-eq p1, p2, :cond_46

    const-string p2, "; expected closing \'>\' after ENTITY declaration"

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_46
    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->contentsAsArray()[C

    move-result-object p1

    iput-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mValueBuffer:Lcom/ctc/wstx/util/TextBuffer;

    return-object p1

    :cond_4d
    const/16 v7, 0x26

    if-ne v4, v7, :cond_d2

    invoke-virtual {p0, v6}, Lcom/ctc/wstx/sr/StreamScanner;->resolveCharOnlyEntity(Z)I

    move-result v7

    if-eqz v7, :cond_81

    const v4, 0xffff

    if-gt v7, v4, :cond_5f

    int-to-char v4, v7

    goto/16 :goto_111

    :cond_5f
    array-length v4, v2

    if-lt v3, v4, :cond_67

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v2

    const/4 v3, 0x0

    :cond_67
    const/high16 v4, 0x10000

    sub-int/2addr v7, v4

    add-int/lit8 v4, v3, 0x1

    shr-int/lit8 v5, v7, 0xa

    const v8, 0xd800

    add-int/2addr v5, v8

    int-to-char v5, v5

    aput-char v5, v2, v3

    and-int/lit16 v3, v7, 0x3ff

    const v5, 0xdc00

    add-int/2addr v3, v5

    int-to-char v3, v3

    move v9, v4

    move v4, v3

    move v3, v9

    goto/16 :goto_111

    :cond_81
    :goto_81
    array-length v7, v2

    if-lt v3, v7, :cond_89

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v2

    const/4 v3, 0x0

    :cond_89
    add-int/lit8 v7, v3, 0x1

    aput-char v4, v2, v3

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v3, v4, :cond_96

    invoke-direct {p0, v0, p1, p2}, Lcom/ctc/wstx/dtd/FullDTDReader;->loadMoreScoped(Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;Ljavax/xml/stream/Location;)V

    :cond_96
    iget-object v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v8, v4, 0x1

    iput v8, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v4, v3, v4

    const/16 v3, 0x3b

    if-ne v4, v3, :cond_a7

    move v3, v7

    goto/16 :goto_111

    :cond_a7
    if-eqz v5, :cond_b4

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(C)Z

    move-result v3

    if-eqz v3, :cond_b2

    move v3, v7

    const/4 v5, 0x0

    goto :goto_81

    :cond_b2
    const/4 v5, 0x0

    goto :goto_bc

    :cond_b4
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(C)Z

    move-result v3

    if-eqz v3, :cond_bc

    :goto_ba
    move v3, v7

    goto :goto_81

    :cond_bc
    :goto_bc
    const/16 v3, 0x3a

    if-ne v4, v3, :cond_c5

    iget-boolean v3, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgNsEnabled:Z

    if-nez v3, :cond_c5

    goto :goto_ba

    :cond_c5
    if-eqz v5, :cond_cc

    const-string v3, "; expected entity name after \'&\'"

    invoke-direct {p0, v4, v3}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_cc
    const-string v3, "; expected semi-colon after entity name"

    invoke-direct {p0, v4, v3}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    goto :goto_ba

    :cond_d2
    const/16 v5, 0x25

    if-ne v4, v5, :cond_db

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->expandPE()V

    goto/16 :goto_15

    :cond_db
    const/16 v5, 0x20

    if-ge v4, v5, :cond_111

    const/16 v5, 0xa

    if-ne v4, v5, :cond_e7

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->markLF()V

    goto :goto_111

    :cond_e7
    const/16 v7, 0xd

    if-ne v4, v7, :cond_10a

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    move-result v7

    if-eqz v7, :cond_105

    iget-boolean v7, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-nez v7, :cond_102

    array-length v7, v2

    if-lt v3, v7, :cond_fd

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v2

    const/4 v3, 0x0

    :cond_fd
    add-int/lit8 v7, v3, 0x1

    aput-char v4, v2, v3

    move v3, v7

    :cond_102
    :goto_102
    const/16 v4, 0xa

    goto :goto_111

    :cond_105
    iget-boolean v7, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-eqz v7, :cond_111

    goto :goto_102

    :cond_10a
    const/16 v5, 0x9

    if-eq v4, v5, :cond_111

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    :cond_111
    :goto_111
    array-length v5, v2

    if-lt v3, v5, :cond_119

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v2

    goto :goto_11a

    :cond_119
    move v6, v3

    :goto_11a
    add-int/lit8 v3, v6, 0x1

    aput-char v4, v2, v6

    goto/16 :goto_15
.end method

.method private parseEnumerated(Lcom/ctc/wstx/dtd/DTDElement;Lcom/ctc/wstx/util/PrefixedName;Z)Lcom/ctc/wstx/util/WordResolver;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v2

    const/16 v3, 0x29

    if-ne v2, v3, :cond_13

    const-string v4, " (empty list; missing identifier(s))?"

    invoke-direct {p0, v2, v4}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_13
    if-eqz p3, :cond_17

    const/4 v4, 0x0

    goto :goto_24

    :cond_17
    iget-object v4, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mSharedEnumValues:Ljava/util/HashMap;

    if-nez v4, :cond_24

    if-nez p3, :cond_24

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mSharedEnumValues:Ljava/util/HashMap;

    :cond_24
    :goto_24
    if-eqz p3, :cond_2f

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDElement;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v5

    invoke-direct {p0, v2, p2, v5}, Lcom/ctc/wstx/dtd/FullDTDReader;->readNotationEntry(CLcom/ctc/wstx/util/PrefixedName;Ljavax/xml/stream/Location;)Ljava/lang/String;

    move-result-object v2

    goto :goto_33

    :cond_2f
    invoke-direct {p0, v2, v4}, Lcom/ctc/wstx/dtd/FullDTDReader;->readEnumEntry(CLjava/util/HashMap;)Ljava/lang/String;

    move-result-object v2

    :goto_33
    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_36
    :goto_36
    invoke-direct {p0, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v2

    if-ne v2, v3, :cond_41

    invoke-static {v0}, Lcom/ctc/wstx/util/WordResolver;->constructInstance(Ljava/util/TreeSet;)Lcom/ctc/wstx/util/WordResolver;

    move-result-object p1

    return-object p1

    :cond_41
    const/16 v5, 0x7c

    if-eq v2, v5, :cond_4a

    const-string v5, "; missing \'|\' separator?"

    invoke-direct {p0, v2, v5}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_4a
    invoke-direct {p0, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v2

    if-eqz p3, :cond_59

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDElement;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v5

    invoke-direct {p0, v2, p2, v5}, Lcom/ctc/wstx/dtd/FullDTDReader;->readNotationEntry(CLcom/ctc/wstx/util/PrefixedName;Ljavax/xml/stream/Location;)Ljava/lang/String;

    move-result-object v2

    goto :goto_5d

    :cond_59
    invoke-direct {p0, v2, v4}, Lcom/ctc/wstx/dtd/FullDTDReader;->readEnumEntry(CLjava/util/HashMap;)Ljava/lang/String;

    move-result-object v2

    :goto_5d
    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_36

    iget-boolean v5, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCfgFullyValidating:Z

    if-eqz v5, :cond_36

    const-string v5, "Duplicate enumeration value \'"

    const-string v6, "\'"

    invoke-static {v5, v2, v6}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, p1, p2}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDAttrError(Ljava/lang/String;Lcom/ctc/wstx/dtd/DTDElement;Lcom/ctc/wstx/util/PrefixedName;)V

    goto :goto_36
.end method

.method private readArity()C
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v1, :cond_f

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v1, v0

    goto :goto_17

    :cond_f
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getErrorMsg()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v0

    :goto_17
    const/16 v1, 0x3f

    if-eq v0, v1, :cond_2c

    const/16 v1, 0x2a

    if-eq v0, v1, :cond_2c

    const/16 v1, 0x2b

    if-ne v0, v1, :cond_24

    goto :goto_2c

    :cond_24
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/16 v0, 0x20

    :cond_2c
    :goto_2c
    return v0
.end method

.method private readContentSpec(Lcom/ctc/wstx/util/PrefixedName;ZI)Lcom/ctc/wstx/dtd/ContentSpec;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxDtdDepth()I

    move-result v0

    int-to-long v3, v0

    int-to-long v5, p3

    const-string v2, "Maximum DTD nesting depth (WstxInputProperties.P_MAX_DTD_DEPTH)"

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/ctc/wstx/sr/StreamScanner;->verifyLimit(Ljava/lang/String;JJ)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_16
    const/4 v5, 0x1

    invoke-direct {p0, v5}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v6

    const/16 v7, 0x29

    if-ne v6, v7, :cond_70

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_3b

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v3, "Empty content specification for \'"

    invoke-direct {p3, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "\' (need at least one entry)"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    :cond_3b
    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->readArity()C

    move-result p1

    if-nez p2, :cond_46

    invoke-static {}, Lcom/ctc/wstx/dtd/TokenContentSpec;->getDummySpec()Lcom/ctc/wstx/dtd/TokenContentSpec;

    move-result-object p1

    return-object p1

    :cond_46
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ne p2, v5, :cond_60

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/ctc/wstx/dtd/ContentSpec;

    invoke-virtual {p2}, Lcom/ctc/wstx/dtd/ContentSpec;->getArity()C

    move-result p3

    if-eq p1, p3, :cond_5f

    invoke-static {p1, p3}, Lcom/ctc/wstx/dtd/FullDTDReader;->combineArities(CC)C

    move-result p1

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/dtd/ContentSpec;->setArity(C)V

    :cond_5f
    return-object p2

    :cond_60
    if-eqz v4, :cond_69

    iget-boolean p2, v1, Lcom/ctc/wstx/sr/StreamScanner;->mCfgNsEnabled:Z

    invoke-static {p2, p1, v0}, Lcom/ctc/wstx/dtd/ChoiceContentSpec;->constructChoice(ZCLjava/util/Collection;)Lcom/ctc/wstx/dtd/ChoiceContentSpec;

    move-result-object p1

    return-object p1

    :cond_69
    iget-boolean p2, v1, Lcom/ctc/wstx/sr/StreamScanner;->mCfgNsEnabled:Z

    invoke-static {p2, p1, v0}, Lcom/ctc/wstx/dtd/SeqContentSpec;->construct(ZCLjava/util/Collection;)Lcom/ctc/wstx/dtd/SeqContentSpec;

    move-result-object p1

    return-object p1

    :cond_70
    const/16 v7, 0x2c

    const/16 v8, 0x7c

    if-eq v6, v8, :cond_85

    if-ne v6, v7, :cond_79

    goto :goto_85

    :cond_79
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_9a

    const-string v9, " (missing separator \'|\' or \',\'?)"

    invoke-direct {p0, v6, v9}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    goto :goto_9a

    :cond_85
    :goto_85
    if-ne v6, v8, :cond_89

    const/4 v6, 0x1

    goto :goto_8a

    :cond_89
    const/4 v6, 0x0

    :goto_8a
    if-nez v3, :cond_8f

    move v4, v6

    const/4 v3, 0x1

    goto :goto_96

    :cond_8f
    if-eq v4, v6, :cond_96

    const-string v6, "Can not mix content spec separators (\'|\' and \',\'); need to use parenthesis groups"

    invoke-direct {p0, v6}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    :cond_96
    :goto_96
    invoke-direct {p0, v5}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v6

    :cond_9a
    :goto_9a
    const/16 v9, 0x28

    if-ne v6, v9, :cond_a8

    add-int/2addr v5, p3

    invoke-direct {p0, p1, p2, v5}, Lcom/ctc/wstx/dtd/FullDTDReader;->readContentSpec(Lcom/ctc/wstx/util/PrefixedName;ZI)Lcom/ctc/wstx/dtd/ContentSpec;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_16

    :cond_a8
    if-eq v6, v8, :cond_ac

    if-ne v6, v7, :cond_b1

    :cond_ac
    const-string v5, " (missing element name?)"

    invoke-direct {p0, v6, v5}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_b1
    invoke-direct {p0, v6}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDQName(C)Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v5

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->readArity()C

    move-result v6

    if-eqz p2, :cond_c0

    invoke-static {v6, v5}, Lcom/ctc/wstx/dtd/TokenContentSpec;->construct(CLcom/ctc/wstx/util/PrefixedName;)Lcom/ctc/wstx/dtd/TokenContentSpec;

    move-result-object v5

    goto :goto_c4

    :cond_c0
    invoke-static {}, Lcom/ctc/wstx/dtd/TokenContentSpec;->getDummySpec()Lcom/ctc/wstx/dtd/TokenContentSpec;

    move-result-object v5

    :goto_c4
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_16
.end method

.method private readDTDLocalName(CZ)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p2, :cond_d

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(C)Z

    move-result p2

    if-nez p2, :cond_d

    const-string p2, "; expected an identifier"

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_d
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->parseLocalName(C)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private readDTDName(C)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(C)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, "; expected an identifier"

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_b
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->parseFullName(C)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private readDTDNmtoken(C)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/16 v0, 0x40

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNameBuffer(I)[C

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_9
    :goto_9
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(C)Z

    move-result v4

    if-nez v4, :cond_21

    const/16 v4, 0x3a

    if-eq p1, v4, :cond_21

    if-nez v3, :cond_1a

    const-string v1, "; expected a NMTOKEN character to start a NMTOKEN"

    invoke-direct {p0, p1, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_1a
    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    goto :goto_43

    :cond_21
    if-lt v3, v1, :cond_28

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->expandBy50Pct([C)[C

    move-result-object v0

    array-length v1, v0

    :cond_28
    add-int/lit8 v4, v3, 0x1

    aput-char p1, v0, v3

    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge p1, v3, :cond_3c

    iget-object v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v5, p1, 0x1

    iput v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char p1, v3, p1

    move v3, v4

    goto :goto_9

    :cond_3c
    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->dtdNextIfAvailable()C

    move-result p1

    move v3, v4

    if-nez p1, :cond_9

    :goto_43
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0, v2, v3}, Ljava/lang/String;-><init>([CII)V

    return-object p1
.end method

.method private readDTDQName(C)Lcom/ctc/wstx/util/PrefixedName;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgNsEnabled:Z

    const/4 v1, 0x0

    if-nez v0, :cond_a

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->parseFullName(C)Ljava/lang/String;

    move-result-object p1

    goto :goto_2a

    :cond_a
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->parseLocalName(C)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->dtdNextIfAvailable()C

    move-result v0

    if-nez v0, :cond_15

    goto :goto_2a

    :cond_15
    const/16 v2, 0x3a

    if-ne v0, v2, :cond_24

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->parseLocalName(C)Ljava/lang/String;

    move-result-object v0

    move-object v1, p1

    move-object p1, v0

    goto :goto_2a

    :cond_24
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    :goto_2a
    invoke-direct {p0, v1, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->findSharedName(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/util/PrefixedName;

    move-result-object p1

    return-object p1
.end method

.method private readEnumEntry(CLjava/util/HashMap;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(C",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDNmtoken(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_10

    invoke-virtual {p2, p1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    :cond_10
    return-object v0
.end method

.method public static readExternalSubset(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/dtd/DTDSubset;ZI)Lcom/ctc/wstx/dtd/DTDSubset;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/dtd/FullDTDReader;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/dtd/FullDTDReader;-><init>(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/dtd/DTDSubset;ZI)V

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->parseDTD()Lcom/ctc/wstx/dtd/DTDSubset;

    move-result-object p0

    return-object p0
.end method

.method public static readInternalSubset(Lcom/ctc/wstx/io/WstxInputData;Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;ZI)Lcom/ctc/wstx/dtd/DTDSubset;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/dtd/FullDTDReader;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/ctc/wstx/dtd/FullDTDReader;-><init>(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;ZI)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/io/WstxInputData;->copyBufferStateFrom(Lcom/ctc/wstx/io/WstxInputData;)V

    :try_start_8
    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->parseDTD()Lcom/ctc/wstx/dtd/DTDSubset;

    move-result-object p1
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_10

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/io/WstxInputData;->copyBufferStateFrom(Lcom/ctc/wstx/io/WstxInputData;)V

    return-object p1

    :catchall_10
    move-exception p1

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/io/WstxInputData;->copyBufferStateFrom(Lcom/ctc/wstx/io/WstxInputData;)V

    throw p1
.end method

.method private readMixedSpec(Lcom/ctc/wstx/util/PrefixedName;Z)Lcom/ctc/wstx/dtd/StructValidator;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string v0, "PCDATA"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkDTDKeyword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_13

    const-string v1, "Unrecognized directive #"

    const-string v2, "\'; expected #PCDATA (or element name)"

    invoke-static {v1, v0, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    :cond_13
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    :cond_18
    :goto_18
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v2

    const/16 v3, 0x29

    if-ne v2, v3, :cond_75

    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge p1, v2, :cond_30

    iget-object v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v3, p1, 0x1

    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char p1, v2, p1

    goto :goto_38

    :cond_30
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getErrorMsg()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result p1

    :goto_38
    const/16 v2, 0x2a

    if-eq p1, v2, :cond_4c

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result p1

    if-lez p1, :cond_47

    const-string p1, "Missing trailing \'*\' after a non-empty mixed content specification"

    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    :cond_47
    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr p1, v1

    iput p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    :cond_4c
    if-nez p2, :cond_50

    const/4 p1, 0x0

    return-object p1

    :cond_50
    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5b

    invoke-static {}, Lcom/ctc/wstx/dtd/EmptyValidator;->getPcdataInstance()Lcom/ctc/wstx/dtd/EmptyValidator;

    move-result-object p1

    return-object p1

    :cond_5b
    iget-boolean p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgNsEnabled:Z

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/ctc/wstx/dtd/ChoiceContentSpec;->constructMixed(ZLjava/util/Collection;)Lcom/ctc/wstx/dtd/ChoiceContentSpec;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/ChoiceContentSpec;->getSimpleValidator()Lcom/ctc/wstx/dtd/StructValidator;

    move-result-object p2

    if-nez p2, :cond_74

    invoke-static {p1}, Lcom/ctc/wstx/dtd/DFAState;->constructDFA(Lcom/ctc/wstx/dtd/ContentSpec;)Lcom/ctc/wstx/dtd/DFAState;

    move-result-object p1

    new-instance p2, Lcom/ctc/wstx/dtd/DFAValidator;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/dtd/DFAValidator;-><init>(Lcom/ctc/wstx/dtd/DFAState;)V

    :cond_74
    return-object p2

    :cond_75
    const/16 v3, 0x7c

    if-ne v2, v3, :cond_7e

    invoke-direct {p0, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->skipDtdWs(Z)C

    move-result v2

    goto :goto_97

    :cond_7e
    const/16 v1, 0x2c

    if-ne v2, v1, :cond_88

    const-string v1, " (sequences not allowed within mixed content)"

    invoke-direct {p0, v2, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    goto :goto_97

    :cond_88
    const/16 v1, 0x28

    if-ne v2, v1, :cond_92

    const-string v1, " (sub-content specs not allowed within mixed content)"

    invoke-direct {p0, v2, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    goto :goto_97

    :cond_92
    const-string v1, "; expected either \'|\' to separate elements, or \')\' to close the list"

    invoke-direct {p0, v2, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :goto_97
    invoke-direct {p0, v2}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDQName(C)Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v1

    const/16 v2, 0x20

    invoke-static {v2, v1}, Lcom/ctc/wstx/dtd/TokenContentSpec;->construct(CLcom/ctc/wstx/util/PrefixedName;)Lcom/ctc/wstx/dtd/TokenContentSpec;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_18

    iget-boolean v2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCfgFullyValidating:Z

    if-eqz v2, :cond_18

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "duplicate child element <"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "> in mixed content model"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDElemError(Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_18
.end method

.method private readNotationEntry(CLcom/ctc/wstx/util/PrefixedName;Ljavax/xml/stream/Location;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->readDTDName(C)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mPredefdNotations:Ljava/util/HashMap;

    if-eqz p2, :cond_18

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljavax/xml/stream/events/NotationDeclaration;

    if-eqz p2, :cond_18

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mUsesPredefdNotations:Z

    invoke-interface {p2}, Ljavax/xml/stream/events/NotationDeclaration;->getName()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_18
    iget-object p2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mNotations:Ljava/util/HashMap;

    if-nez p2, :cond_1e

    const/4 p2, 0x0

    goto :goto_24

    :cond_1e
    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljavax/xml/stream/events/NotationDeclaration;

    :goto_24
    if-nez p2, :cond_3b

    iget-boolean p2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCfgFullyValidating:Z

    if-eqz p2, :cond_3a

    iget-object p2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mNotationForwardRefs:Ljava/util/HashMap;

    if-nez p2, :cond_35

    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mNotationForwardRefs:Ljava/util/HashMap;

    :cond_35
    iget-object p2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mNotationForwardRefs:Ljava/util/HashMap;

    invoke-virtual {p2, p1, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3a
    return-object p1

    :cond_3b
    invoke-interface {p2}, Ljavax/xml/stream/events/NotationDeclaration;->getName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private skipDtdWs(Z)C
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :cond_0
    :goto_0
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v1, :cond_f

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v1, v0

    goto :goto_17

    :cond_f
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getErrorMsg()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v0

    :goto_17
    const/16 v1, 0x20

    if-le v0, v1, :cond_26

    const/16 v1, 0x25

    if-ne v0, v1, :cond_25

    if-eqz p1, :cond_25

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->expandPE()V

    goto :goto_0

    :cond_25
    return v0

    :cond_26
    const/16 v2, 0xa

    if-eq v0, v2, :cond_39

    const/16 v2, 0xd

    if-ne v0, v2, :cond_2f

    goto :goto_39

    :cond_2f
    if-eq v0, v1, :cond_0

    const/16 v1, 0x9

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_0

    :cond_39
    :goto_39
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    goto :goto_0
.end method

.method private skipObligatoryDtdWs()C
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->peekNext()I

    move-result v0

    const/4 v1, -0x1

    const/16 v2, 0x25

    const/16 v3, 0x20

    if-ne v0, v1, :cond_18

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getErrorMsg()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v0

    if-le v0, v3, :cond_2b

    if-eq v0, v2, :cond_2b

    return v0

    :cond_18
    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v4, v1, 0x1

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v0, v1

    if-le v0, v3, :cond_2b

    if-eq v0, v2, :cond_2b

    const-string v1, "; expected a separating white space"

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_2b
    :goto_2b
    if-ne v0, v2, :cond_31

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->expandPE()V

    goto :goto_4a

    :cond_31
    if-le v0, v3, :cond_34

    return v0

    :cond_34
    const/16 v1, 0xa

    if-eq v0, v1, :cond_47

    const/16 v1, 0xd

    if-ne v0, v1, :cond_3d

    goto :goto_47

    :cond_3d
    if-eq v0, v3, :cond_4a

    const/16 v1, 0x9

    if-eq v0, v1, :cond_4a

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_4a

    :cond_47
    :goto_47
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    :cond_4a
    :goto_4a
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v1, :cond_59

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v4, v0, 0x1

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v1, v0

    goto :goto_2b

    :cond_59
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getErrorMsg()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v0

    goto :goto_2b
.end method

.method private throwDTDAttrError(Ljava/lang/String;Lcom/ctc/wstx/dtd/DTDElement;Lcom/ctc/wstx/util/PrefixedName;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p2, p3}, Lcom/ctc/wstx/dtd/FullDTDReader;->attrDesc(Ljava/lang/Object;Lcom/ctc/wstx/util/PrefixedName;)Ljava/lang/String;

    move-result-object p2

    const-string p3, ": "

    invoke-static {v0, p2, p3, p1}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    return-void
.end method

.method private throwDTDElemError(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p2}, Lcom/ctc/wstx/dtd/FullDTDReader;->elemDesc(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string v1, ": "

    invoke-static {v0, p2, v1, p1}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    return-void
.end method

.method private throwDTDUnexpectedChar(ILjava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-nez p2, :cond_9

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getErrorMsg()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getErrorMsg()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    return-void
.end method

.method private throwForbiddenPE()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string v0, "Can not have parameter entities in the internal subset, except for defining complete declarations (XML 1.0, #2.8, WFC \'PEs In Internal Subset\')"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public checkDTDKeyword(Ljava/lang/String;)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x20

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v0, :cond_2e

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v2, v4, :cond_19

    iget-object v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v5, v2, 0x1

    iput v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v2, v4, v2

    goto :goto_24

    :cond_19
    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->dtdNextIfAvailable()C

    move-result v2

    if-nez v2, :cond_24

    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_24
    :goto_24
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v2, v4, :cond_2b

    goto :goto_2e

    :cond_2b
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_2e
    :goto_2e
    if-ne v3, v0, :cond_45

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->dtdNextIfAvailable()C

    move-result v2

    const/4 v0, 0x0

    if-nez v2, :cond_38

    return-object v0

    :cond_38
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(C)Z

    move-result v4

    if-nez v4, :cond_45

    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    return-object v0

    :cond_45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_51
    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->dtdNextIfAvailable()C

    move-result p1

    if-nez p1, :cond_58

    goto :goto_68

    :cond_58
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(C)Z

    move-result v1

    if-nez v1, :cond_6d

    const/16 v1, 0x3a

    if-eq p1, v1, :cond_6d

    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    :goto_68
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_6d
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_51
.end method

.method public checkXmlIdAttr(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x2

    if-eq p1, v0, :cond_8

    sget-object p1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_DTD_XML_ID:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportVCViolation(Ljava/lang/String;)V

    :cond_8
    return-void
.end method

.method public checkXmlSpaceAttr(ILcom/ctc/wstx/util/WordResolver;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_6

    const/4 p1, 0x1

    goto :goto_7

    :cond_6
    const/4 p1, 0x0

    :goto_7
    if-eqz p1, :cond_32

    invoke-virtual {p2}, Lcom/ctc/wstx/util/WordResolver;->size()I

    move-result p1

    const-string v2, "default"

    const-string v3, "preserve"

    if-eq p1, v1, :cond_25

    const/4 v4, 0x2

    if-eq p1, v4, :cond_17

    goto :goto_33

    :cond_17
    invoke-virtual {p2, v3}, Lcom/ctc/wstx/util/WordResolver;->find(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_33

    invoke-virtual {p2, v2}, Lcom/ctc/wstx/util/WordResolver;->find(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_33

    :cond_23
    :goto_23
    const/4 v0, 0x1

    goto :goto_33

    :cond_25
    invoke-virtual {p2, v3}, Lcom/ctc/wstx/util/WordResolver;->find(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_23

    invoke-virtual {p2, v2}, Lcom/ctc/wstx/util/WordResolver;->find(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_33

    goto :goto_23

    :cond_32
    move v0, p1

    :cond_33
    :goto_33
    if-nez v0, :cond_3a

    sget-object p1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_DTD_XML_SPACE:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportVCViolation(Ljava/lang/String;)V

    :cond_3a
    return-void
.end method

.method public ensureInput(I)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int v1, v0, v1

    const/4 v2, 0x1

    if-lt v1, p1, :cond_a

    return v2

    :cond_a
    iget-object v3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    if-eqz v3, :cond_13

    iget-object v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    invoke-virtual {v3, v4, v0}, Lcom/ctc/wstx/dtd/DTDWriter;->flush([CI)V

    :cond_13
    :try_start_13
    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/io/WstxInputSource;->readMore(Lcom/ctc/wstx/io/WstxInputData;I)Z

    move-result p1

    if-eqz p1, :cond_29

    iget-object p1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    if-eqz p1, :cond_25

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/dtd/DTDWriter;->setFlattenStart(I)V
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_22} :catch_23

    goto :goto_25

    :catch_23
    move-exception p1

    goto :goto_26

    :cond_25
    :goto_25
    return v2

    :goto_26
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwFromIOE(Ljava/io/IOException;)V

    :cond_29
    const/4 p1, 0x0

    return p1
.end method

.method public findEntity(Ljava/lang/String;)Lcom/ctc/wstx/ent/EntityDecl;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mPredefdGEs:Ljava/util/HashMap;

    if-eqz v0, :cond_d

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/ent/EntityDecl;

    if-eqz v0, :cond_d

    return-object v0

    :cond_d
    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mGeneralEntities:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/ent/EntityDecl;

    return-object p1
.end method

.method public findEntity(Ljava/lang/String;Ljava/lang/Object;)Lcom/ctc/wstx/ent/EntityDecl;
    .registers 6

    sget-object v0, Lcom/ctc/wstx/dtd/FullDTDReader;->ENTITY_EXP_PE:Ljava/lang/Boolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p2, v0, :cond_38

    iget-object p2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mPredefdPEs:Ljava/util/HashMap;

    if-nez p2, :cond_c

    move-object p2, v2

    goto :goto_12

    :cond_c
    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/ctc/wstx/ent/EntityDecl;

    :goto_12
    if-eqz p2, :cond_19

    iput-boolean v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mUsesPredefdEntities:Z

    iput-object v2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mRefdPEs:Ljava/util/Set;

    return-object p2

    :cond_19
    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mParamEntities:Ljava/util/HashMap;

    if-eqz v0, :cond_37

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/ctc/wstx/ent/EntityDecl;

    if-eqz p2, :cond_37

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mUsesPredefdEntities:Z

    if-nez v0, :cond_37

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mRefdPEs:Ljava/util/Set;

    if-nez v0, :cond_34

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mRefdPEs:Ljava/util/Set;

    :cond_34
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_37
    return-object p2

    :cond_38
    sget-object v0, Lcom/ctc/wstx/dtd/FullDTDReader;->ENTITY_EXP_GE:Ljava/lang/Boolean;

    if-ne p2, v0, :cond_70

    iget-object p2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mPredefdGEs:Ljava/util/HashMap;

    if-nez p2, :cond_42

    move-object p2, v2

    goto :goto_48

    :cond_42
    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/ctc/wstx/ent/EntityDecl;

    :goto_48
    if-eqz p2, :cond_4f

    iput-boolean v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mUsesPredefdEntities:Z

    iput-object v2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mRefdGEs:Ljava/util/Set;

    return-object p2

    :cond_4f
    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mGeneralEntities:Ljava/util/HashMap;

    if-eqz v0, :cond_6f

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/ctc/wstx/ent/EntityDecl;

    if-eqz p2, :cond_6f

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mUsesPredefdEntities:Z

    if-nez v0, :cond_6f

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mRefdGEs:Ljava/util/Set;

    if-nez v0, :cond_6a

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mRefdGEs:Ljava/util/Set;

    :cond_6a
    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mRefdGEs:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_6f
    return-object p2

    :cond_70
    new-instance p1, Ljava/lang/IllegalStateException;

    sget-object p2, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_INTERNAL:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public handleGreedyEntityProblem(Lcom/ctc/wstx/io/WstxInputSource;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCfgFullyValidating:Z

    if-eqz v0, :cond_16

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->entityDesc(Lcom/ctc/wstx/io/WstxInputSource;)Ljava/lang/String;

    move-result-object p1

    const-string v1, ": Unbalanced PE: has to be fully contained in a declaration (as per xml 1.0.3, section 2.8, VC \'Proper Declaration/PE Nesting\')"

    invoke-static {v0, p1, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    :cond_16
    return-void
.end method

.method public handleIncompleteEntityProblem(Lcom/ctc/wstx/io/WstxInputSource;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/ctc/wstx/io/WstxInputSource;->getScopeId()I

    move-result v0

    if-nez v0, :cond_19

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->entityDesc(Lcom/ctc/wstx/io/WstxInputSource;)Ljava/lang/String;

    move-result-object p1

    const-string v1, ": Incomplete PE: has to fully contain a declaration (as per xml 1.0.3, section 2.8, WFC \'PE Between Declarations\')"

    invoke-static {v0, p1, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    return-void

    :cond_19
    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCfgFullyValidating:Z

    if-eqz v0, :cond_2f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->entityDesc(Lcom/ctc/wstx/io/WstxInputSource;)Ljava/lang/String;

    move-result-object p1

    const-string v1, ": Incomplete PE: has to be fully contained in a declaration (as per xml 1.0.3, section 2.8, VC \'Proper Declaration/PE Nesting\')"

    invoke-static {v0, p1, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportVCViolation(Ljava/lang/String;)V

    :cond_2f
    return-void
.end method

.method public handleUndeclaredEntity(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string v0, "Undeclared parameter entity \'"

    const-string v1, "\'."

    invoke-static {v0, p1, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportVCViolation(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCurrAttrDefault:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    if-eqz v0, :cond_22

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getLastCharLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v0

    iget-boolean v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mExpandingPE:Z

    if-eqz v1, :cond_1d

    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCurrAttrDefault:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {v1, p1, v0}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->addUndeclaredPE(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    goto :goto_22

    :cond_1d
    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCurrAttrDefault:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {v1, p1, v0}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->addUndeclaredGE(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    :cond_22
    :goto_22
    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mEventListener:Lcom/ctc/wstx/dtd/DTDEventListener;

    if-eqz v0, :cond_3b

    iget-boolean v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mExpandingPE:Z

    if-eqz v1, :cond_3b

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "%"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/ctc/wstx/dtd/DTDEventListener;->dtdSkippedEntity(Ljava/lang/String;)V

    :cond_3b
    return-void
.end method

.method public initInputSource(Lcom/ctc/wstx/io/WstxInputSource;ZLjava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    if-eqz v0, :cond_24

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/dtd/DTDWriter;->flush([CI)V

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDWriter;->disableOutput()V

    :try_start_10
    invoke-super {p0, p1, p2, p3}, Lcom/ctc/wstx/sr/StreamScanner;->initInputSource(Lcom/ctc/wstx/io/WstxInputSource;ZLjava/lang/String;)V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_1b

    iget-object p1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget p2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    return-void

    :catchall_1b
    move-exception p1

    iget-object p2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget p3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p2, p3}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    throw p1

    :cond_24
    invoke-super {p0, p1, p2, p3}, Lcom/ctc/wstx/sr/StreamScanner;->initInputSource(Lcom/ctc/wstx/io/WstxInputSource;ZLjava/lang/String;)V

    return-void
.end method

.method public loadMore()Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    if-eqz v1, :cond_d

    iget-object v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    invoke-virtual {v1, v2, v3}, Lcom/ctc/wstx/dtd/DTDWriter;->flush([CI)V

    :cond_d
    :goto_d
    iget-wide v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    int-to-long v4, v3

    add-long/2addr v1, v4

    iput-wide v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    sub-int/2addr v1, v3

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    :try_start_1a
    invoke-virtual {v0, p0}, Lcom/ctc/wstx/io/WstxInputSource;->readInto(Lcom/ctc/wstx/io/WstxInputData;)I

    move-result v1

    const/4 v2, 0x1

    if-lez v1, :cond_2e

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    if-eqz v0, :cond_2d

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/dtd/DTDWriter;->setFlattenStart(I)V

    goto :goto_2d

    :catch_2b
    move-exception v0

    goto :goto_73

    :cond_2d
    :goto_2d
    return v2

    :cond_2e
    invoke-virtual {v0}, Lcom/ctc/wstx/io/WstxInputSource;->close()V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_31} :catch_2b

    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mRootInput:Lcom/ctc/wstx/io/WstxInputSource;

    if-ne v0, v1, :cond_37

    const/4 v0, 0x0

    return v0

    :cond_37
    invoke-virtual {v0}, Lcom/ctc/wstx/io/WstxInputSource;->getParent()Lcom/ctc/wstx/io/WstxInputSource;

    move-result-object v1

    if-nez v1, :cond_40

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwNullParent(Lcom/ctc/wstx/io/WstxInputSource;)V

    :cond_40
    iget v3, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrDepth:I

    invoke-virtual {v0}, Lcom/ctc/wstx/io/WstxInputSource;->getScopeId()I

    move-result v4

    if-eq v3, v4, :cond_4b

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->handleIncompleteEntityProblem(Lcom/ctc/wstx/io/WstxInputSource;)V

    :cond_4b
    iput-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {v1, p0}, Lcom/ctc/wstx/io/WstxInputSource;->restoreContext(Lcom/ctc/wstx/io/WstxInputData;)V

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    if-eqz v0, :cond_59

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v0, v3}, Lcom/ctc/wstx/dtd/DTDWriter;->setFlattenStart(I)V

    :cond_59
    invoke-virtual {v1}, Lcom/ctc/wstx/io/WstxInputSource;->getScopeId()I

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInputTopDepth:I

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-nez v0, :cond_6a

    invoke-virtual {v1}, Lcom/ctc/wstx/io/WstxInputSource;->fromInternalEntity()Z

    move-result v0

    xor-int/2addr v0, v2

    iput-boolean v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    :cond_6a
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v3, :cond_71

    return v2

    :cond_71
    move-object v0, v1

    goto :goto_d

    :goto_73
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->constructFromIOE(Ljava/io/IOException;)Lcom/ctc/wstx/exc/WstxException;

    move-result-object v0

    throw v0
.end method

.method public loadMoreFromCurrent()Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    if-eqz v0, :cond_b

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/dtd/DTDWriter;->flush([CI)V

    :cond_b
    iget-wide v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    int-to-long v3, v2

    add-long/2addr v0, v3

    iput-wide v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    :try_start_18
    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/io/WstxInputSource;->readInto(Lcom/ctc/wstx/io/WstxInputData;)I

    move-result v0

    if-lez v0, :cond_31

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    if-eqz v0, :cond_2c

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/dtd/DTDWriter;->setFlattenStart(I)V
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_29} :catch_2a

    goto :goto_2c

    :catch_2a
    move-exception v0

    goto :goto_2e

    :cond_2c
    :goto_2c
    const/4 v0, 0x1

    return v0

    :goto_2e
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwFromIOE(Ljava/io/IOException;)V

    :cond_31
    const/4 v0, 0x0

    return v0
.end method

.method public parseDTD()Lcom/ctc/wstx/dtd/DTDSubset;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCheckForbiddenPEs:Z

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextAfterWS()I

    move-result v1

    const/4 v2, 0x1

    if-gez v1, :cond_14

    iget-boolean v3, p0, Lcom/ctc/wstx/dtd/MinimalDTDReader;->mIsExternal:Z

    if-eqz v3, :cond_f

    goto :goto_56

    :cond_f
    const-string v3, " in internal DTD subset"

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedEOF(Ljava/lang/String;)V

    :cond_14
    const/16 v3, 0x25

    if-ne v1, v3, :cond_1c

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->expandPE()V

    goto :goto_0

    :cond_1c
    iget-wide v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    int-to-long v6, v5

    add-long/2addr v3, v6

    iput-wide v3, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputTotal:J

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    iput v3, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputRow:I

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    sub-int/2addr v5, v3

    iput v5, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputCol:I

    const/16 v3, 0x3c

    if-ne v1, v3, :cond_4a

    iget-boolean v1, p0, Lcom/ctc/wstx/dtd/MinimalDTDReader;->mIsExternal:Z

    if-nez v1, :cond_3c

    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    iget-object v3, p0, Lcom/ctc/wstx/sr/StreamScanner;->mRootInput:Lcom/ctc/wstx/io/WstxInputSource;

    if-ne v1, v3, :cond_3c

    const/4 v0, 0x1

    :cond_3c
    iput-boolean v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCheckForbiddenPEs:Z

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    if-nez v0, :cond_46

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->parseDirective()V

    goto :goto_0

    :cond_46
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->parseDirectiveFlattened()V

    goto :goto_0

    :cond_4a
    const/16 v3, 0x5d

    if-ne v1, v3, :cond_122

    iget v4, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mIncludeCount:I

    if-nez v4, :cond_c9

    iget-boolean v5, p0, Lcom/ctc/wstx/dtd/MinimalDTDReader;->mIsExternal:Z

    if-nez v5, :cond_c9

    :goto_56
    iget v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mIncludeCount:I

    if-lez v1, :cond_89

    if-ne v1, v2, :cond_5f

    const-string v1, "an INCLUDE block"

    goto :goto_6e

    :cond_5f
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mIncludeCount:I

    const-string v4, " INCLUDE blocks"

    invoke-static {v1, v3, v4}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_6e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getErrorMsg()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "; expected closing marker for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedEOF(Ljava/lang/String;)V

    :cond_89
    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mNotationForwardRefs:Ljava/util/HashMap;

    if-eqz v1, :cond_96

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1

    if-lez v1, :cond_96

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportUndefinedNotationRefs()V

    :cond_96
    iget-boolean v1, p0, Lcom/ctc/wstx/dtd/MinimalDTDReader;->mIsExternal:Z

    if-eqz v1, :cond_b7

    iget-boolean v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mUsesPredefdEntities:Z

    if-nez v1, :cond_a4

    iget-boolean v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mUsesPredefdNotations:Z

    if-nez v1, :cond_a4

    const/4 v3, 0x1

    goto :goto_a5

    :cond_a4
    const/4 v3, 0x0

    :goto_a5
    iget-object v4, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mGeneralEntities:Ljava/util/HashMap;

    iget-object v5, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mRefdGEs:Ljava/util/Set;

    iget-object v7, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mRefdPEs:Ljava/util/Set;

    iget-object v8, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mNotations:Ljava/util/HashMap;

    iget-object v9, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mElements:Ljava/util/LinkedHashMap;

    iget-boolean v10, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCfgFullyValidating:Z

    const/4 v6, 0x0

    invoke-static/range {v3 .. v10}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->constructInstance(ZLjava/util/HashMap;Ljava/util/Set;Ljava/util/HashMap;Ljava/util/Set;Ljava/util/HashMap;Ljava/util/HashMap;Z)Lcom/ctc/wstx/dtd/DTDSubsetImpl;

    move-result-object v0

    return-object v0

    :cond_b7
    iget-object v2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mGeneralEntities:Ljava/util/HashMap;

    iget-object v4, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mParamEntities:Ljava/util/HashMap;

    iget-object v6, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mNotations:Ljava/util/HashMap;

    iget-object v7, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mElements:Ljava/util/LinkedHashMap;

    iget-boolean v8, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mCfgFullyValidating:Z

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-static/range {v1 .. v8}, Lcom/ctc/wstx/dtd/DTDSubsetImpl;->constructInstance(ZLjava/util/HashMap;Ljava/util/Set;Ljava/util/HashMap;Ljava/util/Set;Ljava/util/HashMap;Ljava/util/HashMap;Z)Lcom/ctc/wstx/dtd/DTDSubsetImpl;

    move-result-object v0

    return-object v0

    :cond_c9
    if-lez v4, :cond_122

    iget-object v4, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    if-eqz v4, :cond_d7

    invoke-virtual {v4}, Lcom/ctc/wstx/dtd/DTDWriter;->includeConditionals()Z

    move-result v4

    if-nez v4, :cond_d7

    const/4 v4, 0x1

    goto :goto_d8

    :cond_d7
    const/4 v4, 0x0

    :goto_d8
    if-eqz v4, :cond_e9

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget-object v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v6, v2

    invoke-virtual {v0, v5, v6}, Lcom/ctc/wstx/dtd/DTDWriter;->flush([CI)V

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDWriter;->disableOutput()V

    :cond_e9
    :try_start_e9
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    if-ne v0, v3, :cond_109

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    const/16 v3, 0x3e

    if-ne v0, v3, :cond_109

    iget v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mIncludeCount:I

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mIncludeCount:I
    :try_end_fc
    .catchall {:try_start_e9 .. :try_end_fc} :catchall_107

    if-eqz v4, :cond_0

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    goto/16 :goto_0

    :catchall_107
    move-exception v0

    goto :goto_118

    :cond_109
    :try_start_109
    const-string v2, "; expected \']]>\' to close conditional include section"

    invoke-direct {p0, v0, v2}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V
    :try_end_10e
    .catchall {:try_start_109 .. :try_end_10e} :catchall_107

    if-eqz v4, :cond_122

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    goto :goto_122

    :goto_118
    if-eqz v4, :cond_121

    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    :cond_121
    throw v0

    :cond_122
    :goto_122
    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/MinimalDTDReader;->mIsExternal:Z

    if-eqz v0, :cond_12b

    const-string v0, "; expected a \'<\' to start a directive"

    invoke-direct {p0, v1, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_12b
    const-string v0, "; expected a \'<\' to start a directive, or \"]>\" to end internal subset"

    invoke-direct {p0, v1, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    goto/16 :goto_0
.end method

.method public parseDirective()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    const/16 v1, 0x3f

    if-ne v0, v1, :cond_c

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->readPI()V

    return-void

    :cond_c
    const/16 v1, 0x21

    if-eq v0, v1, :cond_15

    const-string v1, "; expected \'!\' to start a directive"

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_15
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    const/16 v1, 0x2d

    if-ne v0, v1, :cond_3c

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    if-eq v0, v1, :cond_28

    const-string v1, "; expected \'-\' for a comment"

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_28
    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mEventListener:Lcom/ctc/wstx/dtd/DTDEventListener;

    if-eqz v0, :cond_38

    invoke-interface {v0}, Lcom/ctc/wstx/dtd/DTDEventListener;->dtdReportComments()Z

    move-result v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mEventListener:Lcom/ctc/wstx/dtd/DTDEventListener;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->readComment(Lcom/ctc/wstx/dtd/DTDEventListener;)V

    return-void

    :cond_38
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->skipComment()V

    return-void

    :cond_3c
    const/16 v1, 0x5b

    if-ne v0, v1, :cond_44

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkInclusion()V

    return-void

    :cond_44
    const/16 v1, 0x41

    if-lt v0, v1, :cond_50

    const/16 v1, 0x5a

    if-gt v0, v1, :cond_50

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->handleDeclaration(C)V

    return-void

    :cond_50
    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_DTD_MAINLEVEL_KEYWORD:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    return-void
.end method

.method public parseDirectiveFlattened()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/dtd/DTDWriter;->flush([CI)V

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDWriter;->disableOutput()V

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    const/16 v1, 0x3f

    if-ne v0, v1, :cond_2a

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    const-string v1, "<?"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/dtd/DTDWriter;->output(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->readPI()V

    return-void

    :cond_2a
    const/16 v1, 0x21

    if-eq v0, v1, :cond_33

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_DTD_MAINLEVEL_KEYWORD:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_33
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    const/16 v1, 0x2d

    if-ne v0, v1, :cond_74

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    if-eq v0, v1, :cond_46

    const-string v1, "; expected \'-\' for a comment"

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    :cond_46
    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDWriter;->includeComments()Z

    move-result v0

    if-eqz v0, :cond_5c

    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    const-string v2, "<!--"

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/dtd/DTDWriter;->output(Ljava/lang/String;)V

    :cond_5c
    :try_start_5c
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->skipComment()V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_69

    if-nez v0, :cond_9a

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    return-void

    :catchall_69
    move-exception v1

    if-nez v0, :cond_73

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    :cond_73
    throw v1

    :cond_74
    const/16 v1, 0x5b

    if-ne v0, v1, :cond_a6

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DTDWriter;->includeConditionals()Z

    move-result v0

    if-eqz v0, :cond_8e

    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    const-string v2, "<!["

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/dtd/DTDWriter;->output(Ljava/lang/String;)V

    :cond_8e
    :try_start_8e
    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->checkInclusion()V
    :try_end_91
    .catchall {:try_start_8e .. :try_end_91} :catchall_9b

    if-nez v0, :cond_9a

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    :cond_9a
    return-void

    :catchall_9b
    move-exception v1

    if-nez v0, :cond_a5

    iget-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    :cond_a5
    throw v1

    :cond_a6
    const/16 v1, 0x45

    if-ne v0, v1, :cond_b6

    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    invoke-virtual {v1}, Lcom/ctc/wstx/dtd/DTDWriter;->includeParamEntities()Z

    move-result v1

    if-nez v1, :cond_b6

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->handleSuppressedDeclaration()V

    return-void

    :cond_b6
    const/16 v1, 0x41

    if-lt v0, v1, :cond_d5

    const/16 v1, 0x5a

    if-gt v0, v1, :cond_d5

    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/dtd/DTDWriter;->enableOutput(I)V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    const-string v2, "<!"

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/dtd/DTDWriter;->output(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/dtd/DTDWriter;->output(C)V

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->handleDeclaration(C)V

    return-void

    :cond_d5
    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_DTD_MAINLEVEL_KEYWORD:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->throwDTDUnexpectedChar(ILjava/lang/String;)V

    return-void
.end method

.method public readComment(Lcom/ctc/wstx/dtd/DTDEventListener;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->getTextBuffer()Lcom/ctc/wstx/util/TextBuffer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegment()[C

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_a
    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v4, v5, :cond_19

    iget-object v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v6, v4, 0x1

    iput v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v4, v5, v4

    goto :goto_1d

    :cond_19
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v4

    :goto_1d
    const/16 v5, 0x20

    if-ge v4, v5, :cond_38

    const/16 v5, 0xa

    if-eq v4, v5, :cond_32

    const/16 v6, 0xd

    if-ne v4, v6, :cond_2a

    goto :goto_32

    :cond_2a
    const/16 v5, 0x9

    if-eq v4, v5, :cond_5e

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_5e

    :cond_32
    :goto_32
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    const/16 v4, 0xa

    goto :goto_5e

    :cond_38
    const/16 v5, 0x2d

    if-ne v4, v5, :cond_5e

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v4

    if-ne v4, v5, :cond_56

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v1

    const/16 v2, 0x3e

    if-eq v1, v2, :cond_4f

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_HYPHENS_IN_COMMENT:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_4f
    invoke-virtual {v0, v3}, Lcom/ctc/wstx/util/TextBuffer;->setCurrentLength(I)V

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/TextBuffer;->fireDtdCommentEvent(Lcom/ctc/wstx/dtd/DTDEventListener;)V

    return-void

    :cond_56
    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/16 v4, 0x2d

    :cond_5e
    :goto_5e
    array-length v5, v1

    if-lt v3, v5, :cond_66

    invoke-virtual {v0}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v1

    const/4 v3, 0x0

    :cond_66
    add-int/lit8 v5, v3, 0x1

    aput-char v4, v1, v3

    move v3, v5

    goto :goto_a
.end method

.method public readDTDKeyword(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_5
    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge p1, v1, :cond_14

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v2, p1, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char p1, v1, p1

    goto :goto_1b

    :cond_14
    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->dtdNextIfAvailable()C

    move-result p1

    if-nez p1, :cond_1b

    goto :goto_2b

    :cond_1b
    :goto_1b
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(C)Z

    move-result v1

    if-nez v1, :cond_30

    const/16 v1, 0x3a

    if-eq p1, v1, :cond_30

    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    :goto_2b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_30
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_5
.end method

.method public readPI()V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->parseFullName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_f

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_WF_PI_MISSING_TARGET:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;)V

    :cond_f
    const-string v1, "xml"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1c

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_WF_PI_XML_TARGET:Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->_reportWFCViolation(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1c
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v1

    invoke-static {v1}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v2

    const/16 v3, 0x3e

    const/16 v4, 0x3f

    if-nez v2, :cond_41

    if-ne v1, v4, :cond_32

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v2

    if-eq v2, v3, :cond_37

    :cond_32
    sget-object v2, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_WF_PI_XML_MISSING_SPACE:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_37
    iget-object v1, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mEventListener:Lcom/ctc/wstx/dtd/DTDEventListener;

    if-eqz v1, :cond_79

    const-string v2, ""

    invoke-interface {v1, v0, v2}, Lcom/ctc/wstx/dtd/DTDEventListener;->dtdProcessingInstruction(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_41
    iget-object v2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mEventListener:Lcom/ctc/wstx/dtd/DTDEventListener;

    const/16 v5, 0x9

    const/16 v6, 0xd

    const/16 v7, 0xa

    const/16 v8, 0x20

    if-nez v2, :cond_8b

    :cond_4d
    :goto_4d
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v1, :cond_5c

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v1, v0

    goto :goto_60

    :cond_5c
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    :goto_60
    if-ne v0, v4, :cond_7a

    :cond_62
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v1, :cond_71

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v1, v0

    goto :goto_75

    :cond_71
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    :goto_75
    if-eq v0, v4, :cond_62

    if-ne v0, v3, :cond_7a

    :cond_79
    return-void

    :cond_7a
    if-ge v0, v8, :cond_4d

    if-eq v0, v7, :cond_87

    if-ne v0, v6, :cond_81

    goto :goto_87

    :cond_81
    if-eq v0, v5, :cond_4d

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_4d

    :cond_87
    :goto_87
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    goto :goto_4d

    :cond_8b
    :goto_8b
    if-gt v1, v8, :cond_b1

    if-eq v1, v7, :cond_9a

    if-ne v1, v6, :cond_92

    goto :goto_9a

    :cond_92
    if-eq v1, v5, :cond_9d

    if-eq v1, v8, :cond_9d

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_9d

    :cond_9a
    :goto_9a
    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    :cond_9d
    :goto_9d
    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v1, v2, :cond_ac

    iget-object v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v9, v1, 0x1

    iput v9, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v1, v2, v1

    goto :goto_8b

    :cond_ac
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v1

    goto :goto_8b

    :cond_b1
    invoke-direct {p0}, Lcom/ctc/wstx/dtd/FullDTDReader;->getTextBuffer()Lcom/ctc/wstx/util/TextBuffer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegment()[C

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_bb
    if-ne v1, v4, :cond_f8

    :goto_bd
    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v12, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v1, v12, :cond_cc

    iget-object v12, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v13, v1, 0x1

    iput v13, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v1, v12, v1

    goto :goto_d0

    :cond_cc
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v1

    :goto_d0
    if-eq v1, v4, :cond_ea

    if-ne v1, v3, :cond_e1

    invoke-virtual {v2, v11}, Lcom/ctc/wstx/util/TextBuffer;->setCurrentLength(I)V

    invoke-virtual {v2}, Lcom/ctc/wstx/util/TextBuffer;->contentsAsString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mEventListener:Lcom/ctc/wstx/dtd/DTDEventListener;

    invoke-interface {v2, v0, v1}, Lcom/ctc/wstx/dtd/DTDEventListener;->dtdProcessingInstruction(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e1
    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/16 v1, 0x3f

    goto :goto_10a

    :cond_ea
    array-length v12, v9

    if-lt v11, v12, :cond_f2

    invoke-virtual {v2}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v9

    const/4 v11, 0x0

    :cond_f2
    add-int/lit8 v12, v11, 0x1

    aput-char v1, v9, v11

    move v11, v12

    goto :goto_bd

    :cond_f8
    if-ge v1, v8, :cond_10a

    if-eq v1, v7, :cond_105

    if-ne v1, v6, :cond_ff

    goto :goto_105

    :cond_ff
    if-eq v1, v5, :cond_10a

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_10a

    :cond_105
    :goto_105
    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    const/16 v1, 0xa

    :cond_10a
    :goto_10a
    array-length v12, v9

    if-lt v11, v12, :cond_112

    invoke-virtual {v2}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v9

    const/4 v11, 0x0

    :cond_112
    add-int/lit8 v12, v11, 0x1

    aput-char v1, v9, v11

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v11, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v1, v11, :cond_125

    iget-object v11, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v13, v1, 0x1

    iput v13, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v1, v11, v1

    goto :goto_129

    :cond_125
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v1

    :goto_129
    move v11, v12

    goto :goto_bb
.end method

.method public setFlattenWriter(Ljava/io/Writer;ZZZ)V
    .registers 6

    new-instance v0, Lcom/ctc/wstx/dtd/DTDWriter;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/ctc/wstx/dtd/DTDWriter;-><init>(Ljava/io/Writer;ZZZ)V

    iput-object v0, p0, Lcom/ctc/wstx/dtd/FullDTDReader;->mFlattenWriter:Lcom/ctc/wstx/dtd/DTDWriter;

    return-void
.end method
