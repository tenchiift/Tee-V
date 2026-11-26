###### Class org.codehaus.stax2.ri.evt.EntityReferenceEventImpl (org.codehaus.stax2.ri.evt.EntityReferenceEventImpl)
.class public Lorg/codehaus/stax2/ri/evt/EntityReferenceEventImpl;
.super Lorg/codehaus/stax2/ri/evt/BaseEventImpl;

# interfaces
.implements Ljavax/xml/stream/events/EntityReference;


# instance fields
.field protected final mDecl:Ljavax/xml/stream/events/EntityDeclaration;


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;-><init>(Ljavax/xml/stream/Location;)V

    new-instance v0, Lorg/codehaus/stax2/ri/evt/EntityDeclarationEventImpl;

    invoke-direct {v0, p1, p2}, Lorg/codehaus/stax2/ri/evt/EntityDeclarationEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V

    iput-object v0, p0, Lorg/codehaus/stax2/ri/evt/EntityReferenceEventImpl;->mDecl:Ljavax/xml/stream/events/EntityDeclaration;

    return-void
.end method

.method public constructor <init>(Ljavax/xml/stream/Location;Ljavax/xml/stream/events/EntityDeclaration;)V
    .registers 3

    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;-><init>(Ljavax/xml/stream/Location;)V

    iput-object p2, p0, Lorg/codehaus/stax2/ri/evt/EntityReferenceEventImpl;->mDecl:Ljavax/xml/stream/events/EntityDeclaration;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p1, p0, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    :cond_8
    instance-of v1, p1, Ljavax/xml/stream/events/EntityReference;

    if-nez v1, :cond_d

    return v0

    :cond_d
    check-cast p1, Ljavax/xml/stream/events/EntityReference;

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/EntityReferenceEventImpl;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Ljavax/xml/stream/events/EntityReference;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getDeclaration()Ljavax/xml/stream/events/EntityDeclaration;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/EntityReferenceEventImpl;->mDecl:Ljavax/xml/stream/events/EntityDeclaration;

    return-object v0
.end method

.method public getEventType()I
    .registers 2

    const/16 v0, 0x9

    return v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/EntityReferenceEventImpl;->mDecl:Ljavax/xml/stream/events/EntityDeclaration;

    invoke-interface {v0}, Ljavax/xml/stream/events/EntityDeclaration;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/EntityReferenceEventImpl;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public isEntityReference()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public writeAsEncodedUnicode(Ljava/io/Writer;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/16 v0, 0x26

    :try_start_2
    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/EntityReferenceEventImpl;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/16 v0, 0x3b

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_11} :catch_12

    return-void

    :catch_12
    move-exception p1

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;->throwFromIOE(Ljava/io/IOException;)V

    return-void
.end method

.method public writeUsing(Lorg/codehaus/stax2/XMLStreamWriter2;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/EntityReferenceEventImpl;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljavax/xml/stream/XMLStreamWriter;->writeEntityRef(Ljava/lang/String;)V

    return-void
.end method
