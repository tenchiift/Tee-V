###### Class com.ctc.wstx.shaded.msv.org_isorelax.jaxp.ValidatingDocumentBuilderFactory (com.ctc.wstx.shaded.msv.org_isorelax.jaxp.ValidatingDocumentBuilderFactory)
.class public Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;
.super Ljavax/xml/parsers/DocumentBuilderFactory;


# instance fields
.field protected _Schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

.field protected _WrappedFactory:Ljavax/xml/parsers/DocumentBuilderFactory;

.field private validation:Z


# direct methods
.method public constructor <init>(Ljavax/xml/parsers/DocumentBuilderFactory;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)V
    .registers 4

    invoke-direct {p0}, Ljavax/xml/parsers/DocumentBuilderFactory;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->validation:Z

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->_WrappedFactory:Ljavax/xml/parsers/DocumentBuilderFactory;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->_Schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    return-void
.end method

.method public static newInstance(Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;

    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;-><init>(Ljavax/xml/parsers/DocumentBuilderFactory;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)V

    return-object v0
.end method


# virtual methods
.method public getAttribute(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->_WrappedFactory:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/DocumentBuilderFactory;->getAttribute(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getFeature(Ljava/lang/String;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/parsers/ParserConfigurationException;
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public isCoalescing()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->_WrappedFactory:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->isCoalescing()Z

    move-result v0

    return v0
.end method

.method public isExpandEntityReference()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->_WrappedFactory:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->isExpandEntityReferences()Z

    move-result v0

    return v0
.end method

.method public isIgnoringComments()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->_WrappedFactory:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->isIgnoringComments()Z

    move-result v0

    return v0
.end method

.method public isIgnoringElementContentWhitespace()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->_WrappedFactory:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->isIgnoringElementContentWhitespace()Z

    move-result v0

    return v0
.end method

.method public isNamespaceAware()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->_WrappedFactory:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->isNamespaceAware()Z

    move-result v0

    return v0
.end method

.method public isValidating()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->validation:Z

    return v0
.end method

.method public newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/parsers/ParserConfigurationException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->isValidating()Z

    move-result v0

    if-eqz v0, :cond_23

    :try_start_6
    new-instance v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->_WrappedFactory:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v1}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->_Schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    invoke-interface {v2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;->newVerifier()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilder;-><init>(Ljavax/xml/parsers/DocumentBuilder;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;)V
    :try_end_17
    .catch Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException; {:try_start_6 .. :try_end_17} :catch_18

    return-object v0

    :catch_18
    move-exception v0

    new-instance v1, Ljavax/xml/parsers/ParserConfigurationException;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljavax/xml/parsers/ParserConfigurationException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_23
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->_WrappedFactory:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v0

    return-object v0
.end method

.method public setAttribute(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->_WrappedFactory:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0, p1, p2}, Ljavax/xml/parsers/DocumentBuilderFactory;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setCoalescing(Z)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->_WrappedFactory:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/DocumentBuilderFactory;->setCoalescing(Z)V

    return-void
.end method

.method public setExpandEntityReference(Z)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->_WrappedFactory:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/DocumentBuilderFactory;->setExpandEntityReferences(Z)V

    return-void
.end method

.method public setFeature(Ljava/lang/String;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/parsers/ParserConfigurationException;
        }
    .end annotation

    return-void
.end method

.method public setIgnoringComments(Z)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->_WrappedFactory:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/DocumentBuilderFactory;->setIgnoringComments(Z)V

    return-void
.end method

.method public setIgnoringElementContentWhitespace(Z)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->_WrappedFactory:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/DocumentBuilderFactory;->setIgnoringElementContentWhitespace(Z)V

    return-void
.end method

.method public setNamespaceAware(Z)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->_WrappedFactory:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/DocumentBuilderFactory;->setNamespaceAware(Z)V

    return-void
.end method

.method public setValidating(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/jaxp/ValidatingDocumentBuilderFactory;->validation:Z

    return-void
.end method
