###### Class com.ctc.wstx.shaded.msv_core.verifier.jaxp.DocumentBuilderImpl (com.ctc.wstx.shaded.msv_core.verifier.jaxp.DocumentBuilderImpl)
.class Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;
.super Ljavax/xml/parsers/DocumentBuilder;


# instance fields
.field private final core:Ljavax/xml/parsers/DocumentBuilder;

.field private final verifier:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;


# direct methods
.method public constructor <init>(Ljavax/xml/parsers/DocumentBuilder;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/parsers/ParserConfigurationException;
        }
    .end annotation

    invoke-direct {p0}, Ljavax/xml/parsers/DocumentBuilder;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->core:Ljavax/xml/parsers/DocumentBuilder;

    :try_start_5
    invoke-interface {p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;->newVerifier()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->verifier:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_b} :catch_11

    sget-object p2, Lcom/ctc/wstx/shaded/msv_core/verifier/util/ErrorHandlerImpl;->theInstance:Lorg/xml/sax/ErrorHandler;

    invoke-interface {p1, p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;->setErrorHandler(Lorg/xml/sax/ErrorHandler;)V

    return-void

    :catch_11
    move-exception p1

    new-instance p2, Ljavax/xml/parsers/ParserConfigurationException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljavax/xml/parsers/ParserConfigurationException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private verify(Lorg/w3c/dom/Document;)Lorg/w3c/dom/Document;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->verifier:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;->verify(Lorg/w3c/dom/Node;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-object p1

    :cond_9
    new-instance p1, Lorg/xml/sax/SAXException;

    const-string v0, "the document is invalid"

    invoke-direct {p1, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public getDOMImplementation()Lorg/w3c/dom/DOMImplementation;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->core:Ljavax/xml/parsers/DocumentBuilder;

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilder;->getDOMImplementation()Lorg/w3c/dom/DOMImplementation;

    move-result-object v0

    return-object v0
.end method

.method public isNamespaceAware()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->core:Ljavax/xml/parsers/DocumentBuilder;

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilder;->isNamespaceAware()Z

    move-result v0

    return v0
.end method

.method public isValidating()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public newDocument()Lorg/w3c/dom/Document;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->core:Ljavax/xml/parsers/DocumentBuilder;

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilder;->newDocument()Lorg/w3c/dom/Document;

    move-result-object v0

    return-object v0
.end method

.method public parse(Ljava/io/File;)Lorg/w3c/dom/Document;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->core:Ljavax/xml/parsers/DocumentBuilder;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/File;)Lorg/w3c/dom/Document;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->verify(Lorg/w3c/dom/Document;)Lorg/w3c/dom/Document;

    move-result-object p1

    return-object p1
.end method

.method public parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->core:Ljavax/xml/parsers/DocumentBuilder;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->verify(Lorg/w3c/dom/Document;)Lorg/w3c/dom/Document;

    move-result-object p1

    return-object p1
.end method

.method public parse(Ljava/io/InputStream;Ljava/lang/String;)Lorg/w3c/dom/Document;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->core:Ljavax/xml/parsers/DocumentBuilder;

    invoke-virtual {v0, p1, p2}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;Ljava/lang/String;)Lorg/w3c/dom/Document;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->verify(Lorg/w3c/dom/Document;)Lorg/w3c/dom/Document;

    move-result-object p1

    return-object p1
.end method

.method public parse(Ljava/lang/String;)Lorg/w3c/dom/Document;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->core:Ljavax/xml/parsers/DocumentBuilder;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/lang/String;)Lorg/w3c/dom/Document;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->verify(Lorg/w3c/dom/Document;)Lorg/w3c/dom/Document;

    move-result-object p1

    return-object p1
.end method

.method public parse(Lorg/xml/sax/InputSource;)Lorg/w3c/dom/Document;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->core:Ljavax/xml/parsers/DocumentBuilder;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/DocumentBuilder;->parse(Lorg/xml/sax/InputSource;)Lorg/w3c/dom/Document;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->verify(Lorg/w3c/dom/Document;)Lorg/w3c/dom/Document;

    move-result-object p1

    return-object p1
.end method

.method public setEntityResolver(Lorg/xml/sax/EntityResolver;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->verifier:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;->setEntityResolver(Lorg/xml/sax/EntityResolver;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->core:Ljavax/xml/parsers/DocumentBuilder;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/DocumentBuilder;->setEntityResolver(Lorg/xml/sax/EntityResolver;)V

    return-void
.end method

.method public setErrorHandler(Lorg/xml/sax/ErrorHandler;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->verifier:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;->setErrorHandler(Lorg/xml/sax/ErrorHandler;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;->core:Ljavax/xml/parsers/DocumentBuilder;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/DocumentBuilder;->setErrorHandler(Lorg/xml/sax/ErrorHandler;)V

    return-void
.end method
