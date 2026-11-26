###### Class com.ctc.wstx.sr.ValidatingStreamReader (com.ctc.wstx.sr.ValidatingStreamReader)
.class public Lcom/ctc/wstx/sr/ValidatingStreamReader;
.super Lcom/ctc/wstx/sr/TypedStreamReader;


# static fields
.field static final STAX_PROP_ENTITIES:Ljava/lang/String; = "javax.xml.stream.entities"

.field static final STAX_PROP_NOTATIONS:Ljava/lang/String; = "javax.xml.stream.notations"


# instance fields
.field mAutoDtdValidator:Lorg/codehaus/stax2/validation/XMLValidator;

.field mDTD:Lorg/codehaus/stax2/validation/DTDValidationSchema;

.field mDtdValidatorSet:Z

.field protected mVldProbHandler:Lorg/codehaus/stax2/validation/ValidationProblemHandler;


# direct methods
.method private constructor <init>(Lcom/ctc/wstx/io/InputBootstrapper;Lcom/ctc/wstx/io/BranchingReaderSource;Lcom/ctc/wstx/sr/ReaderCreator;Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/sr/InputElementStack;Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct/range {p0 .. p6}, Lcom/ctc/wstx/sr/TypedStreamReader;-><init>(Lcom/ctc/wstx/io/InputBootstrapper;Lcom/ctc/wstx/io/BranchingReaderSource;Lcom/ctc/wstx/sr/ReaderCreator;Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/sr/InputElementStack;Z)V

    move-object p1, p0

    const/4 p2, 0x0

    iput-object p2, p1, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mDTD:Lorg/codehaus/stax2/validation/DTDValidationSchema;

    iput-object p2, p1, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mAutoDtdValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    const/4 p3, 0x0

    iput-boolean p3, p1, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mDtdValidatorSet:Z

    iput-object p2, p1, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mVldProbHandler:Lorg/codehaus/stax2/validation/ValidationProblemHandler;

    return-void
.end method

.method public static createValidatingStreamReader(Lcom/ctc/wstx/io/BranchingReaderSource;Lcom/ctc/wstx/sr/ReaderCreator;Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/InputBootstrapper;Z)Lcom/ctc/wstx/sr/ValidatingStreamReader;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/sr/ValidatingStreamReader;

    invoke-static {p2}, Lcom/ctc/wstx/sr/BasicStreamReader;->createElementStack(Lcom/ctc/wstx/api/ReaderConfig;)Lcom/ctc/wstx/sr/InputElementStack;

    move-result-object v5

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v1, p3

    move v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/ctc/wstx/sr/ValidatingStreamReader;-><init>(Lcom/ctc/wstx/io/InputBootstrapper;Lcom/ctc/wstx/io/BranchingReaderSource;Lcom/ctc/wstx/sr/ReaderCreator;Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/sr/InputElementStack;Z)V

    return-object v0
.end method

.method private findCachedSubset(Lcom/ctc/wstx/dtd/DTDId;Lcom/ctc/wstx/dtd/DTDSubset;)Lcom/ctc/wstx/dtd/DTDSubset;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mOwner:Lcom/ctc/wstx/sr/ReaderCreator;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/sr/ReaderCreator;->findCachedDTD(Lcom/ctc/wstx/dtd/DTDId;)Lcom/ctc/wstx/dtd/DTDSubset;

    move-result-object p1

    if-eqz p1, :cond_11

    if-eqz p2, :cond_10

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/dtd/DTDSubset;->isReusableWith(Lcom/ctc/wstx/dtd/DTDSubset;)Z

    move-result p2

    if-eqz p2, :cond_11

    :cond_10
    return-object p1

    :cond_11
    const/4 p1, 0x0

    return-object p1
.end method

.method private findDtdExtSubset(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/dtd/DTDSubset;)Lcom/ctc/wstx/dtd/DTDSubset;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/high16 v0, 0x10000

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->hasConfigFlags(I)Z

    move-result v1

    :try_start_6
    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/sr/ValidatingStreamReader;->constructDtdId(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/dtd/DTDId;

    move-result-object v2
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_a} :catch_71

    if-eqz v1, :cond_13

    invoke-direct {p0, v2, p3}, Lcom/ctc/wstx/sr/ValidatingStreamReader;->findCachedSubset(Lcom/ctc/wstx/dtd/DTDId;Lcom/ctc/wstx/dtd/DTDSubset;)Lcom/ctc/wstx/dtd/DTDSubset;

    move-result-object v0

    if-eqz v0, :cond_13

    return-object v0

    :cond_13
    const/4 v3, 0x0

    if-nez p2, :cond_1d

    const-string v0, "Can not resolve DTD with public id \"{0}\"; missing system identifier"

    iget-object v4, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDtdPublicId:Ljava/lang/String;

    invoke-virtual {p0, v0, v4, v3}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_1d
    :try_start_1d
    iget v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocXmlVersion:I

    if-nez v0, :cond_26

    const/16 v0, 0x100

    const/16 v11, 0x100

    goto :goto_27

    :cond_26
    move v11, v0

    :goto_27
    iget-object v4, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->getDtdResolver()Ljavax/xml/stream/XMLResolver;

    move-result-object v9

    iget-object v10, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v7, p1

    move-object v8, p2

    invoke-static/range {v4 .. v11}, Lcom/ctc/wstx/io/DefaultInputResolver;->resolveEntity(Lcom/ctc/wstx/io/WstxInputSource;Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/XMLResolver;Lcom/ctc/wstx/api/ReaderConfig;I)Lcom/ctc/wstx/io/WstxInputSource;

    move-result-object v3
    :try_end_39
    .catch Ljava/io/FileNotFoundException; {:try_start_1d .. :try_end_39} :catch_3d
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_39} :catch_3a

    goto :goto_55

    :catch_3a
    move-exception v0

    move-object p1, v0

    goto :goto_40

    :catch_3d
    move-exception v0

    move-object p1, v0

    goto :goto_44

    :goto_40
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwFromIOE(Ljava/io/IOException;)V

    goto :goto_55

    :goto_44
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "(was {0}) {1}"

    invoke-virtual {p0, v0, p2, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_55
    iget-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    const/16 p2, 0x20

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sr/BasicStreamReader;->hasConfigFlags(I)Z

    move-result p2

    iget v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocXmlVersion:I

    invoke-static {v3, p1, p3, p2, v0}, Lcom/ctc/wstx/dtd/FullDTDReader;->readExternalSubset(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/dtd/DTDSubset;ZI)Lcom/ctc/wstx/dtd/DTDSubset;

    move-result-object p1

    if-eqz v1, :cond_70

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDSubset;->isCachable()Z

    move-result p2

    if-eqz p2, :cond_70

    iget-object p2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mOwner:Lcom/ctc/wstx/sr/ReaderCreator;

    invoke-interface {p2, v2, p1}, Lcom/ctc/wstx/sr/ReaderCreator;->addCachedDTD(Lcom/ctc/wstx/dtd/DTDId;Lcom/ctc/wstx/dtd/DTDSubset;)V

    :cond_70
    return-object p1

    :catch_71
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->constructFromIOE(Ljava/io/IOException;)Lcom/ctc/wstx/exc/WstxException;

    move-result-object p1

    throw p1
.end method

.method private resolveExtSubsetPath(Ljava/lang/String;)Ljava/net/URI;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Lcom/ctc/wstx/io/WstxInputSource;->getSource()Ljava/net/URL;

    move-result-object v0

    :goto_a
    if-nez v0, :cond_11

    invoke-static {p1}, Lcom/ctc/wstx/util/URLUtil;->uriFromSystemId(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p1

    return-object p1

    :cond_11
    invoke-static {p1, v0}, Lcom/ctc/wstx/util/URLUtil;->urlFromSystemId(Ljava/lang/String;Ljava/net/URL;)Ljava/net/URL;

    move-result-object p1

    :try_start_15
    new-instance v0, Ljava/net/URI;

    invoke-virtual {p1}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V
    :try_end_1e
    .catch Ljava/net/URISyntaxException; {:try_start_15 .. :try_end_1e} :catch_1f

    return-object v0

    :catch_1f
    move-exception v0

    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to construct URI for external subset, URL = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/URISyntaxException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public constructDtdId(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/dtd/DTDId;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mConfigFlags:I

    const v1, 0x280021

    and-int/2addr v0, v1

    const/4 v1, 0x0

    if-eqz p2, :cond_15

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_10

    goto :goto_15

    :cond_10
    invoke-direct {p0, p2}, Lcom/ctc/wstx/sr/ValidatingStreamReader;->resolveExtSubsetPath(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p2

    goto :goto_16

    :cond_15
    :goto_15
    move-object p2, v1

    :goto_16
    iget v2, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mConfigFlags:I

    const/high16 v3, 0x20000

    and-int/2addr v2, v3

    if-eqz v2, :cond_2c

    if-eqz p1, :cond_2c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2c

    iget-boolean v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mXml11:Z

    invoke-static {p1, p2, v0, v1}, Lcom/ctc/wstx/dtd/DTDId;->construct(Ljava/lang/String;Ljava/net/URI;IZ)Lcom/ctc/wstx/dtd/DTDId;

    move-result-object p1

    return-object p1

    :cond_2c
    if-nez p2, :cond_2f

    return-object v1

    :cond_2f
    iget-boolean p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mXml11:Z

    invoke-static {p2, v0, p1}, Lcom/ctc/wstx/dtd/DTDId;->constructFromSystemId(Ljava/net/URI;IZ)Lcom/ctc/wstx/dtd/DTDId;

    move-result-object p1

    return-object p1
.end method

.method public constructDtdId(Ljava/net/URI;)Lcom/ctc/wstx/dtd/DTDId;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mConfigFlags:I

    const v1, 0x80021

    and-int/2addr v0, v1

    iget-boolean v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mXml11:Z

    invoke-static {p1, v0, v1}, Lcom/ctc/wstx/dtd/DTDId;->constructFromSystemId(Ljava/net/URI;IZ)Lcom/ctc/wstx/dtd/DTDId;

    move-result-object p1

    return-object p1
.end method

.method public finishDTD(Z)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->hasConfigFlags(I)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-super {p0, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->finishDTD(Z)V

    return-void

    :cond_c
    const-string v0, " in DOCTYPE declaration"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/StreamScanner;->getNextChar(Ljava/lang/String;)C

    move-result v0

    const/16 v1, 0x5b

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_5b

    if-eqz p1, :cond_27

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    check-cast v0, Lcom/ctc/wstx/io/BranchingReaderSource;

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mTextBuffer:Lcom/ctc/wstx/util/TextBuffer;

    iget v4, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-boolean v5, p0, Lcom/ctc/wstx/sr/StreamScanner;->mNormalizeLFs:Z

    invoke-virtual {v0, v1, v4, v5}, Lcom/ctc/wstx/io/BranchingReaderSource;->startBranch(Lcom/ctc/wstx/util/TextBuffer;IZ)V

    :cond_27
    :try_start_27
    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    iget-object v1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    const/16 v4, 0x20

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/sr/BasicStreamReader;->hasConfigFlags(I)Z

    move-result v4

    iget v5, p0, Lcom/ctc/wstx/sr/StreamScanner;->mDocXmlVersion:I

    invoke-static {p0, v0, v1, v4, v5}, Lcom/ctc/wstx/dtd/FullDTDReader;->readInternalSubset(Lcom/ctc/wstx/io/WstxInputData;Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;ZI)Lcom/ctc/wstx/dtd/DTDSubset;

    move-result-object v0
    :try_end_37
    .catchall {:try_start_27 .. :try_end_37} :catchall_4d

    if-eqz p1, :cond_43

    iget-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    check-cast p1, Lcom/ctc/wstx/io/BranchingReaderSource;

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v1, v2

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/io/BranchingReaderSource;->endBranch(I)V

    :cond_43
    const-string p1, " in internal DTD subset"

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->getNextCharAfterWS(Ljava/lang/String;)C

    move-result p1

    move-object v6, v0

    move v0, p1

    move-object p1, v6

    goto :goto_5c

    :catchall_4d
    move-exception v0

    if-eqz p1, :cond_5a

    iget-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mInput:Lcom/ctc/wstx/io/WstxInputSource;

    check-cast p1, Lcom/ctc/wstx/io/BranchingReaderSource;

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    sub-int/2addr v1, v2

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/io/BranchingReaderSource;->endBranch(I)V

    :cond_5a
    throw v0

    :cond_5b
    move-object p1, v3

    :goto_5c
    const/16 v1, 0x3e

    if-eq v0, v1, :cond_65

    const-string v1, "; expected \'>\' to finish DOCTYPE declaration."

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->throwUnexpectedChar(ILjava/lang/String;)V

    :cond_65
    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->getDTDOverride()Lorg/codehaus/stax2/validation/DTDValidationSchema;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mDTD:Lorg/codehaus/stax2/validation/DTDValidationSchema;

    if-eqz v0, :cond_70

    goto :goto_91

    :cond_70
    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDtdPublicId:Ljava/lang/String;

    if-nez v0, :cond_7b

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDtdSystemId:Ljava/lang/String;

    if-eqz v1, :cond_79

    goto :goto_7b

    :cond_79
    move-object v0, v3

    goto :goto_81

    :cond_7b
    :goto_7b
    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mDtdSystemId:Ljava/lang/String;

    invoke-direct {p0, v0, v1, p1}, Lcom/ctc/wstx/sr/ValidatingStreamReader;->findDtdExtSubset(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/dtd/DTDSubset;)Lcom/ctc/wstx/dtd/DTDSubset;

    move-result-object v0

    :goto_81
    if-nez p1, :cond_86

    iput-object v0, p0, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mDTD:Lorg/codehaus/stax2/validation/DTDValidationSchema;

    goto :goto_91

    :cond_86
    if-nez v0, :cond_8b

    iput-object p1, p0, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mDTD:Lorg/codehaus/stax2/validation/DTDValidationSchema;

    goto :goto_91

    :cond_8b
    invoke-virtual {p1, p0, v0}, Lcom/ctc/wstx/dtd/DTDSubset;->combineWithExternalSubset(Lcom/ctc/wstx/sr/InputProblemReporter;Lcom/ctc/wstx/dtd/DTDSubset;)Lcom/ctc/wstx/dtd/DTDSubset;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mDTD:Lorg/codehaus/stax2/validation/DTDValidationSchema;

    :goto_91
    iget-object p1, p0, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mDTD:Lorg/codehaus/stax2/validation/DTDValidationSchema;

    if-nez p1, :cond_98

    iput-object v3, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mGeneralEntities:Ljava/util/Map;

    return-void

    :cond_98
    instance-of v0, p1, Lcom/ctc/wstx/dtd/DTDSubset;

    if-eqz v0, :cond_a5

    check-cast p1, Lcom/ctc/wstx/dtd/DTDSubset;

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDSubset;->getGeneralEntityMap()Ljava/util/HashMap;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mGeneralEntities:Ljava/util/Map;

    goto :goto_c9

    :cond_a5
    iget-object p1, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->getXMLReporter()Ljavax/xml/stream/XMLReporter;

    move-result-object p1

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->WT_DT_DECL:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Value to set for property \'org.codehaus.stax2.propDtdOverride\' not a native Woodstox DTD implementation (but "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mDTD:Lorg/codehaus/stax2/validation/DTDValidationSchema;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "): can not access full entity or notation information"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1, v0, v1, v3}, Lcom/ctc/wstx/sr/StreamScanner;->_reportProblem(Ljavax/xml/stream/XMLReporter;Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/Location;)V

    :goto_c9
    iget-object p1, p0, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mDTD:Lorg/codehaus/stax2/validation/DTDValidationSchema;

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-interface {p1, v0}, Lorg/codehaus/stax2/validation/XMLValidationSchema;->createValidator(Lorg/codehaus/stax2/validation/ValidationContext;)Lorg/codehaus/stax2/validation/XMLValidator;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mAutoDtdValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    iput-boolean v2, p0, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mDtdValidatorSet:Z

    instance-of v0, p1, Lcom/ctc/wstx/dtd/DTDValidatorBase;

    if-eqz v0, :cond_e5

    check-cast p1, Lcom/ctc/wstx/dtd/DTDValidatorBase;

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->setAttrValueNormalization(Z)V

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->hasNsDefaults()Z

    move-result v0

    if-eqz v0, :cond_e5

    move-object v3, p1

    :cond_e5
    iget-object p1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    iget-object v0, p0, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mAutoDtdValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    invoke-virtual {p1, v0, v3}, Lcom/ctc/wstx/sr/InputElementStack;->setAutomaticDTDValidator(Lorg/codehaus/stax2/validation/XMLValidator;Lcom/ctc/wstx/sr/NsDefaultProvider;)V

    return-void
.end method

.method public getProcessedDTD()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/ValidatingStreamReader;->getProcessedDTDSchema()Lorg/codehaus/stax2/validation/DTDValidationSchema;

    move-result-object v0

    return-object v0
.end method

.method public getProcessedDTDSchema()Lorg/codehaus/stax2/validation/DTDValidationSchema;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/StreamScanner;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->getDTDOverride()Lorg/codehaus/stax2/validation/DTDValidationSchema;

    iget-object v0, p0, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mDTD:Lorg/codehaus/stax2/validation/DTDValidationSchema;

    return-object v0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    const-string v0, "javax.xml.stream.entities"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->safeEnsureFinishToken()V

    iget-object p1, p0, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mDTD:Lorg/codehaus/stax2/validation/DTDValidationSchema;

    if-eqz p1, :cond_21

    instance-of v0, p1, Lcom/ctc/wstx/dtd/DTDSubset;

    if-nez v0, :cond_15

    goto :goto_21

    :cond_15
    check-cast p1, Lcom/ctc/wstx/dtd/DTDSubset;

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDSubset;->getGeneralEntityList()Ljava/util/List;

    move-result-object p1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0

    :cond_21
    :goto_21
    return-object v1

    :cond_22
    const-string v0, "javax.xml.stream.notations"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    invoke-virtual {p0}, Lcom/ctc/wstx/sr/BasicStreamReader;->safeEnsureFinishToken()V

    iget-object p1, p0, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mDTD:Lorg/codehaus/stax2/validation/DTDValidationSchema;

    if-eqz p1, :cond_42

    instance-of v0, p1, Lcom/ctc/wstx/dtd/DTDSubset;

    if-nez v0, :cond_36

    goto :goto_42

    :cond_36
    check-cast p1, Lcom/ctc/wstx/dtd/DTDSubset;

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDSubset;->getNotationList()Ljava/util/List;

    move-result-object p1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0

    :cond_42
    :goto_42
    return-object v1

    :cond_43
    invoke-super {p0, p1}, Lcom/ctc/wstx/sr/BasicStreamReader;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public initValidation()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sr/BasicStreamReader;->hasConfigFlags(I)Z

    move-result v0

    if-eqz v0, :cond_17

    iget-boolean v0, p0, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mDtdValidatorSet:Z

    if-nez v0, :cond_17

    sget-object v3, Lcom/ctc/wstx/cfg/ErrorConsts;->WT_DT_DECL:Ljava/lang/String;

    sget-object v4, Lcom/ctc/wstx/cfg/ErrorConsts;->W_MISSING_DTD:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/ctc/wstx/sr/StreamScanner;->reportProblem(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_17
    return-void
.end method

.method public reportInvalidContent(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mVldContent:I

    if-eqz v0, :cond_3f

    const/4 v1, 0x1

    if-eq v0, v1, :cond_32

    const/4 v1, 0x2

    if-eq v0, v1, :cond_32

    const/4 v1, 0x3

    if-eq v0, v1, :cond_22

    const/4 v1, 0x4

    if-eq v0, v1, :cond_22

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Internal error: trying to report invalid content for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->throwParseError(Ljava/lang/String;)V

    return-void

    :cond_22
    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_VLD_ANY:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v1}, Lcom/ctc/wstx/sr/InputElementStack;->getTopElementDesc()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lcom/ctc/wstx/cfg/ErrorConsts;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, v1, p1}, Lcom/ctc/wstx/sr/StreamScanner;->reportValidationProblem(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_32
    sget-object p1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_VLD_NON_MIXED:Ljava/lang/String;

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/InputElementStack;->getTopElementDesc()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/ctc/wstx/sr/StreamScanner;->reportValidationProblem(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_3f
    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_VLD_EMPTY:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v1}, Lcom/ctc/wstx/sr/InputElementStack;->getTopElementDesc()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lcom/ctc/wstx/cfg/ErrorConsts;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, v1, p1}, Lcom/ctc/wstx/sr/StreamScanner;->reportValidationProblem(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public reportValidationProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mVldProbHandler:Lorg/codehaus/stax2/validation/ValidationProblemHandler;

    if-eqz v0, :cond_8

    invoke-interface {v0, p1}, Lorg/codehaus/stax2/validation/ValidationProblemHandler;->reportProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void

    :cond_8
    invoke-super {p0, p1}, Lcom/ctc/wstx/sr/StreamScanner;->reportValidationProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void
.end method

.method public setValidationProblemHandler(Lorg/codehaus/stax2/validation/ValidationProblemHandler;)Lorg/codehaus/stax2/validation/ValidationProblemHandler;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mVldProbHandler:Lorg/codehaus/stax2/validation/ValidationProblemHandler;

    iput-object p1, p0, Lcom/ctc/wstx/sr/ValidatingStreamReader;->mVldProbHandler:Lorg/codehaus/stax2/validation/ValidationProblemHandler;

    return-object v0
.end method

.method public stopValidatingAgainst(Lorg/codehaus/stax2/validation/XMLValidationSchema;)Lorg/codehaus/stax2/validation/XMLValidator;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/InputElementStack;->stopValidatingAgainst(Lorg/codehaus/stax2/validation/XMLValidationSchema;)Lorg/codehaus/stax2/validation/XMLValidator;

    move-result-object p1

    return-object p1
.end method

.method public stopValidatingAgainst(Lorg/codehaus/stax2/validation/XMLValidator;)Lorg/codehaus/stax2/validation/XMLValidator;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/InputElementStack;->stopValidatingAgainst(Lorg/codehaus/stax2/validation/XMLValidator;)Lorg/codehaus/stax2/validation/XMLValidator;

    move-result-object p1

    return-object p1
.end method

.method public validateAgainst(Lorg/codehaus/stax2/validation/XMLValidationSchema;)Lorg/codehaus/stax2/validation/XMLValidator;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/BasicStreamReader;->mElementStack:Lcom/ctc/wstx/sr/InputElementStack;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/InputElementStack;->validateAgainst(Lorg/codehaus/stax2/validation/XMLValidationSchema;)Lorg/codehaus/stax2/validation/XMLValidator;

    move-result-object p1

    return-object p1
.end method
