###### Class org.codehaus.stax2.ri.Stax2EventFactoryImpl (org.codehaus.stax2.ri.Stax2EventFactoryImpl)
.class public abstract Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;
.super Lorg/codehaus/stax2/evt/XMLEventFactory2;


# instance fields
.field protected mLocation:Ljavax/xml/stream/Location;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/codehaus/stax2/evt/XMLEventFactory2;-><init>()V

    return-void
.end method


# virtual methods
.method public createAttribute(Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/stream/events/Attribute;
    .registers 10

    new-instance v0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    const/4 v4, 0x0

    const/4 v6, 0x1

    const/4 v3, 0x0

    move-object v2, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v6}, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-object v0
.end method

.method public createAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/stream/events/Attribute;
    .registers 12

    new-instance v0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    const/4 v6, 0x1

    move-object v4, p1

    move-object v3, p2

    move-object v2, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v6}, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-object v0
.end method

.method public createAttribute(Ljavax/xml/namespace/QName;Ljava/lang/String;)Ljavax/xml/stream/events/Attribute;
    .registers 6

    new-instance v0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    const/4 v2, 0x1

    invoke-direct {v0, v1, p1, p2, v2}, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;-><init>(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Ljava/lang/String;Z)V

    return-object v0
.end method

.method public createCData(Ljava/lang/String;)Ljavax/xml/stream/events/Characters;
    .registers 5

    new-instance v0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    const/4 v2, 0x1

    invoke-direct {v0, v1, p1, v2}, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Z)V

    return-object v0
.end method

.method public createCharacters(Ljava/lang/String;)Ljavax/xml/stream/events/Characters;
    .registers 5

    new-instance v0, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p1, v2}, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Z)V

    return-object v0
.end method

.method public createComment(Ljava/lang/String;)Ljavax/xml/stream/events/Comment;
    .registers 4

    new-instance v0, Lorg/codehaus/stax2/ri/evt/CommentEventImpl;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    invoke-direct {v0, v1, p1}, Lorg/codehaus/stax2/ri/evt/CommentEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V

    return-object v0
.end method

.method public createDTD(Ljava/lang/String;)Ljavax/xml/stream/events/DTD;
    .registers 4

    new-instance v0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    invoke-direct {v0, v1, p1}, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V

    return-object v0
.end method

.method public createDTD(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/evt/DTD2;
    .registers 12

    new-instance v0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    const/4 v6, 0x0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v6}, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public createDTD(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Lorg/codehaus/stax2/evt/DTD2;
    .registers 13

    new-instance v0, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lorg/codehaus/stax2/ri/evt/DTDEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public createEndDocument()Ljavax/xml/stream/events/EndDocument;
    .registers 3

    new-instance v0, Lorg/codehaus/stax2/ri/evt/EndDocumentEventImpl;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    invoke-direct {v0, v1}, Lorg/codehaus/stax2/ri/evt/EndDocumentEventImpl;-><init>(Ljavax/xml/stream/Location;)V

    return-object v0
.end method

.method public createEndElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/stream/events/EndElement;
    .registers 4

    invoke-virtual {p0, p2, p3, p1}, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->createQName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->createEndElement(Ljavax/xml/namespace/QName;Ljava/util/Iterator;)Ljavax/xml/stream/events/EndElement;

    move-result-object p1

    return-object p1
.end method

.method public createEndElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Iterator;)Ljavax/xml/stream/events/EndElement;
    .registers 5

    invoke-virtual {p0, p2, p3, p1}, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->createQName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;

    move-result-object p1

    invoke-virtual {p0, p1, p4}, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->createEndElement(Ljavax/xml/namespace/QName;Ljava/util/Iterator;)Ljavax/xml/stream/events/EndElement;

    move-result-object p1

    return-object p1
.end method

.method public createEndElement(Ljavax/xml/namespace/QName;Ljava/util/Iterator;)Ljavax/xml/stream/events/EndElement;
    .registers 5

    new-instance v0, Lorg/codehaus/stax2/ri/evt/EndElementEventImpl;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    invoke-direct {v0, v1, p1, p2}, Lorg/codehaus/stax2/ri/evt/EndElementEventImpl;-><init>(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public createEntityReference(Ljava/lang/String;Ljavax/xml/stream/events/EntityDeclaration;)Ljavax/xml/stream/events/EntityReference;
    .registers 4

    new-instance p1, Lorg/codehaus/stax2/ri/evt/EntityReferenceEventImpl;

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    invoke-direct {p1, v0, p2}, Lorg/codehaus/stax2/ri/evt/EntityReferenceEventImpl;-><init>(Ljavax/xml/stream/Location;Ljavax/xml/stream/events/EntityDeclaration;)V

    return-object p1
.end method

.method public createIgnorableSpace(Ljava/lang/String;)Ljavax/xml/stream/events/Characters;
    .registers 3

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    invoke-static {v0, p1}, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->createIgnorableWS(Ljavax/xml/stream/Location;Ljava/lang/String;)Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;

    move-result-object p1

    return-object p1
.end method

.method public createNamespace(Ljava/lang/String;)Ljavax/xml/stream/events/Namespace;
    .registers 3

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    invoke-static {v0, p1}, Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;->constructDefaultNamespace(Ljavax/xml/stream/Location;Ljava/lang/String;)Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;

    move-result-object p1

    return-object p1
.end method

.method public createNamespace(Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/stream/events/Namespace;
    .registers 4

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    invoke-static {v0, p1, p2}, Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;->constructNamespace(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;

    move-result-object p1

    return-object p1
.end method

.method public createProcessingInstruction(Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/stream/events/ProcessingInstruction;
    .registers 5

    new-instance v0, Lorg/codehaus/stax2/ri/evt/ProcInstrEventImpl;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    invoke-direct {v0, v1, p1, p2}, Lorg/codehaus/stax2/ri/evt/ProcInstrEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public abstract createQName(Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;
.end method

.method public abstract createQName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;
.end method

.method public createSpace(Ljava/lang/String;)Ljavax/xml/stream/events/Characters;
    .registers 3

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    invoke-static {v0, p1}, Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;->createNonIgnorableWS(Ljavax/xml/stream/Location;Ljava/lang/String;)Lorg/codehaus/stax2/ri/evt/CharactersEventImpl;

    move-result-object p1

    return-object p1
.end method

.method public createStartDocument()Ljavax/xml/stream/events/StartDocument;
    .registers 3

    new-instance v0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    invoke-direct {v0, v1}, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;-><init>(Ljavax/xml/stream/Location;)V

    return-object v0
.end method

.method public createStartDocument(Ljava/lang/String;)Ljavax/xml/stream/events/StartDocument;
    .registers 4

    new-instance v0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    invoke-direct {v0, v1, p1}, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V

    return-object v0
.end method

.method public createStartDocument(Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/stream/events/StartDocument;
    .registers 5

    new-instance v0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    invoke-direct {v0, v1, p1, p2}, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public createStartDocument(Ljava/lang/String;Ljava/lang/String;Z)Ljavax/xml/stream/events/StartDocument;
    .registers 10

    new-instance v0, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    const/4 v4, 0x1

    move-object v2, p1

    move-object v3, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lorg/codehaus/stax2/ri/evt/StartDocumentEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-object v0
.end method

.method public createStartElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/stream/events/StartElement;
    .registers 4

    invoke-virtual {p0, p2, p3, p1}, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->createQName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2, p2, p2}, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->createStartElement(Ljavax/xml/namespace/QName;Ljava/util/Iterator;Ljava/util/Iterator;Ljavax/xml/namespace/NamespaceContext;)Ljavax/xml/stream/events/StartElement;

    move-result-object p1

    return-object p1
.end method

.method public createStartElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Iterator;Ljava/util/Iterator;)Ljavax/xml/stream/events/StartElement;
    .registers 6

    invoke-virtual {p0, p2, p3, p1}, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->createQName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p4, p5, p2}, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->createStartElement(Ljavax/xml/namespace/QName;Ljava/util/Iterator;Ljava/util/Iterator;Ljavax/xml/namespace/NamespaceContext;)Ljavax/xml/stream/events/StartElement;

    move-result-object p1

    return-object p1
.end method

.method public createStartElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Iterator;Ljava/util/Iterator;Ljavax/xml/namespace/NamespaceContext;)Ljavax/xml/stream/events/StartElement;
    .registers 7

    invoke-virtual {p0, p2, p3, p1}, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->createQName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;

    move-result-object p1

    invoke-virtual {p0, p1, p4, p5, p6}, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->createStartElement(Ljavax/xml/namespace/QName;Ljava/util/Iterator;Ljava/util/Iterator;Ljavax/xml/namespace/NamespaceContext;)Ljavax/xml/stream/events/StartElement;

    move-result-object p1

    return-object p1
.end method

.method public createStartElement(Ljavax/xml/namespace/QName;Ljava/util/Iterator;Ljava/util/Iterator;)Ljavax/xml/stream/events/StartElement;
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->createStartElement(Ljavax/xml/namespace/QName;Ljava/util/Iterator;Ljava/util/Iterator;Ljavax/xml/namespace/NamespaceContext;)Ljavax/xml/stream/events/StartElement;

    move-result-object p1

    return-object p1
.end method

.method public createStartElement(Ljavax/xml/namespace/QName;Ljava/util/Iterator;Ljava/util/Iterator;Ljavax/xml/namespace/NamespaceContext;)Ljavax/xml/stream/events/StartElement;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/xml/namespace/QName;",
            "Ljava/util/Iterator<",
            "*>;",
            "Ljava/util/Iterator<",
            "*>;",
            "Ljavax/xml/namespace/NamespaceContext;",
            ")",
            "Ljavax/xml/stream/events/StartElement;"
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    invoke-static {v0, p1, p2, p3, p4}, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->construct(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Ljava/util/Iterator;Ljava/util/Iterator;Ljavax/xml/namespace/NamespaceContext;)Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;

    move-result-object p1

    return-object p1
.end method

.method public setLocation(Ljavax/xml/stream/Location;)V
    .registers 2

    iput-object p1, p0, Lorg/codehaus/stax2/ri/Stax2EventFactoryImpl;->mLocation:Ljavax/xml/stream/Location;

    return-void
.end method
