###### Class org.codehaus.stax2.ri.evt.BaseEventImpl (org.codehaus.stax2.ri.evt.BaseEventImpl)
.class public abstract Lorg/codehaus/stax2/ri/evt/BaseEventImpl;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/codehaus/stax2/evt/XMLEvent2;


# instance fields
.field protected final mLocation:Ljavax/xml/stream/Location;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;->mLocation:Ljavax/xml/stream/Location;

    return-void
.end method

.method public static addHash(Ljava/util/Iterator;I)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "*>;I)I"
        }
    .end annotation

    if-eqz p0, :cond_12

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    xor-int/2addr p1, v0

    goto :goto_2

    :cond_12
    return p1
.end method

.method public static iteratedEquals(Ljava/util/Iterator;Ljava/util/Iterator;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "*>;",
            "Ljava/util/Iterator<",
            "*>;)Z"
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_24

    if-nez p1, :cond_7

    goto :goto_24

    :cond_7
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_14

    return v1

    :cond_14
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    return v1

    :cond_23
    return v0

    :cond_24
    :goto_24
    if-ne p0, p1, :cond_27

    return v0

    :cond_27
    return v1
.end method

.method public static stringsWithNullsEqual(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p0, :cond_15

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_b

    goto :goto_15

    :cond_b
    if-eqz p1, :cond_14

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    return v1

    :cond_14
    return v0

    :cond_15
    :goto_15
    if-eqz p1, :cond_1f

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_1e

    goto :goto_1f

    :cond_1e
    return v0

    :cond_1f
    :goto_1f
    return v1
.end method


# virtual methods
.method public asCharacters()Ljavax/xml/stream/events/Characters;
    .registers 2

    move-object v0, p0

    check-cast v0, Ljavax/xml/stream/events/Characters;

    return-object v0
.end method

.method public asEndElement()Ljavax/xml/stream/events/EndElement;
    .registers 2

    move-object v0, p0

    check-cast v0, Ljavax/xml/stream/events/EndElement;

    return-object v0
.end method

.method public asStartElement()Ljavax/xml/stream/events/StartElement;
    .registers 2

    move-object v0, p0

    check-cast v0, Ljavax/xml/stream/events/StartElement;

    return-object v0
.end method

.method public abstract equals(Ljava/lang/Object;)Z
.end method

.method public abstract getEventType()I
.end method

.method public getLocation()Ljavax/xml/stream/Location;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;->mLocation:Ljavax/xml/stream/Location;

    return-object v0
.end method

.method public getSchemaType()Ljavax/xml/namespace/QName;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract hashCode()I
.end method

.method public isAttribute()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public isCharacters()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public isEndDocument()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public isEndElement()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public isEntityReference()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public isNamespace()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public isProcessingInstruction()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public isStartDocument()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public isStartElement()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public throwFromIOE(Ljava/io/IOException;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Ljavax/xml/stream/XMLStreamException;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[Stax Event #"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;->getEventType()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public abstract writeAsEncodedUnicode(Ljava/io/Writer;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract writeUsing(Lorg/codehaus/stax2/XMLStreamWriter2;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method
