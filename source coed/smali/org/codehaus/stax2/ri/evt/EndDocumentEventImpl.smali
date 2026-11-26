###### Class org.codehaus.stax2.ri.evt.EndDocumentEventImpl (org.codehaus.stax2.ri.evt.EndDocumentEventImpl)
.class public Lorg/codehaus/stax2/ri/evt/EndDocumentEventImpl;
.super Lorg/codehaus/stax2/ri/evt/BaseEventImpl;

# interfaces
.implements Ljavax/xml/stream/events/EndDocument;


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;-><init>(Ljavax/xml/stream/Location;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 2

    if-ne p1, p0, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    if-nez p1, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    instance-of p1, p1, Ljavax/xml/stream/events/EndDocument;

    return p1
.end method

.method public getEventType()I
    .registers 2

    const/16 v0, 0x8

    return v0
.end method

.method public hashCode()I
    .registers 2

    const/16 v0, 0x8

    return v0
.end method

.method public isEndDocument()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public writeAsEncodedUnicode(Ljava/io/Writer;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    return-void
.end method

.method public writeUsing(Lorg/codehaus/stax2/XMLStreamWriter2;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamWriter;->writeEndDocument()V

    return-void
.end method
