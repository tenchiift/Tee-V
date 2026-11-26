###### Class org.codehaus.stax2.ri.evt.Stax2FilteredEventReader (org.codehaus.stax2.ri.evt.Stax2FilteredEventReader)
.class public Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/codehaus/stax2/XMLEventReader2;
.implements Ljavax/xml/stream/XMLStreamConstants;


# instance fields
.field final mFilter:Ljavax/xml/stream/EventFilter;

.field final mReader:Lorg/codehaus/stax2/XMLEventReader2;


# direct methods
.method public constructor <init>(Lorg/codehaus/stax2/XMLEventReader2;Ljavax/xml/stream/EventFilter;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;->mReader:Lorg/codehaus/stax2/XMLEventReader2;

    iput-object p2, p0, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;->mFilter:Ljavax/xml/stream/EventFilter;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;->mReader:Lorg/codehaus/stax2/XMLEventReader2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLEventReader;->close()V

    return-void
.end method

.method public getElementText()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;->mReader:Lorg/codehaus/stax2/XMLEventReader2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLEventReader;->getElementText()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;->mReader:Lorg/codehaus/stax2/XMLEventReader2;

    invoke-interface {v0, p1}, Ljavax/xml/stream/XMLEventReader;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public hasNext()Z
    .registers 3

    :try_start_0
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;->peek()Ljavax/xml/stream/events/XMLEvent;

    move-result-object v0
    :try_end_4
    .catch Ljavax/xml/stream/XMLStreamException; {:try_start_0 .. :try_end_4} :catch_a

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0

    :catch_a
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public hasNextEvent()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;->peek()Ljavax/xml/stream/events/XMLEvent;

    move-result-object v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public isPropertySupported(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;->mReader:Lorg/codehaus/stax2/XMLEventReader2;

    invoke-interface {v0, p1}, Lorg/codehaus/stax2/XMLEventReader2;->isPropertySupported(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public next()Ljava/lang/Object;
    .registers 3

    :try_start_0
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;->nextEvent()Ljavax/xml/stream/events/XMLEvent;

    move-result-object v0
    :try_end_4
    .catch Ljavax/xml/stream/XMLStreamException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    :catch_5
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public nextEvent()Ljavax/xml/stream/events/XMLEvent;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :cond_0
    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;->mReader:Lorg/codehaus/stax2/XMLEventReader2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLEventReader;->nextEvent()Ljavax/xml/stream/events/XMLEvent;

    move-result-object v0

    if-eqz v0, :cond_10

    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;->mFilter:Ljavax/xml/stream/EventFilter;

    invoke-interface {v1, v0}, Ljavax/xml/stream/EventFilter;->accept(Ljavax/xml/stream/events/XMLEvent;)Z

    move-result v1

    if-eqz v1, :cond_0

    :cond_10
    return-object v0
.end method

.method public nextTag()Ljavax/xml/stream/events/XMLEvent;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :cond_0
    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;->mReader:Lorg/codehaus/stax2/XMLEventReader2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLEventReader;->nextTag()Ljavax/xml/stream/events/XMLEvent;

    move-result-object v0

    if-eqz v0, :cond_10

    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;->mFilter:Ljavax/xml/stream/EventFilter;

    invoke-interface {v1, v0}, Ljavax/xml/stream/EventFilter;->accept(Ljavax/xml/stream/events/XMLEvent;)Z

    move-result v1

    if-eqz v1, :cond_0

    :cond_10
    return-object v0
.end method

.method public peek()Ljavax/xml/stream/events/XMLEvent;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :goto_0
    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;->mReader:Lorg/codehaus/stax2/XMLEventReader2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLEventReader;->peek()Ljavax/xml/stream/events/XMLEvent;

    move-result-object v0

    if-eqz v0, :cond_17

    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;->mFilter:Ljavax/xml/stream/EventFilter;

    invoke-interface {v1, v0}, Ljavax/xml/stream/EventFilter;->accept(Ljavax/xml/stream/events/XMLEvent;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_17

    :cond_11
    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;->mReader:Lorg/codehaus/stax2/XMLEventReader2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLEventReader;->nextEvent()Ljavax/xml/stream/events/XMLEvent;

    goto :goto_0

    :cond_17
    :goto_17
    return-object v0
.end method

.method public remove()V
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;->mReader:Lorg/codehaus/stax2/XMLEventReader2;

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    return-void
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/Stax2FilteredEventReader;->mReader:Lorg/codehaus/stax2/XMLEventReader2;

    invoke-interface {v0, p1, p2}, Lorg/codehaus/stax2/XMLEventReader2;->setProperty(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
