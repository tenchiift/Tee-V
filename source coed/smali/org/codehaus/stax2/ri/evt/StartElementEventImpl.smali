###### Class org.codehaus.stax2.ri.evt.StartElementEventImpl (org.codehaus.stax2.ri.evt.StartElementEventImpl)
.class public Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;
.super Lorg/codehaus/stax2/ri/evt/BaseEventImpl;

# interfaces
.implements Ljavax/xml/stream/events/StartElement;


# instance fields
.field _actualNsCtxt:Ljavax/xml/namespace/NamespaceContext;

.field protected final _attrs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljavax/xml/stream/events/Attribute;",
            ">;"
        }
    .end annotation
.end field

.field protected final _name:Ljavax/xml/namespace/QName;

.field protected final _nsDecls:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljavax/xml/stream/events/Namespace;",
            ">;"
        }
    .end annotation
.end field

.field protected _parentNsCtxt:Ljavax/xml/namespace/NamespaceContext;


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljavax/xml/namespace/NamespaceContext;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/xml/stream/Location;",
            "Ljavax/xml/namespace/QName;",
            "Ljava/util/ArrayList<",
            "Ljavax/xml/stream/events/Attribute;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljavax/xml/stream/events/Namespace;",
            ">;",
            "Ljavax/xml/namespace/NamespaceContext;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;-><init>(Ljavax/xml/stream/Location;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_actualNsCtxt:Ljavax/xml/namespace/NamespaceContext;

    iput-object p2, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_name:Ljavax/xml/namespace/QName;

    iput-object p3, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_attrs:Ljava/util/ArrayList;

    iput-object p4, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_nsDecls:Ljava/util/ArrayList;

    if-nez p5, :cond_12

    invoke-static {}, Lorg/codehaus/stax2/ri/EmptyNamespaceContext;->getInstance()Lorg/codehaus/stax2/ri/EmptyNamespaceContext;

    move-result-object p5

    :cond_12
    iput-object p5, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_parentNsCtxt:Ljavax/xml/namespace/NamespaceContext;

    return-void
.end method

.method public static construct(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Ljava/util/Iterator;Ljava/util/Iterator;Ljavax/xml/namespace/NamespaceContext;)Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/xml/stream/Location;",
            "Ljavax/xml/namespace/QName;",
            "Ljava/util/Iterator<",
            "*>;",
            "Ljava/util/Iterator<",
            "*>;",
            "Ljavax/xml/namespace/NamespaceContext;",
            ")",
            "Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_20

    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_20

    :cond_a
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :cond_f
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljavax/xml/stream/events/Attribute;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_f

    move-object v6, v1

    goto :goto_21

    :cond_20
    :goto_20
    move-object v6, v0

    :goto_21
    if-eqz p3, :cond_40

    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_2a

    goto :goto_40

    :cond_2a
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    :cond_2f
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/xml/stream/events/Namespace;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2f

    move-object v7, p2

    goto :goto_41

    :cond_40
    :goto_40
    move-object v7, v0

    :goto_41
    new-instance v3, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;

    move-object v4, p0

    move-object v5, p1

    move-object v8, p4

    invoke-direct/range {v3 .. v8}, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;-><init>(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljavax/xml/namespace/NamespaceContext;)V

    return-object v3
.end method


# virtual methods
.method public asStartElement()Ljavax/xml/stream/events/StartElement;
    .registers 1

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    if-ne p1, p0, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    :cond_8
    instance-of v1, p1, Ljavax/xml/stream/events/StartElement;

    if-nez v1, :cond_d

    return v0

    :cond_d
    check-cast p1, Ljavax/xml/stream/events/StartElement;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_name:Ljavax/xml/namespace/QName;

    invoke-interface {p1}, Ljavax/xml/stream/events/StartElement;->getName()Ljavax/xml/namespace/QName;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljavax/xml/namespace/QName;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->getNamespaces()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {p1}, Ljavax/xml/stream/events/StartElement;->getNamespaces()Ljava/util/Iterator;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;->iteratedEquals(Ljava/util/Iterator;Ljava/util/Iterator;)Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->getAttributes()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {p1}, Ljavax/xml/stream/events/StartElement;->getAttributes()Ljava/util/Iterator;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;->iteratedEquals(Ljava/util/Iterator;Ljava/util/Iterator;)Z

    move-result p1

    return p1

    :cond_36
    return v0
.end method

.method public getAttributeByName(Ljavax/xml/namespace/QName;)Ljavax/xml/stream/events/Attribute;
    .registers 10

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_attrs:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    :cond_6
    invoke-virtual {p1}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljavax/xml/namespace/QName;->getNamespaceURI()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_attrs:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    if-eqz p1, :cond_20

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_1e

    goto :goto_20

    :cond_1e
    const/4 v4, 0x0

    goto :goto_21

    :cond_20
    :goto_20
    const/4 v4, 0x1

    :goto_21
    if-ge v3, v2, :cond_52

    iget-object v5, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_attrs:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljavax/xml/stream/events/Attribute;

    invoke-interface {v5}, Ljavax/xml/stream/events/Attribute;->getName()Ljavax/xml/namespace/QName;

    move-result-object v6

    invoke-virtual {v6}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4f

    invoke-virtual {v6}, Ljavax/xml/namespace/QName;->getNamespaceURI()Ljava/lang/String;

    move-result-object v6

    if-eqz v4, :cond_48

    if-eqz v6, :cond_4e

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_4f

    goto :goto_4e

    :cond_48
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4f

    :cond_4e
    :goto_4e
    return-object v5

    :cond_4f
    add-int/lit8 v3, v3, 0x1

    goto :goto_21

    :cond_52
    return-object v1
.end method

.method public getAttributes()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljavax/xml/stream/events/Attribute;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_attrs:Ljava/util/ArrayList;

    if-nez v0, :cond_9

    invoke-static {}, Lorg/codehaus/stax2/ri/EmptyIterator;->getInstance()Ljava/util/Iterator;

    move-result-object v0

    return-object v0

    :cond_9
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public getEventType()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final getName()Ljavax/xml/namespace/QName;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_name:Ljavax/xml/namespace/QName;

    return-object v0
.end method

.method public getNamespaceContext()Ljavax/xml/namespace/NamespaceContext;
    .registers 3

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_actualNsCtxt:Ljavax/xml/namespace/NamespaceContext;

    if-nez v0, :cond_15

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_nsDecls:Ljava/util/ArrayList;

    if-nez v0, :cond_d

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_parentNsCtxt:Ljavax/xml/namespace/NamespaceContext;

    iput-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_actualNsCtxt:Ljavax/xml/namespace/NamespaceContext;

    goto :goto_15

    :cond_d
    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_parentNsCtxt:Ljavax/xml/namespace/NamespaceContext;

    invoke-static {v1, v0}, Lorg/codehaus/stax2/ri/evt/MergedNsContext;->construct(Ljavax/xml/namespace/NamespaceContext;Ljava/util/List;)Lorg/codehaus/stax2/ri/evt/MergedNsContext;

    move-result-object v0

    iput-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_actualNsCtxt:Ljavax/xml/namespace/NamespaceContext;

    :cond_15
    :goto_15
    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_actualNsCtxt:Ljavax/xml/namespace/NamespaceContext;

    return-object v0
.end method

.method public getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_nsDecls:Ljava/util/ArrayList;

    if-eqz v0, :cond_2d

    const-string v1, ""

    if-nez p1, :cond_9

    move-object p1, v1

    :cond_9
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v0, :cond_2d

    iget-object v3, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_nsDecls:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljavax/xml/stream/events/Namespace;

    invoke-interface {v3}, Ljavax/xml/stream/events/Namespace;->getPrefix()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_1f

    move-object v4, v1

    :cond_1f
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2a

    invoke-interface {v3}, Ljavax/xml/stream/events/Namespace;->getNamespaceURI()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2a
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_2d
    const/4 p1, 0x0

    return-object p1
.end method

.method public getNamespaces()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljavax/xml/stream/events/Namespace;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_nsDecls:Ljava/util/ArrayList;

    if-nez v0, :cond_9

    invoke-static {}, Lorg/codehaus/stax2/ri/EmptyIterator;->getInstance()Ljava/util/Iterator;

    move-result-object v0

    return-object v0

    :cond_9
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_name:Ljavax/xml/namespace/QName;

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->hashCode()I

    move-result v0

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->getNamespaces()Ljava/util/Iterator;

    move-result-object v1

    invoke-static {v1, v0}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;->addHash(Ljava/util/Iterator;I)I

    move-result v0

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->getAttributes()Ljava/util/Iterator;

    move-result-object v1

    invoke-static {v1, v0}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;->addHash(Ljava/util/Iterator;I)I

    move-result v0

    return v0
.end method

.method public isStartElement()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public writeAsEncodedUnicode(Ljava/io/Writer;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/16 v0, 0x3c

    :try_start_2
    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_name:Ljavax/xml/namespace/QName;

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getPrefix()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1e

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V

    goto :goto_1e

    :catch_1c
    move-exception p1

    goto :goto_6d

    :cond_1e
    :goto_1e
    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_name:Ljavax/xml/namespace/QName;

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_nsDecls:Ljava/util/ArrayList;

    const/16 v1, 0x20

    const/4 v2, 0x0

    if-eqz v0, :cond_46

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v3, 0x0

    :goto_33
    if-ge v3, v0, :cond_46

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V

    iget-object v4, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_nsDecls:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljavax/xml/stream/events/Namespace;

    invoke-interface {v4, p1}, Ljavax/xml/stream/events/XMLEvent;->writeAsEncodedUnicode(Ljava/io/Writer;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_33

    :cond_46
    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_attrs:Ljava/util/ArrayList;

    if-eqz v0, :cond_67

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_4e
    if-ge v2, v0, :cond_67

    iget-object v3, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_attrs:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljavax/xml/stream/events/Attribute;

    invoke-interface {v3}, Ljavax/xml/stream/events/Attribute;->isSpecified()Z

    move-result v4

    if-eqz v4, :cond_64

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V

    invoke-interface {v3, p1}, Ljavax/xml/stream/events/XMLEvent;->writeAsEncodedUnicode(Ljava/io/Writer;)V

    :cond_64
    add-int/lit8 v2, v2, 0x1

    goto :goto_4e

    :cond_67
    const/16 v0, 0x3e

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V
    :try_end_6c
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_6c} :catch_1c

    return-void

    :goto_6d
    new-instance v0, Ljavax/xml/stream/XMLStreamException;

    invoke-direct {v0, p1}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public writeUsing(Lorg/codehaus/stax2/XMLStreamWriter2;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_name:Ljavax/xml/namespace/QName;

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getPrefix()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getNamespaceURI()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v2, v0}, Ljavax/xml/stream/XMLStreamWriter;->writeStartElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_nsDecls:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-eqz v0, :cond_40

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_1b
    if-ge v2, v0, :cond_40

    iget-object v3, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_nsDecls:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljavax/xml/stream/events/Namespace;

    invoke-interface {v3}, Ljavax/xml/stream/events/Namespace;->getPrefix()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3}, Ljavax/xml/stream/events/Namespace;->getNamespaceURI()Ljava/lang/String;

    move-result-object v3

    if-eqz v4, :cond_3a

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_36

    goto :goto_3a

    :cond_36
    invoke-interface {p1, v4, v3}, Ljavax/xml/stream/XMLStreamWriter;->writeNamespace(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3d

    :cond_3a
    :goto_3a
    invoke-interface {p1, v3}, Ljavax/xml/stream/XMLStreamWriter;->writeDefaultNamespace(Ljava/lang/String;)V

    :goto_3d
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    :cond_40
    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_attrs:Ljava/util/ArrayList;

    if-eqz v0, :cond_72

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_48
    if-ge v1, v0, :cond_72

    iget-object v2, p0, Lorg/codehaus/stax2/ri/evt/StartElementEventImpl;->_attrs:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljavax/xml/stream/events/Attribute;

    invoke-interface {v2}, Ljavax/xml/stream/events/Attribute;->isSpecified()Z

    move-result v3

    if-eqz v3, :cond_6f

    invoke-interface {v2}, Ljavax/xml/stream/events/Attribute;->getName()Ljavax/xml/namespace/QName;

    move-result-object v3

    invoke-virtual {v3}, Ljavax/xml/namespace/QName;->getPrefix()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Ljavax/xml/namespace/QName;->getNamespaceURI()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2}, Ljavax/xml/stream/events/Attribute;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v4, v5, v3, v2}, Ljavax/xml/stream/XMLStreamWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_6f
    add-int/lit8 v1, v1, 0x1

    goto :goto_48

    :cond_72
    return-void
.end method
