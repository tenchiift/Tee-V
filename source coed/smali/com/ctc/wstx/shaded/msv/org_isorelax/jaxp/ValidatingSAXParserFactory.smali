###### Class com.ctc.wstx.shaded.msv.org_isorelax.jaxp.ValidatingSAXParserFactory (com.ctc.wstx.shaded.msv.org_isorelax.jaxp.ValidatingSAXParserFactory)
.class public Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingSAXParserFactory;
.super Ljavax/xml/parsers/SAXParserFactory;


# instance fields
.field protected _Schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

.field protected _WrappedFactory:Ljavax/xml/parsers/SAXParserFactory;

.field private validation:Z


# direct methods
.method public constructor <init>(Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)V
    .registers 4

    invoke-direct {p0}, Ljavax/xml/parsers/SAXParserFactory;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingSAXParserFactory;->validation:Z

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingSAXParserFactory;->_WrappedFactory:Ljavax/xml/parsers/SAXParserFactory;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingSAXParserFactory;->_Schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    return-void
.end method

.method public static newInstance(Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingSAXParserFactory;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingSAXParserFactory;

    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingSAXParserFactory;-><init>(Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)V

    return-object v0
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

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingSAXParserFactory;->_WrappedFactory:Ljavax/xml/parsers/SAXParserFactory;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/SAXParserFactory;->getFeature(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public isNamespaceAware()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingSAXParserFactory;->_WrappedFactory:Ljavax/xml/parsers/SAXParserFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParserFactory;->isNamespaceAware()Z

    move-result v0

    return v0
.end method

.method public isValidating()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingSAXParserFactory;->validation:Z

    return v0
.end method

.method public newSAXParser()Ljavax/xml/parsers/SAXParser;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/parsers/ParserConfigurationException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingSAXParserFactory;->_WrappedFactory:Ljavax/xml/parsers/SAXParserFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParserFactory;->isValidating()Z

    move-result v0

    if-eqz v0, :cond_25

    :try_start_8
    new-instance v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingSAXParser;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingSAXParserFactory;->_WrappedFactory:Ljavax/xml/parsers/SAXParserFactory;

    invoke-virtual {v1}, Ljavax/xml/parsers/SAXParserFactory;->newSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v1

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingSAXParserFactory;->_Schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    invoke-interface {v2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;->newVerifier()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingSAXParser;-><init>(Ljavax/xml/parsers/SAXParser;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;)V
    :try_end_19
    .catch Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException; {:try_start_8 .. :try_end_19} :catch_1a

    return-object v0

    :catch_1a
    move-exception v0

    new-instance v1, Ljavax/xml/parsers/ParserConfigurationException;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljavax/xml/parsers/ParserConfigurationException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_25
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingSAXParserFactory;->_WrappedFactory:Ljavax/xml/parsers/SAXParserFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParserFactory;->newSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v0

    return-object v0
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

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingSAXParserFactory;->_WrappedFactory:Ljavax/xml/parsers/SAXParserFactory;

    invoke-virtual {v0, p1, p2}, Ljavax/xml/parsers/SAXParserFactory;->setFeature(Ljava/lang/String;Z)V

    return-void
.end method

.method public setNamespaceAware(Z)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingSAXParserFactory;->_WrappedFactory:Ljavax/xml/parsers/SAXParserFactory;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/SAXParserFactory;->setNamespaceAware(Z)V

    return-void
.end method

.method public setValidating(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingSAXParserFactory;->validation:Z

    return-void
.end method
