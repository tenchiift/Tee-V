###### Class com.ctc.wstx.sax.WstxSAXParserFactory (com.ctc.wstx.sax.WstxSAXParserFactory)
.class public Lcom/ctc/wstx/sax/WstxSAXParserFactory;
.super Ljavax/xml/parsers/SAXParserFactory;


# instance fields
.field protected mFeatNsPrefixes:Z

.field protected final mStaxFactory:Lcom/ctc/wstx/stax/WstxInputFactory;


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lcom/ctc/wstx/stax/WstxInputFactory;

    invoke-direct {v0}, Lcom/ctc/wstx/stax/WstxInputFactory;-><init>()V

    invoke-direct {p0, v0}, Lcom/ctc/wstx/sax/WstxSAXParserFactory;-><init>(Lcom/ctc/wstx/stax/WstxInputFactory;)V

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParserFactory;->mStaxFactory:Lcom/ctc/wstx/stax/WstxInputFactory;

    invoke-virtual {v0}, Lcom/ctc/wstx/stax/WstxInputFactory;->getConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/api/ReaderConfig;->doReplaceEntityRefs(Z)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/stax/WstxInputFactory;)V
    .registers 3

    invoke-direct {p0}, Ljavax/xml/parsers/SAXParserFactory;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/sax/WstxSAXParserFactory;->mFeatNsPrefixes:Z

    iput-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParserFactory;->mStaxFactory:Lcom/ctc/wstx/stax/WstxInputFactory;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljavax/xml/parsers/SAXParserFactory;->setNamespaceAware(Z)V

    return-void
.end method


# virtual methods
.method public getFeature(Ljava/lang/String;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;,
            Lorg/xml/sax/SAXNotSupportedException;
        }
    .end annotation

    invoke-static {p1}, Lcom/ctc/wstx/sax/SAXFeature;->findByUri(Ljava/lang/String;)Lcom/ctc/wstx/sax/SAXFeature;

    move-result-object v0

    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->EXTERNAL_GENERAL_ENTITIES:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_13

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParserFactory;->mStaxFactory:Lcom/ctc/wstx/stax/WstxInputFactory;

    invoke-virtual {p1}, Lcom/ctc/wstx/stax/WstxInputFactory;->getConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->willSupportExternalEntities()Z

    move-result p1

    return p1

    :cond_13
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->EXTERNAL_PARAMETER_ENTITIES:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_22

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParserFactory;->mStaxFactory:Lcom/ctc/wstx/stax/WstxInputFactory;

    invoke-virtual {p1}, Lcom/ctc/wstx/stax/WstxInputFactory;->getConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->willSupportExternalEntities()Z

    move-result p1

    return p1

    :cond_22
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->IS_STANDALONE:Lcom/ctc/wstx/sax/SAXFeature;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_28

    return v2

    :cond_28
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->LEXICAL_HANDLER_PARAMETER_ENTITIES:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_2d

    return v2

    :cond_2d
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->NAMESPACES:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_3c

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParserFactory;->mStaxFactory:Lcom/ctc/wstx/stax/WstxInputFactory;

    invoke-virtual {p1}, Lcom/ctc/wstx/stax/WstxInputFactory;->getConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->willSupportNamespaces()Z

    move-result p1

    return p1

    :cond_3c
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->NAMESPACE_PREFIXES:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_43

    iget-boolean p1, p0, Lcom/ctc/wstx/sax/WstxSAXParserFactory;->mFeatNsPrefixes:Z

    return p1

    :cond_43
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->RESOLVE_DTD_URIS:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_48

    return v2

    :cond_48
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->STRING_INTERNING:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_57

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParserFactory;->mStaxFactory:Lcom/ctc/wstx/stax/WstxInputFactory;

    invoke-virtual {p1}, Lcom/ctc/wstx/stax/WstxInputFactory;->getConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->willInternNames()Z

    move-result p1

    return p1

    :cond_57
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->UNICODE_NORMALIZATION_CHECKING:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_5c

    return v2

    :cond_5c
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->USE_ATTRIBUTES2:Lcom/ctc/wstx/sax/SAXFeature;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_62

    return v2

    :cond_62
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->USE_LOCATOR2:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_67

    return v2

    :cond_67
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->USE_ENTITY_RESOLVER2:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_6c

    return v2

    :cond_6c
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->VALIDATION:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_7b

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParserFactory;->mStaxFactory:Lcom/ctc/wstx/stax/WstxInputFactory;

    invoke-virtual {p1}, Lcom/ctc/wstx/stax/WstxInputFactory;->getConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->willValidateWithDTD()Z

    move-result p1

    return p1

    :cond_7b
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->XMLNS_URIS:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_80

    return v2

    :cond_80
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->XML_1_1:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_85

    return v2

    :cond_85
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->JDK_SECURE_PROCESSING:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_94

    iget-object p1, p0, Lcom/ctc/wstx/sax/WstxSAXParserFactory;->mStaxFactory:Lcom/ctc/wstx/stax/WstxInputFactory;

    invoke-virtual {p1}, Lcom/ctc/wstx/stax/WstxInputFactory;->getConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->willProcessSecurely()Z

    move-result p1

    return p1

    :cond_94
    new-instance v0, Lorg/xml/sax/SAXNotRecognizedException;

    const-string v1, "Feature \'"

    const-string v2, "\' not recognized"

    invoke-static {v1, p1, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/xml/sax/SAXNotRecognizedException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public newSAXParser()Ljavax/xml/parsers/SAXParser;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/sax/WstxSAXParser;

    iget-object v1, p0, Lcom/ctc/wstx/sax/WstxSAXParserFactory;->mStaxFactory:Lcom/ctc/wstx/stax/WstxInputFactory;

    iget-boolean v2, p0, Lcom/ctc/wstx/sax/WstxSAXParserFactory;->mFeatNsPrefixes:Z

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/sax/WstxSAXParser;-><init>(Lcom/ctc/wstx/stax/WstxInputFactory;Z)V

    return-object v0
.end method

.method public setFeature(Ljava/lang/String;Z)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;,
            Lorg/xml/sax/SAXNotSupportedException;
        }
    .end annotation

    invoke-static {p1}, Lcom/ctc/wstx/sax/SAXFeature;->findByUri(Ljava/lang/String;)Lcom/ctc/wstx/sax/SAXFeature;

    move-result-object v0

    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->EXTERNAL_GENERAL_ENTITIES:Lcom/ctc/wstx/sax/SAXFeature;

    const-string v2, "Feature \'"

    const/4 v3, 0x0

    if-ne v0, v1, :cond_16

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParserFactory;->mStaxFactory:Lcom/ctc/wstx/stax/WstxInputFactory;

    invoke-virtual {v0}, Lcom/ctc/wstx/stax/WstxInputFactory;->getConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/ctc/wstx/api/ReaderConfig;->doSupportExternalEntities(Z)V

    goto/16 :goto_86

    :cond_16
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->EXTERNAL_PARAMETER_ENTITIES:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_1c

    goto/16 :goto_86

    :cond_1c
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->IS_STANDALONE:Lcom/ctc/wstx/sax/SAXFeature;

    const/4 v4, 0x1

    if-ne v0, v1, :cond_25

    :goto_21
    const/4 v0, 0x0

    const/4 v3, 0x1

    goto/16 :goto_87

    :cond_25
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->LEXICAL_HANDLER_PARAMETER_ENTITIES:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_2b

    goto/16 :goto_86

    :cond_2b
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->NAMESPACES:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_39

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParserFactory;->mStaxFactory:Lcom/ctc/wstx/stax/WstxInputFactory;

    invoke-virtual {v0}, Lcom/ctc/wstx/stax/WstxInputFactory;->getConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/ctc/wstx/api/ReaderConfig;->doSupportNamespaces(Z)V

    goto :goto_86

    :cond_39
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->NAMESPACE_PREFIXES:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_40

    iput-boolean p2, p0, Lcom/ctc/wstx/sax/WstxSAXParserFactory;->mFeatNsPrefixes:Z

    goto :goto_86

    :cond_40
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->RESOLVE_DTD_URIS:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_45

    goto :goto_86

    :cond_45
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->STRING_INTERNING:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_4c

    :goto_49
    xor-int/lit8 v0, p2, 0x1

    goto :goto_87

    :cond_4c
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->UNICODE_NORMALIZATION_CHECKING:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_52

    move v0, p2

    goto :goto_87

    :cond_52
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->USE_ATTRIBUTES2:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_57

    goto :goto_21

    :cond_57
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->USE_LOCATOR2:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_5c

    goto :goto_21

    :cond_5c
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->USE_ENTITY_RESOLVER2:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_61

    goto :goto_21

    :cond_61
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->VALIDATION:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_6f

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParserFactory;->mStaxFactory:Lcom/ctc/wstx/stax/WstxInputFactory;

    invoke-virtual {v0}, Lcom/ctc/wstx/stax/WstxInputFactory;->getConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/ctc/wstx/api/ReaderConfig;->doValidateWithDTD(Z)V

    goto :goto_86

    :cond_6f
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->XMLNS_URIS:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_74

    goto :goto_49

    :cond_74
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->XML_1_1:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_79

    goto :goto_21

    :cond_79
    sget-object v1, Lcom/ctc/wstx/sax/SAXFeature;->JDK_SECURE_PROCESSING:Lcom/ctc/wstx/sax/SAXFeature;

    if-ne v0, v1, :cond_b9

    iget-object v0, p0, Lcom/ctc/wstx/sax/WstxSAXParserFactory;->mStaxFactory:Lcom/ctc/wstx/stax/WstxInputFactory;

    invoke-virtual {v0}, Lcom/ctc/wstx/stax/WstxInputFactory;->getConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/ctc/wstx/api/ReaderConfig;->doProcessSecurely(Z)V

    :goto_86
    const/4 v0, 0x0

    :goto_87
    if-nez v3, :cond_ad

    if-nez v0, :cond_8c

    return-void

    :cond_8c
    new-instance v0, Lorg/xml/sax/SAXNotSupportedException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Trying to set invalid value for feature \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\', \'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/xml/sax/SAXNotSupportedException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_ad
    new-instance p2, Lorg/xml/sax/SAXNotSupportedException;

    const-string v0, "\' is read-only, can not be modified"

    invoke-static {v2, p1, v0}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/xml/sax/SAXNotSupportedException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_b9
    new-instance p2, Lorg/xml/sax/SAXNotRecognizedException;

    const-string v0, "\' not recognized"

    invoke-static {v2, p1, v0}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/xml/sax/SAXNotRecognizedException;-><init>(Ljava/lang/String;)V

    throw p2
.end method
