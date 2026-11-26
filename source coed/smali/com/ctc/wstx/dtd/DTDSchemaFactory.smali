###### Class com.ctc.wstx.dtd.DTDSchemaFactory (com.ctc.wstx.dtd.DTDSchemaFactory)
.class public Lcom/ctc/wstx/dtd/DTDSchemaFactory;
.super Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;


# static fields
.field static final mRootSymbols:Lcom/ctc/wstx/util/SymbolTable;


# instance fields
.field protected final mReaderConfig:Lcom/ctc/wstx/api/ReaderConfig;

.field protected final mSchemaConfig:Lcom/ctc/wstx/api/ValidatorConfig;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    invoke-static {}, Lcom/ctc/wstx/util/DefaultXmlSymbolTable;->getInstance()Lcom/ctc/wstx/util/SymbolTable;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/dtd/DTDSchemaFactory;->mRootSymbols:Lcom/ctc/wstx/util/SymbolTable;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/util/SymbolTable;->setInternStrings(Z)V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const-string v0, "http://www.w3.org/XML/1998/namespace"

    invoke-direct {p0, v0}, Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/ctc/wstx/api/ReaderConfig;->createFullDefaults()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/dtd/DTDSchemaFactory;->mReaderConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-static {}, Lcom/ctc/wstx/api/ValidatorConfig;->createDefaults()Lcom/ctc/wstx/api/ValidatorConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/dtd/DTDSchemaFactory;->mSchemaConfig:Lcom/ctc/wstx/api/ValidatorConfig;

    return-void
.end method

.method private createPrivateReaderConfig()Lcom/ctc/wstx/api/ReaderConfig;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDSchemaFactory;->mReaderConfig:Lcom/ctc/wstx/api/ReaderConfig;

    sget-object v1, Lcom/ctc/wstx/dtd/DTDSchemaFactory;->mRootSymbols:Lcom/ctc/wstx/util/SymbolTable;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/SymbolTable;->makeChild()Lcom/ctc/wstx/util/SymbolTable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/api/ReaderConfig;->createNonShared(Lcom/ctc/wstx/util/SymbolTable;)Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public createSchema(Ljava/io/File;)Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/DTDSchemaFactory;->createPrivateReaderConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v2

    :try_start_4
    invoke-static {p1}, Lcom/ctc/wstx/util/URLUtil;->toURL(Ljava/io/File;)Ljava/net/URL;

    move-result-object v6

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/4 p1, 0x0

    invoke-static {p1, p1, v0}, Lcom/ctc/wstx/io/StreamBootstrapper;->getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;)Lcom/ctc/wstx/io/StreamBootstrapper;

    move-result-object v3

    invoke-virtual {v6}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v5

    const/4 v4, 0x0

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/ctc/wstx/dtd/DTDSchemaFactory;->doCreateSchema(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/InputBootstrapper;Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;)Lorg/codehaus/stax2/validation/XMLValidationSchema;

    move-result-object p1
    :try_end_1c
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_1c} :catch_1d

    return-object p1

    :catch_1d
    move-exception v0

    move-object p1, v0

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public createSchema(Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/DTDSchemaFactory;->createPrivateReaderConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v1

    invoke-static {p4}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/lang/String;)Lcom/ctc/wstx/io/SystemId;

    move-result-object p2

    invoke-static {p3, p2, p1}, Lcom/ctc/wstx/io/StreamBootstrapper;->getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;)Lcom/ctc/wstx/io/StreamBootstrapper;

    move-result-object v2

    const/4 v5, 0x0

    move-object v0, p0

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/dtd/DTDSchemaFactory;->doCreateSchema(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/InputBootstrapper;Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;)Lorg/codehaus/stax2/validation/XMLValidationSchema;

    move-result-object p1

    return-object p1
.end method

.method public createSchema(Ljava/io/Reader;Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/DTDSchemaFactory;->createPrivateReaderConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v1

    invoke-static {p3}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/lang/String;)Lcom/ctc/wstx/io/SystemId;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {p2, v0, p1, v2}, Lcom/ctc/wstx/io/ReaderBootstrapper;->getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;Ljava/lang/String;)Lcom/ctc/wstx/io/ReaderBootstrapper;

    move-result-object v2

    const/4 v5, 0x0

    move-object v0, p0

    move-object v3, p2

    move-object v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/dtd/DTDSchemaFactory;->doCreateSchema(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/InputBootstrapper;Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;)Lorg/codehaus/stax2/validation/XMLValidationSchema;

    move-result-object p1

    return-object p1
.end method

.method public createSchema(Ljava/net/URL;)Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/DTDSchemaFactory;->createPrivateReaderConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v2

    :try_start_4
    invoke-static {p1}, Lcom/ctc/wstx/util/URLUtil;->inputStreamFromURL(Ljava/net/URL;)Ljava/io/InputStream;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, v1, v0}, Lcom/ctc/wstx/io/StreamBootstrapper;->getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;)Lcom/ctc/wstx/io/StreamBootstrapper;

    move-result-object v3

    invoke-virtual {p1}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v5

    const/4 v4, 0x0

    move-object v1, p0

    move-object v6, p1

    invoke-virtual/range {v1 .. v6}, Lcom/ctc/wstx/dtd/DTDSchemaFactory;->doCreateSchema(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/InputBootstrapper;Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;)Lorg/codehaus/stax2/validation/XMLValidationSchema;

    move-result-object p1
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_18} :catch_19

    return-object p1

    :catch_19
    move-exception v0

    move-object p1, v0

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public doCreateSchema(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/InputBootstrapper;Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;)Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p2, p1, v0, v0}, Lcom/ctc/wstx/io/InputBootstrapper;->bootstrapInput(Lcom/ctc/wstx/api/ReaderConfig;ZI)Ljava/io/Reader;

    move-result-object v8

    invoke-virtual {p2}, Lcom/ctc/wstx/io/InputBootstrapper;->declaredXml11()Z

    move-result v0

    const/4 v9, 0x1

    if-eqz v0, :cond_13

    invoke-virtual {p1, v9}, Lcom/ctc/wstx/api/ReaderConfig;->enableXml11(Z)V

    goto :goto_13

    :catch_10
    move-exception v0

    move-object p1, v0

    goto :goto_31

    :cond_13
    :goto_13
    if-nez p5, :cond_19

    invoke-static {}, Lcom/ctc/wstx/util/URLUtil;->urlFromCurrentDir()Ljava/net/URL;

    move-result-object p5

    :cond_19
    invoke-static {p4, p5}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/lang/String;Ljava/net/URL;)Lcom/ctc/wstx/io/SystemId;

    move-result-object v6

    const/4 v3, 0x0

    const/4 v7, 0x0

    const/4 v2, 0x0

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-static/range {v1 .. v8}, Lcom/ctc/wstx/io/InputSourceFactory;->constructEntitySource(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;Lcom/ctc/wstx/io/InputBootstrapper;Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;ILjava/io/Reader;)Lcom/ctc/wstx/io/ReaderSource;

    move-result-object p1

    invoke-virtual {v4}, Lcom/ctc/wstx/io/InputBootstrapper;->getDeclaredVersion()I

    move-result p2

    const/4 p3, 0x0

    invoke-static {p1, v1, p3, v9, p2}, Lcom/ctc/wstx/dtd/FullDTDReader;->readExternalSubset(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/dtd/DTDSubset;ZI)Lcom/ctc/wstx/dtd/DTDSubset;

    move-result-object p1
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_30} :catch_10

    return-object p1

    :goto_31
    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDSchemaFactory;->mSchemaConfig:Lcom/ctc/wstx/api/ValidatorConfig;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/ValidatorConfig;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public isPropertySupported(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDSchemaFactory;->mSchemaConfig:Lcom/ctc/wstx/api/ValidatorConfig;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/ValidatorConfig;->isPropertySupported(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDSchemaFactory;->mSchemaConfig:Lcom/ctc/wstx/api/ValidatorConfig;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/api/ValidatorConfig;->setProperty(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
