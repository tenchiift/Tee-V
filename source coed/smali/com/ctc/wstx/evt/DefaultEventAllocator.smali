###### Class com.ctc.wstx.evt.DefaultEventAllocator (com.ctc.wstx.evt.DefaultEventAllocator)
.class public Lcom/ctc/wstx/evt/DefaultEventAllocator;
.super Lcom/ctc/wstx/sr/ElemCallback;

# interfaces
.implements Ljavax/xml/stream/util/XMLEventAllocator;
.implements Ljavax/xml/stream/XMLStreamConstants;


# static fields
.field static final sStdInstance:Lcom/ctc/wstx/evt/DefaultEventAllocator;


# instance fields
.field protected final mAccurateLocation:Z

.field protected mLastLocation:Ljavax/xml/stream/Location;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/ctc/wstx/evt/DefaultEventAllocator;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/ctc/wstx/evt/DefaultEventAllocator;-><init>(Z)V

    sput-object v0, Lcom/ctc/wstx/evt/DefaultEventAllocator;->sStdInstance:Lcom/ctc/wstx/evt/DefaultEventAllocator;

    return-void
.end method

.method public constructor <init>(Z)V
    .registers 3

    invoke-direct {p0}, Lcom/ctc/wstx/sr/ElemCallback;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/evt/DefaultEventAllocator;->mLastLocation:Ljavax/xml/stream/Location;

    iput-boolean p1, p0, Lcom/ctc/wstx/evt/DefaultEventAllocator;->mAccurateLocation:Z

    return-void
.end method

.method public static getDefaultInstance()Lcom/ctc/wstx/evt/DefaultEventAllocator;
    .registers 1

    sget-object v0, Lcom/ctc/wstx/evt/DefaultEventAllocator;->sStdInstance:Lcom/ctc/wstx/evt/DefaultEventAllocator;

    return-object v0
.end method

.method public static getFastInstance()Lcom/ctc/wstx/evt/DefaultEventAllocator;
    .registers 2

    new-instance v0, Lcom/ctc/wstx/evt/DefaultEventAllocator;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ctc/wstx/evt/DefaultEventAllocator;-><init>(Z)V

    return-object v0
.end method


# virtual methods
.method public allocate(Ljavax/xml/stream/XMLStreamReader;)Ljavax/xml/stream/events/XMLEvent;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/evt/DefaultEventAllocator;->mAccurateLocation:Z

    if-eqz v0, :cond_a

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    :cond_8
    :goto_8
    move-object v2, v0

    goto :goto_15

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/evt/DefaultEventAllocator;->mLastLocation:Ljavax/xml/stream/Location;

    if-nez v0, :cond_8

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/evt/DefaultEventAllocator;->mLastLocation:Ljavax/xml/stream/Location;

    goto :goto_8

    :goto_15
    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getEventType()I

    move-result v0

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_184

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unrecognized event type "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getEventType()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_3c
    new-instance v0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v2, p1, v4}, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Z)V

    return-object v0

    :pswitch_46
    instance-of v0, p1, Lorg/codehaus/stax2/XMLStreamReader2;

    if-eqz v0, :cond_6d

    check-cast p1, Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {p1}, Lorg/codehaus/stax2/XMLStreamReader2;->getDTDInfo()Lorg/codehaus/stax2/DTDInfo;

    move-result-object p1

    new-instance v1, Lcom/ctc/wstx/evt/WDTD;

    invoke-interface {p1}, Lorg/codehaus/stax2/DTDInfo;->getDTDRootName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1}, Lorg/codehaus/stax2/DTDInfo;->getDTDSystemId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1}, Lorg/codehaus/stax2/DTDInfo;->getDTDPublicId()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1}, Lorg/codehaus/stax2/DTDInfo;->getDTDInternalSubset()Ljava/lang/String;

    move-result-object v6

    invoke-interface {p1}, Lorg/codehaus/stax2/DTDInfo;->getProcessedDTD()Ljava/lang/Object;

    move-result-object p1

    move-object v7, p1

    check-cast v7, Lcom/ctc/wstx/dtd/DTDSubset;

    invoke-direct/range {v1 .. v7}, Lcom/ctc/wstx/evt/WDTD;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/dtd/DTDSubset;)V

    return-object v1

    :cond_6d
    new-instance v0, Lcom/ctc/wstx/evt/WDTD;

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v2, v3, p1}, Lcom/ctc/wstx/evt/WDTD;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :pswitch_77
    new-instance v0, Lcom/ctc/wstx/exc/WstxException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Internal error: should not get "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getEventType()I

    move-result p1

    invoke-static {p1}, Lcom/ctc/wstx/cfg/ErrorConsts;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_93
    instance-of v0, p1, Lcom/ctc/wstx/sr/StreamReaderImpl;

    if-eqz v0, :cond_b0

    move-object v0, p1

    check-cast v0, Lcom/ctc/wstx/sr/StreamReaderImpl;

    invoke-interface {v0}, Lcom/ctc/wstx/sr/StreamReaderImpl;->getCurrentEntityDecl()Lcom/ctc/wstx/ent/EntityDecl;

    move-result-object v0

    if-nez v0, :cond_aa

    new-instance v0, Lcom/ctc/wstx/evt/WEntityReference;

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getLocalName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v2, p1}, Lcom/ctc/wstx/evt/WEntityReference;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V

    return-object v0

    :cond_aa
    new-instance p1, Lcom/ctc/wstx/evt/WEntityReference;

    invoke-direct {p1, v2, v0}, Lcom/ctc/wstx/evt/WEntityReference;-><init>(Ljavax/xml/stream/Location;Ljavax/xml/stream/events/EntityDeclaration;)V

    return-object p1

    :cond_b0
    new-instance v0, Lcom/ctc/wstx/evt/WEntityReference;

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getLocalName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v2, p1}, Lcom/ctc/wstx/evt/WEntityReference;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V

    return-object v0

    :pswitch_ba
    new-instance p1, Lorg/codehaus/stax2/ri/evt/EndDocumentEventImpl;

    invoke-direct {p1, v2}, Lorg/codehaus/stax2/ri/evt/EndDocumentEventImpl;-><init>(Ljavax/xml/stream/Location;)V

    return-object p1

    :pswitch_c0
    new-instance v0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;

    invoke-direct {v0, v2, p1}, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;-><init>(Ljavax/xml/stream/Location;Ljavax/xml/stream/XMLStreamReader;)V

    return-object v0

    :pswitch_c6
    new-instance v0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v2, p1, v1}, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Z)V

    invoke-virtual {v0, v4}, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->setWhitespaceStatus(Z)V

    return-object v0

    :pswitch_d3
    new-instance v0, Lorg/codehaus/stax2/ri/evt/CommentEventImpl;

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v2, p1}, Lorg/codehaus/stax2/ri/evt/CommentEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V

    return-object v0

    :pswitch_dd
    new-instance v0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v2, p1, v1}, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Z)V

    return-object v0

    :pswitch_e7
    new-instance v0, Lorg/codehaus/stax2/ri/evt/ProcInstrEventImpl;

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getPITarget()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getPIData()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v2, v1, p1}, Lorg/codehaus/stax2/ri/evt/ProcInstrEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :pswitch_f5
    new-instance v0, Lorg/codehaus/stax2/ri/evt/EndElementEventImpl;

    invoke-direct {v0, v2, p1}, Lorg/codehaus/stax2/ri/evt/EndElementEventImpl;-><init>(Ljavax/xml/stream/Location;Ljavax/xml/stream/XMLStreamReader;)V

    return-object v0

    :pswitch_fb
    instance-of v0, p1, Lcom/ctc/wstx/sr/StreamReaderImpl;

    if-eqz v0, :cond_126

    check-cast p1, Lcom/ctc/wstx/sr/StreamReaderImpl;

    invoke-interface {p1, p0, v2}, Lcom/ctc/wstx/sr/StreamReaderImpl;->withStartElement(Lcom/ctc/wstx/sr/ElemCallback;Ljavax/xml/stream/Location;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/evt/BaseStartElement;

    if-eqz v0, :cond_10a

    return-object v0

    :cond_10a
    new-instance v0, Lcom/ctc/wstx/exc/WstxException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Trying to create START_ELEMENT when current event is "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getEventType()I

    move-result p1

    invoke-static {p1}, Lcom/ctc/wstx/cfg/ErrorConsts;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, v2}, Lcom/ctc/wstx/exc/WstxException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    throw v0

    :cond_126
    instance-of v0, p1, Lorg/codehaus/stax2/XMLStreamReader2;

    if-eqz v0, :cond_132

    move-object v0, p1

    check-cast v0, Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {v0}, Lorg/codehaus/stax2/XMLStreamReader2;->getNonTransientNamespaceContext()Ljavax/xml/namespace/NamespaceContext;

    move-result-object v0

    goto :goto_133

    :cond_132
    move-object v0, v3

    :goto_133
    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getAttributeCount()I

    move-result v5

    if-ge v5, v4, :cond_13b

    move-object v6, v3

    goto :goto_15a

    :cond_13b
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v7, 0x0

    :goto_141
    if-ge v7, v5, :cond_15a

    invoke-interface {p1, v7}, Ljavax/xml/stream/XMLStreamReader;->getAttributeName(I)Ljavax/xml/namespace/QName;

    move-result-object v8

    new-instance v9, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;

    invoke-interface {p1, v7}, Ljavax/xml/stream/XMLStreamReader;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v10

    invoke-interface {p1, v7}, Ljavax/xml/stream/XMLStreamReader;->isAttributeSpecified(I)Z

    move-result v11

    invoke-direct {v9, v2, v8, v10, v11}, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;-><init>(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Ljava/lang/String;Z)V

    invoke-interface {v6, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v7, v7, 0x1

    goto :goto_141

    :cond_15a
    :goto_15a
    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getNamespaceCount()I

    move-result v5

    if-ge v5, v4, :cond_161

    goto :goto_17a

    :cond_161
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    :goto_166
    if-ge v1, v5, :cond_17a

    invoke-interface {p1, v1}, Ljavax/xml/stream/XMLStreamReader;->getNamespacePrefix(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v1}, Ljavax/xml/stream/XMLStreamReader;->getNamespaceURI(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v4, v7}, Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;->constructNamespace(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_166

    :cond_17a
    :goto_17a
    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getName()Ljavax/xml/namespace/QName;

    move-result-object p1

    invoke-static {v2, p1, v6, v3, v0}, Lcom/ctc/wstx/evt/SimpleStartElement;->construct(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Ljava/util/Map;Ljava/util/List;Ljavax/xml/namespace/NamespaceContext;)Lcom/ctc/wstx/evt/SimpleStartElement;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_184
    .packed-switch 0x1
        :pswitch_fb
        :pswitch_f5
        :pswitch_e7
        :pswitch_dd
        :pswitch_d3
        :pswitch_c6
        :pswitch_c0
        :pswitch_ba
        :pswitch_93
        :pswitch_77
        :pswitch_46
        :pswitch_3c
        :pswitch_77
        :pswitch_77
        :pswitch_77
    .end packed-switch
.end method

.method public allocate(Ljavax/xml/stream/XMLStreamReader;Ljavax/xml/stream/util/XMLEventConsumer;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/evt/DefaultEventAllocator;->allocate(Ljavax/xml/stream/XMLStreamReader;)Ljavax/xml/stream/events/XMLEvent;

    move-result-object p1

    invoke-interface {p2, p1}, Ljavax/xml/stream/util/XMLEventConsumer;->add(Ljavax/xml/stream/events/XMLEvent;)V

    return-void
.end method

.method public newInstance()Ljavax/xml/stream/util/XMLEventAllocator;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/evt/DefaultEventAllocator;

    iget-boolean v1, p0, Lcom/ctc/wstx/evt/DefaultEventAllocator;->mAccurateLocation:Z

    invoke-direct {v0, v1}, Lcom/ctc/wstx/evt/DefaultEventAllocator;-><init>(Z)V

    return-object v0
.end method

.method public withStartElement(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Lcom/ctc/wstx/util/BaseNsContext;Lcom/ctc/wstx/sr/ElemAttrs;Z)Ljava/lang/Object;
    .registers 6

    new-instance p5, Lcom/ctc/wstx/evt/CompactStartElement;

    invoke-direct {p5, p1, p2, p3, p4}, Lcom/ctc/wstx/evt/CompactStartElement;-><init>(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Lcom/ctc/wstx/util/BaseNsContext;Lcom/ctc/wstx/sr/ElemAttrs;)V

    return-object p5
.end method
