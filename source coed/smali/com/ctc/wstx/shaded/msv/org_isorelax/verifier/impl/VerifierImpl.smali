###### Class com.ctc.wstx.shaded.msv.org_isorelax.verifier.impl.VerifierImpl (com.ctc.wstx.shaded.msv.org_isorelax.verifier.impl.VerifierImpl)
.class public abstract Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;


# instance fields
.field protected entityResolver:Lorg/xml/sax/EntityResolver;

.field protected errorHandler:Lorg/xml/sax/ErrorHandler;

.field private filter:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFilter;

.field protected reader:Lorg/xml/sax/XMLReader;


# direct methods
.method public constructor <init>()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl$1;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl$1;-><init>(Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->errorHandler:Lorg/xml/sax/ErrorHandler;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->prepareXMLReader()V

    return-void
.end method


# virtual methods
.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;,
            Lorg/xml/sax/SAXNotSupportedException;
        }
    .end annotation

    new-instance v0, Lorg/xml/sax/SAXNotRecognizedException;

    invoke-direct {v0, p1}, Lorg/xml/sax/SAXNotRecognizedException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getVerifierFilter()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFilter;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->filter:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFilter;

    if-nez v0, :cond_b

    new-instance v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierFilterImpl;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierFilterImpl;-><init>(Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->filter:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFilter;

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->filter:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFilter;

    return-object v0
.end method

.method public abstract getVerifierHandler()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierHandler;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation
.end method

.method public isFeature(Ljava/lang/String;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;,
            Lorg/xml/sax/SAXNotSupportedException;
        }
    .end annotation

    const-string v0, "http://www.iso-relax.org/verifier/handler"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    const-string v0, "http://www.iso-relax.org/verifier/filter"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_17

    :cond_11
    new-instance v0, Lorg/xml/sax/SAXNotRecognizedException;

    invoke-direct {v0, p1}, Lorg/xml/sax/SAXNotRecognizedException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_17
    :goto_17
    const/4 p1, 0x1

    return p1
.end method

.method public prepareXMLReader()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;
        }
    .end annotation

    :try_start_0
    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljavax/xml/parsers/SAXParserFactory;->setNamespaceAware(Z)V

    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParserFactory;->newSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParser;->getXMLReader()Lorg/xml/sax/XMLReader;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->reader:Lorg/xml/sax/XMLReader;
    :try_end_12
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_12} :catch_15
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_0 .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception v0

    goto :goto_17

    :catch_15
    move-exception v0

    goto :goto_1d

    :goto_17
    new-instance v1, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;

    invoke-direct {v1, v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;-><init>(Ljava/lang/Exception;)V

    throw v1

    :goto_1d
    new-instance v1, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;

    invoke-direct {v1, v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public setEntityResolver(Lorg/xml/sax/EntityResolver;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->entityResolver:Lorg/xml/sax/EntityResolver;

    return-void
.end method

.method public setErrorHandler(Lorg/xml/sax/ErrorHandler;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->errorHandler:Lorg/xml/sax/ErrorHandler;

    return-void
.end method

.method public setFeature(Ljava/lang/String;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;,
            Lorg/xml/sax/SAXNotSupportedException;
        }
    .end annotation

    new-instance p2, Lorg/xml/sax/SAXNotRecognizedException;

    invoke-direct {p2, p1}, Lorg/xml/sax/SAXNotRecognizedException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;,
            Lorg/xml/sax/SAXNotSupportedException;
        }
    .end annotation

    new-instance p2, Lorg/xml/sax/SAXNotRecognizedException;

    invoke-direct {p2, p1}, Lorg/xml/sax/SAXNotRecognizedException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public verify(Ljava/io/File;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "file:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-char v0, Ljava/io/File;->separatorChar:C

    const/16 v1, 0x5c

    if-ne v0, v1, :cond_1e

    const/16 v0, 0x2f

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    :cond_1e
    new-instance v0, Lorg/xml/sax/InputSource;

    invoke-direct {v0, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->verify(Lorg/xml/sax/InputSource;)Z

    move-result p1

    return p1
.end method

.method public verify(Ljava/lang/String;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/xml/sax/InputSource;

    invoke-direct {v0, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->verify(Lorg/xml/sax/InputSource;)Z

    move-result p1

    return p1
.end method

.method public verify(Lorg/w3c/dom/Node;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/SAXEventGenerator;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/SAXEventGenerator;-><init>(Lorg/w3c/dom/Node;)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/SAXEventGenerator;->setDocumentEmulation(Z)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->errorHandler:Lorg/xml/sax/ErrorHandler;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/SAXEventGenerator;->setErrorHandler(Lorg/xml/sax/ErrorHandler;)V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->getVerifierHandler()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierHandler;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/SAXEventGenerator;->makeEvent(Lorg/xml/sax/ContentHandler;)V

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierHandler;->isValid()Z

    move-result p1

    return p1
.end method

.method public verify(Lorg/xml/sax/InputSource;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->getVerifierHandler()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierHandler;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->reader:Lorg/xml/sax/XMLReader;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->errorHandler:Lorg/xml/sax/ErrorHandler;

    invoke-interface {v1, v2}, Lorg/xml/sax/XMLReader;->setErrorHandler(Lorg/xml/sax/ErrorHandler;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->entityResolver:Lorg/xml/sax/EntityResolver;

    if-eqz v1, :cond_14

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->reader:Lorg/xml/sax/XMLReader;

    invoke-interface {v2, v1}, Lorg/xml/sax/XMLReader;->setEntityResolver(Lorg/xml/sax/EntityResolver;)V

    :cond_14
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->reader:Lorg/xml/sax/XMLReader;

    invoke-interface {v1, v0}, Lorg/xml/sax/XMLReader;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->reader:Lorg/xml/sax/XMLReader;

    invoke-interface {v1, p1}, Lorg/xml/sax/XMLReader;->parse(Lorg/xml/sax/InputSource;)V

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierHandler;->isValid()Z

    move-result p1

    return p1
.end method

###### Class com.ctc.wstx.shaded.msv.org_isorelax.verifier.impl.VerifierImpl.AnonymousClass1 (com.ctc.wstx.shaded.msv.org_isorelax.verifier.impl.VerifierImpl$1)
.class Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl$1;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xml/sax/ErrorHandler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl$1;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Lorg/xml/sax/SAXParseException;)V
    .registers 2

    return-void
.end method

.method public fatalError(Lorg/xml/sax/SAXParseException;)V
    .registers 2

    return-void
.end method

.method public warning(Lorg/xml/sax/SAXParseException;)V
    .registers 2

    return-void
.end method
