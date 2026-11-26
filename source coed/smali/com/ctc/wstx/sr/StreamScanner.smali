###### Class com.ctc.wstx.sr.StreamScanner (com.ctc.wstx.sr.StreamScanner)
.class public abstract Lcom/ctc/wstx/sr/StreamScanner;
.super Lcom/ctc/wstx/io/WstxInputData;

# interfaces
.implements Lcom/ctc/wstx/sr/InputProblemReporter;
.implements Lcom/ctc/wstx/cfg/InputConfigFlags;
.implements Lcom/ctc/wstx/cfg/ParsingErrorMsgs;


# static fields
.field public static final CHAR_CR_LF_OR_NULL:C = '\r'

.field protected static final CHAR_FIRST_PURE_TEXT:C = '?'

.field protected static final CHAR_LOWEST_LEGAL_LOCALNAME_CHAR:C = '-'

.field public static final INT_CR_LF_OR_NULL:I = 0xd

.field private static final PUBID_CHAR_VALID_B:B = 0x1t

.field private static final VALID_PUBID_CHAR_COUNT:I = 0x80

.field private static final sPubidValidity:[B


# instance fields
.field protected mAllowXml11EscapedCharsInXml10:Z

.field protected mCachedEntities:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/ent/IntEntity;",
            ">;"
        }
    .end annotation
.end field

.field protected final mCfgNsEnabled:Z

.field protected mCfgReplaceEntities:Z

.field protected mCfgTreatCharRefsAsEntities:Z

.field protected final mConfig:Lcom/ctc/wstx/api/ReaderConfig;

.field protected mCurrDepth:I

.field protected mCurrEntity:Lcom/ctc/wstx/ent/EntityDecl;

.field protected mCurrName:Ljava/lang/String;

.field protected mDocInputEncoding:Ljava/lang/String;

.field protected mDocXmlEncoding:Ljava/lang/String;

.field protected mDocXmlVersion:I

.field protected mEntityExpansionCount:I

.field protected mEntityResolver:Ljavax/xml/stream/XMLResolver;

.field protected mInput:Lcom/ctc/wstx/io/WstxInputSource;

.field protected mInputTopDepth:I

.field protected mNameBuffer:[C

.field protected mNormalizeLFs:Z

.field protected final mRootInput:Lcom/ctc/wstx/io/WstxInputSource;

.field final mSymbols:Lcom/ctc/wstx/util/SymbolTable;

.field protected mTokenInputCol:I

.field protected mTokenInputRow:I

.field protected mTokenInputTotal:J


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/16 v0, 0x80

    new-array v0, v0, [B

    sput-object v0, Lcom/ctc/wstx/sr/StreamScanner;->sPubidValidity:[B

    const/4 v0, 0x0

    :goto_7
    const/4 v1, 0x1

    const/16 v2, 0x19

    if-gt v0, v2, :cond_19

    sget-object v2, Lcom/ctc/wstx/sr/StreamScanner;->sPubidValidity:[B

    add-int/lit8 v3, v0, 0x41

    aput-byte v1, v2, v3

    add-int/lit8 v3, v0, 0x61

    aput-byte v1, v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_19
    const/16 v0, 0x30

    :goto_1b
    const/16 v2, 0x39

    if-gt v0, v2, :cond_26

    sget-object v2, Lcom/ctc/wstx/sr/StreamScanner;->sPubidValidity:[B

    aput-byte v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    :cond_26
    sget-object v0, Lcom/ctc/wstx/sr/StreamScanner;->sPubidValidity:[B

    const/16 v2, 0xa

    aput-byte v1, v0, v2

    const/16 v2, 0xd

    aput-byte v1, v0, v2

    const/16 v2, 0x20

    aput-byte v1, v0, v2

    const/16 v2, 0x2d

    aput-byte v1, v0, v2

    const/16 v2, 0x27

    aput-byte v1, v0, v2

    const/16 v2, 0x28

    aput-byte v1, v0, v2

    const/16 v2, 0x29

    aput-byte v1, v0, v2

    const/16 v2, 0x2b

    aput-byte v1, v0, v2

    const/16 v2, 0x2c

    aput-byte v1, v0, v2

    const/16 v2, 0x2e

    aput-byte v1, v0, v2

    const/16 v2, 0x2f

    aput-byte v1, v0, v2

    const/16 v2, 0x3a

    aput-byte v1, v0, v2

    const/16 v2, 0x3d

    aput-byte v1, v0, v2

    const/16 v2, 0x3f

    aput-byte v1, v0, v2

    const/16 v2, 0x3b

    aput-byte v1, v0, v2

    const/16 v2, 0x21

    aput-byte v1, v0, v2

    const/16 v2, 0x2a

    aput-byte v1, v0, v2

    const/16 v2, 0x23

    aput-byte v1, v0, v2

    const/16 v2, 0x40

    aput-byte v1, v0, v2

    const/16 v2, 0x24

    aput-byte v1, v0, v2

    const/16 v2, 0x5f

    aput-byte v1, v0, v2

    const/16 v2, 0x25

    aput-byte v1, v0, v2

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Ljavax/xml/stream/XMLResolver;)V
    .registers 8

    invoke-direct {p0}, Lcom/ctc/wstx/io/WstxInputData;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mEntityResolver:Ljavax/xml/stream/XMLResolver;

    iput-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNameBuffer:[C

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputTotal:J

    const/4 v1, 0x1

    iput v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputRow:I

    const/4 v2, 0x0

    iput v2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputCol:I

    iput-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocInputEncoding:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocXmlEncoding:Ljava/lang/String;

    iput v2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocXmlVersion:I

    iput-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    iput-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mRootInput:Lcom/ctc/wstx/io/WstxInputSource;

    iput-object p2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {p2}, Lcom/ctc/wstx/api/ReaderConfig;->getSymbols()Lcom/ctc/wstx/util/SymbolTable;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mSymbols:Lcom/ctc/wstx/util/SymbolTable;

    invoke-virtual {p2}, Lcom/ctc/wstx/api/ReaderConfig;->getConfigFlags()I

    move-result p1

    and-int/lit8 v3, p1, 0x1

    if-eqz v3, :cond_2e

    const/4 v3, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v3, 0x0

    :goto_2f
    iput-boolean v3, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgNsEnabled:Z

    and-int/lit8 p1, p1, 0x4

    if-eqz p1, :cond_36

    goto :goto_37

    :cond_36
    const/4 v1, 0x0

    :goto_37
    iput-boolean v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgReplaceEntities:Z

    invoke-virtual {p2}, Lcom/ctc/wstx/api/ReaderConfig;->willAllowXml11EscapedCharsInXml10()Z

    move-result p1

    iput-boolean p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mAllowXml11EscapedCharsInXml10:Z

    invoke-virtual {p2}, Lcom/ctc/wstx/api/ReaderConfig;->willNormalizeLFs()Z

    move-result p1

    iput-boolean p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    iput-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iput-object p3, p0, Lcom/ctc/wstx/sr/StreamScanner;->mEntityResolver:Ljavax/xml/stream/XMLResolver;

    invoke-virtual {p2}, Lcom/ctc/wstx/api/ReaderConfig;->willTreatCharRefsAsEnts()Z

    move-result p1

    iput-boolean p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgTreatCharRefsAsEntities:Z

    if-eqz p1, :cond_5d

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCachedEntities:Ljava/util/Map;

    return-void

    :cond_5d
    sget-object p1, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    iput-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCachedEntities:Ljava/util/Map;

    return-void
.end method

.method private expandEntity(Lcom/ctc/wstx/ent/EntityDecl;Z)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/ctc/wstx/ent/EntityDecl;->getName()Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/io/WstxInputSource;->isOrIsExpandedFrom(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-direct {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwRecursionError(Ljava/lang/String;)V

    :cond_f
    invoke-virtual {p1}, Lcom/ctc/wstx/ent/EntityDecl;->isParsed()Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_1b

    const-string v0, "Illegal reference to unparsed external entity \"{0}\""

    invoke-virtual {p0, v0, v1, v2}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_1b
    invoke-virtual {p1}, Lcom/ctc/wstx/ent/EntityDecl;->isExternal()Z

    move-result v3

    if-eqz v3, :cond_37

    if-nez p2, :cond_28

    const-string p2, "Encountered a reference to external parsed entity \"{0}\" when expanding attribute value: not legal as per XML 1.0/1.1 #3.1"

    invoke-virtual {p0, p2, v1, v2}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_28
    iget-object p2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {p2}, Lcom/ctc/wstx/api/ReaderConfig;->willSupportExternalEntities()Z

    move-result p2

    if-nez p2, :cond_37

    const-string p2, "Encountered a reference to external entity \"{0}\", but stream reader has feature \"{1}\" disabled"

    const-string v0, "javax.xml.stream.isSupportingExternalEntities"

    invoke-virtual {p0, p2, v1, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_37
    iget-object p2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {p2}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxEntityCount()J

    move-result-wide v6

    iget p2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mEntityExpansionCount:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mEntityExpansionCount:I

    int-to-long v8, p2

    const-string v5, "Maximum entity expansion count"

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Lcom/ctc/wstx/sr/StreamScanner;->verifyLimit(Ljava/lang/String;JJ)V

    iget-object p2, v4, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {p2, p0}, Lcom/ctc/wstx/io/WstxInputSource;->saveContext(Lcom/ctc/wstx/io/WstxInputData;)V

    :try_start_4f
    iget-object v0, v4, Lcom/ctc/wstx/sr/StreamScanner;->mEntityResolver:Ljavax/xml/stream/XMLResolver;

    iget-object v5, v4, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    iget v6, v4, Lcom/ctc/wstx/sr/StreamScanner;->mDocXmlVersion:I

    invoke-virtual {p1, p2, v0, v5, v6}, Lcom/ctc/wstx/ent/EntityDecl;->expand(Lcom/ctc/wstx/io/WstxInputSource;Ljavax/xml/stream/XMLResolver;Lcom/ctc/wstx/api/ReaderConfig;I)Lcom/ctc/wstx/io/WstxInputSource;

    move-result-object v2
    :try_end_59
    .catch Ljava/io/FileNotFoundException; {:try_start_4f .. :try_end_59} :catch_5d
    .catch Ljava/io/IOException; {:try_start_4f .. :try_end_59} :catch_5a

    goto :goto_76

    :catch_5a
    move-exception v0

    move-object p1, v0

    goto :goto_60

    :catch_5d
    move-exception v0

    move-object p1, v0

    goto :goto_65

    :goto_60
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->constructFromIOE(Ljava/io/IOException;)Lcom/ctc/wstx/exc/WstxException;

    move-result-object p1

    throw p1

    :goto_65
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "(was {0}) {1}"

    invoke-virtual {p0, v0, p2, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_76
    invoke-virtual {p0, v2, v3, v1}, Lcom/ctc/wstx/sr/StreamScanner;->initInputSource(Lcom/ctc/wstx/io/WstxInputSource;ZLjava/lang/String;)V

    return-void
.end method

.method private expandUnresolvedEntity(Ljava/lang/String;)Lcom/ctc/wstx/ent/EntityDecl;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->getUndeclaredEntityResolver()Ljavax/xml/stream/XMLResolver;

    move-result-object v5

    const/4 v0, 0x0

    if-eqz v5, :cond_58

    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/io/WstxInputSource;->isOrIsExpandedFrom(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwRecursionError(Ljava/lang/String;)V

    :cond_14
    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {v1, p0}, Lcom/ctc/wstx/io/WstxInputSource;->saveContext(Lcom/ctc/wstx/io/WstxInputData;)V

    iget v2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocXmlVersion:I

    if-nez v2, :cond_22

    const/16 v2, 0x100

    const/16 v7, 0x100

    goto :goto_23

    :cond_22
    move v7, v2

    :goto_23
    :try_start_23
    iget-object v6, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-static/range {v1 .. v7}, Lcom/ctc/wstx/io/DefaultInputResolver;->resolveEntityUsing(Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/XMLResolver;Lcom/ctc/wstx/api/ReaderConfig;I)Lcom/ctc/wstx/io/WstxInputSource;

    move-result-object p1

    iget-boolean v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgTreatCharRefsAsEntities:Z

    if-eqz v1, :cond_4c

    new-instance v2, Lcom/ctc/wstx/ent/IntEntity;

    invoke-static {}, Lcom/ctc/wstx/io/WstxInputLocation;->getEmptyLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v3

    invoke-virtual {p1}, Lcom/ctc/wstx/io/WstxInputSource;->getEntityId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/ctc/wstx/io/WstxInputSource;->getSource()Ljava/net/URL;

    move-result-object v5

    const/4 p1, 0x0

    new-array v6, p1, [C

    invoke-static {}, Lcom/ctc/wstx/io/WstxInputLocation;->getEmptyLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v7

    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/ent/IntEntity;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/net/URL;[CLjavax/xml/stream/Location;)V
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_48} :catch_49

    return-object v2

    :catch_49
    move-exception v0

    move-object p1, v0

    goto :goto_53

    :cond_4c
    if-eqz p1, :cond_59

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v1, v2}, Lcom/ctc/wstx/sr/StreamScanner;->initInputSource(Lcom/ctc/wstx/io/WstxInputSource;ZLjava/lang/String;)V

    return-object v0

    :goto_53
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->constructFromIOE(Ljava/io/IOException;)Lcom/ctc/wstx/exc/WstxException;

    move-result-object p1

    throw p1

    :cond_58
    move-object v2, p1

    :cond_59
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->handleUndeclaredEntity(Ljava/lang/String;)V

    return-object v0
.end method

.method private reportIllegalChar(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "Illegal character entity: expansion character (code 0x{0})"

    invoke-virtual {p0, v1, p1, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method private reportInvalidSurrogatePair(II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "Invalid surrogate pair: first surrogate character (code 0x{0}), second surrogate character (code 0x{1})"

    invoke-virtual {p0, v0, p1, p2}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method private reportNoSurrogatePair(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "Cannot find surrogate pair: high surrogate character (code 0x{0})"

    invoke-virtual {p0, v1, p1, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method private reportUnicodeOverflow()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const v0, 0x10ffff

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "Illegal character entity: value higher than max allowed (0x{0})"

    invoke-virtual {p0, v2, v0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method private resolveCharEnt(Ljava/lang/StringBuilder;Z)I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string v0, " in entity reference"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v1

    if-eqz p1, :cond_b

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_b
    const/16 v2, 0x78

    const v3, 0x10ffff

    const/16 v4, 0x39

    const/16 v5, 0x3b

    const/16 v6, 0x30

    const/4 v7, 0x0

    if-ne v1, v2, :cond_62

    :cond_19
    :goto_19
    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v1, v2, :cond_28

    iget-object v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v8, v1, 0x1

    iput v8, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v1, v2, v1

    goto :goto_2c

    :cond_28
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v1

    :goto_2c
    if-ne v1, v5, :cond_30

    goto/16 :goto_94

    :cond_30
    if-eqz p1, :cond_35

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_35
    shl-int/lit8 v2, v7, 0x4

    if-gt v1, v4, :cond_40

    if-lt v1, v6, :cond_40

    add-int/lit8 v1, v1, -0x30

    :goto_3d
    add-int/2addr v1, v2

    move v7, v1

    goto :goto_5c

    :cond_40
    const/16 v7, 0x61

    if-lt v1, v7, :cond_4b

    const/16 v7, 0x66

    if-gt v1, v7, :cond_4b

    add-int/lit8 v1, v1, -0x57

    goto :goto_3d

    :cond_4b
    const/16 v7, 0x41

    if-lt v1, v7, :cond_56

    const/16 v7, 0x46

    if-gt v1, v7, :cond_56

    add-int/lit8 v1, v1, -0x37

    goto :goto_3d

    :cond_56
    const-string v7, "; expected a hex digit (0-9a-fA-F)."

    invoke-virtual {p0, v1, v7}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    move v7, v2

    :goto_5c
    if-le v7, v3, :cond_19

    invoke-direct {p0}, Lcom/ctc/wstx/sr/StreamScanner;->reportUnicodeOverflow()V

    goto :goto_19

    :cond_62
    :goto_62
    if-eq v1, v5, :cond_94

    if-gt v1, v4, :cond_74

    if-lt v1, v6, :cond_74

    mul-int/lit8 v7, v7, 0xa

    add-int/lit8 v1, v1, -0x30

    add-int/2addr v1, v7

    if-le v1, v3, :cond_72

    invoke-direct {p0}, Lcom/ctc/wstx/sr/StreamScanner;->reportUnicodeOverflow()V

    :cond_72
    move v7, v1

    goto :goto_79

    :cond_74
    const-string v2, "; expected a decimal number."

    invoke-virtual {p0, v1, v2}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :goto_79
    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v1, v2, :cond_88

    iget-object v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v8, v1, 0x1

    iput v8, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v1, v2, v1

    goto :goto_8c

    :cond_88
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v1

    :goto_8c
    if-eqz p1, :cond_62

    if-eq v1, v5, :cond_62

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_62

    :cond_94
    :goto_94
    if-eqz p2, :cond_99

    invoke-direct {p0, v7}, Lcom/ctc/wstx/sr/StreamScanner;->validateChar(I)V

    :cond_99
    return v7
.end method

.method private throwNsColonException(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string v0, "Illegal name \"{0}\" (PI target, entity/notation name): can not contain a colon (XML Namespaces 1.0#6)"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method private throwRecursionError(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string v0, "Illegal entity expansion: entity \"{0}\" expands itself recursively."

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method private final validateChar(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const v0, 0xd800

    if-lt p1, v0, :cond_24

    const v0, 0xe000

    if-ge p1, v0, :cond_d

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->reportIllegalChar(I)V

    :cond_d
    const v0, 0xffff

    if-le p1, v0, :cond_1b

    const v0, 0x10ffff

    if-le p1, v0, :cond_46

    invoke-direct {p0}, Lcom/ctc/wstx/sr/StreamScanner;->reportUnicodeOverflow()V

    return-void

    :cond_1b
    const v0, 0xfffe

    if-lt p1, v0, :cond_46

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->reportIllegalChar(I)V

    return-void

    :cond_24
    const/16 v0, 0x20

    if-ge p1, v0, :cond_46

    if-nez p1, :cond_2f

    const-string v0, "Invalid character reference: null character not allowed in XML content."

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_2f
    iget-boolean v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mXml11:Z

    if-nez v0, :cond_46

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mAllowXml11EscapedCharsInXml10:Z

    if-nez v0, :cond_46

    const/16 v0, 0x9

    if-eq p1, v0, :cond_46

    const/16 v0, 0xa

    if-eq p1, v0, :cond_46

    const/16 v0, 0xd

    if-eq p1, v0, :cond_46

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->reportIllegalChar(I)V

    :cond_46
    return-void
.end method


# virtual methods
.method public _reportProblem(Ljavax/xml/stream/XMLReporter;Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/Location;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-nez p4, :cond_6

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getLastCharLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object p4

    :cond_6
    new-instance v0, Lorg/codehaus/stax2/validation/XMLValidationProblem;

    const/4 v1, 0x2

    invoke-direct {v0, p4, p3, v1, p2}, Lorg/codehaus/stax2/validation/XMLValidationProblem;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;ILjava/lang/String;)V

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/StreamScanner;->_reportProblem(Ljavax/xml/stream/XMLReporter;Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void
.end method

.method public _reportProblem(Ljavax/xml/stream/XMLReporter;Lorg/codehaus/stax2/validation/XMLValidationProblem;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p1, :cond_2f

    invoke-virtual {p2}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    if-nez v0, :cond_f

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getLastCharLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->setLocation(Ljavax/xml/stream/Location;)V

    :cond_f
    invoke-virtual {p2}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->getType()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1a

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->WT_VALIDATION:Ljava/lang/String;

    invoke-virtual {p2, v1}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->setType(Ljava/lang/String;)V

    :cond_1a
    instance-of v1, p1, Lorg/codehaus/stax2/XMLReporter2;

    if-eqz v1, :cond_24

    check-cast p1, Lorg/codehaus/stax2/XMLReporter2;

    invoke-interface {p1, p2}, Lorg/codehaus/stax2/XMLReporter2;->report(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void

    :cond_24
    invoke-virtual {p2}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v1, v2, p2, v0}, Ljavax/xml/stream/XMLReporter;->report(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljavax/xml/stream/Location;)V

    :cond_2f
    return-void
.end method

.method public closeAllInput(Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    :goto_2
    if-eqz p1, :cond_a

    :try_start_4
    invoke-virtual {v0}, Lcom/ctc/wstx/io/WstxInputSource;->closeCompletely()V

    goto :goto_d

    :catch_8
    move-exception p1

    goto :goto_1f

    :cond_a
    invoke-virtual {v0}, Lcom/ctc/wstx/io/WstxInputSource;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_d} :catch_8

    :goto_d
    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mRootInput:Lcom/ctc/wstx/io/WstxInputSource;

    if-ne v0, v1, :cond_12

    return-void

    :cond_12
    invoke-virtual {v0}, Lcom/ctc/wstx/io/WstxInputSource;->getParent()Lcom/ctc/wstx/io/WstxInputSource;

    move-result-object v1

    if-nez v1, :cond_1b

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwNullParent(Lcom/ctc/wstx/io/WstxInputSource;)V

    :cond_1b
    iput-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    move-object v0, v1

    goto :goto_2

    :goto_1f
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->constructFromIOE(Ljava/io/IOException;)Lcom/ctc/wstx/exc/WstxException;

    move-result-object p1

    throw p1
.end method

.method public constructFromIOE(Ljava/io/IOException;)Lcom/ctc/wstx/exc/WstxException;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    return-object v0
.end method

.method public constructLimitViolation(Ljava/lang/String;J)Ljavax/xml/stream/XMLStreamException;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Ljavax/xml/stream/XMLStreamException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " limit ("

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ") exceeded"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public constructNullCharException()Lcom/ctc/wstx/exc/WstxException;
    .registers 5

    new-instance v0, Lcom/ctc/wstx/exc/WstxUnexpectedCharException;

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getLastCharLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "Illegal character (NULL, unicode 0) encountered: not valid in any content"

    invoke-direct {v0, v3, v1, v2}, Lcom/ctc/wstx/exc/WstxUnexpectedCharException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;C)V

    return-object v0
.end method

.method public constructWfcException(Ljava/lang/String;)Lcom/ctc/wstx/exc/WstxException;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/exc/WstxParsingException;

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getLastCharLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/ctc/wstx/exc/WstxParsingException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    return-object v0
.end method

.method public ensureInput(I)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v0, v1

    if-lt v0, p1, :cond_9

    const/4 p1, 0x1

    return p1

    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/io/WstxInputSource;->readMore(Lcom/ctc/wstx/io/WstxInputData;I)Z

    move-result p1
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_f} :catch_10

    return p1

    :catch_10
    move-exception p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->constructFromIOE(Ljava/io/IOException;)Lcom/ctc/wstx/exc/WstxException;

    move-result-object p1

    throw p1
.end method

.method public final expandBy50Pct([C)[C
    .registers 5

    array-length v0, p1

    shr-int/lit8 v1, v0, 0x1

    add-int/2addr v1, v0

    new-array v1, v1, [C

    const/4 v2, 0x0

    invoke-static {p1, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

.method public expandEntity(Ljava/lang/String;ZLjava/lang/Object;)Lcom/ctc/wstx/ent/EntityDecl;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrName:Ljava/lang/String;

    invoke-virtual {p0, p1, p3}, Lcom/ctc/wstx/sr/StreamScanner;->findEntity(Ljava/lang/String;Ljava/lang/Object;)Lcom/ctc/wstx/ent/EntityDecl;

    move-result-object p3

    if-nez p3, :cond_14

    iget-boolean p2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgReplaceEntities:Z

    if-eqz p2, :cond_12

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->expandUnresolvedEntity(Ljava/lang/String;)Lcom/ctc/wstx/ent/EntityDecl;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrEntity:Lcom/ctc/wstx/ent/EntityDecl;

    :cond_12
    const/4 p1, 0x0

    return-object p1

    :cond_14
    iget-boolean p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgReplaceEntities:Z

    if-nez p1, :cond_22

    iget-boolean p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgTreatCharRefsAsEntities:Z

    if-eqz p1, :cond_22

    instance-of p1, p0, Lcom/ctc/wstx/dtd/MinimalDTDReader;

    if-eqz p1, :cond_21

    goto :goto_22

    :cond_21
    return-object p3

    :cond_22
    :goto_22
    invoke-direct {p0, p3, p2}, Lcom/ctc/wstx/sr/StreamScanner;->expandEntity(Lcom/ctc/wstx/ent/EntityDecl;Z)V

    return-object p3
.end method

.method public abstract findEntity(Ljava/lang/String;Ljava/lang/Object;)Lcom/ctc/wstx/ent/EntityDecl;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public fullyResolveEntity(Z)I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string v0, " in entity reference"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    const/16 v1, 0x23

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_30

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "#"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1, v2}, Lcom/ctc/wstx/sr/StreamScanner;->resolveCharEnt(Ljava/lang/StringBuilder;Z)I

    move-result v0

    iget-boolean v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgTreatCharRefsAsEntities:Z

    if-eqz v1, :cond_2f

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    new-array v1, v1, [C

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {p1, v3, v2, v1, v3}, Ljava/lang/StringBuilder;->getChars(II[CI)V

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->getIntEntity(I[C)Lcom/ctc/wstx/ent/EntityDecl;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrEntity:Lcom/ctc/wstx/ent/EntityDecl;

    return v3

    :cond_2f
    return v0

    :cond_30
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->parseEntityName(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v4, 0x61

    if-ne v1, v4, :cond_52

    const-string v1, "amp"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_47

    const/16 v1, 0x26

    goto :goto_8b

    :cond_47
    const-string v1, "apos"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8a

    const/16 v1, 0x27

    goto :goto_8b

    :cond_52
    const/16 v4, 0x67

    const/16 v5, 0x74

    const/4 v6, 0x2

    if-ne v1, v4, :cond_68

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v1, v6, :cond_8a

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v5, :cond_8a

    const/16 v1, 0x3e

    goto :goto_8b

    :cond_68
    const/16 v4, 0x6c

    if-ne v1, v4, :cond_7b

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v1, v6, :cond_8a

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v5, :cond_8a

    const/16 v1, 0x3c

    goto :goto_8b

    :cond_7b
    const/16 v2, 0x71

    if-ne v1, v2, :cond_8a

    const-string v1, "quot"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8a

    const/16 v1, 0x22

    goto :goto_8b

    :cond_8a
    const/4 v1, 0x0

    :goto_8b
    if-eqz v1, :cond_a6

    iget-boolean p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgTreatCharRefsAsEntities:Z

    if-eqz p1, :cond_a5

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    new-array p1, p1, [C

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v3, v2, p1, v3}, Ljava/lang/String;->getChars(II[CI)V

    invoke-virtual {p0, v1, p1}, Lcom/ctc/wstx/sr/StreamScanner;->getIntEntity(I[C)Lcom/ctc/wstx/ent/EntityDecl;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrEntity:Lcom/ctc/wstx/ent/EntityDecl;

    return v3

    :cond_a5
    return v1

    :cond_a6
    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/ctc/wstx/sr/StreamScanner;->expandEntity(Ljava/lang/String;ZLjava/lang/Object;)Lcom/ctc/wstx/ent/EntityDecl;

    move-result-object p1

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgTreatCharRefsAsEntities:Z

    if-eqz v0, :cond_b1

    iput-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrEntity:Lcom/ctc/wstx/ent/EntityDecl;

    :cond_b1
    return v3
.end method

.method public getConfig()Lcom/ctc/wstx/api/ReaderConfig;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    return-object v0
.end method

.method public final getCurrentInput()Lcom/ctc/wstx/io/WstxInputSource;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    return-object v0
.end method

.method public getCurrentLocation()Lorg/codehaus/stax2/XMLStreamLocation2;
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    iget-wide v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    int-to-long v4, v3

    add-long/2addr v1, v4

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    sub-int/2addr v3, v5

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v0, v1, v2, v4, v3}, Lcom/ctc/wstx/io/WstxInputSource;->getLocation(JII)Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v0

    return-object v0
.end method

.method public getIntEntity(I[C)Lcom/ctc/wstx/ent/EntityDecl;
    .registers 7

    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p2}, Ljava/lang/String;-><init>([C)V

    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCachedEntities:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/ent/IntEntity;

    if-nez v1, :cond_4a

    const v1, 0xffff

    if-gt p1, v1, :cond_1a

    int-to-char p1, p1

    invoke-static {p1}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object p1

    goto :goto_3b

    :cond_1a
    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const/high16 v2, 0x10000

    sub-int/2addr p1, v2

    shr-int/lit8 v2, p1, 0xa

    const v3, 0xd800

    add-int/2addr v2, v3

    int-to-char v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit16 p1, p1, 0x3ff

    const v2, 0xdc00

    add-int/2addr p1, v2

    int-to-char p1, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_3b
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p2}, Ljava/lang/String;-><init>([C)V

    invoke-static {v1, p1}, Lcom/ctc/wstx/ent/IntEntity;->create(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/ent/IntEntity;

    move-result-object p1

    iget-object p2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCachedEntities:Ljava/util/Map;

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    :cond_4a
    return-object v1
.end method

.method public getLastCharLocation()Lcom/ctc/wstx/io/WstxInputLocation;
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    iget-wide v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    int-to-long v4, v3

    add-long/2addr v1, v4

    const-wide/16 v4, 0x1

    sub-long/2addr v1, v4

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    sub-int/2addr v3, v5

    invoke-virtual {v0, v1, v2, v4, v3}, Lcom/ctc/wstx/io/WstxInputSource;->getLocation(JII)Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v0

    return-object v0
.end method

.method public abstract getLocation()Ljavax/xml/stream/Location;
.end method

.method public final getNameBuffer(I)[C
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNameBuffer:[C

    if-nez v0, :cond_12

    const/16 v0, 0x30

    if-le p1, v0, :cond_b

    add-int/lit8 p1, p1, 0x10

    goto :goto_d

    :cond_b
    const/16 p1, 0x40

    :goto_d
    new-array p1, p1, [C

    iput-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNameBuffer:[C

    return-object p1

    :cond_12
    array-length v1, v0

    if-lt p1, v1, :cond_22

    array-length v0, v0

    shr-int/lit8 v1, v0, 0x1

    add-int/2addr v0, v1

    if-lt p1, v0, :cond_1d

    add-int/lit8 v0, p1, 0x10

    :cond_1d
    new-array p1, v0, [C

    iput-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNameBuffer:[C

    return-object p1

    :cond_22
    return-object v0
.end method

.method public final getNext()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v0, v1, :cond_e

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->loadMore()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, -0x1

    return v0

    :cond_e
    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v0, v1

    return v0
.end method

.method public final getNextAfterWS()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    const/4 v2, -0x1

    if-lt v0, v1, :cond_e

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->loadMore()Z

    move-result v0

    if-nez v0, :cond_e

    return v2

    :cond_e
    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v0, v1

    :goto_18
    const/16 v1, 0x20

    if-gt v0, v1, :cond_4a

    const/16 v3, 0xa

    if-eq v0, v3, :cond_2f

    const/16 v3, 0xd

    if-ne v0, v3, :cond_25

    goto :goto_2f

    :cond_25
    if-eq v0, v1, :cond_32

    const/16 v1, 0x9

    if-eq v0, v1, :cond_32

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_32

    :cond_2f
    :goto_2f
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    :cond_32
    :goto_32
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v0, v1, :cond_3f

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->loadMore()Z

    move-result v0

    if-nez v0, :cond_3f

    return v2

    :cond_3f
    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v0, v1

    goto :goto_18

    :cond_4a
    return v0
.end method

.method public final getNextChar(Ljava/lang/String;)C
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v0, v1, :cond_9

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->loadMore(Ljava/lang/String;)Z

    :cond_9
    iget-object p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char p1, p1, v0

    return p1
.end method

.method public final getNextCharAfterWS(Ljava/lang/String;)C
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v0, v1, :cond_9

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->loadMore(Ljava/lang/String;)Z

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v0, v1

    :goto_13
    const/16 v1, 0x20

    if-gt v0, v1, :cond_41

    const/16 v2, 0xa

    if-eq v0, v2, :cond_2a

    const/16 v2, 0xd

    if-ne v0, v2, :cond_20

    goto :goto_2a

    :cond_20
    if-eq v0, v1, :cond_2d

    const/16 v1, 0x9

    if-eq v0, v1, :cond_2d

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_2d

    :cond_2a
    :goto_2a
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    :cond_2d
    :goto_2d
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v0, v1, :cond_36

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->loadMore(Ljava/lang/String;)Z

    :cond_36
    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v0, v1

    goto :goto_13

    :cond_41
    return v0
.end method

.method public final getNextCharFromCurrent(Ljava/lang/String;)C
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v0, v1, :cond_9

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->loadMoreFromCurrent(Ljava/lang/String;)Z

    :cond_9
    iget-object p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char p1, p1, v0

    return p1
.end method

.method public final getNextInCurrAfterWS(Ljava/lang/String;)C
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextInCurrAfterWS(Ljava/lang/String;C)C

    move-result p1

    return p1
.end method

.method public final getNextInCurrAfterWS(Ljava/lang/String;C)C
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :goto_0
    const/16 v0, 0x20

    if-gt p2, v0, :cond_2e

    const/16 v1, 0xa

    if-eq p2, v1, :cond_17

    const/16 v1, 0xd

    if-ne p2, v1, :cond_d

    goto :goto_17

    :cond_d
    if-eq p2, v0, :cond_1a

    const/16 v0, 0x9

    if-eq p2, v0, :cond_1a

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(I)V

    goto :goto_1a

    :cond_17
    :goto_17
    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    :cond_1a
    :goto_1a
    iget p2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt p2, v0, :cond_23

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->loadMoreFromCurrent(Ljava/lang/String;)Z

    :cond_23
    iget-object p2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char p2, p2, v0

    goto :goto_0

    :cond_2e
    return p2
.end method

.method public getSource()Ljava/net/URL;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {v0}, Lcom/ctc/wstx/io/WstxInputSource;->getSource()Ljava/net/URL;

    move-result-object v0

    return-object v0
.end method

.method public getStartLocation()Lorg/codehaus/stax2/XMLStreamLocation2;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    iget-wide v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputTotal:J

    iget v3, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputRow:I

    iget v4, p0, Lcom/ctc/wstx/sr/StreamScanner;->mTokenInputCol:I

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/ctc/wstx/io/WstxInputSource;->getLocation(JII)Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v0

    return-object v0
.end method

.method public getSystemId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {v0}, Lcom/ctc/wstx/io/WstxInputSource;->getSystemId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public abstract handleIncompleteEntityProblem(Lcom/ctc/wstx/io/WstxInputSource;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract handleUndeclaredEntity(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public initInputSource(Lcom/ctc/wstx/io/WstxInputSource;ZLjava/lang/String;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 p3, 0x0

    iput p3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iput p3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iget v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrDepth:I

    iput v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInputTopDepth:I

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {v0}, Lcom/ctc/wstx/io/WstxInputSource;->getEntityDepth()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iget-object v2, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v2}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxEntityDepth()I

    move-result v2

    int-to-long v5, v2

    int-to-long v7, v0

    const-string v4, "Maximum entity expansion depth"

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Lcom/ctc/wstx/sr/StreamScanner;->verifyLimit(Ljava/lang/String;JJ)V

    iput-object p1, v3, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    iget v2, v3, Lcom/ctc/wstx/sr/StreamScanner;->mCurrDepth:I

    invoke-virtual {p1, p0, v2, v0}, Lcom/ctc/wstx/io/WstxInputSource;->initInputLocation(Lcom/ctc/wstx/io/WstxInputData;II)V

    if-eqz p2, :cond_2b

    iput-boolean v1, v3, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    return-void

    :cond_2b
    iput-boolean p3, v3, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    return-void
.end method

.method public final inputInBuffer()I
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public loadMore()Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    :goto_2
    iget-wide v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    int-to-long v3, v3

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v1}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxCharacters()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    const-string v3, "Maximum document characters"

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/ctc/wstx/sr/StreamScanner;->verifyLimit(Ljava/lang/String;JJ)V

    iget v1, v2, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    iget v3, v2, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    sub-int/2addr v1, v3

    iput v1, v2, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    :try_start_1f
    invoke-virtual {v0, p0}, Lcom/ctc/wstx/io/WstxInputSource;->readInto(Lcom/ctc/wstx/io/WstxInputData;)I

    move-result v1

    const/4 v3, 0x1

    if-lez v1, :cond_27

    return v3

    :cond_27
    invoke-virtual {v0}, Lcom/ctc/wstx/io/WstxInputSource;->close()V
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_2a} :catch_63

    iget-object v1, v2, Lcom/ctc/wstx/sr/StreamScanner;->mRootInput:Lcom/ctc/wstx/io/WstxInputSource;

    if-ne v0, v1, :cond_30

    const/4 v0, 0x0

    return v0

    :cond_30
    invoke-virtual {v0}, Lcom/ctc/wstx/io/WstxInputSource;->getParent()Lcom/ctc/wstx/io/WstxInputSource;

    move-result-object v1

    if-nez v1, :cond_39

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwNullParent(Lcom/ctc/wstx/io/WstxInputSource;)V

    :cond_39
    iget v4, v2, Lcom/ctc/wstx/sr/StreamScanner;->mCurrDepth:I

    invoke-virtual {v0}, Lcom/ctc/wstx/io/WstxInputSource;->getScopeId()I

    move-result v5

    if-eq v4, v5, :cond_44

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->handleIncompleteEntityProblem(Lcom/ctc/wstx/io/WstxInputSource;)V

    :cond_44
    iput-object v1, v2, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {v1, p0}, Lcom/ctc/wstx/io/WstxInputSource;->restoreContext(Lcom/ctc/wstx/io/WstxInputData;)V

    invoke-virtual {v1}, Lcom/ctc/wstx/io/WstxInputSource;->getScopeId()I

    move-result v0

    iput v0, v2, Lcom/ctc/wstx/sr/StreamScanner;->mInputTopDepth:I

    iget-boolean v0, v2, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    if-nez v0, :cond_5a

    invoke-virtual {v1}, Lcom/ctc/wstx/io/WstxInputSource;->fromInternalEntity()Z

    move-result v0

    xor-int/2addr v0, v3

    iput-boolean v0, v2, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    :cond_5a
    iget v0, v2, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v4, v2, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v4, :cond_61

    return v3

    :cond_61
    move-object v0, v1

    goto :goto_2

    :catch_63
    move-exception v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->constructFromIOE(Ljava/io/IOException;)Lcom/ctc/wstx/exc/WstxException;

    move-result-object v0

    throw v0
.end method

.method public final loadMore(Ljava/lang/String;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->loadMore()Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedEOF(Ljava/lang/String;)V

    :cond_9
    const/4 p1, 0x1

    return p1
.end method

.method public loadMoreFromCurrent()Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-wide v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    int-to-long v3, v2

    add-long/2addr v0, v3

    iput-wide v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->getMaxCharacters()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    const-string v2, "Maximum document characters"

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/ctc/wstx/sr/StreamScanner;->verifyLimit(Ljava/lang/String;JJ)V

    :try_start_1b
    iget-object v0, v1, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/io/WstxInputSource;->readInto(Lcom/ctc/wstx/io/WstxInputData;)I

    move-result v0
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_21} :catch_27

    if-lez v0, :cond_25

    const/4 v0, 0x1

    return v0

    :cond_25
    const/4 v0, 0x0

    return v0

    :catch_27
    move-exception v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->constructFromIOE(Ljava/io/IOException;)Lcom/ctc/wstx/exc/WstxException;

    move-result-object v0

    throw v0
.end method

.method public final loadMoreFromCurrent(Ljava/lang/String;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->loadMoreFromCurrent()Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedEOB(Ljava/lang/String;)V

    :cond_9
    const/4 p1, 0x1

    return p1
.end method

.method public final markLF()V
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    return-void
.end method

.method public final markLF(I)V
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    iput p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    return-void
.end method

.method public final parseEntityName(C)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->parseFullName(C)Ljava/lang/String;

    move-result-object p1

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v0, v1, :cond_16

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->loadMoreFromCurrent()Z

    move-result v0

    if-nez v0, :cond_16

    const-string v0, "Missing semicolon after reference for entity \"{0}\""

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_16
    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v0, v1

    const/16 v1, 0x3b

    if-eq v0, v1, :cond_3a

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "; expected a semi-colon after the reference for entity \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_3a
    return-object p1
.end method

.method public parseFNameForError()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    :goto_7
    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v1, v2, :cond_16

    iget-object v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v1, v2, v1

    goto :goto_1e

    :cond_16
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getNext()I

    move-result v1

    if-gez v1, :cond_1d

    goto :goto_2e

    :cond_1d
    int-to-char v1, v1

    :goto_1e
    const/16 v2, 0x3a

    if-eq v1, v2, :cond_33

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(C)Z

    move-result v2

    if-nez v2, :cond_33

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    :goto_2e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_33
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_7
.end method

.method public parseFullName()Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v0, v1, :cond_9

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->loadMoreFromCurrent()Z

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->parseFullName(C)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public parseFullName(C)Ljava/lang/String;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(C)Z

    move-result v0

    const/16 v1, 0x3a

    if-nez v0, :cond_24

    if-ne p1, v1, :cond_16

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgNsEnabled:Z

    if-eqz v0, :cond_24

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->parseFNameForError()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwNsColonException(Ljava/lang/String;)V

    goto :goto_24

    :cond_16
    const/16 v0, 0x20

    if-gt p1, v0, :cond_1f

    const-string v0, " (missing name?)"

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_1f
    const-string v0, " (expected a name start character)"

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_24
    :goto_24
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    add-int/lit8 v3, v0, -0x1

    :goto_2a
    if-lt v0, v2, :cond_33

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p0, v3, p1}, Lcom/ctc/wstx/sr/StreamScanner;->parseFullName2(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_33
    iget-object v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    aget-char v4, v4, v0

    if-ne v4, v1, :cond_5f

    iget-boolean v5, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgNsEnabled:Z

    if-eqz v5, :cond_76

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v6, Ljava/lang/String;

    iget-object v7, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    sub-int v8, v0, v3

    invoke-direct {v6, v7, v3, v8}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->parseFNameForError()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/ctc/wstx/sr/StreamScanner;->throwNsColonException(Ljava/lang/String;)V

    goto :goto_76

    :cond_5f
    const/16 v5, 0x2d

    if-ge v4, v5, :cond_64

    goto :goto_6a

    :cond_64
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(C)Z

    move-result v5

    if-nez v5, :cond_76

    :goto_6a
    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mSymbols:Lcom/ctc/wstx/util/SymbolTable;

    iget-object v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    sub-int/2addr v0, v3

    invoke-virtual {v1, v2, v3, v0, p1}, Lcom/ctc/wstx/util/SymbolTable;->findSymbol([CIII)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_76
    :goto_76
    mul-int/lit8 p1, p1, 0x1f

    add-int/2addr p1, v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_2a
.end method

.method public parseFullName2(II)Ljava/lang/String;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    sub-int/2addr v0, p1

    add-int/lit8 v1, v0, 0x8

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->getNameBuffer(I)[C

    move-result-object v1

    const/4 v2, 0x0

    if-lez v0, :cond_11

    iget-object v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    invoke-static {v3, p1, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_11
    array-length p1, v1

    :goto_12
    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v3, v4, :cond_1f

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->loadMoreFromCurrent()Z

    move-result v3

    if-nez v3, :cond_1f

    goto :goto_57

    :cond_1f
    iget-object v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v3, v3, v4

    const/16 v4, 0x3a

    if-ne v3, v4, :cond_4c

    iget-boolean v4, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgNsEnabled:Z

    if-eqz v4, :cond_5e

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v1, v2, v0}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->parseFNameForError()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->throwNsColonException(Ljava/lang/String;)V

    goto :goto_5e

    :cond_4c
    const/16 v4, 0x2d

    if-ge v3, v4, :cond_51

    goto :goto_57

    :cond_51
    invoke-virtual {p0, v3}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(C)Z

    move-result v4

    if-nez v4, :cond_5e

    :goto_57
    iget-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mSymbols:Lcom/ctc/wstx/util/SymbolTable;

    invoke-virtual {p1, v1, v2, v0, p2}, Lcom/ctc/wstx/util/SymbolTable;->findSymbol([CIII)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5e
    :goto_5e
    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    if-lt v0, p1, :cond_70

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->expandBy50Pct([C)[C

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNameBuffer:[C

    array-length v1, p1

    move v6, v1

    move-object v1, p1

    move p1, v6

    :cond_70
    add-int/lit8 v4, v0, 0x1

    aput-char v3, v1, v0

    mul-int/lit8 p2, p2, 0x1f

    add-int/2addr p2, v3

    move v0, v4

    goto :goto_12
.end method

.method public parseLocalName(C)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(C)Z

    move-result v0

    if-nez v0, :cond_14

    const/16 v0, 0x3a

    if-ne p1, v0, :cond_f

    const-string v0, " (missing namespace prefix?)"

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_f
    const-string v0, " (expected a name start character)"

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_14
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    add-int/lit8 v2, v0, -0x1

    iget-object v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    :goto_1c
    if-lt v0, v1, :cond_25

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p0, v2, p1}, Lcom/ctc/wstx/sr/StreamScanner;->parseLocalName2(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_25
    aget-char v4, v3, v0

    const/16 v5, 0x2d

    if-ge v4, v5, :cond_2c

    goto :goto_32

    :cond_2c
    invoke-virtual {p0, v4}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(C)Z

    move-result v5

    if-nez v5, :cond_3e

    :goto_32
    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mSymbols:Lcom/ctc/wstx/util/SymbolTable;

    iget-object v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    sub-int/2addr v0, v2

    invoke-virtual {v1, v3, v2, v0, p1}, Lcom/ctc/wstx/util/SymbolTable;->findSymbol([CIII)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3e
    mul-int/lit8 p1, p1, 0x1f

    add-int/2addr p1, v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_1c
.end method

.method public parseLocalName2(II)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    sub-int/2addr v0, p1

    add-int/lit8 v1, v0, 0x8

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->getNameBuffer(I)[C

    move-result-object v1

    const/4 v2, 0x0

    if-lez v0, :cond_11

    iget-object v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    invoke-static {v3, p1, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_11
    array-length p1, v1

    :goto_12
    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v3, v4, :cond_1f

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->loadMoreFromCurrent()Z

    move-result v3

    if-nez v3, :cond_1f

    goto :goto_30

    :cond_1f
    iget-object v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v3, v3, v4

    const/16 v4, 0x2d

    if-ge v3, v4, :cond_2a

    goto :goto_30

    :cond_2a
    invoke-virtual {p0, v3}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(C)Z

    move-result v4

    if-nez v4, :cond_37

    :goto_30
    iget-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mSymbols:Lcom/ctc/wstx/util/SymbolTable;

    invoke-virtual {p1, v1, v2, v0, p2}, Lcom/ctc/wstx/util/SymbolTable;->findSymbol([CIII)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_37
    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    if-lt v0, p1, :cond_49

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->expandBy50Pct([C)[C

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNameBuffer:[C

    array-length v1, p1

    move v5, v1

    move-object v1, p1

    move p1, v5

    :cond_49
    add-int/lit8 v4, v0, 0x1

    aput-char v3, v1, v0

    mul-int/lit8 p2, p2, 0x1f

    add-int/2addr p2, v3

    move v0, v4

    goto :goto_12
.end method

.method public final parsePublicId(CLjava/lang/String;)Ljava/lang/String;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNameBuffer(I)[C

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_8
    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v4, v5, :cond_17

    iget-object v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v6, v4, 0x1

    iput v6, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v4, v5, v4

    goto :goto_1b

    :cond_17
    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v4

    :goto_1b
    if-ne v4, p1, :cond_28

    if-nez v2, :cond_22

    const-string p1, ""

    return-object p1

    :cond_22
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0, v1, v2}, Ljava/lang/String;-><init>([CII)V

    return-object p1

    :cond_28
    const/16 v5, 0xa

    const/4 v6, 0x1

    if-ne v4, v5, :cond_32

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->markLF()V

    :cond_30
    :goto_30
    const/4 v3, 0x1

    goto :goto_8

    :cond_32
    const/16 v7, 0xd

    if-ne v4, v7, :cond_42

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->peekNext()I

    move-result v3

    if-ne v3, v5, :cond_30

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/2addr v3, v6

    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    goto :goto_30

    :cond_42
    const/16 v5, 0x20

    if-ne v4, v5, :cond_47

    goto :goto_30

    :cond_47
    const/16 v7, 0x80

    if-ge v4, v7, :cond_51

    sget-object v7, Lcom/ctc/wstx/sr/StreamScanner;->sPubidValidity:[B

    aget-byte v7, v7, v4

    if-eq v7, v6, :cond_56

    :cond_51
    const-string v6, " in public identifier"

    invoke-virtual {p0, v4, v6}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_56
    array-length v6, v0

    if-lt v2, v6, :cond_5d

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->expandBy50Pct([C)[C

    move-result-object v0

    :cond_5d
    if-eqz v3, :cond_6e

    if-lez v2, :cond_6d

    add-int/lit8 v3, v2, 0x1

    aput-char v5, v0, v2

    array-length v2, v0

    if-lt v3, v2, :cond_6c

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->expandBy50Pct([C)[C

    move-result-object v0

    :cond_6c
    move v2, v3

    :cond_6d
    const/4 v3, 0x0

    :cond_6e
    add-int/lit8 v5, v2, 0x1

    aput-char v4, v0, v2

    move v2, v5

    goto :goto_8
.end method

.method public final parseSystemId(CZLjava/lang/String;)Ljava/lang/String;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNameBuffer(I)[C

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v3, v4, :cond_16

    iget-object v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v5, v3, 0x1

    iput v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v3, v4, v3

    goto :goto_1a

    :cond_16
    invoke-virtual {p0, p3}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v3

    :goto_1a
    if-ne v3, p1, :cond_27

    if-nez v2, :cond_21

    const-string p1, ""

    return-object p1

    :cond_21
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0, v1, v2}, Ljava/lang/String;-><init>([CII)V

    return-object p1

    :cond_27
    const/16 v4, 0xa

    if-ne v3, v4, :cond_2f

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->markLF()V

    goto :goto_53

    :cond_2f
    const/16 v5, 0xd

    if-ne v3, v5, :cond_53

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->peekNext()I

    move-result v6

    if-ne v6, v4, :cond_50

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    if-nez p2, :cond_4d

    array-length v3, v0

    if-lt v2, v3, :cond_48

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->expandBy50Pct([C)[C

    move-result-object v0

    :cond_48
    add-int/lit8 v3, v2, 0x1

    aput-char v5, v0, v2

    move v2, v3

    :cond_4d
    :goto_4d
    const/16 v3, 0xa

    goto :goto_53

    :cond_50
    if-eqz p2, :cond_53

    goto :goto_4d

    :cond_53
    :goto_53
    array-length v4, v0

    if-lt v2, v4, :cond_5a

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->expandBy50Pct([C)[C

    move-result-object v0

    :cond_5a
    add-int/lit8 v4, v2, 0x1

    aput-char v3, v0, v2

    move v2, v4

    goto :goto_7
.end method

.method public final parseUntil(Lcom/ctc/wstx/util/TextBuffer;CZLjava/lang/String;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v0, v1, :cond_9

    invoke-virtual {p0, p4}, Lcom/ctc/wstx/sr/StreamScanner;->loadMore(Ljava/lang/String;)Z

    :cond_9
    :goto_9
    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    :goto_f
    move v3, v2

    :goto_10
    if-ge v2, v1, :cond_75

    add-int/lit8 v4, v2, 0x1

    aget-char v5, v0, v2

    if-ne v5, p2, :cond_24

    sub-int p2, v4, v3

    add-int/lit8 p2, p2, -0x1

    if-lez p2, :cond_21

    invoke-virtual {p1, v0, v3, p2}, Lcom/ctc/wstx/util/TextBuffer;->append([CII)V

    :cond_21
    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    return-void

    :cond_24
    const/16 v6, 0xa

    if-ne v5, v6, :cond_2e

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->markLF()V

    goto :goto_41

    :cond_2e
    const/16 v7, 0xd

    if-ne v5, v7, :cond_41

    if-nez p3, :cond_43

    if-ge v4, v1, :cond_43

    aget-char v5, v0, v4

    if-ne v5, v6, :cond_3c

    add-int/lit8 v4, v2, 0x2

    :cond_3c
    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->markLF()V

    :cond_41
    :goto_41
    move v2, v4

    goto :goto_10

    :cond_43
    sub-int v2, v4, v3

    add-int/lit8 v2, v2, -0x1

    if-lez v2, :cond_4c

    invoke-virtual {p1, v0, v3, v2}, Lcom/ctc/wstx/util/TextBuffer;->append([CII)V

    :cond_4c
    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p0, p4}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v2

    if-eq v2, v6, :cond_63

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    if-eqz p3, :cond_5d

    goto :goto_5f

    :cond_5d
    const/16 v6, 0xd

    :goto_5f
    invoke-virtual {p1, v6}, Lcom/ctc/wstx/util/TextBuffer;->append(C)V

    goto :goto_6f

    :cond_63
    if-eqz p3, :cond_69

    invoke-virtual {p1, v6}, Lcom/ctc/wstx/util/TextBuffer;->append(C)V

    goto :goto_6f

    :cond_69
    invoke-virtual {p1, v7}, Lcom/ctc/wstx/util/TextBuffer;->append(C)V

    invoke-virtual {p1, v6}, Lcom/ctc/wstx/util/TextBuffer;->append(C)V

    :goto_6f
    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->markLF()V

    goto :goto_f

    :cond_75
    sub-int/2addr v2, v3

    if-lez v2, :cond_7b

    invoke-virtual {p1, v0, v3, v2}, Lcom/ctc/wstx/util/TextBuffer;->append([CII)V

    :cond_7b
    invoke-virtual {p0, p4}, Lcom/ctc/wstx/sr/StreamScanner;->loadMore(Ljava/lang/String;)Z

    goto :goto_9
.end method

.method public final peekNext()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-lt v0, v1, :cond_e

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->loadMoreFromCurrent()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, -0x1

    return v0

    :cond_e
    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v0, v1

    return v0
.end method

.method public final pushback()V
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    return-void
.end method

.method public reportProblem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->getXMLReporter()Ljavax/xml/stream/XMLReporter;

    move-result-object v0

    if-eqz v0, :cond_19

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p3, v1, v2

    const/4 p3, 0x1

    aput-object p4, v1, p3

    invoke-static {p2, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/ctc/wstx/sr/StreamScanner;->_reportProblem(Ljavax/xml/stream/XMLReporter;Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/Location;)V

    :cond_19
    return-void
.end method

.method public reportProblem(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->getXMLReporter()Ljavax/xml/stream/XMLReporter;

    move-result-object v0

    if-eqz v0, :cond_1c

    if-nez p4, :cond_c

    if-eqz p5, :cond_19

    :cond_c
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p4, v1, v2

    const/4 p4, 0x1

    aput-object p5, v1, p4

    invoke-static {p3, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    :cond_19
    invoke-virtual {p0, v0, p2, p3, p1}, Lcom/ctc/wstx/sr/StreamScanner;->_reportProblem(Ljavax/xml/stream/XMLReporter;Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/Location;)V

    :cond_1c
    return-void
.end method

.method public reportValidationProblem(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lorg/codehaus/stax2/validation/XMLValidationProblem;

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getLastCharLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v1

    const/4 v2, 0x2

    invoke-direct {v0, v1, p1, v2}, Lorg/codehaus/stax2/validation/XMLValidationProblem;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;I)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->reportValidationProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void
.end method

.method public reportValidationProblem(Ljava/lang/String;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lorg/codehaus/stax2/validation/XMLValidationProblem;

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getLastCharLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v1

    invoke-direct {v0, v1, p1, p2}, Lorg/codehaus/stax2/validation/XMLValidationProblem;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;I)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->reportValidationProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void
.end method

.method public reportValidationProblem(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x1

    aput-object p3, v0, p2

    invoke-static {p1, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->reportValidationProblem(Ljava/lang/String;)V

    return-void
.end method

.method public reportValidationProblem(Ljavax/xml/stream/Location;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lorg/codehaus/stax2/validation/XMLValidationProblem;

    invoke-direct {v0, p1, p2}, Lorg/codehaus/stax2/validation/XMLValidationProblem;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->reportValidationProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void
.end method

.method public reportValidationProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p1}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->getSeverity()I

    move-result v0

    const/4 v1, 0x2

    if-gt v0, v1, :cond_1f

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->getXMLReporter()Ljavax/xml/stream/XMLReporter;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->_reportProblem(Ljavax/xml/stream/XMLReporter;Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void

    :cond_13
    invoke-virtual {p1}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->getSeverity()I

    move-result v0

    if-ge v0, v1, :cond_1a

    return-void

    :cond_1a
    invoke-static {p1}, Lcom/ctc/wstx/exc/WstxValidationException;->create(Lorg/codehaus/stax2/validation/XMLValidationProblem;)Lcom/ctc/wstx/exc/WstxValidationException;

    move-result-object p1

    throw p1

    :cond_1f
    invoke-static {p1}, Lcom/ctc/wstx/exc/WstxValidationException;->create(Lorg/codehaus/stax2/validation/XMLValidationProblem;)Lcom/ctc/wstx/exc/WstxValidationException;

    move-result-object p1

    throw p1
.end method

.method public resolveCharOnlyEntity(Z)I
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v0, v1

    const/4 v2, 0x3

    const/4 v3, 0x1

    const/4 v4, 0x6

    if-ge v0, v4, :cond_25

    sub-int/2addr v1, v3

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/StreamScanner;->ensureInput(I)Z

    move-result v0

    if-nez v0, :cond_1f

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->inputInBuffer()I

    move-result v0

    if-ge v0, v2, :cond_20

    const-string v1, " in entity reference"

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedEOF(Ljava/lang/String;)V

    goto :goto_20

    :cond_1f
    const/4 v0, 0x6

    :cond_20
    :goto_20
    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/2addr v1, v3

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    :cond_25
    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v5, v1, v4

    const/16 v6, 0x23

    if-ne v5, v6, :cond_38

    add-int/2addr v4, v3

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/4 p1, 0x0

    invoke-direct {p0, p1, v3}, Lcom/ctc/wstx/sr/StreamScanner;->resolveCharEnt(Ljava/lang/StringBuilder;Z)I

    move-result p1

    return p1

    :cond_38
    if-eqz p1, :cond_d4

    const/16 p1, 0x61

    const/16 v3, 0x6f

    const/4 v6, 0x5

    const/16 v7, 0x3b

    if-ne v5, p1, :cond_80

    add-int/lit8 p1, v4, 0x1

    aget-char p1, v1, p1

    const/16 v2, 0x6d

    const/16 v5, 0x70

    if-ne p1, v2, :cond_62

    const/4 p1, 0x4

    if-lt v0, p1, :cond_d4

    add-int/lit8 v0, v4, 0x2

    aget-char v0, v1, v0

    if-ne v0, v5, :cond_d4

    add-int/lit8 v0, v4, 0x3

    aget-char v0, v1, v0

    if-ne v0, v7, :cond_d4

    add-int/2addr v4, p1

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/16 p1, 0x26

    return p1

    :cond_62
    if-ne p1, v5, :cond_d4

    if-lt v0, v6, :cond_d4

    add-int/lit8 p1, v4, 0x2

    aget-char p1, v1, p1

    if-ne p1, v3, :cond_d4

    add-int/lit8 p1, v4, 0x3

    aget-char p1, v1, p1

    const/16 v0, 0x73

    if-ne p1, v0, :cond_d4

    add-int/lit8 p1, v4, 0x4

    aget-char p1, v1, p1

    if-ne p1, v7, :cond_d4

    add-int/2addr v4, v6

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/16 p1, 0x27

    return p1

    :cond_80
    const/16 p1, 0x6c

    const/16 v8, 0x74

    if-ne v5, p1, :cond_98

    add-int/lit8 p1, v4, 0x1

    aget-char p1, v1, p1

    if-ne p1, v8, :cond_d4

    add-int/lit8 p1, v4, 0x2

    aget-char p1, v1, p1

    if-ne p1, v7, :cond_d4

    add-int/2addr v4, v2

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/16 p1, 0x3c

    return p1

    :cond_98
    const/16 p1, 0x67

    if-ne v5, p1, :cond_ae

    add-int/lit8 p1, v4, 0x1

    aget-char p1, v1, p1

    if-ne p1, v8, :cond_d4

    add-int/lit8 p1, v4, 0x2

    aget-char p1, v1, p1

    if-ne p1, v7, :cond_d4

    add-int/2addr v4, v2

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/16 p1, 0x3e

    return p1

    :cond_ae
    const/16 p1, 0x71

    if-ne v5, p1, :cond_d4

    if-lt v0, v6, :cond_d4

    add-int/lit8 p1, v4, 0x1

    aget-char p1, v1, p1

    const/16 v0, 0x75

    if-ne p1, v0, :cond_d4

    add-int/lit8 p1, v4, 0x2

    aget-char p1, v1, p1

    if-ne p1, v3, :cond_d4

    add-int/lit8 p1, v4, 0x3

    aget-char p1, v1, p1

    if-ne p1, v8, :cond_d4

    add-int/lit8 p1, v4, 0x4

    aget-char p1, v1, p1

    if-ne p1, v7, :cond_d4

    add-int/2addr v4, v6

    iput v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/16 p1, 0x22

    return p1

    :cond_d4
    const/4 p1, 0x0

    return p1
.end method

.method public resolveNonCharEntity()Lcom/ctc/wstx/ent/EntityDecl;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v0, v1

    const/4 v2, 0x6

    if-ge v0, v2, :cond_26

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->ensureInput(I)Z

    move-result v0

    if-nez v0, :cond_1f

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->inputInBuffer()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_20

    const-string v1, " in entity reference"

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedEOF(Ljava/lang/String;)V

    goto :goto_20

    :cond_1f
    const/4 v0, 0x6

    :cond_20
    :goto_20
    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    :cond_26
    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v3, v1, v2

    const/16 v4, 0x23

    const/4 v5, 0x0

    if-ne v3, v4, :cond_32

    return-object v5

    :cond_32
    const/16 v4, 0x61

    const/16 v6, 0x6f

    const/4 v7, 0x5

    const/16 v8, 0x3b

    if-ne v3, v4, :cond_6e

    add-int/lit8 v4, v2, 0x1

    aget-char v4, v1, v4

    const/16 v9, 0x6d

    const/16 v10, 0x70

    if-ne v4, v9, :cond_55

    const/4 v4, 0x4

    if-lt v0, v4, :cond_b3

    add-int/lit8 v0, v2, 0x2

    aget-char v0, v1, v0

    if-ne v0, v10, :cond_b3

    add-int/lit8 v0, v2, 0x3

    aget-char v0, v1, v0

    if-ne v0, v8, :cond_b3

    return-object v5

    :cond_55
    if-ne v4, v10, :cond_b3

    if-lt v0, v7, :cond_b3

    add-int/lit8 v0, v2, 0x2

    aget-char v0, v1, v0

    if-ne v0, v6, :cond_b3

    add-int/lit8 v0, v2, 0x3

    aget-char v0, v1, v0

    const/16 v4, 0x73

    if-ne v0, v4, :cond_b3

    add-int/lit8 v0, v2, 0x4

    aget-char v0, v1, v0

    if-ne v0, v8, :cond_b3

    return-object v5

    :cond_6e
    const/16 v4, 0x6c

    const/16 v9, 0x74

    if-ne v3, v4, :cond_81

    add-int/lit8 v0, v2, 0x1

    aget-char v0, v1, v0

    if-ne v0, v9, :cond_b3

    add-int/lit8 v0, v2, 0x2

    aget-char v0, v1, v0

    if-ne v0, v8, :cond_b3

    return-object v5

    :cond_81
    const/16 v4, 0x67

    if-ne v3, v4, :cond_92

    add-int/lit8 v0, v2, 0x1

    aget-char v0, v1, v0

    if-ne v0, v9, :cond_b3

    add-int/lit8 v0, v2, 0x2

    aget-char v0, v1, v0

    if-ne v0, v8, :cond_b3

    return-object v5

    :cond_92
    const/16 v4, 0x71

    if-ne v3, v4, :cond_b3

    if-lt v0, v7, :cond_b3

    add-int/lit8 v0, v2, 0x1

    aget-char v0, v1, v0

    const/16 v4, 0x75

    if-ne v0, v4, :cond_b3

    add-int/lit8 v0, v2, 0x2

    aget-char v0, v1, v0

    if-ne v0, v6, :cond_b3

    add-int/lit8 v0, v2, 0x3

    aget-char v0, v1, v0

    if-ne v0, v9, :cond_b3

    add-int/lit8 v0, v2, 0x4

    aget-char v0, v1, v0

    if-ne v0, v8, :cond_b3

    return-object v5

    :cond_b3
    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/sr/StreamScanner;->parseEntityName(C)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCurrName:Ljava/lang/String;

    invoke-virtual {p0, v0, v5}, Lcom/ctc/wstx/sr/StreamScanner;->findEntity(Ljava/lang/String;Ljava/lang/Object;)Lcom/ctc/wstx/ent/EntityDecl;

    move-result-object v0

    return-object v0
.end method

.method public resolveSimpleEntity(Z)I
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v2, v1, 0x1

    aget-char v3, v0, v1

    iget-object v4, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v4}, Lcom/ctc/wstx/api/ReaderConfig;->allowsSurrogatePairEntities()Z

    move-result v4

    const/16 v5, 0x26

    const/4 v6, 0x0

    const/16 v7, 0x3b

    const/16 v8, 0x23

    if-ne v3, v8, :cond_8e

    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/4 v1, 0x0

    invoke-direct {p0, v1, v6}, Lcom/ctc/wstx/sr/StreamScanner;->resolveCharEnt(Ljava/lang/StringBuilder;Z)I

    move-result v2

    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v9, v3, -0x1

    aget-char v9, v0, v9

    const v10, 0xd800

    if-eqz v4, :cond_61

    if-lt v2, v10, :cond_61

    const v11, 0xdbff

    if-gt v2, v11, :cond_61

    if-ne v9, v7, :cond_68

    add-int/lit8 v11, v3, 0x1

    if-ge v11, p1, :cond_68

    aget-char v9, v0, v3

    if-ne v9, v5, :cond_63

    add-int/lit8 v5, v3, 0x2

    if-ge v5, p1, :cond_63

    aget-char v9, v0, v11

    if-ne v9, v8, :cond_5d

    add-int/lit8 v3, v3, 0x3

    if-ge v3, p1, :cond_5d

    :try_start_48
    iput v5, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    invoke-direct {p0, v1, v6}, Lcom/ctc/wstx/sr/StreamScanner;->resolveCharEnt(Ljava/lang/StringBuilder;Z)I

    move-result p1
    :try_end_4e
    .catch Lcom/ctc/wstx/exc/WstxUnexpectedCharException; {:try_start_48 .. :try_end_4e} :catch_57

    :try_start_4e
    iget v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I
    :try_end_50
    .catch Lcom/ctc/wstx/exc/WstxUnexpectedCharException; {:try_start_4e .. :try_end_50} :catch_55

    add-int/lit8 v1, v3, -0x1

    :try_start_52
    aget-char v9, v0, v1
    :try_end_54
    .catch Lcom/ctc/wstx/exc/WstxUnexpectedCharException; {:try_start_52 .. :try_end_54} :catch_59

    goto :goto_6c

    :catch_55
    move v3, v5

    goto :goto_59

    :catch_57
    move v3, v5

    const/4 p1, 0x0

    :catch_59
    :goto_59
    invoke-direct {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->reportNoSurrogatePair(I)V

    goto :goto_6c

    :cond_5d
    invoke-direct {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->reportNoSurrogatePair(I)V

    move v3, v5

    :cond_61
    :goto_61
    const/4 p1, 0x0

    goto :goto_6c

    :cond_63
    invoke-direct {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->reportNoSurrogatePair(I)V

    move v3, v11

    goto :goto_61

    :cond_68
    invoke-direct {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->reportNoSurrogatePair(I)V

    goto :goto_61

    :goto_6c
    if-ne v9, v7, :cond_129

    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    if-eqz v4, :cond_8a

    if-lez p1, :cond_8a

    const v0, 0xdc00

    if-lt p1, v0, :cond_7e

    const v1, 0xdfff

    if-le p1, v1, :cond_81

    :cond_7e
    invoke-direct {p0, v2, p1}, Lcom/ctc/wstx/sr/StreamScanner;->reportInvalidSurrogatePair(II)V

    :cond_81
    sub-int/2addr v2, v10

    mul-int/lit16 v2, v2, 0x400

    const/high16 v1, 0x10000

    add-int/2addr v2, v1

    sub-int/2addr p1, v0

    add-int/2addr v2, p1

    goto :goto_8d

    :cond_8a
    invoke-direct {p0, v2}, Lcom/ctc/wstx/sr/StreamScanner;->validateChar(I)V

    :goto_8d
    return v2

    :cond_8e
    if-eqz p1, :cond_129

    const/16 p1, 0x61

    const/16 v4, 0x6f

    if-ne v3, p1, :cond_d4

    add-int/lit8 p1, v1, 0x2

    aget-char v2, v0, v2

    const/16 v3, 0x6d

    const/16 v8, 0x70

    if-ne v2, v3, :cond_b3

    add-int/lit8 v2, v1, 0x3

    aget-char p1, v0, p1

    if-ne p1, v8, :cond_129

    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v2, p1, :cond_129

    add-int/lit8 v1, v1, 0x4

    aget-char p1, v0, v2

    if-ne p1, v7, :cond_129

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    return v5

    :cond_b3
    if-ne v2, v8, :cond_129

    add-int/lit8 v2, v1, 0x3

    aget-char p1, v0, p1

    if-ne p1, v4, :cond_129

    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v2, p1, :cond_129

    add-int/lit8 v3, v1, 0x4

    aget-char v2, v0, v2

    const/16 v4, 0x73

    if-ne v2, v4, :cond_129

    if-ge v3, p1, :cond_129

    add-int/lit8 v1, v1, 0x5

    aget-char p1, v0, v3

    if-ne p1, v7, :cond_129

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/16 p1, 0x27

    return p1

    :cond_d4
    const/16 p1, 0x67

    const/16 v5, 0x74

    if-ne v3, p1, :cond_eb

    add-int/lit8 p1, v1, 0x2

    aget-char v2, v0, v2

    if-ne v2, v5, :cond_129

    add-int/lit8 v1, v1, 0x3

    aget-char p1, v0, p1

    if-ne p1, v7, :cond_129

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/16 p1, 0x3e

    return p1

    :cond_eb
    const/16 p1, 0x6c

    if-ne v3, p1, :cond_100

    add-int/lit8 p1, v1, 0x2

    aget-char v2, v0, v2

    if-ne v2, v5, :cond_129

    add-int/lit8 v1, v1, 0x3

    aget-char p1, v0, p1

    if-ne p1, v7, :cond_129

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/16 p1, 0x3c

    return p1

    :cond_100
    const/16 p1, 0x71

    if-ne v3, p1, :cond_129

    add-int/lit8 p1, v1, 0x2

    aget-char v2, v0, v2

    const/16 v3, 0x75

    if-ne v2, v3, :cond_129

    add-int/lit8 v2, v1, 0x3

    aget-char p1, v0, p1

    if-ne p1, v4, :cond_129

    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v2, p1, :cond_129

    add-int/lit8 v3, v1, 0x4

    aget-char v2, v0, v2

    if-ne v2, v5, :cond_129

    if-ge v3, p1, :cond_129

    add-int/lit8 v1, v1, 0x5

    aget-char p1, v0, v3

    if-ne p1, v7, :cond_129

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/16 p1, 0x22

    return p1

    :cond_129
    return v6
.end method

.method public final skipCRLF(C)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/16 v0, 0xd

    const/4 v1, 0x1

    if-ne p1, v0, :cond_14

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->peekNext()I

    move-result p1

    const/16 v0, 0xa

    if-ne p1, v0, :cond_14

    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/4 p1, 0x1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    :goto_15
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    return p1
.end method

.method public skipFullName(C)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/WstxInputData;->isNameStartChar(C)Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_e

    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    const/4 p1, 0x0

    return p1

    :cond_e
    :goto_e
    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge p1, v1, :cond_1d

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v2, p1, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char p1, v1, p1

    goto :goto_23

    :cond_1d
    const-string p1, "; expected an identifier"

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result p1

    :goto_23
    const/16 v1, 0x3a

    if-eq p1, v1, :cond_2e

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/WstxInputData;->isNameChar(C)Z

    move-result p1

    if-nez p1, :cond_2e

    return v0

    :cond_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_e
.end method

.method public throwFromIOE(Ljava/io/IOException;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public throwFromStrE(Ljavax/xml/stream/XMLStreamException;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    instance-of v0, p1, Lcom/ctc/wstx/exc/WstxException;

    if-eqz v0, :cond_7

    check-cast p1, Lcom/ctc/wstx/exc/WstxException;

    throw p1

    :cond_7
    new-instance v0, Lcom/ctc/wstx/exc/WstxException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public throwInvalidSpace(IZ)Lcom/ctc/wstx/exc/WstxException;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    int-to-char p1, p1

    if-nez p1, :cond_8

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->constructNullCharException()Lcom/ctc/wstx/exc/WstxException;

    move-result-object p1

    goto :goto_33

    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Illegal character ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/ctc/wstx/io/WstxInputData;->getCharDesc(C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mXml11:Z

    if-eqz v1, :cond_29

    const-string v1, " [note: in XML 1.1, it could be included via entity expansion]"

    invoke-static {v0, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_29
    new-instance v1, Lcom/ctc/wstx/exc/WstxUnexpectedCharException;

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getLastCharLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v2

    invoke-direct {v1, v0, v2, p1}, Lcom/ctc/wstx/exc/WstxUnexpectedCharException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;C)V

    move-object p1, v1

    :goto_33
    if-eqz p2, :cond_36

    return-object p1

    :cond_36
    throw p1
.end method

.method public throwInvalidSpace(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwInvalidSpace(IZ)Lcom/ctc/wstx/exc/WstxException;

    return-void
.end method

.method public throwLazyError(Ljava/lang/Exception;)V
    .registers 3

    instance-of v0, p1, Ljavax/xml/stream/XMLStreamException;

    if-eqz v0, :cond_a

    move-object v0, p1

    check-cast v0, Ljavax/xml/stream/XMLStreamException;

    invoke-static {v0}, Lcom/ctc/wstx/exc/WstxLazyException;->throwLazily(Ljavax/xml/stream/XMLStreamException;)V

    :cond_a
    invoke-static {p1}, Lcom/ctc/wstx/util/ExceptionUtil;->throwRuntimeException(Ljava/lang/Throwable;)V

    return-void
.end method

.method public throwNullChar()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->constructNullCharException()Lcom/ctc/wstx/exc/WstxException;

    move-result-object v0

    throw v0
.end method

.method public throwNullParent(Lcom/ctc/wstx/io/WstxInputSource;)V
    .registers 3

    new-instance p1, Ljava/lang/IllegalStateException;

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_INTERNAL:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public throwParseError(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-nez p2, :cond_5

    if-nez p3, :cond_5

    goto :goto_12

    :cond_5
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x1

    aput-object p3, v0, p2

    invoke-static {p1, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_12
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->constructWfcException(Ljava/lang/String;)Lcom/ctc/wstx/exc/WstxException;

    move-result-object p1

    throw p1
.end method

.method public throwUnexpectedChar(ILjava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    int-to-char p1, p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected character "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/ctc/wstx/io/WstxInputData;->getCharDesc(C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lcom/ctc/wstx/exc/WstxUnexpectedCharException;

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getLastCharLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v1

    invoke-direct {v0, p2, v1, p1}, Lcom/ctc/wstx/exc/WstxUnexpectedCharException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;C)V

    throw v0
.end method

.method public throwUnexpectedEOB(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/exc/WstxEOFException;

    if-nez p1, :cond_6

    const-string p1, ""

    :cond_6
    const-string v1, "Unexpected end of input block"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getLastCharLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/ctc/wstx/exc/WstxEOFException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    throw v0
.end method

.method public throwUnexpectedEOF(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/exc/WstxEOFException;

    if-nez p1, :cond_6

    const-string p1, ""

    :cond_6
    const-string v1, "Unexpected EOF"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getLastCharLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/ctc/wstx/exc/WstxEOFException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    throw v0
.end method

.method public throwWfcException(Ljava/lang/String;Z)Lcom/ctc/wstx/exc/WstxException;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->constructWfcException(Ljava/lang/String;)Lcom/ctc/wstx/exc/WstxException;

    move-result-object p1

    if-eqz p2, :cond_7

    return-object p1

    :cond_7
    throw p1
.end method

.method public tokenTypeDesc(I)Ljava/lang/String;
    .registers 2

    invoke-static {p1}, Lcom/ctc/wstx/cfg/ErrorConsts;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public verifyLimit(Ljava/lang/String;JJ)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    cmp-long v0, p4, p2

    if-gtz v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/sr/StreamScanner;->constructLimitViolation(Ljava/lang/String;J)Ljavax/xml/stream/XMLStreamException;

    move-result-object p1

    throw p1
.end method
