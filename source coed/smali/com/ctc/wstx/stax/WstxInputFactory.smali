###### Class com.ctc.wstx.stax.WstxInputFactory (com.ctc.wstx.stax.WstxInputFactory)
.class public Lcom/ctc/wstx/stax/WstxInputFactory;
.super Lorg/codehaus/stax2/XMLInputFactory2;

# interfaces
.implements Lcom/ctc/wstx/sr/ReaderCreator;
.implements Lcom/ctc/wstx/cfg/InputConfigFlags;


# static fields
.field static final MAX_SYMBOL_TABLE_GENERATIONS:I = 0x1f4

.field static final MAX_SYMBOL_TABLE_SIZE:I = 0x2ee0

.field static final mRootSymbols:Lcom/ctc/wstx/util/SymbolTable;


# instance fields
.field protected mAllocator:Ljavax/xml/stream/util/XMLEventAllocator;

.field protected final mConfig:Lcom/ctc/wstx/api/ReaderConfig;

.field protected mDTDCache:Lcom/ctc/wstx/util/SimpleCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ctc/wstx/util/SimpleCache<",
            "Lcom/ctc/wstx/dtd/DTDId;",
            "Lcom/ctc/wstx/dtd/DTDSubset;",
            ">;"
        }
    .end annotation
.end field

.field private mSymbols:Lcom/ctc/wstx/util/SymbolTable;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    invoke-static {}, Lcom/ctc/wstx/util/DefaultXmlSymbolTable;->getInstance()Lcom/ctc/wstx/util/SymbolTable;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/stax/WstxInputFactory;->mRootSymbols:Lcom/ctc/wstx/util/SymbolTable;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/util/SymbolTable;->setInternStrings(Z)V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lorg/codehaus/stax2/XMLInputFactory2;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mAllocator:Ljavax/xml/stream/util/XMLEventAllocator;

    iput-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mDTDCache:Lcom/ctc/wstx/util/SimpleCache;

    sget-object v0, Lcom/ctc/wstx/stax/WstxInputFactory;->mRootSymbols:Lcom/ctc/wstx/util/SymbolTable;

    iput-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mSymbols:Lcom/ctc/wstx/util/SymbolTable;

    invoke-static {}, Lcom/ctc/wstx/api/ReaderConfig;->createFullDefaults()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    return-void
.end method

.method private createSR(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {v0, p2, p3}, Lcom/ctc/wstx/io/StreamBootstrapper;->getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;)Lcom/ctc/wstx/io/StreamBootstrapper;

    move-result-object v4

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/stax/WstxInputFactory;->doCreateSR(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/SystemId;Lcom/ctc/wstx/io/InputBootstrapper;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    return-object p1
.end method

.method private doCreateSR(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/SystemId;Lcom/ctc/wstx/io/InputBootstrapper;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-nez p5, :cond_6

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->willAutoCloseInput()Z

    move-result p5

    :cond_6
    move v5, p5

    const/4 p5, 0x0

    const/4 v0, 0x1

    :try_start_9
    invoke-virtual {p3, p1, v0, p5}, Lcom/ctc/wstx/io/InputBootstrapper;->bootstrapInput(Lcom/ctc/wstx/api/ReaderConfig;ZI)Ljava/io/Reader;

    move-result-object v4

    invoke-virtual {p3}, Lcom/ctc/wstx/io/InputBootstrapper;->declaredXml11()Z

    move-result p5

    if-eqz p5, :cond_1a

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/api/ReaderConfig;->enableXml11(Z)V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_16} :catch_17

    goto :goto_1a

    :catch_17
    move-exception v0

    move-object p1, v0

    goto :goto_27

    :cond_1a
    :goto_1a
    const/4 v2, 0x0

    move-object v0, p1

    move-object v3, p2

    move-object v1, p3

    invoke-static/range {v0 .. v5}, Lcom/ctc/wstx/io/InputSourceFactory;->constructDocumentSource(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/InputBootstrapper;Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;Z)Lcom/ctc/wstx/io/BranchingReaderSource;

    move-result-object p1

    invoke-static {p1, p0, v0, v1, p4}, Lcom/ctc/wstx/sr/ValidatingStreamReader;->createValidatingStreamReader(Lcom/ctc/wstx/io/BranchingReaderSource;Lcom/ctc/wstx/sr/ReaderCreator;Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/InputBootstrapper;Z)Lcom/ctc/wstx/sr/ValidatingStreamReader;

    move-result-object p1

    return-object p1

    :goto_27
    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2
.end method


# virtual methods
.method public declared-synchronized addCachedDTD(Lcom/ctc/wstx/dtd/DTDId;Lcom/ctc/wstx/dtd/DTDSubset;)V
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mDTDCache:Lcom/ctc/wstx/util/SimpleCache;

    if-nez v0, :cond_15

    new-instance v0, Lcom/ctc/wstx/util/SimpleCache;

    iget-object v1, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v1}, Lcom/ctc/wstx/api/ReaderConfig;->getDtdCacheSize()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/ctc/wstx/util/SimpleCache;-><init>(I)V

    iput-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mDTDCache:Lcom/ctc/wstx/util/SimpleCache;

    goto :goto_15

    :catchall_13
    move-exception p1

    goto :goto_1c

    :cond_15
    :goto_15
    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mDTDCache:Lcom/ctc/wstx/util/SimpleCache;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/util/SimpleCache;->add(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_13

    monitor-exit p0

    return-void

    :goto_1c
    :try_start_1c
    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_13

    throw p1
.end method

.method public addSymbol(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mSymbols:Lcom/ctc/wstx/util/SymbolTable;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mSymbols:Lcom/ctc/wstx/util/SymbolTable;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/util/SymbolTable;->findSymbol(Ljava/lang/String;)Ljava/lang/String;

    monitor-exit v0

    return-void

    :catchall_a
    move-exception p1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p1
.end method

.method public configureForConvenience()V
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->configureForConvenience()V

    return-void
.end method

.method public configureForLowMemUsage()V
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->configureForLowMemUsage()V

    return-void
.end method

.method public configureForRoundTripping()V
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->configureForRoundTripping()V

    return-void
.end method

.method public configureForSpeed()V
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->configureForSpeed()V

    return-void
.end method

.method public configureForXmlConformance()V
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->configureForXmlConformance()V

    return-void
.end method

.method public createEventAllocator()Ljavax/xml/stream/util/XMLEventAllocator;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mAllocator:Ljavax/xml/stream/util/XMLEventAllocator;

    if-eqz v0, :cond_9

    invoke-interface {v0}, Ljavax/xml/stream/util/XMLEventAllocator;->newInstance()Ljavax/xml/stream/util/XMLEventAllocator;

    move-result-object v0

    return-object v0

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->willPreserveLocation()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-static {}, Lcom/ctc/wstx/evt/DefaultEventAllocator;->getDefaultInstance()Lcom/ctc/wstx/evt/DefaultEventAllocator;

    move-result-object v0

    return-object v0

    :cond_16
    invoke-static {}, Lcom/ctc/wstx/evt/DefaultEventAllocator;->getFastInstance()Lcom/ctc/wstx/evt/DefaultEventAllocator;

    move-result-object v0

    return-object v0
.end method

.method public createFilteredReader(Ljavax/xml/stream/XMLEventReader;Ljavax/xml/stream/EventFilter;)Ljavax/xml/stream/XMLEventReader;
    .registers 4

    new-instance v0, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;

    invoke-static {p1}, Lorg/codehaus/stax2/ri/evt/Stax2EventReaderAdapter;->wrapIfNecessary(Ljavax/xml/stream/XMLEventReader;)Lorg/codehaus/stax2/XMLEventReader2;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;-><init>(Lorg/codehaus/stax2/XMLEventReader2;Ljavax/xml/stream/EventFilter;)V

    return-object v0
.end method

.method public createFilteredReader(Ljavax/xml/stream/XMLStreamReader;Ljavax/xml/stream/StreamFilter;)Ljavax/xml/stream/XMLStreamReader;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lorg/codehaus/stax2/ri/Stax2FilteredStreamReader;

    invoke-direct {v0, p1, p2}, Lorg/codehaus/stax2/ri/Stax2FilteredStreamReader;-><init>(Ljavax/xml/stream/XMLStreamReader;Ljavax/xml/stream/StreamFilter;)V

    invoke-interface {p2, v0}, Ljavax/xml/stream/StreamFilter;->accept(Ljavax/xml/stream/XMLStreamReader;)Z

    move-result p1

    if-nez p1, :cond_e

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/Stax2FilteredStreamReader;->next()I

    :cond_e
    return-object v0
.end method

.method public createPrivateConfig()Lcom/ctc/wstx/api/ReaderConfig;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    iget-object v1, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mSymbols:Lcom/ctc/wstx/util/SymbolTable;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/SymbolTable;->makeChild()Lcom/ctc/wstx/util/SymbolTable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/api/ReaderConfig;->createNonShared(Lcom/ctc/wstx/util/SymbolTable;)Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v0

    return-object v0
.end method

.method public createSR(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/SystemId;Lcom/ctc/wstx/io/InputBootstrapper;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct/range {p0 .. p5}, Lcom/ctc/wstx/stax/WstxInputFactory;->doCreateSR(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/SystemId;Lcom/ctc/wstx/io/InputBootstrapper;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    return-object p1
.end method

.method public createSR(Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;Lcom/ctc/wstx/io/InputBootstrapper;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->getBaseURL()Ljava/net/URL;

    move-result-object v0

    if-nez v0, :cond_1b

    if-eqz p2, :cond_1b

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1b

    :try_start_e
    invoke-static {p2}, Lcom/ctc/wstx/util/URLUtil;->urlFromSystemId(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v0
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_12} :catch_13

    goto :goto_1b

    :catch_13
    move-exception v0

    move-object p1, v0

    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2

    :cond_1b
    :goto_1b
    invoke-static {p2, v0}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/lang/String;Ljava/net/URL;)Lcom/ctc/wstx/io/SystemId;

    move-result-object v3

    move-object v1, p0

    move-object v2, p1

    move-object v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/stax/WstxInputFactory;->doCreateSR(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/SystemId;Lcom/ctc/wstx/io/InputBootstrapper;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    return-object p1
.end method

.method public createSR(Lcom/ctc/wstx/api/ReaderConfig;Ljava/net/URL;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {p2}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/net/URL;)Lcom/ctc/wstx/io/SystemId;

    move-result-object v3

    :try_start_4
    invoke-static {p2}, Lcom/ctc/wstx/util/URLUtil;->inputStreamFromURL(Ljava/net/URL;)Ljava/io/InputStream;

    move-result-object v4

    move-object v1, p0

    move-object v2, p1

    move v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_10} :catch_11

    return-object p1

    :catch_11
    move-exception v0

    move-object p1, v0

    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2
.end method

.method public createSR(Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;Ljava/lang/String;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p2, :cond_2f

    invoke-virtual {p0}, Lcom/ctc/wstx/stax/WstxInputFactory;->createPrivateConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v1

    const/4 v0, 0x0

    if-eqz p3, :cond_f

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_13

    :cond_f
    move-object v2, p1

    move v4, p4

    move v5, p5

    goto :goto_25

    :cond_13
    const/4 v2, 0x0

    invoke-static {v1, p2, v2, p3}, Lcom/ctc/wstx/io/DefaultInputResolver;->constructOptimizedReader(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;ZLjava/lang/String;)Ljava/io/Reader;

    move-result-object p2

    invoke-static {v0, p1, p2, p3}, Lcom/ctc/wstx/io/ReaderBootstrapper;->getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;Ljava/lang/String;)Lcom/ctc/wstx/io/ReaderBootstrapper;

    move-result-object v3

    move-object v0, p0

    move-object v2, p1

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/SystemId;Lcom/ctc/wstx/io/InputBootstrapper;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    return-object p1

    :goto_25
    invoke-static {v0, v2, p2}, Lcom/ctc/wstx/io/StreamBootstrapper;->getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;)Lcom/ctc/wstx/io/StreamBootstrapper;

    move-result-object v3

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/SystemId;Lcom/ctc/wstx/io/InputBootstrapper;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    return-object p1

    :cond_2f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Null InputStream is not a valid argument"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createSR(Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/stax/WstxInputFactory;->createPrivateConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v1

    const/4 v0, 0x0

    invoke-static {v0, p1, p2, v0}, Lcom/ctc/wstx/io/ReaderBootstrapper;->getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;Ljava/lang/String;)Lcom/ctc/wstx/io/ReaderBootstrapper;

    move-result-object v3

    move-object v0, p0

    move-object v2, p1

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/SystemId;Lcom/ctc/wstx/io/InputBootstrapper;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    return-object p1
.end method

.method public createSR(Ljava/io/File;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/stax/WstxInputFactory;->createPrivateConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v2

    :try_start_4
    invoke-virtual {p1}, Ljava/io/File;->isAbsolute()Z

    move-result v0

    if-nez v0, :cond_2c

    invoke-virtual {v2}, Lcom/ctc/wstx/api/ReaderConfig;->getBaseURL()Ljava/net/URL;

    move-result-object v0

    if-eqz v0, :cond_2c

    new-instance v1, Ljava/net/URL;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v0, p1}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/net/URL;)Lcom/ctc/wstx/io/SystemId;

    move-result-object v3

    invoke-static {v1}, Lcom/ctc/wstx/util/URLUtil;->inputStreamFromURL(Ljava/net/URL;)Ljava/io/InputStream;

    move-result-object v4

    move-object v1, p0

    move v5, p2

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    return-object p1

    :catch_29
    move-exception v0

    move-object p1, v0

    goto :goto_41

    :cond_2c
    move v5, p2

    move v6, p3

    invoke-static {p1}, Lcom/ctc/wstx/util/URLUtil;->toURL(Ljava/io/File;)Ljava/net/URL;

    move-result-object p2

    invoke-static {p2}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/net/URL;)Lcom/ctc/wstx/io/SystemId;

    move-result-object v3

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1
    :try_end_40
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_40} :catch_29

    return-object p1

    :goto_41
    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2
.end method

.method public createSR(Ljavax/xml/transform/Source;Z)Lorg/codehaus/stax2/XMLStreamReader2;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/stax/WstxInputFactory;->createPrivateConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v2

    instance-of v0, p1, Lorg/codehaus/stax2/io/Stax2Source;

    const/4 v1, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_55

    move-object v0, p1

    check-cast v0, Lorg/codehaus/stax2/io/Stax2Source;

    invoke-virtual {v0}, Lorg/codehaus/stax2/io/Stax2Source;->getSystemId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lorg/codehaus/stax2/io/Stax2Source;->getPublicId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lorg/codehaus/stax2/io/Stax2Source;->getEncoding()Ljava/lang/String;

    move-result-object v6

    :try_start_19
    instance-of v7, p1, Lorg/codehaus/stax2/io/Stax2ByteArraySource;

    if-eqz v7, :cond_39

    check-cast p1, Lorg/codehaus/stax2/io/Stax2ByteArraySource;

    invoke-static {v4}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/lang/String;)Lcom/ctc/wstx/io/SystemId;

    move-result-object v0

    invoke-virtual {p1}, Lorg/codehaus/stax2/io/Stax2ByteArraySource;->getBuffer()[B

    move-result-object v7

    invoke-virtual {p1}, Lorg/codehaus/stax2/io/Stax2ByteArraySource;->getBufferStart()I

    move-result v8

    invoke-virtual {p1}, Lorg/codehaus/stax2/io/Stax2ByteArraySource;->getBufferEnd()I

    move-result p1

    invoke-static {v5, v0, v7, v8, p1}, Lcom/ctc/wstx/io/StreamBootstrapper;->getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;[BII)Lcom/ctc/wstx/io/StreamBootstrapper;

    move-result-object p1

    move-object v0, p1

    move-object p1, v3

    goto :goto_48

    :catch_36
    move-exception v0

    move-object p1, v0

    goto :goto_4f

    :cond_39
    invoke-virtual {v0}, Lorg/codehaus/stax2/io/Stax2Source;->constructInputStream()Ljava/io/InputStream;

    move-result-object p1

    if-nez p1, :cond_47

    invoke-virtual {v0}, Lorg/codehaus/stax2/io/Stax2Source;->constructReader()Ljava/io/Reader;

    move-result-object v0
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_43} :catch_36

    move-object v9, v3

    move-object v3, v0

    move-object v0, v9

    goto :goto_48

    :cond_47
    move-object v0, v3

    :goto_48
    move-object v7, v3

    move-object v3, v0

    move-object v0, v5

    move-object v5, v7

    const/4 v7, 0x1

    goto/16 :goto_a8

    :goto_4f
    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2

    :cond_55
    instance-of v0, p1, Ljavax/xml/transform/stream/StreamSource;

    if-eqz v0, :cond_79

    check-cast p1, Ljavax/xml/transform/stream/StreamSource;

    invoke-virtual {p1}, Ljavax/xml/transform/stream/StreamSource;->getSystemId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Ljavax/xml/transform/stream/StreamSource;->getPublicId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljavax/xml/transform/stream/StreamSource;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    if-nez v5, :cond_6e

    invoke-virtual {p1}, Ljavax/xml/transform/stream/StreamSource;->getReader()Ljava/io/Reader;

    move-result-object p1

    goto :goto_6f

    :cond_6e
    move-object p1, v3

    :goto_6f
    invoke-virtual {v2}, Lcom/ctc/wstx/api/ReaderConfig;->willAutoCloseInput()Z

    move-result v6

    move-object v7, v5

    move-object v5, p1

    move-object p1, v7

    move v7, v6

    move-object v6, v3

    goto :goto_a8

    :cond_79
    instance-of v0, p1, Ljavax/xml/transform/sax/SAXSource;

    if-eqz v0, :cond_ec

    check-cast p1, Ljavax/xml/transform/sax/SAXSource;

    invoke-virtual {p1}, Ljavax/xml/transform/sax/SAXSource;->getSystemId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Ljavax/xml/transform/sax/SAXSource;->getInputSource()Lorg/xml/sax/InputSource;

    move-result-object p1

    if-eqz p1, :cond_9e

    invoke-virtual {p1}, Lorg/xml/sax/InputSource;->getEncoding()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/xml/sax/InputSource;->getByteStream()Ljava/io/InputStream;

    move-result-object v5

    if-nez v5, :cond_9b

    invoke-virtual {p1}, Lorg/xml/sax/InputSource;->getCharacterStream()Ljava/io/Reader;

    move-result-object p1

    move-object v9, v5

    move-object v5, p1

    move-object p1, v9

    goto :goto_a1

    :cond_9b
    move-object p1, v5

    move-object v5, v3

    goto :goto_a1

    :cond_9e
    move-object p1, v3

    move-object v0, p1

    move-object v5, v0

    :goto_a1
    invoke-virtual {v2}, Lcom/ctc/wstx/api/ReaderConfig;->willAutoCloseInput()Z

    move-result v6

    move v7, v6

    move-object v6, v0

    move-object v0, v3

    :goto_a8
    if-nez v3, :cond_b4

    if-eqz v5, :cond_bb

    invoke-static {v4}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/lang/String;)Lcom/ctc/wstx/io/SystemId;

    move-result-object p1

    invoke-static {v0, p1, v5, v6}, Lcom/ctc/wstx/io/ReaderBootstrapper;->getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;Ljava/lang/String;)Lcom/ctc/wstx/io/ReaderBootstrapper;

    move-result-object v3

    :cond_b4
    :goto_b4
    move-object v1, v4

    move-object v4, v3

    move-object v3, v1

    move-object v1, p0

    move v5, p2

    move v6, v7

    goto :goto_e7

    :cond_bb
    if-eqz p1, :cond_c6

    invoke-static {v4}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/lang/String;)Lcom/ctc/wstx/io/SystemId;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/ctc/wstx/io/StreamBootstrapper;->getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;)Lcom/ctc/wstx/io/StreamBootstrapper;

    move-result-object v3

    goto :goto_b4

    :cond_c6
    if-eqz v4, :cond_df

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_df

    :try_start_ce
    invoke-static {v4}, Lcom/ctc/wstx/util/URLUtil;->urlFromSystemId(Ljava/lang/String;)Ljava/net/URL;

    move-result-object p1

    invoke-virtual {p0, v2, p1, p2, v1}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/api/ReaderConfig;Ljava/net/URL;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1
    :try_end_d6
    .catch Ljava/io/IOException; {:try_start_ce .. :try_end_d6} :catch_d7

    return-object p1

    :catch_d7
    move-exception v0

    move-object p1, v0

    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2

    :cond_df
    new-instance p1, Ljavax/xml/stream/XMLStreamException;

    const-string p2, "Can not create Stax reader for the Source passed -- neither reader, input stream nor system id was accessible; can not use other types of sources (like embedded SAX streams)"

    invoke-direct {p1, p2}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_e7
    invoke-virtual/range {v1 .. v6}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;Lcom/ctc/wstx/io/InputBootstrapper;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    return-object p1

    :cond_ec
    instance-of p2, p1, Ljavax/xml/transform/dom/DOMSource;

    if-eqz p2, :cond_f7

    check-cast p1, Ljavax/xml/transform/dom/DOMSource;

    invoke-static {p1, v2}, Lcom/ctc/wstx/dom/WstxDOMWrappingReader;->createFrom(Ljavax/xml/transform/dom/DOMSource;Lcom/ctc/wstx/api/ReaderConfig;)Lcom/ctc/wstx/dom/WstxDOMWrappingReader;

    move-result-object p1

    return-object p1

    :cond_f7
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Can not instantiate Stax reader for XML source type "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " (unrecognized type)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public createXMLEventReader(Ljava/io/InputStream;)Ljavax/xml/stream/XMLEventReader;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/evt/WstxEventReader;

    invoke-virtual {p0}, Lcom/ctc/wstx/stax/WstxInputFactory;->createEventAllocator()Ljavax/xml/stream/util/XMLEventAllocator;

    move-result-object v1

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v2, p0

    move-object v4, p1

    invoke-virtual/range {v2 .. v7}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;Ljava/lang/String;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lcom/ctc/wstx/evt/WstxEventReader;-><init>(Ljavax/xml/stream/util/XMLEventAllocator;Lorg/codehaus/stax2/XMLStreamReader2;)V

    return-object v0
.end method

.method public createXMLEventReader(Ljava/io/InputStream;Ljava/lang/String;)Ljavax/xml/stream/XMLEventReader;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/evt/WstxEventReader;

    invoke-virtual {p0}, Lcom/ctc/wstx/stax/WstxInputFactory;->createEventAllocator()Ljavax/xml/stream/util/XMLEventAllocator;

    move-result-object v1

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v3, 0x0

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    invoke-virtual/range {v2 .. v7}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;Ljava/lang/String;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lcom/ctc/wstx/evt/WstxEventReader;-><init>(Ljavax/xml/stream/util/XMLEventAllocator;Lorg/codehaus/stax2/XMLStreamReader2;)V

    return-object v0
.end method

.method public createXMLEventReader(Ljava/io/Reader;)Ljavax/xml/stream/XMLEventReader;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/evt/WstxEventReader;

    invoke-virtual {p0}, Lcom/ctc/wstx/stax/WstxInputFactory;->createEventAllocator()Ljavax/xml/stream/util/XMLEventAllocator;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {p0, v4, p1, v2, v3}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lcom/ctc/wstx/evt/WstxEventReader;-><init>(Ljavax/xml/stream/util/XMLEventAllocator;Lorg/codehaus/stax2/XMLStreamReader2;)V

    return-object v0
.end method

.method public createXMLEventReader(Ljava/lang/String;Ljava/io/InputStream;)Ljavax/xml/stream/XMLEventReader;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/evt/WstxEventReader;

    invoke-virtual {p0}, Lcom/ctc/wstx/stax/WstxInputFactory;->createEventAllocator()Ljavax/xml/stream/util/XMLEventAllocator;

    move-result-object v1

    invoke-static {p1}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/lang/String;)Lcom/ctc/wstx/io/SystemId;

    move-result-object v3

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v2, p0

    move-object v4, p2

    invoke-virtual/range {v2 .. v7}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;Ljava/lang/String;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lcom/ctc/wstx/evt/WstxEventReader;-><init>(Ljavax/xml/stream/util/XMLEventAllocator;Lorg/codehaus/stax2/XMLStreamReader2;)V

    return-object v0
.end method

.method public createXMLEventReader(Ljava/lang/String;Ljava/io/Reader;)Ljavax/xml/stream/XMLEventReader;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/evt/WstxEventReader;

    invoke-virtual {p0}, Lcom/ctc/wstx/stax/WstxInputFactory;->createEventAllocator()Ljavax/xml/stream/util/XMLEventAllocator;

    move-result-object v1

    invoke-static {p1}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/lang/String;)Lcom/ctc/wstx/io/SystemId;

    move-result-object p1

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {p0, p1, p2, v2, v3}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lcom/ctc/wstx/evt/WstxEventReader;-><init>(Ljavax/xml/stream/util/XMLEventAllocator;Lorg/codehaus/stax2/XMLStreamReader2;)V

    return-object v0
.end method

.method public createXMLEventReader(Ljavax/xml/stream/XMLStreamReader;)Ljavax/xml/stream/XMLEventReader;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/evt/WstxEventReader;

    invoke-virtual {p0}, Lcom/ctc/wstx/stax/WstxInputFactory;->createEventAllocator()Ljavax/xml/stream/util/XMLEventAllocator;

    move-result-object v1

    invoke-static {p1}, Lorg/codehaus/stax2/ri/Stax2ReaderAdapter;->wrapIfNecessary(Ljavax/xml/stream/XMLStreamReader;)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lcom/ctc/wstx/evt/WstxEventReader;-><init>(Ljavax/xml/stream/util/XMLEventAllocator;Lorg/codehaus/stax2/XMLStreamReader2;)V

    return-object v0
.end method

.method public createXMLEventReader(Ljavax/xml/transform/Source;)Ljavax/xml/stream/XMLEventReader;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/evt/WstxEventReader;

    invoke-virtual {p0}, Lcom/ctc/wstx/stax/WstxInputFactory;->createEventAllocator()Ljavax/xml/stream/util/XMLEventAllocator;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, p1, v2}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Ljavax/xml/transform/Source;Z)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lcom/ctc/wstx/evt/WstxEventReader;-><init>(Ljavax/xml/stream/util/XMLEventAllocator;Lorg/codehaus/stax2/XMLStreamReader2;)V

    return-object v0
.end method

.method public createXMLEventReader(Ljava/io/File;)Lorg/codehaus/stax2/XMLEventReader2;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/evt/WstxEventReader;

    invoke-virtual {p0}, Lcom/ctc/wstx/stax/WstxInputFactory;->createEventAllocator()Ljavax/xml/stream/util/XMLEventAllocator;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, p1, v2, v2}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Ljava/io/File;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lcom/ctc/wstx/evt/WstxEventReader;-><init>(Ljavax/xml/stream/util/XMLEventAllocator;Lorg/codehaus/stax2/XMLStreamReader2;)V

    return-object v0
.end method

.method public createXMLEventReader(Ljava/net/URL;)Lorg/codehaus/stax2/XMLEventReader2;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/evt/WstxEventReader;

    invoke-virtual {p0}, Lcom/ctc/wstx/stax/WstxInputFactory;->createEventAllocator()Ljavax/xml/stream/util/XMLEventAllocator;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ctc/wstx/stax/WstxInputFactory;->createPrivateConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {p0, v2, p1, v3, v3}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/api/ReaderConfig;Ljava/net/URL;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lcom/ctc/wstx/evt/WstxEventReader;-><init>(Ljavax/xml/stream/util/XMLEventAllocator;Lorg/codehaus/stax2/XMLStreamReader2;)V

    return-object v0
.end method

.method public createXMLStreamReader(Ljava/io/InputStream;)Ljavax/xml/stream/XMLStreamReader;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v2, p1

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;Ljava/lang/String;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    return-object p1
.end method

.method public createXMLStreamReader(Ljava/io/InputStream;Ljava/lang/String;)Ljavax/xml/stream/XMLStreamReader;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;Ljava/lang/String;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    return-object p1
.end method

.method public createXMLStreamReader(Ljava/io/Reader;)Ljavax/xml/stream/XMLStreamReader;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1, v1}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    return-object p1
.end method

.method public createXMLStreamReader(Ljava/lang/String;Ljava/io/InputStream;)Ljavax/xml/stream/XMLStreamReader;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {p1}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/lang/String;)Lcom/ctc/wstx/io/SystemId;

    move-result-object v1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;Ljava/lang/String;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    return-object p1
.end method

.method public createXMLStreamReader(Ljava/lang/String;Ljava/io/Reader;)Ljavax/xml/stream/XMLStreamReader;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {p1}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/lang/String;)Lcom/ctc/wstx/io/SystemId;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, v0}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    return-object p1
.end method

.method public createXMLStreamReader(Ljavax/xml/transform/Source;)Ljavax/xml/stream/XMLStreamReader;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Ljavax/xml/transform/Source;Z)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    return-object p1
.end method

.method public createXMLStreamReader(Ljava/io/File;)Lorg/codehaus/stax2/XMLStreamReader2;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v1}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Ljava/io/File;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    return-object p1
.end method

.method public createXMLStreamReader(Ljava/net/URL;)Lorg/codehaus/stax2/XMLStreamReader2;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/stax/WstxInputFactory;->createPrivateConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p0, v0, p1, v1, v2}, Lcom/ctc/wstx/stax/WstxInputFactory;->createSR(Lcom/ctc/wstx/api/ReaderConfig;Ljava/net/URL;ZZ)Lorg/codehaus/stax2/XMLStreamReader2;

    move-result-object p1

    return-object p1
.end method

.method public declared-synchronized findCachedDTD(Lcom/ctc/wstx/dtd/DTDId;)Lcom/ctc/wstx/dtd/DTDSubset;
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mDTDCache:Lcom/ctc/wstx/util/SimpleCache;

    if-nez v0, :cond_7

    const/4 p1, 0x0

    goto :goto_d

    :cond_7
    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/SimpleCache;->find(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/dtd/DTDSubset;
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_f

    :goto_d
    monitor-exit p0

    return-object p1

    :catchall_f
    move-exception p1

    :try_start_10
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public getConfig()Lcom/ctc/wstx/api/ReaderConfig;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    return-object v0
.end method

.method public getEventAllocator()Ljavax/xml/stream/util/XMLEventAllocator;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mAllocator:Ljavax/xml/stream/util/XMLEventAllocator;

    return-object v0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_15

    const-string v1, "javax.xml.stream.allocator"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    invoke-virtual {p0}, Lcom/ctc/wstx/stax/WstxInputFactory;->getEventAllocator()Ljavax/xml/stream/util/XMLEventAllocator;

    move-result-object p1

    return-object p1

    :cond_15
    return-object v0
.end method

.method public getXMLReporter()Ljavax/xml/stream/XMLReporter;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->getXMLReporter()Ljavax/xml/stream/XMLReporter;

    move-result-object v0

    return-object v0
.end method

.method public getXMLResolver()Ljavax/xml/stream/XMLResolver;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0}, Lcom/ctc/wstx/api/ReaderConfig;->getXMLResolver()Ljavax/xml/stream/XMLResolver;

    move-result-object v0

    return-object v0
.end method

.method public isPropertySupported(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->isPropertySupported(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public setEventAllocator(Ljavax/xml/stream/util/XMLEventAllocator;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mAllocator:Ljavax/xml/stream/util/XMLEventAllocator;

    return-void
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/api/ReaderConfig;->setProperty(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "javax.xml.stream.allocator"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    check-cast p2, Ljavax/xml/stream/util/XMLEventAllocator;

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/stax/WstxInputFactory;->setEventAllocator(Ljavax/xml/stream/util/XMLEventAllocator;)V

    :cond_15
    return-void
.end method

.method public setXMLReporter(Ljavax/xml/stream/XMLReporter;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setXMLReporter(Ljavax/xml/stream/XMLReporter;)V

    return-void
.end method

.method public setXMLResolver(Ljavax/xml/stream/XMLResolver;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->setXMLResolver(Ljavax/xml/stream/XMLResolver;)V

    return-void
.end method

.method public declared-synchronized updateSymbolTable(Lcom/ctc/wstx/util/SymbolTable;)V
    .registers 4

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mSymbols:Lcom/ctc/wstx/util/SymbolTable;

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/util/SymbolTable;->isDirectChildOf(Lcom/ctc/wstx/util/SymbolTable;)Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-virtual {p1}, Lcom/ctc/wstx/util/SymbolTable;->size()I

    move-result v0

    const/16 v1, 0x2ee0

    if-gt v0, v1, :cond_22

    invoke-virtual {p1}, Lcom/ctc/wstx/util/SymbolTable;->version()I

    move-result v0

    const/16 v1, 0x1f4

    if-le v0, v1, :cond_1a

    goto :goto_22

    :cond_1a
    iget-object v0, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mSymbols:Lcom/ctc/wstx/util/SymbolTable;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/SymbolTable;->mergeChild(Lcom/ctc/wstx/util/SymbolTable;)V

    goto :goto_26

    :catchall_20
    move-exception p1

    goto :goto_28

    :cond_22
    :goto_22
    sget-object p1, Lcom/ctc/wstx/stax/WstxInputFactory;->mRootSymbols:Lcom/ctc/wstx/util/SymbolTable;

    iput-object p1, p0, Lcom/ctc/wstx/stax/WstxInputFactory;->mSymbols:Lcom/ctc/wstx/util/SymbolTable;
    :try_end_26
    .catchall {:try_start_1 .. :try_end_26} :catchall_20

    :cond_26
    :goto_26
    monitor-exit p0

    return-void

    :goto_28
    :try_start_28
    monitor-exit p0
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_20

    throw p1
.end method
