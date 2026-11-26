###### Class com.ctc.wstx.shaded.msv_core.verifier.jaxp.DocumentBuilderFactoryImpl (com.ctc.wstx.shaded.msv_core.verifier.jaxp.DocumentBuilderFactoryImpl)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;
.super Ljavax/xml/parsers/DocumentBuilderFactory;


# instance fields
.field private final core:Ljavax/xml/parsers/DocumentBuilderFactory;

.field private final jarvFactory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

.field private schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;-><init>(Ljavax/xml/parsers/DocumentBuilderFactory;)V

    return-void
.end method

.method public constructor <init>(Ljavax/xml/parsers/DocumentBuilderFactory;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;-><init>(Ljavax/xml/parsers/DocumentBuilderFactory;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)V

    return-void
.end method

.method public constructor <init>(Ljavax/xml/parsers/DocumentBuilderFactory;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)V
    .registers 3

    invoke-direct {p0}, Ljavax/xml/parsers/DocumentBuilderFactory;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->core:Ljavax/xml/parsers/DocumentBuilderFactory;

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/TheFactoryImpl;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/TheFactoryImpl;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->jarvFactory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    return-void
.end method


# virtual methods
.method public getAttribute(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    const-string v0, "http://www.sun.com/xmlns/msv/features/panicMode"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    :try_start_8
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->jarvFactory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->isFeature(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_15

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :catch_13
    move-exception p1

    goto :goto_18

    :cond_15
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;
    :try_end_17
    .catch Lorg/xml/sax/SAXException; {:try_start_8 .. :try_end_17} :catch_13

    return-object p1

    :goto_18
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Lorg/xml/sax/SAXException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_22
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->core:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/DocumentBuilderFactory;->getAttribute(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getFeature(Ljava/lang/String;)Z
    .registers 2

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public isCoalescing()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->core:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->isCoalescing()Z

    move-result v0

    return v0
.end method

.method public isExpandEntityReference()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->core:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->isExpandEntityReferences()Z

    move-result v0

    return v0
.end method

.method public isIgnoringComments()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->core:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->isIgnoringComments()Z

    move-result v0

    return v0
.end method

.method public isIgnoringElementContentWhitespace()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->core:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->isIgnoringElementContentWhitespace()Z

    move-result v0

    return v0
.end method

.method public isNamespaceAware()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->core:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->isNamespaceAware()Z

    move-result v0

    return v0
.end method

.method public isValidating()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->core:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->isValidating()Z

    move-result v0

    return v0
.end method

.method public newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/parsers/ParserConfigurationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->core:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v0

    return-object v0

    :cond_b
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->core:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v1}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderImpl;-><init>(Ljavax/xml/parsers/DocumentBuilder;Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;)V

    return-object v0
.end method

.method public setAttribute(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6

    const-string v0, "unrecognized value type: "

    const-string v1, "http://www.sun.com/xmlns/msv/features/panicMode"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    :try_start_a
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->jarvFactory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

    move-object v2, p2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v1, p1, v2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->setFeature(Ljava/lang/String;Z)V
    :try_end_16
    .catch Lorg/xml/sax/SAXException; {:try_start_a .. :try_end_16} :catch_17

    goto :goto_22

    :catch_17
    move-exception p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Lorg/xml/sax/SAXException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_22
    :goto_22
    const-string v1, "http://www.sun.com/xml/msv/schema"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8d

    :try_start_2a
    instance-of p1, p2, Ljava/lang/String;

    if-eqz p1, :cond_3b

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->jarvFactory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->compileSchema(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    return-void

    :catch_39
    move-exception p1

    goto :goto_83

    :cond_3b
    instance-of p1, p2, Ljava/io/File;

    if-eqz p1, :cond_4a

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->jarvFactory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

    check-cast p2, Ljava/io/File;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->compileSchema(Ljava/io/File;)Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    return-void

    :cond_4a
    instance-of p1, p2, Lorg/xml/sax/InputSource;

    if-eqz p1, :cond_59

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->jarvFactory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

    check-cast p2, Lorg/xml/sax/InputSource;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->compileSchema(Lorg/xml/sax/InputSource;)Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    return-void

    :cond_59
    instance-of p1, p2, Ljava/io/InputStream;

    if-eqz p1, :cond_68

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->jarvFactory:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;

    check-cast p2, Ljava/io/InputStream;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->compileSchema(Ljava/io/InputStream;)Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    return-void

    :cond_68
    instance-of p1, p2, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    if-eqz p1, :cond_71

    check-cast p2, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;

    return-void

    :cond_71
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_83
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_83} :catch_39

    :goto_83
    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_8d
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->core:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0, p1, p2}, Ljavax/xml/parsers/DocumentBuilderFactory;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setCoalescing(Z)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->core:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/DocumentBuilderFactory;->setCoalescing(Z)V

    return-void
.end method

.method public setExpandEntityReference(Z)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->core:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/DocumentBuilderFactory;->setExpandEntityReferences(Z)V

    return-void
.end method

.method public setFeature(Ljava/lang/String;Z)V
    .registers 3

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public setIgnoringComments(Z)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->core:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/DocumentBuilderFactory;->setIgnoringComments(Z)V

    return-void
.end method

.method public setIgnoringElementContentWhitespace(Z)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->core:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/DocumentBuilderFactory;->setIgnoringElementContentWhitespace(Z)V

    return-void
.end method

.method public setNamespaceAware(Z)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->core:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/DocumentBuilderFactory;->setNamespaceAware(Z)V

    return-void
.end method

.method public setValidating(Z)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jaxp/DocumentBuilderFactoryImpl;->core:Ljavax/xml/parsers/DocumentBuilderFactory;

    invoke-virtual {v0, p1}, Ljavax/xml/parsers/DocumentBuilderFactory;->setValidating(Z)V

    return-void
.end method
