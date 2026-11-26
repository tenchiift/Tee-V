###### Class com.ctc.wstx.shaded.msv_core.reader.util.GrammarLoader (com.ctc.wstx.shaded.msv_core.reader.util.GrammarLoader)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;
.super Ljava/lang/Object;


# instance fields
.field private controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

.field private factory:Ljavax/xml/parsers/SAXParserFactory;

.field private pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

.field private strictCheck:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->strictCheck:Z

    return-void
.end method

.method private _loadSchema(Ljava/lang/Object;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/parsers/ParserConfigurationException;,
            Ljava/io/IOException;
        }
    .end annotation

    instance-of v0, p1, Ljava/lang/String;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_11

    move-object v3, p1

    check-cast v3, Ljava/lang/String;

    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->hasDTDextension(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_11

    const/4 v3, 0x1

    goto :goto_12

    :cond_11
    const/4 v3, 0x0

    :goto_12
    instance-of v4, p1, Lorg/xml/sax/InputSource;

    if-eqz v4, :cond_24

    move-object v4, p1

    check-cast v4, Lorg/xml/sax/InputSource;

    invoke-virtual {v4}, Lorg/xml/sax/InputSource;->getSystemId()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->hasDTDextension(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_24

    const/4 v3, 0x1

    :cond_24
    if-eqz v3, :cond_39

    if-eqz v0, :cond_2e

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/util/Util;->getInputSource(Ljava/lang/String;)Lorg/xml/sax/InputSource;

    move-result-object p1

    :cond_2e
    check-cast p1, Lorg/xml/sax/InputSource;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getController()Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/dtd/DTDReader;->parse(Lorg/xml/sax/InputSource;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    move-result-object p1

    return-object p1

    :cond_39
    new-array v1, v1, [Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getSAXParserFactory()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v3

    invoke-virtual {v3}, Ljavax/xml/parsers/SAXParserFactory;->newSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v3

    invoke-virtual {v3}, Ljavax/xml/parsers/SAXParser;->getXMLReader()Lorg/xml/sax/XMLReader;

    move-result-object v3

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;

    invoke-direct {v4, p0, v1, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;[Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;Lorg/xml/sax/XMLReader;)V

    invoke-interface {v3, v4}, Lorg/xml/sax/XMLReader;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getController()Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    move-result-object v4

    invoke-interface {v3, v4}, Lorg/xml/sax/XMLReader;->setErrorHandler(Lorg/xml/sax/ErrorHandler;)V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getController()Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    move-result-object v4

    invoke-interface {v3, v4}, Lorg/xml/sax/XMLReader;->setEntityResolver(Lorg/xml/sax/EntityResolver;)V

    if-eqz v0, :cond_65

    check-cast p1, Ljava/lang/String;

    invoke-interface {v3, p1}, Lorg/xml/sax/XMLReader;->parse(Ljava/lang/String;)V

    goto :goto_6a

    :cond_65
    check-cast p1, Lorg/xml/sax/InputSource;

    invoke-interface {v3, p1}, Lorg/xml/sax/XMLReader;->parse(Lorg/xml/sax/InputSource;)V

    :goto_6a
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getController()Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->hadError()Z

    move-result p1

    if-eqz p1, :cond_76

    const/4 p1, 0x0

    return-object p1

    :cond_76
    aget-object p1, v1, v2

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getResultAsGrammar()Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic access$100(Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->strictCheck:Z

    return p0
.end method

.method private hasDTDextension(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x4

    if-gez v1, :cond_d

    return v0

    :cond_d
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, ".dtd"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public static loadSchema(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/parsers/ParserConfigurationException;,
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$ThrowController;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$ThrowController;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$1;)V

    invoke-static {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->loadSchema(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    move-result-object p0
    :try_end_a
    .catch Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$GrammarLoaderException; {:try_start_0 .. :try_end_a} :catch_b

    return-object p0

    :catch_b
    move-exception p0

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$GrammarLoaderException;->e:Lorg/xml/sax/SAXException;

    throw p0
.end method

.method public static loadSchema(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/parsers/ParserConfigurationException;,
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;-><init>()V

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->setController(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->parse(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    move-result-object p0

    return-object p0
.end method

.method public static loadSchema(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/parsers/ParserConfigurationException;,
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;-><init>()V

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->setController(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)V

    invoke-virtual {v0, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->setSAXParserFactory(Ljavax/xml/parsers/SAXParserFactory;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->parse(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    move-result-object p0

    return-object p0
.end method

.method public static loadSchema(Lorg/xml/sax/InputSource;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/parsers/ParserConfigurationException;,
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$ThrowController;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$ThrowController;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$1;)V

    invoke-static {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->loadSchema(Lorg/xml/sax/InputSource;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    move-result-object p0
    :try_end_a
    .catch Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$GrammarLoaderException; {:try_start_0 .. :try_end_a} :catch_b

    return-object p0

    :catch_b
    move-exception p0

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$GrammarLoaderException;->e:Lorg/xml/sax/SAXException;

    throw p0
.end method

.method public static loadSchema(Lorg/xml/sax/InputSource;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/parsers/ParserConfigurationException;,
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;-><init>()V

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->setController(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->parse(Lorg/xml/sax/InputSource;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    move-result-object p0

    return-object p0
.end method

.method public static loadSchema(Lorg/xml/sax/InputSource;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/parsers/ParserConfigurationException;,
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;-><init>()V

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->setController(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)V

    invoke-virtual {v0, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->setSAXParserFactory(Ljavax/xml/parsers/SAXParserFactory;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->parse(Lorg/xml/sax/InputSource;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    move-result-object p0

    return-object p0
.end method

.method public static loadVGM(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/parsers/ParserConfigurationException;,
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$ThrowController;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$ThrowController;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$1;)V

    invoke-static {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->loadVGM(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    move-result-object p0
    :try_end_a
    .catch Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$GrammarLoaderException; {:try_start_0 .. :try_end_a} :catch_b

    return-object p0

    :catch_b
    move-exception p0

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$GrammarLoaderException;->e:Lorg/xml/sax/SAXException;

    throw p0
.end method

.method public static loadVGM(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/parsers/ParserConfigurationException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->loadSchema(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    move-result-object p0

    if-eqz p0, :cond_b

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->wrapByVGM(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    move-result-object p0

    return-object p0

    :cond_b
    const/4 p0, 0x0

    return-object p0
.end method

.method public static loadVGM(Lorg/xml/sax/InputSource;)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/parsers/ParserConfigurationException;,
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$ThrowController;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$ThrowController;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$1;)V

    invoke-static {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->loadVGM(Lorg/xml/sax/InputSource;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    move-result-object p0
    :try_end_a
    .catch Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$GrammarLoaderException; {:try_start_0 .. :try_end_a} :catch_b

    return-object p0

    :catch_b
    move-exception p0

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$GrammarLoaderException;->e:Lorg/xml/sax/SAXException;

    throw p0
.end method

.method public static loadVGM(Lorg/xml/sax/InputSource;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/parsers/ParserConfigurationException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->loadSchema(Lorg/xml/sax/InputSource;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    move-result-object p0

    if-eqz p0, :cond_b

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->wrapByVGM(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    move-result-object p0

    return-object p0

    :cond_b
    const/4 p0, 0x0

    return-object p0
.end method

.method private static wrapByVGM(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;
    .registers 2

    instance-of v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    if-eqz v0, :cond_c

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;

    check-cast p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;)V

    return-object v0

    :cond_c
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;)V

    return-object v0
.end method


# virtual methods
.method public getController()Lcom/ctc/wstx/shaded/msv_core/reader/Controller;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    if-nez v0, :cond_10

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$1;

    invoke-direct {v1, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;)V

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    :cond_10
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    return-object v0
.end method

.method public getPool()Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    if-nez v0, :cond_9

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;-><init>()V

    :cond_9
    return-object v0
.end method

.method public getSAXParserFactory()Ljavax/xml/parsers/SAXParserFactory;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->factory:Ljavax/xml/parsers/SAXParserFactory;

    if-nez v0, :cond_e

    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->factory:Ljavax/xml/parsers/SAXParserFactory;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljavax/xml/parsers/SAXParserFactory;->setNamespaceAware(Z)V

    :cond_e
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->factory:Ljavax/xml/parsers/SAXParserFactory;

    return-object v0
.end method

.method public getStrictCheck()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->strictCheck:Z

    return v0
.end method

.method public parse(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/parsers/ParserConfigurationException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->_loadSchema(Ljava/lang/Object;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    move-result-object p1

    return-object p1
.end method

.method public parse(Lorg/xml/sax/InputSource;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/parsers/ParserConfigurationException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->_loadSchema(Ljava/lang/Object;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    move-result-object p1

    return-object p1
.end method

.method public parseVGM(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/parsers/ParserConfigurationException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->_loadSchema(Ljava/lang/Object;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p1, 0x0

    return-object p1

    :cond_8
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;)V

    return-object v0
.end method

.method public parseVGM(Lorg/xml/sax/InputSource;)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljavax/xml/parsers/ParserConfigurationException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->_loadSchema(Ljava/lang/Object;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p1, 0x0

    return-object p1

    :cond_8
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;)V

    return-object v0
.end method

.method public setController(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)V
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    return-void
.end method

.method public setPool(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    return-void
.end method

.method public setSAXParserFactory(Ljavax/xml/parsers/SAXParserFactory;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->factory:Ljavax/xml/parsers/SAXParserFactory;

    return-void
.end method

.method public setStrictCheck(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->strictCheck:Z

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.util.GrammarLoader.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.util.GrammarLoader$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error([Lorg/xml/sax/Locator;Ljava/lang/String;Ljava/lang/Exception;)V
    .registers 4

    return-void
.end method

.method public resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;
    .registers 3

    const/4 p1, 0x0

    return-object p1
.end method

.method public warning([Lorg/xml/sax/Locator;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.util.GrammarLoader.AnonymousClass2 (com.ctc.wstx.shaded.msv_core.reader.util.GrammarLoader$2)
.class Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;
.super Lorg/xml/sax/helpers/DefaultHandler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field private locator:Lorg/xml/sax/Locator;

.field private prefixes:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

.field final synthetic val$parser:Lorg/xml/sax/XMLReader;

.field final synthetic val$reader:[Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;[Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;Lorg/xml/sax/XMLReader;)V
    .registers 4

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->val$reader:[Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->val$parser:Lorg/xml/sax/XMLReader;

    invoke-direct {p0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    new-instance p1, Ljava/util/Vector;

    invoke-direct {p1}, Ljava/util/Vector;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->prefixes:Ljava/util/Vector;

    return-void
.end method

.method private setupPipeline(Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)Lorg/xml/sax/ContentHandler;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    :try_start_0
    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;->newVerifier()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    move-result-object p1

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getController()Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;->setErrorHandler(Lorg/xml/sax/ErrorHandler;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getController()Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;->setEntityResolver(Lorg/xml/sax/EntityResolver;)V

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;->getVerifierFilter()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFilter;

    move-result-object p1

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->val$reader:[Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {p1, v0}, Lorg/xml/sax/XMLReader;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    check-cast p1, Lorg/xml/sax/ContentHandler;
    :try_end_24
    .catch Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException; {:try_start_0 .. :try_end_24} :catch_25

    return-object p1

    :catch_25
    move-exception p1

    new-instance v0, Lorg/xml/sax/SAXException;

    invoke-direct {v0, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method


# virtual methods
.method public setDocumentLocator(Lorg/xml/sax/Locator;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->locator:Lorg/xml/sax/Locator;

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const-string v0, "module"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_59

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;)Z

    move-result v0

    if-eqz v0, :cond_3b

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->getRELAXCoreSchema4Schema()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    move-result-object v0

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->val$reader:[Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v4}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getController()Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    move-result-object v4

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v6}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getSAXParserFactory()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v6

    invoke-direct {v5, v6, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;-><init>(Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)V

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v6}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getPool()Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    move-result-object v6

    invoke-direct {v3, v4, v5, v6}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    aput-object v3, v2, v1

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->setupPipeline(Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)Lorg/xml/sax/ContentHandler;

    move-result-object v0

    goto/16 :goto_14f

    :cond_3b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->val$reader:[Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getController()Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    move-result-object v3

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v4}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getSAXParserFactory()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v4

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v5}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getPool()Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    move-result-object v5

    invoke-direct {v2, v3, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    aput-object v2, v0, v1

    :goto_56
    move-object v0, v2

    goto/16 :goto_14f

    :cond_59
    const-string v0, "schema"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_af

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;)Z

    move-result v0

    if-eqz v0, :cond_93

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->getXmlSchemaForXmlSchema()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    move-result-object v0

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->val$reader:[Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v4}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getController()Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    move-result-object v4

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v6}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getSAXParserFactory()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v6

    invoke-direct {v5, v6, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;-><init>(Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)V

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v6}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getPool()Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    move-result-object v6

    invoke-direct {v3, v4, v5, v6}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    aput-object v3, v2, v1

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->setupPipeline(Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)Lorg/xml/sax/ContentHandler;

    move-result-object v0

    goto/16 :goto_14f

    :cond_93
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->val$reader:[Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getController()Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    move-result-object v3

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v4}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getSAXParserFactory()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v4

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v5}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getPool()Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    move-result-object v5

    invoke-direct {v2, v3, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    aput-object v2, v0, v1

    goto :goto_56

    :cond_af
    const-string v0, "http://www.xml.gr.jp/xmlns/relaxNamespace"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->val$reader:[Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getController()Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    move-result-object v3

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v4}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getSAXParserFactory()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v4

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v5}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getPool()Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    move-result-object v5

    invoke-direct {v2, v3, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    aput-object v2, v0, v1

    goto :goto_56

    :cond_d3
    const-string v0, "http://www.thaiopensource.com/trex"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_132

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e4

    goto :goto_132

    :cond_e4
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;)Z

    move-result v0

    if-eqz v0, :cond_115

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getRELAXNGSchema4Schema()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    move-result-object v0

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->val$reader:[Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v4}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getController()Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    move-result-object v4

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v6}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getSAXParserFactory()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v6

    invoke-direct {v5, v6, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;-><init>(Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)V

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v6}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getPool()Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    move-result-object v6

    invoke-direct {v3, v4, v5, v6}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    aput-object v3, v2, v1

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->setupPipeline(Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)Lorg/xml/sax/ContentHandler;

    move-result-object v0

    goto :goto_14f

    :cond_115
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->val$reader:[Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getController()Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    move-result-object v3

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v4}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getSAXParserFactory()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v4

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v5}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getPool()Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    move-result-object v5

    invoke-direct {v2, v3, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    aput-object v2, v0, v1

    goto/16 :goto_56

    :cond_132
    :goto_132
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->val$reader:[Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getController()Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    move-result-object v3

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v4}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getSAXParserFactory()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v4

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;

    invoke-virtual {v5}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader;->getPool()Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    move-result-object v5

    invoke-direct {v2, v3, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    aput-object v2, v0, v1

    goto/16 :goto_56

    :goto_14f
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->locator:Lorg/xml/sax/Locator;

    invoke-interface {v0, v2}, Lorg/xml/sax/ContentHandler;->setDocumentLocator(Lorg/xml/sax/Locator;)V

    invoke-interface {v0}, Lorg/xml/sax/ContentHandler;->startDocument()V

    const/4 v2, 0x0

    :goto_158
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->prefixes:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v3

    if-ge v2, v3, :cond_173

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->prefixes:Ljava/util/Vector;

    invoke-virtual {v3, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    aget-object v4, v3, v1

    const/4 v5, 0x1

    aget-object v3, v3, v5

    invoke-interface {v0, v4, v3}, Lorg/xml/sax/ContentHandler;->startPrefixMapping(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_158

    :cond_173
    invoke-interface {v0, p1, p2, p3, p4}, Lorg/xml/sax/ContentHandler;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->val$parser:Lorg/xml/sax/XMLReader;

    invoke-interface {p1, v0}, Lorg/xml/sax/XMLReader;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    return-void
.end method

.method public startPrefixMapping(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$2;->prefixes:Ljava/util/Vector;

    filled-new-array {p1, p2}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.util.GrammarLoader.GrammarLoaderException (com.ctc.wstx.shaded.msv_core.reader.util.GrammarLoader$GrammarLoaderException)
.class Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$GrammarLoaderException;
.super Ljava/lang/RuntimeException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GrammarLoaderException"
.end annotation


# instance fields
.field public final e:Lorg/xml/sax/SAXException;


# direct methods
.method public constructor <init>(Lorg/xml/sax/SAXException;)V
    .registers 3

    invoke-virtual {p1}, Lorg/xml/sax/SAXException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$GrammarLoaderException;->e:Lorg/xml/sax/SAXException;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.util.GrammarLoader.ThrowController (com.ctc.wstx.shaded.msv_core.reader.util.GrammarLoader$ThrowController)
.class Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$ThrowController;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ThrowController"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$ThrowController;-><init>()V

    return-void
.end method


# virtual methods
.method public error([Lorg/xml/sax/Locator;Ljava/lang/String;Ljava/lang/Exception;)V
    .registers 7

    const/4 v0, 0x0

    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_18

    aget-object v1, p1, v0

    if-nez v1, :cond_b

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_b
    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$GrammarLoaderException;

    new-instance v2, Lorg/xml/sax/SAXParseException;

    aget-object p1, p1, v0

    invoke-direct {v2, p2, p1, p3}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;Ljava/lang/Exception;)V

    invoke-direct {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$GrammarLoaderException;-><init>(Lorg/xml/sax/SAXException;)V

    throw v1

    :cond_18
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$GrammarLoaderException;

    new-instance v0, Lorg/xml/sax/SAXException;

    invoke-direct {v0, p2, p3}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    invoke-direct {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/GrammarLoader$GrammarLoaderException;-><init>(Lorg/xml/sax/SAXException;)V

    throw p1
.end method

.method public resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;
    .registers 3

    const/4 p1, 0x0

    return-object p1
.end method

.method public warning([Lorg/xml/sax/Locator;Ljava/lang/String;)V
    .registers 3

    return-void
.end method
