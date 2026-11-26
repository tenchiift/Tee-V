###### Class com.ctc.wstx.shaded.msv_core.reader.Controller (com.ctc.wstx.shaded.msv_core.reader.Controller)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/Controller;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController2;
.implements Lorg/xml/sax/ErrorHandler;


# instance fields
.field private _hadError:Z

.field private final core:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->_hadError:Z

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->core:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;

    return-void
.end method


# virtual methods
.method public error(Ljava/io/IOException;Lorg/xml/sax/Locator;)V
    .registers 5

    const/4 v0, 0x1

    new-array v0, v0, [Lorg/xml/sax/Locator;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v0, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error([Lorg/xml/sax/Locator;Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public error(Ljava/lang/String;Ljava/lang/Exception;)V
    .registers 4

    const/4 v0, 0x0

    new-array v0, v0, [Lorg/xml/sax/Locator;

    invoke-virtual {p0, v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error([Lorg/xml/sax/Locator;Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public error(Ljavax/xml/parsers/ParserConfigurationException;Lorg/xml/sax/Locator;)V
    .registers 5

    const/4 v0, 0x1

    new-array v0, v0, [Lorg/xml/sax/Locator;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v0, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error([Lorg/xml/sax/Locator;Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public error(Lorg/xml/sax/SAXException;Lorg/xml/sax/Locator;)V
    .registers 5

    invoke-virtual {p1}, Lorg/xml/sax/SAXException;->getException()Ljava/lang/Exception;

    move-result-object v0

    instance-of v0, v0, Ljava/lang/RuntimeException;

    if-nez v0, :cond_20

    instance-of v0, p1, Lorg/xml/sax/SAXParseException;

    if-eqz v0, :cond_12

    check-cast p1, Lorg/xml/sax/SAXParseException;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error(Lorg/xml/sax/SAXParseException;)V

    return-void

    :cond_12
    const/4 v0, 0x1

    new-array v0, v0, [Lorg/xml/sax/Locator;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    invoke-virtual {p1}, Lorg/xml/sax/SAXException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v0, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error([Lorg/xml/sax/Locator;Ljava/lang/String;Ljava/lang/Exception;)V

    return-void

    :cond_20
    invoke-virtual {p1}, Lorg/xml/sax/SAXException;->getException()Ljava/lang/Exception;

    move-result-object p1

    check-cast p1, Ljava/lang/RuntimeException;

    throw p1
.end method

.method public error(Lorg/xml/sax/SAXParseException;)V
    .registers 4

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->getLocator(Lorg/xml/sax/SAXParseException;)[Lorg/xml/sax/Locator;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/xml/sax/SAXException;->getException()Ljava/lang/Exception;

    move-result-object p1

    invoke-virtual {p0, v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error([Lorg/xml/sax/Locator;Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public error([Lorg/xml/sax/Locator;Ljava/lang/String;Ljava/lang/Exception;)V
    .registers 5

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->setErrorFlag()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->core:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;

    invoke-interface {v0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;->error([Lorg/xml/sax/Locator;Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public fatalError(Lorg/xml/sax/SAXParseException;)V
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->error(Lorg/xml/sax/SAXParseException;)V

    return-void
.end method

.method public getCore()Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->core:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;

    return-object v0
.end method

.method public getLSResourceResolver()Lorg/w3c/dom/ls/LSResourceResolver;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->core:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;

    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController2;

    if-eqz v1, :cond_d

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController2;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController2;->getLSResourceResolver()Lorg/w3c/dom/ls/LSResourceResolver;

    move-result-object v0

    return-object v0

    :cond_d
    const/4 v0, 0x0

    return-object v0
.end method

.method public getLocator(Lorg/xml/sax/SAXParseException;)[Lorg/xml/sax/Locator;
    .registers 4

    new-instance v0, Lorg/xml/sax/helpers/LocatorImpl;

    invoke-direct {v0}, Lorg/xml/sax/helpers/LocatorImpl;-><init>()V

    invoke-virtual {p1}, Lorg/xml/sax/SAXParseException;->getColumnNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/xml/sax/helpers/LocatorImpl;->setColumnNumber(I)V

    invoke-virtual {p1}, Lorg/xml/sax/SAXParseException;->getLineNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/xml/sax/helpers/LocatorImpl;->setLineNumber(I)V

    invoke-virtual {p1}, Lorg/xml/sax/SAXParseException;->getSystemId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/xml/sax/helpers/LocatorImpl;->setSystemId(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/xml/sax/SAXParseException;->getPublicId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/xml/sax/helpers/LocatorImpl;->setPublicId(Ljava/lang/String;)V

    const/4 p1, 0x1

    new-array p1, p1, [Lorg/xml/sax/Locator;

    const/4 v1, 0x0

    aput-object v0, p1, v1

    return-object p1
.end method

.method public hadError()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->_hadError:Z

    return v0
.end method

.method public resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->core:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;

    invoke-interface {v0, p1, p2}, Lorg/xml/sax/EntityResolver;->resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;

    move-result-object p1

    return-object p1
.end method

.method public final setErrorFlag()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->_hadError:Z

    return-void
.end method

.method public warning(Lorg/xml/sax/SAXParseException;)V
    .registers 3

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->getLocator(Lorg/xml/sax/SAXParseException;)[Lorg/xml/sax/Locator;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->warning([Lorg/xml/sax/Locator;Ljava/lang/String;)V

    return-void
.end method

.method public warning([Lorg/xml/sax/Locator;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->core:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;

    invoke-interface {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;->warning([Lorg/xml/sax/Locator;Ljava/lang/String;)V

    return-void
.end method
