###### Class com.ctc.wstx.dtd.MinimalDTDReader (com.ctc.wstx.dtd.MinimalDTDReader)
.class public Lcom/ctc/wstx/dtd/MinimalDTDReader;
.super Lcom/ctc/wstx/sr/StreamScanner;


# instance fields
.field final mIsExternal:Z


# direct methods
.method private constructor <init>(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;-><init>(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Z)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Z)V
    .registers 5

    invoke-virtual {p2}, Lcom/ctc/wstx/api/ReaderConfig;->getDtdResolver()Ljavax/xml/stream/XMLResolver;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/ctc/wstx/sr/StreamScanner;-><init>(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Ljavax/xml/stream/XMLResolver;)V

    iput-boolean p3, p0, Lcom/ctc/wstx/dtd/MinimalDTDReader;->mIsExternal:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mCfgReplaceEntities:Z

    return-void
.end method

.method private skipDTDName()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getErrorMsg()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->skipFullName(C)I

    return-void
.end method

.method private skipDeclaration(C)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :cond_0
    :goto_0
    const/16 v0, 0x3e

    if-eq p1, v0, :cond_30

    iget p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge p1, v0, :cond_13

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v1, p1, 0x1

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char p1, v0, p1

    goto :goto_17

    :cond_13
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result p1

    :goto_17
    const/16 v0, 0xa

    if-eq p1, v0, :cond_2c

    const/16 v0, 0xd

    if-ne p1, v0, :cond_20

    goto :goto_2c

    :cond_20
    const/16 v0, 0x27

    if-eq p1, v0, :cond_28

    const/16 v0, 0x22

    if-ne p1, v0, :cond_0

    :cond_28
    invoke-direct {p0, p1}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->skipLiteral(C)V

    goto :goto_0

    :cond_2c
    :goto_2c
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    goto :goto_0

    :cond_30
    return-void
.end method

.method public static skipInternalSubset(Lcom/ctc/wstx/io/WstxInputData;Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/dtd/MinimalDTDReader;

    invoke-direct {v0, p1, p2}, Lcom/ctc/wstx/dtd/MinimalDTDReader;-><init>(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/io/WstxInputData;->copyBufferStateFrom(Lcom/ctc/wstx/io/WstxInputData;)V

    :try_start_8
    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->skipInternalSubset()V
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_f

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/io/WstxInputData;->copyBufferStateFrom(Lcom/ctc/wstx/io/WstxInputData;)V

    return-void

    :catchall_f
    move-exception p1

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/io/WstxInputData;->copyBufferStateFrom(Lcom/ctc/wstx/io/WstxInputData;)V

    throw p1
.end method

.method private skipLiteral(C)V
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

    goto :goto_13

    :cond_f
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    :goto_13
    const/16 v1, 0xa

    if-eq v0, v1, :cond_1f

    const/16 v1, 0xd

    if-ne v0, v1, :cond_1c

    goto :goto_1f

    :cond_1c
    if-ne v0, p1, :cond_0

    return-void

    :cond_1f
    :goto_1f
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    goto :goto_0
.end method

.method private skipPE()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->skipDTDName()V

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v1, :cond_12

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v1, v0

    goto :goto_16

    :cond_12
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    :goto_16
    const/16 v1, 0x3b

    if-eq v0, v1, :cond_20

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    :cond_20
    return-void
.end method


# virtual methods
.method public dtdNextChar()C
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

    return v0

    :cond_f
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getErrorMsg()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v0

    return v0
.end method

.method public dtdNextFromCurr()C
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

    return v0

    :cond_f
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getErrorMsg()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharFromCurrent(Ljava/lang/String;)C

    move-result v0

    return v0
.end method

.method public findEntity(Ljava/lang/String;)Lcom/ctc/wstx/ent/EntityDecl;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public findEntity(Ljava/lang/String;Ljava/lang/Object;)Lcom/ctc/wstx/ent/EntityDecl;
    .registers 3

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->throwIllegalCall()V

    const/4 p1, 0x0

    return-object p1
.end method

.method public getErrorMsg()Ljava/lang/String;
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/MinimalDTDReader;->mIsExternal:Z

    if-eqz v0, :cond_7

    const-string v0, " in external DTD subset"

    return-object v0

    :cond_7
    const-string v0, " in internal DTD subset"

    return-object v0
.end method

.method public final getLocation()Ljavax/xml/stream/Location;
    .registers 2

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getStartLocation()Lorg/codehaus/stax2/XMLStreamLocation2;

    move-result-object v0

    return-object v0
.end method

.method public getNextSkippingPEs()C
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
    invoke-direct {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->skipPE()V

    goto :goto_0
.end method

.method public handleExpandedSurrogate(CC)C
    .registers 3

    return p1
.end method

.method public handleIncompleteEntityProblem(Lcom/ctc/wstx/io/WstxInputSource;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    return-void
.end method

.method public handleUndeclaredEntity(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    return-void
.end method

.method public skipComment()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->skipCommentContent()V

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v1, :cond_12

    iget-object v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v1, v0

    goto :goto_16

    :cond_12
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    :goto_16
    const/16 v1, 0x3e

    if-eq v0, v1, :cond_1f

    const-string v0, "String \'--\' not allowed in comment (missing \'>\'?)"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_1f
    return-void
.end method

.method public skipCommentContent()V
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

    goto :goto_13

    :cond_f
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    :goto_13
    const/16 v1, 0x2d

    if-ne v0, v1, :cond_2d

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v2, :cond_26

    iget-object v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v2, v0

    goto :goto_2a

    :cond_26
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    :goto_2a
    if-ne v0, v1, :cond_2d

    return-void

    :cond_2d
    const/16 v1, 0xa

    if-eq v0, v1, :cond_35

    const/16 v1, 0xd

    if-ne v0, v1, :cond_0

    :cond_35
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    goto :goto_0
.end method

.method public skipInternalSubset()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :goto_0
    invoke-virtual {p0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextAfterWS()I

    move-result v0

    if-gez v0, :cond_b

    const-string v1, " in internal DTD subset"

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedEOF(Ljava/lang/String;)V

    :cond_b
    const/16 v1, 0x25

    if-ne v0, v1, :cond_13

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->skipPE()V

    goto :goto_0

    :cond_13
    const/16 v1, 0x3c

    if-ne v0, v1, :cond_4f

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getNextSkippingPEs()C

    move-result v0

    const/16 v1, 0x3f

    if-ne v0, v1, :cond_23

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->skipPI()V

    goto :goto_0

    :cond_23
    const/16 v1, 0x21

    if-ne v0, v1, :cond_48

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->getNextSkippingPEs()C

    move-result v0

    const/16 v1, 0x5b

    if-ne v0, v1, :cond_30

    goto :goto_0

    :cond_30
    const/16 v1, 0x2d

    if-ne v0, v1, :cond_38

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->skipComment()V

    goto :goto_0

    :cond_38
    const/16 v1, 0x41

    if-lt v0, v1, :cond_44

    const/16 v1, 0x5a

    if-gt v0, v1, :cond_44

    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->skipDeclaration(C)V

    goto :goto_0

    :cond_44
    invoke-direct {p0, v0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->skipDeclaration(C)V

    goto :goto_0

    :cond_48
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    goto :goto_0

    :cond_4f
    const/16 v1, 0x5d

    if-ne v0, v1, :cond_5f

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mRootInput:Lcom/ctc/wstx/io/WstxInputSource;

    if-eq v0, v1, :cond_5e

    const-string v0, "Encountered int. subset end marker \']]>\' in an expanded entity; has to be at main level."

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    :cond_5e
    return-void

    :cond_5f
    const-string v1, " in internal DTD subset; expected a \'<\' to start a directive, or \"]>\" to end internal subset."

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    goto :goto_0
.end method

.method public skipPI()V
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

    goto :goto_13

    :cond_f
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    :goto_13
    const/16 v1, 0x3f

    if-ne v0, v1, :cond_31

    :cond_17
    iget v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-ge v0, v2, :cond_26

    iget-object v2, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    aget-char v0, v2, v0

    goto :goto_2a

    :cond_26
    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/MinimalDTDReader;->dtdNextFromCurr()C

    move-result v0

    :goto_2a
    if-eq v0, v1, :cond_17

    const/16 v1, 0x3e

    if-ne v0, v1, :cond_31

    return-void

    :cond_31
    const/16 v1, 0xa

    if-eq v0, v1, :cond_39

    const/16 v1, 0xd

    if-ne v0, v1, :cond_0

    :cond_39
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->skipCRLF(C)Z

    goto :goto_0
.end method

.method public throwIllegalCall()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Error;
        }
    .end annotation

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Internal error: this method should never be called"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
