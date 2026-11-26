###### Class org.codehaus.stax2.ri.Stax2EventWriterImpl (org.codehaus.stax2.ri.Stax2EventWriterImpl)
.class public Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;
.super Ljava/lang/Object;

# interfaces
.implements Ljavax/xml/stream/XMLEventWriter;
.implements Ljavax/xml/stream/XMLStreamConstants;


# instance fields
.field protected final _writer:Lorg/codehaus/stax2/XMLStreamWriter2;


# direct methods
.method public constructor <init>(Lorg/codehaus/stax2/XMLStreamWriter2;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    return-void
.end method


# virtual methods
.method public add(Ljavax/xml/stream/XMLEventReader;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :goto_0
    invoke-interface {p1}, Ljavax/xml/stream/XMLEventReader;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {p1}, Ljavax/xml/stream/XMLEventReader;->nextEvent()Ljavax/xml/stream/events/XMLEvent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->add(Ljavax/xml/stream/events/XMLEvent;)V

    goto :goto_0

    :cond_e
    return-void
.end method

.method public add(Ljavax/xml/stream/events/XMLEvent;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-interface {p1}, Ljavax/xml/stream/events/XMLEvent;->getEventType()I

    move-result v0

    packed-switch v0, :pswitch_data_136

    :pswitch_7
    instance-of v0, p1, Lorg/codehaus/stax2/evt/XMLEvent2;

    if-eqz v0, :cond_13

    check-cast p1, Lorg/codehaus/stax2/evt/XMLEvent2;

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-interface {p1, v0}, Lorg/codehaus/stax2/evt/XMLEvent2;->writeUsing(Lorg/codehaus/stax2/XMLStreamWriter2;)V

    return-void

    :cond_13
    new-instance v0, Ljavax/xml/stream/XMLStreamException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Don\'t know how to output event "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_27
    check-cast p1, Ljavax/xml/stream/events/Namespace;

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-interface {p1}, Ljavax/xml/stream/events/Namespace;->getPrefix()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Ljavax/xml/stream/events/Namespace;->getNamespaceURI()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljavax/xml/stream/XMLStreamWriter;->writeNamespace(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_37
    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-interface {p1}, Ljavax/xml/stream/events/XMLEvent;->asCharacters()Ljavax/xml/stream/events/Characters;

    move-result-object p1

    invoke-interface {p1}, Ljavax/xml/stream/events/Characters;->getData()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljavax/xml/stream/XMLStreamWriter;->writeCData(Ljava/lang/String;)V

    return-void

    :pswitch_45
    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    check-cast p1, Ljavax/xml/stream/events/DTD;

    invoke-interface {p1}, Ljavax/xml/stream/events/DTD;->getDocumentTypeDeclaration()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljavax/xml/stream/XMLStreamWriter;->writeDTD(Ljava/lang/String;)V

    return-void

    :pswitch_51
    check-cast p1, Ljavax/xml/stream/events/Attribute;

    invoke-interface {p1}, Ljavax/xml/stream/events/Attribute;->getName()Ljavax/xml/namespace/QName;

    move-result-object v0

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getNamespaceURI()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Ljavax/xml/stream/events/Attribute;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v2, v3, v0, p1}, Ljavax/xml/stream/XMLStreamWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_6d
    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    check-cast p1, Ljavax/xml/stream/events/EntityReference;

    invoke-interface {p1}, Ljavax/xml/stream/events/EntityReference;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljavax/xml/stream/XMLStreamWriter;->writeEntityRef(Ljava/lang/String;)V

    return-void

    :pswitch_79
    iget-object p1, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamWriter;->writeEndDocument()V

    return-void

    :pswitch_7f
    check-cast p1, Ljavax/xml/stream/events/StartDocument;

    invoke-interface {p1}, Ljavax/xml/stream/events/StartDocument;->encodingSet()Z

    move-result v0

    if-nez v0, :cond_91

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-interface {p1}, Ljavax/xml/stream/events/StartDocument;->getVersion()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljavax/xml/stream/XMLStreamWriter;->writeStartDocument(Ljava/lang/String;)V

    return-void

    :cond_91
    invoke-interface {p1}, Ljavax/xml/stream/events/StartDocument;->standaloneSet()Z

    move-result v0

    if-eqz v0, :cond_a9

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-interface {p1}, Ljavax/xml/stream/events/StartDocument;->getVersion()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Ljavax/xml/stream/events/StartDocument;->getCharacterEncodingScheme()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1}, Ljavax/xml/stream/events/StartDocument;->isStandalone()Z

    move-result p1

    invoke-interface {v0, v1, v2, p1}, Lorg/codehaus/stax2/XMLStreamWriter2;->writeStartDocument(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    :cond_a9
    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-interface {p1}, Ljavax/xml/stream/events/StartDocument;->getCharacterEncodingScheme()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Ljavax/xml/stream/events/StartDocument;->getVersion()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljavax/xml/stream/XMLStreamWriter;->writeStartDocument(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_b7
    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    check-cast p1, Ljavax/xml/stream/events/Comment;

    invoke-interface {p1}, Ljavax/xml/stream/events/Comment;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljavax/xml/stream/XMLStreamWriter;->writeComment(Ljava/lang/String;)V

    return-void

    :pswitch_c3
    invoke-interface {p1}, Ljavax/xml/stream/events/XMLEvent;->asCharacters()Ljavax/xml/stream/events/Characters;

    move-result-object p1

    invoke-interface {p1}, Ljavax/xml/stream/events/Characters;->getData()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Ljavax/xml/stream/events/Characters;->isCData()Z

    move-result p1

    if-eqz p1, :cond_d7

    iget-object p1, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-interface {p1, v0}, Ljavax/xml/stream/XMLStreamWriter;->writeCData(Ljava/lang/String;)V

    return-void

    :cond_d7
    iget-object p1, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-interface {p1, v0}, Ljavax/xml/stream/XMLStreamWriter;->writeCharacters(Ljava/lang/String;)V

    return-void

    :pswitch_dd
    check-cast p1, Ljavax/xml/stream/events/ProcessingInstruction;

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-interface {p1}, Ljavax/xml/stream/events/ProcessingInstruction;->getTarget()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Ljavax/xml/stream/events/ProcessingInstruction;->getData()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljavax/xml/stream/XMLStreamWriter;->writeProcessingInstruction(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_ed
    iget-object p1, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamWriter;->writeEndElement()V

    return-void

    :pswitch_f3
    invoke-interface {p1}, Ljavax/xml/stream/events/XMLEvent;->asStartElement()Ljavax/xml/stream/events/StartElement;

    move-result-object p1

    invoke-interface {p1}, Ljavax/xml/stream/events/StartElement;->getName()Ljavax/xml/namespace/QName;

    move-result-object v0

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getNamespaceURI()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v3, v0}, Ljavax/xml/stream/XMLStreamWriter;->writeStartElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1}, Ljavax/xml/stream/events/StartElement;->getNamespaces()Ljava/util/Iterator;

    move-result-object v0

    :goto_110
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_120

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljavax/xml/stream/events/Namespace;

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->add(Ljavax/xml/stream/events/XMLEvent;)V

    goto :goto_110

    :cond_120
    invoke-interface {p1}, Ljavax/xml/stream/events/StartElement;->getAttributes()Ljava/util/Iterator;

    move-result-object p1

    :goto_124
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_134

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/xml/stream/events/Attribute;

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->add(Ljavax/xml/stream/events/XMLEvent;)V

    goto :goto_124

    :cond_134
    return-void

    nop

    :pswitch_data_136
    .packed-switch 0x1
        :pswitch_f3
        :pswitch_ed
        :pswitch_dd
        :pswitch_c3
        :pswitch_b7
        :pswitch_7
        :pswitch_7f
        :pswitch_79
        :pswitch_6d
        :pswitch_51
        :pswitch_45
        :pswitch_37
        :pswitch_27
    .end packed-switch
.end method

.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamWriter;->close()V

    return-void
.end method

.method public flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamWriter;->flush()V

    return-void
.end method

.method public getNamespaceContext()Ljavax/xml/namespace/NamespaceContext;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamWriter;->getNamespaceContext()Ljavax/xml/namespace/NamespaceContext;

    move-result-object v0

    return-object v0
.end method

.method public getPrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-interface {v0, p1}, Ljavax/xml/stream/XMLStreamWriter;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setDefaultNamespace(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-interface {v0, p1}, Ljavax/xml/stream/XMLStreamWriter;->setDefaultNamespace(Ljava/lang/String;)V

    return-void
.end method

.method public setNamespaceContext(Ljavax/xml/namespace/NamespaceContext;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-interface {v0, p1}, Ljavax/xml/stream/XMLStreamWriter;->setNamespaceContext(Ljavax/xml/namespace/NamespaceContext;)V

    return-void
.end method

.method public setPrefix(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2EventWriterImpl;->_writer:Lorg/codehaus/stax2/XMLStreamWriter2;

    invoke-interface {v0, p1, p2}, Ljavax/xml/stream/XMLStreamWriter;->setPrefix(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
