###### Class com.ctc.wstx.shaded.msv_core.verifier.jaxp.SAXParserImpl (com.ctc.wstx.shaded.msv_core.verifier.jaxp.SAXParserImpl)
.class Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;
.super Ljavax/xml/parsers/SAXParser;


# instance fields
.field private final core:Ljavax/xml/parsers/SAXParser;

.field private final factory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

.field private verifier:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;


# direct methods
.method public constructor <init>(Ljavax/xml/parsers/SAXParser;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;)V
    .registers 4

    invoke-direct {p0}, Ljavax/xml/parsers/SAXParser;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;->core:Ljavax/xml/parsers/SAXParser;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;->factory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;->verifier:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    return-void
.end method


# virtual methods
.method public getParser()Lorg/xml/sax/Parser;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    new-instance v0, Lorg/xml/sax/helpers/XMLReaderAdapter;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;->getXMLReader()Lorg/xml/sax/XMLReader;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/xml/sax/helpers/XMLReaderAdapter;-><init>(Lorg/xml/sax/XMLReader;)V

    return-object v0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;,
            Lorg/xml/sax/SAXNotSupportedException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;->core:Ljavax/xml/parsers/SAXParser;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/SAXParser;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getXMLReader()Lorg/xml/sax/XMLReader;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;->core:Ljavax/xml/parsers/SAXParser;

    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParser;->getXMLReader()Lorg/xml/sax/XMLReader;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;->verifier:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    if-nez v1, :cond_b

    return-object v0

    :cond_b
    invoke-interface {v1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;->getVerifierFilter()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFilter;

    move-result-object v1

    invoke-interface {v1, v0}, Lorg/xml/sax/XMLFilter;->setParent(Lorg/xml/sax/XMLReader;)V

    return-object v1
.end method

.method public isNamespaceAware()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;->core:Ljavax/xml/parsers/SAXParser;

    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParser;->isNamespaceAware()Z

    move-result v0

    return v0
.end method

.method public isValidating()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;->core:Ljavax/xml/parsers/SAXParser;

    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParser;->isValidating()Z

    move-result v0

    return v0
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;,
            Lorg/xml/sax/SAXNotSupportedException;
        }
    .end annotation

    const-string v0, "unrecognized value type: "

    const-string v1, "http://www.sun.com/xml/msv/schema"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_71

    :try_start_a
    instance-of p1, p2, Ljava/lang/String;

    if-eqz p1, :cond_1b

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;->factory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->newVerifier(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;->verifier:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    return-void

    :catch_19
    move-exception p1

    goto :goto_67

    :cond_1b
    instance-of p1, p2, Ljava/io/File;

    if-eqz p1, :cond_2a

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;->factory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

    check-cast p2, Ljava/io/File;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->newVerifier(Ljava/io/File;)Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;->verifier:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    return-void

    :cond_2a
    instance-of p1, p2, Lorg/xml/sax/InputSource;

    if-eqz p1, :cond_39

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;->factory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

    check-cast p2, Lorg/xml/sax/InputSource;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->newVerifier(Lorg/xml/sax/InputSource;)Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;->verifier:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    return-void

    :cond_39
    instance-of p1, p2, Ljava/io/InputStream;

    if-eqz p1, :cond_48

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;->factory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

    check-cast p2, Ljava/io/InputStream;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->newVerifier(Ljava/io/InputStream;)Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;->verifier:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    return-void

    :cond_48
    instance-of p1, p2, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    if-eqz p1, :cond_55

    check-cast p2, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    invoke-interface {p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;->newVerifier()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;->verifier:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    return-void

    :cond_55
    new-instance p1, Lorg/xml/sax/SAXNotSupportedException;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/xml/sax/SAXNotSupportedException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_67} :catch_19

    :goto_67
    new-instance p2, Lorg/xml/sax/SAXNotRecognizedException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/xml/sax/SAXNotRecognizedException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_71
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/SAXParserImpl;->core:Ljavax/xml/parsers/SAXParser;

    invoke-virtual {v0, p1, p2}, Ljavax/xml/parsers/SAXParser;->setProperty(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
