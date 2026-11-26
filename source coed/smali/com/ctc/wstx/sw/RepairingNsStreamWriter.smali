###### Class com.ctc.wstx.sw.RepairingNsStreamWriter (com.ctc.wstx.sw.RepairingNsStreamWriter)
.class public final Lcom/ctc/wstx/sw/RepairingNsStreamWriter;
.super Lcom/ctc/wstx/sw/BaseNsStreamWriter;


# instance fields
.field protected mAutoNsSeq:[I

.field protected final mAutomaticNsPrefix:Ljava/lang/String;

.field protected mSuggestedDefNs:Ljava/lang/String;

.field protected mSuggestedPrefixes:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/sw/XmlWriter;Ljava/lang/String;Lcom/ctc/wstx/api/WriterConfig;)V
    .registers 5

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;-><init>(Lcom/ctc/wstx/sw/XmlWriter;Ljava/lang/String;Lcom/ctc/wstx/api/WriterConfig;Z)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mAutoNsSeq:[I

    iput-object p1, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mSuggestedDefNs:Ljava/lang/String;

    iput-object p1, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mSuggestedPrefixes:Ljava/util/HashMap;

    invoke-virtual {p3}, Lcom/ctc/wstx/api/WriterConfig;->getAutomaticNsPrefix()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mAutomaticNsPrefix:Ljava/lang/String;

    return-void
.end method

.method private final validateElemPrefix(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/sw/SimpleOutputElement;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_13

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_13

    :cond_a
    const/4 v1, 0x1

    invoke-virtual {p3, p1, p2, v1}, Lcom/ctc/wstx/sw/OutputElementBase;->isPrefixValid(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p2

    if-ne p2, v1, :cond_12

    return-object p1

    :cond_12
    return-object v0

    :cond_13
    :goto_13
    invoke-virtual {p3}, Lcom/ctc/wstx/sw/OutputElementBase;->getDefaultNsUri()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_21

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_20

    goto :goto_21

    :cond_20
    return-object v0

    :cond_21
    :goto_21
    const-string p1, ""

    return-object p1
.end method


# virtual methods
.method public final copyStartElement(Lcom/ctc/wstx/sr/InputElementStack;Lcom/ctc/wstx/sr/AttributeCollector;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/InputElementStack;->getPrefix()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/InputElementStack;->getNsURI()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/InputElementStack;->getLocalName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2, v1}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->writeStartElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/ctc/wstx/sr/InputElementStack;->getCurrentNsCount()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_27

    const/4 v2, 0x0

    :goto_17
    if-ge v2, v0, :cond_27

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/sr/InputElementStack;->getLocalNsPrefix(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/sr/InputElementStack;->getLocalNsURI(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->writeNamespace(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_27
    iget-boolean p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mCfgCopyDefaultAttrs:Z

    if-eqz p1, :cond_30

    invoke-virtual {p2}, Lcom/ctc/wstx/sr/AttributeCollector;->getCount()I

    move-result p1

    goto :goto_34

    :cond_30
    invoke-virtual {p2}, Lcom/ctc/wstx/sr/AttributeCollector;->getSpecifiedCount()I

    move-result p1

    :goto_34
    if-lez p1, :cond_76

    :goto_36
    if-ge v1, p1, :cond_76

    invoke-virtual {p2, v1}, Lcom/ctc/wstx/sr/AttributeCollector;->getURI(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v1}, Lcom/ctc/wstx/sr/AttributeCollector;->getPrefix(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4f

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_49

    goto :goto_4f

    :cond_49
    iget-object v3, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {p0, v2, v0, v3}, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->findOrCreateAttrPrefix(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/sw/SimpleOutputElement;)Ljava/lang/String;

    move-result-object v2

    :cond_4f
    :goto_4f
    if-eqz v2, :cond_66

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_58

    goto :goto_66

    :cond_58
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p2, v1}, Lcom/ctc/wstx/sr/AttributeCollector;->getLocalName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v1}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v2, v3, v4}, Lcom/ctc/wstx/sw/XmlWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_73

    :cond_66
    :goto_66
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mWriter:Lcom/ctc/wstx/sw/XmlWriter;

    invoke-virtual {p2, v1}, Lcom/ctc/wstx/sr/AttributeCollector;->getLocalName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v1}, Lcom/ctc/wstx/sr/AttributeCollector;->getValue(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/ctc/wstx/sw/XmlWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    :goto_73
    add-int/lit8 v1, v1, 0x1

    goto :goto_36

    :cond_76
    return-void
.end method

.method public doSetPrefix(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p2, :cond_1c

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_1c

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mSuggestedPrefixes:Ljava/util/HashMap;

    if-nez v0, :cond_16

    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mSuggestedPrefixes:Ljava/util/HashMap;

    :cond_16
    iget-object v0, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mSuggestedPrefixes:Ljava/util/HashMap;

    invoke-virtual {v0, p2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_1c
    :goto_1c
    iget-object p2, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mSuggestedPrefixes:Ljava/util/HashMap;

    if-eqz p2, :cond_44

    invoke-virtual {p2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_28
    :goto_28
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_44

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {p2}, Ljava/util/Iterator;->remove()V

    goto :goto_28

    :cond_44
    return-void
.end method

.method public final findElemPrefix(Ljava/lang/String;Lcom/ctc/wstx/sw/SimpleOutputElement;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p1, :cond_10

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_10

    :cond_9
    iget-object p2, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/sw/OutputElementBase;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_10
    :goto_10
    invoke-virtual {p2}, Lcom/ctc/wstx/sw/OutputElementBase;->getDefaultNsUri()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1e

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_1e

    const/4 p1, 0x0

    return-object p1

    :cond_1e
    const-string p1, ""

    return-object p1
.end method

.method public final findOrCreateAttrPrefix(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/sw/SimpleOutputElement;)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_60

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_60

    :cond_a
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_1e

    invoke-virtual {p3, p1, p2, v1}, Lcom/ctc/wstx/sw/OutputElementBase;->isPrefixValid(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v3

    if-ne v3, v2, :cond_15

    return-object p1

    :cond_15
    if-nez v3, :cond_1e

    invoke-virtual {p3, p1, p2}, Lcom/ctc/wstx/sw/OutputElementBase;->addPrefix(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteNamespace(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_1e
    invoke-virtual {p3, p2}, Lcom/ctc/wstx/sw/OutputElementBase;->getExplicitPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_25

    return-object v3

    :cond_25
    if-eqz p1, :cond_28

    goto :goto_34

    :cond_28
    iget-object p1, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mSuggestedPrefixes:Ljava/util/HashMap;

    if-eqz p1, :cond_33

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_34

    :cond_33
    move-object p1, v3

    :goto_34
    if-eqz p1, :cond_43

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_44

    invoke-virtual {p3, p1}, Lcom/ctc/wstx/sw/OutputElementBase;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_43

    goto :goto_44

    :cond_43
    move-object v0, p1

    :cond_44
    :goto_44
    if-nez v0, :cond_5a

    iget-object p1, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mAutoNsSeq:[I

    if-nez p1, :cond_50

    new-array p1, v2, [I

    iput-object p1, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mAutoNsSeq:[I

    aput v2, p1, v1

    :cond_50
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    iget-object v0, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mAutomaticNsPrefix:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mAutoNsSeq:[I

    invoke-virtual {p1, v0, p2, v1}, Lcom/ctc/wstx/sw/OutputElementBase;->generateMapping(Ljava/lang/String;Ljava/lang/String;[I)Ljava/lang/String;

    move-result-object v0

    :cond_5a
    invoke-virtual {p3, v0, p2}, Lcom/ctc/wstx/sw/OutputElementBase;->addPrefix(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0, p2}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteNamespace(Ljava/lang/String;Ljava/lang/String;)V

    :cond_60
    :goto_60
    return-object v0
.end method

.method public final generateElemPrefix(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/sw/SimpleOutputElement;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string v0, ""

    if-eqz p2, :cond_3b

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_b

    goto :goto_3b

    :cond_b
    if-nez p1, :cond_3a

    iget-object p1, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mSuggestedDefNs:Ljava/lang/String;

    if-eqz p1, :cond_18

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    return-object v0

    :cond_18
    iget-object p1, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mSuggestedPrefixes:Ljava/util/HashMap;

    if-nez p1, :cond_1e

    const/4 p1, 0x0

    goto :goto_24

    :cond_1e
    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :goto_24
    if-nez p1, :cond_3a

    iget-object p1, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mAutoNsSeq:[I

    if-nez p1, :cond_32

    const/4 p1, 0x1

    new-array v0, p1, [I

    iput-object v0, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mAutoNsSeq:[I

    const/4 v1, 0x0

    aput p1, v0, v1

    :cond_32
    iget-object p1, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mAutomaticNsPrefix:Ljava/lang/String;

    iget-object v0, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mAutoNsSeq:[I

    invoke-virtual {p3, p1, p2, v0}, Lcom/ctc/wstx/sw/OutputElementBase;->generateMapping(Ljava/lang/String;Ljava/lang/String;[I)Ljava/lang/String;

    move-result-object p1

    :cond_3a
    return-object p1

    :cond_3b
    :goto_3b
    return-object v0
.end method

.method public setDefaultNamespace(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    :cond_8
    const/4 p1, 0x0

    :cond_9
    iput-object p1, p0, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->mSuggestedDefNs:Ljava/lang/String;

    return-void
.end method

.method public validateQNamePrefix(Ljavax/xml/namespace/QName;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p1}, Ljavax/xml/namespace/QName;->getNamespaceURI()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljavax/xml/namespace/QName;->getPrefix()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-direct {p0, p1, v0, v1}, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->validateElemPrefix(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/sw/SimpleOutputElement;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2b

    if-nez p1, :cond_14

    const-string p1, ""

    :cond_14
    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {p0, p1, v0, v1}, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->generateElemPrefix(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/sw/SimpleOutputElement;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_27

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_23

    goto :goto_27

    :cond_23
    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->writeNamespace(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_27
    :goto_27
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->writeDefaultNamespace(Ljava/lang/String;)V

    return-object p1

    :cond_2b
    return-object v1
.end method

.method public writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-nez v0, :cond_9

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_ATTR_NO_ELEM:Ljava/lang/String;

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;)V

    :cond_9
    const/4 v0, 0x0

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {p0, v0, p1, v1}, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->findOrCreateAttrPrefix(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/sw/SimpleOutputElement;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p2, p1, v0, p3}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteAttr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-nez v0, :cond_9

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->WERR_ATTR_NO_ELEM:Ljava/lang/String;

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;)V

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {p0, p1, p2, v0}, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->findOrCreateAttrPrefix(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/sw/SimpleOutputElement;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p3, p2, p1, p4}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteAttr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public writeDefaultNamespace(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-nez v0, :cond_9

    const-string v0, "Trying to write a namespace declaration when there is no open start element."

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;)V

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0}, Lcom/ctc/wstx/sw/SimpleOutputElement;->getPrefix()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1f

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/SimpleOutputElement;->setDefaultNsUri(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteDefaultNs(Ljava/lang/String;)V

    :cond_1f
    return-void
.end method

.method public writeNamespace(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p1, :cond_24

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_24

    :cond_9
    iget-boolean v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mStartElementOpen:Z

    if-nez v0, :cond_12

    const-string v0, "Trying to write a namespace declaration when there is no open start element."

    invoke-static {v0}, Lcom/ctc/wstx/sw/BaseStreamWriter;->throwOutputError(Ljava/lang/String;)V

    :cond_12
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, v1}, Lcom/ctc/wstx/sw/OutputElementBase;->isPrefixValid(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/sw/OutputElementBase;->addPrefix(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteNamespace(Ljava/lang/String;Ljava/lang/String;)V

    :cond_23
    return-void

    :cond_24
    :goto_24
    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->writeDefaultNamespace(Ljava/lang/String;)V

    return-void
.end method

.method public writeStartElement(Ljavax/xml/stream/events/StartElement;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-interface {p1}, Ljavax/xml/stream/events/StartElement;->getName()Ljavax/xml/namespace/QName;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getPrefix()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getNamespaceURI()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v2, v0}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->writeStartElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1}, Ljavax/xml/stream/events/StartElement;->getAttributes()Ljava/util/Iterator;

    move-result-object p1

    :goto_17
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/xml/stream/events/Attribute;

    invoke-interface {v0}, Ljavax/xml/stream/events/Attribute;->getName()Ljavax/xml/namespace/QName;

    move-result-object v1

    invoke-virtual {v1}, Ljavax/xml/namespace/QName;->getPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljavax/xml/namespace/QName;->getNamespaceURI()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0}, Ljavax/xml/stream/events/Attribute;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v2, v3, v1, v0}, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_17

    :cond_3b
    return-void
.end method

.method public writeStartOrEmpty(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->checkStartElement(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {p0, p2, v0}, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->findElemPrefix(Ljava/lang/String;Lcom/ctc/wstx/sw/SimpleOutputElement;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mOutputElemPool:Lcom/ctc/wstx/sw/SimpleOutputElement;

    if-eqz v1, :cond_20

    iget-object v2, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v1, v2, v0, p1, p2}, Lcom/ctc/wstx/sw/SimpleOutputElement;->reuseAsChild(Lcom/ctc/wstx/sw/SimpleOutputElement;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/sw/SimpleOutputElement;

    move-result-object v2

    iput-object v2, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mOutputElemPool:Lcom/ctc/wstx/sw/SimpleOutputElement;

    iget v2, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mPoolSize:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mPoolSize:I

    iput-object v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    goto :goto_28

    :cond_20
    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v1, v0, p1, p2}, Lcom/ctc/wstx/sw/SimpleOutputElement;->createChild(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/sw/SimpleOutputElement;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    :goto_28
    if-eqz v0, :cond_35

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v1, :cond_31

    invoke-virtual {v1, p1, p2, v0}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_31
    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteStartTag(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_35
    const/4 v0, 0x0

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {p0, v0, p2, v1}, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->generateElemPrefix(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/sw/SimpleOutputElement;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v1, :cond_43

    invoke-virtual {v1, p1, p2, v0}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_43
    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/sw/SimpleOutputElement;->setPrefix(Ljava/lang/String;)V

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteStartTag(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_5d

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_54

    goto :goto_5d

    :cond_54
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {p1, v0, p2}, Lcom/ctc/wstx/sw/OutputElementBase;->addPrefix(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0, p2}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteNamespace(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_5d
    :goto_5d
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/sw/SimpleOutputElement;->setDefaultNsUri(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteDefaultNs(Ljava/lang/String;)V

    return-void
.end method

.method public writeStartOrEmpty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p2, p1}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->checkStartElement(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-direct {p0, p1, p3, v0}, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->validateElemPrefix(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/sw/SimpleOutputElement;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_33

    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz p1, :cond_12

    invoke-virtual {p1, p2, p3, v0}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mOutputElemPool:Lcom/ctc/wstx/sw/SimpleOutputElement;

    if-eqz p1, :cond_27

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {p1, v1, v0, p2, p3}, Lcom/ctc/wstx/sw/SimpleOutputElement;->reuseAsChild(Lcom/ctc/wstx/sw/SimpleOutputElement;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/sw/SimpleOutputElement;

    move-result-object p3

    iput-object p3, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mOutputElemPool:Lcom/ctc/wstx/sw/SimpleOutputElement;

    iget p3, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mPoolSize:I

    add-int/lit8 p3, p3, -0x1

    iput p3, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mPoolSize:I

    iput-object p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    goto :goto_2f

    :cond_27
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {p1, v0, p2, p3}, Lcom/ctc/wstx/sw/SimpleOutputElement;->createChild(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/sw/SimpleOutputElement;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    :goto_2f
    invoke-virtual {p0, v0, p2}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteStartTag(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_33
    if-nez p1, :cond_37

    const-string p1, ""

    :cond_37
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {p0, p1, p3, v0}, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->generateElemPrefix(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/sw/SimpleOutputElement;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseStreamWriter;->mValidator:Lorg/codehaus/stax2/validation/XMLValidator;

    if-eqz v0, :cond_44

    invoke-virtual {v0, p2, p3, p1}, Lorg/codehaus/stax2/validation/XMLValidator;->validateElementStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_44
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mOutputElemPool:Lcom/ctc/wstx/sw/SimpleOutputElement;

    if-eqz v0, :cond_59

    iget-object v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/ctc/wstx/sw/SimpleOutputElement;->reuseAsChild(Lcom/ctc/wstx/sw/SimpleOutputElement;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/sw/SimpleOutputElement;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mOutputElemPool:Lcom/ctc/wstx/sw/SimpleOutputElement;

    iget v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mPoolSize:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mPoolSize:I

    iput-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    goto :goto_61

    :cond_59
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0, p1, p2, p3}, Lcom/ctc/wstx/sw/SimpleOutputElement;->createChild(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/sw/SimpleOutputElement;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    :goto_61
    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/SimpleOutputElement;->setPrefix(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteStartTag(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_7b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_72

    goto :goto_7b

    :cond_72
    iget-object p2, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {p2, p1, p3}, Lcom/ctc/wstx/sw/OutputElementBase;->addPrefix(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p3}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteNamespace(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_7b
    :goto_7b
    iget-object p1, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {p1, p3}, Lcom/ctc/wstx/sw/SimpleOutputElement;->setDefaultNsUri(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->doWriteDefaultNs(Ljava/lang/String;)V

    return-void
.end method

.method public writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->mCurrElem:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-virtual {p0, p1, p2, v0}, Lcom/ctc/wstx/sw/RepairingNsStreamWriter;->findOrCreateAttrPrefix(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/sw/SimpleOutputElement;)Ljava/lang/String;

    move-result-object p1

    invoke-super {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/sw/BaseNsStreamWriter;->writeTypedAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;)V

    return-void
.end method
