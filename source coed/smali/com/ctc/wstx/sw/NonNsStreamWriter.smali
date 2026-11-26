###### Class com.ctc.wstx.sw.NonNsStreamWriter (com.ctc.wstx.sw.NonNsStreamWriter)
.class public Lcom/ctc/wstx/sw/NonNsStreamWriter;
.super Lcom/ctc/wstx/sw/TypedStreamWriter;


# instance fields
.field mAttrNames:Ljava/util/TreeSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mElements:Lcom/ctc/wstx/util/StringVector;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/sw/XmlWriter;Ljava/lang/String;Lcom/ctc/wstx/api/WriterConfig;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/ctc/wstx/sw/TypedStreamWriter;-><init>(Lcom/ctc/wstx/sw/XmlWriter;Ljava/lang/String;Lcom/ctc/wstx/api/WriterConfig;)V

    new-instance p1, Lcom/ctc/wstx/util/StringVector;

    const/16 p2, 0x20

    invoke-direct {p1, p2}, Lcom/ctc/wstx/util/StringVector;-><init>(I)V

    iput-object p1, p0, Lcom/ctc/wstx/sw/NonNsStreamWriter;->mElements:Lcom/ctc/wstx/util/StringVector;

    return-void
.end method

.method private doWriteEndTag(Ljava/lang/String;Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    if-eqz v0, :cond_f

    iput-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/NonNsStreamWriter;->closeStartElement(Z)V

    :cond_f
    iget v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_19

    const-string v0, "No open start element, when trying to write end element"

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfStructure(Ljava/lang/String;)V

    :cond_19
    iget-object v0, p0, Lcom/ctc/wstx/sw/NonNsStreamWriter;->mElements:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/StringVector;->removeLast()Ljava/lang/String;

    move-result-object v0

    iget-boolean v2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    if-eqz v2, :cond_49

    if-eqz p1, :cond_49

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_49

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Mismatching close element name, \'"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\'; expected \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'."

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfStructure(Ljava/lang/String;)V

    :cond_49
    iget-boolean p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    const/4 v2, 0x3

    const-string v3, ""

    if-eqz p1, :cond_8b

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz p1, :cond_5a

    invoke-virtual {p1}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementAndAttributes()I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    :cond_5a
    iput-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    iget-object p1, p0, Lcom/ctc/wstx/sw/NonNsStreamWriter;->mAttrNames:Ljava/util/TreeSet;

    if-eqz p1, :cond_63

    invoke-virtual {p1}, Ljava/util/TreeSet;->clear()V

    :cond_63
    if-eqz p2, :cond_82

    :try_start_65
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeStartTagEmptyEnd()V

    iget-object p1, p0, Lcom/ctc/wstx/sw/NonNsStreamWriter;->mElements:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {p1}, Lcom/ctc/wstx/util/StringVector;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_77

    iput v2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    goto :goto_77

    :catch_75
    move-exception p1

    goto :goto_88

    :cond_77
    :goto_77
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz p1, :cond_a9

    invoke-virtual {p1, v0, v3, v3}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementEnd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    return-void

    :cond_82
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeStartTagEnd()V
    :try_end_87
    .catch Ljava/io/IOException; {:try_start_65 .. :try_end_87} :catch_75

    goto :goto_8b

    :goto_88
    invoke-static {p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwFromIOE(Ljava/io/IOException;)V

    :cond_8b
    :goto_8b
    :try_start_8b
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/sw/XmlWriter;->writeEndTag(Ljava/lang/String;)V
    :try_end_90
    .catch Ljava/io/IOException; {:try_start_8b .. :try_end_90} :catch_91

    goto :goto_95

    :catch_91
    move-exception p1

    invoke-static {p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwFromIOE(Ljava/io/IOException;)V

    :goto_95
    iget-object p1, p0, Lcom/ctc/wstx/sw/NonNsStreamWriter;->mElements:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {p1}, Lcom/ctc/wstx/util/StringVector;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_9f

    iput v2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    :cond_9f
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz p1, :cond_a9

    invoke-virtual {p1, v0, v3, v3}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementEnd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    :cond_a9
    return-void
.end method

.method private doWriteStartElement(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mAnyOutput:Z

    iget-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-eqz v1, :cond_d

    iget-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/sw/NonNsStreamWriter;->closeStartElement(Z)V

    goto :goto_25

    :cond_d
    iget v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    if-ne v1, v0, :cond_16

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->verifyRootElement(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_25

    :cond_16
    const/4 v2, 0x3

    if-ne v1, v2, :cond_25

    iget-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    if-eqz v1, :cond_22

    sget-object v1, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_PROLOG_SECOND_ROOT:Ljava/lang/String;

    invoke-static {v1, p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfStructure(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_22
    const/4 v1, 0x2

    iput v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    :cond_25
    :goto_25
    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v1, :cond_2e

    const-string v2, ""

    invoke-virtual {v1, p1, v2, v2}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2e
    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    iget-object v0, p0, Lcom/ctc/wstx/sw/NonNsStreamWriter;->mElements:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/StringVector;->addString(Ljava/lang/String;)V

    :try_start_35
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/XmlWriter;->writeStartTagStart(Ljava/lang/String;)V
    :try_end_3a
    .catch Ljava/io/IOException; {:try_start_35 .. :try_end_3a} :catch_3b

    return-void

    :catch_3b
    move-exception p1

    invoke-static {p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwFromIOE(Ljava/io/IOException;)V

    return-void
.end method


# virtual methods
.method public closeStartElement(Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    iget-object v0, p0, Lcom/ctc/wstx/sw/NonNsStreamWriter;->mAttrNames:Ljava/util/TreeSet;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/util/TreeSet;->clear()V

    :cond_a
    if-eqz p1, :cond_14

    :try_start_c
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0}, Lcom/ctc/wstx/sw/XmlWriter;->writeStartTagEmptyEnd()V

    goto :goto_1d

    :catch_12
    move-exception v0

    goto :goto_1a

    :cond_14
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0}, Lcom/ctc/wstx/sw/XmlWriter;->writeStartTagEnd()V
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_19} :catch_12

    goto :goto_1d

    :goto_1a
    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwFromIOE(Ljava/io/IOException;)V

    :goto_1d
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v0, :cond_27

    invoke-virtual {v0}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementAndAttributes()I

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    :cond_27
    if-eqz p1, :cond_46

    iget-object p1, p0, Lcom/ctc/wstx/sw/NonNsStreamWriter;->mElements:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {p1}, Lcom/ctc/wstx/util/StringVector;->removeLast()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/ctc/wstx/sw/NonNsStreamWriter;->mElements:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/StringVector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3a

    const/4 v0, 0x3

    iput v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mState:I

    :cond_3a
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v0, :cond_46

    const-string v1, ""

    invoke-virtual {v0, p1, v1, v1}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementEnd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mVldContent:I

    :cond_46
    return-void
.end method

.method public copyStartElement(Lcom/ctc/wstx/sr/InputElementStack;Lcom/ctc/wstx/sr/AttributeCollector;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/InputElementStack;->getLocalName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/InputElementStack;->isNamespaceAware()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/InputElementStack;->getPrefix()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1c

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1c

    const-string v3, ":"

    invoke-static {v2, v3, v0}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_1c
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/NonNsStreamWriter;->writeStartElement(Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz v1, :cond_4b

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/InputElementStack;->getCurrentNsCount()I

    move-result v1

    if-lez v1, :cond_4b

    const/4 v2, 0x0

    :goto_29
    if-ge v2, v1, :cond_4b

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/sr/InputElementStack;->getLocalNsPrefix(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3f

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_38

    goto :goto_3f

    :cond_38
    const-string v4, "xmlns:"

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_41

    :cond_3f
    :goto_3f
    const-string v3, "xml"

    :goto_41
    invoke-virtual {p1, v2}, Lcom/ctc/wstx/sr/InputElementStack;->getLocalNsURI(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Lcom/ctc/wstx/sw/NonNsStreamWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    :cond_4b
    iget-boolean p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCfgCopyDefaultAttrs:Z

    if-eqz p1, :cond_54

    invoke-virtual {p2}, Lcom/ctc/wstx/sr/AttributeCollector;->getCount()I

    move-result p1

    goto :goto_58

    :cond_54
    invoke-virtual {p2}, Lcom/ctc/wstx/sr/AttributeCollector;->getSpecifiedCount()I

    move-result p1

    :goto_58
    if-lez p1, :cond_66

    :goto_5a
    if-ge v0, p1, :cond_66

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    iget-object v2, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    invoke-virtual {p2, v0, v1, v2}, Lcom/ctc/wstx/sr/AttributeCollector;->writeAttribute(ILcom/ctc/wstx/sw/XmlWriter;Lorg/codehaus/stax2/validation/XMLValidator;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_5a

    :cond_66
    return-void
.end method

.method public getCurrentElementName()Ljavax/xml/namespace/QName;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sw/NonNsStreamWriter;->mElements:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/StringVector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    :cond_a
    new-instance v0, Ljavax/xml/namespace/QName;

    iget-object v1, p0, Lcom/ctc/wstx/sw/NonNsStreamWriter;->mElements:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/StringVector;->getLastString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljavax/xml/namespace/QName;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public getNamespaceContext()Ljavax/xml/namespace/NamespaceContext;
    .registers 2

    invoke-static {}, Lcom/ctc/wstx/util/EmptyNamespaceContext;->getInstance()Lcom/ctc/wstx/util/EmptyNamespaceContext;

    move-result-object v0

    return-object v0
.end method

.method public getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public getPrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public getTopElementDesc()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/NonNsStreamWriter;->mElements:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/StringVector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "#root"

    return-object v0

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/sw/NonNsStreamWriter;->mElements:Lcom/ctc/wstx/util/StringVector;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/StringVector;->getLastString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setDefaultNamespace(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string p1, "Can not set default namespace for non-namespace writer."

    invoke-static {p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportIllegalArg(Ljava/lang/String;)V

    return-void
.end method

.method public setNamespaceContext(Ljavax/xml/namespace/NamespaceContext;)V
    .registers 2

    const-string p1, "Can not set NamespaceContext for non-namespace writer."

    invoke-static {p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportIllegalArg(Ljava/lang/String;)V

    return-void
.end method

.method public setPrefix(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string p1, "Can not set namespace prefix for non-namespace writer."

    invoke-static {p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportIllegalArg(Ljava/lang/String;)V

    return-void
.end method

.method public validateQNamePrefix(Ljavax/xml/namespace/QName;)Ljava/lang/String;
    .registers 2

    invoke-virtual {p1}, Ljavax/xml/namespace/QName;->getPrefix()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public writeAttribute(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-nez v0, :cond_d

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    if-eqz v0, :cond_d

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_ATTR_NO_ELEM:Ljava/lang/String;

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfStructure(Ljava/lang/String;)V

    :cond_d
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckAttrs:Z

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/ctc/wstx/sw/NonNsStreamWriter;->mAttrNames:Ljava/util/TreeSet;

    if-nez v0, :cond_1c

    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/sw/NonNsStreamWriter;->mAttrNames:Ljava/util/TreeSet;

    :cond_1c
    iget-object v0, p0, Lcom/ctc/wstx/sw/NonNsStreamWriter;->mAttrNames:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3a

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Trying to write attribute \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' twice"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfAttr(Ljava/lang/String;)V

    :cond_3a
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v0, :cond_43

    const-string v1, ""

    invoke-virtual {v0, p1, v1, v1, p2}, Lorg/codehaus/stax2/validation/XMLValidator;->validateAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    :cond_43
    :try_start_43
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/sw/XmlWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_43 .. :try_end_48} :catch_49

    return-void

    :catch_49
    move-exception p1

    invoke-static {p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwFromIOE(Ljava/io/IOException;)V

    return-void
.end method

.method public writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p2, p3}, Lcom/ctc/wstx/sw/NonNsStreamWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p3, p4}, Lcom/ctc/wstx/sw/NonNsStreamWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public writeDefaultNamespace(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string p1, "Can not call writeDefaultNamespace namespaces with non-namespace writer."

    invoke-static {p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportIllegalMethod(Ljava/lang/String;)V

    return-void
.end method

.method public writeEmptyElement(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/NonNsStreamWriter;->doWriteStartElement(Ljava/lang/String;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    return-void
.end method

.method public writeEmptyElement(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/NonNsStreamWriter;->writeEmptyElement(Ljava/lang/String;)V

    return-void
.end method

.method public writeEmptyElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/NonNsStreamWriter;->writeEmptyElement(Ljava/lang/String;)V

    return-void
.end method

.method public writeEndElement()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    iget-boolean v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCfgAutomaticEmptyElems:Z

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/sw/NonNsStreamWriter;->doWriteEndTag(Ljava/lang/String;Z)V

    return-void
.end method

.method public writeEndElement(Ljavax/xml/namespace/QName;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    if-eqz v0, :cond_9

    invoke-virtual {p1}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object p1

    goto :goto_a

    :cond_9
    const/4 p1, 0x0

    :goto_a
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCfgAutomaticEmptyElems:Z

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/sw/NonNsStreamWriter;->doWriteEndTag(Ljava/lang/String;Z)V

    return-void
.end method

.method public writeFullEndElement()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/sw/NonNsStreamWriter;->doWriteEndTag(Ljava/lang/String;Z)V

    return-void
.end method

.method public writeNamespace(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string p1, "Can not set write namespaces with non-namespace writer."

    invoke-static {p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportIllegalMethod(Ljava/lang/String;)V

    return-void
.end method

.method public writeStartElement(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/ctc/wstx/sw/NonNsStreamWriter;->doWriteStartElement(Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mEmptyElement:Z

    return-void
.end method

.method public writeStartElement(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/NonNsStreamWriter;->writeStartElement(Ljava/lang/String;)V

    return-void
.end method

.method public writeStartElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/NonNsStreamWriter;->writeStartElement(Ljava/lang/String;)V

    return-void
.end method

.method public writeStartElement(Ljavax/xml/stream/events/StartElement;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-interface {p1}, Ljavax/xml/stream/events/StartElement;->getName()Ljavax/xml/namespace/QName;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/NonNsStreamWriter;->writeStartElement(Ljava/lang/String;)V

    invoke-interface {p1}, Ljavax/xml/stream/events/StartElement;->getAttributes()Ljava/util/Iterator;

    move-result-object p1

    :goto_f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/xml/stream/events/Attribute;

    invoke-interface {v0}, Ljavax/xml/stream/events/Attribute;->getName()Ljavax/xml/namespace/QName;

    move-result-object v1

    invoke-virtual {v1}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0}, Ljavax/xml/stream/events/Attribute;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/sw/NonNsStreamWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_f

    :cond_2b
    return-void
.end method

.method public writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-nez p1, :cond_d

    iget-boolean p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckStructure:Z

    if-eqz p1, :cond_d

    sget-object p1, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_ATTR_NO_ELEM:Ljava/lang/String;

    invoke-static {p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfStructure(Ljava/lang/String;)V

    :cond_d
    iget-boolean p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCheckAttrs:Z

    if-eqz p1, :cond_3a

    iget-object p1, p0, Lcom/ctc/wstx/sw/NonNsStreamWriter;->mAttrNames:Ljava/util/TreeSet;

    if-nez p1, :cond_1c

    new-instance p1, Ljava/util/TreeSet;

    invoke-direct {p1}, Ljava/util/TreeSet;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/sw/NonNsStreamWriter;->mAttrNames:Ljava/util/TreeSet;

    :cond_1c
    iget-object p1, p0, Lcom/ctc/wstx/sw/NonNsStreamWriter;->mAttrNames:Ljava/util/TreeSet;

    invoke-virtual {p1, p3}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3a

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Trying to write attribute \'"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\' twice"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->reportNwfAttr(Ljava/lang/String;)V

    :cond_3a
    :try_start_3a
    iget-object v5, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-nez v5, :cond_47

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p1, p3, p4}, Lcom/ctc/wstx/sw/XmlWriter;->writeTypedAttribute(Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void

    :catch_44
    move-exception v0

    move-object p1, v0

    goto :goto_55

    :cond_47
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->getCopyBuffer()[C

    move-result-object v6

    const/4 v1, 0x0

    const/4 v3, 0x0

    move-object v2, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v6}, Lcom/ctc/wstx/sw/XmlWriter;->writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;Lorg/codehaus/stax2/validation/XMLValidator;[C)V
    :try_end_54
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_54} :catch_44

    return-void

    :goto_55
    invoke-static {p1}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwFromIOE(Ljava/io/IOException;)V

    return-void
.end method
