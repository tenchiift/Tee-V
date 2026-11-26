###### Class com.ctc.wstx.shaded.msv_core.verifier.jaxp.SAXParserFactoryImpl (com.ctc.wstx.shaded.msv_core.verifier.jaxp.SAXParserFactoryImpl)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;
.super Ljavax/xml/parsers/SAXParserFactory;


# instance fields
.field private final core:Ljavax/xml/parsers/SAXParserFactory;

.field private final jarvFactory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

.field private schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;-><init>(Ljavax/xml/parsers/SAXParserFactory;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)V
    .registers 3

    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;-><init>(Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;,
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;-><init>()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->jarvFactory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->compileSchema(Ljava/io/File;)Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;,
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;-><init>()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->jarvFactory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->compileSchema(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    return-void
.end method

.method public constructor <init>(Ljavax/xml/parsers/SAXParserFactory;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;-><init>(Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)V

    return-void
.end method

.method public constructor <init>(Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)V
    .registers 4

    invoke-direct {p0}, Ljavax/xml/parsers/SAXParserFactory;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->core:Ljavax/xml/parsers/SAXParserFactory;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljavax/xml/parsers/SAXParserFactory;->setNamespaceAware(Z)V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/TheFactoryImpl;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/TheFactoryImpl;-><init>(Ljavax/xml/parsers/SAXParserFactory;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->jarvFactory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    return-void
.end method

.method public constructor <init>(Lorg/xml/sax/InputSource;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;,
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;-><init>()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->jarvFactory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->compileSchema(Lorg/xml/sax/InputSource;)Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    return-void
.end method


# virtual methods
.method public getFeature(Ljava/lang/String;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/parsers/ParserConfigurationException;,
            Lorg/xml/sax/SAXNotRecognizedException;,
            Lorg/xml/sax/SAXNotSupportedException;
        }
    .end annotation

    const-string v0, "http://www.sun.com/xmlns/msv/features/panicMode"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->jarvFactory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->isFeature(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_f
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->core:Ljavax/xml/parsers/SAXParserFactory;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/SAXParserFactory;->getFeature(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public isNamespaceAware()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->core:Ljavax/xml/parsers/SAXParserFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParserFactory;->isNamespaceAware()Z

    move-result v0

    return v0
.end method

.method public isValidating()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->core:Ljavax/xml/parsers/SAXParserFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParserFactory;->isValidating()Z

    move-result v0

    return v0
.end method

.method public newSAXParser()Ljavax/xml/parsers/SAXParser;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/parsers/ParserConfigurationException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    :try_start_0
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->core:Ljavax/xml/parsers/SAXParserFactory;

    invoke-virtual {v1}, Ljavax/xml/parsers/SAXParserFactory;->newSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v1

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->jarvFactory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    if-nez v3, :cond_10

    const/4 v3, 0x0

    goto :goto_14

    :cond_10
    invoke-interface {v3}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;->newVerifier()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    move-result-object v3

    :goto_14
    invoke-direct {v0, v1, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;-><init>(Ljavax/xml/parsers/SAXParser;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;)V
    :try_end_17
    .catch Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException; {:try_start_0 .. :try_end_17} :catch_18

    return-object v0

    :catch_18
    move-exception v0

    new-instance v1, Lorg/xml/sax/SAXException;

    invoke-direct {v1, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public setFeature(Ljava/lang/String;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/parsers/ParserConfigurationException;,
            Lorg/xml/sax/SAXNotRecognizedException;,
            Lorg/xml/sax/SAXNotSupportedException;
        }
    .end annotation

    const-string v0, "http://www.sun.com/xmlns/msv/features/panicMode"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->jarvFactory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->setFeature(Ljava/lang/String;Z)V

    :cond_d
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->core:Ljavax/xml/parsers/SAXParserFactory;

    invoke-virtual {v0, p1, p2}, Ljavax/xml/parsers/SAXParserFactory;->setFeature(Ljava/lang/String;Z)V

    return-void
.end method

.method public setNamespaceAware(Z)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->core:Ljavax/xml/parsers/SAXParserFactory;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/SAXParserFactory;->setNamespaceAware(Z)V

    return-void
.end method

.method public setValidating(Z)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserFactoryImpl;->core:Ljavax/xml/parsers/SAXParserFactory;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/SAXParserFactory;->setValidating(Z)V

    return-void
.end method
