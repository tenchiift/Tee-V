###### Class org.codehaus.stax2.ri.evt.AttributeEventImpl (org.codehaus.stax2.ri.evt.AttributeEventImpl)
.class public Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;
.super Lorg/codehaus/stax2/ri/evt/BaseEventImpl;

# interfaces
.implements Ljavax/xml/stream/events/Attribute;


# instance fields
.field final mName:Ljavax/xml/namespace/QName;

.field final mValue:Ljava/lang/String;

.field final mWasSpecified:Z


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 7

    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;-><init>(Ljavax/xml/stream/Location;)V

    iput-object p5, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mValue:Ljava/lang/String;

    if-nez p4, :cond_19

    if-nez p3, :cond_11

    new-instance p1, Ljavax/xml/namespace/QName;

    invoke-direct {p1, p2}, Ljavax/xml/namespace/QName;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mName:Ljavax/xml/namespace/QName;

    goto :goto_24

    :cond_11
    new-instance p1, Ljavax/xml/namespace/QName;

    invoke-direct {p1, p3, p2}, Ljavax/xml/namespace/QName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mName:Ljavax/xml/namespace/QName;

    goto :goto_24

    :cond_19
    if-nez p3, :cond_1d

    const-string p3, ""

    :cond_1d
    new-instance p1, Ljavax/xml/namespace/QName;

    invoke-direct {p1, p3, p2, p4}, Ljavax/xml/namespace/QName;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mName:Ljavax/xml/namespace/QName;

    :goto_24
    iput-boolean p6, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mWasSpecified:Z

    return-void
.end method

.method public constructor <init>(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Ljava/lang/String;Z)V
    .registers 5

    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;-><init>(Ljavax/xml/stream/Location;)V

    iput-object p2, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mName:Ljavax/xml/namespace/QName;

    iput-object p3, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mValue:Ljava/lang/String;

    iput-boolean p4, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mWasSpecified:Z

    return-void
.end method

.method public static writeEscapedAttrValue(Ljava/io/Writer;Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_6
    move v3, v2

    const/4 v4, 0x0

    :goto_8
    const/16 v5, 0x22

    const/16 v6, 0x26

    const/16 v7, 0x3c

    if-ge v3, v0, :cond_1e

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v4, v7, :cond_1e

    if-eq v4, v6, :cond_1e

    if-ne v4, v5, :cond_1b

    goto :goto_1e

    :cond_1b
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_1e
    :goto_1e
    sub-int v8, v3, v2

    if-lez v8, :cond_25

    invoke-virtual {p0, p1, v2, v8}, Ljava/io/Writer;->write(Ljava/lang/String;II)V

    :cond_25
    if-ge v3, v0, :cond_3e

    if-ne v4, v7, :cond_2f

    const-string v2, "&lt;"

    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_3e

    :cond_2f
    if-ne v4, v6, :cond_37

    const-string v2, "&amp;"

    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_3e

    :cond_37
    if-ne v4, v5, :cond_3e

    const-string v2, "&quot;"

    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :cond_3e
    :goto_3e
    add-int/lit8 v2, v3, 0x1

    if-lt v2, v0, :cond_6

    return-void
.end method


# virtual methods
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
    instance-of v1, p1, Ljavax/xml/stream/events/Attribute;

    if-nez v1, :cond_d

    return v0

    :cond_d
    check-cast p1, Ljavax/xml/stream/events/Attribute;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mName:Ljavax/xml/namespace/QName;

    invoke-interface {p1}, Ljavax/xml/stream/events/Attribute;->getName()Ljavax/xml/namespace/QName;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljavax/xml/namespace/QName;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3e

    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mValue:Ljava/lang/String;

    invoke-interface {p1}, Ljavax/xml/stream/events/Attribute;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3e

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->isSpecified()Z

    move-result v1

    invoke-interface {p1}, Ljavax/xml/stream/events/Attribute;->isSpecified()Z

    move-result v2

    if-ne v1, v2, :cond_3e

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->getDTDType()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Ljavax/xml/stream/events/Attribute;->getDTDType()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;->stringsWithNullsEqual(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_3e
    return v0
.end method

.method public getDTDType()Ljava/lang/String;
    .registers 2

    const-string v0, "CDATA"

    return-object v0
.end method

.method public getEventType()I
    .registers 2

    const/16 v0, 0xa

    return v0
.end method

.method public getName()Ljavax/xml/namespace/QName;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mName:Ljavax/xml/namespace/QName;

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mValue:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mName:Ljavax/xml/namespace/QName;

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->hashCode()I

    move-result v0

    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mValue:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method

.method public isAttribute()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public isSpecified()Z
    .registers 2

    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mWasSpecified:Z

    return v0
.end method

.method public writeAsEncodedUnicode(Ljava/io/Writer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mName:Ljavax/xml/namespace/QName;

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getPrefix()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_19

    :try_start_8
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_19

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V

    goto :goto_19

    :catch_17
    move-exception p1

    goto :goto_35

    :cond_19
    :goto_19
    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mName:Ljavax/xml/namespace/QName;

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/16 v0, 0x3d

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V

    const/16 v0, 0x22

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V

    iget-object v1, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mValue:Ljava/lang/String;

    invoke-static {p1, v1}, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->writeEscapedAttrValue(Ljava/io/Writer;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V
    :try_end_34
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_34} :catch_17

    return-void

    :goto_35
    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;->throwFromIOE(Ljava/io/IOException;)V

    return-void
.end method

.method public writeUsing(Lorg/codehaus/stax2/XMLStreamWriter2;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mName:Ljavax/xml/namespace/QName;

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getPrefix()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljavax/xml/namespace/QName;->getNamespaceURI()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;->mValue:Ljava/lang/String;

    invoke-interface {p1, v1, v2, v0, v3}, Ljavax/xml/stream/XMLStreamWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
