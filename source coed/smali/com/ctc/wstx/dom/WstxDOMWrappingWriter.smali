###### Class com.ctc.wstx.dom.WstxDOMWrappingWriter (com.ctc.wstx.dom.WstxDOMWrappingWriter)
.class public Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;
.super Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;


# static fields
.field protected static final ERR_NSDECL_WRONG_STATE:Ljava/lang/String; = "Trying to write a namespace declaration when there is no open start element."


# instance fields
.field protected mAutoNsSeq:[I

.field protected mAutomaticNsPrefix:Ljava/lang/String;

.field protected final mConfig:Lcom/ctc/wstx/api/WriterConfig;

.field protected mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

.field protected mOpenElement:Lcom/ctc/wstx/dom/DOMOutputElement;

.field protected mSuggestedDefNs:Ljava/lang/String;

.field mSuggestedPrefixes:Ljava/util/HashMap;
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
.method private constructor <init>(Lcom/ctc/wstx/api/WriterConfig;Lorg/w3c/dom/Node;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/ctc/wstx/api/WriterConfig;->willSupportNamespaces()Z

    move-result v0

    invoke-virtual {p1}, Lcom/ctc/wstx/api/WriterConfig;->automaticNamespacesEnabled()Z

    move-result v1

    invoke-direct {p0, p2, v0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;-><init>(Lorg/w3c/dom/Node;ZZ)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mSuggestedDefNs:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mSuggestedPrefixes:Ljava/util/HashMap;

    iput-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    iput-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mAutoNsSeq:[I

    iget-boolean v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->mNsRepairing:Z

    if-eqz v1, :cond_1d

    invoke-virtual {p1}, Lcom/ctc/wstx/api/WriterConfig;->getAutomaticNsPrefix()Ljava/lang/String;

    move-result-object p1

    goto :goto_1e

    :cond_1d
    move-object p1, v0

    :goto_1e
    iput-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mAutomaticNsPrefix:Ljava/lang/String;

    invoke-interface {p2}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result p1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_51

    const/16 v1, 0x9

    if-eq p1, v1, :cond_48

    const/16 v1, 0xb

    if-ne p1, v1, :cond_30

    goto :goto_48

    :cond_30
    new-instance p1, Ljavax/xml/stream/XMLStreamException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Can not create an XMLStreamWriter for a DOM node of type "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_48
    :goto_48
    invoke-static {p2}, Lcom/ctc/wstx/dom/DOMOutputElement;->createRoot(Lorg/w3c/dom/Node;)Lcom/ctc/wstx/dom/DOMOutputElement;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    iput-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mOpenElement:Lcom/ctc/wstx/dom/DOMOutputElement;

    return-void

    :cond_51
    invoke-static {p2}, Lcom/ctc/wstx/dom/DOMOutputElement;->createRoot(Lorg/w3c/dom/Node;)Lcom/ctc/wstx/dom/DOMOutputElement;

    move-result-object p1

    check-cast p2, Lorg/w3c/dom/Element;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/dom/DOMOutputElement;->createChild(Lorg/w3c/dom/Element;)Lcom/ctc/wstx/dom/DOMOutputElement;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    iput-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mOpenElement:Lcom/ctc/wstx/dom/DOMOutputElement;

    return-void
.end method

.method public static createFrom(Lcom/ctc/wstx/api/WriterConfig;Ljavax/xml/transform/dom/DOMResult;)Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p1}, Ljavax/xml/transform/dom/DOMResult;->getNode()Lorg/w3c/dom/Node;

    move-result-object p1

    new-instance v0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;

    invoke-direct {v0, p0, p1}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;-><init>(Lcom/ctc/wstx/api/WriterConfig;Lorg/w3c/dom/Node;)V

    return-object v0
.end method

.method private final validateElemPrefix(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/dom/DOMOutputElement;)Ljava/lang/String;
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
.method public appendLeaf(Lorg/w3c/dom/Node;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/dom/DOMOutputElement;->appendNode(Lorg/w3c/dom/Node;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mOpenElement:Lcom/ctc/wstx/dom/DOMOutputElement;

    return-void
.end method

.method public createStartElem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->mNsAware:Z

    if-nez v0, :cond_1f

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_11

    const-string p1, "Can not specify non-empty uri/prefix in non-namespace mode"

    invoke-static {p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->throwOutputError(Ljava/lang/String;)V

    :cond_11
    iget-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    iget-object p2, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->mDocument:Lorg/w3c/dom/Document;

    invoke-interface {p2, p3}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/dom/DOMOutputElement;->createAndAttachChild(Lorg/w3c/dom/Element;)Lcom/ctc/wstx/dom/DOMOutputElement;

    move-result-object p1

    goto/16 :goto_df

    :cond_1f
    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->mNsRepairing:Z

    const-string v1, ":"

    if-eqz v0, :cond_99

    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    invoke-direct {p0, p2, p1, v0}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->validateElemPrefix(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/dom/DOMOutputElement;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_61

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p2

    if-eqz p2, :cond_53

    iget-object p2, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    iget-object v2, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->mDocument:Lorg/w3c/dom/Document;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {v2, p1, p3}, Lorg/w3c/dom/Document;->createElementNS(Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/dom/DOMOutputElement;->createAndAttachChild(Lorg/w3c/dom/Element;)Lcom/ctc/wstx/dom/DOMOutputElement;

    move-result-object p1

    goto/16 :goto_df

    :cond_53
    iget-object p2, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->mDocument:Lorg/w3c/dom/Document;

    invoke-interface {v0, p1, p3}, Lorg/w3c/dom/Document;->createElementNS(Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/dom/DOMOutputElement;->createAndAttachChild(Lorg/w3c/dom/Element;)Lcom/ctc/wstx/dom/DOMOutputElement;

    move-result-object p1

    goto/16 :goto_df

    :cond_61
    if-nez p2, :cond_65

    const-string p2, ""

    :cond_65
    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    invoke-virtual {p0, p2, p1, v0}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->generateElemPrefix(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/dom/DOMOutputElement;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_73

    const/4 v0, 0x1

    goto :goto_74

    :cond_73
    const/4 v0, 0x0

    :goto_74
    if-eqz v0, :cond_7a

    invoke-static {p2, v1, p3}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    :cond_7a
    iget-object v1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    iget-object v2, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->mDocument:Lorg/w3c/dom/Document;

    invoke-interface {v2, p1, p3}, Lorg/w3c/dom/Document;->createElementNS(Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object p3

    invoke-virtual {v1, p3}, Lcom/ctc/wstx/dom/DOMOutputElement;->createAndAttachChild(Lorg/w3c/dom/Element;)Lcom/ctc/wstx/dom/DOMOutputElement;

    move-result-object p3

    iput-object p3, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mOpenElement:Lcom/ctc/wstx/dom/DOMOutputElement;

    if-eqz v0, :cond_91

    invoke-virtual {p0, p2, p1}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->writeNamespace(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p3, p2, p1}, Lcom/ctc/wstx/sw/OutputElementBase;->addPrefix(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_97

    :cond_91
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->writeDefaultNamespace(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Lcom/ctc/wstx/dom/DOMOutputElement;->setDefaultNsUri(Ljava/lang/String;)V

    :goto_97
    move-object p1, p3

    goto :goto_df

    :cond_99
    if-nez p2, :cond_c7

    if-eqz p1, :cond_c7

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_c7

    iget-object p2, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mSuggestedPrefixes:Ljava/util/HashMap;

    if-nez p2, :cond_a9

    const/4 p2, 0x0

    goto :goto_af

    :cond_a9
    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    :goto_af
    if-nez p2, :cond_c7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Can not find prefix for namespace \""

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->throwOutputError(Ljava/lang/String;)V

    :cond_c7
    if-eqz p2, :cond_d3

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_d3

    invoke-static {p2, v1, p3}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    :cond_d3
    iget-object p2, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->mDocument:Lorg/w3c/dom/Document;

    invoke-interface {v0, p1, p3}, Lorg/w3c/dom/Document;->createElementNS(Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/dom/DOMOutputElement;->createAndAttachChild(Lorg/w3c/dom/Element;)Lcom/ctc/wstx/dom/DOMOutputElement;

    move-result-object p1

    :goto_df
    iput-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mOpenElement:Lcom/ctc/wstx/dom/DOMOutputElement;

    if-nez p4, :cond_e5

    iput-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    :cond_e5
    return-void
.end method

.method public final findElemPrefix(Ljava/lang/String;Lcom/ctc/wstx/dom/DOMOutputElement;)Ljava/lang/String;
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
    iget-object p2, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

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

.method public final findOrCreateAttrPrefix(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/dom/DOMOutputElement;)Ljava/lang/String;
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

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->writeNamespace(Ljava/lang/String;Ljava/lang/String;)V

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
    iget-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mSuggestedPrefixes:Ljava/util/HashMap;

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

    iget-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mAutoNsSeq:[I

    if-nez p1, :cond_50

    new-array p1, v2, [I

    iput-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mAutoNsSeq:[I

    aput v2, p1, v1

    :cond_50
    iget-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mAutomaticNsPrefix:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mAutoNsSeq:[I

    invoke-virtual {p1, v0, p2, v1}, Lcom/ctc/wstx/sw/OutputElementBase;->generateMapping(Ljava/lang/String;Ljava/lang/String;[I)Ljava/lang/String;

    move-result-object v0

    :cond_5a
    invoke-virtual {p3, v0, p2}, Lcom/ctc/wstx/sw/OutputElementBase;->addPrefix(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0, p2}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->writeNamespace(Ljava/lang/String;Ljava/lang/String;)V

    :cond_60
    :goto_60
    return-object v0
.end method

.method public final generateElemPrefix(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/dom/DOMOutputElement;)Ljava/lang/String;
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

    iget-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mSuggestedDefNs:Ljava/lang/String;

    if-eqz p1, :cond_18

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    return-object v0

    :cond_18
    iget-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mSuggestedPrefixes:Ljava/util/HashMap;

    if-nez p1, :cond_1e

    const/4 p1, 0x0

    goto :goto_24

    :cond_1e
    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :goto_24
    if-nez p1, :cond_3a

    iget-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mAutoNsSeq:[I

    if-nez p1, :cond_32

    const/4 p1, 0x1

    new-array v0, p1, [I

    iput-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mAutoNsSeq:[I

    const/4 v1, 0x0

    aput p1, v0, v1

    :cond_32
    iget-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mAutomaticNsPrefix:Ljava/lang/String;

    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mAutoNsSeq:[I

    invoke-virtual {p3, p1, p2, v0}, Lcom/ctc/wstx/sw/OutputElementBase;->generateMapping(Ljava/lang/String;Ljava/lang/String;[I)Ljava/lang/String;

    move-result-object p1

    :cond_3a
    return-object p1

    :cond_3b
    :goto_3b
    return-object v0
.end method

.method public getNamespaceContext()Ljavax/xml/namespace/NamespaceContext;
    .registers 2

    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->mNsAware:Z

    if-nez v0, :cond_9

    invoke-static {}, Lorg/codehaus/stax2/ri/EmptyNamespaceContext;->getInstance()Lorg/codehaus/stax2/ri/EmptyNamespaceContext;

    move-result-object v0

    return-object v0

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    return-object v0
.end method

.method public getPrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->mNsAware:Z

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return-object p1

    :cond_6
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->mNsContext:Ljavax/xml/namespace/NamespaceContext;

    if-eqz v0, :cond_11

    invoke-interface {v0, p1}, Ljavax/xml/namespace/NamespaceContext;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_11

    return-object v0

    :cond_11
    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sw/OutputElementBase;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public isPropertySupported(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/WriterConfig;->isPropertySupported(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public outputAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mOpenElement:Lcom/ctc/wstx/dom/DOMOutputElement;

    if-eqz v0, :cond_36

    iget-boolean v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->mNsAware:Z

    const-string v2, ":"

    if-eqz v1, :cond_24

    iget-boolean v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->mNsRepairing:Z

    if-eqz v1, :cond_12

    invoke-virtual {p0, p2, p1, v0}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->findOrCreateAttrPrefix(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/dom/DOMOutputElement;)Ljava/lang/String;

    move-result-object p2

    :cond_12
    if-eqz p2, :cond_1e

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1e

    invoke-static {p2, v2, p3}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    :cond_1e
    iget-object p2, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mOpenElement:Lcom/ctc/wstx/dom/DOMOutputElement;

    invoke-virtual {p2, p1, p3, p4}, Lcom/ctc/wstx/dom/DOMOutputElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_24
    if-eqz p2, :cond_30

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_30

    invoke-static {p2, v2, p3}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    :cond_30
    iget-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mOpenElement:Lcom/ctc/wstx/dom/DOMOutputElement;

    invoke-virtual {p1, p3, p4}, Lcom/ctc/wstx/dom/DOMOutputElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_36
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "No currently open START_ELEMENT, cannot write attribute"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setDefaultNamespace(Ljava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    :cond_8
    const/4 p1, 0x0

    :cond_9
    iput-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mSuggestedDefNs:Ljava/lang/String;

    return-void
.end method

.method public setPrefix(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p1, :cond_6c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->setDefaultNamespace(Ljava/lang/String;)V

    return-void

    :cond_c
    if-eqz p2, :cond_64

    const-string v0, "xml"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "http://www.w3.org/XML/1998/namespace"

    if-eqz v0, :cond_24

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_51

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NS_REDECL_XML:Ljava/lang/String;

    invoke-static {v0, p2}, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->throwOutputError(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_51

    :cond_24
    const-string v0, "xmlns"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "http://www.w3.org/2000/xmlns/"

    if-eqz v0, :cond_3a

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_39

    sget-object p1, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NS_REDECL_XMLNS:Ljava/lang/String;

    invoke-static {p1, p2}, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->throwOutputError(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_39
    return-void

    :cond_3a
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NS_REDECL_XML_URI:Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->throwOutputError(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_51

    :cond_46
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_51

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NS_REDECL_XMLNS_URI:Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->throwOutputError(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_51
    :goto_51
    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mSuggestedPrefixes:Ljava/util/HashMap;

    if-nez v0, :cond_5e

    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mSuggestedPrefixes:Ljava/util/HashMap;

    :cond_5e
    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mSuggestedPrefixes:Ljava/util/HashMap;

    invoke-virtual {v0, p2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_64
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Can not pass null \'uri\' value"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6c
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Can not pass null \'prefix\' value"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mConfig:Lcom/ctc/wstx/api/WriterConfig;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/api/WriterConfig;->setProperty(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public writeAttribute(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0, p1, p2}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->outputAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->outputAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p2, p1, p3, p4}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->outputAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public writeDTD(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object p1, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    if-nez p1, :cond_a

    const-string p1, "writeDTD()"

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->reportUnsupported(Ljava/lang/String;)V

    return-void

    :cond_a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Operation only allowed to the document before adding root element"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public writeDefaultNamespace(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mOpenElement:Lcom/ctc/wstx/dom/DOMOutputElement;

    if-eqz v0, :cond_11

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->setDefaultNamespace(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mOpenElement:Lcom/ctc/wstx/dom/DOMOutputElement;

    const-string v1, "http://www.w3.org/2000/xmlns/"

    const-string v2, "xmlns"

    invoke-virtual {v0, v1, v2, p1}, Lcom/ctc/wstx/dom/DOMOutputElement;->addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_11
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "No currently open START_ELEMENT, cannot write attribute"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public writeEmptyElement(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->writeEmptyElement(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public writeEmptyElement(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, p2, v1}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->createStartElem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public writeEmptyElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-nez p1, :cond_4

    const-string p1, ""

    :cond_4
    const/4 v0, 0x1

    invoke-virtual {p0, p3, p1, p2, v0}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->createStartElem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public writeEndDocument()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mOpenElement:Lcom/ctc/wstx/dom/DOMOutputElement;

    iput-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    return-void
.end method

.method public writeEndElement()V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Lcom/ctc/wstx/dom/DOMOutputElement;->isRoot()Z

    move-result v0

    if-nez v0, :cond_16

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mOpenElement:Lcom/ctc/wstx/dom/DOMOutputElement;

    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    invoke-virtual {v0}, Lcom/ctc/wstx/dom/DOMOutputElement;->getParent()Lcom/ctc/wstx/dom/DOMOutputElement;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    return-void

    :cond_16
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No open start element to close"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public writeNamespace(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-eqz p1, :cond_1f

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_1f

    :cond_9
    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->mNsAware:Z

    if-nez v0, :cond_12

    const-string v0, "Can not write namespaces with non-namespace writer."

    invoke-static {v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingWriter;->throwOutputError(Ljava/lang/String;)V

    :cond_12
    const-string v0, "http://www.w3.org/2000/xmlns/"

    const-string v1, "xmlns"

    invoke-virtual {p0, v0, v1, p1, p2}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->outputAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->mCurrElem:Lcom/ctc/wstx/dom/DOMOutputElement;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/sw/OutputElementBase;->addPrefix(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1f
    :goto_1f
    invoke-virtual {p0, p2}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->writeDefaultNamespace(Ljava/lang/String;)V

    return-void
.end method

.method public writeStartElement(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->writeStartElement(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public writeStartElement(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, p2, v1}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->createStartElem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public writeStartElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p3, p1, p2, v0}, Lcom/ctc/wstx/dom/WstxDOMWrappingWriter;->createStartElem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method
