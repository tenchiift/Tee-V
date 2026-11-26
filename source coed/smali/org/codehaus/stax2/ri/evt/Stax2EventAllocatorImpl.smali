###### Class org.codehaus.stax2.ri.evt.Stax2EventAllocatorImpl (org.codehaus.stax2.ri.evt.Stax2EventAllocatorImpl)
.class public Lorg/codehaus/stax2/ri/evt/Stax2EventAllocatorImpl;
.super Ljava/lang/Object;

# interfaces
.implements Ljavax/xml/stream/util/XMLEventAllocator;
.implements Ljavax/xml/stream/XMLStreamConstants;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public allocate(Ljavax/xml/stream/XMLStreamReader;)Ljavax/xml/stream/events/XMLEvent;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/evt/Stax2EventAllocatorImpl;->getLocation(Ljavax/xml/stream/XMLStreamReader;)Ljavax/xml/stream/Location;

    move-result-object v0

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getEventType()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v1, :pswitch_data_84

    :pswitch_d
    new-instance v0, Ljavax/xml/stream/XMLStreamException;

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

    invoke-direct {v0, p1}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_2a
    new-instance v1, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v0, p1, v3}, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Z)V

    return-object v1

    :pswitch_34
    invoke-virtual {p0, p1, v0}, Lorg/codehaus/stax2/ri/evt/Stax2EventAllocatorImpl;->createDTD(Ljavax/xml/stream/XMLStreamReader;Ljavax/xml/stream/Location;)Ljavax/xml/stream/events/DTD;

    move-result-object p1

    return-object p1

    :pswitch_39
    invoke-virtual {p0, p1, v0}, Lorg/codehaus/stax2/ri/evt/Stax2EventAllocatorImpl;->createEntityReference(Ljavax/xml/stream/XMLStreamReader;Ljavax/xml/stream/Location;)Ljavax/xml/stream/events/EntityReference;

    move-result-object p1

    return-object p1

    :pswitch_3e
    new-instance p1, Lorg/codehaus/stax2/ri/evt/EndDocumentEventImpl;

    invoke-direct {p1, v0}, Lorg/codehaus/stax2/ri/evt/EndDocumentEventImpl;-><init>(Ljavax/xml/stream/Location;)V

    return-object p1

    :pswitch_44
    new-instance v1, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;

    invoke-direct {v1, v0, p1}, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;-><init>(Ljavax/xml/stream/Location;Ljavax/xml/stream/XMLStreamReader;)V

    return-object v1

    :pswitch_4a
    new-instance v1, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v0, p1, v2}, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Z)V

    invoke-virtual {v1, v3}, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->setWhitespaceStatus(Z)V

    return-object v1

    :pswitch_57
    new-instance v1, Lorg/codehaus/stax2/ri/evt/CommentEventImpl;

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v0, p1}, Lorg/codehaus/stax2/ri/evt/CommentEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V

    return-object v1

    :pswitch_61
    new-instance v1, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v0, p1, v2}, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Z)V

    return-object v1

    :pswitch_6b
    new-instance v1, Lorg/codehaus/stax2/ri/evt/ProcInstrEventImpl;

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getPITarget()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getPIData()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v0, v2, p1}, Lorg/codehaus/stax2/ri/evt/ProcInstrEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :pswitch_79
    new-instance v1, Lorg/codehaus/stax2/ri/evt/EndElementEventImpl;

    invoke-direct {v1, v0, p1}, Lorg/codehaus/stax2/ri/evt/EndElementEventImpl;-><init>(Ljavax/xml/stream/Location;Ljavax/xml/stream/XMLStreamReader;)V

    return-object v1

    :pswitch_7f
    invoke-virtual {p0, p1, v0}, Lorg/codehaus/stax2/ri/evt/Stax2EventAllocatorImpl;->createStartElement(Ljavax/xml/stream/XMLStreamReader;Ljavax/xml/stream/Location;)Ljavax/xml/stream/events/StartElement;

    move-result-object p1

    return-object p1

    :pswitch_data_84
    .packed-switch 0x1
        :pswitch_7f
        :pswitch_79
        :pswitch_6b
        :pswitch_61
        :pswitch_57
        :pswitch_4a
        :pswitch_44
        :pswitch_3e
        :pswitch_39
        :pswitch_d
        :pswitch_34
        :pswitch_2a
    .end packed-switch
.end method

.method public allocate(Ljavax/xml/stream/XMLStreamReader;Ljavax/xml/stream/util/XMLEventConsumer;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/evt/Stax2EventAllocatorImpl;->allocate(Ljavax/xml/stream/XMLStreamReader;)Ljavax/xml/stream/events/XMLEvent;

    move-result-object p1

    invoke-interface {p2, p1}, Ljavax/xml/stream/util/XMLEventConsumer;->add(Ljavax/xml/stream/events/XMLEvent;)V

    return-void
.end method

.method public createDTD(Ljavax/xml/stream/XMLStreamReader;Ljavax/xml/stream/Location;)Ljavax/xml/stream/events/DTD;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    instance-of v0, p1, Lorg/codehaus/stax2/XMLStreamReader2;

    if-eqz v0, :cond_25

    check-cast p1, Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {p1}, Lorg/codehaus/stax2/XMLStreamReader2;->getDTDInfo()Lorg/codehaus/stax2/DTDInfo;

    move-result-object p1

    new-instance v0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;

    invoke-interface {p1}, Lorg/codehaus/stax2/DTDInfo;->getDTDRootName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1}, Lorg/codehaus/stax2/DTDInfo;->getDTDSystemId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1}, Lorg/codehaus/stax2/DTDInfo;->getDTDPublicId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1}, Lorg/codehaus/stax2/DTDInfo;->getDTDInternalSubset()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1}, Lorg/codehaus/stax2/DTDInfo;->getProcessedDTD()Ljava/lang/Object;

    move-result-object v6

    move-object v1, p2

    invoke-direct/range {v0 .. v6}, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0

    :cond_25
    move-object v1, p2

    new-instance p2, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;

    const/4 v0, 0x0

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, v1, v0, p1}, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;)V

    return-object p2
.end method

.method public createEntityReference(Ljavax/xml/stream/XMLStreamReader;Ljavax/xml/stream/Location;)Ljavax/xml/stream/events/EntityReference;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lorg/codehaus/stax2/ri/evt/EntityReferenceEventImpl;

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getLocalName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p2, p1}, Lorg/codehaus/stax2/ri/evt/EntityReferenceEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V

    return-object v0
.end method

.method public createStartElement(Ljavax/xml/stream/XMLStreamReader;Ljavax/xml/stream/Location;)Ljavax/xml/stream/events/StartElement;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    instance-of v0, p1, Lorg/codehaus/stax2/XMLStreamReader2;

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    move-object v0, p1

    check-cast v0, Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {v0}, Lorg/codehaus/stax2/XMLStreamReader2;->getNonTransientNamespaceContext()Ljavax/xml/namespace/NamespaceContext;

    move-result-object v0

    goto :goto_e

    :cond_d
    move-object v0, v1

    :goto_e
    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getAttributeCount()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ge v2, v4, :cond_18

    move-object v5, v1

    goto :goto_37

    :cond_18
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v6, 0x0

    :goto_1e
    if-ge v6, v2, :cond_37

    invoke-interface {p1, v6}, Ljavax/xml/stream/XMLStreamReader;->getAttributeName(I)Ljavax/xml/namespace/QName;

    move-result-object v7

    new-instance v8, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;

    invoke-interface {p1, v6}, Ljavax/xml/stream/XMLStreamReader;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {p1, v6}, Ljavax/xml/stream/XMLStreamReader;->isAttributeSpecified(I)Z

    move-result v10

    invoke-direct {v8, p2, v7, v9, v10}, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;-><init>(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Ljava/lang/String;Z)V

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_1e

    :cond_37
    :goto_37
    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getNamespaceCount()I

    move-result v2

    if-ge v2, v4, :cond_3e

    goto :goto_57

    :cond_3e
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    :goto_43
    if-ge v3, v2, :cond_57

    invoke-interface {p1, v3}, Ljavax/xml/stream/XMLStreamReader;->getNamespacePrefix(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3}, Ljavax/xml/stream/XMLStreamReader;->getNamespaceURI(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {p2, v4, v6}, Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;->constructNamespace(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_43

    :cond_57
    :goto_57
    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getName()Ljavax/xml/namespace/QName;

    move-result-object p1

    if-nez v5, :cond_62

    invoke-static {}, Lorg/codehaus/stax2/ri/EmptyIterator;->getInstance()Ljava/util/Iterator;

    move-result-object v2

    goto :goto_66

    :cond_62
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_66
    if-nez v1, :cond_6d

    invoke-static {}, Lorg/codehaus/stax2/ri/EmptyIterator;->getInstance()Ljava/util/Iterator;

    move-result-object v1

    goto :goto_71

    :cond_6d
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_71
    invoke-static {p2, p1, v2, v1, v0}, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->construct(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Ljava/util/Iterator;Ljava/util/Iterator;Ljavax/xml/namespace/NamespaceContext;)Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;

    move-result-object p1

    return-object p1
.end method

.method public getLocation(Ljavax/xml/stream/XMLStreamReader;)Ljavax/xml/stream/Location;
    .registers 2

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamReader;->getLocation()Ljavax/xml/stream/Location;

    move-result-object p1

    return-object p1
.end method

.method public newInstance()Ljavax/xml/stream/util/XMLEventAllocator;
    .registers 2

    new-instance v0, Lorg/codehaus/stax2/ri/evt/Stax2EventAllocatorImpl;

    invoke-direct {v0}, Lorg/codehaus/stax2/ri/evt/Stax2EventAllocatorImpl;-><init>()V

    return-object v0
.end method
