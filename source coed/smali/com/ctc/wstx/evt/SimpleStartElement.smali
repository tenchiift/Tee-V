###### Class com.ctc.wstx.evt.SimpleStartElement (com.ctc.wstx.evt.SimpleStartElement)
.class public Lcom/ctc/wstx/evt/SimpleStartElement;
.super Lcom/ctc/wstx/evt/BaseStartElement;


# instance fields
.field final mAttrs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljavax/xml/namespace/QName;",
            "Ljavax/xml/stream/events/Attribute;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Lcom/ctc/wstx/util/BaseNsContext;Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/xml/stream/Location;",
            "Ljavax/xml/namespace/QName;",
            "Lcom/ctc/wstx/util/BaseNsContext;",
            "Ljava/util/Map<",
            "Ljavax/xml/namespace/QName;",
            "Ljavax/xml/stream/events/Attribute;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2, p3}, Lcom/ctc/wstx/evt/BaseStartElement;-><init>(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Lcom/ctc/wstx/util/BaseNsContext;)V

    iput-object p4, p0, Lcom/ctc/wstx/evt/SimpleStartElement;->mAttrs:Ljava/util/Map;

    return-void
.end method

.method public static construct(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Ljava/util/Iterator;Ljava/util/Iterator;Ljavax/xml/namespace/NamespaceContext;)Lcom/ctc/wstx/evt/SimpleStartElement;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/xml/stream/Location;",
            "Ljavax/xml/namespace/QName;",
            "Ljava/util/Iterator<",
            "Ljavax/xml/stream/events/Attribute;",
            ">;",
            "Ljava/util/Iterator<",
            "Ljavax/xml/stream/events/Namespace;",
            ">;",
            "Ljavax/xml/namespace/NamespaceContext;",
            ")",
            "Lcom/ctc/wstx/evt/SimpleStartElement;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_23

    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_23

    :cond_a
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    :cond_f
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljavax/xml/stream/events/Attribute;

    invoke-interface {v2}, Ljavax/xml/stream/events/Attribute;->getName()Ljavax/xml/namespace/QName;

    move-result-object v3

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_f

    goto :goto_24

    :cond_23
    :goto_23
    move-object v1, v0

    :goto_24
    if-eqz p3, :cond_45

    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_45

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    :cond_31
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/xml/stream/events/Namespace;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_31

    invoke-static {p4, p2}, Lcom/ctc/wstx/evt/MergedNsContext;->construct(Ljavax/xml/namespace/NamespaceContext;Ljava/util/List;)Lcom/ctc/wstx/util/BaseNsContext;

    move-result-object v0

    goto :goto_54

    :cond_45
    if-nez p4, :cond_48

    goto :goto_54

    :cond_48
    instance-of p2, p4, Lcom/ctc/wstx/util/BaseNsContext;

    if-eqz p2, :cond_50

    move-object v0, p4

    check-cast v0, Lcom/ctc/wstx/util/BaseNsContext;

    goto :goto_54

    :cond_50
    invoke-static {p4, v0}, Lcom/ctc/wstx/evt/MergedNsContext;->construct(Ljavax/xml/namespace/NamespaceContext;Ljava/util/List;)Lcom/ctc/wstx/util/BaseNsContext;

    move-result-object v0

    :goto_54
    new-instance p2, Lcom/ctc/wstx/evt/SimpleStartElement;

    invoke-direct {p2, p0, p1, v0, v1}, Lcom/ctc/wstx/evt/SimpleStartElement;-><init>(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Lcom/ctc/wstx/util/BaseNsContext;Ljava/util/Map;)V

    return-object p2
.end method

.method public static construct(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Ljava/util/Map;Ljava/util/List;Ljavax/xml/namespace/NamespaceContext;)Lcom/ctc/wstx/evt/SimpleStartElement;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/xml/stream/Location;",
            "Ljavax/xml/namespace/QName;",
            "Ljava/util/Map<",
            "Ljavax/xml/namespace/QName;",
            "Ljavax/xml/stream/events/Attribute;",
            ">;",
            "Ljava/util/List<",
            "Ljavax/xml/stream/events/Namespace;",
            ">;",
            "Ljavax/xml/namespace/NamespaceContext;",
            ")",
            "Lcom/ctc/wstx/evt/SimpleStartElement;"
        }
    .end annotation

    invoke-static {p4, p3}, Lcom/ctc/wstx/evt/MergedNsContext;->construct(Ljavax/xml/namespace/NamespaceContext;Ljava/util/List;)Lcom/ctc/wstx/util/BaseNsContext;

    move-result-object p3

    new-instance p4, Lcom/ctc/wstx/evt/SimpleStartElement;

    invoke-direct {p4, p0, p1, p3, p2}, Lcom/ctc/wstx/evt/SimpleStartElement;-><init>(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Lcom/ctc/wstx/util/BaseNsContext;Ljava/util/Map;)V

    return-object p4
.end method


# virtual methods
.method public bridge synthetic asStartElement()Ljavax/xml/stream/events/StartElement;
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/evt/BaseStartElement;->asStartElement()Ljavax/xml/stream/events/StartElement;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic equals(Ljava/lang/Object;)Z
    .registers 2

    invoke-super {p0, p1}, Lcom/ctc/wstx/evt/BaseStartElement;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getAttributeByName(Ljavax/xml/namespace/QName;)Ljavax/xml/stream/events/Attribute;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/evt/SimpleStartElement;->mAttrs:Ljava/util/Map;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return-object p1

    :cond_6
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljavax/xml/stream/events/Attribute;

    return-object p1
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

    iget-object v0, p0, Lcom/ctc/wstx/evt/SimpleStartElement;->mAttrs:Ljava/util/Map;

    if-nez v0, :cond_9

    invoke-static {}, Lcom/ctc/wstx/util/DataUtil;->emptyIterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0

    :cond_9
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getEventType()I
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/evt/BaseStartElement;->getEventType()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getNamespaceContext()Ljavax/xml/namespace/NamespaceContext;
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/evt/BaseStartElement;->getNamespaceContext()Ljavax/xml/namespace/NamespaceContext;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-super {p0, p1}, Lcom/ctc/wstx/evt/BaseStartElement;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getNamespaces()Ljava/util/Iterator;
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/evt/BaseStartElement;->getNamespaces()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic hashCode()I
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/evt/BaseStartElement;->hashCode()I

    move-result v0

    return v0
.end method

.method public bridge synthetic isStartElement()Z
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/evt/BaseStartElement;->isStartElement()Z

    move-result v0

    return v0
.end method

.method public outputNsAndAttr(Ljava/io/Writer;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/evt/BaseStartElement;->mNsCtxt:Lcom/ctc/wstx/util/BaseNsContext;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/BaseNsContext;->outputNamespaceDeclarations(Ljava/io/Writer;)V

    :cond_7
    iget-object v0, p0, Lcom/ctc/wstx/evt/SimpleStartElement;->mAttrs:Ljava/util/Map;

    if-eqz v0, :cond_6c

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_6c

    iget-object v0, p0, Lcom/ctc/wstx/evt/SimpleStartElement;->mAttrs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljavax/xml/stream/events/Attribute;

    invoke-interface {v1}, Ljavax/xml/stream/events/Attribute;->isSpecified()Z

    move-result v2

    if-nez v2, :cond_2e

    goto :goto_1b

    :cond_2e
    const/16 v2, 0x20

    invoke-virtual {p1, v2}, Ljava/io/Writer;->write(I)V

    invoke-interface {v1}, Ljavax/xml/stream/events/Attribute;->getName()Ljavax/xml/namespace/QName;

    move-result-object v2

    invoke-virtual {v2}, Ljavax/xml/namespace/QName;->getPrefix()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4b

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_4b

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/16 v3, 0x3a

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(I)V

    :cond_4b
    invoke-virtual {v2}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v2, "=\""

    invoke-virtual {p1, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-interface {v1}, Ljavax/xml/stream/events/Attribute;->getValue()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_66

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_66

    invoke-static {p1, v1}, Lcom/ctc/wstx/io/TextEscaper;->writeEscapedAttrValue(Ljava/io/Writer;Ljava/lang/String;)V

    :cond_66
    const/16 v1, 0x22

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V

    goto :goto_1b

    :cond_6c
    return-void
.end method

.method public outputNsAndAttr(Ljavax/xml/stream/XMLStreamWriter;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/evt/BaseStartElement;->mNsCtxt:Lcom/ctc/wstx/util/BaseNsContext;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/BaseNsContext;->outputNamespaceDeclarations(Ljavax/xml/stream/XMLStreamWriter;)V

    :cond_7
    iget-object v0, p0, Lcom/ctc/wstx/evt/SimpleStartElement;->mAttrs:Ljava/util/Map;

    if-eqz v0, :cond_46

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_46

    iget-object v0, p0, Lcom/ctc/wstx/evt/SimpleStartElement;->mAttrs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_46

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljavax/xml/stream/events/Attribute;

    invoke-interface {v1}, Ljavax/xml/stream/events/Attribute;->isSpecified()Z

    move-result v2

    if-nez v2, :cond_2e

    goto :goto_1b

    :cond_2e
    invoke-interface {v1}, Ljavax/xml/stream/events/Attribute;->getName()Ljavax/xml/namespace/QName;

    move-result-object v2

    invoke-virtual {v2}, Ljavax/xml/namespace/QName;->getPrefix()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Ljavax/xml/namespace/QName;->getNamespaceURI()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1}, Ljavax/xml/stream/events/Attribute;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v3, v2, v4, v1}, Ljavax/xml/stream/XMLStreamWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1b

    :cond_46
    return-void
.end method

.method public bridge synthetic writeAsEncodedUnicode(Ljava/io/Writer;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-super {p0, p1}, Lcom/ctc/wstx/evt/BaseStartElement;->writeAsEncodedUnicode(Ljava/io/Writer;)V

    return-void
.end method

.method public bridge synthetic writeUsing(Lorg/codehaus/stax2/XMLStreamWriter2;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-super {p0, p1}, Lcom/ctc/wstx/evt/BaseStartElement;->writeUsing(Lorg/codehaus/stax2/XMLStreamWriter2;)V

    return-void
.end method
